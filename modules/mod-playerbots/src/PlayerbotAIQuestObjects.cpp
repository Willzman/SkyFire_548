/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - quest objectives that are not kills.
*
* Use an object (goober credit), open a chest that holds a quest item, talk
* to an NPC. The bot does what the client opcode handlers do: GameObject::Use
* and the loot it opens, or gossip hello plus the first plain gossip option.
* Modeled on mod-playerbots' quest interaction (NewRpgBaseAction); the code is
* written against SkyFire's 5.4.8 objective data.
*/

#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#include "BotFindings.h"
#include "BotSpawnIndex.h"
#include "engine/BotMovement.h"
#include "ConditionMgr.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "DBCStores.h"
#include "Bag.h"
#include "CellImpl.h"
#include "GameObject.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "GossipDef.h"
#include "LootMgr.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "TemporarySummon.h"
#include "Vehicle.h"
#include "WorldSession.h"

namespace
{
    // Same reach as the pull radius for quest mobs (BOT_QUEST_HUNT_RADIUS).
    float const QUEST_OBJECT_RANGE = 40.0f;
    float const QUEST_PET_LEFT_BEHIND = 40.0f; // from here on a quest's own pet is called again
    // An object or NPC just used is left alone this long (cast bars, respawn, scripted events).
    uint32 const QUEST_OBJECT_RETRY_MS = 10 * IN_MILLISECONDS;
    // An object that credits each player once is left alone this long after a use.
    uint32 const QUEST_OBJECT_ONCE_MS = 15 * MINUTE * IN_MILLISECONDS;
    // Uses in a row that changed nothing before the entry is given up on.
    uint8 const QUEST_OBJECT_MAX_TRIES = 4;
    uint8 const QUEST_OBJECT_GIVEN_UP = 0xFF;
    // AI ticks (500 ms) spent walking to one object before it is left alone for a while.
    uint32 const QUEST_OBJECT_APPROACH_TICKS = 60;
    uint32 const QUEST_OBJECT_UNREACHABLE_MS = 2 * MINUTE * IN_MILLISECONDS;
    // How close the bot walks before it casts a spell or uses an item on a quest creature.
    float const QUEST_CAST_RANGE = 15.0f;
    uint32 const QUEST_CAST_RETRY_MS = 3 * IN_MILLISECONDS;
    // Quest items used in the quest area (HandleQuestItemPlacement).
    // How near its creature a quest's vehicle is called (the Hot Rod picks up within 8 yd).
    float const QUEST_PLACE_VEHICLE_REACH = 6.0f;
    float const QUEST_PLACE_MIN_RADIUS = 15.0f;
    float const QUEST_PLACE_MAX_RADIUS = 60.0f;
    float const QUEST_PLACE_SPACING = 12.0f;
    uint32 const QUEST_PLACE_INTERVAL_MS = 4 * IN_MILLISECONDS;
    uint8 const QUEST_PLACE_MAX_USES = 6;
    float const QUEST_PLACE_AREA_MARGIN = 30.0f; // past the POI, for spells tied to an area
    float const QUEST_PLACE_AREA_STEP = 3.0f;
    float const QUEST_PLACE_KEY_REACH = 5.0f; // from an object the item unlocks
    // A spell that summons something (a Swoop Egg that a Defiant Swoop comes for after
    // waves of attackers): stay by it this long, fighting what comes, before using the
    // item again.
    uint32 const QUEST_PLACE_SUMMON_WAIT_MS = 2 * MINUTE * IN_MILLISECONDS;
    float const QUEST_PLACE_SUMMON_SEARCH = 60.0f;
    float const QUEST_PLACE_SUMMON_STAY = 8.0f;
    // A spell that needs a spell focus (Place Swoop Egg: a Swoop Nest): the bot looks
    // this far around for one it has not used yet.
    float const QUEST_PLACE_FOCUS_SEARCH = 150.0f;
    // A creature the cast would not start on (it already has the spell's effect: a
    // Revantusk Hexxer still "Recently Enraged" from the drums) is skipped this long.
    uint32 const QUEST_CAST_REFUSED_MS = MINUTE * IN_MILLISECONDS;
    // A quest giver object this close is walked to (the NPC search uses about as much).
    float const QUEST_GIVER_OBJECT_RANGE = 30.0f;
    uint32 const QUEST_GIVER_OBJECT_SEARCH_MS = 2 * IN_MILLISECONDS;
    // Ticks of walking to one before it counts as out of reach for a while.
    uint32 const QUEST_GIVER_OBJECT_APPROACH_TICKS = 40;
    uint32 const QUEST_GIVER_OBJECT_RETRY_MS = 5 * MINUTE * IN_MILLISECONDS;
    // How often the bags are checked for items that start a quest.
    uint32 const QUEST_START_ITEM_INTERVAL = 30 * IN_MILLISECONDS;

    class QuestGiverObjectCheck
    {
    public:
        QuestGiverObjectCheck(Player const* bot, float range) : _bot(bot), _range(range) { }
        bool operator()(GameObject* go) const
        {
            return go->GetGoType() == GAMEOBJECT_TYPE_QUESTGIVER && go->isSpawned()
                && _bot->IsWithinDistInMap(go, _range) && _bot->CanSeeOrDetect(go);
        }
    private:
        Player const* _bot;
        float _range;
    };

    uint16 ObjectiveNeed(QuestObjective const* objective)
    {
        return uint16(objective->Amount > 0 ? objective->Amount : 1);
    }

    // Creatures a quest item's spell is used on or next to, from the spell's conditions:
    // CONDITION_OBJECT_ENTRY on a creature (on it, range 0) and CONDITION_NEAR_CREATURE
    // (within its range), on the spell (source 17) or an effect's targets (source 13).
    // A spell that also wants the target hurt (CONDITION_HP_PCT) is left out: the bot
    // would cast it on a healthy mob for nothing.
    void QuestItemSpellTargets(uint32 spellId, std::vector<std::pair<uint32, float>>& out)
    {
        size_t const first = out.size();
        bool needsHurt = false;
        auto consider = [&](Condition const* cond)
        {
            if (!cond || cond->NegativeCondition)
                return;
            switch (cond->ConditionType)
            {
                case CONDITION_OBJECT_ENTRY:
                    if (cond->ConditionValue1 == uint32(TypeID::TYPEID_UNIT) && cond->ConditionValue2)
                        out.emplace_back(cond->ConditionValue2, 0.0f);
                    break;
                case CONDITION_NEAR_CREATURE:
                    if (cond->ConditionValue1)
                        out.emplace_back(cond->ConditionValue1, float(cond->ConditionValue2));
                    break;
                case CONDITION_HP_PCT:
                    needsHurt = true;
                    break;
                default:
                    break;
            }
        };

        ConditionList const conditions = sConditionMgr->GetConditionsForNotGroupedEntry(CONDITION_SOURCE_TYPE_SPELL, spellId);
        for (Condition const* cond : conditions)
            consider(cond);
        if (SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId))
            for (uint8 i = 0; i < MAX_SPELL_EFFECTS; ++i)
                if (info->Effects[i].ImplicitTargetConditions)
                    for (Condition const* cond : *info->Effects[i].ImplicitTargetConditions)
                        consider(cond);
        if (needsHurt)
            out.resize(first);
    }
}

