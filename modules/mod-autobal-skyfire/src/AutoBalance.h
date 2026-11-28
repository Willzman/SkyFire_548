/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-autobal-skyfire: scales the health of hostile creatures in dungeons,
* raids and scenarios to the number of players inside the instance.
*/

#ifndef MOD_AUTOBALANCE_H
#define MOD_AUTOBALANCE_H

#include "Define.h"

#include <mutex>
#include <unordered_map>

class Creature;
class Map;
class Player;

struct AutoBalanceConfig
{
    bool enabled = true;
    bool dungeons = true;
    bool raids = true;
    bool scenarios = true;
    bool rescaleInCombat = false;
    float dungeonMinMultiplier = 0.2f;
    float raidMinMultiplier = 0.1f;
    float scenarioMinMultiplier = 0.34f;
    uint32 scanIntervalMs = 1000;
    float scanRadius = 150.0f;
};

class AutoBalance
{
public:
    static AutoBalance* instance();

    void LoadConfig();
    AutoBalanceConfig const& Config() const { return _config; }

    // Called from the map's own update thread (PlayerScript::OnUpdate).
    void OnPlayerUpdate(Player* player);

    // Scales one creature now (no throttle); used when players hit something
    // the periodic scan has not reached yet.
    void EnsureScaled(Creature* creature, Player* player);

    // True when this map type is enabled for scaling.
    bool IsMapScaled(Map const* map) const;

    // Health multiplier the map's current player count calls for.
    float TargetMultiplier(Map* map) const;

    // Multiplier currently applied to a creature (1 when untouched).
    float AppliedMultiplier(Creature const* creature) const;

private:
    struct InstanceState
    {
        uint32 lastScanMs = 0;
        uint32 lastSeenMs = 0;
        std::unordered_map<uint64, float> applied;       // creature GUID -> multiplier
        std::unordered_map<uint64, uint32> playerScanMs; // player GUID -> last scan
    };

    InstanceState& State(Map const* map);
    InstanceState const* FindState(Map const* map) const;
    bool ShouldScale(Creature* creature, Player* player) const;
    void Apply(Creature* creature, InstanceState& state, float multiplier, bool force);
    void PruneLocked(uint32 now);

    AutoBalanceConfig _config;
    mutable std::mutex _lock;                                // guards _instances (not the states' contents)
    std::unordered_map<uint64, InstanceState> _instances;    // (mapId << 32 | instanceId) -> state
    uint32 _lastPruneMs = 0;
};

#define sAutoBalance AutoBalance::instance()

#endif
