/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "../src/BotIsle.h"
#include <cstdio>
#include <cstdlib>

using namespace BotIsle;

#define CHECK(x) do { if (!(x)) { std::printf("line %d: %s\n", __LINE__, #x); std::exit(1); } } while (0)

static bool Same(Point const& a, Point const& b) { return Distance2d(a, b) < 0.1f; }

// Follows the steps with small strides; counts the teleports. False when it does not get there,
// or when it walked through a wall.
static bool Arrives(Point at, Point const& to, Open const& open, Side team, unsigned& teleports)
{
    teleports = 0;
    for (unsigned i = 0; i < 6000; ++i)
    {
        Step const step = NextStep(at, to, open, team);
        if (step.move == Move::Blocked)
            return false;
        float const left = Distance2d(at, step.to);
        if (step.move == Move::Teleport && left < 1.0f)
        {
            ++teleports;
            for (unsigned way = 0; way < 2; ++way)
                for (unsigned n = 0; n < 3; ++n)
                    if (Same(step.to, PORTALS[team][way][n]))
                    {
                        at = PORTALS[team][1 - way][n];
                        way = 1;
                        break;
                    }
            continue;
        }
        if (step.move == Move::Walk && Same(step.to, to) && left < 1.0f)
            return true;
        float const t = left <= 1.0f ? 1.0f : 1.0f / left;
        Point const next{ at.x + (step.to.x - at.x) * t, at.y + (step.to.y - at.y) * t, at.z + (step.to.z - at.z) * t };
        if (KeepOf(next) != KeepOf(at) && step.move != Move::Straight)
            return false;
        at = next;
    }
    return false;
}

int main()
{
    Point const docks{ 726.4f, -360.2f, 17.8f }, halford{ 225.0f, -831.6f, 60.9f }, agmar{ 1295.4f, -765.7f, 70.0f };
    CHECK(KeepOf(docks) == Nobody && KeepOf(halford) == Alliance && KeepOf(agmar) == Horde);
    CHECK(KeepOf({ 425.6f, -786.6f, 87.8f }) == Alliance && KeepOf({ 1135.2f, -683.9f, 88.0f }) == Horde); // cannons
    CHECK(KeepOf({ 299.2f, -784.6f, 48.9f }) == Alliance && KeepOf({ 1284.8f, -705.7f, 48.9f }) == Horde);  // graveyards
    for (unsigned g = 0; g < GATES; ++g)
    {
        CHECK(KeepOf(WAYS[g].in) == (g < AllianceFront ? Horde : Alliance));
        CHECK(KeepOf(WAYS[g].out) == Nobody);
    }
    for (unsigned side = 0; side < 2; ++side)
        for (unsigned n = 0; n < 3; ++n)
        {
            CHECK(KeepOf(PORTALS[side][0][n]) == Side(side));
            CHECK(KeepOf(PORTALS[side][1][n]) == Nobody);
        }

    Open open{};
    unsigned teleports = 0;
    CHECK(Arrives(halford, docks, open, Alliance, teleports) && teleports == 1);
    CHECK(Arrives(docks, halford, open, Alliance, teleports) && teleports == 1);
    CHECK(Arrives(agmar, docks, open, Horde, teleports) && teleports == 1);
    CHECK(NextStep(docks, halford, open, Horde).move == Move::Blocked);
    CHECK(NextStep(agmar, docks, open, Alliance).move == Move::Blocked);
    CHECK(Apart(docks, halford, open) && Apart(agmar, halford, open) && !Apart(docks, docks, open));

    // A broken gate lets both teams through, on foot.
    open[AllianceFront] = true;
    CHECK(!Apart(docks, halford, open));
    CHECK(Arrives(docks, halford, open, Horde, teleports) && !teleports);
    CHECK(Arrives(halford, docks, open, Alliance, teleports));
    CHECK(Arrives(agmar, halford, open, Horde, teleports) && teleports == 1);
    // The own teleporters stay in use when they are the shorter way.
    CHECK(Arrives(halford, QUARRY_FLAG, open, Alliance, teleports) && teleports == 1);
    open[AllianceFront] = false;
    open[HordeEast] = true;
    CHECK(Arrives(docks, agmar, open, Alliance, teleports) && !teleports);

    // Round the walls (at one height, as the strides below know no hills), not through them, whichever gates are open.
    Point const outside[] = { { 726.4f, -360.2f, 48.0f }, { 807.8f, -1000.0f, 48.0f }, { 776.2f, -804.3f, 48.0f },
        { 500.0f, -1250.0f, 48.0f }, { 1269.5f, -400.8f, 48.0f },
        WAYS[AllianceFront].out, WAYS[HordeFront].out, WAYS[AllianceWest].out, WAYS[AllianceEast].out, WAYS[HordeWest].out,
        WAYS[HordeEast].out, PORTALS[Alliance][1][0], PORTALS[Alliance][1][1], PORTALS[Horde][1][2] };
    for (Point const& a : outside)
        for (Point const& b : outside)
            for (Side team : { Alliance, Horde })
            {
                CHECK(Arrives(a, b, open, team, teleports) && !teleports);
                CHECK(Arrives(a, b, Open{ true, true, true, true, true, true }, team, teleports) && !teleports);
            }

    // Up the heap to the quarry's flag and down again.
    Point const below{ 200.0f, -1250.0f, 5.0f };
    CHECK(Arrives(below, QUARRY_FLAG, open, Alliance, teleports));
    CHECK(Arrives(QUARRY_FLAG, below, open, Horde, teleports));
    CHECK(NextStep(QUARRY_FOOT, QUARRY_FLAG, open, Horde).move == Move::Straight);

    // Ten bots see to every base of theirs, and drive what stands there.
    for (Side team : { Alliance, Horde })
    {
        std::array<unsigned, NODES> takers{};
        unsigned drivers = 0, guards = 0;
        for (unsigned slot = 0; slot < 10; ++slot)
        {
            Job const job = JobOf(slot, team);
            ++takers[job.node];
            drivers += job.drive != Drive::None;
            guards += Guards(slot);
            CHECK(!(Guards(slot) && job.drive != Drive::None));
        }
        CHECK(takers[Docks] == 3 && takers[Workshop] == 5 && takers[Hangar] == 1);
        CHECK(takers[Quarry] == (team == Alliance) && takers[Refinery] == (team == Horde));
        CHECK(drivers == 7 && guards == 3);
    }
    std::array<bool, NODES> wanted{};
    CHECK(NodeFor(0, Alliance, wanted) == NoNode);
    wanted[Docks] = true;
    CHECK(NodeFor(0, Alliance, wanted) == Docks && NodeFor(4, Alliance, wanted) == NoNode);

    CHECK(SiegePlace(Alliance, 40.0f, 0).x > 445.0f && SiegePlace(Horde, 40.0f, 0).x < 1120.0f);
    CHECK(KeepOf(SiegePlace(Alliance, 7.0f, 0)) == Nobody);

    std::puts("ok");
    return 0;
}