void PlayerbotAI::CollectQuestInteractTargets(std::vector<QuestInteractTarget>& out) const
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

        // NPCs the quest has the bot click (a cage, a mount, a cannon to man).
        for (uint32 clicker : sBotSpawnIndex->GetQuestSpellClickers(questId))
        {
            QuestInteractTarget target;
            target.questId = questId;
            target.entry = clicker;
            target.scripted = true;
            target.kind = BotCreditKind::SpellClick;
            out.push_back(target);
        }

        // Objects that open only to the quest (goober data1): their script gives the credit
        // (Merchant Square Doors: a citizen flees, Market Homes Evacuated is credited).
        for (uint32 goober : sBotSpawnIndex->GetQuestGoobers(questId))
        {
            bool objective = false;
            for (QuestObjective const* o : quest->m_questObjectives)
                if (o && o->Type == QUEST_OBJECTIVE_TYPE_GO && uint32(o->ObjectId) == goober)
                    objective = true;
            if (objective)
                continue;
            QuestInteractTarget target;
            target.questId = questId;
            target.entry = goober;
            target.gameobject = true;
            target.once = true;
            out.push_back(target);
        }

        for (QuestObjective const* objective : quest->m_questObjectives)
        {
            if (!objective)
                continue;

            QuestInteractTarget target;
            target.questId = questId;
            switch (objective->Type)
            {
                case QUEST_OBJECTIVE_TYPE_GO:
                case QUEST_OBJECTIVE_TYPE_NPC_INTERACT:
                    if (_bot->GetQuestSlotCounter(slot, objective->Index) >= ObjectiveNeed(objective))
                        continue;
                    target.entry = objective->ObjectId;
                    target.gameobject = objective->Type == QUEST_OBJECTIVE_TYPE_GO;
                    out.push_back(target);
                    break;
                case QUEST_OBJECTIVE_TYPE_NPC:
                    // Credit a script gives for talking to, clicking or casting on a creature.
                    if (_bot->GetQuestSlotCounter(slot, objective->Index) >= ObjectiveNeed(objective))
                        continue;
                    for (BotCreditSource const& source : sBotSpawnIndex->GetScriptCreditSources(objective->ObjectId))
                    {
                        if (source.kind == BotCreditKind::Kill
                            || (source.kind == BotCreditKind::SpellHit && !source.param1)
                            || !CanUseCreditSource(source))
                            continue;
                        target.entry = source.entry;
                        target.scripted = true;
                        target.kind = source.kind;
                        target.param1 = source.param1;
                        target.param2 = source.param2;
                        out.push_back(target);
                    }
                    // Never spawned, summoned by using an object (Bad Corn brings a Corn Stalker):
                    // use the object, then the kill is the usual fight.
                    if (!sBotSpawnIndex->HasSpawn(uint32(objective->ObjectId), false))
                        for (uint32 summoner : sBotSpawnIndex->GetCreatureSummoners(uint32(objective->ObjectId)))
                        {
                            QuestInteractTarget use;
                            use.questId = questId;
                            use.entry = summoner;
                            use.gameobject = true;
                            out.push_back(use);
                        }
                    break;
                case QUEST_OBJECTIVE_TYPE_ITEM:
                    if (_bot->GetItemCount(objective->ObjectId, true) >= ObjectiveNeed(objective))
                        continue;
                    target.gameobject = true;
                    target.container = true;
                    for (uint32 container : sBotSpawnIndex->GetItemContainers(objective->ObjectId))
                    {
                        target.entry = container;
                        out.push_back(target);
                    }
                    break;
                default:
                    break;
            }
        }

        // Items the quest gives or needs, used on or next to the creature their spell's
        // conditions name (Revantusk War Drums on a Hexxer, Runes of Return on a miner). Most quests
        // with a credit creature that is never spawned get the credit this way; about 400
        // of them name their target in conditions. No progress after a few uses and the
        // entry is given up on, as for any other interact target.
        uint32 const items[] = { quest->GetSrcItemId(), quest->RequiredSourceItemId[0], quest->RequiredSourceItemId[1],
            quest->RequiredSourceItemId[2], quest->RequiredSourceItemId[3] };
        for (uint32 itemId : items)
        {
            ItemTemplate const* proto = itemId ? sObjectMgr->GetItemTemplate(itemId) : nullptr;
            if (!proto || !_bot->HasItemCount(itemId, 1))
                continue;
            for (uint8 i = 0; i < MAX_ITEM_PROTO_SPELLS; ++i)
            {
                int32 const spellId = proto->Spells[i].SpellId;
                if (spellId <= 0 || proto->Spells[i].SpellTrigger != ITEM_SPELLTRIGGER_ON_USE)
                    continue;
                std::vector<std::pair<uint32, float>> targets;
                QuestItemSpellTargets(uint32(spellId), targets);
                for (auto const& [entry, range] : targets)
                {
                    if (!sBotSpawnIndex->HasSpawn(entry, false))
                        continue;
                    QuestInteractTarget target;
                    target.questId = questId;
                    target.entry = entry;
                    target.scripted = true;
                    target.kind = BotCreditKind::SpellHit;
                    target.param1 = uint32(spellId);
                    target.range = range;
                    out.push_back(target);
                }
            }
        }
    }
}

// A quest item used anywhere in the quest's area, with no creature to aim at: Swoop Eggs
// left in the nests (Early Adoption), a totem or a trap set down. The spell needs no unit
// target and its conditions name none; the credit creature is never spawned (a script
// summons it, or credits the bot when the item is used). Walk to the objective's map area
// (quest POI), use the item at a few spots, and give up when nothing moves.
namespace
{
    // Spawned spell focus objects of one focus id within range (Swoop Nests).
    class BotSpellFocusCheck
    {
    public:
        BotSpellFocusCheck(WorldObject const* source, uint32 focusId, float range)
            : _source(source), _focusId(focusId), _range(range) { }
        bool operator()(GameObject* go) const
        {
            GameObjectTemplate const* info = go->GetGOInfo();
            return info && info->type == GAMEOBJECT_TYPE_SPELL_FOCUS && info->spellFocus.focusId == _focusId
                && go->isSpawned() && _source->IsWithinDist(go, _range, false);
        }
    private:
        WorldObject const* _source;
        uint32 _focusId;
        float _range;
    };

    // Spawned objects within range whose lock opens with one item (Demon Portals and the
    // Hand of Iruxos).
    class BotKeyLockCheck
    {
    public:
        BotKeyLockCheck(WorldObject const* source, uint32 itemId, float range)
            : _source(source), _itemId(itemId), _range(range) { }
        bool operator()(GameObject* go) const
        {
            GameObjectTemplate const* info = go->GetGOInfo();
            if (!info || !go->isSpawned() || !_source->IsWithinDist(go, _range, false))
                return false;
            LockEntry const* lock = sLockStore.LookupEntry(info->GetLockId());
            if (!lock)
                return false;
            for (uint8 i = 0; i < MAX_LOCK_CASE; ++i)
                if (lock->Type[i] == LOCK_KEY_ITEM && lock->Index[i] == _itemId)
                    return true;
            return false;
        }
    private:
        WorldObject const* _source;
        uint32 _itemId;
        float _range;
    };
}

