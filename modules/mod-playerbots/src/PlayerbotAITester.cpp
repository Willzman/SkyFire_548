/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - the play-tester half of PlayerbotAI.
*
* Passive: while a bot quests on its own it watches for server problems (a
* quest that stops advancing, a kill without credit, a spell that never
* casts) and records them in BotFindings.
*
* Directed: StartQuestTest plays one quest from its starter to the turn-in
* and reports pass / fail / skipped, with the step that failed, to BotTestMgr.
*/

#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#include "BotFindings.h"
#include "BotSpawnIndex.h"
#include "BotTeleportMaps.h"
#include "BotTestMgr.h"
#include "Bag.h"
#include "Item.h"
#include "engine/BotMovement.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "DBCStores.h"
#include "DisableMgr.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "GossipDef.h"
#include "Group.h"
#include "Log.h"
#include "MotionMaster.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"
#include "World.h"
#include "WorldSession.h"
#include "CellImpl.h"
#include <functional>
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"

#include <cmath>
#include <sstream>

namespace
{
    uint32 const QUEST_WATCH_INTERVAL = 15 * IN_MILLISECONDS;
    // AC QuestLevelRules.h QUEST_MAX_LEVELS_ABOVE_BOT.
    int32 const BOT_QUEST_MAX_LEVELS_ABOVE = 3;
    // BotFindings::GetQuestTrouble from which a quest is left alone.
    uint32 const BOT_QUEST_TROUBLE = 10;
    // Directed test: time to find, reach and use a starter or ender.
    uint32 const TEST_GIVER_MISSING_MS = 20 * IN_MILLISECONDS;
    uint32 const TEST_GIVER_TIMEOUT_MS = 2 * MINUTE * IN_MILLISECONDS;
    uint32 const TEST_TOTAL_TIMEOUT_MS = 30 * MINUTE * IN_MILLISECONDS;
    // A test walks this far and teleports beyond it.
    float const TEST_WALK_DISTANCE = 150.0f;
    float const GIVER_SEARCH_RANGE = 60.0f;
    uint8 const SPELL_FAIL_LIMIT = 8;
    uint8 const SPELL_HAS_CAST = 0xFF;
    uint32 const TRAVEL_STUCK_MS = 20 * IN_MILLISECONDS;
    uint32 const SOLO_REVIVE_MS = 30 * IN_MILLISECONDS;
    // Deaths less than this apart count as one streak.
    uint32 const SOLO_DEATH_STREAK_MS = 5 * MINUTE * IN_MILLISECONDS;
    // A graveyard farther than this is not gone to (the hearth point is used).
    float const SOLO_GRAVEYARD_MAX_DIST = 1500.0f;
    // Quests with an objective this close to where the bot died three times are dropped.
    float const SOLO_DEATH_QUEST_RANGE = 200.0f;
    // Three deaths in a row mark a danger zone of SOLO_DEATH_QUEST_RANGE: its quests wait
    // until the bot is this many levels higher, or this long. Dropping them for 30 minutes
    // was not enough: Keluri took the Jintha'Alor chain back and died three times in a row
    // there 107 times in six hours.
    uint8 const SOLO_DANGER_ZONE_LEVELS = 2;
    uint32 const SOLO_DANGER_ZONE_MS = 2 * HOUR * IN_MILLISECONDS;
    uint32 const SOLO_DANGER_ZONE_CHECK_MS = 30 * IN_MILLISECONDS;
    // A creature that gives scripted credit is travelled to only this close by:
    // credit entries are shared, and the same script sits on creatures zones away.
    float const SCRIPT_SOURCE_TRAVEL_DIST = 800.0f;
    // A bot rebinds its hearth to a quest giver this far from the old point.
    float const HEARTH_REBIND_DISTANCE = 150.0f;
    // Turn-in travel: how close counts as arrived, how long to wait there for
    // the ender (AI ticks), and how many trips in a row that bring the bot no
    // closer than ENDER_TRIP_PROGRESS yards to make before giving up. A fight on
    // the way ends a trip, so trips that got closer do not count.
    float const ENDER_ARRIVED_RANGE = 5.0f;
    uint32 const ENDER_WAIT_TICKS = 20;
    uint32 const ENDER_MAX_TRIPS = 3;
    // A bot with no quests anywhere grinds at one place this long, within this of it.
    uint32 const GRIND_SITE_MS = 45 * MINUTE * IN_MILLISECONDS;
    float const GRIND_SITE_RANGE = 250.0f;
    float const ENDER_TRIP_PROGRESS = 10.0f;
    // Trips a fight cut short before giving up all the same.
    uint32 const ENDER_MAX_FOUGHT_TRIPS = 10;
    // A quest given up on as stalled is picked up again after this long.
    uint32 const BOT_ABANDON_RETRY_MS = 30 * MINUTE * IN_MILLISECONDS;
    // Failed casts further apart than this are not "in a row".
    uint32 const SPELL_FAIL_WINDOW_MS = 30 * IN_MILLISECONDS;
    // A bot this close to an objective spawn was on site when its quest stalled.
    float const STALL_SITE_RANGE = 150.0f;
    // A solo bot keeps this many quest log slots free for the quests where it is.
    uint32 const QUEST_LOG_FREE_SLOTS = 3;
    // An objective farther than this (same map) makes a quest a candidate to drop.
    float const QUEST_ROOM_FAR = 1500.0f;
    uint32 const TEST_MAX_DEATHS = 3;
    // PlayerbotAI pulls quest mobs from this far (BOT_QUEST_HUNT_RADIUS).
    float const QUEST_HUNT_RADIUS = 40.0f;
    float const QUEST_LIVE_SEARCH = 150.0f; // for a living objective mob, once the hunt radius is cleared
    uint32 const QUEST_LIVE_INTERVAL = 4 * IN_MILLISECONDS;

    // A kill objective is spawned when its creature, or one that credits it, is.
    bool KillObjectiveHasSpawn(uint32 entry)
    {
        if (sBotSpawnIndex->HasSpawn(entry, false))
            return true;
        for (uint32 source : sBotSpawnIndex->GetKillCreditSources(entry))
            if (sBotSpawnIndex->HasSpawn(source, false))
                return true;
        return false;
    }

    // Quests the player hands in to themselves have no ender creature or object.
    bool IsSelfTurnIn(Quest const* quest)
    {
        return quest->HasFlag(QUEST_FLAGS_AUTOCOMPLETE) || quest->HasFlag(QUEST_FLAGS_PLAYER_CAST_COMPLETE);
    }

    uint64 ObjectiveKey(uint32 questId, uint8 index)
    {
        return (uint64(questId) << 8) | index;
    }

    uint16 ObjectiveNeed(QuestObjective const* objective)
    {
        return uint16(objective->Amount > 0 ? objective->Amount : 1);
    }

    std::string EntryLabel(uint32 entry, bool gameobject)
    {
        std::ostringstream out;
        out << entry;
        if (gameobject)
        {
            if (GameObjectTemplate const* object = sObjectMgr->GetGameObjectTemplate(entry))
                out << " '" << object->name << '\'';
        }
        else if (CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(entry))
            out << " '" << creature->Name << '\'';
        return out.str();
    }

    // Why CanTakeQuest refuses, in the order a player would run into it. The
    // quest's own log state and the level can be left out: a test resets the
    // first and may change the second.
    std::string TakeQuestRefusal(Player* bot, Quest const* quest, bool checkStatus = true, bool checkLevel = true)
    {
        if (checkStatus && !bot->SatisfyQuestStatus(quest, false))
            return "the bot already has or has finished the quest";
        if (!bot->SatisfyQuestClass(quest, false))
            return "wrong class";
        if (!bot->SatisfyQuestRace(quest, false))
            return "wrong race or faction";
        if (checkLevel && !bot->SatisfyQuestLevel(quest, false))
        {
            std::ostringstream out;
            out << "wrong level (bot " << uint32(bot->getLevel()) << ", quest needs " << quest->GetMinLevel() << ')';
            return out.str();
        }
        if (!bot->SatisfyQuestPreviousQuest(quest, false))
        {
            std::ostringstream out;
            out << "an earlier quest of the chain is not done";
            if (quest->GetPrevQuestId())
                out << " (quest " << std::abs(quest->GetPrevQuestId()) << ')';
            return out.str();
        }
        if (!bot->SatisfyQuestSkill(quest, false))
            return "missing profession skill";
        if (!bot->SatisfyQuestReputation(quest, false))
            return "missing reputation";
        if (!bot->SatisfyQuestExclusiveGroup(quest, false))
            return "an exclusive alternative of the quest was taken";
        if (!bot->SatisfyQuestNextChain(quest, false) || !bot->SatisfyQuestPrevChain(quest, false))
            return "another quest of the chain is in the way";
        if (!bot->SatisfyQuestDay(quest, false) || !bot->SatisfyQuestWeek(quest, false)
            || !bot->SatisfyQuestMonth(quest, false) || !bot->SatisfyQuestSeasonal(quest, false))
            return "daily, weekly or seasonal quest already done";
        if (!bot->SatisfyQuestConditions(quest, false))
            return "a condition of the quest is not met";
        return std::string();
    }
}

// ---------------------------------------------------------------------------
// Quest hand-in / pick-up, as the client opcode handlers do them
// ---------------------------------------------------------------------------

bool PlayerbotAI::AcceptQuest(Quest const* quest, Object* giver)
{
    if (!_bot || !quest || !giver)
        return false;

    uint32 const questId = quest->GetQuestId();
    if (!giver->hasQuest(questId) || !_bot->CanInteractWithQuestGiver(giver))
        return false;
    if (!_bot->CanTakeQuest(quest, false) || !_bot->CanAddQuest(quest, false))
        return false;

    _bot->AddQuest(quest, giver);
    if (_bot->CanCompleteQuest(questId))
        _bot->CompleteQuest(questId);

    if (GameObject* object = giver->ToGameObject())
        object->AI()->QuestAccept(_bot, quest);
    else if (giver->GetTypeId() == TypeID::TYPEID_ITEM || giver->GetTypeId() == TypeID::TYPEID_CONTAINER)
    {
        Item* item = static_cast<Item*>(giver);
        // As HandleQuestgiverAcceptQuestOpcode: the item that started the quest is
        // used up, unless the quest asks for that item back.
        bool destroyItem = true;
        for (QuestObjective const* objective : quest->m_questObjectives)
            if (objective && objective->Type == QUEST_OBJECTIVE_TYPE_ITEM && objective->ObjectId == item->GetEntry()
                && item->GetTemplate()->MaxCount > 0)
            {
                destroyItem = false;
                break;
            }
        if (destroyItem)
            _bot->DestroyItem(item->GetBagSlot(), item->GetSlot(), true);
    }

    if (_bot->PlayerTalkClass)
        _bot->PlayerTalkClass->SendCloseGossip();
    if (quest->GetSrcSpell() > 0)
        _bot->CastSpell(_bot, quest->GetSrcSpell(), true);

    if (_bot->GetQuestStatus(questId) != QUEST_STATUS_NONE || _bot->IsQuestRewarded(questId))
        return true;

    sBotFindings->Record(BotFindingType::QuestAcceptFailed, questId, 0, _bot,
        "every check passed but the quest did not enter the log");
    // Not offered again this session, or the bot would retry it every tick.
    MarkQuestAbandoned(questId, true);
    return false;
}

bool PlayerbotAI::TurnInQuest(Quest const* quest, Object* giver)
{
    if (!_bot || !quest || !giver)
        return false;

    uint32 const questId = quest->GetQuestId();
    if (!giver->hasInvolvedQuest(questId) || !_bot->CanInteractWithQuestGiver(giver))
        return false;
    if (_bot->GetQuestStatus(questId) != QUEST_STATUS_COMPLETE)
        return false;

    uint32 const reward = BestRewardItem(quest);
    if (!_bot->CanRewardQuest(quest, reward, false))
        return false;

    _bot->RewardQuest(quest, reward, giver, true);
    RebindHearthHere();

    // RewardQuest may have despawned the quest giver's quest state; the script
    // hooks still get the object the bot talked to.
    if (Creature* creature = giver->ToCreature())
    {
        if (!sScriptMgr->OnQuestReward(_bot, creature, quest, reward))
            creature->AI()->sQuestReward(_bot, quest, reward);
    }
    else if (GameObject* object = giver->ToGameObject())
    {
        if (!sScriptMgr->OnQuestReward(_bot, object, quest, reward))
            object->AI()->QuestReward(_bot, quest, reward);
    }

    if (_bot->GetQuestStatus(questId) != QUEST_STATUS_COMPLETE)
    {
        _enderTrips.erase(questId);
        _enderWaits.erase(questId);
        _enderBestDist.erase(questId);
        _enderFoughtTrips.erase(questId);
        return true;
    }

    sBotFindings->Record(BotFindingType::QuestTurnInFailed, questId, 0, _bot,
        "every check passed but the quest stayed complete in the log");
    if (!IsQuestTesting() && sPlayerbotMgr->ShouldAbandonStalledQuests())
        AbandonQuest(questId);
    return false;
}

