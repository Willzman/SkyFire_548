/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "BotBattlegrounds.h"
#include "ArenaTeam.h"
#include "Battleground.h"
#include "BattlegroundMgr.h"
#include "BattlegroundQueue.h"
#include "Battlegrounds/Zones/BattlegroundAV.h"
#include "Battlegrounds/Zones/BattlegroundIC.h"
#include "Battlegrounds/Zones/BattlegroundSA.h"
#include "DBCStores.h"
#include "DisableMgr.h"
#include "Group.h"
#include "GroupMgr.h"
#include "Log.h"
#include "Map.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "PlayerbotAI.h"
#include "BotBgCalls.h"
#include "BotGearSets.h"
#include "Item.h"
#include "rotations/BotRotation_Pvp.h"
#include "PlayerbotMgr.h"
#include "SharedDefines.h"
#include "World.h"
#include "WorldSession.h"

#include <algorithm>
#include <map>
#include <cctype>
#include <set>
#include <sstream>
#include <tuple>
#include <vector>

namespace
{
    uint32 const UPDATE_INTERVAL = 2 * IN_MILLISECONDS;
    // A real player invited with the bots may still be on the way in.
    uint32 const EMPTY_BG_GRACE_MS = 3 * MINUTE * IN_MILLISECONDS;
    // Deserter, checked by Player::CanJoinToBattleground.
    uint32 const SPELL_DESERTER = 26013;

    uint32 updateTimer = 0;
    // Low GUIDs of the arena teams this module formed out of random bots.
    std::set<uint32> arenaGroups;

    // A queue a real player is waiting in (or a battleground one is playing in).
    struct Demand
    {
        BattlegroundQueueTypeId queue;
        BattlegroundBracketId bracket;

        bool operator<(Demand const& other) const
        {
            return std::tie(queue, bracket) < std::tie(other.queue, other.bracket);
        }
    };

    // A battleground bot nobody needs any more logs out after this long: the player may
    // queue again right after a match.
    uint32 const EXTRA_BOT_IDLE_MS = 2 * MINUTE * IN_MILLISECONDS;

    // Bots logged in on top of the pool (PlayerbotMgr::SpawnBattlegroundBot).
    struct ExtraBot
    {
        bool alliance = false;
        uint8 minLevel = 0;
        uint8 maxLevel = 0;
        uint32 neededMs = 0; // getMSTime() it was last of use
    };
    std::map<uint64, ExtraBot> extraBots;

    // Free bots to choose from before a bot team goes to the arena without a healer.
    size_t const ARENA_CHOICE = 6;

    // Queues filled by the GM test command, with the time (getMSTime) they end.
    std::vector<std::pair<Demand, uint32>> forcedDemand;

    bool IsForced(Demand const& demand)
    {
        uint32 const now = getMSTime();
        for (auto const& entry : forcedDemand)
            if (!(entry.first < demand) && !(demand < entry.first) && int32(entry.second - now) > 0)
                return true;
        return false;
    }

    bool IsRealPlayer(Player const* player)
    {
        return player && player->IsInWorld() && player->GetSession() && !player->GetSession()->IsBot();
    }

    bool BracketOf(Battleground const* bgTemplate, Player const* player, BattlegroundBracketId& bracket)
    {
        PvPDifficultyEntry const* entry = GetBattlegroundBracketByLevel(bgTemplate->GetMapId(), player->getLevel());
        if (!entry)
            return false;
        bracket = entry->GetBracketId();
        return true;
    }

    Battleground* TemplateFor(BattlegroundQueueTypeId queue)
    {
        return sBattlegroundMgr->GetBattlegroundTemplate(BattlegroundMgr::BGTemplateId(queue));
    }

    void FinishTeleport(Player* bot)
    {
        if (bot->IsBeingTeleported())
            bot->GetSession()->FinalizeBotTeleport();
    }

    // The leave-queue half of WorldSession::HandleBattleFieldPortOpcode.
    void LeaveQueue(Player* bot, BattlegroundQueueTypeId queue)
    {
        BattlegroundQueue& bgQueue = sBattlegroundMgr->GetBattlegroundQueue(queue);
        GroupQueueInfo ginfo;
        bool const queued = bgQueue.GetPlayerGroupInfoData(bot->GetGUID(), &ginfo);

        bot->RemoveBattlegroundQueueId(queue);
        if (!queued)
            return;
        bgQueue.RemovePlayer(bot->GetGUID(), true);

        Battleground* bgTemplate = TemplateFor(queue);
        BattlegroundBracketId bracket;
        if (!ginfo.ArenaType && bgTemplate && BracketOf(bgTemplate, bot, bracket))
            sBattlegroundMgr->ScheduleQueueUpdate(ginfo.ArenaMatchmakerRating, ginfo.ArenaType, queue,
                bgTemplate->GetTypeID(), bracket);
    }

