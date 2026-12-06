/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - Mists of Pandaria dungeon and raid fights.
*
* Which adds to kill first in each MoP dungeon and raid fight, and what to do when
* the target turns immune. The fights follow LoA-Pandaria-Playerbots' MoP dungeon
* and raid strategies (GPL v2); every creature entry was checked against our world
* database. Ground effects and frontal casts are dodged by PlayerbotAI::TryAvoidAoe.
*/

#ifndef _SF_BOT_ENCOUNTERS_H
#define _SF_BOT_ENCOUNTERS_H

#include "Define.h"

class Player;
class Unit;

namespace BotEncounters
{
    // The unit this bot should attack in the current fight instead of its normal
    // pick, or nullptr. Only inside dungeons and raids, and only in combat.
    Unit* PickTarget(Player* bot, bool tank, bool healer);

    // Immune to physical damage and to magic (a bubble or a phase shield): hitting
    // it does nothing.
    bool IsDamageImmune(Unit const* unit);
}

#endif // _SF_BOT_ENCOUNTERS_H