// A failed quest (a dead escort, a timer run out) never completes: drop it, so
// the slot is free and the stall clock does not wait on it.
bool PlayerbotAI::IsQuestWorthTaking(Quest const* quest) const
{
    if (!_bot || !quest)
        return false;
    if (_bot->GetGroup())
        return true;

    int32 const botLevel = int32(_bot->getLevel());
    int32 const questLevel = _bot->GetQuestLevel(quest);
    if (botLevel > questLevel + int32(sWorld->getIntConfig(WorldIntConfigs::CONFIG_QUEST_LOW_LEVEL_HIDE_DIFF)))
        return false;
    if (questLevel > botLevel + BOT_QUEST_MAX_LEVELS_ABOVE)
        return false;
    if (quest->IsRepeatable() || quest->IsSeasonal())
        return false;
    if (quest->GetSuggestedPlayers() >= 2)
        return false;
    // Bots do not fight pet battles: Cahi spent 20 minutes on each such quest in turn.
    if (quest->GetZoneOrSort() == -int32(QUEST_SORT_BATTLE_PETS))
        return false;
    // Bots failed at it over and over (jousting, vehicles, scripted credit): it would only
    // hold this one up too, after every restart again. Tried again once the finding expires.
    if (!IsQuestTesting() && sBotFindings->GetQuestTrouble(quest->GetQuestId()) >= BOT_QUEST_TROUBLE)
        return false;

    // QuestInfo.dbc. 0 normal, 21 class, 82 world event, 84 escort and 102 account
    // quests can be done alone.
    switch (quest->GetType())
    {
        case 1:   // Group
        case 41:  // PvP
        case 62:  // Raid
        case 81:  // Dungeon
        case 83:  // Legendary
        case 85:  // Heroic
        case 88:  // Raid (10)
        case 89:  // Raid (25)
        case 98:  // Scenario
            return false;
        default:
            return true;
    }
}

void PlayerbotAI::OrganizeQuestLog()
{
    if (!_bot || IsQuestTesting() || _bot->GetGroup())
        return;

    uint32 freeSlots = 0;
    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
        if (!_bot->GetQuestSlotQuestId(slot))
            ++freeSlots;
    if (freeSlots >= QUEST_LOG_FREE_SLOTS)
        return;

    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId)
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        // A quest ready to hand in still pays out: keep it, if its ender can be reached.
        if (!quest)
            continue;
        bool const complete = _bot->GetQuestStatus(questId) == QUEST_STATUS_COMPLETE;
        if (complete ? !CanReachQuestEnder(quest) : !IsQuestWorthTaking(quest))
            AbandonQuest(questId);
    }

    // Still full of quests worth doing somewhere (Lomihiba held 25 Cataclysm quests
    // in Pandaria and could take nothing new): drop the least useful ones.
    MakeQuestLogRoom(QUEST_LOG_FREE_SLOTS);
}

void PlayerbotAI::DropFailedQuests()
{
    if (!_bot || IsQuestTesting())
        return;

    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (questId && _bot->GetQuestStatus(questId) == QUEST_STATUS_FAILED)
            AbandonQuest(questId);
    }
}

// Bots never visit an innkeeper, so their hearth stayed at the start of their
// starting zone and every rescue sent them back there. The place of the last
// quest hand-in in the open world is the bot's hearth instead.
void PlayerbotAI::RebindHearthHere()
{
    if (!_bot || _clientControlled || !_bot->IsAlive() || !_bot->IsInWorld() || IsQuestTesting() || _bot->GetGroup())
        return;
    Map const* map = _bot->GetMap();
    if (!map || map->Instanceable() || _bot->GetTransport() || _bot->IsInFlight())
        return;
    if (_bot->m_homebindMapId == _bot->GetMapId()
        && _bot->GetExactDist(_bot->m_homebindX, _bot->m_homebindY, _bot->m_homebindZ) < HEARTH_REBIND_DISTANCE)
        return;

    WorldLocation here(_bot->GetMapId(), _bot->GetPositionX(), _bot->GetPositionY(), _bot->GetPositionZ(),
        _bot->GetOrientation());
    _bot->SetHomebind(here, _bot->GetAreaId());
}

// Whether the bot has the means for a scripted credit source: a spell hit
// needs the spell, or an item in the bags that casts it.
bool PlayerbotAI::CanUseCreditSource(BotCreditSource const& source) const
{
    if (source.kind != BotCreditKind::SpellHit || !source.param1)
        return true;
    return _bot->HasSpell(source.param1) || FindItemCastingSpell(source.param1) != nullptr;
}

Item* PlayerbotAI::FindItemCastingSpell(uint32 spellId) const
{
    auto const casts = [spellId](Item* item) -> bool
    {
        if (!item)
            return false;
        ItemTemplate const* proto = item->GetTemplate();
        for (uint8 i = 0; i < MAX_ITEM_PROTO_SPELLS; ++i)
            if (proto->Spells[i].SpellId == int32(spellId))
                return true;
        return false;
    };

    for (uint8 slot = INVENTORY_SLOT_ITEM_START; slot < INVENTORY_SLOT_ITEM_END; ++slot)
        if (Item* item = _bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
            if (casts(item))
                return item;
    for (uint8 bag = INVENTORY_SLOT_BAG_START; bag < INVENTORY_SLOT_BAG_END; ++bag)
        if (Bag* container = _bot->GetBagByPos(bag))
            for (uint32 slot = 0; slot < container->GetBagSize(); ++slot)
                if (Item* item = container->GetItemByPos(uint8(slot)))
                    if (casts(item))
                        return item;
    return nullptr;
}

void PlayerbotAI::AddDangerZone(uint32 mapId, float x, float y)
{
    uint32 const now = getMSTime();
    _dangerZones.erase(std::remove_if(_dangerZones.begin(), _dangerZones.end(), [&](BotDangerZone const& zone)
        { return int32(zone.untilMs - now) <= 0 || _bot->getLevel() >= zone.untilLevel; }), _dangerZones.end());
    BotDangerZone zone;
    zone.mapId = mapId;
    zone.x = x;
    zone.y = y;
    zone.untilMs = now + SOLO_DANGER_ZONE_MS;
    zone.untilLevel = uint8(std::min<uint32>(_bot->getLevel() + SOLO_DANGER_ZONE_LEVELS, 255));
    _dangerZones.push_back(zone);
    _dangerZoneQuests.clear();
}

// A quest in the log whose next objective lies in a danger zone that still holds.
bool PlayerbotAI::IsQuestInDangerZone(uint32 questId) const
{
    if (_dangerZones.empty())
        return false;
    uint32 const now = getMSTime();
    auto const cached = _dangerZoneQuests.find(questId);
    if (cached != _dangerZoneQuests.end() && getMSTimeDiff(cached->second.second, now) < SOLO_DANGER_ZONE_CHECK_MS)
        return cached->second.first;

    bool inZone = false;
    Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
    BotSpawn spawn;
    if (quest && FindObjectiveSpawn(quest, spawn))
        for (BotDangerZone const& zone : _dangerZones)
            if (int32(zone.untilMs - now) > 0 && _bot->getLevel() < zone.untilLevel && spawn.mapId == zone.mapId
                && std::hypot(spawn.x - zone.x, spawn.y - zone.y) <= SOLO_DEATH_QUEST_RANGE)
            {
                inZone = true;
                break;
            }
    _dangerZoneQuests[questId] = std::make_pair(inZone, now);
    return inZone;
}

bool PlayerbotAI::IsQuestAbandoned(uint32 questId) const
{
    auto const danger = _dangerQuests.find(questId);
    if (danger != _dangerQuests.end() && int32(danger->second - getMSTime()) > 0)
        return true;
    if (!IsQuestTesting() && IsQuestInDangerZone(questId))
        return true;
    auto const it = _abandonedQuests.find(questId);
    if (it == _abandonedQuests.end())
        return false;
    return !it->second || getMSTimeDiff(it->second, getMSTime()) < BOT_ABANDON_RETRY_MS;
}

// A stalled quest is tried again after a while: Womijemo gave up "The First Step"
// once (Camp Narache) and, with every later quest of the zone behind it, wandered
// at level 3 for hours. A quest given up on for good stays so.
// A quest given up on a second time stays given up on: Banohul's Gilneas vehicle
// quests stalled, came back 30 minutes later, stalled again, and kept the bot in
// the zone for good.
void PlayerbotAI::MarkQuestAbandoned(uint32 questId, bool forGood)
{
    uint32 const now = forGood ? 0u : std::max<uint32>(1u, getMSTime());
    auto const result = _abandonedQuests.emplace(questId, now);
    if (!result.second)
        result.first->second = 0;
}

// A quest ready to hand in whose ender is spawned where the bot can go: not
// missing from the world DB, not only inside a dungeon, not on a map bots do not go
// to (Preparations for War ends on the gunships, maps 712 and 713: Cahi and Rahon
// held it for days, and a quest that can be handed in keeps a bot in its zone).
bool PlayerbotAI::CanReachQuestEnder(Quest const* quest) const
{
    uint32 entry = 0;
    bool isObject = false;
    bool anyRelation = false;
    BotSpawn spawn;
    if (!FindQuestGiverSpawn(quest, true, entry, isObject, spawn, anyRelation))
        return false;
    MapEntry const* map = sMapStore.LookupEntry(spawn.mapId);
    if (!map || map->Instanceable())
        return false;
    return spawn.mapId == _bot->GetMapId() || BotTeleportMaps::CanBotTeleportTo(_bot, spawn.mapId);
}

void PlayerbotAI::DropQuestsAtStuckSite()
{
    if (!_bot || !_quests)
        return;
    std::vector<uint32> drop;
    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId || _bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE)
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        BotSpawn spawn;
        if (!quest || !FindObjectiveSpawn(quest, spawn) || spawn.mapId != _bot->GetMapId()
            || _bot->GetExactDist(spawn.x, spawn.y, spawn.z) > STALL_SITE_RANGE)
            continue;
        drop.push_back(questId);
    }
    for (uint32 questId : drop)
    {
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        bool supported = false;
        uint32 objectId = 0;
        std::string const objective = DescribeOpenObjective(quest, supported, objectId);
        sBotFindings->Record(BotFindingType::QuestStalled, questId, objectId, _bot,
            objective + " (the bot stood still at the site for 5 minutes)");
        // Not taken again this session: Banohul went back to What Tomorrow Brings
        // (a telescope vehicle; its credit marker stands on a ledge) 58 times.
        MarkQuestAbandoned(questId, true);
        if (sPlayerbotMgr->ShouldAbandonStalledQuests())
            AbandonQuest(questId);
    }
}

namespace
{
    // Idle hostile creatures that would attack a bot standing near them.
    class BotReviveThreatCheck
    {
    public:
        explicit BotReviveThreatCheck(Player* bot) : _bot(bot) { }
        bool operator()(Creature* c) const
        {
            return c->IsAlive() && c->GetCreatureType() != CREATURE_TYPE_CRITTER && !c->IsPet()
                && _bot->GetReactionTo(c) <= REP_HOSTILE && c->isTargetableForAttack()
                && c->getLevel() + 10 > _bot->getLevel();
        }
    private:
        Player* _bot;
    };

    float const REVIVE_SEARCH_RADIUS = 70.0f;   // mobs considered around the corpse
    float const REVIVE_THREAT_RADIUS = 25.0f;   // a mob this close to the spot counts against it
    float const REVIVE_RINGS[] = { 20.0f, 30.0f, 38.0f };
    uint32 const REVIVE_DIRECTIONS = 12;
}

bool PlayerbotAI::PickSafeRevivePoint(float& outX, float& outY, float& outZ) const
{
    if (!_bot || !_bot->IsInWorld())
        return false;
    Map* map = _bot->GetMap();

    std::list<Creature*> threats;
    BotReviveThreatCheck check(_bot);
    Skyfire::CreatureListSearcher<BotReviveThreatCheck> searcher(_bot, threats, check);
    _bot->VisitNearbyObject(REVIVE_SEARCH_RADIUS, searcher);

    auto threatsNear = [&](float x, float y, float z) -> uint32
    {
        uint32 count = 0;
        for (Creature* c : threats)
            if (c->GetExactDist(x, y, z) < REVIVE_THREAT_RADIUS)
                ++count;
        return count;
    };

    float const x0 = _bot->GetPositionX();
    float const y0 = _bot->GetPositionY();
    float const z0 = _bot->GetPositionZ();
    uint32 best = threatsNear(x0, y0, z0);
    if (!best)
        return false;

    bool found = false;
    for (float ring : REVIVE_RINGS)
    {
        for (uint32 i = 0; i < REVIVE_DIRECTIONS; ++i)
        {
            float const angle = 2.0f * float(M_PI) * float(i) / float(REVIVE_DIRECTIONS);
            float const x = x0 + ring * std::cos(angle);
            float const y = y0 + ring * std::sin(angle);
            float const ground = map->GetHeight(_bot->GetPhaseMask(), x, y, z0 + 10.0f, true, 50.0f,
                &_bot->GetTerrainSwaps());
            // Somewhere to stand, not far up or down a cliff, out of deep water, in sight of the corpse.
            if (ground <= INVALID_HEIGHT || std::fabs(ground - z0) > 12.0f)
                continue;
            if (map->IsInWater(x, y, ground + 1.0f, nullptr, &_bot->GetTerrainSwaps()))
                continue;
            if (!map->isInLineOfSight(x0, y0, z0 + 2.0f, x, y, ground + 2.0f, _bot->GetPhaseMask(),
                    VMAP::ModelIgnoreFlags::Nothing, &_bot->GetTerrainSwaps()))
                continue;
            uint32 const near = threatsNear(x, y, ground);
            if (near >= best)
                continue;
            best = near;
            outX = x;
            outY = y;
            outZ = ground + 0.5f;
            found = true;
            if (!best)
                return true;
        }
    }
    return found;
}