bool PlayerbotAI::HandleQuestItemPlacement()
{
    // Travel already under way (to this area or elsewhere): let the travel action walk it.
    if (!_bot || _bot->IsInCombat() || BotMovement::IsCasting(_bot) || _pendingTeleport.active || HasTravelDestination())
        return false;
    uint32 const now = getMSTime();

    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId || (_test.questId && questId != _test.questId) || IsQuestAbandoned(questId))
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest || _bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE)
            continue;

        // An open kill objective with nothing in the world that gives its credit.
        QuestObjective const* open = nullptr;
        for (QuestObjective const* objective : quest->m_questObjectives)
        {
            if (!objective || objective->Type != QUEST_OBJECTIVE_TYPE_NPC
                || _bot->GetQuestSlotCounter(slot, objective->Index) >= ObjectiveNeed(objective))
                continue;
            uint32 const entry = uint32(objective->ObjectId);
            // On foot, the item calls the vehicle again (it is gone after a relog).
            if (sBotSpawnIndex->IsVehicleCredit(entry))
            {
                if (_bot->GetVehicle())
                    continue;
            }
            else if (sBotSpawnIndex->HasSpawn(entry, false) || !sBotSpawnIndex->GetKillCreditSources(entry).empty()
                || !sBotSpawnIndex->GetScriptCreditSources(entry).empty())
                continue;
            open = objective;
            break;
        }
        if (!open)
            continue;

        // The item, with an on-use spell that needs no unit target.
        Item* item = nullptr;
        uint32 spellId = 0;
        uint32 const items[] = { quest->GetSrcItemId(), quest->RequiredSourceItemId[0], quest->RequiredSourceItemId[1],
            quest->RequiredSourceItemId[2], quest->RequiredSourceItemId[3] };
        for (uint32 itemId : items)
        {
            ItemTemplate const* proto = itemId ? sObjectMgr->GetItemTemplate(itemId) : nullptr;
            if (!proto || !_bot->HasItemCount(itemId, 1))
                continue;
            for (uint8 i = 0; i < MAX_ITEM_PROTO_SPELLS && !spellId; ++i)
            {
                int32 const id = proto->Spells[i].SpellId;
                SpellInfo const* info = id > 0 && proto->Spells[i].SpellTrigger == ITEM_SPELLTRIGGER_ON_USE
                    ? sSpellMgr->GetSpellInfo(uint32(id)) : nullptr;
                if (!info || info->NeedsExplicitUnitTarget())
                    continue;
                std::vector<std::pair<uint32, float>> targets;
                QuestItemSpellTargets(uint32(id), targets);
                if (!targets.empty())
                    continue; // aimed at a creature: CollectQuestInteractTargets
                spellId = uint32(id);
            }
            if (spellId)
            {
                item = FindItemCastingSpell(spellId);
                break;
            }
        }
        if (!item)
            continue;

        // The objective's area on the quest map, from its POI.
        QuestPOIVector const* pois = sObjectMgr->GetQuestPOIVector(questId);
        QuestPOI const* area = nullptr;
        if (pois)
            for (QuestPOI const& poi : *pois)
                if (poi.MapId == _bot->GetMapId() && !poi.points.empty() && poi.ObjectiveIndex >= 0
                    && (!area || poi.ObjectiveIndex == int32(open->Index)))
                    area = &poi;
        if (!area)
            continue;
        float cx = 0.0f, cy = 0.0f;
        for (QuestPOIPoint const& point : area->points)
        {
            cx += float(point.x);
            cy += float(point.y);
        }
        cx /= float(area->points.size());
        cy /= float(area->points.size());
        float radius = 0.0f;
        for (QuestPOIPoint const& point : area->points)
            radius = std::max(radius, std::hypot(float(point.x) - cx, float(point.y) - cy));
        radius = std::min(std::max(radius, QUEST_PLACE_MIN_RADIUS), QUEST_PLACE_MAX_RADIUS);

        // Called, but standing empty: get in, as a player would.
        if (sBotSpawnIndex->IsVehicleCredit(uint32(open->ObjectId)) && BoardOwnVehicle())
            return true;

        // A lost vehicle is called beside the next creature it is needed for, not in the
        // middle of the quest area (which may be a roof).
        bool const vehicleCredit = sBotSpawnIndex->IsVehicleCredit(uint32(open->ObjectId));
        if (vehicleCredit)
        {
            BotSpawn spawn;
            if (!FindObjectiveSpawn(quest, spawn))
                continue;
            if (spawn.mapId != _bot->GetMapId()
                || _bot->GetExactDist(spawn.x, spawn.y, spawn.z) > QUEST_PLACE_VEHICLE_REACH)
            {
                if (!TravelToSpawn(spawn))
                    continue;
                return !HasTravelDestination(); // walking: the travel action takes it from here
            }
            cx = spawn.x;
            cy = spawn.y;
        }

        if (_placement.questId != questId)
        {
            _placement = QuestPlacementState();
            _placement.questId = questId;
        }
        uint32 const signature = QuestProgressSignature(quest);
        if (_placement.uses && signature != _placement.signature)
            _placement.uses = 0; // credit came: keep going
        _placement.signature = signature;

        // Guard what the last use summoned while it is there: its script gives the credit.
        if (_placement.summonEntry && _placement.lastUseMs
            && getMSTimeDiff(_placement.lastUseMs, now) < QUEST_PLACE_SUMMON_WAIT_MS)
        {
            std::list<Creature*> summons;
            Skyfire::AllCreaturesOfEntryInRange check(_bot, _placement.summonEntry, QUEST_PLACE_SUMMON_SEARCH);
            Skyfire::CreatureListSearcher<Skyfire::AllCreaturesOfEntryInRange> searcher(_bot, summons, check);
            _bot->VisitNearbyGridObject(QUEST_PLACE_SUMMON_SEARCH, searcher);
            Creature* mine = nullptr;
            for (Creature* summon : summons)
                if (summon->IsAlive() && summon->IsSummon()
                    && summon->ToTempSummon()->GetSummonerGUID() == _bot->GetGUID())
                {
                    mine = summon;
                    break;
                }
            if (mine)
            {
                if (!_bot->IsWithinDist(mine, QUEST_PLACE_SUMMON_STAY)
                    && _bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
                    MoveToPosition(mine->GetPositionX(), mine->GetPositionY(), mine->GetPositionZ());
                return true;
            }
        }

        if (_placement.uses >= QUEST_PLACE_MAX_USES)
        {
            std::ostringstream note;
            note << "used item " << item->GetEntry() << " (spell " << spellId << ") " << uint32(_placement.uses)
                 << " times in the quest area without credit";
            sBotFindings->Record(BotFindingType::QuestInteractNoCredit, questId, item->GetEntry(), _bot, note.str());
            MarkQuestAbandoned(questId, false);
            _placement = QuestPlacementState();
            continue;
        }

        SpellInfo const* spell = sSpellMgr->GetSpellInfo(spellId);

        // A key: a spell aimed at an object is cast on one the item unlocks (the Hand of
        // Iruxos on a Demon Portal, whose guardian then comes out), a different one each time.
        if (spell && (spell->GetExplicitTargetMask() & TARGET_FLAG_GAMEOBJECT))
        {
            std::list<GameObject*> objects;
            BotKeyLockCheck check(_bot, item->GetEntry(), QUEST_PLACE_FOCUS_SEARCH);
            Skyfire::GameObjectListSearcher<BotKeyLockCheck> searcher(_bot, objects, check);
            _bot->VisitNearbyGridObject(QUEST_PLACE_FOCUS_SEARCH, searcher);
            GameObject* lockObject = nullptr;
            for (uint8 pass = 0; pass < 2 && !lockObject; ++pass)
            {
                // Every one used: start over (each use brings a new guardian); the use
                // limit without credit still ends it.
                if (pass)
                    _placement.usedFocus.clear();
                for (GameObject* go : objects)
                    if (!_placement.usedFocus.count(go->GetGUID())
                        && (!lockObject || _bot->GetDistance(go) < _bot->GetDistance(lockObject)))
                        lockObject = go;
            }
            if (lockObject)
            {
                if (!_bot->IsWithinDist(lockObject, QUEST_PLACE_KEY_REACH, false))
                {
                    if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
                        MoveToPosition(lockObject->GetPositionX(), lockObject->GetPositionY(), lockObject->GetPositionZ());
                    return true;
                }
                if (_placement.lastUseMs && getMSTimeDiff(_placement.lastUseMs, now) < QUEST_PLACE_INTERVAL_MS)
                    return true;
                TryDismount();
                BotMovement::StopAndIdle(_bot);
                _bot->CastSpell(lockObject, spellId, false, item);
                _placement.usedFocus.insert(lockObject->GetGUID());
                NoteQuestItemPlaced(spell, now);
                return true;
            }
        }

        // A spell that needs a spell focus is used beside one (within half its radius, as
        // Spell::CheckCast counts it), a different one each time.
        if (spell && spell->RequiresSpellFocus)
        {
            std::list<GameObject*> objects;
            BotSpellFocusCheck check(_bot, spell->RequiresSpellFocus, QUEST_PLACE_FOCUS_SEARCH);
            Skyfire::GameObjectListSearcher<BotSpellFocusCheck> searcher(_bot, objects, check);
            _bot->VisitNearbyGridObject(QUEST_PLACE_FOCUS_SEARCH, searcher);
            GameObject* focus = nullptr;
            for (GameObject* go : objects)
                if (!_placement.usedFocus.count(go->GetGUID())
                    && (!focus || _bot->GetDistance(go) < _bot->GetDistance(focus)))
                    focus = go;
            if (focus)
            {
                float const reach = std::max(1.0f, float(focus->GetGOInfo()->spellFocus.dist) / 2.0f - 1.5f);
                if (!_bot->IsWithinDist(focus, reach, false))
                {
                    if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
                        MoveToPosition(focus->GetPositionX(), focus->GetPositionY(), focus->GetPositionZ());
                    return true;
                }
                TryDismount();
                BotMovement::StopAndIdle(_bot);
                _bot->CastSpell(_bot, spellId, false, item);
                _placement.usedFocus.insert(focus->GetGUID());
                NoteQuestItemPlaced(spell, now);
                return true;
            }
            // None left in reach: walk to the quest area for more, or give up there.
            float const fromArea = std::hypot(_bot->GetPositionX() - cx, _bot->GetPositionY() - cy);
            if (fromArea <= radius)
            {
                std::ostringstream note;
                note << "item " << item->GetEntry() << " (spell " << spellId << ") needs spell focus "
                     << spell->RequiresSpellFocus << "; none unused within " << uint32(QUEST_PLACE_FOCUS_SEARCH)
                     << " yd of the quest area (" << _placement.usedFocus.size() << " used)";
                sBotFindings->Record(BotFindingType::QuestInteractNoCredit, questId, item->GetEntry(), _bot, note.str());
                MarkQuestAbandoned(questId, false);
                _placement = QuestPlacementState();
                continue;
            }
        }

        // Get there first.
        float const fromCenter = std::hypot(_bot->GetPositionX() - cx, _bot->GetPositionY() - cy);
        if (fromCenter > radius)
        {
            // The POI has no height; far away the ground is not loaded yet, and the bot's own
            // height is a start the path search corrects.
            float cz = _bot->GetMap()->GetHeight(_bot->GetPhaseMask(), cx, cy, MAX_HEIGHT, true, MAX_FALL_DISTANCE,
                &_bot->GetTerrainSwaps());
            if (cz <= INVALID_HEIGHT)
                cz = _bot->GetPositionZ();
            if (!SetTravelDestination(_bot->GetMapId(), cx, cy, cz))
                continue;
            return false; // the travel action takes it from here
        }
        if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() == POINT_MOTION_TYPE)
            return true; // walking to the next spot
        if (_placement.lastUseMs && getMSTimeDiff(_placement.lastUseMs, now) < QUEST_PLACE_INTERVAL_MS)
            return true; // the cast, and a scripted credit, take a moment

        // A spell that works only in some areas (Uther's Blessing: inside Uther's Tomb) is used
        // in one; the quest POI is often beside it. Also a fresh spot for each use there.
        if (spell && spell->AreaGroupId > 0)
        {
            bool const reused = _placement.uses && std::hypot(_bot->GetPositionX() - _placement.lastX,
                _bot->GetPositionY() - _placement.lastY) < QUEST_PLACE_SPACING;
            if (reused || !InSpellArea(spell, _bot->GetPositionX(), _bot->GetPositionY(), _bot->GetPositionZ()))
            {
                float x = 0.0f, y = 0.0f, z = 0.0f;
                if (!FindSpellAreaSpot(spell, cx, cy, radius + QUEST_PLACE_AREA_MARGIN, x, y, z))
                {
                    std::ostringstream note;
                    note << "item " << item->GetEntry() << " (spell " << spellId << ") works only in area group "
                         << spell->AreaGroupId << "; no " << (reused ? "unused " : "") << "spot in it within "
                         << uint32(radius + QUEST_PLACE_AREA_MARGIN) << " yd of the quest area";
                    sBotFindings->Record(BotFindingType::QuestInteractNoCredit, questId, item->GetEntry(), _bot, note.str());
                    MarkQuestAbandoned(questId, false);
                    _placement = QuestPlacementState();
                    continue;
                }
                MoveToPosition(x, y, z);
                return true;
            }
        }
        // A fresh spot for each use: many of these spells refuse a place already used
        // (no Swoop Egg within 10 yd).
        else if (!vehicleCredit && _placement.uses && std::hypot(_bot->GetPositionX() - _placement.lastX,
                _bot->GetPositionY() - _placement.lastY) < QUEST_PLACE_SPACING)
        {
            float const angle = frand(0.0f, 2.0f * float(M_PI));
            float const dist = frand(QUEST_PLACE_SPACING, std::max(QUEST_PLACE_SPACING + 1.0f, radius * 0.8f));
            float x = cx + dist * std::cos(angle);
            float y = cy + dist * std::sin(angle);
            float z = _bot->GetPositionZ();
            _bot->UpdateAllowedPositionZ(x, y, z);
            MoveToPosition(x, y, z);
            return true;
        }

        TryDismount();
        BotMovement::StopAndIdle(_bot);
        _bot->CastSpell(_bot, spellId, false, item);
        NoteQuestItemPlaced(spell, now);
        return true;
    }
    return false;
}

