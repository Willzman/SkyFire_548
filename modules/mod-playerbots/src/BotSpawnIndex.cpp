/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "BotSpawnIndex.h"
#include "Creature.h"
#include "DatabaseEnv.h"
#include "DBCStores.h"
#include "GameEventMgr.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "SpellInfo.h"
#include "SpellMgr.h"

#include <algorithm>
#include <cmath>
#include <set>
#include <sstream>

BotSpawnIndex* BotSpawnIndex::instance()
{
    static BotSpawnIndex inst;
    return &inst;
}

void BotSpawnIndex::LoadSpawns(char const* table, RowVec& rows)
{
    rows.clear();
    // A spawn in several events is listed once per event; each row is judged on its own.
    QueryResult result = WorldDatabase.PQuery(
        "SELECT s.id, s.map, s.position_x, s.position_y, s.position_z, s.phaseId, s.phaseGroup, COALESCE(e.eventEntry, 0) "
        "FROM %s s LEFT JOIN game_event_%s e ON e.guid = s.guid", table, table);
    if (!result)
        return;

    rows.reserve(size_t(result->GetRowCount()));
    do
    {
        Field* fields = result->Fetch();
        Row row;
        row.entry = fields[0].GetUInt32();
        row.spawn.mapId = fields[1].GetUInt16();
        row.spawn.x = fields[2].GetFloat();
        row.spawn.y = fields[3].GetFloat();
        row.spawn.z = fields[4].GetFloat();
        row.spawn.phaseId = fields[5].GetUInt32();
        row.spawn.phaseGroup = fields[6].GetUInt32();
        row.spawn.gameEvent = fields[7].GetInt32();
        rows.push_back(row);
    } while (result->NextRow());

    std::stable_sort(rows.begin(), rows.end(), [](Row const& a, Row const& b) { return a.entry < b.entry; });
}

void BotSpawnIndex::LoadQuestAreaTriggers()
{
    _questAreaTriggers.clear();
    for (uint32 id = 1; id < sAreaTriggerStore.GetNumRows(); ++id)
        if (sAreaTriggerStore.LookupEntry(id))
            if (uint32 questId = sObjectMgr->GetQuestForAreaTrigger(id))
                _questAreaTriggers[questId].push_back(id);

    // Triggers whose SmartAI script runs only for a player on the quest (conditions
    // source type 22, source id 2): walking in gives the credit or starts the event,
    // as the King's Command's Stormwind Keep trigger does.
    QueryResult result = WorldDatabase.Query(
        "SELECT DISTINCT c.ConditionValue1, c.SourceEntry FROM conditions c "
        "JOIN areatrigger_scripts s ON s.entry = c.SourceEntry AND s.ScriptName = 'SmartTrigger' "
        "WHERE c.SourceTypeOrReferenceId = 22 AND c.SourceId = 2 AND c.NegativeCondition = 0 "
        "AND (c.ConditionTypeOrReference = 9 OR (c.ConditionTypeOrReference = 47 AND (c.ConditionValue2 & 8) <> 0))");
    if (result)
    {
        do
        {
            Field* fields = result->Fetch();
            uint32 const triggerId = fields[1].GetUInt32();
            std::vector<uint32>& triggers = _questAreaTriggers[fields[0].GetUInt32()];
            if (sAreaTriggerStore.LookupEntry(triggerId)
                && std::find(triggers.begin(), triggers.end(), triggerId) == triggers.end())
                triggers.push_back(triggerId);
        } while (result->NextRow());
    }
    SF_LOG_INFO("modules", "[mod-playerbots] BotSpawnIndex: %u quests explored through area triggers.",
        uint32(_questAreaTriggers.size()));
}

std::vector<uint32> const& BotSpawnIndex::GetQuestAreaTriggers(uint32 questId) const
{
    return Lookup(_questAreaTriggers, questId);
}

