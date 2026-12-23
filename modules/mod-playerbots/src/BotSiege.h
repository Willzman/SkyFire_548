/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - siege weapons in battlegrounds (Strand of the Ancients, Isle of Conquest).
*/

#ifndef _SF_BOT_SIEGE_H
#define _SF_BOT_SIEGE_H

#include "Define.h"

class Creature;
class Player;
class WorldObject;

namespace BotSiege
{
    // Place among the bots of the team: the jobs are for bots, players do as they like.
    uint32 BotSlot(Player const* bot);

    // The driver's seat is free and the bot's side may use it.
    bool CanBoard(Player* bot, Creature* vehicle);

    // A shot or a ram, as the driver's client sends it. A minimum range of the spell itself is the caller's.
    bool SiegeCast(Creature* vehicle, uint32 spellId, WorldObject* target, float minRange, float maxRange);
}

#endif // _SF_BOT_SIEGE_H