    // The enter-battle half of WorldSession::HandleBattleFieldPortOpcode.
    void AcceptInvite(Player* bot, BattlegroundQueueTypeId queue)
    {
        if (bot->IsBeingTeleported())
            return;

        BattlegroundQueue& bgQueue = sBattlegroundMgr->GetBattlegroundQueue(queue);
        GroupQueueInfo ginfo;
        if (!bgQueue.GetPlayerGroupInfoData(bot->GetGUID(), &ginfo) || !ginfo.IsInvitedToBGInstanceGUID)
            return;

        BattlegroundTypeId bgTypeId = BattlegroundMgr::BGTemplateId(queue);
        Battleground* bg = sBattlegroundMgr->GetBattleground(ginfo.IsInvitedToBGInstanceGUID,
            bgTypeId == BattlegroundTypeId::BATTLEGROUND_AA ? BattlegroundTypeId::BATTLEGROUND_TYPE_NONE : bgTypeId);
        if (!bg)
            return;
        bgTypeId = bg->GetTypeID();

        if (!ginfo.ArenaType && (!bot->CanJoinToBattleground(bg) || bot->getLevel() > bg->GetMaxLevel()))
        {
            LeaveQueue(bot, queue);
            return;
        }

        if (!bot->InBattleground())
            bot->SetBattlegroundEntryPoint();

        if (!bot->IsAlive())
        {
            bot->ResurrectPlayer(1.0f);
            bot->SpawnCorpseBones();
        }
        if (bot->IsInFlight())
        {
            bot->GetMotionMaster()->MovementExpired();
            bot->CleanupAfterTaxiFlight();
        }

        bgQueue.RemovePlayer(bot->GetGUID(), false);
        if (Battleground* current = bot->GetBattleground())
            current->RemovePlayerAtLeave(bot->GetGUID(), false, true);

        bot->SetBattlegroundId(bg->GetInstanceID(), bgTypeId);
        bot->SetBGTeam(ginfo.Team);
        sBattlegroundMgr->SendToBattleground(bot, ginfo.IsInvitedToBGInstanceGUID, bgTypeId);
        FinishTeleport(bot);

        SF_LOG_INFO("modules", "[mod-playerbots] Bot '%s' entered %s %u.", bot->GetName().c_str(),
            bg->isArena() ? "arena" : "battleground", bg->GetInstanceID());
    }

    // The solo half of WorldSession::HandleBattlemasterJoinOpcode.
    bool JoinBattleground(Player* bot, BattlegroundQueueTypeId queue)
    {
        Battleground* bgTemplate = TemplateFor(queue);
        if (!bgTemplate || bot->InBattleground() || bot->InBattlegroundQueue() || bot->isUsingLfg())
            return false;
        if (!bot->CanJoinToBattleground(bgTemplate) || !bot->HasFreeBattlegroundQueueId())
            return false;

        PvPDifficultyEntry const* bracketEntry = GetBattlegroundBracketByLevel(bgTemplate->GetMapId(), bot->getLevel());
        if (!bracketEntry)
            return false;

        BattlegroundTypeId const bgTypeId = bgTemplate->GetTypeID();
        BattlegroundQueue& bgQueue = sBattlegroundMgr->GetBattlegroundQueue(queue);
        GroupQueueInfo* ginfo = bgQueue.AddGroup(bot, nullptr, bgTypeId, bracketEntry, 0, false, false, 0, 0);
        bot->AddBattlegroundQueueId(queue);
        bot->AddBattlegroundQueueJoinTime(bgTypeId, ginfo->JoinTime);
        sBattlegroundMgr->ScheduleQueueUpdate(0, 0, queue, bgTypeId, bracketEntry->GetBracketId());
        return true;
    }

    // WorldSession::HandleBattlemasterJoinArena for a group of bots.
    bool JoinArena(Player* leader, Group* group, uint8 arenaType)
    {
        Battleground* bgTemplate = sBattlegroundMgr->GetBattlegroundTemplate(BattlegroundTypeId::BATTLEGROUND_AA);
        if (!bgTemplate)
            return false;

        BattlegroundTypeId const bgTypeId = bgTemplate->GetTypeID();
        BattlegroundQueueTypeId const queue = BattlegroundMgr::BGQueueTypeId(bgTypeId, arenaType);
        PvPDifficultyEntry const* bracketEntry = GetBattlegroundBracketByLevel(bgTemplate->GetMapId(), leader->getLevel());
        if (!bracketEntry)
            return false;

        if (group->CanJoinBattlegroundQueue(bgTemplate, queue, arenaType, arenaType, true,
            ArenaTeam::GetSlotByType(arenaType)) != GroupJoinBattlegroundResult::ERR_BATTLEGROUND_NONE)
            return false;

        // Same ratings the core gives every team.
        uint32 const rating = 1;
        BattlegroundQueue& bgQueue = sBattlegroundMgr->GetBattlegroundQueue(queue);
        GroupQueueInfo* ginfo = bgQueue.AddGroup(leader, group, bgTypeId, bracketEntry, arenaType, true, false, rating, rating);
        for (GroupReference* itr = group->GetFirstMember(); itr != nullptr; itr = itr->next())
        {
            Player* member = itr->GetSource();
            if (!member)
                continue;
            member->AddBattlegroundQueueId(queue);
            member->AddBattlegroundQueueJoinTime(bgTypeId, ginfo->JoinTime);
        }
        sBattlegroundMgr->ScheduleQueueUpdate(rating, arenaType, queue, bgTypeId, bracketEntry->GetBracketId());
        return true;
    }