uint32 PlayerbotAI::MakeQuestLogRoom(uint32 wantFree, uint32 keepQuestId, bool nearToo)
{
    if (!_bot)
        return 0;

    uint32 freeSlots = 0;
    struct Candidate
    {
        uint32 questId;
        uint32 rank;      // 0 another map, 1 far, 2 near; dropped lowest rank first
        int32 level;
    };
    std::vector<Candidate> candidates;
    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId)
        {
            ++freeSlots;
            continue;
        }
        // A quest ready to hand in pays out; the one being tested stays.
        if (questId == keepQuestId || _bot->GetQuestStatus(questId) == QUEST_STATUS_COMPLETE)
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest)
            continue;
        Candidate c{ questId, 2, _bot->GetQuestLevel(quest) };
        // Talk, deliver and use-an-item quests have no objective spawn: where they
        // are played is where they are handed in. Counted as 'another map', they
        // were dropped as soon as taken (Depunu dropped 37 quests in an hour).
        BotSpawn spawn;
        bool found = FindObjectiveSpawn(quest, spawn);
        if (!found)
        {
            uint32 enderEntry = 0;
            bool enderIsObject = false;
            bool anyRelation = false;
            found = FindQuestGiverSpawn(quest, true, enderEntry, enderIsObject, spawn, anyRelation);
        }
        if (!found || spawn.mapId != _bot->GetMapId())
            c.rank = 0;
        else if (_bot->GetExactDist2d(spawn.x, spawn.y) > QUEST_ROOM_FAR)
            c.rank = 1;
        candidates.push_back(c);
    }
    if (freeSlots >= wantFree)
        return 0;

    std::sort(candidates.begin(), candidates.end(), [](Candidate const& a, Candidate const& b)
    {
        return a.rank != b.rank ? a.rank < b.rank : a.level < b.level;
    });
    uint32 dropped = 0;
    for (Candidate const& c : candidates)
    {
        if (freeSlots >= wantFree)
            break;
        // Routine upkeep drops only quests played on another map. Dropping far
        // quests of this map too, the bot took a new quest, dropped the farthest,
        // took another (Rukud: 29 drops in 9 minutes in the Jade Forest).
        if (c.rank >= 1 && !nearToo)
            break;
        AbandonQuest(c.questId, true);
        ++freeSlots;
        ++dropped;
    }
    if (dropped)
        SF_LOG_DEBUG("modules", "[mod-playerbots] '%s' dropped %u quest(s) to keep %u quest log slot(s) free.",
            _bot->GetName().c_str(), dropped, wantFree);
    return dropped;
}

void PlayerbotAI::AbandonQuest(uint32 questId, bool forRoom)
{
    if (!_bot)
        return;

    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        if (_bot->GetQuestSlotQuestId(slot) != questId)
            continue;
        _bot->TakeQuestSourceItem(questId, false);
        if (Quest const* quest = sObjectMgr->GetQuestTemplate(questId))
            if (quest->HasSpecialFlag(QUEST_SPECIAL_FLAGS_TIMED))
                _bot->RemoveTimedQuest(questId);
        _bot->RemoveActiveQuest(questId);
        _bot->SetQuestSlot(slot, 0);
    }

    if (forRoom)
        _abandonedQuests[questId] = std::max<uint32>(1u, getMSTime());
    else
        MarkQuestAbandoned(questId, false);
    _questWatch.erase(questId);
}

// ---------------------------------------------------------------------------
// Objective lookups
// ---------------------------------------------------------------------------

uint32 PlayerbotAI::QuestProgressSignature(Quest const* quest) const
{
    uint32 signature = uint32(_bot->GetQuestStatus(quest->GetQuestId()));
    uint16 const slot = _bot->FindQuestSlot(quest->GetQuestId());
    for (QuestObjective const* objective : quest->m_questObjectives)
    {
        if (!objective)
            continue;
        uint32 have = 0;
        if (objective->Type == QUEST_OBJECTIVE_TYPE_ITEM)
            have = _bot->GetItemCount(objective->ObjectId, true);
        else if (slot < MAX_QUEST_LOG_SIZE)
            have = _bot->GetQuestSlotCounter(slot, objective->Index);
        signature += have * (uint32(objective->Index) * 131 + 7);
    }
    return signature;
}

std::string PlayerbotAI::DescribeOpenObjective(Quest const* quest, bool& supported, uint32& objectId) const
{
    supported = false;
    objectId = 0;

    uint16 const slot = _bot->FindQuestSlot(quest->GetQuestId());
    QuestObjective const* open = nullptr;
    uint32 openHave = 0;
    for (QuestObjective const* objective : quest->m_questObjectives)
    {
        if (!objective)
            continue;
        uint32 have = 0;
        if (objective->Type == QUEST_OBJECTIVE_TYPE_ITEM)
            have = _bot->GetItemCount(objective->ObjectId, true);
        else if (slot < MAX_QUEST_LOG_SIZE)
            have = _bot->GetQuestSlotCounter(slot, objective->Index);
        if (have >= ObjectiveNeed(objective))
            continue;
        if (!open || objective->Index < open->Index)
        {
            open = objective;
            openHave = have;
        }
    }

    if (!open)
    {
        std::vector<uint32> const& triggers = sBotSpawnIndex->GetQuestAreaTriggers(quest->GetQuestId());
        if (!triggers.empty())
        {
            supported = true;
            objectId = triggers.front();
            return "explore area trigger " + std::to_string(triggers.front());
        }
        return "every counted objective is done but the quest is not complete (needs an event, area or script)";
    }

    std::ostringstream out;
    switch (open->Type)
    {
        case QUEST_OBJECTIVE_TYPE_NPC:
            supported = true;
            objectId = open->ObjectId;
            out << "kill " << EntryLabel(open->ObjectId, false);
            break;
        case QUEST_OBJECTIVE_TYPE_ITEM:
            supported = !sBotSpawnIndex->GetItemDroppers(open->ObjectId).empty()
                || !sBotSpawnIndex->GetItemContainers(open->ObjectId).empty();
            out << "collect item " << open->ObjectId;
            if (!supported)
                out << " (no creature drops it and no chest holds it directly)";
            break;
        case QUEST_OBJECTIVE_TYPE_GO:
            supported = true;
            out << "use object " << EntryLabel(open->ObjectId, true);
            break;
        case QUEST_OBJECTIVE_TYPE_NPC_INTERACT:
            supported = true;
            out << "talk to " << EntryLabel(open->ObjectId, false);
            break;
        default:
            out << "objective type " << uint32(open->Type);
            break;
    }
    out << ' ' << openHave << '/' << ObjectiveNeed(open);
    return out.str();
}

void PlayerbotAI::CollectQuestKillEntries(std::unordered_set<uint32>& out) const
{
    if (!_bot)
        return;

    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId || (_test.questId && questId != _test.questId))
            continue;
        if (_bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE)
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest)
            continue;

        for (QuestObjective const* objective : quest->m_questObjectives)
        {
            if (!objective)
                continue;
            if (objective->Type == QUEST_OBJECTIVE_TYPE_NPC)
            {
                if (_bot->GetQuestSlotCounter(slot, objective->Index) >= ObjectiveNeed(objective))
                    continue;
                out.insert(objective->ObjectId);
                for (uint32 source : sBotSpawnIndex->GetKillCreditSources(objective->ObjectId))
                    out.insert(source);
                // Scripted credit for killing another creature, or for hitting it with anything
                for (BotCreditSource const& source : sBotSpawnIndex->GetScriptCreditSources(objective->ObjectId))
                    if (source.kind == BotCreditKind::Kill
                        || (source.kind == BotCreditKind::SpellHit && !source.param1))
                        out.insert(source.entry);
            }
            else if (objective->Type == QUEST_OBJECTIVE_TYPE_ITEM)
            {
                if (_bot->GetItemCount(objective->ObjectId, true) >= ObjectiveNeed(objective))
                    continue;
                for (uint32 dropper : sBotSpawnIndex->GetItemDroppers(objective->ObjectId))
                    out.insert(dropper);
            }
        }
    }
}

bool PlayerbotAI::FindLiveQuestKill(BotSpawn& out)
{
    uint32 const now = getMSTime();
    if (_liveTargetNextMs && int32(_liveTargetNextMs - now) > 0)
        return false;
    _liveTargetNextMs = now + QUEST_LIVE_INTERVAL;

    std::unordered_set<uint32> kills;
    CollectQuestKillEntries(kills);
    Creature* nearest = nullptr;
    for (uint32 entry : kills)
    {
        Creature* creature = _bot->FindNearestCreature(entry, QUEST_LIVE_SEARCH, true);
        if (creature && (!nearest || _bot->GetExactDist(creature) < _bot->GetExactDist(nearest)))
            nearest = creature;
    }
    if (!nearest || _bot->GetExactDist(nearest) <= QUEST_HUNT_RADIUS)
        return false;

    out = BotSpawn();
    out.mapId = nearest->GetMapId();
    nearest->GetPosition(out.x, out.y, out.z);
    return true;
}

bool PlayerbotAI::FindObjectiveSpawn(Quest const* quest, BotSpawn& out) const
{
    uint16 const slot = _bot->FindQuestSlot(quest->GetQuestId());
    if (slot >= MAX_QUEST_LOG_SIZE)
        return false;

    // Entry, and whether it is a gameobject.
    std::vector<std::pair<uint32, bool>> entries;
    // Creature entries that are only a scripted credit source.
    std::unordered_set<uint32> scripted;
    for (QuestObjective const* objective : quest->m_questObjectives)
    {
        if (!objective)
            continue;
        if (objective->Type == QUEST_OBJECTIVE_TYPE_ITEM)
        {
            if (_bot->GetItemCount(objective->ObjectId, true) >= ObjectiveNeed(objective))
                continue;
            for (uint32 dropper : sBotSpawnIndex->GetItemDroppers(objective->ObjectId))
                entries.push_back(std::make_pair(dropper, false));
            for (uint32 container : sBotSpawnIndex->GetItemContainers(objective->ObjectId))
                entries.push_back(std::make_pair(container, true));
            continue;
        }

        if (objective->Type != QUEST_OBJECTIVE_TYPE_NPC && objective->Type != QUEST_OBJECTIVE_TYPE_GO
            && objective->Type != QUEST_OBJECTIVE_TYPE_NPC_INTERACT)
            continue;
        if (_bot->GetQuestSlotCounter(slot, objective->Index) >= ObjectiveNeed(objective))
            continue;
        entries.push_back(std::make_pair(objective->ObjectId, objective->Type == QUEST_OBJECTIVE_TYPE_GO));
        if (objective->Type == QUEST_OBJECTIVE_TYPE_NPC)
            for (uint32 source : sBotSpawnIndex->GetKillCreditSources(objective->ObjectId))
                entries.push_back(std::make_pair(source, false));
        // Never spawned, summoned by using an object (Bad Corn): go to the objects.
        if (objective->Type == QUEST_OBJECTIVE_TYPE_NPC && !sBotSpawnIndex->HasSpawn(uint32(objective->ObjectId), false))
            for (uint32 summoner : sBotSpawnIndex->GetCreatureSummoners(uint32(objective->ObjectId)))
                entries.push_back(std::make_pair(summoner, true));
        if (objective->Type == QUEST_OBJECTIVE_TYPE_NPC)
            for (BotCreditSource const& source : sBotSpawnIndex->GetScriptCreditSources(objective->ObjectId))
                // The objective's own creature (one whose gossip casts the credit, as
                // Sky Admiral Rogers does) is a goal to travel to, not a nearby helper.
                if (source.entry != objective->ObjectId && CanUseCreditSource(source))
                {
                    entries.push_back(std::make_pair(source.entry, false));
                    scripted.insert(source.entry);
                }
    }

    // Objects that open only to the quest and credit it through their script (Merchant Square Doors).
    for (uint32 goober : sBotSpawnIndex->GetQuestGoobers(quest->GetQuestId()))
        entries.push_back(std::make_pair(goober, true));

    // On another continent than every spawn: the one on the quest giver's map,
    // where the quest is played (#429).
    uint32 preferMap = UINT32_MAX;
    {
        uint32 giverEntry = 0;
        bool giverIsObject = false;
        bool anyRelation = false;
        BotSpawn giver;
        if (FindQuestGiverSpawn(quest, false, giverEntry, giverIsObject, giver, anyRelation))
            preferMap = giver.mapId;
    }

    bool found = false;
    bool foundSameMap = false;
    float bestDist = 0.0f;
    for (auto const& entry : entries)
    {
        BotSpawn spawn;
        if (!sBotSpawnIndex->FindNearest(entry.first, entry.second, _bot->GetMapId(), _bot->GetPositionX(),
            _bot->GetPositionY(), _bot->GetPositionZ(), false, spawn, nullptr, preferMap))
            continue;

        bool const sameMap = spawn.mapId == _bot->GetMapId();
        float const dist = sameMap ? _bot->GetExactDist(spawn.x, spawn.y, spawn.z) : 0.0f;
        if (!entry.second && scripted.count(entry.first) && (!sameMap || dist > SCRIPT_SOURCE_TRAVEL_DIST))
            continue;
        if (found && foundSameMap && (!sameMap || dist >= bestDist))
            continue;
        if (found && !foundSameMap && !sameMap)
            continue;
        out = spawn;
        found = true;
        foundSameMap = sameMap;
        bestDist = dist;
    }

    // An area to explore: its trigger's centre.
    if (_bot->GetQuestStatus(quest->GetQuestId()) == QUEST_STATUS_INCOMPLETE)
        for (uint32 triggerId : sBotSpawnIndex->GetQuestAreaTriggers(quest->GetQuestId()))
        {
            AreaTriggerEntry const* trigger = sAreaTriggerStore.LookupEntry(triggerId);
            if (!trigger)
                continue;
            bool const sameMap = trigger->mapid == _bot->GetMapId();
            float const dist = sameMap ? _bot->GetExactDist(trigger->x, trigger->y, trigger->z) : 0.0f;
            if (found && foundSameMap && (!sameMap || dist >= bestDist))
                continue;
            if (found && !foundSameMap && !sameMap)
                continue;
            out = BotSpawn();
            out.mapId = trigger->mapid;
            out.x = trigger->x;
            out.y = trigger->y;
            out.z = trigger->z;
            found = true;
            foundSameMap = sameMap;
            bestDist = dist;
        }
    return found;
}