void BotSpawnIndex::LoadQuestSpellClickers()
{
    _questSpellClickers.clear();
    // 9 CONDITION_QUESTTAKEN, 47 CONDITION_QUESTSTATE with the incomplete bit (8).
    QueryResult result = WorldDatabase.Query(
        "SELECT DISTINCT c.ConditionValue1, c.SourceGroup FROM conditions c "
        "WHERE c.SourceTypeOrReferenceId = 18 AND c.NegativeCondition = 0 "
        "AND (c.ConditionTypeOrReference = 9 OR (c.ConditionTypeOrReference = 47 AND (c.ConditionValue2 & 8) <> 0)) "
        "AND c.SourceGroup IN (SELECT npc_entry FROM npc_spellclick_spells)");
    if (result)
    {
        do
        {
            Field* fields = result->Fetch();
            _questSpellClickers[fields[0].GetUInt32()].push_back(fields[1].GetUInt32());
        } while (result->NextRow());
    }
    SF_LOG_INFO("modules", "[mod-playerbots] BotSpawnIndex: %u quests with NPCs to click.",
        uint32(_questSpellClickers.size()));
}

std::vector<uint32> const& BotSpawnIndex::GetQuestSpellClickers(uint32 questId) const
{
    return Lookup(_questSpellClickers, questId);
}

std::vector<uint32> const& BotSpawnIndex::GetQuestGoobers(uint32 questId) const
{
    return Lookup(_questGoobers, questId);
}

void BotSpawnIndex::LoadItemDroppers()
{
    _itemDroppers.clear();
    _itemContainers.clear();

    std::set<uint32> items;
    for (auto const& kv : sObjectMgr->GetQuestTemplates())
    {
        Quest const* quest = kv.second;
        if (!quest)
            continue;
        for (QuestObjective const* obj : quest->m_questObjectives)
            if (obj && obj->Type == QUEST_OBJECTIVE_TYPE_ITEM && obj->ObjectId)
                items.insert(obj->ObjectId);
    }

    // Direct drops only: reference loot is not followed.
    auto it = items.begin();
    while (it != items.end())
    {
        std::ostringstream ids;
        for (uint32 n = 0; n < 500 && it != items.end(); ++n, ++it)
        {
            if (n)
                ids << ',';
            ids << *it;
        }

        QueryResult result = WorldDatabase.PQuery(
            "SELECT ct.entry, clt.item FROM creature_loot_template clt "
            "JOIN creature_template ct ON ct.lootid = clt.entry "
            "WHERE clt.mincountOrRef > 0 AND clt.item IN (%s)", ids.str().c_str());
        if (result)
        {
            do
            {
                Field* fields = result->Fetch();
                _itemDroppers[fields[1].GetUInt32()].push_back(fields[0].GetUInt32());
            } while (result->NextRow());
        }

        // Chests (gameobject type 3) keep their loot id in data1.
        result = WorldDatabase.PQuery(
            "SELECT gt.entry, glt.item FROM gameobject_loot_template glt "
            "JOIN gameobject_template gt ON gt.type = 3 AND gt.data1 = glt.entry "
            "WHERE glt.mincountOrRef > 0 AND glt.item IN (%s)", ids.str().c_str());
        if (result)
        {
            do
            {
                Field* fields = result->Fetch();
                _itemContainers[fields[1].GetUInt32()].push_back(fields[0].GetUInt32());
            } while (result->NextRow());
        }
    }
}