    // A random bot with nothing better to do.
    // Test bots only fill a battleground the GM test command asked for.
    bool IsFreeBot(uint64 guid, Player*& bot, bool allowTestBots = false)
    {
        if (!sPlayerbotMgr->IsRandomBot(guid) || (sPlayerbotMgr->IsTestBot(guid) && !allowTestBots))
            return false;
        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
        bot = ai ? ai->GetBot() : nullptr;
        if (!bot || !bot->IsInWorld() || ai->IsClientControlled() || ai->IsQuestTesting()
            || sPlayerbotMgr->IsInitPending(guid))
            return false;
        if (bot->GetGroup() || bot->InBattleground() || bot->InBattlegroundQueue() || bot->isUsingLfg())
            return false;
        if (bot->IsBeingTeleported() || bot->IsInCombat() || !bot->IsAlive() || bot->GetMap()->Instanceable())
            return false;
        return true;
    }

    void CollectDemand(std::set<Demand>& battlegrounds, std::set<Demand>& arenas)
    {
        SessionMap const& sessions = sWorld->GetAllSessions();
        for (SessionMap::const_iterator itr = sessions.begin(); itr != sessions.end(); ++itr)
        {
            Player* player = itr->second ? itr->second->GetPlayer() : nullptr;
            if (!IsRealPlayer(player))
                continue;

            for (uint32 slot = 0; slot < PLAYER_MAX_BATTLEGROUND_QUEUES; ++slot)
            {
                BattlegroundQueueTypeId const queue = player->GetBattlegroundQueueTypeId(slot);
                if (queue == BATTLEGROUND_QUEUE_NONE)
                    continue;
                Battleground* bgTemplate = TemplateFor(queue);
                Demand demand;
                demand.queue = queue;
                if (!bgTemplate || !BracketOf(bgTemplate, player, demand.bracket))
                    continue;
                (BattlegroundMgr::BGArenaType(queue) ? arenas : battlegrounds).insert(demand);
            }

            // A battleground in play keeps its queue alive, so leavers are replaced.
            Battleground* bg = player->GetBattleground();
            if (bg && !bg->isArena() && bg->GetStatus() != STATUS_WAIT_LEAVE)
            {
                Demand demand;
                demand.queue = BattlegroundMgr::BGQueueTypeId(bg->GetTypeID(), 0);
                demand.bracket = bg->GetBracketId();
                battlegrounds.insert(demand);
            }
        }
    }

    // Logs a battleground bot in on top of the pool, unless there are enough of them.
    void LogInExtraBot(bool alliance, PvPDifficultyEntry const* bracket)
    {
        if (extraBots.size() >= sPlayerbotMgr->GetJoinBgExtraBots())
            return;
        uint64 const guid = sPlayerbotMgr->SpawnBattlegroundBot(alliance, uint8(bracket->minLevel), uint8(bracket->maxLevel));
        if (!guid)
            return;
        ExtraBot& extra = extraBots[guid];
        extra.alliance = alliance;
        extra.minLevel = uint8(bracket->minLevel);
        extra.maxLevel = uint8(bracket->maxLevel);
        extra.neededMs = getMSTime();
    }