// What the client reports when a player walks into an area trigger
// (WorldSession::HandleAreaTriggerOpcode), for the triggers that explore a quest in
// the bot's log: bots have no client to send CMSG_AREATRIGGER. Instance and
// teleport triggers are never fired this way.
void PlayerbotAI::CheckQuestAreaTriggers()
{
    if (!_bot || _bot->IsInFlight() || !_bot->IsAlive())
        return;
    uint32 const now = getMSTime();
    if (int32(_areaTriggerCheckMs - now) > 0)
        return;
    _areaTriggerCheckMs = now + 1000;

    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId || _bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE)
            continue;
        for (uint32 triggerId : sBotSpawnIndex->GetQuestAreaTriggers(questId))
        {
            AreaTriggerEntry const* trigger = sAreaTriggerStore.LookupEntry(triggerId);
            if (!trigger || trigger->mapid != _bot->GetMapId() || !IsInsideAreaTrigger(trigger))
                continue;
            if (!sScriptMgr->OnAreaTrigger(_bot, trigger))
                _bot->AreaExploredOrEventHappens(questId);
            SF_LOG_DEBUG("modules", "[mod-playerbots] %s entered area trigger %u for quest %u.",
                _bot->GetName().c_str(), triggerId, questId);
            break;
        }
    }
}

// The core handler's test, with its 5 yard margin.
bool PlayerbotAI::IsInsideAreaTrigger(AreaTriggerEntry const* trigger) const
{
    float const delta = 5.0f;
    if (trigger->radius > 0.0f)
        return _bot->GetDistance(trigger->x, trigger->y, trigger->z) <= trigger->radius + delta;

    double const rotation = 2 * M_PI - trigger->box_orientation;
    double const sinVal = std::sin(rotation);
    double const cosVal = std::cos(rotation);
    float const distX = _bot->GetPositionX() - trigger->x;
    float const distY = _bot->GetPositionY() - trigger->y;
    float const rotX = float(trigger->x + distX * cosVal - distY * sinVal);
    float const rotY = float(trigger->y + distY * cosVal + distX * sinVal);
    return std::fabs(rotX - trigger->x) <= trigger->box_x / 2 + delta
        && std::fabs(rotY - trigger->y) <= trigger->box_y / 2 + delta
        && std::fabs(_bot->GetPositionZ() - trigger->z) <= trigger->box_z / 2 + delta;
}

bool PlayerbotAI::IsQuestGiverHostile(uint32 entry, bool isObject) const
{
    FactionTemplateEntry const* botFaction = _bot->GetFactionTemplateEntry();
    if (isObject || !botFaction)
        return false;
    CreatureTemplate const* creature = sObjectMgr->GetCreatureTemplate(entry);
    FactionTemplateEntry const* faction = creature ? sFactionTemplateStore.LookupEntry(creature->faction_A) : nullptr;
    return faction && botFaction->IsHostileTo(*faction);
}

bool PlayerbotAI::FindQuestGiverSpawn(Quest const* quest, bool ender, uint32& entry, bool& isObject,
    BotSpawn& out, bool& anyRelation, bool* allHostile, uint32* blockedPhase) const
{
    uint32 const questId = quest->GetQuestId();
    std::vector<std::pair<uint32, bool>> givers;
    if (ender)
    {
        QuestRelationReverseBounds const creatures = sObjectMgr->GetCreatureQuestInvolvedRelationReverseBounds(questId);
        for (auto itr = creatures.first; itr != creatures.second; ++itr)
            givers.push_back(std::make_pair(itr->second, false));
        QuestRelationReverseBounds const objects = sObjectMgr->GetGOQuestInvolvedRelationReverseBounds(questId);
        for (auto itr = objects.first; itr != objects.second; ++itr)
            givers.push_back(std::make_pair(itr->second, true));
    }
    else
    {
        for (uint32 creature : sBotSpawnIndex->GetCreatureStarters(questId))
            givers.push_back(std::make_pair(creature, false));
        for (uint32 object : sBotSpawnIndex->GetGameObjectStarters(questId))
            givers.push_back(std::make_pair(object, true));
    }

    anyRelation = !givers.empty();
    entry = givers.empty() ? 0 : givers.front().first;
    isObject = !givers.empty() && givers.front().second;
    if (allHostile)
        *allHostile = false;
    if (blockedPhase)
        *blockedPhase = 0;

    // Pass 0 takes only spawns the bot can see; pass 1, with none, any spawn.
    bool anyFriendly = false;
    bool found = false;
    for (int pass = 0; pass < 2 && !found; ++pass)
    {
        bool foundSameMap = false;
        float bestDist = 0.0f;
        for (auto const& giver : givers)
        {
            // A quest both factions can do has a giver on each side.
            if (IsQuestGiverHostile(giver.first, giver.second))
                continue;
            anyFriendly = true;

            BotSpawn spawn;
            if (!sBotSpawnIndex->FindNearest(giver.first, giver.second, _bot->GetMapId(), _bot->GetPositionX(),
                _bot->GetPositionY(), _bot->GetPositionZ(), false, spawn, pass == 0 ? _bot : nullptr))
                continue;

            bool const sameMap = spawn.mapId == _bot->GetMapId();
            float const dist = sameMap ? _bot->GetExactDist(spawn.x, spawn.y, spawn.z) : 0.0f;
            if (found && foundSameMap && (!sameMap || dist >= bestDist))
                continue;
            if (found && !foundSameMap && !sameMap)
                continue;
            out = spawn;
            entry = giver.first;
            isObject = giver.second;
            found = true;
            foundSameMap = sameMap;
            bestDist = dist;
        }
        if (found && pass == 1 && blockedPhase)
            *blockedPhase = sBotSpawnIndex->GetBlockingPhase(entry, isObject, _bot);
    }
    if (allHostile)
        *allHostile = anyRelation && !anyFriendly;
    return found;
}

std::string PlayerbotAI::QuestSideRefusal(Quest const* quest) const
{
    if (!_bot || !quest)
        return "no bot or no quest";
    uint32 const races = quest->GetRequiredRaces() & RACEMASK_ALL_PLAYABLE;
    if (races && !(races & _bot->getRaceMask()))
        return "the quest is for other races than this bot's";

    // An NPC that starts a quest from the other faction: this bot cannot take it from him.
    std::vector<uint32> const& creatures = sBotSpawnIndex->GetCreatureStarters(quest->GetQuestId());
    if (creatures.empty() || !sBotSpawnIndex->GetGameObjectStarters(quest->GetQuestId()).empty())
        return std::string();
    for (uint32 creature : creatures)
        if (!IsQuestGiverHostile(creature, false))
            return std::string();
    return "every quest giver is hostile to this bot";
}

// ---------------------------------------------------------------------------
// Travel
// ---------------------------------------------------------------------------

bool PlayerbotAI::TravelToSpawn(BotSpawn const& spawn)
{
    if (!_bot || _clientControlled || _pendingTeleport.active)
        return false;
    if (IsHeldAwayFrom(spawn.mapId, spawn.x, spawn.y))
        return false;

    bool const sameMap = spawn.mapId == _bot->GetMapId();
    float const dist = sameMap ? _bot->GetExactDist(spawn.x, spawn.y, spawn.z) : 0.0f;
    float const teleportBeyond = IsQuestTesting() ? TEST_WALK_DISTANCE : sPlayerbotMgr->GetQuestTeleportDistance();

    if (sameMap && (teleportBeyond <= 0.0f || dist <= teleportBeyond))
        return SetTravelDestination(spawn.mapId, spawn.x, spawn.y, spawn.z);

    // A grouped bot stays with its party: it walks, or does not go.
    if (teleportBeyond <= 0.0f || _bot->GetGroup())
        return sameMap && SetTravelDestination(spawn.mapId, spawn.x, spawn.y, spawn.z);
    if (!IsQuestTesting() && !BotTeleportMaps::CanBotTeleportTo(_bot, spawn.mapId))
        return false;
    if (_bot->IsInCombat() || _bot->IsInFlight() || !_bot->IsAlive())
        return false;
    // A known flight point near the bot and one near the spawn: fly, as a player would.
    if (sameMap && PlanFlight(spawn.mapId, spawn.x, spawn.y, spawn.z))
        return true;

    // Map changes are not safe from a map thread: PlayerbotMgr::Update finishes it.
    ClearTravelDestination();
    _pendingTeleport.mapId = spawn.mapId;
    _pendingTeleport.x = spawn.x;
    _pendingTeleport.y = spawn.y;
    _pendingTeleport.z = spawn.z;
    _pendingTeleport.active = true;
    return true;
}

void PlayerbotAI::ProcessPendingTeleport()
{
    // A GM moved the bot since it queued this: the GM's choice wins.
    CheckMovedByCommand();
    if (!_pendingTeleport.active)
        return;
    _pendingTeleport.active = false;
    bool const wantGrind = _pendingGrind;
    _pendingGrind = false;

    if (!_bot || !_bot->IsInWorld() || !_bot->IsAlive() || _bot->IsInCombat() || _bot->IsBeingTeleported())
        return;

    // No zone has a quest for the bot: a place to grind, else the zone picked before.
    bool grinding = false;
    if (wantGrind)
    {
        uint32 const now = getMSTime();
        auto const avoid = [this, now](uint32 mapId, float x, float y)
        {
            return std::any_of(_dangerZones.begin(), _dangerZones.end(), [&](BotDangerZone const& zone)
            {
                return zone.mapId == mapId && int32(zone.untilMs - now) > 0
                    && std::hypot(zone.x - x, zone.y - y) < GRIND_SITE_RANGE;
            });
        };
        grinding = BotTeleportMaps::PickGrindSpot(_bot, _pendingTeleport.mapId, _pendingTeleport.x, _pendingTeleport.y,
            _pendingTeleport.z, avoid);
    }

    TryDismount();
    if (!BotTeleportMaps::TeleportToSpawn(_bot, _pendingTeleport.mapId, _pendingTeleport.x,
        _pendingTeleport.y, _pendingTeleport.z))
    {
        std::ostringstream note;
        note << "a spawn point on map " << _pendingTeleport.mapId << " the bot could not be teleported to";
        sBotFindings->RecordAt(BotFindingType::BadPosition, _bot, _pendingTeleport.x, _pendingTeleport.y,
            _pendingTeleport.z, note.str(), int32(_pendingTeleport.mapId));
        if (IsQuestTesting())
            FinishQuestTest(BotTestOutcome::Fail, std::string(GetTestStepName()) + ": " + note.str());
        return;
    }

    if (grinding)
    {
        _grindSite = _pendingTeleport;
        _grindSite.active = true;
        _grindUntilMs = getMSTime() + GRIND_SITE_MS;
        SF_LOG_INFO("modules", "[mod-playerbots] '%s' (level %u) finds no quests in any zone: grinding at map %u (%.1f, %.1f, %.1f).",
            _bot->GetName().c_str(), uint32(_bot->getLevel()), _grindSite.mapId, _grindSite.x, _grindSite.y, _grindSite.z);
    }

    _followGuid = 0;
    _chaseGuid = 0;
    _lootGuid = 0;
    EnsureVisiblePhases();
}

bool PlayerbotAI::IsAtGrindSite()
{
    if (!_grindSite.active)
        return false;
    if (int32(_grindUntilMs - getMSTime()) <= 0 || _bot->GetMapId() != _grindSite.mapId
        || _bot->GetExactDist2d(_grindSite.x, _grindSite.y) > GRIND_SITE_RANGE)
        _grindSite.active = false;
    return _grindSite.active;
}

