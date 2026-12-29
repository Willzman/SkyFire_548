/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - who does what in Alterac Valley.
*
* Plain logic, no core types (tests/BotAlteracValleyTests.cpp). The team splits into
* jobs: some take the graveyards on the way to the enemy base, some burn the towers,
* the rest go for the captain and, once two towers are down, the general; a big team
* also keeps a few on defence. The order of the nodes and the split come from
* ProjectSkyFire-Modules/mod-playerbots (GPL v3).
*/

#ifndef _SF_BOT_ALTERAC_VALLEY_H
#define _SF_BOT_ALTERAC_VALLEY_H

#include <array>
#include <limits>

namespace BotAlteracValley
{
    // BG_AV_Nodes: 0-6 graveyards from the Alliance base (0) to the Horde base (6),
    // 7-10 the Alliance's towers, 11-14 the Horde's.
    constexpr unsigned NODES = 15;
    constexpr unsigned GRAVEYARDS = 7;
    constexpr unsigned SNOWFALL = 3;

    constexpr int GOAL_NONE = -1;
    constexpr int GOAL_CAPTAIN = -2;
    constexpr int GOAL_GENERAL = -3;

    // A lost banner this close is taken back by anyone; farther ones by the defence.
    constexpr float RECAPTURE_DIST = 100.0f;
    constexpr unsigned TOWERS_BEFORE_GENERAL = 2;
    // From this many players on, some stay on defence.
    constexpr unsigned BIG_TEAM = 24;

    enum class Todo
    {
        Nothing,   // burnt down
        Take,      // the enemy's, or nobody's
        Recapture, // ours, the enemy is taking it
        Hold,      // the enemy's, we are taking it
        Guard      // ours
    };

    struct Node
    {
        Todo todo = Todo::Nothing;
        bool destroyed = false;
        float distance = 0.0f;
    };
    using Nodes = std::array<Node, NODES>;

    enum class Job { Defence, Graveyards, Snowfall, Towers, Leaders };
    struct Assignment
    {
        Job job;
        unsigned lane; // which of the open towers
    };

    inline Assignment Assign(unsigned slot, unsigned teamSize)
    {
        static constexpr Assignment BIG[8] = {
            { Job::Leaders, 0 }, { Job::Towers, 0 }, { Job::Graveyards, 0 }, { Job::Leaders, 1 },
            { Job::Defence, 0 }, { Job::Towers, 1 }, { Job::Snowfall, 0 }, { Job::Leaders, 0 } };
        static constexpr Assignment SMALL[5] = {
            { Job::Leaders, 0 }, { Job::Leaders, 1 }, { Job::Graveyards, 0 }, { Job::Towers, 0 }, { Job::Leaders, 0 } };
        return teamSize >= BIG_TEAM ? BIG[slot % 8] : SMALL[slot % 5];
    }

    // Node to go to, or one of the GOAL_ values.
    inline int Select(Nodes const& nodes, bool alliance, unsigned slot, unsigned teamSize, bool captainAlive)
    {
        Assignment const mine = Assign(slot, teamSize);

        int recapture = GOAL_NONE;
        float nearest = std::numeric_limits<float>::max();
        for (unsigned n = 0; n < NODES; ++n)
            if (nodes[n].todo == Todo::Recapture && nodes[n].distance < nearest
                && (mine.job == Job::Defence || nodes[n].distance < RECAPTURE_DIST))
            {
                recapture = int(n);
                nearest = nodes[n].distance;
            }
        if (recapture != GOAL_NONE)
            return recapture;

        // Our graveyard nearest to the enemy.
        auto frontline = [&]() -> int
        {
            for (unsigned i = 0; i < GRAVEYARDS; ++i)
            {
                unsigned const n = alliance ? GRAVEYARDS - 1 - i : i;
                if (nodes[n].todo == Todo::Guard)
                    return int(n);
            }
            return GOAL_NONE;
        };
        // The enemy's towers from the middle to its base. One being taken has to be held.
        auto tower = [&](unsigned lane) -> int
        {
            static constexpr unsigned HORDE_TOWERS[4] = { 11, 12, 13, 14 };
            static constexpr unsigned ALLIANCE_TOWERS[4] = { 10, 9, 7, 8 };
            unsigned const* order = alliance ? HORDE_TOWERS : ALLIANCE_TOWERS;
            int open[4];
            unsigned count = 0;
            for (unsigned i = 0; i < 4; ++i)
                if (nodes[order[i]].todo == Todo::Take || nodes[order[i]].todo == Todo::Hold)
                    open[count++] = int(order[i]);
            return count ? open[lane % (count < 2 ? count : 2)] : GOAL_NONE;
        };

        switch (mine.job)
        {
            case Job::Defence:
                return frontline();
            case Job::Snowfall:
                if (nodes[SNOWFALL].todo != Todo::Guard)
                    return int(SNOWFALL);
                [[fallthrough]];
            case Job::Graveyards:
            {
                // The enemy's side of the field: Iceblood on for the Alliance, Stonehearth on for the Horde.
                if (alliance)
                {
                    for (int n = 4; n <= 6; ++n)
                        if (nodes[n].todo != Todo::Guard)
                            return n;
                }
                else
                    for (int n = 2; n >= 0; --n)
                        if (nodes[n].todo != Todo::Guard)
                            return n;
                break;
            }
            case Job::Towers:
            {
                int const n = tower(mine.lane);
                if (n != GOAL_NONE)
                    return n;
                break;
            }
            case Job::Leaders:
                break;
        }

        if (captainAlive)
            return GOAL_CAPTAIN;
        unsigned burnt = 0;
        for (unsigned n = alliance ? 11 : 7; n < (alliance ? 15u : 11u); ++n)
            burnt += nodes[n].destroyed ? 1 : 0;
        if (burnt >= TOWERS_BEFORE_GENERAL)
            return GOAL_GENERAL;
        int const n = tower(mine.lane);
        return n != GOAL_NONE ? n : frontline();
    }
}

#endif // _SF_BOT_ALTERAC_VALLEY_H