void BotSpawnIndex::LoadScriptCreditSources()
{
    _scriptCreditSources.clear();

    // Every row of the creature scripts that give kill credit, so a credit row
    // that only runs linked from another row (event 61) can be traced back to
    // the event that starts the chain.
    QueryResult result = WorldDatabase.Query(
        "SELECT s.entryorguid, s.id, s.link, s.event_type, s.event_param1, s.event_param2, s.action_type, s.action_param1 "
        "FROM smart_scripts s WHERE s.source_type = 0 AND s.entryorguid > 0 AND s.entryorguid IN "
        "(SELECT entryorguid FROM (SELECT DISTINCT entryorguid FROM smart_scripts WHERE source_type = 0 AND action_type IN (11, 33, 85)) c)");
    if (!result)
        return;

    struct ScriptRow
    {
        uint32 id, link, eventType, eventParam1, eventParam2, actionType, actionParam1;
    };
    std::unordered_map<uint32, std::vector<ScriptRow>> scripts;
    do
    {
        Field* fields = result->Fetch();
        ScriptRow row;
        row.id = fields[1].GetUInt32();
        row.link = fields[2].GetUInt32();
        row.eventType = fields[3].GetUInt32();
        row.eventParam1 = fields[4].GetUInt32();
        row.eventParam2 = fields[5].GetUInt32();
        row.actionType = fields[6].GetUInt32();
        row.actionParam1 = fields[7].GetUInt32();
        scripts[uint32(fields[0].GetInt32())].push_back(row);
    } while (result->NextRow());

    uint32 count = 0;
    for (auto const& kv : scripts)
    {
        for (ScriptRow const& credit : kv.second)
        {
            // Kill credit given straight (33), or by a spell the script casts (11 cast,
            // 85 invoker cast) whose effect is a kill credit: General Nazgrim's and
            // Sky Admiral Rogers' gossips cast the credit for the Pandaria intro.
            std::vector<uint32> creditEntries;
            if (credit.actionType == 33 && credit.actionParam1)
                creditEntries.push_back(credit.actionParam1);
            else if ((credit.actionType == 11 || credit.actionType == 85) && credit.actionParam1)
                if (SpellInfo const* spell = sSpellMgr->GetSpellInfo(credit.actionParam1))
                    for (uint8 i = 0; i < MAX_SPELL_EFFECTS; ++i)
                        if ((spell->Effects[i].Effect == SPELL_EFFECT_KILL_CREDIT
                                || spell->Effects[i].Effect == SPELL_EFFECT_KILL_CREDIT2)
                            && spell->Effects[i].MiscValue > 0)
                            creditEntries.push_back(uint32(spell->Effects[i].MiscValue));
            if (creditEntries.empty())
                continue;

            // Walk back through linked rows to the row with a real event.
            ScriptRow const* start = &credit;
            for (uint8 depth = 0; depth < 8 && start->eventType == 61; ++depth)
            {
                ScriptRow const* parent = nullptr;
                for (ScriptRow const& other : kv.second)
                    if (other.link == start->id && other.id != start->id)
                    {
                        parent = &other;
                        break;
                    }
                if (!parent)
                    break;
                start = parent;
            }

            BotCreditSource source;
            source.entry = kv.first;
            switch (start->eventType)
            {
                case 6:  source.kind = BotCreditKind::Kill; break;
                case 8:  source.kind = BotCreditKind::SpellHit; source.param1 = start->eventParam1; break;
                case 64: source.kind = BotCreditKind::GossipHello; break;
                case 62:
                    source.kind = BotCreditKind::GossipSelect;
                    source.param1 = start->eventParam1;
                    source.param2 = start->eventParam2;
                    break;
                case 73: source.kind = BotCreditKind::SpellClick; break;
                default: continue;
            }
            for (uint32 creditEntry : creditEntries)
            {
                _scriptCreditSources[creditEntry].push_back(source);
                ++count;
            }
        }
    }

    SF_LOG_INFO("modules", "[mod-playerbots] BotSpawnIndex: %u scripted kill credit sources for %u objective entries.",
        count, uint32(_scriptCreditSources.size()));
}