bool PlayerbotAI::TravelToQuestEnder()
{
    if (!_bot || HasTravelDestination() || _pendingTeleport.active)
        return false;
    // Combat clears the travel destination every tick, so a trip started now
    // would end at once and count as a trip: a bot that completed its quest on
    // its last kill, with more mobs on it, used up every trip in a few seconds
    // (Shadowglen: Mahep gave up The Balance of Nature that way).
    if (_bot->IsInCombat() || !_bot->getAttackers().empty())
        return false;

    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId || _bot->GetQuestStatus(questId) != QUEST_STATUS_COMPLETE)
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest)
            continue;

        uint32 entry = 0;
        bool isObject = false;
        bool anyRelation = false;
        BotSpawn spawn;
        if (!FindQuestGiverSpawn(quest, true, entry, isObject, spawn, anyRelation))
        {
            if (!anyRelation && IsSelfTurnIn(quest))
            {
                uint32 const reward = BestRewardItem(quest);
                if (_bot->CanRewardQuest(quest, reward, false))
                {
                    _bot->RewardQuest(quest, reward, _bot, true);
                    return true;
                }
                continue;
            }

            // Once per bot and quest: without abandoning, the quest stays complete in the log.
            if (_abandonedQuests.emplace(questId, 0u).second)
            {
                if (!anyRelation)
                    sBotFindings->Record(BotFindingType::QuestNoEnder, questId, 0, _bot);
                else
                    sBotFindings->Record(BotFindingType::QuestEnderNoSpawn, questId, entry, _bot);
            }
            if (sPlayerbotMgr->ShouldAbandonStalledQuests())
            {
                AbandonQuest(questId);
                return false;
            }
            continue;
        }

        // TravelToSpawn refuses these, so no trip would ever count toward giving up.
        if (!_bot->GetGroup() && !IsQuestTesting() && !CanReachQuestEnder(quest))
        {
            if (!IsQuestAbandoned(questId))
                sBotFindings->Record(BotFindingType::QuestEnderNoSpawn, questId, entry, _bot,
                    "its ender is on map " + std::to_string(spawn.mapId) + ", where bots do not go");
            MarkQuestAbandoned(questId, true);
            if (sPlayerbotMgr->ShouldAbandonStalledQuests())
                AbandonQuest(questId);
            continue;
        }

        // At the spot, HandleQuestNpcs hands in to the NPC and HandleQuestGameObjects
        // to the object. (Objects were skipped before: Banohul held Reinforcements
        // from Fenris, handed in at the Horde Communication Panel, for good.)
        if (IsQuestAbandoned(questId))
            continue;

        // Standing at the spawn point (the tolerance travel arrives with) and the
        // quest is still complete: the ender is not there to take it.
        float const dx = _bot->GetPositionX() - spawn.x;
        float const dy = _bot->GetPositionY() - spawn.y;
        bool const atSpawn = spawn.mapId == _bot->GetMapId() && dx * dx + dy * dy <= ENDER_ARRIVED_RANGE * ENDER_ARRIVED_RANGE;
        bool giveUp = false;
        if (atSpawn)
        {
            if (++_enderWaits[questId] < ENDER_WAIT_TICKS)
                return true;
            sBotFindings->Record(BotFindingType::QuestEnderMissing, questId, entry, _bot);
            giveUp = true;
        }
        else if (_enderTrips[questId] >= ENDER_MAX_TRIPS || _enderFoughtTrips[questId] >= ENDER_MAX_FOUGHT_TRIPS)
        {
            sBotFindings->RecordAt(BotFindingType::PathFailed, _bot, spawn.x, spawn.y, spawn.z,
                "quest ender " + EntryLabel(entry, false), int32(spawn.mapId));
            giveUp = true;
        }

        if (giveUp)
        {
            // Not gone back to this session, so the bot gets on with its other quests.
            _enderTrips.erase(questId);
            _enderWaits.erase(questId);
            _enderBestDist.erase(questId);
            _enderFoughtTrips.erase(questId);
            MarkQuestAbandoned(questId, false);
            if (sPlayerbotMgr->ShouldAbandonStalledQuests())
                AbandonQuest(questId);
            continue;
        }

        if (TravelToSpawn(spawn))
        {
            // The last trip ended in a fight (hostiles on the street next to the
            // ender, e.g. Rampaging Worgens in Gilneas): not a blocked path, so it
            // counts only toward the looser ENDER_MAX_FOUGHT_TRIPS.
            bool const fought = _enderTripFought;
            _enderTripFought = false;
            if (fought && _enderTrips.count(questId))
            {
                ++_enderFoughtTrips[questId];
                return true;
            }

            // Closer than at the start of every earlier trip: the last one was cut
            // short (a fight, a rest), not blocked, so it is not held against the bot.
            if (spawn.mapId == _bot->GetMapId())
            {
                float const dist = std::sqrt(dx * dx + dy * dy);
                auto const best = _enderBestDist.find(questId);
                if (best == _enderBestDist.end() || dist + ENDER_TRIP_PROGRESS <= best->second)
                {
                    _enderBestDist[questId] = dist;
                    _enderTrips[questId] = 0;
                }
            }
            ++_enderTrips[questId];
            return true;
        }
    }
    return false;
}

void PlayerbotAI::NoteTravelProgress(uint32 elapsed)
{
    if (!_bot || !_travel.active)
    {
        _travelStillMs = 0;
        return;
    }

    // Only a bot that is supposed to be walking can be stuck: resting, looting
    // and mounting all pause the trip without a point movement running.
    float const dx = _bot->GetPositionX() - _travelLastX;
    float const dy = _bot->GetPositionY() - _travelLastY;
    if (dx * dx + dy * dy > 4.0f || _bot->IsInCombat() || BotMovement::IsCasting(_bot)
        || _bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE
        || _bot->HasUnitState(UNIT_STATE_STUNNED | UNIT_STATE_ROOT | UNIT_STATE_CONFUSED | UNIT_STATE_FLEEING))
    {
        _travelLastX = _bot->GetPositionX();
        _travelLastY = _bot->GetPositionY();
        _travelStillMs = 0;
        return;
    }

    _travelStillMs += elapsed;
    if (_travelStillMs < TRAVEL_STUCK_MS)
        return;

    _travelStillMs = 0;
    std::ostringstream note;
    note << "walking to (" << _travel.x << ", " << _travel.y << ", " << _travel.z << ')';
    sBotFindings->RecordAt(BotFindingType::Stuck, _bot, _bot->GetPositionX(), _bot->GetPositionY(),
        _bot->GetPositionZ(), note.str());
    ClearTravelDestination();
    BotMovement::StopAndIdle(_bot);
}

void PlayerbotAI::HandleSoloDeath(uint32 diff)
{
    if (!_bot || _clientControlled || _bot->IsAlive())
        return;
    // Grouped bots wait for a resurrection or the leader's summon.
    if ((_bot->GetGroup() && !IsQuestTesting()) || _bot->GetMap()->Instanceable())
        return;

    _deadMs += diff;
    if (_deadMs < SOLO_REVIVE_MS)
        return;
    _deadMs = 0;

    // Deaths close together mean the spot itself kills the bot (a mob far above
    // its level, deep water): the second one sends it to the graveyard, as a
    // player who releases, and the third one to its hearth point.
    uint32 const now = getMSTime();
    if (_deathStreak && getMSTimeDiff(_lastDeathMs, now) > SOLO_DEATH_STREAK_MS)
        _deathStreak = 0;
    _lastDeathMs = now;
    ++_deathStreak;
    // Killed by a creature far above the bot (AvoidRepeatKiller): the corpse lies within its
    // aggro range, and a revive there ends in the same fight at half health.
    if (_reviveAtGraveyard)
    {
        _reviveAtGraveyard = false;
        _deathStreak = std::max<uint8>(_deathStreak, 2);
    }

    // Revive a little way off, as a player picks where to stand up: at the corpse
    // the mobs that killed it attack again at once, with the bot on half health
    // (half the solo deaths began below 65% health; 'died 2 times in a row' was the
    // most common stuck finding).
    float reviveX = 0.0f, reviveY = 0.0f, reviveZ = 0.0f;
    if (_deathStreak < 2 && PickSafeRevivePoint(reviveX, reviveY, reviveZ))
        _bot->NearTeleportTo(reviveX, reviveY, reviveZ, _bot->GetOrientation());
    if (_bot->IsBeingTeleportedNear())
        if (WorldSession* session = _bot->GetSession())
            session->FinalizeBotTeleport();

    // Where it was going: a bot can die on the way, in a pack far above its level
    // between it and the objective (Depunu, Lingering Doubts in the Jade Forest).
    TravelDest const lastTravel = _travel;

    _bot->ResurrectPlayer(0.5f, false);
    _bot->SpawnCorpseBones();
    ClearTravelDestination();
    ClearForcedTarget();

    if (_deathStreak >= 2 && !IsQuestTesting())
    {
        // A graveyard on this map and not a zone away, else the hearth point.
        WorldSafeLocsEntry const* graveyard = _deathStreak == 2
            ? sObjectMgr->GetClosestGraveYard(_bot->GetPositionX(), _bot->GetPositionY(), _bot->GetPositionZ(),
                _bot->GetMapId(), _bot->GetTeam())
            : nullptr;
        if (graveyard && (graveyard->map_id != _bot->GetMapId()
            || _bot->GetExactDist(graveyard->x, graveyard->y, graveyard->z) > SOLO_GRAVEYARD_MAX_DIST))
            graveyard = nullptr;

        std::ostringstream note;
        note << "died " << uint32(_deathStreak) << " times in a row here; sent to "
            << (graveyard ? "the graveyard" : "its hearth point");
        sBotFindings->RecordAt(BotFindingType::Stuck, _bot, _bot->GetPositionX(), _bot->GetPositionY(),
            _bot->GetPositionZ(), note.str());

        // Leave at once: queued for the world thread, the teleport found the bot
        // back in combat with what killed it and was refused (Mahep, Darkshore).
        _bot->CombatStop();
        _bot->getHostileRefManager().deleteReferences();
        _pendingTeleport.active = false;
        if (graveyard)
            BotTeleportMaps::TeleportToSpawn(_bot, graveyard->map_id, graveyard->x, graveyard->y, graveyard->z);
        else
        {
            // Three deaths at one place: the quests worked on here are beyond the bot. Without
            // dropping them it is back within minutes (objective travel) and dies again.
            AddDangerZone(_bot->GetMapId(), _bot->GetPositionX(), _bot->GetPositionY());
            if (lastTravel.mapId == _bot->GetMapId() && std::hypot(lastTravel.x - _bot->GetPositionX(),
                    lastTravel.y - _bot->GetPositionY()) > SOLO_DEATH_QUEST_RANGE)
                AddDangerZone(lastTravel.mapId, lastTravel.x, lastTravel.y);
            if (sPlayerbotMgr->ShouldAbandonStalledQuests())
            {
                std::vector<uint32> drop;
                for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
                {
                    uint32 const questId = _bot->GetQuestSlotQuestId(slot);
                    Quest const* quest = questId ? sObjectMgr->GetQuestTemplate(questId) : nullptr;
                    BotSpawn spawn;
                    if (!quest || _bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE
                        || !FindObjectiveSpawn(quest, spawn) || spawn.mapId != _bot->GetMapId())
                        continue;
                    bool const nearDeath = _bot->GetExactDist(spawn.x, spawn.y, spawn.z) <= SOLO_DEATH_QUEST_RANGE;
                    bool const nearGoal = lastTravel.mapId == spawn.mapId
                        && std::hypot(lastTravel.x - spawn.x, lastTravel.y - spawn.y) <= SOLO_DEATH_QUEST_RANGE;
                    if (nearDeath || nearGoal)
                        drop.push_back(questId);
                }
                for (uint32 questId : drop)
                    AbandonQuest(questId);
            }
            // Bound where it keeps dying (Majuge, in the battle at the Dark Portal): the
            // hearth would put it straight back, so it goes to a zone of its level.
            uint32 rescueMap = 0;
            float rescueX = 0.0f, rescueY = 0.0f, rescueZ = 0.0f;
            if (BotTeleportMaps::PickRescueSpot(_bot, rescueMap, rescueX, rescueY, rescueZ)
                && BotTeleportMaps::TeleportToSpawn(_bot, rescueMap, rescueX, rescueY, rescueZ))
                SF_LOG_INFO("modules", "[mod-playerbots] '%s' keeps dying at its hearth point: sent to map %u (%.1f, %.1f, %.1f).",
                    _bot->GetName().c_str(), rescueMap, rescueX, rescueY, rescueZ);
            else
                BotTeleportMaps::TeleportToHomebind(_bot);
            _deathStreak = 0;
        }
        _followGuid = 0;
        _chaseGuid = 0;
        _lootGuid = 0;
    }

    if (IsQuestTesting() && ++_test.deaths >= TEST_MAX_DEATHS)
    {
        std::ostringstream out;
        out << GetTestStepName() << ": the bot died " << _test.deaths << " times";
        FinishQuestTest(BotTestOutcome::Fail, out.str());
    }
}

// ---------------------------------------------------------------------------
// Passive findings
// ---------------------------------------------------------------------------

