/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - the way through Strand of the Ancients.
*
* Plain logic, no core types (tests/BotStrandTests.cpp). The navmesh has the closed
* gates as walls: every stretch between two gates is connected in itself, but not to
* the next one. So a route is: walk to the front of a broken gate, straight through
* it, walk on. The jobs, the choice of the gate, the defenders' posts and the depth of
* the gates come from ProjectSkyFire-Modules/mod-playerbots (GPL v3).
*/

#ifndef _SF_BOT_STRAND_H
#define _SF_BOT_STRAND_H

#include <array>
#include <cmath>

namespace BotStrand
{
    // BG_SA_Objects order.
    enum Gate { Green, Yellow, Blue, Red, Purple, Ancient, GATES, Relic = GATES };
    // Graveyards that can be taken, BG_SA_Graveyards order from 2 on.
    enum Graveyard { RightGraveyard = 2, LeftGraveyard = 3, CentralGraveyard = 4 };
    // The stretches between the gates, from the sea to the relic.
    enum Zone { Beach, Lower, Upper, Courtyard, Chamber };

    struct Point
    {
        float x, y, z;
    };

    using Broken = std::array<bool, GATES>;

    constexpr Point GATE[GATES] = {
        { 1411.6f, 108.2f, 28.7f }, { 1055.5f, -108.1f, 82.1f }, { 1431.3f, -219.4f, 30.9f },
        { 1227.7f, -212.6f, 55.4f }, { 1214.7f, 81.2f, 53.4f }, { 878.6f, -108.2f, 117.8f } };
    constexpr float FRONT = 16.0f;           // yards before a gate, on the walkable side
    constexpr float ARRIVED = 3.5f;
    constexpr float BREACH_HALF_WIDTH = 8.0f;
    constexpr float HILL_SPLIT_Y = -55.0f;   // blue and red gate on one side, green and purple on the other
    constexpr float UPPER_FLOOR_Z = 57.5f;    // the walls behind the red and purple gate; before them it is lower

    inline float Depth(unsigned gate) { return gate == Blue ? 36.0f : 18.0f; }
    inline Point FrontOf(unsigned gate) { return { GATE[gate].x + FRONT, GATE[gate].y, GATE[gate].z }; }
    inline Point BackOf(unsigned gate) { return { GATE[gate].x - Depth(gate), GATE[gate].y, GATE[gate].z }; }

    // The zone in front of a gate; the next one is behind it.
    inline Zone Before(unsigned gate)
    {
        switch (gate)
        {
            case Green: case Blue: return Beach;
            case Red: case Purple: return Lower;
            case Yellow: return Upper;
            default: return Courtyard;
        }
    }

    inline Zone ZoneOf(Point const& p)
    {
        bool const south = p.y < HILL_SPLIT_Y;
        if (p.x < GATE[Ancient].x)
            return Chamber;
        if (p.x < GATE[Yellow].x)
            return Courtyard;
        if (p.x < (south ? GATE[Red].x : GATE[Purple].x) || (p.x < 1300.0f && p.z >= UPPER_FLOOR_Z))
            return Upper;
        return p.x < (south ? GATE[Blue].x : GATE[Green].x) ? Lower : Beach;
    }

    inline bool OuterOpen(Broken const& broken) { return broken[Green] || broken[Blue]; }
    inline bool InnerOpen(Broken const& broken) { return OuterOpen(broken) && (broken[Red] || broken[Purple]); }

    // The gate to break next, or Relic. The lane splits the team while there is a choice.
    inline unsigned NextGate(Broken const& broken, unsigned lane)
    {
        if (!OuterOpen(broken))
            return lane % 2 ? Green : Blue;
        if (!InnerOpen(broken))
        {
            if (!broken[Green])
                return Red;
            if (!broken[Blue])
                return Purple;
            return lane % 2 ? Purple : Red;
        }
        if (!broken[Yellow])
            return Yellow;
        return broken[Ancient] ? unsigned(Relic) : unsigned(Ancient);
    }

