/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - guilds.
*
* Bots accept a guild invitation the way a client does (CMSG_GUILD_ACCEPT). Random
* bots also form guilds of their own: one without a guild joins a bot guild of its
* faction with room, or founds one while its faction has fewer than
* Playerbots.RandomBotGuilds.Count.
*
* A share of the random bots (Playerbots.RandomBotGuilds.FreePct) stays out of bot
* guilds, so a player can recruit them or have them sign a guild charter: the core
* offers a charter only to characters without a guild. A bot signs the charter it is
* offered (SMSG_PETITION_SHOW_SIGNATURES), as a client does by clicking Sign.
*
* World thread only (PlayerbotMgr::Update): guilds are global data. ObservePacket is
* the exception, it may run on a map thread.
*/

#ifndef _SF_BOT_GUILDS_H
#define _SF_BOT_GUILDS_H

#include "Define.h"

class WorldPacket;

namespace BotGuilds
{
    void LoadConfig();
    void Update(uint32 diff);
    // Every packet the server sends a bot: queues guild invitations and charters.
    void ObservePacket(uint64 botGuid, WorldPacket const& packet);
}

#endif // _SF_BOT_GUILDS_H
