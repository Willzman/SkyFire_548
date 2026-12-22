/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - what a bot does against players on top of its rotation:
* interrupts, crowd control, stuns, slows, getting away and breaking free.
*/

#ifndef _SF_BOT_ROTATION_PVP_H
#define _SF_BOT_ROTATION_PVP_H

#include "Define.h"
#include <atomic>

class Player;
class Unit;

namespace BotRotation
{
    // Since the server started, for `.playerbots bg status`.
    struct PvpCounters
    {
        std::atomic<uint32> interrupts{ 0 }, freed{ 0 }, escapes{ 0 }, stuns{ 0 }, slows{ 0 }, controls{ 0 },
            classBreaks{ 0 }, trinkets{ 0 };
    };
    PvpCounters const& GetPvpCounters();

    bool InPvpMatch(Unit const* unit);          // on a battleground or arena map
    bool IsHealerSpec(Player const* player);
    bool CarriesFlag(Unit const* unit);         // Warsong Gulch, Twin Peaks, Eye of the Storm
    // Ends the hold on the unit (Divine Shield, Ice Block, Vanish drop a flag).
    bool DropsFlag(uint32 spellId);
    // Asleep in a way damage ends (Polymorph, Sap, Freezing Trap...).
    bool IsSleeping(Unit const* unit);

    // Stunned, feared or confused: true, and the bot can do nothing else this tick.
    // Uses a class cooldown, racial or the PvP trinket when it is worth it.
    bool HandleLossOfControl(Player* bot, uint32 heldMs);

    // Interrupt, free an ally, get away, crowd control, stun, slow. `target` may be null (a healer).
    bool TryPvpActions(Player* bot, Player* target);

    // Running with the flag: speed, freedom and shields that do not stop the bot.
    bool TryCarrierActions(Player* bot);
}

#endif