bool PlayerbotAI::BoardOwnVehicle()
{
    std::list<Creature*> nearby;
    Skyfire::AllWorldObjectsInRange check(_bot, QUEST_PLACE_SUMMON_SEARCH);
    Skyfire::CreatureListSearcher<Skyfire::AllWorldObjectsInRange> searcher(_bot, nearby, check);
    _bot->VisitNearbyGridObject(QUEST_PLACE_SUMMON_SEARCH, searcher);
    for (Creature* creature : nearby)
    {
        if (!creature->IsAlive() || !creature->IsSummon() || !creature->GetVehicleKit()
            || creature->ToTempSummon()->GetSummonerGUID() != _bot->GetGUID()
            || !creature->GetVehicleKit()->HasEmptySeat(0))
            continue;
        if (!_bot->IsWithinDist(creature, INTERACTION_DISTANCE))
        {
            if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
                MoveToPosition(creature->GetPositionX(), creature->GetPositionY(), creature->GetPositionZ());
            return true;
        }
        TryDismount();
        BotMovement::StopAndIdle(_bot);
        _bot->EnterVehicle(creature, 0);
        return true;
    }
    return false;
}

bool PlayerbotAI::InSpellArea(SpellInfo const* spell, float x, float y, float z) const
{
    uint32 zoneId = 0, areaId = 0;
    _bot->GetMap()->GetZoneAndAreaId(zoneId, areaId, x, y, z, &_bot->GetTerrainSwaps());
    return spell->CheckLocation(_bot->GetMapId(), zoneId, areaId, _bot) == SpellCastResult::SPELL_CAST_OK;
}

