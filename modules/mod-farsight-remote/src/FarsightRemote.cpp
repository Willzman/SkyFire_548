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
#include "Config.h"
#include "Creature.h"
#include "HMAC.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Opcodes.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "WorldPacket.h"
#include "WorldSession.h"
#include "WorldSocket.h"

#include <algorithm>
#include <array>
#include <cctype>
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
    };

    std::string Upper(std::string s)
    {
        std::transform(s.begin(), s.end(), s.begin(), [](unsigned char c) { return char(std::toupper(c)); });
        return s;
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
            std::stringstream ss(sConfigMgr->GetStringDefault("FarsightRemote.BotAccountPrefixes", "RNDBOT,AHBOT"));
            for (std::string item; std::getline(ss, item, ',');)
            {
                item.erase(std::remove_if(item.begin(), item.end(), [](unsigned char c) { return std::isspace(c); }), item.end());
                if (!item.empty())
                    cfg.botPrefixes.push_back(Upper(item));
            }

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
            SF_LOG_INFO("modules", "[mod-farsight-remote] %s (auctioneers: Alliance %u, Horde %u).",
                cfg.enable ? "On" : "Off", cfg.allianceAuctioneer, cfg.hordeAuctioneer);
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

void AddSC_mod_farsight_remote()
{
    new FarsightRemoteWorldScript();
    new FarsightRemoteServerScript();
}