    void FillBattleground(Demand const& demand, std::vector<uint64> const& guids)
    {
        Battleground* bgTemplate = TemplateFor(demand.queue);
        if (!bgTemplate || DisableMgr::IsDisabledFor(DISABLE_TYPE_BATTLEGROUND, uint32(bgTemplate->GetTypeID()), nullptr))
            return;

        uint32 const perTeam = std::min(bgTemplate->GetMaxPlayersPerTeam(), sPlayerbotMgr->GetJoinBgMaxPerTeam());
        bool const forced = IsForced(demand);

        // Bots already queued here or fighting in one of these count toward the side. Those in
        // another battleground do not: two may be wanted at the same time.
        uint32 alliance = 0;
        uint32 horde = 0;
        for (uint64 guid : guids)
        {
            PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
            Player* bot = ai ? ai->GetBot() : nullptr;
            if (!bot || !bot->IsInWorld())
                continue;
            Battleground* bg = bot->GetBattleground();
            bool const playing = bg && !bg->isArena() && bg->GetBracketId() == demand.bracket
                && BattlegroundMgr::BGQueueTypeId(bg->GetTypeID(), 0) == demand.queue;
            if (!playing && bot->GetBattlegroundQueueIndex(demand.queue) >= PLAYER_MAX_BATTLEGROUND_QUEUES)
                continue;
            (bot->GetTeam() == ALLIANCE ? alliance : horde) += 1;
        }

        for (uint64 guid : guids)
        {
            if (alliance >= perTeam && horde >= perTeam)
                break;

            Player* bot = nullptr;
            if (!IsFreeBot(guid, bot, forced))
                continue;
            uint32& side = bot->GetTeam() == ALLIANCE ? alliance : horde;
            if (side >= perTeam)
                continue;
            BattlegroundBracketId bracket;
            if (!BracketOf(bgTemplate, bot, bracket) || bracket != demand.bracket)
                continue;
            if (JoinBattleground(bot, demand.queue))
                ++side;
        }

        // Too few bots of this level: log more in, one a side each time.
        PvPDifficultyEntry const* bracketEntry = GetBattlegroundBracketById(bgTemplate->GetMapId(), demand.bracket);
        if (!bracketEntry || !sPlayerbotMgr->GetJoinBgExtraBots())
            return;
        for (bool isAlliance : { true, false })
        {
            uint32 side = isAlliance ? alliance : horde;
            for (auto& entry : extraBots)
            {
                if (entry.second.alliance != isAlliance || entry.second.minLevel != bracketEntry->minLevel)
                    continue;
                entry.second.neededMs = getMSTime();
                // On its way: logging in or being geared.
                Player* bot = ObjectAccessor::FindPlayer(entry.first);
                if (!bot || !bot->IsInWorld() || sPlayerbotMgr->IsInitPending(entry.first))
                    ++side;
            }
            if (side < perTeam)
                LogInExtraBot(isAlliance, bracketEntry);
        }
    }

    // Battleground bots log out once they are neither playing nor of use.
    void ReleaseExtraBots()
    {
        for (auto itr = extraBots.begin(); itr != extraBots.end();)
        {
            uint64 const guid = itr->first;
            if (sPlayerbotMgr->IsLoginPending(guid))
            {
                ++itr;
                continue;
            }
            PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
            Player* bot = ai ? ai->GetBot() : nullptr;
            if (!bot)
            {
                itr = extraBots.erase(itr); // the login failed, or a GM removed it
                continue;
            }
            if (!bot->IsInWorld() || bot->IsBeingTeleported() || bot->InBattleground() || bot->InBattlegroundQueue()
                || bot->GetGroup() || sPlayerbotMgr->IsInitPending(guid))
                itr->second.neededMs = getMSTime();
            else if (getMSTimeDiff(itr->second.neededMs, getMSTime()) > EXTRA_BOT_IDLE_MS)
            {
                sPlayerbotMgr->RemoveBot(guid);
                itr = extraBots.erase(itr);
                continue;
            }
            ++itr;
        }
    }

    // A healer and damage dealers of different classes as far as there are; empty when that is
    // not to be had. Anyone goes when it cannot get better.
    std::vector<Player*> ArenaTeamOf(std::vector<Player*> const& bots, size_t size, bool anyone)
    {
        std::vector<Player*> team;
        if (bots.size() < size)
            return team;
        for (Player* bot : bots)
            if (BotRotation::IsHealerSpec(bot))
            {
                team.push_back(bot);
                break;
            }
        if (team.empty() && !anyone)
            return team;
        for (bool const newClass : { true, false })
            for (Player* bot : bots)
            {
                if (team.size() >= size)
                    return team;
                bool const taken = std::find(team.begin(), team.end(), bot) != team.end();
                bool const twice = std::any_of(team.begin(), team.end(),
                    [bot](Player* mate) { return mate->getClass() == bot->getClass(); });
                if (!taken && !BotRotation::IsHealerSpec(bot) && (!newClass || !twice))
                    team.push_back(bot);
            }
        if (team.size() < size)
            team.clear();
        return team;
    }

