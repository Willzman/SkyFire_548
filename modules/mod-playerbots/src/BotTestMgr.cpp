/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "BotTestMgr.h"
#include "BotFindings.h"
#include "Chat.h"
#include "DatabaseEnv.h"
#include "DisableMgr.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#include "QuestDef.h"
#include "SharedDefines.h"
#include "WorldSession.h"

#include <algorithm>
#include <ctime>
#include <sstream>

namespace
{
    uint32 const DISPATCH_INTERVAL = 2 * IN_MILLISECONDS;
    // With nothing running, a queued quest no bot can take is given up after this.
    uint32 const NO_BOT_TIMEOUT = 60 * IN_MILLISECONDS;
    size_t const MAX_RESULTS = 500;
    size_t const MAX_QUEUE = 2000;
    // A quest only a busy bot of its side can take (random bots grind, so they are
    // often in combat) waits this long for it once nothing else runs.
    uint32 const BUSY_BOT_WAIT = 10 * MINUTE * IN_MILLISECONDS;
    // playerbots_test_results keeps this many rows.
    uint32 const KEEP_ROWS = 20000;

    uint32 Now() { return uint32(time(nullptr)); }

    // Group, dungeon, raid and PvP quests are not something one bot can finish.
    bool IsSoloQuest(Quest const* quest)
    {
        if (quest->GetSuggestedPlayers() > 1)
            return false;
        switch (quest->GetType())
        {
            case QUEST_TYPE_GROUP:
            case QUEST_TYPE_PVP:
            case QUEST_TYPE_RAID:
            case QUEST_TYPE_DUNGEON:
            case QUEST_TYPE_HEROIC:
            case QUEST_TYPE_RAID_10:
            case QUEST_TYPE_RAID_25:
            case QUEST_TYPE_SCENARIO:
                return false;
            default:
                return true;
        }
    }
}

BotTestMgr* BotTestMgr::instance()
{
    static BotTestMgr inst;
    return &inst;
}

char const* BotTestMgr::OutcomeName(BotTestOutcome outcome)
{
    switch (outcome)
    {
        case BotTestOutcome::Pass: return "PASS";
        case BotTestOutcome::Fail: return "FAIL";
        default:                   return "SKIPPED";
    }
}

void BotTestMgr::Load()
{
    // One row per finished test, so results outlive a restart and tools (Farsight) can wait for them.
    CharacterDatabase.DirectExecute(
        "CREATE TABLE IF NOT EXISTS `playerbots_test_results` ("
        "  `id` INT UNSIGNED NOT NULL,"
        "  `quest` INT UNSIGNED NOT NULL,"
        "  `outcome` VARCHAR(8) NOT NULL,"
        "  `bot` VARCHAR(12) NOT NULL DEFAULT '',"
        "  `step` VARCHAR(16) NOT NULL DEFAULT '',"
        "  `objectives` VARCHAR(255) NOT NULL DEFAULT '',"
        "  `message` VARCHAR(512) NOT NULL DEFAULT '',"
        "  `seconds` INT UNSIGNED NOT NULL DEFAULT 0,"
        "  `queued` INT UNSIGNED NOT NULL DEFAULT 0,"
        "  `ended` INT UNSIGNED NOT NULL DEFAULT 0,"
        "  PRIMARY KEY (`id`),"
        "  KEY `quest` (`quest`)"
        ") ENGINE=InnoDB DEFAULT CHARSET=utf8");

    std::lock_guard<std::mutex> guard(_lock);
    _results.clear();
    _nextId = 1;
    if (QueryResult result = CharacterDatabase.PQuery(
        "SELECT id, quest, outcome, bot, step, objectives, message, seconds, queued, ended FROM playerbots_test_results "
        "ORDER BY id DESC LIMIT %u", uint32(MAX_RESULTS)))
    {
        std::vector<BotTestResult> rows;
        do
        {
            Field* f = result->Fetch();
            BotTestResult r;
            r.id = f[0].GetUInt32();
            r.questId = f[1].GetUInt32();
            std::string const outcome = f[2].GetString();
            r.outcome = outcome == "PASS" ? BotTestOutcome::Pass : outcome == "FAIL" ? BotTestOutcome::Fail
                : BotTestOutcome::Skipped;
            r.bot = f[3].GetString();
            r.step = f[4].GetString();
            r.objectives = f[5].GetString();
            r.message = f[6].GetString();
            r.seconds = f[7].GetUInt32();
            r.queuedAt = f[8].GetUInt32();
            r.endedAt = f[9].GetUInt32();
            _nextId = std::max(_nextId, r.id + 1);
            rows.push_back(r);
        } while (result->NextRow());
        _results.assign(rows.rbegin(), rows.rend());
    }
    SF_LOG_INFO("modules", "[mod-playerbots] BotTestMgr: %u earlier test result(s), next id %u.",
        uint32(_results.size()), _nextId);
}

