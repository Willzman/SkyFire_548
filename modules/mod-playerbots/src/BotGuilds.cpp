/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - guilds. Idea from AzerothCore / LoA-Pandaria-Playerbots'
* PlayerbotGuildMgr and GuildAcceptAction (GPL v2); written for this module.
*/

#include "BotGuilds.h"
#include "BotGuildPackets.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Guild.h"
#include "GuildMgr.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Opcodes.h"
#include "Player.h"
#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#include "WorldPacket.h"
#include "WorldSession.h"

#include <algorithm>
#include <deque>
#include <map>
#include <mutex>
#include <vector>

namespace
{
    constexpr uint32 BOT_GUILD_INTERVAL = 60 * IN_MILLISECONDS;
    // Bots that join or found a guild per pass, so a big pool spreads over minutes.
    constexpr uint32 BOT_GUILD_PER_PASS = 5;

    uint32 sCount = 3;     // bot guilds per faction
    uint32 sSize = 25;     // members a bot guild takes
    uint32 sMinLevel = 10;
    uint32 sFreePct = 40;  // random bots that stay out of bot guilds
    bool sSignCharters = true;
    uint32 sTimer = 0;
    bool sLoaded = false;
    // Guild id -> team, for guilds whose leader is a random bot.
    std::map<uint32, uint32> sBotGuilds;

    // Offers seen by ObservePacket, answered on the world thread.
    struct Offer
    {
        uint64 bot = 0;
        uint64 petition = 0; // 0: a guild invitation
        uint64 owner = 0;
    };
    constexpr size_t MAX_OFFERS = 256;
    constexpr uint32 OFFERS_PER_TICK = 8;
    std::mutex sOffersLock;
    std::deque<Offer> sOffers;

    // The same bots every time, spread over the pool.
    bool StaysFree(Player const* bot)
    {
        return ((bot->GetGUIDLow() * 2654435761u) >> 16) % 100 < sFreePct;
    }

    // The signers join when the charter is turned in, unless they have a guild by then.
    bool HasSignedCharter(Player const* bot)
    {
        return CharacterDatabase.PQuery("SELECT 1 FROM petition_sign WHERE playerguid = %u LIMIT 1",
            bot->GetGUIDLow()) != nullptr;
    }

    Player* FindBot(uint64 guid)
    {
        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
        Player* bot = ai && !ai->IsClientControlled() ? ai->GetBot() : nullptr;
        return bot && bot->IsInWorld() ? bot : nullptr;
    }

    void AcceptInvitation(Player* bot)
    {
        WorldPacket data(CMSG_GUILD_ACCEPT);
        bot->GetSession()->HandleGuildAcceptOpcode(data);
    }

    void SignCharter(Player* bot, Offer const& offer)
    {
        Player* owner = ObjectAccessor::FindPlayer(offer.owner);
        if (!sSignCharters || !owner || !owner->GetSession() || owner->GetSession()->IsBot())
            return;
        // A player's own character signs only for its owner or a GM.
        if (sPlayerbotMgr->IsAltBot(bot) && owner->GetSession()->GetAccountId() != bot->GetSession()->GetAccountId()
            && owner->GetSession()->GetSecurity() < AccountTypes::SEC_GAMEMASTER)
            return;
        WorldPacket data(CMSG_PETITION_SIGN);
        BotGuildPackets::WriteSignature(data, offer.petition);
        bot->GetSession()->HandlePetitionSignOpcode(data);
        SF_LOG_INFO("modules", "[mod-playerbots] %s answered the guild charter of %s.", bot->GetName().c_str(),
            owner->GetName().c_str());
    }

    void AnswerOffers()
    {
        for (uint32 n = 0; n < OFFERS_PER_TICK; ++n)
        {
            Offer offer;
            {
                std::lock_guard<std::mutex> guard(sOffersLock);
                if (sOffers.empty())
                    return;
                offer = sOffers.front();
                sOffers.pop_front();
            }
            Player* bot = FindBot(offer.bot);
            if (!bot || bot->GetGuildId())
                continue;
            if (offer.petition)
                SignCharter(bot, offer);
            else if (bot->GetGuildIdInvited())
                AcceptInvitation(bot);
        }
    }

    // A bot that is to stay free leaves a bot guild it joined before; never the leader.
    void LeaveBotGuild(Player* bot)
    {
        Guild* guild = sGuildMgr->GetGuildById(bot->GetGuildId());
        if (guild && sBotGuilds.count(guild->GetId()) && guild->GetLeaderGUID() != bot->GetGUID())
            guild->DeleteMember(bot->GetGUID());
    }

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
    sFreePct = uint32(std::max(0, std::min(100, sConfigMgr->GetIntDefault("Playerbots.RandomBotGuilds.FreePct", 40))));
    sSignCharters = sConfigMgr->GetBoolDefault("Playerbots.Guild.SignCharters", true);
}

void BotGuilds::ObservePacket(uint64 botGuid, WorldPacket const& packet)
{
    // May run on a map thread: no Player, guild or database access here.
    if (packet.GetOpcode() != SMSG_GUILD_INVITE && packet.GetOpcode() != SMSG_PETITION_SHOW_SIGNATURES)
        return;
    Offer offer;
    offer.bot = botGuid;
    if (packet.GetOpcode() == SMSG_PETITION_SHOW_SIGNATURES)
    {
        BotGuildPackets::Offer charter;
        if (!BotGuildPackets::ReadOffer(packet, botGuid, charter) || charter.alreadySigned)
            return;
        offer.petition = charter.petition;
        offer.owner = charter.owner;
    }
    std::lock_guard<std::mutex> guard(sOffersLock);
    for (Offer const& queued : sOffers)
        if (queued.bot == offer.bot && queued.petition == offer.petition)
            return;
    if (sOffers.size() < MAX_OFFERS)
        sOffers.push_back(offer);
}

void BotGuilds::Update(uint32 diff)
{
    AnswerOffers();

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
        if (!bot || !bot->IsInWorld())
            continue;

        bool const pool = sPlayerbotMgr->IsRandomBot(guid) && !sPlayerbotMgr->IsTestBot(guid);
        if (bot->GetGuildId())
        {
            if (pool && StaysFree(bot))
            {
                if (!sLoaded)
                    LoadBotGuilds();
                LeaveBotGuild(bot);
            }
            continue;
        }

        // A guild invitation from a player: accept it as the client would.
        if (bot->GetGuildIdInvited())
        {
            AcceptInvitation(bot);
            if (bot->GetGuildId())
                continue;
        }

        if (!sCount || assigned >= BOT_GUILD_PER_PASS || !pool || bot->getLevel() < sMinLevel
            || StaysFree(bot) || HasSignedCharter(bot))
            continue;
        if (!sLoaded)
            LoadBotGuilds();
        if (Assign(bot))
            ++assigned;
    }
}