    void FillArena(Demand const& demand, std::vector<uint64> const& guids)
    {
        uint8 const arenaType = BattlegroundMgr::BGArenaType(demand.queue);
        Battleground* bgTemplate = sBattlegroundMgr->GetBattlegroundTemplate(BattlegroundTypeId::BATTLEGROUND_AA);
        if (!arenaType || !bgTemplate)
            return;

        // One bot team waiting in (or playing from) this queue is enough; two for a match among bots.
        uint32 teams = 0;
        for (uint32 lowGuid : arenaGroups)
        {
            Group* group = sGroupMgr->GetGroupByGUID(lowGuid);
            Player* leader = group ? ObjectAccessor::FindPlayer(group->GetLeaderGUID()) : nullptr;
            Battleground const* playing = leader && leader->InBattleground() ? leader->GetBattleground() : nullptr;
            if (leader && (leader->GetBattlegroundQueueIndex(demand.queue) < PLAYER_MAX_BATTLEGROUND_QUEUES
                || (playing && playing->GetArenaType() == arenaType)))
                ++teams;
        }
        if (teams >= (IsForced(demand) ? 2u : 1u))
            return;

        // Same faction and bracket, as CanJoinBattlegroundQueue demands of a team.
        std::vector<Player*> free[2];
        for (uint64 guid : guids)
        {
            Player* bot = nullptr;
            if (!IsFreeBot(guid, bot) || !bot->CanJoinToBattleground(bgTemplate))
                continue;
            BattlegroundBracketId bracket;
            if (BracketOf(bgTemplate, bot, bracket) && bracket == demand.bracket)
                free[bot->GetTeam() == ALLIANCE ? 0 : 1].push_back(bot);
        }
        bool const canLogIn = sPlayerbotMgr->GetJoinBgExtraBots() != 0;
        std::vector<Player*> team;
        for (std::vector<Player*> const& side : free)
        {
            team = ArenaTeamOf(side, arenaType, !canLogIn || side.size() >= arenaType + ARENA_CHOICE);
            if (!team.empty())
                break;
        }
        if (team.empty())
        {
            // Too few, or no healer among them: log another one in.
            PvPDifficultyEntry const* bracketEntry = GetBattlegroundBracketById(bgTemplate->GetMapId(), demand.bracket);
            if (canLogIn && bracketEntry)
                LogInExtraBot(free[0].size() >= free[1].size(), bracketEntry);
            return;
        }

        Group* group = new Group;
        if (!group->Create(team.front()))
        {
            delete group;
            return;
        }
        sGroupMgr->AddGroup(group);
        for (size_t i = 1; i < team.size(); ++i)
            group->AddMember(team[i]);

        if (group->GetMembersCount() != arenaType || !JoinArena(team.front(), group, arenaType))
        {
            group->Disband();
            return;
        }

        arenaGroups.insert(group->GetLowGUID());
        SF_LOG_INFO("modules", "[mod-playerbots] Queued a %uv%u arena team of bots led by '%s'.",
            uint32(arenaType), uint32(arenaType), team.front()->GetName().c_str());
    }

    // Bot arena teams break up once they are neither playing nor queued for a real player.
    void DisbandIdleArenaTeams(std::set<Demand> const& arenas)
    {
        for (auto itr = arenaGroups.begin(); itr != arenaGroups.end();)
        {
            Group* group = sGroupMgr->GetGroupByGUID(*itr);
            bool busy = false;
            if (group)
            {
                std::vector<Player*> members;
                for (GroupReference* ref = group->GetFirstMember(); ref != nullptr; ref = ref->next())
                    if (Player* member = ref->GetSource())
                        members.push_back(member);

                for (Player* member : members)
                {
                    if (member->InBattleground() || member->IsBeingTeleported())
                    {
                        busy = true;
                        continue;
                    }

                    for (uint32 slot = 0; slot < PLAYER_MAX_BATTLEGROUND_QUEUES; ++slot)
                    {
                        BattlegroundQueueTypeId const queue = member->GetBattlegroundQueueTypeId(slot);
                        if (queue == BATTLEGROUND_QUEUE_NONE)
                            continue;
                        Battleground* bgTemplate = TemplateFor(queue);
                        Demand demand;
                        demand.queue = queue;
                        // Invited, or the real player is still waiting: stay. Otherwise leave the queue.
                        if (member->IsInvitedForBattlegroundQueueType(queue)
                            || (bgTemplate && BracketOf(bgTemplate, member, demand.bracket) && arenas.count(demand)))
                            busy = true;
                        else
                            LeaveQueue(member, queue);
                    }
                }
            }

            if (busy)
            {
                ++itr;
                continue;
            }
            if (group)
                group->Disband();
            itr = arenaGroups.erase(itr);
        }
    }

    bool HasRealPlayer(Battleground const* bg)
    {
        for (auto const& kv : bg->GetPlayers())
            if (IsRealPlayer(ObjectAccessor::FindPlayer(kv.first)))
                return true;
        return false;
    }