void BotSpawnIndex::LoadGrindMobs()
{
    _grindMobs.clear();
    uint32 huntable = 0;
    for (Row const& row : _creatures)
    {
        if (row.spawn.phaseId || row.spawn.phaseGroup || row.spawn.gameEvent)
            continue;
        MapEntry const* map = sMapStore.LookupEntry(row.spawn.mapId);
        CreatureTemplate const* info = sObjectMgr->GetCreatureTemplate(row.entry);
        if (!map || map->Instanceable() || !info || info->type == CREATURE_TYPE_CRITTER)
            continue;

        BotGrindMob mob;
        mob.spawn = row.spawn;
        mob.faction = info->faction_A;
        mob.minLevel = info->minlevel;
        mob.maxLevel = info->maxlevel;
        mob.elite = info->rank != 0;
        mob.huntable = !mob.elite && info->lootid && !info->npcflag && !info->VehicleId
            && (info->InhabitType & INHABIT_GROUND) && info->type != CREATURE_TYPE_NON_COMBAT_PET
            && !(info->unit_flags & (UNIT_FLAG_NON_ATTACKABLE | UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_NOT_SELECTABLE))
            && !(info->flags_extra & (CREATURE_FLAG_EXTRA_NO_SKILLGAIN | CREATURE_FLAG_EXTRA_TRIGGER));
        huntable += mob.huntable;
        _grindMobs[GrindCell(row.spawn.mapId, int32(std::floor(row.spawn.x / GRIND_CELL)),
            int32(std::floor(row.spawn.y / GRIND_CELL)))].push_back(mob);
    }
    SF_LOG_INFO("modules", "[mod-playerbots] BotSpawnIndex: %u mobs to grind in %u places.", huntable,
        uint32(_grindMobs.size()));
}

void BotSpawnIndex::Load()
{
    _loaded = false;
    LoadSpawns("creature", _creatures);
    LoadSpawns("gameobject", _gameobjects);

    _areaPhases.clear();
    if (QueryResult result = WorldDatabase.Query("SELECT DISTINCT PhaseId FROM phase_area"))
        do
            _areaPhases.insert(result->Fetch()[0].GetUInt32());
        while (result->NextRow());

    _creatureStarters.clear();
    _creatureStarterEntries.clear();
    _gameobjectStarters.clear();
    if (QuestRelations const* relations = sObjectMgr->GetCreatureQuestRelationMap())
        for (auto const& kv : *relations)
        {
            _creatureStarters[kv.second].push_back(kv.first);
            _creatureStarterEntries.push_back(kv.first);
        }
    std::sort(_creatureStarterEntries.begin(), _creatureStarterEntries.end());
    _creatureStarterEntries.erase(std::unique(_creatureStarterEntries.begin(), _creatureStarterEntries.end()),
        _creatureStarterEntries.end());
    if (QuestRelations const* relations = sObjectMgr->GetGOQuestRelationMap())
        for (auto const& kv : *relations)
            _gameobjectStarters[kv.second].push_back(kv.first);

    _killCreditSources.clear();
    if (CreatureTemplateContainer const* templates = sObjectMgr->GetCreatureTemplates())
        for (auto const& kv : *templates)
            for (uint32 credit : kv.second.KillCredit)
                if (credit && credit != kv.first)
                    _killCreditSources[credit].push_back(kv.first);

    // Credit given by a C++ script (kezan.cpp, Rolling with my Homies): the credit
    // entry is the passenger, who is only summoned when the Hot Rod drives up to
    // the friend waiting in the city.
    static constexpr std::pair<uint32, uint32> scriptedCredits[] =
        {{34957, 34892}, {34959, 34890}, {34958, 34954}}; // Ace, Izzy, Gobber
    _vehicleCredits.clear();
    for (auto const& [credit, source] : scriptedCredits)
    {
        _killCreditSources[credit].push_back(source);
        _vehicleCredits.insert(credit);
    }

    LoadItemDroppers();
    LoadScriptCreditSources();
    LoadQuestAreaTriggers();
    LoadQuestSpellClickers();
    LoadGrindMobs();

    // Objects that summon a creature when used: their spell's summon effects.
    _creatureSummoners.clear();
    _questGoobers.clear();
    for (auto const& [goEntry, info] : *sObjectMgr->GetGameObjectTemplates())
    {
        if (info.type == GAMEOBJECT_TYPE_GOOBER && info.goober.questId > 0 && HasSpawn(goEntry, true))
            _questGoobers[uint32(info.goober.questId)].push_back(goEntry);
        uint32 spellId = 0;
        if (info.type == GAMEOBJECT_TYPE_SPELLCASTER)
            spellId = info.spellcaster.spellId;
        else if (info.type == GAMEOBJECT_TYPE_GOOBER)
            spellId = info.goober.spellId;
        SpellInfo const* spell = spellId ? sSpellMgr->GetSpellInfo(spellId) : nullptr;
        if (!spell || !HasSpawn(goEntry, true))
            continue;
        for (uint8 i = 0; i < MAX_SPELL_EFFECTS; ++i)
            if (spell->Effects[i].Effect == SPELL_EFFECT_SUMMON && spell->Effects[i].MiscValue > 0)
                _creatureSummoners[uint32(spell->Effects[i].MiscValue)].push_back(goEntry);
    }
    _loaded = true;

    SF_LOG_INFO("modules",
        "[mod-playerbots] BotSpawnIndex: %u creature and %u gameobject spawns, quest items: %u dropped by creatures, %u held by chests.",
        uint32(_creatures.size()), uint32(_gameobjects.size()), uint32(_itemDroppers.size()),
        uint32(_itemContainers.size()));
}

