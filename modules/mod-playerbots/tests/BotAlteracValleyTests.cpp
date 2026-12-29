/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "../src/BotAlteracValley.h"
#include <cstdio>
#include <cstdlib>
#include <map>

using namespace BotAlteracValley;

#define CHECK(x) do { if (!(x)) { std::printf("line %d: %s\n", __LINE__, #x); std::exit(1); } } while (0)

// The field at the start, seen by one team: own side guarded, the rest to take.
static Nodes Start(bool alliance)
{
    Nodes nodes;
    for (unsigned n = 0; n < NODES; ++n)
    {
        bool const allianceNode = n <= 2 || (n >= 7 && n <= 10);
        nodes[n].todo = n != SNOWFALL && allianceNode == alliance ? Todo::Guard : Todo::Take;
        nodes[n].distance = 500.0f;
    }
    return nodes;
}

int main()
{
    for (bool alliance : { true, false })
        for (unsigned size : { 5u, 15u, 40u })
        {
            Nodes nodes = Start(alliance);
            std::map<int, unsigned> goals;
            for (unsigned slot = 0; slot < size; ++slot)
                ++goals[Select(nodes, alliance, slot, size, true)];
            // The captain first, by the most; a graveyard and a tower as well.
            CHECK(goals[GOAL_CAPTAIN] >= size * 3 / 8);
            CHECK(goals[alliance ? 4 : 2] >= 1 && goals[alliance ? 11 : 10] >= 1);
            CHECK((size == 40) == (goals[SNOWFALL] > 0));
            CHECK(!goals[GOAL_GENERAL] && !goals[GOAL_NONE]);

            // Captain dead, no tower down: the leaders' group burns towers.
            CHECK(Select(nodes, alliance, 0, size, false) == (alliance ? 11 : 10));
            // Two down: the general.
            for (unsigned n : { alliance ? 11u : 10u, alliance ? 12u : 9u })
            {
                nodes[n].todo = Todo::Nothing;
                nodes[n].destroyed = true;
            }
            CHECK(Select(nodes, alliance, 0, size, false) == GOAL_GENERAL);
            CHECK(Select(nodes, alliance, 0, size, true) == GOAL_CAPTAIN);
        }

    // A banner lost next to the bot is taken back; one across the field only by the defence.
    Nodes nodes = Start(true);
    nodes[2].todo = Todo::Recapture;
    CHECK(Select(nodes, true, 0, 40, true) == GOAL_CAPTAIN);
    CHECK(Select(nodes, true, 4, 40, true) == 2);
    nodes[2].distance = 50.0f;
    CHECK(Select(nodes, true, 0, 40, true) == 2);

    // The defence stands at the graveyard nearest to the enemy, and nowhere when there is none.
    nodes = Start(true);
    CHECK(Select(nodes, true, 4, 40, true) == 2);
    for (Node& node : nodes)
        node.todo = Todo::Nothing;
    CHECK(Select(nodes, true, 4, 40, false) == GOAL_NONE);

    std::puts("Alterac Valley tests passed");
}
