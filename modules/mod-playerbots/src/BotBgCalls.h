/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - what each battleground team knows: who goes to which base, the
* calls of its players, and what its bots say in the battleground chat. One state per
* match and team, shared by the bots of the team (their AI runs on the map's thread,
* a player's chat may arrive on another).
*/

#ifndef _SF_BOT_BG_CALLS_H
#define _SF_BOT_BG_CALLS_H

#include "BotBgTeam.h"
#include "Define.h"
#include <string>
#include <vector>

class Battleground;
class Player;

namespace BotBgCalls
{
    // The base the bot is to go to (an index into `bases`), or -1: a map without bases, or a
    // flag carrier. Plans for the whole team every two seconds.
    int BaseFor(Player* bot, Battleground* bg, std::vector<BotBgTeam::Base>& bases);

    // A player's line in the battleground chat. True when it was a call: the bots act on it.
    bool Hear(Player* from, std::string const& text);

    // Where a player of the team asked for help lately on a map without bases.
    bool CalledTo(Player const* bot, float& x, float& y, float& z);

    // How the bot's team plays this match.
    BotBgTeam::Style StyleOf(Player const* bot);

    // Deepwind Gorge: whether the bot is one of those after the enemy's cart.
    bool IsRaider(Player const* bot);

    // Flag maps: "they have our flag" and the like, when it changes. Called by the bots.
    void WatchFlags(Player* bot, Battleground* bg);

    // Sends the lines that are due (a person needs a moment to type).
    void Speak(Player* bot);

    // Who is at which base, for `.playerbots bg status` (* held, + being taken).
    std::string Describe(Battleground* bg);

    // Forgets matches that are over. World thread.
    void Cleanup();
}

#endif