bool BotSpawnIndex::HasSpawn(uint32 entry, bool gameobject) const
{
    RowVec const& rows = gameobject ? _gameobjects : _creatures;
    auto const it = std::lower_bound(rows.begin(), rows.end(), entry,
        [](Row const& row, uint32 value) { return row.entry < value; });
    return it != rows.end() && it->entry == entry;
}

bool BotSpawnIndex::IsPhaseReachable(uint32 phaseId, Player const* viewer) const
{
    // 169 is the default phase: a player with no phase sees it (WorldObject::IsPhased).
    return viewer->IsPhased(phaseId) || _areaPhases.count(phaseId)
        || (phaseId == 169 && viewer->GetPhases().empty());
}

bool BotSpawnIndex::IsSpawnUsable(BotSpawn const& spawn, Player const* viewer) const
{
    if (spawn.gameEvent)
    {
        bool const running = sGameEventMgr->IsActiveEvent(uint16(spawn.gameEvent > 0 ? spawn.gameEvent : -spawn.gameEvent));
        if (running != (spawn.gameEvent > 0))
            return false;
    }
    if (!viewer)
        return true;
    if (spawn.phaseId)
        return IsPhaseReachable(spawn.phaseId, viewer);
    if (spawn.phaseGroup)
    {
        for (uint32 phase : GetPhasesForGroup(spawn.phaseGroup))
            if (IsPhaseReachable(phase, viewer))
                return true;
        return false;
    }
    return true;
}

uint32 BotSpawnIndex::GetUnseenPhase(BotSpawn const& spawn, Player const* viewer) const
{
    auto const seen = [viewer](uint32 phase)
    {
        return viewer->IsPhased(phase) || (phase == 169 && viewer->GetPhases().empty());
    };
    if (spawn.phaseId)
        return seen(spawn.phaseId) ? 0 : spawn.phaseId;
    if (spawn.phaseGroup)
    {
        std::set<uint32> const& phases = GetPhasesForGroup(spawn.phaseGroup);
        for (uint32 phase : phases)
            if (seen(phase))
                return 0;
        return phases.empty() ? 0 : *phases.begin();
    }
    return 0;
}

