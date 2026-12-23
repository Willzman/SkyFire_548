/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - Isle of Conquest: the way in and out of the keeps, and who does what.
*
* The navmesh runs straight through the keeps' closed gates, so a bot must never be sent
* from one side of a wall to the other by it: through a broken gate it walks straight, its
* own closed keep it enters and leaves by the teleporters, the enemy's it stays out of.
*/

#ifndef _SF_BOT_ISLE_H
#define _SF_BOT_ISLE_H

#include <algorithm>
#include <array>
#include <cmath>

namespace BotIsle
{
    enum Side { Alliance = 0, Horde = 1, Nobody = 2 };
    // ICDoorList order.
    enum Gate { HordeFront, HordeWest, HordeEast, AllianceFront, AllianceWest, AllianceEast, GATES };
    // ICNodePointType order.
    enum Node { Refinery, Quarry, Docks, Hangar, Workshop, AllianceKeep, HordeKeep, NODES, NoNode = NODES };

    struct Point
    {
        float x, y, z;
    };

    using Open = std::array<bool, GATES>;

    struct Way
    {
        Point in, out; // on either side of the gate
    };
    constexpr Way WAYS[GATES] = {
        { { 1160.0f, -762.6f, 48.5f }, { 1141.0f, -762.6f, 48.0f } },
        { { 1218.7f, -841.0f, 48.9f }, { 1218.7f, -861.5f, 48.9f } },
        { { 1217.9f, -687.0f, 48.9f }, { 1217.9f, -667.0f, 48.9f } },
        { { 404.0f, -834.0f, 49.1f }, { 423.0f, -834.0f, 48.5f } },
        { { 351.6f, -773.0f, 49.0f }, { 351.6f, -752.0f, 49.0f } },
        { { 351.0f, -893.0f, 49.0f }, { 351.0f, -914.0f, 49.0f } } };

    // Teleporters: [side][0] stand inside and lead out, [side][1] stand outside and lead in.
    constexpr Point PORTALS[2][2][3] = {
        { { { 397.1f, -859.4f, 48.9f }, { 323.5f, -888.4f, 48.9f }, { 326.3f, -777.4f, 49.0f } },
          { { 425.7f, -857.1f, 48.5f }, { 311.9f, -914.0f, 48.8f }, { 324.6f, -749.1f, 49.4f } } },
        { { { 1158.8f, -746.2f, 48.6f }, { 1233.3f, -844.5f, 48.9f }, { 1235.5f, -683.9f, 49.3f } },
          { { 1143.3f, -779.6f, 48.6f }, { 1235.1f, -857.9f, 48.9f }, { 1236.5f, -669.4f, 48.3f } } } };

    // The quarry's flag stands on a heap the navmesh does not climb.
    constexpr Point QUARRY_FLAG{ 251.0f, -1159.3f, 17.2f };
    constexpr Point QUARRY_FOOT{ 243.5f, -1175.0f, 8.8f };
    constexpr Point QUARRY_TOP{ 249.2f, -1162.1f, 16.7f };

    constexpr float ARRIVED = 3.5f;
    constexpr float WAY_HALF_WIDTH = 6.0f;

    inline float Distance2d(Point const& a, Point const& b) { return std::hypot(a.x - b.x, a.y - b.y); }

    // Within the walls of whose keep, or on them.
    inline Side KeepOf(Point const& p)
    {
        if (p.x < 410.0f && p.x > 180.0f && p.y > -900.0f && p.y < -765.0f)
            return Alliance;
        if (p.x > 1153.0f && p.x < 1330.0f && p.y > -849.0f && p.y < -679.0f)
            return Horde;
        if (p.z > 51.5f)
        {
            if (p.x > 395.0f && p.x < 435.0f && p.y > -920.0f && p.y < -750.0f)
                return Alliance;
            if (p.x > 1130.0f && p.x < 1172.0f && p.y > -870.0f && p.y < -655.0f)
                return Horde;
        }
        return Nobody;
    }

    inline Side Other(Side side) { return side == Alliance ? Horde : Alliance; }
    inline unsigned FirstGate(Side side) { return side == Alliance ? unsigned(AllianceFront) : unsigned(HordeFront); }
    inline Gate FrontGate(Side side) { return side == Alliance ? AllianceFront : HordeFront; }
    inline bool IsOpen(Side keep, Open const& open)
    {
        unsigned const first = FirstGate(keep);
        return open[first] || open[first + 1] || open[first + 2];
    }

    // Near the straight line between two points, but not at either end of it.
    inline bool Between(Point const& p, Point const& a, Point const& b, float halfWidth)
    {
        float const length = Distance2d(a, b);
        float const along = ((p.x - a.x) * (b.x - a.x) + (p.y - a.y) * (b.y - a.y)) / length;
        float const off = std::fabs((p.x - a.x) * (b.y - a.y) - (p.y - a.y) * (b.x - a.x)) / length;
        return along > 1.5f && along < length - 1.5f && off <= halfWidth;
    }

    inline bool OnHeap(Point const& p) { return Distance2d(p, QUARRY_FLAG) < 14.0f && p.z > 13.5f; }

    enum class Move
    {
        Walk,     // the navmesh goes to the point
        Straight, // through a broken gate or up the heap, no navmesh
        Teleport, // the teleporter at the point
        Blocked   // no way: wait at the point
    };
    struct Step
    {
        Move move;
        Point to;
    };

    // Whether the two can get at each other: no closed wall in between.
    inline bool Apart(Point const& a, Point const& b, Open const& open)
    {
        Side const here = KeepOf(a), there = KeepOf(b);
        return here != there && ((here != Nobody && !IsOpen(here, open)) || (there != Nobody && !IsOpen(there, open)));
    }

