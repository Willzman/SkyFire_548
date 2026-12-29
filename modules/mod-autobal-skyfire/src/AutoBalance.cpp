/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-autobal-skyfire: scales the health of hostile creatures in dungeons,
* raids and scenarios to the number of players inside the instance.
*
* How it works
* - Every player in a scaled instance looks at the creatures around them once
*   per AutoBalance.ScanInterval (from PlayerScript::OnUpdate, so on the map's
*   own update thread) and gives each one the multiplier that the instance's
*   player count calls for: players / max players, never below the floor
*   for that kind of instance and never above 1.
* - A creature a player damages before any scan reached it is scaled on the
*   spot (UnitScript::OnDamage).
* - The multiplier is applied as a TOTAL_PCT health modifier, so it survives
*   stat updates, evade resets and respawns, and stacks with health auras.
*   The health percentage is kept when the multiplier changes.
* - A creature that is already scaled and in combat keeps its multiplier
*   until the fight ends, unless AutoBalance.RescaleInCombat = 1.
*/

#include "AutoBalance.h"
#include "CellImpl.h"
#include "Chat.h"
#include "Config.h"
#include "Creature.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Log.h"
#include "Map.h"
#include "ObjectDefines.h"
#include "Player.h"
#include "TemporarySummon.h"
#include "Timer.h"
#include "World.h"

#include <algorithm>
#include <cmath>
#include <list>
#include <string>

namespace
{
    std::string ResolveModuleConfigPath()
    {
        std::string mainConfig = sConfigMgr->GetFilename();
        std::string::size_type slash = mainConfig.find_last_of("/\\");
        std::string directory = (slash != std::string::npos) ? mainConfig.substr(0, slash + 1) : "";
        return directory + "autobalance.conf";
    }

    uint64 InstanceKey(Map const* map)
    {
        return (uint64(map->GetId()) << 32) | uint64(map->GetInstanceId());
    }

    // Every creature (alive or dead) within range of the searcher.
    class AnyCreatureInRange
    {
    public:
        AnyCreatureInRange(WorldObject const* obj, float range) : _obj(obj), _range(range) { }
        bool operator()(Creature* creature) const { return _obj->IsWithinDistInMap(creature, _range, false); }
    private:
        WorldObject const* _obj;
        float _range;
    };

    float ClampMultiplier(float value)
    {
        return std::max(0.01f, std::min(1.0f, value));
    }

    // Time an instance with no players stays in memory before its state is
    // dropped: the core's unload delay plus a margin, so the instance (and the
    // modifiers on its creatures) is surely gone by then. 0 = never drop.
    uint32 StateLifetimeMs()
    {
        uint32 unloadDelay = sWorld->getIntConfig(WorldIntConfigs::CONFIG_INSTANCE_UNLOAD_DELAY);
        if (!unloadDelay)
            return 0;
        return unloadDelay + 30 * MINUTE * IN_MILLISECONDS;
    }
}

AutoBalance* AutoBalance::instance()
{
    static AutoBalance instance;
    return &instance;
}

void AutoBalance::LoadConfig()
{
    std::string configPath = ResolveModuleConfigPath();
    if (!sConfigMgr->LoadMore(configPath.c_str()))
        SF_LOG_ERROR("modules", "[mod-autobal-skyfire] Could not read config file '%s'; using defaults.",
            configPath.c_str());

    AutoBalanceConfig config;
    config.enabled = sConfigMgr->GetBoolDefault("AutoBalance.Enable", true);
    config.dungeons = sConfigMgr->GetBoolDefault("AutoBalance.Dungeons", true);
    config.raids = sConfigMgr->GetBoolDefault("AutoBalance.Raids", true);
    config.scenarios = sConfigMgr->GetBoolDefault("AutoBalance.Scenarios", true);
    config.rescaleInCombat = sConfigMgr->GetBoolDefault("AutoBalance.RescaleInCombat", false);
    config.announce = sConfigMgr->GetBoolDefault("AutoBalance.Announce", true);
    config.dungeonMinMultiplier = ClampMultiplier(sConfigMgr->GetFloatDefault("AutoBalance.Dungeon.MinHealthMultiplier", 0.2f));
    config.raidMinMultiplier = ClampMultiplier(sConfigMgr->GetFloatDefault("AutoBalance.Raid.MinHealthMultiplier", 0.1f));
    config.scenarioMinMultiplier = ClampMultiplier(sConfigMgr->GetFloatDefault("AutoBalance.Scenario.MinHealthMultiplier", 0.34f));
    config.scanIntervalMs = std::max(250, sConfigMgr->GetIntDefault("AutoBalance.ScanInterval", 1000));
    config.scanRadius = std::max(30.0f, std::min(500.0f, sConfigMgr->GetFloatDefault("AutoBalance.ScanRadius", 150.0f)));

    // Turning the module off does not undo multipliers already applied; the
    // next scans of a still-loaded instance would, but scans stop when it is
    // off. Disabling therefore takes full effect on new instances.
    _config = config;

    SF_LOG_INFO("modules", "[mod-autobal-skyfire] %s (dungeons %s, raids %s, scenarios %s; floors %.2f/%.2f/%.2f).",
        _config.enabled ? "Enabled" : "Disabled",
        _config.dungeons ? "on" : "off", _config.raids ? "on" : "off", _config.scenarios ? "on" : "off",
        _config.dungeonMinMultiplier, _config.raidMinMultiplier, _config.scenarioMinMultiplier);
}