void BotTestMgr::Save(BotTestResult const& result)
{
    std::string bot = result.bot, step = result.step, objectives = result.objectives, message = result.message;
    if (objectives.size() > 255)
        objectives.resize(255);
    if (message.size() > 512)
        message.resize(512);
    CharacterDatabase.EscapeString(bot);
    CharacterDatabase.EscapeString(step);
    CharacterDatabase.EscapeString(objectives);
    CharacterDatabase.EscapeString(message);
    CharacterDatabase.PExecute(
        "INSERT INTO playerbots_test_results (id, quest, outcome, bot, step, objectives, message, seconds, queued, ended) "
        "VALUES (%u, %u, '%s', '%s', '%s', '%s', '%s', %u, %u, %u)", result.id, result.questId,
        OutcomeName(result.outcome), bot.c_str(), step.c_str(), objectives.c_str(), message.c_str(), result.seconds,
        result.queuedAt, result.endedAt);
    if (result.id > KEEP_ROWS && result.id % 100 == 0)
        CharacterDatabase.PExecute("DELETE FROM playerbots_test_results WHERE id <= %u", result.id - KEEP_ROWS);
}

bool BotTestMgr::QueueQuest(uint32 questId, uint64 requesterGuid, uint64 botGuid, bool prep)
{
    if (!sObjectMgr->GetQuestTemplate(questId) || _queue.size() >= MAX_QUEUE)
        return false;
    if (DisableMgr::IsDisabledFor(DISABLE_TYPE_QUEST, questId, nullptr))
        return false;
    for (Queued const& job : _queue)
        if (job.questId == questId)
            return false;

    Queued job;
    job.questId = questId;
    job.requester = requesterGuid;
    job.botGuid = botGuid;
    job.prep = prep && botGuid;
    job.queuedAt = Now();
    _queuedInfo[questId] = std::make_pair(job.queuedAt, std::string());
    _queue.push_back(job);
    return true;
}

uint32 BotTestMgr::QueueZone(uint32 zoneId, uint64 requesterGuid)
{
    std::vector<Quest const*> quests;
    for (auto const& kv : sObjectMgr->GetQuestTemplates())
    {
        Quest const* quest = kv.second;
        if (!quest || quest->GetZoneOrSort() != int32(zoneId) || !IsSoloQuest(quest))
            continue;
        if (DisableMgr::IsDisabledFor(DISABLE_TYPE_QUEST, quest->GetQuestId(), nullptr))
            continue;
        quests.push_back(quest);
    }

    // Low quests first, so a chain is walked in order.
    std::sort(quests.begin(), quests.end(), [](Quest const* a, Quest const* b)
    {
        if (a->GetMinLevel() != b->GetMinLevel())
            return a->GetMinLevel() < b->GetMinLevel();
        return a->GetQuestId() < b->GetQuestId();
    });

    uint32 queued = 0;
    for (Quest const* quest : quests)
        if (QueueQuest(quest->GetQuestId(), requesterGuid))
            ++queued;
    return queued;
}

uint32 BotTestMgr::CountRunning() const
{
    std::vector<uint64> guids;
    sPlayerbotMgr->GetBotGuids(guids);
    uint32 running = 0;
    for (uint64 guid : guids)
        if (PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid))
            if (ai->IsQuestTesting())
                ++running;
    return running;
}

