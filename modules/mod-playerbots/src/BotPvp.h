/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - decisions of a bot fighting players: whom to attack, when to
* break crowd control, whether it reacts to a cast in time.
*
* Plain logic, no core types (tests/BotPvpTests.cpp).
*/

#ifndef _SF_BOT_PVP_H
#define _SF_BOT_PVP_H

#include <algorithm>
#include <cstdint>

namespace BotPvp
{
    struct Enemy
    {
        float distance = 0.0f;
        float healthPct = 100.0f;
        bool healer = false;
        bool carrier = false;       // has a battleground flag
        bool current = false;       // the bot is on it already
        bool attacksBot = false;
        bool playerTarget = false;  // a real player of the bot's team has it targeted
        unsigned attackers = 0;     // team mates hitting it
        bool immune = false;        // Divine Shield, Ice Block
    };

    // Lower is better: the distance, shortened for what makes a target worth a longer walk.
    // Someone in melee range of the bot stays ahead of a healthy enemy at the far end.
    inline float TargetScore(Enemy const& enemy)
    {
        float score = enemy.distance + 5.0f;
        score *= 0.5f + 0.5f * std::clamp(enemy.healthPct, 0.0f, 100.0f) / 100.0f;
        if (enemy.carrier)
            score *= 0.33f;
        if (enemy.healer)
            score *= 0.7f;
        if (enemy.playerTarget)
            score *= 0.6f;
        if (enemy.current)
            score *= 0.6f; // no switching back and forth
        if (enemy.attacksBot)
            score *= 0.8f;
        score *= 1.0f - 0.08f * float(std::min(enemy.attackers, 4u));
        if (enemy.immune)
            score *= 6.0f;
        return score;
    }

    struct Held
    {
        uint32_t heldMs = 0;      // how long the bot has been unable to act
        uint32_t remainingMs = 0;
        float healthPct = 100.0f;
        bool healer = false;
        bool carrier = false;
        bool attacked = false;
    };

    // A person needs a moment to notice, and keeps the trinket for when it matters.
    inline bool WorthTrinket(Held const& held)
    {
        if (held.heldMs < 700 || held.remainingMs < 2000)
            return false;
        if (held.carrier || held.healthPct < 50.0f)
            return true;
        return held.attacked && (held.healer || held.healthPct < 75.0f);
    }

    // The short class cooldowns (Berserker Rage, Blink) go sooner.
    inline bool WorthClassBreak(Held const& held)
    {
        return held.heldMs >= 700 && held.remainingMs >= 1500;
    }

    // Whether this bot is quick enough for this cast: the same answer for the whole cast, a
    // new one for the next. Without it a team of bots stops every single spell of a caster.
    inline bool Reacts(uint64_t bot, uint64_t caster, uint32_t spell, uint32_t window, unsigned chancePct)
    {
        uint64_t h = bot * 0x9E3779B97F4A7C15ull ^ caster * 0xC2B2AE3D27D4EB4Full
            ^ (uint64_t(spell) << 32 | window) * 0x165667B19E3779F9ull;
        h ^= h >> 33;
        h *= 0xFF51AFD7ED558CCDull;
        h ^= h >> 33;
        return h % 100 < chancePct;
    }
}

#endif
