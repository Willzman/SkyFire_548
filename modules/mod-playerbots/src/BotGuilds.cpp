/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - guilds. Idea from AzerothCore / LoA-Pandaria-Playerbots'
* PlayerbotGuildMgr and GuildAcceptAction (GPL v2); written for this module.
*/

#include "BotGuilds.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Guild.h"
#include "GuildMgr.h"
#include "Log.h"
#include "Player.h"
#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#include "WorldPacket.h"
#include "WorldSession.h"

#include <map>
#include <vector>

namespace
{
    constexpr uint32 BOT_GUILD_INTERVAL = 60 * IN_MILLISECONDS;
    // Bots that join or found a guild per pass, so a big pool spreads over minutes.
    constexpr uint32 BOT_GUILD_PER_PASS = 5;

    uint32 sCount = 3;     // bot guilds per faction
    uint32 sSize = 25;     // members a bot guild takes
    uint32 sMinLevel = 10;
    uint32 sTimer = 0;
    bool sLoaded = false;
    // Guild id -> team, for guilds whose leader is a random bot.
    std::map<uint32, uint32> sBotGuilds;

    char const* const kFirst[] = { "Iron", "Silver", "Crimson", "Jade", "Ember", "Storm", "Shadow", "Golden",
        "Azure", "Wild", "Granite", "Dawn", "Dusk", "Thunder", "Frost", "Ashen" };
    char const* const kSecond[] = { "Vanguard", "Wardens", "Lanterns", "Covenant", "Order", "Brigade", "Circle",
        "Company", "Legion", "Pact", "Watch", "Banner", "Kinship", "Wayfarers", "Oath", "Fellowship" };

    void LoadBotGuilds()
    {
        sBotGuilds.clear();
        QueryResult result = CharacterDatabase.Query(
            "SELECT g.guildid, g.leaderguid, c.race FROM guild g JOIN characters c ON c.guid = g.leaderguid");
        if (result)
        {
            do
            {
                Field* f = result->Fetch();
                uint32 const guildId = f[0].GetUInt32();
                uint64 const leader = MAKE_NEW_GUID(f[1].GetUInt32(), 0, HIGHGUID_PLAYER);
                if (sPlayerbotMgr->IsRandomBot(leader) && sGuildMgr->GetGuildById(guildId))
                    sBotGuilds[guildId] = Player::TeamForRace(f[2].GetUInt8());
            } while (result->NextRow());
        }
        sLoaded = true;
        SF_LOG_INFO("modules", "[mod-playerbots] %u random-bot guild(s) loaded.", uint32(sBotGuilds.size()));
    }

    bool Found(Player* bot)
    {
        for (uint32 attempt = 0; attempt < 20; ++attempt)
        {
            std::string const name = std::string(kFirst[urand(0, 15)]) + " " + kSecond[urand(0, 15)];
            if (sGuildMgr->GetGuildByName(name))
                continue;
            Guild* guild = new Guild();
            if (!guild->Create(bot, name))
            {
                delete guild;
                return false;
            }
            sGuildMgr->AddGuild(guild);
            sBotGuilds[guild->GetId()] = bot->GetTeam();
            SF_LOG_INFO("modules", "[mod-playerbots] %s founded the guild <%s>.", bot->GetName().c_str(), name.c_str());
            return true;
        }
        return false;
    }

    // Join a bot guild of the bot's faction with room, or found one; false when neither.
    bool Assign(Player* bot)
    {
        uint32 const team = bot->GetTeam();
        uint32 factionGuilds = 0;
        std::vector<Guild*> open;
        for (auto itr = sBotGuilds.begin(); itr != sBotGuilds.end();)
        {
            Guild* guild = sGuildMgr->GetGuildById(itr->first);
            if (!guild)
            {
                itr = sBotGuilds.erase(itr);
                continue;
            }
            if (itr->second == team)
            {
                ++factionGuilds;
                if (guild->GetMembersCount() < sSize)
                    open.push_back(guild);
            }
            ++itr;
        }
        if (!open.empty())
        {
            Guild* guild = open[urand(0, uint32(open.size()) - 1)];
            if (guild->AddMember(bot->GetGUID()))
            {
                SF_LOG_DEBUG("modules", "[mod-playerbots] %s joined <%s>.", bot->GetName().c_str(), guild->GetName().c_str());
                return true;
            }
            return false;
        }
        return factionGuilds < sCount && Found(bot);
    }
}

void BotGuilds::LoadConfig()
{
    sCount = sConfigMgr->GetIntDefault("Playerbots.RandomBotGuilds.Count", 3);
    sSize = std::max(2, sConfigMgr->GetIntDefault("Playerbots.RandomBotGuilds.Size", 25));
    sMinLevel = sConfigMgr->GetIntDefault("Playerbots.RandomBotGuilds.MinLevel", 10);
}

void BotGuilds::Update(uint32 diff)
{
    sTimer += diff;
    if (sTimer < BOT_GUILD_INTERVAL)
        return;
    sTimer = 0;

    std::vector<uint64> guids;
    sPlayerbotMgr->GetBotGuids(guids);
    if (guids.empty())
        return;

    uint32 assigned = 0;
    for (uint64 guid : guids)
    {
        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
        Player* bot = ai ? ai->GetBot() : nullptr;
        if (!bot || !bot->IsInWorld() || bot->GetGuildId())
            continue;

        // A guild invitation from a player: accept it as the client would.
        if (bot->GetGuildIdInvited())
        {
            WorldPacket data(CMSG_GUILD_ACCEPT);
            bot->GetSession()->HandleGuildAcceptOpcode(data);
            if (bot->GetGuildId())
                continue;
        }

        if (!sCount || assigned >= BOT_GUILD_PER_PASS || !sPlayerbotMgr->IsRandomBot(guid)
            || sPlayerbotMgr->IsTestBot(guid) || bot->getLevel() < sMinLevel)
            continue;
        if (!sLoaded)
            LoadBotGuilds();
        if (Assign(bot))
            ++assigned;
    }
}
