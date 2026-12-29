/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight-remote: lets Farsight remote sessions use the Auction House and collect auction house
* mail without standing at an auctioneer or a mailbox (https://github.com/Willzman/Farsight).
*
* A session is a remote session only when all of these hold:
*   - the connection comes from FarsightRemote.AllowedAddress (127.0.0.1: Farsight's headless client
*     runs on the server itself);
*   - CMSG_AUTH_SESSION carries HMAC-SHA1(FarsightRemote.Secret, auth digest || account name) in the
*     20 bytes the core reads and ignores (two uint32 at the start, the uint64 and uint32 in the
*     middle). The auth digest is bound to this connection's server seed and session key, so it cannot
*     be replayed on another connection, and a normal game client cannot make it without the secret;
*   - the account is a player account (no GM level) and not a bot account.
*
* The module never moves or teleports the character and never writes to a database itself: the core's
* own AH and mail handlers do the work, through ServerScript::OnRemoteAuctioneer / OnRemoteMailbox.
*/

#include "AccountMgr.h"
#include "Chat.h"
#include "Config.h"
#include "Creature.h"
#include "HMAC.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Opcodes.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "TemporarySummon.h"
#include "WorldPacket.h"
#include "WorldSession.h"
#include "WorldSocket.h"

#include <algorithm>
#include <array>
#include <cctype>
#include <cmath>
#include <mutex>
#include <sstream>
#include <unordered_map>
#include <vector>

namespace
{
    struct RemoteConfig
    {
        bool enable = false;
        std::string secret;
        std::string allowedAddress = "127.0.0.1";
        uint32 allianceAuctioneer = 0;
        uint32 hordeAuctioneer = 0;
        std::vector<std::string> botPrefixes;
        bool testCommands = false;                       // .fstest (Development only)
        std::vector<std::string> testAccounts;
    };

    std::string Upper(std::string s)
    {
        std::transform(s.begin(), s.end(), s.begin(), [](unsigned char c) { return char(std::toupper(c)); });
        return s;
    }

    std::vector<std::string> UpperList(std::string const& list)
    {
        std::vector<std::string> out;
        std::stringstream ss(list);
        for (std::string item; std::getline(ss, item, ',');)
        {
            item.erase(std::remove_if(item.begin(), item.end(), [](unsigned char c) { return std::isspace(c); }), item.end());
            if (!item.empty())
                out.push_back(Upper(item));
        }
        return out;
    }

    std::string ResolveConfigPath()
    {
        std::string mainConfig = sConfigMgr->GetFilename();
        std::string::size_type slash = mainConfig.find_last_of("/\\");
        return (slash != std::string::npos ? mainConfig.substr(0, slash + 1) : "") + "farsight_remote.conf";
    }

    class RemoteState
    {
    public:
        static RemoteState& Instance()
        {
            static RemoteState state;
            return state;
        }

        void Load()
        {
            std::string const path = ResolveConfigPath();
            if (!sConfigMgr->LoadMore(path.c_str()))
                SF_LOG_INFO("modules", "[mod-farsight-remote] %s not found; module off.", path.c_str());

            RemoteConfig cfg;
            cfg.enable = sConfigMgr->GetBoolDefault("FarsightRemote.Enable", false);
            cfg.secret = sConfigMgr->GetStringDefault("FarsightRemote.Secret", "");
            cfg.allowedAddress = sConfigMgr->GetStringDefault("FarsightRemote.AllowedAddress", "127.0.0.1");
            cfg.allianceAuctioneer = uint32(sConfigMgr->GetIntDefault("FarsightRemote.AuctioneerAlliance", 31018));
            cfg.hordeAuctioneer = uint32(sConfigMgr->GetIntDefault("FarsightRemote.AuctioneerHorde", 162041));
            cfg.botPrefixes = UpperList(sConfigMgr->GetStringDefault("FarsightRemote.BotAccountPrefixes", "RNDBOT,AHBOT"));
            cfg.testCommands = sConfigMgr->GetBoolDefault("FarsightRemote.TestCommands.Enable", false);
            cfg.testAccounts = UpperList(sConfigMgr->GetStringDefault("FarsightRemote.TestCommands.Accounts",
                "FARSIGHT,FARSIGHT2,FARSIGHT3"));

            if (cfg.enable)
            {
                if (cfg.secret.size() < 32)
                {
                    SF_LOG_ERROR("modules", "[mod-farsight-remote] FarsightRemote.Secret must be at least 32 characters; module off.");
                    cfg.enable = false;
                }
                if (cfg.allowedAddress != "127.0.0.1" && cfg.allowedAddress != "::1")
                {
                    SF_LOG_ERROR("modules", "[mod-farsight-remote] FarsightRemote.AllowedAddress must be a loopback address; module off.");
                    cfg.enable = false;
                }
                for (uint32 spawn : { cfg.allianceAuctioneer, cfg.hordeAuctioneer })
                {
                    CreatureData const* data = sObjectMgr->GetCreatureData(spawn);
                    CreatureTemplate const* info = data ? sObjectMgr->GetCreatureTemplate(data->id) : nullptr;
                    if (spawn && (!info || !(info->npcflag & UNIT_NPC_FLAG_AUCTIONEER)))
                        SF_LOG_ERROR("modules", "[mod-farsight-remote] Creature spawn %u is not an auctioneer; that faction gets no remote Auction House.", spawn);
                }
            }

            std::lock_guard<std::mutex> lock(_mutex);
            _cfg = cfg;
            if (!cfg.enable)
                _flagged.clear();
            SF_LOG_INFO("modules", "[mod-farsight-remote] %s (auctioneers: Alliance %u, Horde %u); test commands %s.",
                cfg.enable ? "On" : "Off", cfg.allianceAuctioneer, cfg.hordeAuctioneer, cfg.testCommands ? "on" : "off");
        }

        // The player typing a .fstest command, if it may use one: test commands on, and the player's own
        // account is one of Farsight's test accounts. Otherwise nullptr, with the reason sent to the handler.
        Player* TestPlayer(ChatHandler* handler)
        {
            RemoteConfig cfg;
            {
                std::lock_guard<std::mutex> lock(_mutex);
                cfg = _cfg;
            }
            WorldSession* session = handler->GetSession();
            Player* player = session ? session->GetPlayer() : nullptr;
            std::string account;
            if (!cfg.testCommands)
                handler->SendSysMessage("fstest: test commands are off on this realm (FarsightRemote.TestCommands.Enable).");
            else if (!player || !AccountMgr::GetName(session->GetAccountId(), account)
                || std::find(cfg.testAccounts.begin(), cfg.testAccounts.end(), Upper(account)) == cfg.testAccounts.end())
                handler->SendSysMessage("fstest: only Farsight's test characters may use this, on themselves.");
            else
                return player;
            handler->SetSentErrorMessage(true);
            return nullptr;
        }

        // CMSG_AUTH_SESSION, read in the same order as WorldSocket::HandleAuthSession.
        void OnAuthSession(WorldSocket* socket, WorldPacket& packet)
        {
            RemoteConfig cfg;
            {
                std::lock_guard<std::mutex> lock(_mutex);
                cfg = _cfg;
            }
            if (!cfg.enable || socket->GetRemoteAddress() != cfg.allowedAddress)
                return;

            std::array<uint8, 20> mac = { };
            std::array<uint8, 20> digest = { };
            std::array<uint8, 4> clientSeed = { };
            std::string account;
            try
            {
                packet.read(mac.data(), 8);
                packet >> digest[18] >> digest[14] >> digest[3] >> digest[4] >> digest[0];
                packet.read_skip<uint32>();                      // virtual realm id
                packet >> digest[11];
                packet.read(clientSeed.data(), 4);
                packet >> digest[19];
                packet.read_skip<uint8>();
                packet.read_skip<uint8>();
                packet >> digest[2] >> digest[9] >> digest[12];
                packet.read(mac.data() + 8, 12);
                packet >> digest[16] >> digest[5] >> digest[6] >> digest[8];
                packet.read_skip<uint16>();                      // build
                packet >> digest[17] >> digest[7] >> digest[13] >> digest[15] >> digest[1] >> digest[10];
                uint32 addonSize;
                packet >> addonSize;
                if (addonSize > packet.size() - packet.rpos())
                    return;
                packet.read_skip(addonSize);
                packet.ReadBit();
                uint32 nameLength = packet.ReadBits(11);
                account = Upper(packet.ReadString(nameLength));
            }
            catch (ByteBufferException const&)
            {
                return;
            }

            SkyFire::Crypto::HMAC_SHA1 hmac(cfg.secret);
            hmac.UpdateData(digest);
            hmac.UpdateData(account);
            hmac.Finalize();
            std::array<uint8, 20> const& expected = hmac.GetDigest();
            uint8 diff = 0;
            for (size_t i = 0; i < expected.size(); ++i)
                diff |= uint8(expected[i] ^ mac[i]);
            if (diff)
                return;                                          // an ordinary login

            for (std::string const& prefix : cfg.botPrefixes)
                if (account.compare(0, prefix.size(), prefix) == 0)
                    return;

            uint32 accountId = AccountMgr::GetId(account);
            if (!accountId)
                return;

            std::lock_guard<std::mutex> lock(_mutex);
            _flagged[accountId] = socket;
            SF_LOG_INFO("modules", "[mod-farsight-remote] Remote session for account %u (%s) from %s.",
                accountId, account.c_str(), socket->GetRemoteAddress().c_str());
        }

        void OnSocketClose(WorldSocket* socket)
        {
            std::lock_guard<std::mutex> lock(_mutex);
            for (auto itr = _flagged.begin(); itr != _flagged.end();)
                itr = itr->second == socket ? _flagged.erase(itr) : std::next(itr);
        }

        // The player this session may act for remotely, or nullptr.
        Player* RemotePlayer(WorldSession* session, uint32* auctioneer = nullptr)
        {
            RemoteConfig cfg;
            {
                std::lock_guard<std::mutex> lock(_mutex);
                if (!_cfg.enable || !_flagged.count(session->GetAccountId()))
                    return nullptr;
                cfg = _cfg;
            }
            if (session->GetRemoteAddress() != cfg.allowedAddress || session->IsBot()
                || session->GetSecurity() != AccountTypes::SEC_PLAYER)
                return nullptr;

            Player* player = session->GetPlayer();
            if (!player || !player->IsInWorld() || !player->IsAlive() || player->IsInCombat())
                return nullptr;

            if (auctioneer)
                *auctioneer = player->GetTeam() == ALLIANCE ? cfg.allianceAuctioneer
                    : (player->GetTeam() == HORDE ? cfg.hordeAuctioneer : 0);
            return player;
        }

    private:
        std::mutex _mutex;
        RemoteConfig _cfg;
        std::unordered_map<uint32, WorldSocket*> _flagged;   // account id -> the socket that proved the secret
    };

    class FarsightRemoteWorldScript : public WorldScript
    {
    public:
        FarsightRemoteWorldScript() : WorldScript("mod_farsight_remote_world") { }

        void OnConfigLoad(bool /*reload*/) override
        {
            RemoteState::Instance().Load();
        }
    };

    class FarsightRemoteServerScript : public ServerScript
    {
    public:
        FarsightRemoteServerScript() : ServerScript("mod_farsight_remote_server") { }

        void OnPacketReceive(WorldSocket* socket, WorldPacket& packet) override
        {
            if (packet.GetOpcode() == CMSG_AUTH_SESSION)
                RemoteState::Instance().OnAuthSession(socket, packet);
        }

        void OnSocketClose(WorldSocket* socket, bool /*wasNew*/) override
        {
            RemoteState::Instance().OnSocketClose(socket);
        }

        bool OnRemoteAuctioneer(WorldSession* session, uint32& auctioneerSpawnId) override
        {
            uint32 spawn = 0;
            if (!RemoteState::Instance().RemotePlayer(session, &spawn) || !spawn)
                return false;
            auctioneerSpawnId = spawn;
            return true;
        }

        bool OnRemoteMailbox(WorldSession* session) override
        {
            return RemoteState::Instance().RemotePlayer(session) != nullptr;
        }
    };
}

namespace
{
    struct PowerName { char const* name; Powers power; };
    PowerName const PowerNames[] =
    {
        { "mana", POWER_MANA }, { "rage", POWER_RAGE }, { "focus", POWER_FOCUS }, { "energy", POWER_ENERGY },
        { "runicpower", POWER_RUNIC_POWER }, { "soulshards", POWER_SOUL_SHARDS }, { "eclipse", POWER_ECLIPSE },
        { "holypower", POWER_HOLY_POWER }, { "chi", POWER_CHI }, { "shadoworbs", POWER_SHADOW_ORBS },
        { "embers", POWER_BURNING_EMBERS }, { "demonicfury", POWER_DEMONIC_FURY }, { "arcanecharges", POWER_ARCANE_CHARGES },
    };

    // Development-only helpers for Farsight's test characters (the spell audit): .cheat power skips taking
    // a spell's cost, but Spell::CheckPower still wants the resource there, and finishers want combo points.
    class FarsightTestCommandScript : public CommandScript
    {
    public:
        FarsightTestCommandScript() : CommandScript("mod_farsight_test_commands") { }

        std::vector<ChatCommand> GetCommands() const override
        {
            static std::vector<ChatCommand> fstest =
            {
                { "power", rbac::RBAC_PERM_COMMAND_GM, false, &HandlePower, "", },
                { "combo", rbac::RBAC_PERM_COMMAND_GM, false, &HandleCombo, "", },
                { "dummy", rbac::RBAC_PERM_COMMAND_GM, false, &HandleDummy, "", },
                { "health", rbac::RBAC_PERM_COMMAND_GM, false, &HandleHealth, "", },
            };
            static std::vector<ChatCommand> table =
            {
                { "fstest", rbac::RBAC_PERM_COMMAND_GM, false, nullptr, "", fstest },
            };
            return table;
        }

        // .fstest power [all|<name>] [amount]: the character's power set to amount (raw value: rage and
        // runic power count tenths), or to its maximum when no amount is given. "all" (the default) fills
        // every power the character has. .fstest power show reports them without changing anything.
        static bool HandlePower(ChatHandler* handler, char const* args)
        {
            Player* player = RemoteState::Instance().TestPlayer(handler);
            if (!player)
                return false;
            std::stringstream ss(args ? args : "");
            std::string which = "all";
            ss >> which;
            which = Upper(which);
            bool const show = which == "SHOW";               // report only: the spell audit reads a spell's cost
            if (show)
                which = "ALL";
            int32 amount = -1;
            if (!(ss >> amount))
                amount = -1;

            std::ostringstream out;
            out << "fstest power:";
            bool any = false;
            for (PowerName const& p : PowerNames)
            {
                if (which != "ALL" && Upper(p.name) != which)
                    continue;
                if (player->GetPowerIndex(p.power) == MAX_POWERS)
                {
                    if (which != "ALL")
                    {
                        handler->PSendSysMessage("fstest: %s has no %s.", player->GetName().c_str(), p.name);
                        handler->SetSentErrorMessage(true);
                        return false;
                    }
                    continue;
                }
                int32 max = player->GetMaxPower(p.power);
                int32 value = amount < 0 ? max : std::min(amount, max);
                if ((p.power == POWER_ECLIPSE && amount < 0) || show)
                    value = player->GetPower(p.power);           // eclipse runs -100..100: leave it unless asked
                if (!show)
                    player->SetPower(p.power, value);
                out << " " << p.name << "=" << player->GetPower(p.power) << "/" << max;
                any = true;
            }
            if (!any)
            {
                handler->PSendSysMessage("fstest: unknown power '%s' (all, mana, rage, focus, energy, runicpower, "
                    "soulshards, eclipse, holypower, chi, shadoworbs, embers, demonicfury, arcanecharges).", which.c_str());
                handler->SetSentErrorMessage(true);
                return false;
            }
            handler->SendSysMessage(out.str().c_str());
            return true;
        }

        // .fstest combo [count]: count (default 5) combo points on the selected creature.
        static bool HandleCombo(ChatHandler* handler, char const* args)
        {
            Player* player = RemoteState::Instance().TestPlayer(handler);
            if (!player)
                return false;
            int32 count = (args && *args) ? atoi(args) : 5;
            Unit* target = player->GetSelectedUnit();
            if (!target || target == player || count < 0 || count > 5)
            {
                handler->SendSysMessage("fstest: select a creature first; count 0-5.");
                handler->SetSentErrorMessage(true);
                return false;
            }
            if (player->GetComboTarget() == target->GetGUID())
                player->AddComboPoints(target, int8(count - player->GetComboPoints()));
            else if (count)
                player->AddComboPoints(target, int8(count));
            handler->PSendSysMessage("fstest combo: %u on %s.", uint32(player->GetComboPoints()), target->GetName().c_str());
            return true;
        }

        // .fstest dummy <enemy|friend> [count] [health %]: summon count (1-5) training dummies (46647: rooted,
        // they never die) for 3 minutes, in a ring 3 yards around the selected creature (or 5 yards in front of
        // the character). friend: on the character's faction, so heals can target it. Each gets 1,000,000 max
        // health at the given percent (default 100; 15 for "below 20%" spells). Prints their guids.
        static bool HandleDummy(ChatHandler* handler, char const* args)
        {
            Player* player = RemoteState::Instance().TestPlayer(handler);
            if (!player)
                return false;
            std::stringstream ss(args ? args : "");
            std::string kind, a1, a2;
            ss >> kind >> a1 >> a2;
            int32 const count = a1.empty() ? 1 : atoi(a1.c_str());
            int32 const pct = a2.empty() ? 100 : atoi(a2.c_str());
            if ((kind != "enemy" && kind != "friend") || count < 1 || count > 5 || pct < 1 || pct > 100)
            {
                handler->SendSysMessage("fstest: .fstest dummy <enemy|friend> [count 1-5] [health % 1-100]");
                handler->SetSentErrorMessage(true);
                return false;
            }
            Unit* center = player->GetSelectedUnit();
            if (!center || center == player)
                center = nullptr;
            float cx, cy, cz;
            if (center)
                center->GetPosition(cx, cy, cz);
            else
                player->GetClosePoint(cx, cy, cz, player->GetObjectSize(), 5.0f);
            std::ostringstream out;
            out << "fstest dummy:";
            for (int32 i = 0; i < count; ++i)
            {
                float const angle = float(i) * 2.0f * float(M_PI) / float(count);
                float x = center ? cx + 3.0f * std::cos(angle) : cx;
                float y = center ? cy + 3.0f * std::sin(angle) : cy;
                float z = cz;
                if (!center && i)
                {
                    x += 2.0f * std::cos(angle);
                    y += 2.0f * std::sin(angle);
                }
                player->UpdateGroundPositionZ(x, y, z);
                TempSummon* d = player->SummonCreature(46647, x, y, z, player->GetAngle(x, y) + float(M_PI),
                                                       TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 180000);
                if (!d)
                    continue;
                if (kind == "friend")
                {
                    // the player's faction, and PvP rules as a player's pet has: a player may only assist a
                    // creature under PvP rules or with CREATURE_TYPEFLAGS_PARTY_MEMBER/AID_PLAYERS
                    // (Unit::_IsValidAssistTarget), which the training dummy doesn't have
                    d->setFaction(player->getFaction());
                    d->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_PVP_ATTACKABLE);
                }
                d->SetMaxHealth(1000000);
                d->SetHealth(uint32(1000000 * pct / 100));
                out << " " << d->GetGUID();
            }
            handler->SendSysMessage(out.str().c_str());
            return true;
        }

        // .fstest health <percent>: the selected creature's health set to percent of its maximum (a maximum under
        // 1,000 is raised to 1,000,000 first: the training dummies have 2). For "target below 20%" spells.
        static bool HandleHealth(ChatHandler* handler, char const* args)
        {
            Player* player = RemoteState::Instance().TestPlayer(handler);
            if (!player)
                return false;
            int32 const pct = (args && *args) ? atoi(args) : 0;
            Creature* target = player->GetSelectedUnit() ? player->GetSelectedUnit()->ToCreature() : nullptr;
            if (!target || pct < 1 || pct > 100)
            {
                handler->SendSysMessage("fstest: select a creature first; percent 1-100.");
                handler->SetSentErrorMessage(true);
                return false;
            }
            if (target->GetMaxHealth() < 1000)
                target->SetMaxHealth(1000000);
            target->SetHealth(uint32(uint64(target->GetMaxHealth()) * pct / 100));
            handler->PSendSysMessage("fstest health: %s at %u of %u.", target->GetName().c_str(), target->GetHealth(),
                                     target->GetMaxHealth());
            return true;
        }
    };
}

void AddSC_mod_farsight_remote()
{
    new FarsightRemoteWorldScript();
    new FarsightRemoteServerScript();
    new FarsightTestCommandScript();
}
