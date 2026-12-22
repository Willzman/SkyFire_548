/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "../src/BotStrand.h"
#include <cstdio>
#include <cstdlib>

using namespace BotStrand;

#define CHECK(x) do { if (!(x)) { std::printf("line %d: %s\n", __LINE__, #x); std::exit(1); } } while (0)

static bool Same(Point const& a, Point const& b) { return Distance2d(a, b) < 0.1f; }

// Follows the steps with small strides; true when it gets there.
static bool Arrives(Point at, Point const& to, Broken const& broken)
{
    for (unsigned i = 0; i < 5000; ++i)
    {
        Step const step = NextStep(at, to, broken);
        if (step.move == Move::Blocked)
            return false;
        float const left = Distance2d(at, step.to);
        if (step.move == Move::Walk && Same(step.to, to) && left < 1.0f)
            return true;
        float const t = left <= 1.0f ? 1.0f : 1.0f / left;
        at = { at.x + (step.to.x - at.x) * t, at.y + (step.to.y - at.y) * t, at.z + (step.to.z - at.z) * t };
    }
    return false;
}

int main()
{
    Point const beach{ 1600.4f, -106.3f, 8.9f }, relic{ 836.5f, -108.8f, 112.1f }, defenders{ 1209.7f, -65.2f, 70.1f };
    CHECK(ZoneOf(beach) == Beach);
    CHECK(ZoneOf(relic) == Chamber);
    CHECK(ZoneOf(defenders) == Upper);
    CHECK(ZoneOf({ 1371.0f, -317.1f, 35.0f }) == Lower); // second demolishers
    CHECK(ZoneOf({ 1404.8f, 197.0f, 32.0f }) == Lower);
    CHECK(ZoneOf({ 1122.3f, 4.4f, 68.9f }) == Upper);    // central graveyard
    CHECK(ZoneOf({ 964.6f, -189.8f, 90.7f }) == Courtyard);
    for (unsigned slot = 0; slot < 15; ++slot)
        CHECK(ZoneOf(DefenderPost(slot).at) == Upper);
    for (unsigned g = 0; g < GATES; ++g)
    {
        CHECK(ZoneOf(FrontOf(g)) == Before(g));
        CHECK(ZoneOf(BackOf(g)) == Before(g) + 1);
    }

    Broken broken{};
    CHECK(NextStep(beach, relic, broken).move == Move::Blocked);
    CHECK(NextGate(broken, 0) == Blue && NextGate(broken, 1) == Green);
    CHECK(!GraveyardToTake(broken, {}, 0));

    broken[Green] = true;
    CHECK(NextGate(broken, 0) == Purple && NextGate(broken, 1) == Purple);
    CHECK(NextStep(beach, relic, broken).move == Move::Walk);
    CHECK(Same(NextStep(beach, relic, broken).to, FrontOf(Green))); // not the nearer blue one, it stands
    CHECK(NextStep(FrontOf(Green), relic, broken).move == Move::Breach);
    CHECK(!Arrives(beach, relic, broken));
    CHECK(Arrives(beach, { 1338.9f, -153.3f, 30.9f }, broken));
    CHECK(GraveyardToTake(broken, {}, 2) == RightGraveyard); // the central one is not open yet

    for (unsigned g = 0; g < GATES; ++g)
        broken[g] = true;
    CHECK(NextGate(broken, 0) == Relic);
    CHECK(Arrives(beach, relic, broken));
    CHECK(Arrives(relic, beach, broken));
    CHECK(Arrives(defenders, { 1071.0f, -108.0f, 82.0f }, broken));
    broken[Blue] = broken[Purple] = false;
    CHECK(Arrives(beach, relic, broken));

    std::printf("ok\n");
    return 0;
}