uint32 BotSpawnIndex::GetBlockingPhase(uint32 entry, bool gameobject, Player const* viewer) const
{
    if (!viewer)
        return 0;
    RowVec const& rows = gameobject ? _gameobjects : _creatures;
    auto it = std::lower_bound(rows.begin(), rows.end(), entry,
        [](Row const& row, uint32 value) { return row.entry < value; });
    for (; it != rows.end() && it->entry == entry; ++it)
    {
        BotSpawn const& spawn = it->spawn;
        // Out of the world for its game event: not a phase matter.
        if (!IsSpawnUsable(spawn, nullptr) || IsSpawnUsable(spawn, viewer))
            continue;
        if (spawn.phaseId)
            return spawn.phaseId;
        std::set<uint32> const& phases = GetPhasesForGroup(spawn.phaseGroup);
        if (!phases.empty())
            return *phases.begin();
    }
    return 0;
}

bool BotSpawnIndex::FindNearest(uint32 entry, bool gameobject, uint32 mapId, float x, float y, float z,
    bool sameMapOnly, BotSpawn& out, Player const* viewer, uint32 preferMapId) const
{
    RowVec const& rows = gameobject ? _gameobjects : _creatures;
    auto it = std::lower_bound(rows.begin(), rows.end(), entry,
        [](Row const& row, uint32 value) { return row.entry < value; });

    bool found = false;
    bool foundSameMap = false;
    // Off the bot's map: 2 the preferred map (where the quest is played), 1 the open
    // world, 0 an instance. Sky Admiral Rogers stands on the Skyfire (map 0) and in
    // Pandaria (870); a bot in Kalimdor took the first row, Pandaria's (#429).
    uint8 foundRank = 0;
    float bestD2 = 0.0f;
    for (; it != rows.end() && it->entry == entry; ++it)
    {
        BotSpawn const& spawn = it->spawn;
        if (viewer && !IsSpawnUsable(spawn, viewer))
            continue;
        if (spawn.mapId != mapId)
        {
            if (!sameMapOnly && !foundSameMap)
            {
                MapEntry const* map = sMapStore.LookupEntry(spawn.mapId);
                uint8 const rank = spawn.mapId == preferMapId ? 2 : (map && !map->Instanceable()) ? 1 : 0;
                if (!found || rank > foundRank)
                {
                    out = spawn;
                    found = true;
                    foundRank = rank;
                }
            }
            continue;
        }

        float const dx = spawn.x - x;
        float const dy = spawn.y - y;
        float const dz = spawn.z - z;
        float const d2 = dx * dx + dy * dy + dz * dz;
        if (!foundSameMap || d2 < bestD2)
        {
            bestD2 = d2;
            out = spawn;
            found = true;
            foundSameMap = true;
        }
    }
    return found;
}

std::vector<uint32> const& BotSpawnIndex::Lookup(EntryMap const& map, uint32 key)
{
    static std::vector<uint32> const empty;
    auto const it = map.find(key);
    return it != map.end() ? it->second : empty;
}

std::vector<uint32> const& BotSpawnIndex::GetCreatureStarters(uint32 questId) const
{
    return Lookup(_creatureStarters, questId);
}

std::vector<uint32> const& BotSpawnIndex::GetGameObjectStarters(uint32 questId) const
{
    return Lookup(_gameobjectStarters, questId);
}

std::vector<uint32> const& BotSpawnIndex::GetItemDroppers(uint32 itemId) const
{
    return Lookup(_itemDroppers, itemId);
}

std::vector<uint32> const& BotSpawnIndex::GetKillCreditSources(uint32 objectiveEntry) const
{
    return Lookup(_killCreditSources, objectiveEntry);
}

std::vector<BotCreditSource> const& BotSpawnIndex::GetScriptCreditSources(uint32 objectiveEntry) const
{
    static std::vector<BotCreditSource> const empty;
    auto const it = _scriptCreditSources.find(objectiveEntry);
    return it != _scriptCreditSources.end() ? it->second : empty;
}

std::vector<uint32> const& BotSpawnIndex::GetItemContainers(uint32 itemId) const
{
    return Lookup(_itemContainers, itemId);
}

std::vector<uint32> const& BotSpawnIndex::GetCreatureSummoners(uint32 creatureEntry) const
{
    return Lookup(_creatureSummoners, creatureEntry);
}