bool PlayerbotAI::FindSpellAreaSpot(SpellInfo const* spell, float cx, float cy, float range,
    float& outX, float& outY, float& outZ) const
{
    // A grid over the area; the reachable spot in the spell's areas nearest the bot, away
    // from the last use.
    float best = 0.0f;
    bool found = false;
    for (float dx = -range; dx <= range; dx += QUEST_PLACE_AREA_STEP)
        for (float dy = -range; dy <= range; dy += QUEST_PLACE_AREA_STEP)
        {
            float const x = cx + dx;
            float const y = cy + dy;
            if (std::hypot(dx, dy) > range)
                continue;
            if (_placement.uses && std::hypot(x - _placement.lastX, y - _placement.lastY) < QUEST_PLACE_SPACING)
                continue;
            float const z = _bot->GetMap()->GetHeight(_bot->GetPhaseMask(), x, y, _bot->GetPositionZ() + 10.0f, true,
                50.0f, &_bot->GetTerrainSwaps());
            if (z <= INVALID_HEIGHT || !InSpellArea(spell, x, y, z))
                continue;
            float const dist = std::hypot(x - _bot->GetPositionX(), y - _bot->GetPositionY());
            if (found && dist >= best)
                continue;
            found = true;
            best = dist;
            outX = x;
            outY = y;
            outZ = z;
        }
    return found;
}

void PlayerbotAI::NoteQuestItemPlaced(SpellInfo const* spell, uint32 now)
{
    _placement.summonEntry = 0;
    if (spell)
        for (uint8 i = 0; i < MAX_SPELL_EFFECTS && !_placement.summonEntry; ++i)
            if (spell->Effects[i].Effect == SPELL_EFFECT_SUMMON && spell->Effects[i].MiscValue > 0)
                _placement.summonEntry = uint32(spell->Effects[i].MiscValue);
    _placement.lastX = _bot->GetPositionX();
    _placement.lastY = _bot->GetPositionY();
    _placement.lastUseMs = now;
    ++_placement.uses;
}

bool PlayerbotAI::UseQuestObject(GameObject* object)
{
    if (!object || !_bot->GetGameObjectIfCanInteractWith(object->GetGUID(), object->GetGoType()))
        return false;

    uint64 const guid = object->GetGUID();
    object->Use(_bot);

    // A chest opened its loot window: take what the bot may have and close it.
    if (_bot->GetLootGUID() != guid)
        return true;

    Loot* loot = &object->loot;
    uint32 const maxSlot = loot->GetMaxSlotInLootFor(_bot);
    for (uint32 slot = 0; slot < maxSlot; ++slot)
    {
        LootItem* item = loot->LootItemInSlot(slot, _bot);
        // Quest drops are is_blocked for a solo looter (reserved), not roll-blocked.
        if (!item || (item->is_blocked && slot < loot->items.size()))
            continue;
        ItemPosCountVec dest;
        if (_bot->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, item->itemid, item->count) != EQUIP_ERR_OK)
            continue;
        _bot->StoreLootItem(uint8(slot), loot, guid);
    }
    _bot->GetSession()->DoLootRelease(guid);
    return true;
}

bool PlayerbotAI::TalkToQuestNpc(Creature* npc, uint32 questId, uint8 attempt)
{
    if (!npc || !_bot->PlayerTalkClass || !_bot->GetNPCIfCanInteractWith(npc->GetGUID(), UNIT_NPC_FLAG_NONE))
        return false;
    Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
    if (!quest)
        return false;

    // Gossip hello, as WorldSession::HandleGossipHelloOpcode does it.
    uint32 const before = QuestProgressSignature(quest);
    _bot->PlayerTalkClass->ClearMenus();
    if (!sScriptMgr->OnGossipHello(_bot, npc) && !npc->AI()->OnGossipHello(_bot))
    {
        _bot->TalkedToCreature(npc->GetEntry(), npc->GetGUID());
        _bot->PrepareGossipMenu(npc, npc->GetCreatureTemplate()->GossipMenuId, true);
    }
    if (QuestProgressSignature(quest) != before)
        return true;

    // Credit often sits behind a conversation option: the first one, then on
    // later attempts the next ones (The Public Servant, Darkshore talk credits).
    GossipMenu& menu = _bot->PlayerTalkClass->GetGossipMenu();
    uint32 options = 0;
    for (auto const& kv : menu.GetMenuItems())
        if (kv.second.OptionType == GOSSIP_OPTION_GOSSIP && !kv.second.IsCoded
            && kv.second.MenuItemIcon != GOSSIP_ICON_TRAINER)
            ++options;
    uint32 skip = options ? attempt % options : 0;
    for (auto const& kv : menu.GetMenuItems())
    {
        GossipMenuItem const& item = kv.second;
        if (item.OptionType != GOSSIP_OPTION_GOSSIP || item.IsCoded || item.MenuItemIcon == GOSSIP_ICON_TRAINER)
            continue;
        if (skip)
        {
            --skip;
            continue;
        }

        uint32 const listId = kv.first;
        uint32 const menuId = menu.GetMenuId();
        npc->AI()->sGossipSelect(_bot, menuId, listId);
        if (!sScriptMgr->OnGossipSelect(_bot, npc, _bot->PlayerTalkClass->GetGossipOptionSender(listId),
            _bot->PlayerTalkClass->GetGossipOptionAction(listId)))
            _bot->OnGossipSelect(npc, listId, menuId);
        break;
    }
    _bot->PlayerTalkClass->SendCloseGossip();
    return true;
}

