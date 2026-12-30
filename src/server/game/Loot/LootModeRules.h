/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRE_LOOT_MODE_RULES_H
#define SKYFIRE_LOOT_MODE_RULES_H

#include <cstdint>

// Pure rules for difficulty-dependent loot, kept free of game headers so unit tests can include them.
namespace Skyfire::LootMode
{
    // Bits of the `lootmode` column that stand for a difficulty (DifficultyID in DBCEnums.h). The bits below
    // them are the script-controlled LootModes (SharedDefines.h). A row with LOOT_MODE_DEFAULT (1) drops at
    // every difficulty; a row with only difficulty bits drops at those difficulties and nowhere else.
    constexpr std::uint16_t DEFAULT = 0x0001;
    constexpr std::uint16_t DUNGEON_NORMAL = 0x0040;
    constexpr std::uint16_t DUNGEON_HEROIC = 0x0080;
    constexpr std::uint16_t RAID_10_NORMAL = 0x0100;
    constexpr std::uint16_t RAID_25_NORMAL = 0x0200;
    constexpr std::uint16_t RAID_10_HEROIC = 0x0400;
    constexpr std::uint16_t RAID_25_HEROIC = 0x0800;
    constexpr std::uint16_t RAID_FINDER = 0x1000;
    constexpr std::uint16_t CHALLENGE = 0x2000;
    constexpr std::uint16_t FLEX = 0x4000;

    constexpr std::uint16_t DifficultyBit(std::uint8_t difficulty)
    {
        switch (difficulty)
        {
            case 1: return DUNGEON_NORMAL;
            case 2: return DUNGEON_HEROIC;
            case 3: return RAID_10_NORMAL;
            case 4: return RAID_25_NORMAL;
            case 5: return RAID_10_HEROIC;
            case 6: return RAID_25_HEROIC;
            case 7: return RAID_FINDER;
            case 8: return CHALLENGE;
            case 14: return FLEX;
            default: return 0;
        }
    }

    // The mode to roll loot with: the object's own mode plus the bit of the map's difficulty.
    // Scripts take a creature's normal loot away by removing the default mode; its difficulty loot goes with it.
    constexpr std::uint16_t WithDifficulty(std::uint16_t lootMode, std::uint8_t difficulty)
    {
        return (lootMode & DEFAULT) ? std::uint16_t(lootMode | DifficultyBit(difficulty)) : lootMode;
    }
}

#endif