    // What to do now on the way from one point to another, for a player of that team.
    inline Step NextStep(Point const& from, Point const& to, Open const& open, Side team)
    {
        Side const here = KeepOf(from), there = KeepOf(to);

        // In a gateway: on to the side the target is on.
        for (unsigned g = 0; g < GATES; ++g)
            if (open[g] && std::fabs(from.z - WAYS[g].in.z) < 12.0f
                && Between(from, WAYS[g].in, WAYS[g].out, WAY_HALF_WIDTH))
                return { Move::Straight, there == (g < AllianceFront ? Horde : Alliance) ? WAYS[g].in : WAYS[g].out };

        if (here != there)
        {
            // One wall at a time: first out, then in.
            Side const keep = here != Nobody ? here : there;
            bool const out = here != Nobody;
            int best = -1;
            float bestWay = 0.0f;
            for (unsigned g = FirstGate(keep); g < FirstGate(keep) + 3; ++g)
            {
                if (!open[g])
                    continue;
                float const way = Distance2d(from, WAYS[g].in) + Distance2d(WAYS[g].out, to);
                if (best < 0 || way < bestWay)
                {
                    best = int(g);
                    bestWay = way;
                }
            }
            if (best >= 0)
            {
                Point const& near = out ? WAYS[best].in : WAYS[best].out;
                Point const& far = out ? WAYS[best].out : WAYS[best].in;
                if (Distance2d(from, near) <= ARRIVED)
                    return { Move::Straight, far };
                return { Move::Walk, near };
            }
            if (keep != team)
                return { Move::Blocked, WAYS[FrontGate(keep)].out };
            Point const* const portals = PORTALS[keep][out ? 0 : 1];
            Point const* portal = portals;
            for (unsigned n = 1; n < 3; ++n)
                if (Distance2d(from, portals[n]) + Distance2d(portals[n], to) < Distance2d(from, *portal) + Distance2d(*portal, to))
                    portal = portals + n;
            return { Move::Teleport, *portal };
        }

        bool const up = OnHeap(to);
        if (Between(from, QUARRY_FOOT, QUARRY_TOP, 3.0f))
            return { Move::Straight, up ? QUARRY_TOP : QUARRY_FOOT };
        if (up && !OnHeap(from))
            return { Distance2d(from, QUARRY_FOOT) <= ARRIVED ? Move::Straight : Move::Walk,
                Distance2d(from, QUARRY_FOOT) <= ARRIVED ? QUARRY_TOP : QUARRY_FOOT };
        if (!up && OnHeap(from))
            return { Distance2d(from, QUARRY_TOP) <= ARRIVED ? Move::Straight : Move::Walk,
                Distance2d(from, QUARRY_TOP) <= ARRIVED ? QUARRY_FOOT : QUARRY_TOP };
        return { Move::Walk, to };
    }

    // The bots of a team in tens: whose base it is to take and to keep, and what to drive then.
    enum class Drive { None, Glaive, Demolisher, Engine };
    struct Job
    {
        Node node;
        Drive drive;
    };
    inline Job JobOf(unsigned slot, Side team)
    {
        switch (slot % 10)
        {
            case 0: case 2:  return { Docks, Drive::Glaive };
            case 1:          return { Docks, Drive::None };
            case 3:          return { Hangar, Drive::Engine };
            case 4:          return { Workshop, Drive::None };
            case 9:          return { team == Alliance ? Quarry : Refinery, Drive::None };
            default:         return { Workshop, Drive::Demolisher };
        }
    }
    // Those who stay at their base once it is theirs; the others go with the siege.
    inline bool Guards(unsigned slot) { return slot < 10 && (slot == 1 || slot == 4 || slot == 9); }
    // Those who go home when the own keep is breached: two to the general, one to the graveyard.
    inline bool DefendsGeneral(unsigned slot) { return slot % 10 == 0 || slot % 10 == 5; }
    inline bool DefendsKeep(unsigned slot) { return slot % 10 == 2; }
    // In the enemy's keep one of ten takes the graveyard, the others the general.
    inline bool TakesKeep(unsigned slot) { return slot % 10 == 8; }
    // They run up to the cannons when siege weapons come.
    inline bool ManCannons(unsigned slot) { return slot % 10 == 1 || slot % 10 == 8; }

    // The base to take now. wanted: not ours, nor about to be.
    inline Node NodeFor(unsigned slot, Side team, std::array<bool, NODES> const& wanted)
    {
        Node const node = JobOf(slot, team).node;
        return wanted[node] ? node : NoNode;
    }

    // Where a siege weapon stands to break the front gate; lane 0..n side by side.
    inline Point SiegePlace(Side keep, float distance, unsigned lane)
    {
        Point const& out = WAYS[FrontGate(keep)].out;
        Point const& in = WAYS[FrontGate(keep)].in;
        float const gate = (out.x + in.x) / 2.0f;
        float const away = out.x > in.x ? 1.0f : -1.0f;
        static constexpr float LANES[6] = { -4.0f, 6.0f, -14.0f, 16.0f, -24.0f, 26.0f };
        // The ramp falls away from the Alliance's gate, before the Horde's it is nearly level.
        float const z = out.z - (keep == Alliance ? 0.17f : 0.04f) * std::max(0.0f, distance - 10.0f);
        return { gate + away * distance, out.y + (distance < 15.0f ? 0.0f : LANES[lane % 6]), z };
    }
}

#endif // _SF_BOT_ISLE_H
