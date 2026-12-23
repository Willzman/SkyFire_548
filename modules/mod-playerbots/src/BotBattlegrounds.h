/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - battleground and arena queues.
*
* Bots take a battleground or arena invitation the way a client does (the
* enter-battle half of CMSG_BATTLEFIELD_PORT). With the fill settings on,
* random bots also queue next to a real player: both sides of a battleground,
* and an opposing bot team for an arena.
*
* World thread only (PlayerbotMgr::Update): the queues are not thread-safe.
*/

#ifndef _SF_BOT_BATTLEGROUNDS_H
#define _SF_BOT_BATTLEGROUNDS_H

#include "Define.h"

#include <string>
#include <vector>

class Battleground;

namespace BotBattlegrounds
{
    void Update(uint32 diff);
    // GM test (.playerbots bg): random bots of the bracket for `level` fill both sides
    // of a battleground for `minutes`, as if a real player were queued. Returns an
    // error, or an empty string. With an arena type (2, 3, 5): two teams of bots, over and over.
    std::string Force(uint32 bgTypeId, uint32 level, uint32 minutes, uint8 arenaType = 0);
    // One line per battleground bots play in (.playerbots bg status): players, score and
    // the state of the objectives.
    std::vector<std::string> Status(bool details = false);
    // A battleground the GM test command is filling: its bots stay awake with no
    // real player there.
    bool IsForcedBattleground(Battleground const* bg);
}

#endif // _SF_BOT_BATTLEGROUNDS_H
