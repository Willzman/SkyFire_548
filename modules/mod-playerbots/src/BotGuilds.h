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
* World thread only (PlayerbotMgr::Update): guilds are global data.
*/

#ifndef _SF_BOT_GUILDS_H
#define _SF_BOT_GUILDS_H

#include "Define.h"

namespace BotGuilds
{
    void LoadConfig();
    void Update(uint32 diff);
}

#endif // _SF_BOT_GUILDS_H