    // Invitations, the way out of a finished match, and queues nobody needs any more.
    void UpdateBot(Player* bot, bool randomBot, std::set<Demand> const& battlegrounds, std::set<Demand> const& arenas)
    {
        if (Battleground* bg = bot->GetBattleground())
        {
            // The teleport out of (or into) a battleground has no client to acknowledge it.
            FinishTeleport(bot);
            // Out when the match is over, and out of a battleground the last real
            // player has left: bots alone there would sit frozen until it timed out.
            bool const over = bg->GetStatus() == STATUS_WAIT_LEAVE;
            Demand mine;
            mine.queue = BattlegroundMgr::BGQueueTypeId(bg->GetTypeID(), 0);
            mine.bracket = bg->GetBracketId();
            bool const deserted = !bg->isArena() && bg->GetElapsedTime() > EMPTY_BG_GRACE_MS && !HasRealPlayer(bg)
                && !IsForced(mine);
            if ((over || deserted) && bot->GetMap()->IsBattlegroundOrArena()
                && !bot->IsBeingTeleported())
            {
                bot->LeaveBattleground();
                FinishTeleport(bot);
                if (!over)
                    bot->RemoveAurasDueToSpell(SPELL_DESERTER);
            }
        }
        else if (bot->GetMap()->IsBattlegroundOrArena())
            FinishTeleport(bot);

        for (uint32 slot = 0; slot < PLAYER_MAX_BATTLEGROUND_QUEUES; ++slot)
        {
            BattlegroundQueueTypeId const queue = bot->GetBattlegroundQueueTypeId(slot);
            if (queue == BATTLEGROUND_QUEUE_NONE)
                continue;

            if (bot->IsInvitedForBattlegroundQueueType(queue))
            {
                AcceptInvite(bot, queue);
                return;
            }

            // A bot queued by its group leader stays queued; a fill bot leaves
            // when the real player it queued for is gone.
            if (!randomBot || bot->GetGroup())
                continue;
            Battleground* bgTemplate = TemplateFor(queue);
            Demand demand;
            demand.queue = queue;
            if (!bgTemplate || !BracketOf(bgTemplate, bot, demand.bracket))
                continue;
            std::set<Demand> const& wanted = BattlegroundMgr::BGArenaType(queue) ? arenas : battlegrounds;
            if (!wanted.count(demand))
                LeaveQueue(bot, queue);
        }
    }
}

void BotBattlegrounds::Update(uint32 diff)
{
    updateTimer += diff;
    if (updateTimer < UPDATE_INTERVAL)
        return;
    updateTimer = 0;
    BotBgCalls::Cleanup();

    std::vector<uint64> guids;
    sPlayerbotMgr->GetBotGuids(guids);
    if (guids.empty() && !sPlayerbotMgr->GetJoinBgExtraBots())
        return;

    std::set<Demand> battlegrounds;
    std::set<Demand> arenas;
    CollectDemand(battlegrounds, arenas);
    if (!sPlayerbotMgr->IsJoinBgEnabled())
        battlegrounds.clear();
    uint32 const now = getMSTime();
    forcedDemand.erase(std::remove_if(forcedDemand.begin(), forcedDemand.end(),
        [now](std::pair<Demand, uint32> const& entry) { return int32(entry.second - now) <= 0; }), forcedDemand.end());
    for (auto const& entry : forcedDemand)
        (BattlegroundMgr::BGArenaType(entry.first.queue) ? arenas : battlegrounds).insert(entry.first);

    for (uint64 guid : guids)
    {
        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
        Player* bot = ai ? ai->GetBot() : nullptr;
        if (!bot || !bot->IsInWorld() || ai->IsClientControlled())
            continue;
        UpdateBot(bot, sPlayerbotMgr->IsRandomBot(guid), battlegrounds, arenas);
    }

    for (Demand const& demand : battlegrounds)
        FillBattleground(demand, guids);

    for (Demand const& demand : arenas)
        if (sPlayerbotMgr->IsJoinArenaEnabled() || IsForced(demand))
            FillArena(demand, guids);
    DisbandIdleArenaTeams(arenas);
    ReleaseExtraBots();
}

std::string BotBattlegrounds::Force(uint32 bgTypeId, uint32 level, uint32 minutes, uint8 arenaType)
{
    Battleground* bgTemplate = sBattlegroundMgr->GetBattlegroundTemplate(BattlegroundTypeId(bgTypeId));
    if (!bgTemplate || bgTemplate->isArena() != (arenaType != 0))
        return "no such battleground";
    PvPDifficultyEntry const* entry = GetBattlegroundBracketByLevel(bgTemplate->GetMapId(), level);
    if (!entry)
        return "no bracket for that level";
    Demand demand;
    demand.queue = BattlegroundMgr::BGQueueTypeId(BattlegroundTypeId(bgTypeId), arenaType);
    demand.bracket = entry->GetBracketId();
    uint32 const until = getMSTime() + std::max<uint32>(minutes, 1) * MINUTE * IN_MILLISECONDS;
    for (auto& forced : forcedDemand)
        if (!(forced.first < demand) && !(demand < forced.first))
        {
            forced.second = until;
            return "";
        }
    forcedDemand.emplace_back(demand, until);
    return "";
}