bool PlayerbotAI::UseCreditSource(Creature* npc, QuestInteractTarget const& target, uint8 attempt)
{
    if (!npc || !npc->IsAlive())
        return false;

    switch (target.kind)
    {
        case BotCreditKind::SpellHit:
        {
            SpellInfo const* spell = sSpellMgr->GetSpellInfo(target.param1);
            if (!spell)
                return false;
            Item* item = _bot->HasSpell(target.param1) ? nullptr : FindItemCastingSpell(target.param1);
            if (!item && !_bot->HasSpell(target.param1))
                return false;
            if (!item && _bot->HasSpellCooldown(target.param1))
                return true; // wait for it
            _bot->CastSpell(npc, target.param1, false, item);
            _practiceGuid = npc->GetGUID();
            return true;
        }
        case BotCreditKind::SpellClick:
            if (!npc->HasFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK))
                return false;
            npc->HandleSpellClick(_bot);
            return true;
        case BotCreditKind::GossipSelect:
        {
            if (!_bot->PlayerTalkClass || !_bot->GetNPCIfCanInteractWith(npc->GetGUID(), UNIT_NPC_FLAG_NONE))
                return false;
            // Open the conversation, then pick the option the script waits for.
            _bot->PlayerTalkClass->ClearMenus();
            if (!sScriptMgr->OnGossipHello(_bot, npc) && !npc->AI()->OnGossipHello(_bot))
            {
                _bot->TalkedToCreature(npc->GetEntry(), npc->GetGUID());
                _bot->PrepareGossipMenu(npc, npc->GetCreatureTemplate()->GossipMenuId, true);
            }
            GossipMenu& menu = _bot->PlayerTalkClass->GetGossipMenu();
            bool chosen = false;
            if (menu.GetMenuId() == target.param1 && menu.GetItem(target.param2))
            {
                npc->AI()->sGossipSelect(_bot, target.param1, target.param2);
                if (!sScriptMgr->OnGossipSelect(_bot, npc, _bot->PlayerTalkClass->GetGossipOptionSender(target.param2),
                    _bot->PlayerTalkClass->GetGossipOptionAction(target.param2)))
                    _bot->OnGossipSelect(npc, target.param2, target.param1);
                chosen = true;
            }
            _bot->PlayerTalkClass->SendCloseGossip();
            // The option is not on the first page: go through the options one by one.
            return chosen || TalkToQuestNpc(npc, target.questId, attempt);
        }
        default:
            return TalkToQuestNpc(npc, target.questId, attempt);
    }
}

bool PlayerbotAI::CallQuestPet(Guardian* pet)
{
    uint32 const now = getMSTime();
    if (_petCallNextMs && int32(_petCallNextMs - now) > 0)
        return false;

    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 const questId = _bot->GetQuestSlotQuestId(slot);
        if (!questId || (_test.questId && questId != _test.questId)
            || _bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE)
            continue;
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        ItemTemplate const* proto = quest && quest->GetSrcItemId()
            ? sObjectMgr->GetItemTemplate(quest->GetSrcItemId()) : nullptr;
        if (!proto || !_bot->HasItemCount(proto->ItemId, 1))
            continue;
        for (uint8 i = 0; i < MAX_ITEM_PROTO_SPELLS; ++i)
        {
            SpellInfo const* info = proto->Spells[i].SpellId > 0
                && proto->Spells[i].SpellTrigger == ITEM_SPELLTRIGGER_ON_USE
                ? sSpellMgr->GetSpellInfo(uint32(proto->Spells[i].SpellId)) : nullptr;
            if (!info || info->NeedsExplicitUnitTarget())
                continue;
            for (uint8 e = 0; e < MAX_SPELL_EFFECTS; ++e)
            {
                if (info->Effects[e].Effect != SPELL_EFFECT_SUMMON)
                    continue;
                SummonPropertiesEntry const* summon = sSummonPropertiesStore.LookupEntry(info->Effects[e].MiscValueB);
                if (!summon || summon->Category != SUMMON_CATEGORY_PET)
                    continue;
                if (pet)
                {
                    // Another pet (a hunter's) stays; the quest's own is called again only when it was left behind.
                    if (pet->GetEntry() != uint32(info->Effects[e].MiscValue)
                        || _bot->IsWithinDist(pet, QUEST_PET_LEFT_BEHIND))
                        continue;
                    pet->DespawnOrUnsummon();
                }
                TryDismount();
                BotMovement::StopAndIdle(_bot);
                _bot->CastSpell(_bot, info->Id, false, FindItemCastingSpell(info->Id));
                _petCallNextMs = now + 10 * IN_MILLISECONDS;
                return true;
            }
        }
    }
    return false;
}

bool PlayerbotAI::HandleQuestPetSpells()
{
    Guardian* pet = _bot->GetGuardianPet();
    if (CallQuestPet(pet && pet->IsInWorld() && pet->IsAlive() ? pet : nullptr))
        return true;
    if (!pet || !pet->IsInWorld() || !pet->IsAlive() || !pet->GetCharmInfo())
        return false;
    uint32 const now = getMSTime();
    if (_petSpellNextMs && now < _petSpellNextMs)
        return false;

    std::unordered_set<uint32> kills;
    CollectQuestKillEntries(kills);
    Creature* hidden = nullptr;
    for (uint32 entry : kills)
    {
        Creature* c = pet->FindNearestCreature(entry, 30.0f, true);
        if (c && (c->HasFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE) || !_bot->CanSeeOrDetect(c)))
        {
            hidden = c;
            break;
        }
    }
    if (!hidden)
        return false;

    for (uint8 i = 0; i < MAX_UNIT_ACTION_BAR_INDEX; ++i)
    {
        UnitActionBarEntry const* button = pet->GetCharmInfo()->GetActionBarEntry(i);
        if (!button || !button->IsActionBarForSpell() || !button->GetAction())
            continue;
        SpellInfo const* info = sSpellMgr->GetSpellInfo(button->GetAction());
        if (!info || info->IsPassive())
            continue;
        pet->CastSpell(hidden, info->Id, false);
        _petSpellNextMs = now + 6 * IN_MILLISECONDS;
        return true;
    }
    return false;
}