void PlayerbotAI::NoteCreatureKill(Creature* killed)
{
    if (!_bot || !killed || _clientControlled || !sBotFindings->IsEnabled())
        return;
    if (!killed->isTappedBy(_bot))
        return;

    uint32 const entry = killed->GetEntry();
    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId)
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest)
            continue;

        for (QuestObjective const* objective : quest->m_questObjectives)
        {
            if (!objective || objective->Type != QUEST_OBJECTIVE_TYPE_NPC || objective->ObjectId != entry)
                continue;

            // Kill credit is given before the kill hook runs.
            uint16 const have = _bot->GetQuestSlotCounter(slot, objective->Index);
            uint64 const key = ObjectiveKey(questId, objective->Index);
            auto const known = _objectiveCounters.find(key);
            bool const credited = known == _objectiveCounters.end() || have > known->second;
            _objectiveCounters[key] = have;

            if (credited || have >= ObjectiveNeed(objective)
                || _bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE)
                continue;

            sBotFindings->Record(BotFindingType::QuestKillNoCredit, questId, entry, _bot);
            if (_test.questId == questId)
                ++_test.killsWithoutCredit;
        }
    }
}

void PlayerbotAI::NoteSpellResult(uint32 spellId, bool started)
{
    if (!spellId || !_bot)
        return;

    uint8& fails = _spellFails[spellId];
    if (started)
    {
        fails = SPELL_HAS_CAST;
        return;
    }
    if (fails == SPELL_HAS_CAST || fails >= SPELL_FAIL_LIMIT)
        return;

    uint32 const now = getMSTime();
    uint32& lastFail = _spellFailMs[spellId];
    if (fails && getMSTimeDiff(lastFail, now) > SPELL_FAIL_WINDOW_MS)
        fails = 0;
    lastFail = now;
    if (++fails < SPELL_FAIL_LIMIT)
        return;

    std::ostringstream note;
    note << "class " << uint32(_bot->getClass()) << ", level " << uint32(_bot->getLevel());
    sBotFindings->Record(BotFindingType::SpellNeverCasts, spellId,
        _bot->GetTalentSpecialization(_bot->GetActiveSpec()), _bot, note.str());
}

void PlayerbotAI::UpdateQuestWatch(uint32 elapsed)
{
    uint32 const stallMs = sPlayerbotMgr->GetQuestStallMs();
    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId || _bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE)
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest)
            continue;

        // Remember kill counters so the first kill after login can be checked too.
        for (QuestObjective const* objective : quest->m_questObjectives)
            if (objective && objective->Type == QUEST_OBJECTIVE_TYPE_NPC)
                _objectiveCounters[ObjectiveKey(questId, objective->Index)] =
                    _bot->GetQuestSlotCounter(slot, objective->Index);

        QuestWatch& watch = _questWatch[questId];
        uint32 const signature = QuestProgressSignature(quest);
        if (signature != watch.signature)
        {
            watch.signature = signature;
            watch.idleMs = 0;
            continue;
        }

        // The clock runs only for the quest the bot is at (or one with nowhere
        // to go at all), not for the others waiting their turn in the log.
        BotSpawn spawn;
        bool const haveSpawn = FindObjectiveSpawn(quest, spawn);
        if (haveSpawn && (spawn.mapId != _bot->GetMapId()
            || _bot->GetExactDist(spawn.x, spawn.y, spawn.z) > STALL_SITE_RANGE))
            continue;

        watch.idleMs += elapsed;
        if (!stallMs || watch.idleMs < stallMs)
            continue;

        bool supported = false;
        uint32 objectId = 0;
        std::string const objective = DescribeOpenObjective(quest, supported, objectId);
        if (objectId && !KillObjectiveHasSpawn(objectId))
            sBotFindings->Record(BotFindingType::QuestObjectiveNoSpawn, questId, objectId, _bot,
                objective + " (not in the creature table: summoned by a script or event?)");
        else if (supported && haveSpawn)
            sBotFindings->Record(BotFindingType::QuestStalled, questId, objectId, _bot, objective);

        // A quest the bot cannot work on (use an object, explore) is dropped
        // without a finding: that is the bot's limit, not a server problem.
        if (sPlayerbotMgr->ShouldAbandonStalledQuests())
            AbandonQuest(questId);
        else
            watch.idleMs = 0;
        return;
    }
}

void PlayerbotAI::UpdateTester(uint32 elapsed)
{
    if (!_bot || _clientControlled || !sBotFindings->IsEnabled())
        return;

    NoteTravelProgress(elapsed);

    _testerTimer += elapsed;
    if (_testerTimer < QUEST_WATCH_INTERVAL)
        return;
    uint32 const watched = _testerTimer;
    _testerTimer = 0;

    // Only time spent questing alone counts toward a stall.
    if (!_quests || IsQuestTesting() || _bot->GetGroup() || !_bot->IsAlive())
        return;
    UpdateQuestWatch(watched);
}

// ---------------------------------------------------------------------------
// Directed quest test
// ---------------------------------------------------------------------------

char const* PlayerbotAI::GetTestStepName() const
{
    switch (_test.step)
    {
        case TestStep::Accept:     return "accept";
        case TestStep::Objectives: return "objectives";
        case TestStep::TurnIn:     return "turn in";
        default:                   return "idle";
    }
}

std::string PlayerbotAI::TestBusyReason() const
{
    if (!_bot || !_bot->IsInWorld() || _clientControlled)
        return "not a bot that can run tests";
    if (!_bot->IsAlive())
        return "the bot is busy: dead";
    if (_bot->IsInCombat() || !_bot->getAttackers().empty())
        return "the bot is busy: in combat";
    // On a flight path TravelToSpawn refuses every trip off the bot's spot (Womijemo, step 5).
    if (_bot->IsInFlight())
        return "the bot is busy: on a flight path";
    if (_bot->IsBeingTeleported() || _pendingTeleport.active)
        return "the bot is busy: being teleported";
    if (_bot->GetMap()->Instanceable())
        return "the bot is busy: in an instance";
    return std::string();
}

bool PlayerbotAI::StartQuestTest(uint32 questId, uint64 requesterGuid, bool prepare, std::string* error)
{
    auto fail = [error](std::string const& reason)
    {
        if (error)
            *error = reason;
        return false;
    };

    Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
    if (!quest)
        return fail("no such quest");
    if (!_bot || !_bot->IsInWorld() || _clientControlled)
        return fail("not a bot that can run tests");
    if (IsQuestTesting())
        return fail("already running a test");
    if (_bot->GetGroup())
        return fail("the bot is in a group");
    std::string const busy = TestBusyReason();
    if (!busy.empty())
        return fail(busy);
    if (_bot->InBattleground() || _bot->InBattlegroundQueue())
        return fail("the bot is queued for a battleground or arena");
    if (!sBotSpawnIndex->IsLoaded())
        return fail("the spawn index is not loaded yet");

    // Everything that cannot be fixed is checked before the bot is changed.
    bool const random = sPlayerbotMgr->IsRandomBot(_bot->GetGUID());
    bool const hasQuest = _bot->GetQuestStatus(questId) != QUEST_STATUS_NONE || _bot->IsQuestRewarded(questId);
    if (hasQuest && !random)
        return fail("the bot already has or has finished the quest");

    if (DisableMgr::IsDisabledFor(DISABLE_TYPE_QUEST, questId, _bot))
        return fail("the quest is disabled");
    std::string const side = QuestSideRefusal(quest);
    if (!side.empty())
        return fail(side);
    std::string refusal = TakeQuestRefusal(_bot, quest, false, false);
    if (!refusal.empty())
        return fail(refusal);
    if (!_bot->SatisfyQuestTimed(quest, false))
        return fail("the bot is on another timed quest");
    // A random bot's log is cleared for a test: a full log stopped tests of The Mission.
    if (_bot->FindQuestSlot(questId) >= MAX_QUEST_LOG_SIZE && !_bot->SatisfyQuestLog(false) && random)
        MakeQuestLogRoom(1, questId, true);
    if (_bot->FindQuestSlot(questId) >= MAX_QUEST_LOG_SIZE && !_bot->SatisfyQuestLog(false))
        return fail("the quest log is full");

    bool const wrongLevel = !_bot->SatisfyQuestLevel(quest, false);
    if (wrongLevel && !(prepare && random))
        return fail(TakeQuestRefusal(_bot, quest, false, true));

    // A test starts from a clean log entry so it can be repeated.
    if (hasQuest)
    {
        AbandonQuest(questId);
        _bot->RemoveRewardedQuest(questId);
    }
    _abandonedQuests.erase(questId);
    // A test starts fresh: nothing the bot gave up on before is held against it,
    // and a GM's hold on where it is ends (the test says where it goes).
    _questInteractTries.clear();
    _questObjectRetry.clear();
    _placedUntilMs = 0;

    if (wrongLevel)
    {
        uint32 level = quest->GetMinLevel();
        if (quest->GetQuestLevel() > int32(level))
            level = uint32(quest->GetQuestLevel());
        level = std::max<uint32>(1, std::min<uint32>(level, uint32(sWorld->getIntConfig(WorldIntConfigs::CONFIG_MAX_PLAYER_LEVEL))));
        if (level != _bot->getLevel())
        {
            _bot->GiveLevel(uint8(level));
            _bot->SetUInt32Value(PLAYER_FIELD_XP, 0);
            sPlayerbotMgr->InitializeBot(_bot);
        }
    }

    if (!_bot->CanTakeQuest(quest, false))
    {
        refusal = TakeQuestRefusal(_bot, quest);
        return fail(refusal.empty() ? "the server refuses the quest" : refusal);
    }
    if (!_bot->CanAddQuest(quest, false))
        return fail("the quest log or bags are full");

    _test = QuestTest();
    _test.questId = questId;
    _test.requester = requesterGuid;
    _test.startedMs = getMSTime();
    _test.savedStrategies = _strategies;

    // Quest strategy on, grind off: the bot only fights for the test quest.
    _strategies.ChangeStrategy("+quests,-grind,-follow,-stay", BotState::NonCombat);
    _strategies.Remove("grind", BotState::Combat);
    SyncFlagsFromStrategies();
    ClearTravelDestination();
    ClearForcedTarget();

    std::string failure;
    if (!BeginTestStep(TestStep::Accept, failure))
        FinishQuestTest(BotTestOutcome::Fail, failure);
    return true;
}

void PlayerbotAI::CancelQuestTest()
{
    if (!IsQuestTesting())
        return;

    uint32 const questId = _test.questId;
    _strategies = _test.savedStrategies;
    _test = QuestTest();

    ClearTravelDestination();
    _pendingTeleport.active = false;
    if (_bot && _bot->FindQuestSlot(questId) < MAX_QUEST_LOG_SIZE)
        AbandonQuest(questId);

    SyncFlagsFromStrategies();
}

void PlayerbotAI::FinishQuestTest(BotTestOutcome outcome, std::string const& message)
{
    if (!IsQuestTesting())
        return;

    BotTestResult result;
    result.questId = _test.questId;
    result.outcome = outcome;
    result.bot = _bot ? _bot->GetName() : std::string();
    result.message = message;
    result.seconds = getMSTimeDiff(_test.startedMs, getMSTime()) / IN_MILLISECONDS;
    result.requester = _test.requester;
    // Where it ended and how far the objectives got (a hand-in failure after 50/50 is not a broken quest).
    result.step = GetTestStepName();
    // After a hand-in the quest has left the log and its counters read 0.
    if (outcome != BotTestOutcome::Pass || _bot->FindQuestSlot(_test.questId) < MAX_QUEST_LOG_SIZE)
        result.objectives = TestObjectiveCounts(sObjectMgr->GetQuestTemplate(_test.questId));
    else
        result.objectives = "all done";

    CancelQuestTest();
    sBotTestMgr->Report(result);
}

