/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - in-memory index of world spawns and quest relations.
*
* Loaded once at startup on the world thread and read-only afterwards, so bot
* AI on map threads can look up where a quest objective, starter or ender
* stands without a database query.
*/

#ifndef _SF_BOT_SPAWN_INDEX_H
#define _SF_BOT_SPAWN_INDEX_H

#include "Define.h"
#include <map>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <vector>

class Player;

struct BotSpawn
{
    uint32 mapId = 0;
    float x = 0.0f;
    float y = 0.0f;
    float z = 0.0f;
    uint32 phaseId = 0;     // creature/gameobject phaseId (0: none)
    uint32 phaseGroup = 0;  // creature/gameobject phaseGroup (0: none)
    int32 gameEvent = 0;    // game_event_creature/gameobject eventEntry: > 0 only while the event
                            // runs, < 0 only while it does not, 0 always
};

// How a creature gives quest credit through its SmartAI script (smart_scripts
// action 33, kill credit): what the bot has to do to it.
enum class BotCreditKind : uint8
{
    Kill,          // dies (SMART_EVENT_DEATH)
    SpellHit,      // is hit by spell `param1` (0: any spell)
    GossipHello,   // is talked to
    GossipSelect,  // gossip option `param2` of menu `param1` is chosen
    SpellClick     // is clicked (spell click)
};

struct BotCreditSource
{
    uint32 entry = 0;
    BotCreditKind kind = BotCreditKind::Kill;
    uint32 param1 = 0;
    uint32 param2 = 0;
};

// A mob worth killing for experience, or one that makes a place dangerous.
struct BotGrindMob
{
    BotSpawn spawn;
    uint32 faction = 0;
    uint8 minLevel = 0;
    uint8 maxLevel = 0;
    bool elite = false;
    bool huntable = false;  // normal rank, has loot, no NPC services, walks on land
};

class BotSpawnIndex
{
public:
    static BotSpawnIndex* instance();

    void Load();
    bool IsLoaded() const { return _loaded; }

    bool HasSpawn(uint32 entry, bool gameobject) const;

    // Nearest spawn of the entry. Same-map spawns always win; with
    // sameMapOnly = false a spawn on another map is returned when the entry
    // does not exist on mapId at all. False when there is no such spawn.
    // With a viewer, spawns IsSpawnUsable() rejects for it are passed over.
    // Off mapId, a spawn on preferMapId wins, then one in the open world.
    bool FindNearest(uint32 entry, bool gameobject, uint32 mapId, float x, float y, float z,
        bool sameMapOnly, BotSpawn& out, Player const* viewer = nullptr, uint32 preferMapId = UINT32_MAX) const;

    // False for a spawn that is not in the world now (its game event is not
    // running, or it is removed while one runs) or that stands in a phase the
    // viewer is not in and will not enter by walking there (a phase given by
    // a quest aura rather than by an area in `phase_area`).
    bool IsSpawnUsable(BotSpawn const& spawn, Player const* viewer) const;

    // The phase of a spawn of the entry that is in the world but in a phase the
    // viewer cannot reach (first phase of its group for a phase group); 0 when
    // there is none.
    uint32 GetBlockingPhase(uint32 entry, bool gameobject, Player const* viewer) const;
    // The spawn's phase when the viewer is not in it now (an area phase counts
    // only once the viewer has it, so call this where the spawn stands); else 0.
    uint32 GetUnseenPhase(BotSpawn const& spawn, Player const* viewer) const;

    // Creature / gameobject entries that start the quest (empty when none).
    std::vector<uint32> const& GetCreatureStarters(uint32 questId) const;
    std::vector<uint32> const& GetGameObjectStarters(uint32 questId) const;
    // Every creature entry that starts at least one quest, sorted.
    std::vector<uint32> const& GetCreatureStarterEntries() const { return _creatureStarterEntries; }

    // Creature entries whose own loot table holds the quest objective item.
    std::vector<uint32> const& GetItemDroppers(uint32 itemId) const;

    // Chest gameobject entries whose own loot table holds the quest objective item.
    std::vector<uint32> const& GetItemContainers(uint32 itemId) const;

    // Spawned gameobjects whose spell summons the creature (Bad Corn and its Corn Stalker):
    // spellcasters (type 22) and goobers with a spell.
    std::vector<uint32> const& GetCreatureSummoners(uint32 creatureEntry) const;

    // Creature entries that credit a kill objective through creature_template
    // KillCredit (the objective entry itself is not included).
    std::vector<uint32> const& GetKillCreditSources(uint32 objectiveEntry) const;
    // Credit only given to a bot that drives up in the quest's own vehicle.
    bool IsVehicleCredit(uint32 objectiveEntry) const { return _vehicleCredits.count(objectiveEntry) != 0; }

    // Creatures whose SmartAI script credits the objective entry, and how.
    std::vector<BotCreditSource> const& GetScriptCreditSources(uint32 objectiveEntry) const;

    // AreaTrigger.dbc ids that explore the quest (areatrigger_involvedrelation).
    std::vector<uint32> const& GetQuestAreaTriggers(uint32 questId) const;
    // NPCs that are clicked (npc_spellclick_spells) while on the quest, from the
    // quest conditions of their click (conditions source type 18).
    std::vector<uint32> const& GetQuestSpellClickers(uint32 questId) const;
    // Spawned goobers (type 10) whose data1 names the quest: usable only while on it, and
    // using one is what its script credits (Merchant Square Doors, 14098).
    std::vector<uint32> const& GetQuestGoobers(uint32 questId) const;

    // Unphased creature spawns by GRIND_CELL squares of a map.
    static constexpr float GRIND_CELL = 100.0f;
    typedef std::tuple<uint32, int32, int32> GrindCell;     // map, x, y
    typedef std::map<GrindCell, std::vector<BotGrindMob>> GrindMap;
    GrindMap const& GetGrindMobs() const { return _grindMobs; }

private:
    BotSpawnIndex() = default;

    struct Row
    {
        uint32 entry;
        BotSpawn spawn;
    };

    typedef std::vector<Row> RowVec;
    typedef std::unordered_map<uint32, std::vector<uint32>> EntryMap;

    static void LoadSpawns(char const* table, RowVec& rows);
    bool IsPhaseReachable(uint32 phaseId, Player const* viewer) const;
    static std::vector<uint32> const& Lookup(EntryMap const& map, uint32 key);
    void LoadItemDroppers();
    void LoadScriptCreditSources();
    void LoadQuestAreaTriggers();
    void LoadQuestSpellClickers();
    void LoadGrindMobs();

    bool _loaded = false;
    RowVec _creatures;    // sorted by entry
    RowVec _gameobjects;  // sorted by entry
    GrindMap _grindMobs;
    EntryMap _creatureStarters;
    std::vector<uint32> _creatureStarterEntries;
    EntryMap _gameobjectStarters;
    EntryMap _itemDroppers;
    EntryMap _itemContainers;
    EntryMap _creatureSummoners;
    EntryMap _questAreaTriggers;
    EntryMap _questSpellClickers;
    EntryMap _questGoobers;
    EntryMap _killCreditSources;
    std::unordered_set<uint32> _vehicleCredits;
    std::unordered_map<uint32, std::vector<BotCreditSource>> _scriptCreditSources;
    // Phases some area puts a player in (`phase_area`), so a spawn in one is
    // worth walking to even while the bot is not in that phase yet.
    std::unordered_set<uint32> _areaPhases;
};

#define sBotSpawnIndex BotSpawnIndex::instance()

#endif // _SF_BOT_SPAWN_INDEX_H