    enum class Move
    {
        Walk,    // the navmesh goes to the point
        Breach,  // straight through a broken gate, no navmesh
        Blocked  // every gate on the way stands: wait at the point
    };
    struct Step
    {
        Move move;
        Point to;
    };

    inline float Distance2d(Point const& a, Point const& b) { return std::hypot(a.x - b.x, a.y - b.y); }

    // What to do now on the way from one point to another.
    inline Step NextStep(Point const& from, Point const& to, Broken const& broken)
    {
        Zone const target = ZoneOf(to);
        // In the breach: on to the side the target is on.
        for (unsigned g = 0; g < GATES; ++g)
            if (broken[g] && std::fabs(from.y - GATE[g].y) <= BREACH_HALF_WIDTH
                && from.x < GATE[g].x + FRONT - 2.0f && from.x > GATE[g].x - Depth(g) + 2.0f
                && std::fabs(from.z - GATE[g].z) < 15.0f)
                return { Move::Breach, target > Before(g) ? BackOf(g) : FrontOf(g) };

        Zone const here = ZoneOf(from);
        if (here == target)
            return { Move::Walk, to };

        bool const inward = target > here;
        int best = -1;
        bool open = false;
        for (unsigned g = 0; g < GATES; ++g)
        {
            if (Before(g) != (inward ? here : Zone(here - 1)))
                continue;
            if (best >= 0 && (open && !broken[g]))
                continue;
            if (best < 0 || (broken[g] && !open) || Distance2d(from, GATE[g]) < Distance2d(from, GATE[best]))
                best = int(g);
            open = open || broken[g];
        }
        if (best < 0)
            return { Move::Blocked, from };
        Point const near = inward ? FrontOf(best) : BackOf(best);
        if (!open)
            return { Move::Blocked, near };
        if (Distance2d(from, near) <= ARRIVED)
            return { Move::Breach, inward ? BackOf(best) : FrontOf(best) };
        return { Move::Walk, near };
    }

    enum class Job { Driver, Graveyard, Escort };
    inline Job AttackJob(unsigned slot) { return slot < 4 ? Job::Driver : slot < 7 ? Job::Graveyard : Job::Escort; }

    // Graveyard this slot goes for, 0 if there is none to take now.
    inline unsigned GraveyardToTake(Broken const& broken, std::array<bool, 5> const& ours, unsigned slot)
    {
        for (unsigned i = 0; i < 3; ++i)
        {
            unsigned const g = RightGraveyard + (slot + i) % 3;
            if (!ours[g] && (g == CentralGraveyard ? InnerOpen(broken) : OuterOpen(broken)))
                return g;
        }
        return 0;
    }

    // Defenders until the red or the purple gate falls: the first four man the cannons
    // behind those gates (cannon: index in BgCreatures), the rest stand by.
    struct Post
    {
        Point at;
        int cannon;
    };
    inline Post DefenderPost(unsigned slot)
    {
        static constexpr Post POSTS[15] = {
            { { 1222.4f, -192.0f, 65.8f }, 6 }, { { 1237.3f, -229.9f, 64.2f }, 7 },
            { { 1216.0f, 102.9f, 58.4f }, 8 }, { { 1202.7f, 64.0f, 62.0f }, 9 },
            { { 1212.3f, -196.5f, 60.3f }, -1 }, { { 1229.3f, -233.6f, 60.0f }, -1 },
            { { 1210.7f, 98.1f, 54.7f }, -1 }, { { 1194.7f, 68.0f, 58.2f }, -1 },
            { { 1180.0f, -115.0f, 71.9f }, -1 }, { { 1175.0f, -90.0f, 69.4f }, -1 },
            { { 1175.0f, -65.0f, 69.4f }, -1 }, { { 1175.0f, -40.0f, 70.2f }, -1 },
            { { 1200.0f, -90.0f, 70.2f }, -1 }, { { 1200.0f, -40.0f, 70.2f }, -1 },
            { { 1215.0f, -65.0f, 70.2f }, -1 } };
        return POSTS[slot % 15];
    }
}

#endif // _SF_BOT_STRAND_H