bool PlayerbotAI::BeginTestStep(TestStep step, std::string& failure)
{
    Quest const* quest = sObjectMgr->GetQuestTemplate(_test.questId);
    if (!quest)
    {
        failure = "the quest template is gone";
        return false;
    }

    _test.step = step;
    _test.stepMs = 0;
    _test.idleMs = 0;
    _test.signature = QuestProgressSignature(quest);
    ClearTravelDestination();

    if (step == TestStep::Objectives)
        return true;

    bool const ender = step == TestStep::TurnIn;
    bool anyRelation = false;
    bool allHostile = false;
    uint32 blockedPhase = 0;
    bool const found = FindQuestGiverSpawn(quest, ender, _test.giverEntry, _test.giverIsObject, _test.giverSpawn,
        anyRelation, &allHostile, &blockedPhase);
    if (found && blockedPhase)
    {
        // Every spawn stands in a phase this bot is not in: walking there would only
        // end in "not at its spawn point".
        std::ostringstream out;
        out << (ender ? "turn in: ender " : "accept: starter ") << EntryLabel(_test.giverEntry, _test.giverIsObject)
            << " - giver is phased (phase " << blockedPhase << ")";
        failure = out.str();
        return false;
    }
    if (!found)
    {
        std::ostringstream out;
        if (!anyRelation && ender && IsSelfTurnIn(quest))
        {
            // Handed in from the quest log, with the player as the quest giver.
            uint32 const reward = BestRewardItem(quest);
            MakeRewardRoom(quest, reward);
            if (_bot->CanRewardQuest(quest, reward, false))
            {
                _bot->RewardQuest(quest, reward, _bot, true);
                _test.giverEntry = 0;
                return true;
            }
            failure = "turn in: the reward cannot be given (bags full, or the quest items are missing)";
            return false;
        }
        if (!anyRelation)
        {
            sBotFindings->Record(ender ? BotFindingType::QuestNoEnder : BotFindingType::QuestNoStarter,
                _test.questId, 0, _bot);
            out << (ender ? "turn in: no creature or object ends the quest"
                : "accept: no creature or object starts the quest");
            if (!ender && quest->GetSrcItemId())
                out << " (it starts from item " << quest->GetSrcItemId() << ')';
        }
        else if (allHostile)
            out << (ender ? "turn in: every ender" : "accept: every starter") << " is hostile to this bot ("
                << EntryLabel(_test.giverEntry, _test.giverIsObject) << ')';
        else
        {
            sBotFindings->Record(ender ? BotFindingType::QuestEnderNoSpawn : BotFindingType::QuestStarterNoSpawn,
                _test.questId, _test.giverEntry, _bot);
            out << (ender ? "turn in: ender " : "accept: starter ")
                << EntryLabel(_test.giverEntry, _test.giverIsObject) << " has no spawn at all";
        }
        failure = out.str();
        return false;
    }

    // Already next to it (the usual case for a turn-in at the starter).
    if (_test.giverSpawn.mapId == _bot->GetMapId()
        && _bot->GetExactDist(_test.giverSpawn.x, _test.giverSpawn.y, _test.giverSpawn.z) <= INTERACTION_DISTANCE)
        return true;

    if (!TravelToSpawn(_test.giverSpawn))
    {
        std::ostringstream out;
        out << GetTestStepName() << ": cannot travel to " << EntryLabel(_test.giverEntry, _test.giverIsObject)
            << " on map " << _test.giverSpawn.mapId;
        failure = out.str();
        return false;
    }
    return true;
}

Object* PlayerbotAI::FindTestGiver() const
{
    if (_test.giverIsObject)
        return _bot->FindNearestGameObject(_test.giverEntry, GIVER_SEARCH_RANGE);
    return _bot->FindNearestCreature(_test.giverEntry, GIVER_SEARCH_RANGE, true);
}

bool PlayerbotAI::UpdateQuestTest(uint32 elapsed)
{
    if (!IsQuestTesting() || !_bot)
        return false;

    Quest const* quest = sObjectMgr->GetQuestTemplate(_test.questId);
    if (!quest)
    {
        FinishQuestTest(BotTestOutcome::Fail, "the quest template is gone");
        return true;
    }

    if (_bot->GetGroup())
    {
        FinishQuestTest(BotTestOutcome::Skipped, std::string(GetTestStepName()) + ": the bot was invited into a group");
        return true;
    }

    if (getMSTimeDiff(_test.startedMs, getMSTime()) > TEST_TOTAL_TIMEOUT_MS)
    {
        FinishQuestTest(BotTestOutcome::Fail, std::string(GetTestStepName()) + ": the test ran out of time");
        return true;
    }

    // Fighting, traveling and teleports are the normal AI's job.
    if (_pendingTeleport.active || _bot->IsBeingTeleported())
        return true;
    if (_bot->IsInCombat() || !_bot->getAttackers().empty())
        return false;

    _test.stepMs += elapsed;
    std::string failure;

    if (_test.step == TestStep::Objectives)
    {
        QuestStatus const status = _bot->GetQuestStatus(_test.questId);
        if (status == QUEST_STATUS_COMPLETE)
        {
            if (!BeginTestStep(TestStep::TurnIn, failure))
                FinishQuestTest(BotTestOutcome::Fail, failure);
            return true;
        }
        if (status != QUEST_STATUS_INCOMPLETE)
        {
            FinishQuestTest(BotTestOutcome::Fail, "objectives: the quest failed or left the log");
            return true;
        }

        bool supported = false;
        uint32 objectId = 0;
        std::string const objective = DescribeOpenObjective(quest, supported, objectId);
        if (!supported)
        {
            FinishQuestTest(BotTestOutcome::Skipped, "objectives: a bot cannot do this one - " + objective);
            return true;
        }

        uint32 const signature = QuestProgressSignature(quest);
        if (signature != _test.signature)
        {
            _test.signature = signature;
            _test.idleMs = 0;
        }
        else
            _test.idleMs += elapsed;

        // No spawn is not a failure yet: the quest may summon what has to be killed.
        BotSpawn spawn;
        bool const haveSpawn = FindObjectiveSpawn(quest, spawn);

        if (_test.idleMs >= sPlayerbotMgr->GetTestObjectiveTimeoutMs())
        {
            std::ostringstream out;
            out << "objectives: no progress in " << (_test.idleMs / IN_MILLISECONDS) << "s on - " << objective;
            if (!haveSpawn)
                out << " (nothing for it is spawned)";
            if (_test.killsWithoutCredit)
                out << " (" << _test.killsWithoutCredit << " kill(s) gave no credit)";
            sBotFindings->Record(haveSpawn ? BotFindingType::QuestStalled : BotFindingType::QuestObjectiveNoSpawn,
                _test.questId, objectId, _bot, objective);
            FinishQuestTest(BotTestOutcome::Fail, out.str());
            return true;
        }

        // Objects to use and NPCs to talk to that are in reach.
        if (HandleQuestObjects())
            return true;
        if (HandleQuestItemPlacement())
            return true;

        // The combat engine pulls objective mobs within its hunt radius; from
        // farther away the test brings the bot to the nearest spawn. Not out of a
        // vehicle: UpdateVehicle drives it there (the Hot Rod's three friends).
        if (haveSpawn && !_bot->GetVehicle() && !HasTravelDestination() && !SelectQuestObjectiveTarget()
            && (spawn.mapId != _bot->GetMapId()
                || _bot->GetExactDist(spawn.x, spawn.y, spawn.z) > QUEST_HUNT_RADIUS
                || FindLiveQuestKill(spawn)))
        {
            if (TravelToSpawn(spawn))
                return true;
        }
        return false;
    }

    // Accept and TurnIn: get to the quest giver and use it.
    bool const ender = _test.step == TestStep::TurnIn;
    if (ender && _bot->GetQuestStatus(_test.questId) != QUEST_STATUS_COMPLETE
        && _bot->FindQuestSlot(_test.questId) >= MAX_QUEST_LOG_SIZE)
    {
        // Self turn-in already rewarded it in BeginTestStep.
        FinishQuestTest(BotTestOutcome::Pass, std::string());
        return true;
    }
    if (HasTravelDestination())
    {
        if (_test.stepMs > TEST_GIVER_TIMEOUT_MS)
        {
            sBotFindings->RecordAt(BotFindingType::PathFailed, _bot, _test.giverSpawn.x, _test.giverSpawn.y,
                _test.giverSpawn.z, "quest giver " + EntryLabel(_test.giverEntry, _test.giverIsObject));
            FinishQuestTest(BotTestOutcome::Fail, std::string(GetTestStepName()) + ": could not walk to "
                + EntryLabel(_test.giverEntry, _test.giverIsObject));
            return true;
        }
        return false;
    }

    Object* giver = FindTestGiver();
    if (!giver)
    {
        bool const atSpawn = _test.giverSpawn.mapId == _bot->GetMapId()
            && _bot->GetExactDist(_test.giverSpawn.x, _test.giverSpawn.y, _test.giverSpawn.z) <= GIVER_SEARCH_RANGE / 2;
        if (!atSpawn && _test.stepMs <= TEST_GIVER_TIMEOUT_MS)
        {
            TravelToSpawn(_test.giverSpawn);
            return true;
        }
        if (atSpawn && _test.stepMs <= TEST_GIVER_MISSING_MS)
            return true;

        if (!atSpawn)
        {
            sBotFindings->RecordAt(BotFindingType::PathFailed, _bot, _test.giverSpawn.x, _test.giverSpawn.y,
                _test.giverSpawn.z, "quest giver " + EntryLabel(_test.giverEntry, _test.giverIsObject));
            FinishQuestTest(BotTestOutcome::Fail, std::string(GetTestStepName()) + ": could not get to the spawn point of "
                + EntryLabel(_test.giverEntry, _test.giverIsObject));
            return true;
        }

        // At the spawn and still not in its phase: the phase's conditions (a quest
        // state, often) are not met for this bot. Anji Autumnlight, Ki'ta Arrowtusk.
        if (uint32 const phase = sBotSpawnIndex->GetUnseenPhase(_test.giverSpawn, _bot))
        {
            std::ostringstream out;
            out << GetTestStepName() << ": " << EntryLabel(_test.giverEntry, _test.giverIsObject)
                << " - giver is phased (phase " << phase << ")";
            FinishQuestTest(BotTestOutcome::Fail, out.str());
            return true;
        }
        sBotFindings->Record(ender ? BotFindingType::QuestEnderMissing : BotFindingType::QuestStarterMissing,
            _test.questId, _test.giverEntry, _bot);
        FinishQuestTest(BotTestOutcome::Fail, std::string(GetTestStepName()) + ": "
            + EntryLabel(_test.giverEntry, _test.giverIsObject)
            + " is not at its spawn point (dead, despawned, or in a phase the bot is not in)");
        return true;
    }

    WorldObject* giverObject = giver->ToCreature() ? static_cast<WorldObject*>(giver->ToCreature())
        : static_cast<WorldObject*>(giver->ToGameObject());
    if (giverObject && !_bot->IsWithinDistInMap(giverObject, INTERACTION_DISTANCE))
    {
        if (_test.stepMs > TEST_GIVER_TIMEOUT_MS)
        {
            sBotFindings->RecordAt(BotFindingType::PathFailed, _bot, giverObject->GetPositionX(),
                giverObject->GetPositionY(), giverObject->GetPositionZ(),
                "quest giver " + EntryLabel(_test.giverEntry, _test.giverIsObject));
            FinishQuestTest(BotTestOutcome::Fail, std::string(GetTestStepName()) + ": could not reach "
                + EntryLabel(_test.giverEntry, _test.giverIsObject));
            return true;
        }
        MoveToPosition(giverObject->GetPositionX(), giverObject->GetPositionY(), giverObject->GetPositionZ());
        return true;
    }

    if (!ender)
    {
        if (!AcceptQuest(quest, giver))
        {
            std::string reason = "the quest did not enter the log";
            if (!giver->hasQuest(_test.questId))
                reason = "the starter does not offer the quest";
            else if (!_bot->CanInteractWithQuestGiver(giver))
                reason = "the starter cannot be interacted with (hostile, not a quest giver, or out of reach)";
            else if (!_bot->CanTakeQuest(quest, false))
            {
                reason = TakeQuestRefusal(_bot, quest);
                if (reason.empty())
                    reason = "the server refuses the quest";
            }
            sBotFindings->Record(BotFindingType::QuestAcceptFailed, _test.questId, 0, _bot, reason);
            FinishQuestTest(BotTestOutcome::Fail, "accept: " + reason);
            return true;
        }

        if (_bot->FindQuestSlot(_test.questId) >= MAX_QUEST_LOG_SIZE)
        {
            FinishQuestTest(BotTestOutcome::Pass, "completed on accept");
            return true;
        }
        if (!BeginTestStep(TestStep::Objectives, failure))
            FinishQuestTest(BotTestOutcome::Fail, failure);
        return true;
    }

    // Full bags fail the hand-in after every objective is done (13560 with 50/50): make room first.
    MakeRewardRoom(quest, BestRewardItem(quest));
    if (!TurnInQuest(quest, giver))
    {
        std::string reason = "the quest stayed in the log";
        if (!giver->hasInvolvedQuest(_test.questId))
            reason = "the ender does not take the quest";
        else if (!_bot->CanInteractWithQuestGiver(giver))
            reason = "the ender cannot be interacted with (hostile, not a quest giver, or out of reach)";
        else if (!_bot->CanRewardQuest(quest, BestRewardItem(quest), false))
            reason = "the reward cannot be given (bags full, or the quest items are missing)";
        sBotFindings->Record(BotFindingType::QuestTurnInFailed, _test.questId, 0, _bot, reason);
        FinishQuestTest(BotTestOutcome::Fail, "turn in: " + reason);
        return true;
    }

    FinishQuestTest(BotTestOutcome::Pass, std::string());
    return true;
}

// ---------------------------------------------------------------------------
// Test setup and reporting (mod-tester-playerbots#4)
// ---------------------------------------------------------------------------

