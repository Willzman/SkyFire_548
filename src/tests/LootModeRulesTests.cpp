/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "LootModeRules.h"

#include <iostream>

namespace
{
    namespace LootMode = Skyfire::LootMode;

    bool Expect(bool condition, char const* message)
    {
        if (!condition)
            std::cerr << message << '\n';

        return condition;
    }

    bool Drops(std::uint16_t row, std::uint16_t mode, std::uint8_t difficulty)
    {
        return (row & LootMode::WithDifficulty(mode, difficulty)) != 0;
    }

    bool TestDefaultRowDropsEverywhere()
    {
        bool ok = true;
        for (int difficulty = 0; difficulty < 256; ++difficulty)
            ok = ok && Drops(LootMode::DEFAULT, LootMode::DEFAULT, std::uint8_t(difficulty));
        return Expect(ok, "A default row should drop at every difficulty");
    }

    bool TestDifficultyRowDropsOnlyThere()
    {
        return Expect(Drops(LootMode::DUNGEON_HEROIC, LootMode::DEFAULT, 2)
                && !Drops(LootMode::DUNGEON_HEROIC, LootMode::DEFAULT, 1)
                && !Drops(LootMode::DUNGEON_HEROIC, LootMode::DEFAULT, 8)
                && !Drops(LootMode::DUNGEON_HEROIC, LootMode::DEFAULT, 0),
            "A heroic row should drop on heroic only");
    }

    bool TestDifficultyBitsAreDistinct()
    {
        std::uint16_t seen = 0x003F;    // LootModes and the bit one old row uses
        bool ok = true;
        for (std::uint8_t difficulty : { 1, 2, 3, 4, 5, 6, 7, 8, 14 })
        {
            std::uint16_t bit = LootMode::DifficultyBit(difficulty);
            ok = ok && bit && !(bit & (bit - 1)) && !(seen & bit);
            seen |= bit;
        }
        return Expect(ok, "Each difficulty should have its own bit, apart from the script loot modes");
    }

    bool TestRemovedDefaultModeDropsNothing()
    {
        return Expect(LootMode::WithDifficulty(0, 2) == 0 && LootMode::WithDifficulty(0x2, 2) == 0x2,
            "Difficulty loot should go when a script removes the default mode");
    }
}

int main()
{
    bool ok = TestDefaultRowDropsEverywhere();
    ok = TestDifficultyRowDropsOnlyThere() && ok;
    ok = TestDifficultyBitsAreDistinct() && ok;
    ok = TestRemovedDefaultModeDropsNothing() && ok;
    return ok ? 0 : 1;
}