std::vector<std::string> BotBattlegrounds::Status(bool details)
{
    std::vector<uint64> guids;
    sPlayerbotMgr->GetBotGuids(guids);
    std::set<Battleground*> matches;
    uint32 queued = 0;
    for (uint64 guid : guids)
    {
        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
        Player* bot = ai ? ai->GetBot() : nullptr;
        if (!bot || !bot->IsInWorld())
            continue;
        if (Battleground* bg = bot->GetBattleground())
            matches.insert(bg);
        else if (bot->InBattlegroundQueue())
            ++queued;
    }

    std::vector<std::string> lines;
    std::ostringstream head;
    head << matches.size() << " match(es) with bots; " << queued << " bot(s) queued; " << extraBots.size()
        << " logged in for battlegrounds (at most " << sPlayerbotMgr->GetJoinBgExtraBots() << ").";
    lines.push_back(head.str());
    BotRotation::PvpCounters const& fights = BotRotation::GetPvpCounters();
    std::ostringstream fought;
    fought << "Against players since the start: " << fights.interrupts << " interrupts, " << fights.controls
        << " crowd controls, " << fights.stuns << " stuns, " << fights.slows << " slows, " << fights.escapes
        << " escapes, " << fights.freed << " freed; broke free " << fights.classBreaks << " times with a class spell, "
        << fights.trinkets << " with a trinket.";
    lines.push_back(fought.str());
    auto wearsPvp = [](Player* player)
    {
        uint32 pieces = 0;
        for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
            if (Item* item = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
                pieces += BotGearSets::IsPvpItem(item->GetTemplate());
        return pieces >= 8;
    };
    for (Battleground* bg : matches)
    {
        std::ostringstream out;
        uint32 alive[BG_TEAMS_COUNT] = { 0, 0 };
        for (auto const& entry : bg->GetPlayers())
            if (Player* player = ObjectAccessor::FindPlayer(entry.first))
                if (player->IsAlive())
                    ++alive[player->GetBGTeam() == ALLIANCE ? TEAM_ALLIANCE : TEAM_HORDE];
        out << bg->GetName() << " " << bg->GetInstanceID() << ": status " << uint32(bg->GetStatus()) << ", "
            << bg->GetElapsedTime() / IN_MILLISECONDS << " s, alive A " << alive[TEAM_ALLIANCE] << "/"
            << bg->GetPlayersCountByTeam(ALLIANCE) << " H " << alive[TEAM_HORDE] << "/" << bg->GetPlayersCountByTeam(HORDE);
        if (bg->isArena())
            out << ", " << uint32(bg->GetArenaType()) << "v" << uint32(bg->GetArenaType()) << ", dampening " << bg->GetDampening() << "%";
        if (bg->GetTypeID(true) == BattlegroundTypeId::BATTLEGROUND_SA)
        {
            BattlegroundSA* sa = static_cast<BattlegroundSA*>(bg);
            out << ", round state " << uint32(sa->GetSiegeStatus()) << ", " << (sa->Attackers == TEAM_ALLIANCE ? "Alliance" : "Horde")
                << " attacks, " << sa->GetSiegeElapsed() / IN_MILLISECONDS << " s, gates (1 whole, 3 broken) green "
                << sa->GetGateState(BG_SA_GREEN_GATE) << " blue " << sa->GetGateState(BG_SA_BLUE_GATE)
                << " red " << sa->GetGateState(BG_SA_RED_GATE) << " purple " << sa->GetGateState(BG_SA_PURPLE_GATE)
                << " yellow " << sa->GetGateState(BG_SA_YELLOW_GATE) << " ancient " << sa->GetGateState(BG_SA_ANCIENT_GATE);
            for (uint32 n = BG_SA_DEMOLISHER_1; n <= BG_SA_DEMOLISHER_8; ++n)
                if (Creature* demolisher = bg->GetBgMap()->GetCreature(bg->BgCreatures[n]))
                {
                    out << (n == BG_SA_DEMOLISHER_1 ? ", demolishers " : " ");
                    if (demolisher->IsAlive())
                        out << uint32(demolisher->GetHealthPct()) << "%" << (demolisher->GetCharmerGUID() ? " (driven)" : "");
                    else
                        out << "dead";
                }
        }
        if (bg->GetTypeID(true) == BattlegroundTypeId::BATTLEGROUND_IC)
        {
            BattlegroundIC* isle = static_cast<BattlegroundIC*>(bg);
            out << ", reinforcements A " << isle->GetReinforcements(TEAM_ALLIANCE) << " H " << isle->GetReinforcements(TEAM_HORDE)
                << ", gates (front west east) ";
            static uint32 const gates[2][3] = { { BG_IC_GO_ALLIANCE_GATE_3, BG_IC_GO_ALLIANCE_GATE_1, BG_IC_GO_ALLIANCE_GATE_2 },
                { BG_IC_GO_HORDE_GATE_1, BG_IC_GO_HORDE_GATE_2, BG_IC_GO_HORDE_GATE_3 } };
            for (uint32 side = 0; side < 2; ++side)
            {
                out << (side ? " H" : "A");
                for (uint32 const index : gates[side])
                    if (GameObject* gate = bg->GetBgMap()->GetGameObject(bg->BgObjects[index]))
                        out << " " << gate->GetGOValue()->Building.Health / 1000 << "k";
            }
            out << ", driven";
            for (uint32 n = BG_IC_NPC_KEEP_CANNON_1; n <= BG_IC_NPC_GLAIVE_THROWER_2_H; ++n)
                if (Creature* siege = bg->GetBgMap()->GetCreature(bg->BgCreatures[n]))
                    if (siege->IsAlive() && siege->GetCharmerGUID())
                        out << " " << siege->GetName() << " " << uint32(siege->GetHealthPct()) << "% ("
                            << int32(siege->GetPositionX()) << " " << int32(siege->GetPositionY()) << ")";
            out << BotBgCalls::Describe(bg);
        }
        else if (bg->GetTypeID(true) == BattlegroundTypeId::BATTLEGROUND_AV)
        {
            BattlegroundAV* av = static_cast<BattlegroundAV*>(bg);
            out << ", reinforcements A " << av->GetReinforcements(TEAM_ALLIANCE) << " H "
                << av->GetReinforcements(TEAM_HORDE) << ", captains A " << (av->IsCaptainAlive(TEAM_ALLIANCE) ? "up" : "dead")
                << " H " << (av->IsCaptainAlive(TEAM_HORDE) ? "up" : "dead") << ", nodes (base to base) ";
            for (uint32 n = 0; n < BG_AV_NODES_MAX; ++n)
            {
                BG_AV_NodeInfo const* info = av->GetNodeInfo(n);
                if (n == BG_AV_NODES_DUNBALDAR_SOUTH || n == BG_AV_NODES_ICEBLOOD_TOWER)
                    out << " | ";
                char const side = info->Owner == ALLIANCE ? 'A' : info->Owner == HORDE ? 'H' : '-';
                // Small letter: being taken by that side. x: burnt down.
                out << (info->State == POINT_DESTROYED ? 'x' : info->State == POINT_ASSAULTED ? char(std::tolower(side)) : side);
            }
        }
        else if (!bg->isArena())
            out << ", score A " << bg->GetTeamScore(TEAM_ALLIANCE) << " H " << bg->GetTeamScore(TEAM_HORDE)
                << BotBgCalls::Describe(bg);
        uint64 kills[BG_TEAMS_COUNT] = { 0, 0 }, deaths[BG_TEAMS_COUNT] = { 0, 0 }, damage[BG_TEAMS_COUNT] = { 0, 0 },
            healing[BG_TEAMS_COUNT] = { 0, 0 };
        std::ostringstream each;
        for (auto itr = bg->GetPlayerScoresBegin(); itr != bg->GetPlayerScoresEnd(); ++itr)
            if (Player* player = ObjectAccessor::FindPlayer(itr->first))
            {
                uint32 const side = player->GetBGTeam() == ALLIANCE ? TEAM_ALLIANCE : TEAM_HORDE;
                kills[side] += itr->second->KillingBlows;
                deaths[side] += itr->second->Deaths;
                damage[side] += itr->second->DamageDone;
                healing[side] += itr->second->HealingDone;
                each << " " << player->GetName() << "(" << (side == TEAM_ALLIANCE ? "A " : "H ") << uint32(player->getClass())
                    << "/" << player->GetTalentSpecialization(player->GetActiveSpec()) << " " << itr->second->KillingBlows << "/"
                    << itr->second->Deaths << " " << itr->second->DamageDone / 1000 << "k " << itr->second->HealingDone / 1000 << "k "
                    << uint32(player->GetAverageItemLevel()) << (wearsPvp(player) ? " pvp" : " raid") << " "
                    << int32(player->GetTotalAuraMultiplier(SPELL_AURA_MOD_HEALING_PCT) * 100.0f) << "%)";
            }
        out << ", kills A " << kills[TEAM_ALLIANCE] << " H " << kills[TEAM_HORDE] << ", deaths A " << deaths[TEAM_ALLIANCE]
            << " H " << deaths[TEAM_HORDE] << ", damage A " << damage[TEAM_ALLIANCE] / 1000 << "k H " << damage[TEAM_HORDE] / 1000
            << "k, healing A " << healing[TEAM_ALLIANCE] / 1000 << "k H " << healing[TEAM_HORDE] / 1000 << "k";
        lines.push_back(out.str());
        if (details)
            lines.push_back("Players (side class/spec kills/deaths damage healing, item level and set worn, healing taken):" + each.str());
    }
    return lines;
}

bool BotBattlegrounds::IsForcedBattleground(Battleground const* bg)
{
    if (!bg)
        return false;
    Demand demand;
    demand.queue = BattlegroundMgr::BGQueueTypeId(bg->GetTypeID(), bg->GetArenaType());
    demand.bracket = bg->GetBracketId();
    return IsForced(demand);
}