bool PlayerbotAI::HandleQuestObjects()
{
    if (!_bot || _clientControlled || !_bot->IsAlive())
        return false;
    if (_bot->IsInCombat() || !_bot->getAttackers().empty() || BotMovement::IsCasting(_bot))
        return false;
    if (HandleQuestPetSpells())
        return true;

    std::vector<QuestInteractTarget> targets;
    CollectQuestInteractTargets(targets);
    if (targets.empty())
        return false;

    uint32 const now = getMSTime();
    if (_questObjectRetry.size() > 200)
        _questObjectRetry.clear();

    WorldObject* best = nullptr;
    QuestInteractTarget bestTarget;
    float bestDist = QUEST_OBJECT_RANGE;
    for (QuestInteractTarget const& target : targets)
    {
        auto const tries = _questInteractTries.find(target.entry);
        if (tries != _questInteractTries.end() && tries->second.tries == QUEST_OBJECT_GIVEN_UP
            && tries->second.mapId == _bot->GetMapId())
            continue;

        WorldObject* object = nullptr;
        if (target.gameobject)
        {
            // The nearest usable one that is not waiting out a retry (an object used once
            // already, a door that credits each player once).
            std::list<GameObject*> objects;
            _bot->GetGameObjectListWithEntryInGrid(objects, target.entry, QUEST_OBJECT_RANGE);
            float nearest = QUEST_OBJECT_RANGE;
            for (GameObject* go : objects)
            {
                // A spellcaster has no quest of its own to activate for (Bad Corn summons the quest's mob).
                if (!go->isSpawned() || go->getLootState() != LootState::GO_READY
                    || !(go->ActivateToQuest(_bot) || go->GetGoType() == GAMEOBJECT_TYPE_SPELLCASTER))
                    continue;
                auto const used = _questObjectRetry.find(go->GetGUID());
                if (used != _questObjectRetry.end() && int32(used->second - now) > 0)
                    continue;
                float const d = _bot->GetDistance(go);
                if (d < nearest)
                {
                    nearest = d;
                    object = go;
                }
            }
        }
        else
            object = _bot->FindNearestCreature(target.entry, QUEST_OBJECT_RANGE, true);
        if (!object)
            continue;

        auto const retry = _questObjectRetry.find(object->GetGUID());
        if (retry != _questObjectRetry.end() && int32(retry->second - now) > 0)
            continue;

        float const dist = _bot->GetDistance(object);
        if (dist >= bestDist)
            continue;
        bestDist = dist;
        best = object;
        bestTarget = target;
    }
    if (!best)
        return false;

    // A spell or item is cast from a little way off; everything else needs to stand next to it.
    bool const cast = bestTarget.scripted && bestTarget.kind == BotCreditKind::SpellHit;
    if (!cast)
        _practiceGuid = 0;
    // An item whose spell wants a creature close by is used within that distance.
    float const castRange = bestTarget.range > 0.0f ? std::min(QUEST_CAST_RANGE, std::max(1.0f, bestTarget.range - 2.0f))
        : QUEST_CAST_RANGE;
    if (!_bot->IsWithinDistInMap(best, cast ? castRange : INTERACTION_DISTANCE)
        || (cast && !_bot->IsWithinLOSInMap(best)))
    {
        // Behind a door, up a ledge: stop trying for a while instead of standing there.
        if (_questApproachGuid != best->GetGUID())
        {
            _questApproachGuid = best->GetGUID();
            _questApproachTicks = 0;
        }
        if (++_questApproachTicks > QUEST_OBJECT_APPROACH_TICKS)
        {
            _questApproachGuid = 0;
            _questObjectRetry[best->GetGUID()] = now + QUEST_OBJECT_UNREACHABLE_MS;
            sBotFindings->RecordAt(BotFindingType::PathFailed, _bot, best->GetPositionX(), best->GetPositionY(),
                best->GetPositionZ(), "quest object or NPC the bot could not walk to");
            return false;
        }
        if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
            MoveToPosition(best->GetPositionX(), best->GetPositionY(), best->GetPositionZ());
        return true;
    }

    Quest const* quest = sObjectMgr->GetQuestTemplate(bestTarget.questId);
    if (!quest)
        return false;

    // The last use of this entry is judged now: scripted credit can arrive late.
    QuestInteractTries& state = _questInteractTries[bestTarget.entry];
    if (state.mapId != _bot->GetMapId())
    {
        state = QuestInteractTries();
        state.mapId = _bot->GetMapId();
    }
    uint32 const signature = QuestProgressSignature(quest);
    if (bestTarget.container)
        state.tries = 0;
    else if (state.tries && state.signature == signature)
    {
        if (state.tries >= QUEST_OBJECT_MAX_TRIES)
        {
            state.tries = QUEST_OBJECT_GIVEN_UP;
            sBotFindings->Record(BotFindingType::QuestInteractNoCredit, bestTarget.questId, bestTarget.entry, _bot,
                bestTarget.gameobject ? "used the object" : cast ? "cast the spell or used the item on the NPC" : "talked to the NPC");
            return false;
        }
    }
    else
        state.tries = 0;

    _questApproachGuid = 0;
    TryDismount();
    BotMovement::StopAndIdle(_bot);
    // Orientation only: SetFacingToObject launches a spline that marks the bot as moving,
    // and every item with a cast time then failed with SPELL_FAILED_MOVING (Jolupaf's
    // Revantusk War Drums, Stomp To My Beat: four uses, no credit, given up).
    _bot->SetInFront(best);

    bool const done = bestTarget.gameobject ? UseQuestObject(best->ToGameObject())
        : bestTarget.scripted ? UseCreditSource(best->ToCreature(), bestTarget, state.tries)
        : TalkToQuestNpc(best->ToCreature(), bestTarget.questId, state.tries);
    _questObjectRetry[best->GetGUID()] = now + (cast ? QUEST_CAST_RETRY_MS
        : bestTarget.once ? QUEST_OBJECT_ONCE_MS : QUEST_OBJECT_RETRY_MS);
    if (!done)
        return false;

    // A cast-time spell that did not start was refused (the spell's conditions turn the
    // creature down for now): not a try. Else the bot used up its tries on the nearest
    // creature and gave up after 2 of 6 drum hits, with fresh ones all around.
    if (cast)
    {
        SpellInfo const* spell = sSpellMgr->GetSpellInfo(bestTarget.param1);
        if (spell && spell->CalcCastTime(_bot->getLevel()) && !_bot->GetCurrentSpell(CURRENT_GENERIC_SPELL))
        {
            _questObjectRetry[best->GetGUID()] = now + QUEST_CAST_REFUSED_MS;
            return true;
        }
    }

    ++state.tries;
    state.signature = signature;
    ClearTravelDestination();
    return true;
}

// A quest giver object with a quest the bot can hand in there, or one worth taking.
bool PlayerbotAI::QuestObjectHasUsefulWork(GameObject const* go) const
{
    QuestRelationBounds const ends = sObjectMgr->GetGOQuestInvolvedRelationBounds(go->GetEntry());
    for (auto itr = ends.first; itr != ends.second; ++itr)
    {
        Quest const* quest = sObjectMgr->GetQuestTemplate(itr->second);
        if (quest && _bot->GetQuestStatus(itr->second) == QUEST_STATUS_COMPLETE && _bot->CanRewardQuest(quest, false))
            return true;
    }
    QuestRelationBounds const starts = sObjectMgr->GetGOQuestRelationBounds(go->GetEntry());
    for (auto itr = starts.first; itr != starts.second; ++itr)
    {
        Quest const* quest = sObjectMgr->GetQuestTemplate(itr->second);
        if (quest && _bot->GetQuestStatus(itr->second) == QUEST_STATUS_NONE && !IsQuestAbandoned(itr->second)
            && IsQuestWorthTaking(quest) && _bot->CanTakeQuest(quest, false) && _bot->CanAddQuest(quest, false))
            return true;
    }
    return false;
}