bool BotTestMgr::Dispatch(Queued& job)
{
    Quest const* quest = sObjectMgr->GetQuestTemplate(job.questId);
    if (!quest)
        return false;

    // An objective only a core script or spell credits: no bot can do it, so say so now instead of
    // running until the objective timeout (mod-tester-playerbots#4, item 7).
    std::string const scriptOnly = PlayerbotAI::ScriptOnlyCredit(quest);
    if (!scriptOnly.empty())
    {
        BotTestResult result;
        result.questId = job.questId;
        result.requester = job.requester;
        result.step = "objectives";
        result.message = "objectives: script-only credit: " + scriptOnly
            + " (a core script or spell gives it; nothing a bot can kill, use or talk to)";
        Report(result);
        return true;
    }

    if (job.botGuid)
    {
        BotTestResult result;
        result.questId = job.questId;
        result.requester = job.requester;

        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(job.botGuid);
        if (!ai)
            result.message = "the bot is not online";
        else
        {
            std::string busy = ai->IsQuestTesting() ? std::string("already running a test") : ai->TestBusyReason();
            // A named bot is the one the GM wants: take it out of what it is doing (once), so the test runs
            // instead of being skipped (mod-tester-playerbots#4, item 6). A flight or teleport is waited for.
            if (!busy.empty() && !job.readied && !ai->IsQuestTesting())
            {
                job.readied = true;
                std::string const done = ai->ReadyForTest();
                if (!done.empty())
                {
                    job.prepNote += (job.prepNote.empty() ? "" : "; ") + done;
                    _queuedInfo[job.questId].second = job.prepNote;
                    job.lastError = busy + " (" + done + ")";
                    return false;
                }
            }
            if (!busy.empty())
            {
                job.lastError = busy;
                return false;
            }
            if (job.prep && !job.prepped)
            {
                job.prepped = true;
                std::string note;
                if (!ai->PrepareTestChain(job.questId, &note))
                {
                    result.message = "prep: " + note;
                    if (ai->GetBot())
                        result.bot = ai->GetBot()->GetName();
                    Report(result);
                    return true;
                }
                job.prepNote += (job.prepNote.empty() ? "" : "; ") + note;
                _queuedInfo[job.questId].second = job.prepNote;
                // The bot is teleported to the starter now; the test starts once that is done.
                job.lastError = "prep: " + note;
                return false;
            }
            if (ai->StartQuestTest(job.questId, job.requester, true, &result.message))
                return true;
            if (ai->GetBot())
                result.bot = ai->GetBot()->GetName();
        }

        Report(result);
        return true;
    }

    job.lastError.clear();
    job.lastErrorRank = -1;
    job.sideBotBusy = false;
    // Keep the most telling refusal: a missing chain quest, then any other refusal,
    // then a busy bot of the quest's side, then the wrong side (not "wrong class"
    // from the last bot tried).
    auto const note = [&job](std::string const& error, int rank)
    {
        if (rank > job.lastErrorRank)
        {
            job.lastError = error;
            job.lastErrorRank = rank;
        }
    };

    std::vector<uint64> guids;
    sPlayerbotMgr->GetBotGuids(guids);

    // First a bot that can take the quest as it is, then one that only needs its level changed.
    for (int pass = 0; pass < 2; ++pass)
    {
        for (uint64 guid : guids)
        {
            if (!sPlayerbotMgr->IsRandomBot(guid) || sPlayerbotMgr->IsTestBot(guid))
                continue;
            // One test per bot per round: a bot whose test ended at once is not handed the next one.
            if (_dispatchedThisRound.count(guid))
                continue;
            PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
            if (!ai || ai->IsQuestTesting())
                continue;

            std::string const side = ai->QuestSideRefusal(quest);
            if (!side.empty())
            {
                note(side, 1);
                continue;
            }
            // Only a bot that is ready: a dead, fighting or flying one, or one a GM placed,
            // failed the trip to the giver at 0 s ("cannot travel to ...").
            std::string error = ai->TestBusyReason();
            if (error.empty() && ai->IsHeldInPlace())
                error = "the bot is busy: held where a GM put it";
            if (!error.empty())
            {
                job.sideBotBusy = true;
                note(error, 2);
                continue;
            }
            if (ai->StartQuestTest(job.questId, job.requester, pass == 1, &error))
            {
                _dispatchedThisRound.insert(guid);
                return true;
            }
            note(error, error.find("earlier quest") != std::string::npos ? 4 : 3);
        }
    }
    return false;
}