bool AutoBalance::IsMapScaled(Map const* map) const
{
    if (!map || !map->IsInstance() || map->IsBattlegroundOrArena())
        return false;
    if (map->IsScenario())
        return _config.scenarios;
    if (map->IsRaid())
        return _config.raids;
    if (map->IsDungeon())
        return _config.dungeons;
    return false;
}

float AutoBalance::TargetMultiplier(Map* map) const
{
    InstanceMap* instance = map->ToInstanceMap();
    if (!instance)
        return 1.0f;

    uint32 maxPlayers = instance->GetMaxPlayers();
    if (maxPlayers <= 1)
        return 1.0f;

    // GMs (with .gm on) don't count; a GM alone counts as one player.
    uint32 players = std::max<uint32>(1, map->GetPlayersCountExceptGMs());

    float floor = map->IsScenario() ? _config.scenarioMinMultiplier
        : map->IsRaid() ? _config.raidMinMultiplier
        : _config.dungeonMinMultiplier;

    float multiplier = float(players) / float(maxPlayers);
    return std::max(floor, std::min(1.0f, multiplier));
}

AutoBalance::InstanceState& AutoBalance::State(Map const* map)
{
    uint32 now = getMSTime();
    std::lock_guard<std::mutex> guard(_lock);
    if (getMSTimeDiff(_lastPruneMs, now) > 5 * MINUTE * IN_MILLISECONDS)
        PruneLocked(now);
    InstanceState& state = _instances[InstanceKey(map)];
    state.lastSeenMs = now;
    return state;
}

AutoBalance::InstanceState const* AutoBalance::FindState(Map const* map) const
{
    std::lock_guard<std::mutex> guard(_lock);
    auto itr = _instances.find(InstanceKey(map));
    return itr != _instances.end() ? &itr->second : nullptr;
}

void AutoBalance::PruneLocked(uint32 now)
{
    _lastPruneMs = now;
    uint32 lifetime = StateLifetimeMs();
    if (!lifetime)
        return;

    for (auto itr = _instances.begin(); itr != _instances.end();)
    {
        if (getMSTimeDiff(itr->second.lastSeenMs, now) > lifetime)
            itr = _instances.erase(itr);
        else
            ++itr;
    }
}

bool AutoBalance::ShouldScale(Creature* creature, Player* player) const
{
    if (!creature->IsInWorld() || creature->GetMap() != player->GetMap())
        return false;
    if (creature->IsPet() || creature->IsTotem() || creature->IsTrigger())
        return false;

    // Anything a player owns, charms or summoned stays as it is.
    if (creature->IsControlledByPlayer() || IS_PLAYER_GUID(creature->GetCharmerOrOwnerGUID()))
        return false;
    if (TempSummon* summon = creature->ToTempSummon())
        if (IS_PLAYER_GUID(summon->GetSummonerGUID()))
            return false;

    // Escorts, quest givers and other friendly NPCs keep full health. A
    // creature that turns hostile later is scaled from then on.
    if (creature->IsFriendlyTo(player))
        return false;

    return creature->GetCreateHealth() > 1;
}

void AutoBalance::Apply(Creature* creature, InstanceState& state, float multiplier, bool force)
{
    auto itr = state.applied.find(creature->GetGUID());
    float current = itr != state.applied.end() ? itr->second : 1.0f;
    if (std::fabs(current - multiplier) < 0.001f)
        return;

    // Already scaled and fighting: keep the current health pool until the
    // fight ends (unless told otherwise), so a player joining or leaving does
    // not change a boss's health mid-pull.
    if (!force && itr != state.applied.end() && creature->IsInCombat() && !_config.rescaleInCombat)
        return;

    bool alive = creature->IsAlive();
    uint32 oldMaxHealth = creature->GetMaxHealth();
    float healthPct = creature->GetMaxHealth() ? creature->GetHealthPct() : 100.0f;

    if (current != 1.0f)
        creature->HandleStatModifier(UNIT_MOD_HEALTH, TOTAL_PCT, (current - 1.0f) * 100.0f, false);
    if (multiplier != 1.0f)
        creature->HandleStatModifier(UNIT_MOD_HEALTH, TOTAL_PCT, (multiplier - 1.0f) * 100.0f, true);
    creature->UpdateMaxHealth();

    if (alive)
    {
        uint32 health = std::max<uint32>(1, uint32(double(creature->GetMaxHealth()) * healthPct / 100.0 + 0.5));
        creature->SetHealth(std::min(health, creature->GetMaxHealth()));

        // The damage players must still deal for loot and kill credit (half the
        // full health at spawn) follows the health: left alone, a creature
        // scaled below half could never be looted.
        if (oldMaxHealth)
            creature->m_PlayerDamageReq = uint32(double(creature->m_PlayerDamageReq) * creature->GetMaxHealth() / oldMaxHealth);
    }

    if (multiplier == 1.0f)
        state.applied.erase(creature->GetGUID());
    else
        state.applied[creature->GetGUID()] = multiplier;

    SF_LOG_DEBUG("modules", "[mod-autobal-skyfire] %s (entry %u) map %u instance %u: health x%.3f -> x%.3f (max %u).",
        creature->GetName().c_str(), creature->GetEntry(), creature->GetMapId(), creature->GetInstanceId(),
        current, multiplier, creature->GetMaxHealth());
}