std::string PlayerbotAI::ScriptOnlyCredit(Quest const* quest)
{
    if (!quest || !sBotSpawnIndex->IsLoaded())
        return std::string();
    // An item the quest gives (or needs as a source) may be what credits it: the bot uses quest items.
    if (quest->GetSrcItemId())
        return std::string();
    for (uint8 i = 0; i < QUEST_SOURCE_ITEM_IDS_COUNT; ++i)
        if (quest->RequiredSourceItemId[i])
            return std::string();
    // Spell clicks and area triggers the bot knows how to use may be what credits a marker.
    if (!sBotSpawnIndex->GetQuestSpellClickers(quest->GetQuestId()).empty()
        || !sBotSpawnIndex->GetQuestAreaTriggers(quest->GetQuestId()).empty()
        || !sBotSpawnIndex->GetQuestGoobers(quest->GetQuestId()).empty())
        return std::string();

    for (QuestObjective const* objective : quest->m_questObjectives)
    {
        if (!objective || objective->Type != QUEST_OBJECTIVE_TYPE_NPC || objective->ObjectId <= 0)
            continue;
        uint32 const entry = uint32(objective->ObjectId);
        CreatureTemplate const* info = sObjectMgr->GetCreatureTemplate(entry);
        if (!info)
            continue;
        // A creature a bot can fight or talk to: its spawns count. An invisible trigger that can't be
        // selected and has no script of its own is only ever credited by something else.
        bool const marker = (info->flags_extra & CREATURE_FLAG_EXTRA_TRIGGER)
            || (info->unit_flags & UNIT_FLAG_NOT_SELECTABLE);
        if (info->ScriptID || !info->AIName.empty())
            continue;
        if (!marker && sBotSpawnIndex->HasSpawn(entry, false))
            continue;
        if (!sBotSpawnIndex->GetKillCreditSources(entry).empty()
            || !sBotSpawnIndex->GetScriptCreditSources(entry).empty()
            || !sBotSpawnIndex->GetCreatureSummoners(entry).empty())
            continue;
        std::ostringstream out;
        out << EntryLabel(entry, false) << " x" << ObjectiveNeed(objective);
        return out.str();
    }
    return std::string();
}

std::string PlayerbotAI::ReadyForTest()
{
    if (!_bot || !_bot->IsInWorld() || _clientControlled || _bot->IsBeingTeleported())
        return std::string();
    std::vector<std::string> done;
    if (!_bot->IsAlive())
    {
        _bot->ResurrectPlayer(1.0f);
        _bot->SpawnCorpseBones();
        done.push_back("resurrected");
    }
    if (_bot->IsInCombat() || !_bot->getAttackers().empty())
    {
        _bot->AttackStop();
        _bot->CombatStop(true);
        _bot->getHostileRefManager().deleteReferences();
        ClearForcedTarget();
        done.push_back("taken out of combat");
    }
    if (_bot->GetMap()->Instanceable())
    {
        _bot->TeleportTo(_bot->m_homebindMapId, _bot->m_homebindX, _bot->m_homebindY, _bot->m_homebindZ,
            _bot->GetOrientation());
        done.push_back("teleported out of the instance to its home");
    }
    std::string out;
    for (std::string const& what : done)
        out += (out.empty() ? "" : ", ") + what;
    return out;
}

bool PlayerbotAI::PrepareTestChain(uint32 questId, std::string* note)
{
    auto fail = [note](std::string const& why)
    {
        if (note)
            *note = why;
        return false;
    };
    Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
    if (!quest)
        return fail("no such quest");
    if (!_bot || !_bot->IsInWorld() || _clientControlled)
        return fail("not a bot that can run tests");
    if (!sPlayerbotMgr->IsTestBot(_bot->GetGUID()))
        return fail("prep changes the bot's quest history, so it is for test bots only (.playerbots testbot add)");
    if (IsQuestTesting())
        return fail("already running a test");
    std::string const side = QuestSideRefusal(quest);
    if (!side.empty())
        return fail(side);

    // Every earlier quest of the chain this bot could have done, earliest first: PrevQuestId, quests whose
    // NextQuestId or NextQuestIdChain lead here; one quest per exclusive group; other races' and classes'
    // variants left out.
    std::vector<uint32> order;
    std::unordered_set<uint32> seen;
    std::unordered_set<int32> groups;
    std::function<void(Quest const*, uint32)> walk = [&](Quest const* q, uint32 depth)
    {
        if (depth > 80 || order.size() >= 200)
            return;
        std::vector<uint32> prevs;
        for (int32 prev : q->prevQuests)
            if (prev > 0)
                prevs.push_back(uint32(prev));
        for (uint32 prev : q->prevChainQuests)
            prevs.push_back(prev);
        for (uint32 prev : prevs)
        {
            if (seen.count(prev) || prev == questId)
                continue;
            Quest const* p = sObjectMgr->GetQuestTemplate(prev);
            if (!p)
                continue;
            if (p->GetRequiredRaces() && !(p->GetRequiredRaces() & _bot->getRaceMask()))
                continue;
            if (p->GetRequiredClasses() && !(p->GetRequiredClasses() & _bot->getClassMask()))
                continue;
            if (p->GetExclusiveGroup() > 0 && groups.count(p->GetExclusiveGroup()))
                continue;
            if (DisableMgr::IsDisabledFor(DISABLE_TYPE_QUEST, prev, nullptr))
                continue;
            seen.insert(prev);
            if (p->GetExclusiveGroup() > 0)
                groups.insert(p->GetExclusiveGroup());
            walk(p, depth + 1);
            order.push_back(prev);
        }
    };
    walk(quest, 0);

    // The quest itself starts fresh, and so do the later quests of its chain: the core
    // refuses a quest whose next chain quest is done or in the log, and their phases would
    // hide the quest's NPCs (Kibur had all of Gilneas done when 14093 was tested again).
    std::vector<uint32> later;
    {
        std::unordered_set<uint32> seen{ questId };
        std::vector<uint32> todo{ questId };
        ObjectMgr::QuestMap const& all = sObjectMgr->GetQuestTemplates();
        while (!todo.empty() && later.size() < 80)
        {
            uint32 const id = todo.back();
            todo.pop_back();
            std::vector<uint32> next;
            if (Quest const* q = sObjectMgr->GetQuestTemplate(id))
                if (q->GetNextQuestInChain())
                    next.push_back(q->GetNextQuestInChain());
            for (auto const& kv : all)
                if (kv.second->GetPrevQuestId() == int32(id))
                    next.push_back(kv.first);
            for (uint32 n : next)
                if (seen.insert(n).second)
                {
                    later.push_back(n);
                    todo.push_back(n);
                }
        }
    }
    uint32 undone = 0;
    for (uint32 id : later)
    {
        bool touched = false;
        if (_bot->FindQuestSlot(id) < MAX_QUEST_LOG_SIZE)
        {
            AbandonQuest(id);
            touched = true;
        }
        if (_bot->IsQuestRewarded(id))
        {
            _bot->RemoveRewardedQuest(id);
            touched = true;
        }
        undone += touched ? 1 : 0;
    }
    if (_bot->FindQuestSlot(questId) < MAX_QUEST_LOG_SIZE)
        AbandonQuest(questId);
    _bot->RemoveRewardedQuest(questId);
    _abandonedQuests.erase(questId);
    _placedUntilMs = 0;

    uint32 level = std::max<uint32>(1, quest->GetMinLevel());
    level = std::min<uint32>(level, uint32(sWorld->getIntConfig(WorldIntConfigs::CONFIG_MAX_PLAYER_LEVEL)));
    if (_bot->getLevel() < level)
    {
        _bot->GiveLevel(uint8(level));
        _bot->SetUInt32Value(PLAYER_FIELD_XP, 0);
        sPlayerbotMgr->InitializeBot(_bot);
    }

    uint32 rewarded = 0;
    for (uint32 id : order)
    {
        if (_bot->IsQuestRewarded(id))
            continue;
        Quest const* q = sObjectMgr->GetQuestTemplate(id);
        if (_bot->FindQuestSlot(id) < MAX_QUEST_LOG_SIZE)
            AbandonQuest(id);
        uint32 const reward = BestRewardItem(q);
        MakeRewardRoom(q, reward);
        // As a player hands it in: reward items, spells and the quest's phase changes (spell_area).
        _bot->RewardQuest(q, reward, _bot, false);
        ++rewarded;
    }
    _bot->UpdatePhasing();
    _bot->UpdateAreaDependentAuras(_bot->GetAreaId());

    std::ostringstream out;
    out << "rewarded " << rewarded << " earlier quest(s)";
    if (order.size() != rewarded)
        out << " (" << (order.size() - rewarded) << " already done)";
    if (undone)
        out << ", " << undone << " later quest(s) undone";
    out << ", level " << uint32(_bot->getLevel());

    uint32 entry = 0;
    bool isObject = false;
    bool anyRelation = false;
    bool allHostile = false;
    uint32 blockedPhase = 0;
    BotSpawn spawn;
    if (FindQuestGiverSpawn(quest, false, entry, isObject, spawn, anyRelation, &allHostile, &blockedPhase))
    {
        ClearTravelDestination();
        _pendingTeleport.active = false;
        TryDismount();
        if (BotTeleportMaps::TeleportToSpawn(_bot, spawn.mapId, spawn.x, spawn.y, spawn.z))
            out << ", teleported to " << EntryLabel(entry, isObject) << " (map " << spawn.mapId << ')';
        else
            out << ", could not teleport to " << EntryLabel(entry, isObject);
        if (blockedPhase)
            out << " (its spawn is in phase " << blockedPhase << ", not yet seen by the bot)";
    }
    else
        out << ", no starter spawn to teleport to";
    if (note)
        *note = out.str();
    return true;
}

std::string PlayerbotAI::TestObjectiveCounts(Quest const* quest) const
{
    if (!quest || !_bot)
        return std::string();
    uint16 const slot = _bot->FindQuestSlot(quest->GetQuestId());
    std::ostringstream out;
    for (QuestObjective const* objective : quest->m_questObjectives)
    {
        if (!objective)
            continue;
        uint32 have = 0;
        std::string what = objective->Description;
        switch (objective->Type)
        {
            case QUEST_OBJECTIVE_TYPE_ITEM:
                have = _bot->GetItemCount(objective->ObjectId, true);
                if (what.empty())
                    if (ItemTemplate const* item = sObjectMgr->GetItemTemplate(objective->ObjectId))
                        what = item->Name1;
                break;
            case QUEST_OBJECTIVE_TYPE_NPC:
            case QUEST_OBJECTIVE_TYPE_GO:
            case QUEST_OBJECTIVE_TYPE_NPC_INTERACT:
                if (slot < MAX_QUEST_LOG_SIZE)
                    have = _bot->GetQuestSlotCounter(slot, objective->Index);
                if (what.empty())
                    what = EntryLabel(uint32(objective->ObjectId), objective->Type == QUEST_OBJECTIVE_TYPE_GO);
                break;
            default:
                if (slot < MAX_QUEST_LOG_SIZE)
                    have = _bot->GetQuestSlotCounter(slot, objective->Index);
                if (what.empty())
                    what = "objective " + std::to_string(objective->Index);
                break;
        }
        uint32 const need = ObjectiveNeed(objective);
        out << (out.tellp() ? "; " : "") << what << ' ' << std::min(have, need) << '/' << need;
    }
    return out.str();
}

uint32 PlayerbotAI::MakeRewardRoom(Quest const* quest, uint32 reward)
{
    if (!quest || !_bot || _bot->CanRewardQuest(quest, reward, false))
        return 0;
    // Missing quest items are not a matter of room.
    if (!_bot->CanRewardQuest(quest, false))
        return 0;

    std::unordered_set<uint32> keep;
    for (QuestObjective const* objective : quest->m_questObjectives)
        if (objective && objective->Type == QUEST_OBJECTIVE_TYPE_ITEM)
            keep.insert(uint32(objective->ObjectId));
    for (uint8 i = 0; i < QUEST_SOURCE_ITEM_IDS_COUNT; ++i)
        if (quest->RequiredSourceItemId[i])
            keep.insert(quest->RequiredSourceItemId[i]);
    if (quest->GetSrcItemId())
        keep.insert(quest->GetSrcItemId());

    uint32 destroyed = 0;
    while (destroyed < 12 && !_bot->CanRewardQuest(quest, reward, false))
    {
        Item* worst = nullptr;
        uint64 worstScore = 0;
        auto consider = [&](Item* item)
        {
            if (!item || item->IsNotEmptyBag() || item->IsBag())
                return;
            ItemTemplate const* proto = item->GetTemplate();
            if (!proto || keep.count(proto->ItemId) || proto->StartQuest || proto->Class == ITEM_CLASS_QUEST
                || proto->Bonding == BIND_QUEST_ITEM || proto->Bonding == BIND_QUEST_ITEM1)
                return;
            uint64 const score = (uint64(proto->Quality) << 40) + uint64(proto->SellPrice) * item->GetCount();
            if (!worst || score < worstScore)
            {
                worst = item;
                worstScore = score;
            }
        };
        for (uint8 slot = INVENTORY_SLOT_ITEM_START; slot < INVENTORY_SLOT_ITEM_END; ++slot)
            consider(_bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot));
        for (uint8 bag = INVENTORY_SLOT_BAG_START; bag < INVENTORY_SLOT_BAG_END; ++bag)
            if (Bag* pBag = _bot->GetBagByPos(bag))
                for (uint32 slot = 0; slot < pBag->GetBagSize(); ++slot)
                    consider(_bot->GetItemByPos(bag, uint8(slot)));
        if (!worst)
            break;
        _bot->DestroyItem(worst->GetBagSlot(), worst->GetSlot(), true);
        ++destroyed;
    }
    if (destroyed)
        SF_LOG_INFO("modules", "[mod-playerbots] %s destroyed %u item(s) to make room for the reward of quest %u.",
            _bot->GetName().c_str(), destroyed, quest->GetQuestId());
    return destroyed;
}