void BotTestMgr::Update(uint32 diff)
{
    std::vector<BotTestResult> reported;
    {
        std::lock_guard<std::mutex> guard(_lock);
        reported.swap(_reported);
    }
    for (BotTestResult const& result : reported)
        Announce(result);

    if (_queue.empty())
        return;

    _timer += diff;
    if (_timer < DISPATCH_INTERVAL)
        return;
    uint32 const elapsed = _timer;
    _timer = 0;

    uint32 running = CountRunning();
    uint32 const limit = sPlayerbotMgr->GetTestMaxConcurrent();

    _dispatchedThisRound.clear();
    for (auto itr = _queue.begin(); itr != _queue.end() && running < limit;)
    {
        if (Dispatch(*itr))
        {
            itr = _queue.erase(itr);
            ++running;
            continue;
        }

        // A named bot is waited for (up to Playerbots.Tester.NamedBotWait), whatever else runs.
        // While other tests run, a chain quest may just be waiting for its predecessor.
        if (itr->botGuid)
            itr->waitedMs += elapsed;
        else if (running)
            itr->waitedMs = 0;
        else if (itr->sideBotBusy && itr->busyWaitMs < BUSY_BOT_WAIT)
        {
            itr->busyWaitMs += elapsed;
            itr->waitedMs = 0;
        }
        else
            itr->waitedMs += elapsed;

        if (itr->waitedMs >= (itr->botGuid ? sPlayerbotMgr->GetTestNamedBotWaitMs() : NO_BOT_TIMEOUT))
        {
            BotTestResult result;
            result.questId = itr->questId;
            result.requester = itr->requester;
            std::ostringstream msg;
            uint32 const waited = Now() - itr->queuedAt;
            if (itr->botGuid)
            {
                std::string name;
                sObjectMgr->GetPlayerNameByGUID(itr->botGuid, name);
                result.bot = name;
                msg << "the named bot was not ready after " << waited << "s";
            }
            else
                msg << "no idle random bot can take it (waited " << waited << "s)";
            if (!itr->lastError.empty())
                msg << ": " << itr->lastError;
            result.message = msg.str();
            Announce(result);
            itr = _queue.erase(itr);
            continue;
        }
        ++itr;
    }
}

uint32 BotTestMgr::StopAll()
{
    uint32 dropped = uint32(_queue.size());
    _queue.clear();

    std::vector<uint64> guids;
    sPlayerbotMgr->GetBotGuids(guids);
    for (uint64 guid : guids)
    {
        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
        if (ai && ai->IsQuestTesting())
        {
            ai->CancelQuestTest();
            ++dropped;
        }
    }
    return dropped;
}

void BotTestMgr::Report(BotTestResult const& result)
{
    std::lock_guard<std::mutex> guard(_lock);
    _reported.push_back(result);
}

void BotTestMgr::Announce(BotTestResult result)
{
    result.endedAt = Now();
    auto const info = _queuedInfo.find(result.questId);
    if (info != _queuedInfo.end())
    {
        result.queuedAt = info->second.first;
        if (!info->second.second.empty())
            result.message += (result.message.empty() ? "" : " ") + std::string("[") + info->second.second + "]";
        _queuedInfo.erase(info);
    }
    {
        std::lock_guard<std::mutex> guard(_lock);
        result.id = _nextId++;
        _results.push_back(result);
        if (_results.size() > MAX_RESULTS)
            _results.pop_front();
        switch (result.outcome)
        {
            case BotTestOutcome::Pass: ++_pass; break;
            case BotTestOutcome::Fail: ++_fail; break;
            default:                   ++_skipped; break;
        }
    }

    Save(result);

    Quest const* quest = sObjectMgr->GetQuestTemplate(result.questId);
    std::ostringstream line;
    line << "[bot test #" << result.id << "] quest " << result.questId;
    if (quest)
        line << " '" << quest->GetTitle() << '\'';
    line << ": " << OutcomeName(result.outcome);
    if (!result.message.empty())
        line << " - " << result.message;
    if (!result.objectives.empty())
        line << " {" << result.objectives << '}';
    if (!result.bot.empty())
        line << " (" << result.bot << ", " << result.seconds << "s)";

    SF_LOG_INFO("modules", "[mod-playerbots] %s", line.str().c_str());

    if (Player* requester = ObjectAccessor::FindPlayer(result.requester))
        if (WorldSession* session = requester->GetSession())
            ChatHandler(session).SendSysMessage(line.str().c_str());
}

void BotTestMgr::GetResults(std::vector<BotTestResult>& out) const
{
    std::lock_guard<std::mutex> guard(_lock);
    out.assign(_results.begin(), _results.end());
}

void BotTestMgr::GetCounts(uint32& pass, uint32& fail, uint32& skipped) const
{
    std::lock_guard<std::mutex> guard(_lock);
    pass = _pass;
    fail = _fail;
    skipped = _skipped;
}

void BotTestMgr::GetRunning(std::vector<std::string>& out) const
{
    std::vector<uint64> guids;
    sPlayerbotMgr->GetBotGuids(guids);
    for (uint64 guid : guids)
    {
        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
        if (!ai || !ai->IsQuestTesting() || !ai->GetBot())
            continue;
        std::ostringstream line;
        line << ai->GetBot()->GetName() << ": quest " << ai->GetTestQuestId() << " (" << ai->GetTestStepName() << ')';
        out.push_back(line.str());
    }
}