void AutoBalance::OnPlayerUpdate(Player* player)
{
    if (!_config.enabled || !player->IsInWorld())
        return;

    Map* map = player->GetMap();
    if (!IsMapScaled(map))
        return;

    InstanceState& state = State(map);
    uint32 now = getMSTime();
    uint32& lastScan = state.playerScanMs[player->GetGUID()];
    if (lastScan && getMSTimeDiff(lastScan, now) < _config.scanIntervalMs)
        return;
    lastScan = now;

    float multiplier = TargetMultiplier(map);
    Announce(player, state, map, multiplier);

    std::list<Creature*> creatures;
    AnyCreatureInRange check(player, _config.scanRadius);
    Skyfire::CreatureListSearcher<AnyCreatureInRange> searcher(player, creatures, check);
    player->VisitNearbyGridObject(_config.scanRadius, searcher);

    for (Creature* creature : creatures)
        if (ShouldScale(creature, player))
            Apply(creature, state, multiplier, false);
}

// Tells everyone inside when the player count changes, and each player once
// when they enter (a GM entering with .gm on changes no count but still
// gets told). Runs from the throttled scan, on the map's own thread.
void AutoBalance::Announce(Player* player, InstanceState& state, Map* map, float multiplier)
{
    if (!_config.announce)
        return;

    uint64 key = InstanceKey(map);
    int32 count = int32(map->GetPlayersCountExceptGMs());

    if (count != state.lastPlayerCount)
    {
        int32 previous = state.lastPlayerCount;
        state.lastPlayerCount = count;

        Map::PlayerList const& players = map->GetPlayers();
        for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        {
            Player* member = itr->GetSource();
            if (!member || !member->IsInWorld() || !member->GetSession())
                continue;

            bool told;
            {
                std::lock_guard<std::mutex> guard(_lock);
                told = _toldInstance[member->GetGUID()] == key;
                _toldInstance[member->GetGUID()] = key;
            }

            // Someone entering gets the plain status; those already inside
            // hear about the change.
            SendStatus(member, map, multiplier, told ? previous : -1);
        }
        return;
    }

    bool told;
    {
        std::lock_guard<std::mutex> guard(_lock);
        told = _toldInstance[player->GetGUID()] == key;
        _toldInstance[player->GetGUID()] = key;
    }
    if (!told)
        SendStatus(player, map, multiplier, -1);
}

void AutoBalance::SendStatus(Player* player, Map* map, float multiplier, int32 previousCount) const
{
    InstanceMap* instance = map->ToInstanceMap();
    uint32 maxPlayers = instance ? instance->GetMaxPlayers() : 0;
    uint32 shown = std::max<uint32>(1, map->GetPlayersCountExceptGMs());
    uint32 percent = uint32(std::lround(multiplier * 100.0f));

    ChatHandler handler(player->GetSession());
    if (previousCount < 0)
    {
        handler.PSendSysMessage("|cff4cc3ffAutoBalance enabled:|r enemy health is %u%% (%u of %u players).",
            percent, shown, maxPlayers);
        return;
    }

    char const* what = int32(shown) > std::max<int32>(1, previousCount) ? "A player joined"
        : int32(shown) < std::max<int32>(1, previousCount) ? "A player left"
        : "The group changed";
    handler.PSendSysMessage("|cff4cc3ffAutoBalance:|r %s; enemy health is now %u%% (%u of %u players).%s",
        what, percent, shown, maxPlayers,
        (!_config.rescaleInCombat && player->IsInCombat()) ? " Enemies you are fighting keep their health until the fight ends." : "");
}

void AutoBalance::OnPlayerMapChanged(Player* player)
{
    std::lock_guard<std::mutex> guard(_lock);
    _toldInstance.erase(player->GetGUID());
}

void AutoBalance::EnsureScaled(Creature* creature, Player* player)
{
    if (!_config.enabled || !IsMapScaled(creature->GetMap()) || !ShouldScale(creature, player))
        return;

    InstanceState& state = State(creature->GetMap());
    if (state.applied.count(creature->GetGUID()))
        return;

    Apply(creature, state, TargetMultiplier(creature->GetMap()), true);
}

float AutoBalance::AppliedMultiplier(Creature const* creature) const
{
    InstanceState const* state = FindState(creature->GetMap());
    if (!state)
        return 1.0f;
    auto itr = state->applied.find(creature->GetGUID());
    return itr != state->applied.end() ? itr->second : 1.0f;
}
