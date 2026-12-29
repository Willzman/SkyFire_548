/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "../src/BotPvp.h"
#include <cstdio>
#include <cstdlib>

using namespace BotPvp;

#define CHECK(x) do { if (!(x)) { std::printf("line %d: %s\n", __LINE__, #x); std::exit(1); } } while (0)

static Enemy At(float distance) { Enemy e; e.distance = distance; return e; }

int main()
{
    // Nearer wins between equals.
    CHECK(TargetScore(At(5.0f)) < TargetScore(At(15.0f)));

    // The current target keeps the bot unless another is much nearer.
    Enemy current = At(12.0f);
    current.current = true;
    CHECK(TargetScore(current) < TargetScore(At(8.0f)));
    CHECK(TargetScore(current) > TargetScore(At(1.0f)));

    // Healers, wounded and flag carriers are worth a walk; not across the field.
    Enemy healer = At(15.0f);
    healer.healer = true;
    CHECK(TargetScore(healer) < TargetScore(At(12.0f)));
    healer.distance = 35.0f;
    CHECK(TargetScore(healer) > TargetScore(At(5.0f)));
    Enemy wounded = At(15.0f);
    wounded.healthPct = 20.0f;
    CHECK(TargetScore(wounded) < TargetScore(At(10.0f)));
    Enemy carrier = At(30.0f);
    carrier.carrier = true;
    CHECK(TargetScore(carrier) < TargetScore(At(10.0f)));

    // Not the bubble while anyone else is in reach.
    Enemy bubble = At(3.0f);
    bubble.immune = true;
    CHECK(TargetScore(bubble) > TargetScore(At(35.0f)));

    // The trinket.
    Held held;
    held.heldMs = 1000;
    held.remainingMs = 4000;
    CHECK(!WorthTrinket(held));          // healthy, nobody on it
    CHECK(WorthClassBreak(held));
    held.healthPct = 40.0f;
    CHECK(WorthTrinket(held));
    held.heldMs = 200;
    CHECK(!WorthTrinket(held));          // not noticed yet
    held.heldMs = 1000;
    held.remainingMs = 1000;
    CHECK(!WorthTrinket(held));          // nearly over
    held.remainingMs = 4000;
    held.healthPct = 100.0f;
    held.healer = held.attacked = true;
    CHECK(WorthTrinket(held));

    // Reactions: steady within a cast, near the chance over many.
    unsigned hits = 0;
    for (uint32_t i = 0; i < 10000; ++i)
    {
        CHECK(Reacts(7, 9, 118, i, 50) == Reacts(7, 9, 118, i, 50));
        hits += Reacts(1000 + i % 30, 5, 2061, i, 50);
    }
    CHECK(hits > 4700 && hits < 5300);
    CHECK(!Reacts(1, 2, 3, 4, 0));
    CHECK(Reacts(1, 2, 3, 4, 100));
    std::puts("ok");
    return 0;
}
