/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight: plain snapshot structs. Filled on the world thread (no pointers
* to game objects are kept), serialised on the HTTP thread. Game-header free.
*/

#ifndef MOD_FARSIGHT_SNAPSHOT_H
#define MOD_FARSIGHT_SNAPSHOT_H

#include <cstdint>
#include <string>
#include <utility>
#include <vector>

namespace Farsight
{
    enum class LifeState : uint8_t
    {
        Alive = 0,
        Dead = 1,   // dead, not yet released
        Ghost = 2,  // released spirit
    };

    struct PlayerSnap
    {
        uint32_t guid = 0;
        std::string name;
        uint32_t account = 0;
        bool bot = false;
        bool testerBot = false;
        bool gm = false;
        uint8_t race = 0, cls = 0, gender = 0, level = 0;
        uint32_t map = 0, zone = 0, area = 0, instance = 0;
        float x = 0, y = 0, z = 0, o = 0;
        uint32_t hp = 0, maxHp = 0;
        uint8_t powerType = 0;
        int32_t power = 0, maxPower = 0;
        LifeState life = LifeState::Alive;
        bool combat = false;
        uint64_t target = 0;
        uint32_t group = 0;
        uint32_t spell = 0;
        bool vehicle = false;
        bool taxi = false;
        std::vector<std::pair<uint32_t, uint8_t>> quests; // quest id, status
        // Bot AI state (mod-playerbots' read-only StatusView), when the player has a bot AI.
        bool ai = false;
        std::string aiStep, aiRole;
        uint32_t aiTicks = 0, aiStillSec = 0;
        std::vector<std::string> aiCombat, aiNonCombat; // enabled strategies
        bool aiQuests = false, aiGrind = false, aiStay = false, aiResting = false, aiFollow = false;
        bool aiTravel = false;
        uint32_t aiTravelMap = 0;
        float aiTravelX = 0, aiTravelY = 0, aiTravelZ = 0;
    };

    struct CreatureSnap
    {
        uint32_t guid = 0;      // low GUID (runtime)
        uint32_t spawn = 0;     // creature.guid in the world DB, 0 for summons
        uint32_t entry = 0;
        uint32_t map = 0, instance = 0;
        float x = 0, y = 0, z = 0, o = 0;
        uint8_t hpPct = 0;
        bool alive = true;
        bool combat = false;
        uint64_t target = 0;
    };

    struct Snapshot
    {
        uint64_t seq = 0;
        uint64_t timeMs = 0;
        uint32_t realm = 0;
        uint32_t uptime = 0;
        uint32_t worldDiffMs = 0;
        uint32_t intervalMs = 0;
        float radius = 0;
        uint32_t maxCreatures = 0;
        bool creaturesTruncated = false;
        double collectMs = 0;
        std::vector<PlayerSnap> players;
        std::vector<CreatureSnap> creatures;
    };

    std::string SerializeSnapshot(Snapshot const& snap, std::string const& revision);
}

#endif