// HandleQuestNpcs for objects: the bot walks to a quest giver object close by that
// has work for it, then hands in what it can and takes what is worth taking, as a
// player clicking it does.
bool PlayerbotAI::HandleQuestGameObjects()
{
    if (!_bot || _clientControlled || !_bot->IsAlive() || IsQuestTesting())
        return false;
    if (_bot->IsInCombat() || !_bot->getAttackers().empty() || BotMovement::IsCasting(_bot))
        return false;

    uint32 const now = getMSTime();
    GameObject* target = nullptr;
    if (_questGiverObjectGuid)
    {
        target = _bot->GetMap()->GetGameObject(_questGiverObjectGuid);
        if (!target || !target->isSpawned() || !QuestObjectHasUsefulWork(target))
        {
            target = nullptr;
            _questGiverObjectGuid = 0;
        }
    }
    if (!target)
    {
        if (int32(_questGiverObjectSearchMs - now) > 0)
            return false;
        _questGiverObjectSearchMs = now + QUEST_GIVER_OBJECT_SEARCH_MS;

        std::list<GameObject*> objects;
        QuestGiverObjectCheck check(_bot, QUEST_GIVER_OBJECT_RANGE);
        Skyfire::GameObjectListSearcher<QuestGiverObjectCheck> searcher(_bot, objects, check);
        _bot->VisitNearbyGridObject(QUEST_GIVER_OBJECT_RANGE, searcher);

        float bestDist = QUEST_GIVER_OBJECT_RANGE;
        for (GameObject* go : objects)
        {
            auto const retry = _questObjectRetry.find(go->GetGUID());
            if (retry != _questObjectRetry.end() && int32(retry->second - now) > 0)
                continue;
            float const dist = _bot->GetDistance(go);
            if (dist >= bestDist || !QuestObjectHasUsefulWork(go))
                continue;
            bestDist = dist;
            target = go;
        }
        if (!target)
            return false;
        _questGiverObjectGuid = target->GetGUID();
        _questGiverObjectTicks = 0;
    }

    if (!_bot->IsWithinDistInMap(target, INTERACTION_DISTANCE))
    {
        // Behind a fence, on a ledge: leave it for a while instead of walking at it.
        if (++_questGiverObjectTicks > QUEST_GIVER_OBJECT_APPROACH_TICKS)
        {
            _questObjectRetry[target->GetGUID()] = now + QUEST_GIVER_OBJECT_RETRY_MS;
            _questGiverObjectGuid = 0;
            sBotFindings->RecordAt(BotFindingType::PathFailed, _bot, target->GetPositionX(), target->GetPositionY(),
                target->GetPositionZ(), "quest giver object the bot could not walk to");
            return false;
        }
        if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
        {
            float x, y, z;
            target->GetContactPoint(_bot, x, y, z, 1.0f);
            MoveToPosition(x, y, z);
        }
        return true;
    }

    _bot->StopMoving();
    bool acted = false;
    QuestRelationBounds const ends = sObjectMgr->GetGOQuestInvolvedRelationBounds(target->GetEntry());
    std::vector<uint32> endIds;
    for (auto itr = ends.first; itr != ends.second; ++itr)
        endIds.push_back(itr->second);
    for (uint32 questId : endIds)
    {
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (quest && _bot->GetQuestStatus(questId) == QUEST_STATUS_COMPLETE && TurnInQuest(quest, target))
        {
            acted = true;
            SF_LOG_DEBUG("modules", "[mod-playerbots] %s handed in quest %u at %s.",
                _bot->GetName().c_str(), questId, target->GetName().c_str());
        }
    }
    QuestRelationBounds const starts = sObjectMgr->GetGOQuestRelationBounds(target->GetEntry());
    std::vector<uint32> startIds;
    for (auto itr = starts.first; itr != starts.second; ++itr)
        startIds.push_back(itr->second);
    for (uint32 questId : startIds)
    {
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (quest && _bot->GetQuestStatus(questId) == QUEST_STATUS_NONE && !IsQuestAbandoned(questId)
            && IsQuestWorthTaking(quest) && AcceptQuest(quest, target))
        {
            acted = true;
            SF_LOG_DEBUG("modules", "[mod-playerbots] %s took quest %u from %s.",
                _bot->GetName().c_str(), questId, target->GetName().c_str());
        }
    }

    // Nothing more to do here (bags too full for the reward, the core refused the
    // quest): not again for a while, or the bot would stand at it for good.
    if (!acted || QuestObjectHasUsefulWork(target))
        _questObjectRetry[target->GetGUID()] = now + QUEST_GIVER_OBJECT_RETRY_MS;
    _questGiverObjectGuid = 0;
    return acted;
}

void PlayerbotAI::UseQuestStartItems()
{
    if (!_bot || _clientControlled || !_bot->IsAlive() || IsQuestTesting() || _bot->IsInCombat())
        return;
    uint32 const now = getMSTime();
    if (int32(_questStartItemMs - now) > 0)
        return;
    _questStartItemMs = now + QUEST_START_ITEM_INTERVAL;

    std::vector<Item*> items;
    for (uint8 slot = INVENTORY_SLOT_ITEM_START; slot < INVENTORY_SLOT_ITEM_END; ++slot)
        if (Item* item = _bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
            items.push_back(item);
    for (uint8 bag = INVENTORY_SLOT_BAG_START; bag < INVENTORY_SLOT_BAG_END; ++bag)
        if (Bag* pBag = _bot->GetBagByPos(bag))
            for (uint32 slot = 0; slot < pBag->GetBagSize(); ++slot)
                if (Item* item = _bot->GetItemByPos(bag, slot))
                    items.push_back(item);

    for (Item* item : items)
    {
        ItemTemplate const* proto = item->GetTemplate();
        Quest const* quest = proto && proto->StartQuest ? sObjectMgr->GetQuestTemplate(proto->StartQuest) : nullptr;
        if (!quest)
            continue;
        uint32 const questId = quest->GetQuestId();

        // Done already and not to be done again: the item is only taking a bag slot.
        if (_bot->IsQuestRewarded(questId) && !quest->IsRepeatable())
        {
            SF_LOG_DEBUG("modules", "[mod-playerbots] %s threw away %s (quest %u already done).",
                _bot->GetName().c_str(), proto->Name1.c_str(), questId);
            _bot->DestroyItem(item->GetBagSlot(), item->GetSlot(), true);
            return;
        }
        // Not yet (too high), or never for this bot: it stays in the bags.
        if (_bot->GetQuestStatus(questId) != QUEST_STATUS_NONE || IsQuestAbandoned(questId)
            || !IsQuestWorthTaking(quest) || !_bot->CanTakeQuest(quest, false) || !_bot->CanAddQuest(quest, false))
            continue;

        std::string const name = proto->Name1;
        if (AcceptQuest(quest, item))
        {
            SF_LOG_DEBUG("modules", "[mod-playerbots] %s took quest %u from %s.",
                _bot->GetName().c_str(), questId, name.c_str());
            return;
        }
    }
}
