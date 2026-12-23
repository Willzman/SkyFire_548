/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "../src/BotBgTeam.h"
#include <cstdio>
#include <cstdlib>

using namespace BotBgTeam;

#define CHECK(x) do { if (!(x)) { std::printf("line %d: %s\n", __LINE__, #x); std::exit(1); } } while (0)

// Arathi Basin: stables, blacksmith, farm, lumber mill, gold mine.
static std::vector<Base> Basin()
{
    std::vector<Base> bases(5);
    float const at[5][2] = { { 1166, 1200 }, { 977, 1046 }, { 806, 874 }, { 856, 1148 }, { 1146, 848 } };
    for (int i = 0; i < 5; ++i)
    {
        bases[i].x = at[i][0];
        bases[i].y = at[i][1];
    }
    return bases;
}

static std::vector<Bot> Team(unsigned count, float x, float y)
{
    std::vector<Bot> bots(count);
    for (unsigned i = 0; i < count; ++i)
    {
        bots[i].guid = i + 1;
        bots[i].x = x + float(i);
        bots[i].y = y;
    }
    return bots;
}

static unsigned At(std::vector<Bot> const& bots, int base)
{
    unsigned count = 0;
    for (Bot const& bot : bots)
        count += bot.base == base;
    return count;
}

int main()
{
    // The start: everyone gets a base, two of them, the nearest among them.
    std::vector<Base> bases = Basin();
    std::vector<Bot> bots = Team(15, 1284, 1281);
    Plan(bases, bots);
    CHECK(At(bots, -1) == 0);
    CHECK(At(bots, 0) >= 7);
    unsigned used = 0;
    for (int i = 0; i < 5; ++i)
        used += At(bots, i) > 0;
    CHECK(used == 2);

    // The same situation again: nobody turns round.
    std::vector<Bot> again = bots;
    Plan(bases, again);
    for (size_t i = 0; i < bots.size(); ++i)
        CHECK(again[i].base == bots[i].base);

    // Two bases held, one attacked by four: five go there, the quiet one keeps sentries.
    bases[0].owner = bases[1].owner = Owner::Ours;
    bases[2].owner = bases[3].owner = bases[4].owner = Owner::Theirs;
    bases[1].enemies = 4;
    bots = Team(15, 977, 1046);
    Plan(bases, bots);
    CHECK(At(bots, 1) == 5);
    CHECK(At(bots, 0) == 2);
    CHECK(At(bots, -1) == 0);

    // Real players there count.
    bases[1].players = 2;
    bots = Team(13, 977, 1046);
    Plan(bases, bots);
    CHECK(At(bots, 1) == 3);

    // A call outranks the rest and brings at least three.
    bases[1].enemies = bases[1].players = 0;
    bases[3].called = true;
    bots = Team(8, 1166, 1200);
    Plan(bases, bots);
    CHECK(At(bots, 3) >= 3);
    CHECK(At(bots, 0) >= 1);

    // Never the whole team for one base.
    bases[3].called = false;
    bases[0].enemies = 15;
    bots = Team(10, 1166, 1200);
    Plan(bases, bots);
    CHECK(At(bots, 0) <= 5);

    // Nothing held, all theirs: together on one.
    for (Base& base : bases)
        base = Base{ base.x, base.y, Owner::Theirs, 2, 0, false };
    bots = Team(10, 1284, 1281);
    Plan(bases, bots);
    CHECK(At(bots, 0) == 10);

    // Everything held: spread out. No bots, no bases: nothing happens.
    for (Base& base : bases)
    {
        base = Base{ base.x, base.y, Owner::Ours, 0, 0, false };
    }
    bots = Team(15, 1000, 1000);
    Plan(bases, bots);
    for (int i = 0; i < 5; ++i)
        CHECK(At(bots, i) == 3);
    std::vector<Bot> none;
    Plan(bases, none);
    // How the team plays: more or fewer sentries, never fewer than one.
    Base quiet;
    quiet.owner = Owner::Ours;
    CHECK(Wanted(quiet, 15, Style::Offensive) == 1);
    CHECK(Wanted(quiet, 15) == 2);
    CHECK(Wanted(quiet, 15, Style::Defensive) == 3);
    quiet.enemies = 2;
    CHECK(Wanted(quiet, 15, Style::Offensive) == 3);
    CHECK(DefendersInTen(Style::Offensive) < DefendersInTen(Style::Defensive));

    Plan({}, bots);

    // Calls.
    std::vector<BaseName> const names = { { "stables", 0 }, { "st", 0 }, { "bs", 1 }, { "blacksmith", 1 }, { "farm", 2 },
        { "lm", 3 }, { "lumber", 3 }, { "mill", 3 }, { "gm", 4 }, { "mine", 4 } };
    auto is = [&](char const* text, int base) { Call const c = ParseCall(text, names); return c.call && c.base == base; };
    auto isNot = [&](char const* text) { return !ParseCall(text, names).call; };
    CHECK(is("inc farm", 2));
    CHECK(is("INC BS!!", 1));
    CHECK(is("3 lm", 3));
    CHECK(is("4 inc at the lumber mill", 3));
    CHECK(is("def gm pls", 4));
    CHECK(is("bs", 1));
    CHECK(is("help", -1));
    CHECK(is("inc 5", -1));
    CHECK(isNot("hello all"));
    CHECK(isNot("farm is safe"));
    CHECK(isNot("dont go farm"));
    CHECK(isNot("i was at the farm yesterday picking herbs"));
    CHECK(isNot("gm are you there"));
    CHECK(isNot(""));
    // Deepwind Gorge: some go for the cart, never most of the team.
    CHECK(CartRaiders(15, Style::Balanced) == 2);
    CHECK(CartRaiders(15, Style::Offensive) == 3);
    CHECK(CartRaiders(3, Style::Offensive) == 1);
    CHECK(CartRaiders(2, Style::Balanced) == 0);

    // Temple of Kotmogu: every orb its nearest taker, one orb each.
    std::vector<Spot> const orbs = { { 0, 0 }, { 0, 100 }, { 100, 0 }, { 100, 100 } };
    std::vector<int> taker = ShareOrbs(orbs, { { 1, 0 }, { 2, 0 }, { 90, 90 }, { 1, 90 }, { 95, 5 } });
    CHECK(taker[0] == 0 && taker[1] == 3 && taker[2] == 4 && taker[3] == 2);
    taker = ShareOrbs(orbs, { { 100, 90 } });
    CHECK(taker[0] == -1 && taker[1] == -1 && taker[2] == -1 && taker[3] == 0);
    CHECK(ShareOrbs({}, { { 1, 1 } }).empty());
    CHECK(ShareOrbs(orbs, {}) == std::vector<int>(4, -1));
    CHECK(HuntersInSix(Style::Offensive) > HuntersInSix(Style::Defensive));

    std::puts("ok");
    return 0;
}
