/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - core script hooks and admin commands.
*/

#include "PlayerbotMgr.h"
#include "BotBattlegrounds.h"
#include "BotFindings.h"
#include "BotPreferredMounts.h"
#include "BotSpawnIndex.h"
#include "BotTestMgr.h"
#include "BotVendorHubs.h"
#include "Chat.h"
#include "DBCStores.h"
#include "Group.h"
#include "GroupReference.h"
#include "Log.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerbotAI.h"
#include "QuestDef.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "SharedDefines.h"
#include "Opcodes.h"
#include "WorldSession.h"

#include <algorithm>
#include <cctype>
#include <cstring>
#include <sstream>
#include <vector>

// Routes per-tick AI updates and chat orders to the PlayerbotMgr for
// bot-controlled players.
class playerbot_player_script : public PlayerScript
{
public:
    playerbot_player_script() : PlayerScript("playerbot_player_script") { }

    void OnUpdate(Player* player, uint32 diff) override
    {
        if (!player || !player->GetSession())
            return;

        // Socket bots and self-bots both have an attached PlayerbotAI.
        if (player->GetSession()->IsBot() || sPlayerbotMgr->HasBotAI(player->GetGUID()))
            sPlayerbotMgr->UpdateBotAI(player, diff);

        // Real players: force nearby socket bots onto our phase set. Invite was
        // the only path that did this before, so ungrouped bots stayed invisible.
        if (!player->GetSession()->IsBot() && player->IsInWorld())
            sPlayerbotMgr->SyncNearbyBotVisibility(player, diff);
    }

    // While +walk is pathing, drop client movement so WASD cannot fight the spline.
    // Knockback acks still apply. Idle +walk leaves movement alone.
    bool OnValidateMovement(Player* player, Unit* mover, MovementInfo const& /*movement*/, uint16 opcode) override
    {
        if (!player || mover != player || opcode == CMSG_MOVE_KNOCK_BACK_ACK)
            return true;
        PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(player);
        if (!ai || !ai->IsSelfWalkDriving())
            return true;
        return false;
    }

    void OnLogout(Player* player) override
    {
        sPlayerbotMgr->OnPlayerLogout(player);
    }

    // Play-tester: a kill that should have counted for a quest and did not.
    void OnCreatureKill(Player* killer, Creature* killed) override
    {
        if (!sPlayerbotMgr->IsEnabled() || !killer || !killed)
            return;
        if (PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(killer))
            ai->NoteCreatureKill(killed);
    }

    void OnLevelChanged(Player* player, uint8 /*oldLevel*/) override
    {
        if (!sPlayerbotMgr->IsEnabled() || !player)
            return;
        if (PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(player))
            ai->NoteLevelChanged();
    }

    // Whisper directed at a bot or self-bot (including whispering yourself).
    void OnChat(Player* player, ChatMsg /*type*/, Language /*lang*/, std::string& msg, Player* receiver) override
    {
        if (!sPlayerbotMgr->IsEnabled() || !player || !receiver)
            return;
        if (player->GetSession() && player->GetSession()->IsBot())
            return;
        // Socket bots and self-bots both have AI. Allow from == receiver so a
        // self-bot can /w Themselves co ? and get a reply.
        if (!sPlayerbotMgr->HasBotAI(receiver->GetGUID()))
            return;
        // Ignore status-style replies ("co: ..." / "nc: ...") so a self-whisper
        // ack can never re-enter strategy handling.
        if (msg.size() >= 3 && (msg.compare(0, 3, "co:") == 0 || msg.compare(0, 3, "nc:") == 0))
            return;

        sPlayerbotMgr->HandleBotWhisper(player, receiver, msg);
    }

    // Party / raid chat: every bot in the group hears the order.
    void OnChat(Player* player, ChatMsg /*type*/, Language /*lang*/, std::string& msg, Group* group) override
    {
        if (!sPlayerbotMgr->IsEnabled() || !player || !group)
            return;
        if (player->GetSession() && player->GetSession()->IsBot())
            return;

        sPlayerbotMgr->HandleBotGroupChat(player, group, msg);
    }

    // When a real player (or self-bot) accepts a quest, mirror it into grouped
    // bots' logs so they share kill credit while staying on follow (no travel).
    void OnQuestAdd(Player* player, Quest const* quest) override
    {
        if (!sPlayerbotMgr->IsEnabled() || !player || !quest)
            return;
        // Socket-bot AddQuest echoes this hook — skip to avoid loops.
        if (!player->GetSession() || player->GetSession()->IsBot())
            return;

        Group* group = player->GetGroup();
        if (!group)
            return;

        for (GroupReference* itr = group->GetFirstMember(); itr != nullptr; itr = itr->next())
        {
            Player* member = itr->GetSource();
            if (!member || member == player || !member->IsInWorld())
                continue;
            if (member->GetMapId() != player->GetMapId())
                continue;
            if (PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(member))
                ai->MirrorQuestAccept(player, quest);
        }
    }

    // A bot that loots an item, wins a roll or gets a quest reward checks its bags for
    // upgrades on its next AI tick (after Destiny Weaver raised the item).
    void OnLootItem(Player* player, Item* /*item*/, uint32 /*count*/) override
    {
        QueueEquipUpgrades(player);
    }

    void OnQuestRewardItem(Player* player, Item* /*item*/, Quest const* /*quest*/) override
    {
        QueueEquipUpgrades(player);
    }

    // When a real player (or self-bot) turns a quest in, grouped bots on the same
    // map that have it complete turn it in too, so the next quest of a chain is
    // open to them and their log does not fill up with finished quests.
    void OnQuestReward(Player* player, Quest const* quest, Object* questGiver) override
    {
        if (!sPlayerbotMgr->IsEnabled() || !player || !quest)
            return;
        // A bot's own RewardQuest echoes this hook: skip to avoid loops.
        if (!player->GetSession() || player->GetSession()->IsBot())
            return;

        Group* group = player->GetGroup();
        if (!group)
            return;

        for (GroupReference* itr = group->GetFirstMember(); itr != nullptr; itr = itr->next())
        {
            Player* member = itr->GetSource();
            if (!member || member == player || !member->IsInWorld())
                continue;
            if (member->GetMapId() != player->GetMapId())
                continue;
            if (PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(member))
                ai->MirrorQuestReward(player, quest, questGiver);
        }
    }

private:
    static void QueueEquipUpgrades(Player* player)
    {
        if (!sPlayerbotMgr->IsEnabled() || !player)
            return;
        if (PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(player))
            ai->QueueEquipUpgrades();
    }
};

// Loads/refreshes the module configuration together with the world config and
// tears down bot sessions cleanly on shutdown.
class playerbot_world_script : public WorldScript
{
public:
    playerbot_world_script() : WorldScript("playerbot_world_script") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        sPlayerbotMgr->LoadConfig();
    }

    void OnStartup() override
    {
        if (!sPlayerbotMgr->IsEnabled())
            return;

        // AC-style wipe: set DeleteRandomBotAccounts=1, start worldserver once,
        // then set it back to 0 and recreate.
        if (sPlayerbotMgr->ShouldDeleteRandomBotAccounts())
        {
            std::string report;
            sPlayerbotMgr->DeleteBotAccounts(&report);
            SF_LOG_INFO("modules", "[mod-playerbots] %s", report.c_str());
        }
        else
        {
            if (sPlayerbotMgr->ShouldDeleteOrphanCharacters())
                sPlayerbotMgr->DeleteOrphanCharacters();
            sPlayerbotMgr->RepairStrandedBotRows();
        }

        if (!sPlayerbotMgr->ShouldDeleteRandomBotAccounts() && sPlayerbotMgr->IsAutoCreateOnStartup())
        {
            // Optionally provision bot accounts/characters once the world is fully
            // loaded (all DBC/db data available for valid race/class/name checks).
            // OnStartup runs before the world loop, so sessions are not
            // accepted until it returns. Gear and teleport go to the per-tick
            // init queue instead of logging every new bot in here.
            std::string report;
            sPlayerbotMgr->CreateBotPopulation(&report, false);
            SF_LOG_INFO("modules", "[mod-playerbots] %s", report.c_str());
        }

        sPlayerbotMgr->LoadQuestSpawns();
        sBotVendorHubs->Load();
        sBotPreferredMounts->Load();
        sBotFindings->Load();
        sBotTestMgr->Load();
    }

    void OnUpdate(uint32 diff) override
    {
        sPlayerbotMgr->Update(diff);
    }

    void OnShutdown() override
    {
        sPlayerbotMgr->LogoutAllBots();
        sBotFindings->Flush();
    }
};

// ".playerbots ..." administration commands.
class playerbot_commandscript : public CommandScript
{
public:
    playerbot_commandscript() : CommandScript("playerbot_commandscript") { }

    std::vector<ChatCommand> GetCommands() const override
    {
        static std::vector<ChatCommand> playerbotCommandTable =
        {
            { "status", rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotStatusCommand, "", },
            { "god",    rbac::RBAC_PERM_COMMAND_CHEAT_GOD, true, &HandlePlayerbotGodCommand, "", },
            { "godparty", rbac::RBAC_PERM_COMMAND_CHEAT_GOD, false, &HandlePlayerbotGodPartyCommand, "", },
            { "add",    rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotAddCommand,    "", },
            { "remove", rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotRemoveCommand, "", },
            { "summon", rbac::RBAC_PERM_COMMAND_GM, false, &HandlePlayerbotSummonCommand, "", },
            { "list",   rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotListCommand,   "", },
            { "state",  rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotStateCommand,  "", },
            { "reload", rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotReloadCommand, "", },
            { "create", rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotCreateCommand, "", },
            { "wipe",   rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotWipeCommand,   "", },
            { "init",   rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotInitCommand,   "", },
            { "self",   rbac::RBAC_PERM_COMMAND_GM, false, &HandlePlayerbotSelfCommand,  "", },
            { "findings", rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotFindingsCommand, "", },
            { "test",   rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotTestCommand,   "", },
            { "testbot", rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotTestbotCommand, "", },
            { "bg",     rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotBgCommand,     "", },
            { "arena",  rbac::RBAC_PERM_COMMAND_GM, true, &HandlePlayerbotArenaCommand,  "", },
        };

        static std::vector<ChatCommand> commandTable =
        {
            { "playerbots", rbac::RBAC_PERM_COMMAND_GM, true, NULL, "", playerbotCommandTable },
        };
        return commandTable;
    }

    static bool HandlePlayerbotGodPartyCommand(ChatHandler* handler, char const* args)
    {
        std::istringstream stream(args ? args : "");
        std::string mode, extra;
        if (!(stream >> mode) || (stream >> extra) ||
            (mode != "on" && mode != "off" && mode != "status"))
        {
            handler->SendSysMessage("Syntax: .playerbots godparty on|off|status");
            handler->SetSentErrorMessage(true);
            return false;
        }

        Player* issuer = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
        Group* group = issuer ? issuer->GetGroup() : nullptr;
        if (!group)
        {
            handler->SendSysMessage("You must be in a party or raid.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        uint32 enabled = 0, disabled = 0, skipped = 0;
        for (GroupReference* itr = group->GetFirstMember(); itr; itr = itr->next())
        {
            Player* member = itr->GetSource();
            if (!member || !member->GetSession() ||
                (member != issuer && (!member->GetSession()->IsBot() || !sPlayerbotMgr->IsBot(member->GetGUID()))))
            {
                ++skipped;
                continue;
            }
            if (member != issuer && handler->HasLowerSecurity(member, 0))
            {
                ++skipped;
                continue;
            }
            if (mode == "on")
                member->SetCommandStatusOn(CHEAT_GOD);
            else if (mode == "off")
                member->SetCommandStatusOff(CHEAT_GOD);
            if (member->GetCommandStatus(CHEAT_GOD))
                ++enabled;
            else
                ++disabled;
        }
        handler->PSendSysMessage("Party godmode: %u ON, %u OFF, %u skipped. Includes you and online socket bots; resets on logout.",
            enabled, disabled, skipped);
        return true;
    }

    static bool HandlePlayerbotGodCommand(ChatHandler* handler, char const* args)
    {
        std::istringstream stream(args ? args : "");
        std::string name, mode, extra;
        if (!(stream >> name >> mode) || (stream >> extra) ||
            (mode != "on" && mode != "off" && mode != "status") || !normalizePlayerName(name))
        {
            handler->SendSysMessage("Syntax: .playerbots god <name> on|off|status");
            handler->SetSentErrorMessage(true);
            return false;
        }

        Player* bot = ObjectAccessor::FindPlayerByName(name);
        if (!bot || !bot->GetSession() || !bot->GetSession()->IsBot() ||
            !sPlayerbotMgr->IsBot(bot->GetGUID()))
        {
            handler->PSendSysMessage("'%s' is not an online socket bot.", name.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }

        if (handler->HasLowerSecurity(bot, 0))
            return false;

        if (mode == "on")
            bot->SetCommandStatusOn(CHEAT_GOD);
        else if (mode == "off")
            bot->SetCommandStatusOff(CHEAT_GOD);

        handler->PSendSysMessage("Bot '%s': godmode %s (until logout).", bot->GetName().c_str(),
            bot->GetCommandStatus(CHEAT_GOD) ? "ON" : "OFF");
        return true;
    }

    static bool HandlePlayerbotStatusCommand(ChatHandler* handler, char const* /*args*/)
    {
        handler->PSendSysMessage("Playerbots module: %s.",
            sPlayerbotMgr->IsEnabled() ? "enabled" : "disabled");
        handler->PSendSysMessage("Random bots: %s (%u/%u, %u candidate(s), %u login pending).",
            sPlayerbotMgr->IsRandomBotsEnabled() ? "enabled" : "disabled",
            sPlayerbotMgr->GetRandomBotCount(), sPlayerbotMgr->GetMaxRandomBots(),
            sPlayerbotMgr->GetCandidateCount(), sPlayerbotMgr->GetPendingLoginCount());
        handler->PSendSysMessage("Login pacing: %u per tick, max %u pending (Init.PerTick=%u is gear only).",
            sPlayerbotMgr->GetLoginsPerTick(), sPlayerbotMgr->GetMaxPendingLogins(),
            sPlayerbotMgr->GetInitPerTick());
        handler->PSendSysMessage("Active bots: %u (test bots: %u).", sPlayerbotMgr->GetActiveBotCount(),
            sPlayerbotMgr->GetTestBotCount());
        uint32 full = 0;
        uint32 slow = 0;
        uint32 dormant = 0;
        sPlayerbotMgr->GetBotActivityCounts(full, slow, dormant);
        if (sPlayerbotMgr->IsActivityEnabled())
        {
            if (sPlayerbotMgr->GetActivityActiveRange() <= 0.0f)
                handler->PSendSysMessage("Activity throttle: on (full %u, slow %u, dormant %u, range visibility, slow every %u ms).",
                    full, slow, dormant, sPlayerbotMgr->GetActivitySlowInterval());
            else
                handler->PSendSysMessage("Activity throttle: on (full %u, slow %u, dormant %u, range %.0f yd, slow every %u ms).",
                    full, slow, dormant, sPlayerbotMgr->GetActivityActiveRange(), sPlayerbotMgr->GetActivitySlowInterval());
        }
        else
            handler->PSendSysMessage("Activity throttle: off (full %u, slow %u, dormant %u).",
                full, slow, dormant);
        return true;
    }

    static bool HandlePlayerbotAddCommand(ChatHandler* handler, char const* args)
    {
        if (!args || !*args)
            return false;

        std::string name = args;
        if (!normalizePlayerName(name))
        {
            handler->SendSysMessage("Invalid character name.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        uint64 guid = sObjectMgr->GetPlayerGUIDByName(name);
        if (!guid)
        {
            handler->PSendSysMessage("Character '%s' not found.", name.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }

        // The login runs in the background; "Bot 'X' logged in." follows once the
        // character is loaded (the console gets nothing more).
        std::string error;
        Player* issuer = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
        if (!sPlayerbotMgr->AddBot(guid, &error, issuer ? issuer->GetGUID() : 0))
        {
            handler->PSendSysMessage("Could not add bot '%s': %s", name.c_str(), error.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }

        handler->PSendSysMessage("Logging in bot '%s'...", name.c_str());
        return true;
    }

    static bool HandlePlayerbotRemoveCommand(ChatHandler* handler, char const* args)
    {
        if (!args || !*args)
            return false;

        std::string name = args;
        if (!normalizePlayerName(name))
        {
            handler->SendSysMessage("Invalid character name.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        uint64 guid = sObjectMgr->GetPlayerGUIDByName(name);
        if (!guid || !sPlayerbotMgr->RemoveBot(guid))
        {
            handler->PSendSysMessage("'%s' is not an active bot.", name.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }

        handler->PSendSysMessage("Bot '%s' logged out.", name.c_str());
        return true;
    }

    static bool HandlePlayerbotSummonCommand(ChatHandler* handler, char const* /*args*/)
    {
        Player* master = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
        if (!master)
        {
            handler->SendSysMessage("This command must be used in-game.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        Group* group = master->GetGroup();
        if (!group)
        {
            handler->SendSysMessage("You are not in a group with any bots.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        uint32 count = 0;
        for (GroupReference* itr = group->GetFirstMember(); itr != NULL; itr = itr->next())
        {
            Player* member = itr->GetSource();
            if (!member || member == master)
                continue;
            if (!sPlayerbotMgr->IsBot(member->GetGUID()))
                continue;

            // TeleportToPlayer revives corpses (a dead bot's teleport is rejected
            // on map change, and the death timer sends them to the graveyard).
            if (PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(member->GetGUID()))
            {
                if (ai->TeleportToPlayer(master))
                    ++count;
            }
        }

        handler->PSendSysMessage("Summoned %u bot(s) to your position.", count);
        return true;
    }

    static bool HandlePlayerbotReloadCommand(ChatHandler* handler, char const* /*args*/)
    {
        sPlayerbotMgr->LoadConfig();
        sPlayerbotMgr->ReloadCandidates();
        handler->SendSysMessage("Playerbots configuration and candidate pool reloaded.");
        return true;
    }

    static bool HandlePlayerbotCreateCommand(ChatHandler* handler, char const* /*args*/)
    {
        if (!sPlayerbotMgr->IsEnabled())
        {
            handler->SendSysMessage("Playerbots module is disabled (set Playerbots.Enable = 1).");
            handler->SetSentErrorMessage(true);
            return false;
        }

        handler->SendSysMessage("Provisioning bot accounts and characters; this may take a moment...");

        // Gear/teleport goes to the per-tick init queue: initing every new
        // character inline holds the world thread for minutes and the next
        // tick's diff idles out every real player's session.
        std::string report;
        sPlayerbotMgr->CreateBotPopulation(&report, false);
        handler->PSendSysMessage("%s", report.c_str());
        return true;
    }

    // .playerbots wipe confirm — deletes all AccountPrefix bot accounts/characters.
    static bool HandlePlayerbotWipeCommand(ChatHandler* handler, char const* args)
    {
        if (!sPlayerbotMgr->IsEnabled())
        {
            handler->SendSysMessage("Playerbots module is disabled (set Playerbots.Enable = 1).");
            handler->SetSentErrorMessage(true);
            return false;
        }

        std::string arg = args ? args : "";
        while (!arg.empty() && (arg.front() == ' ' || arg.front() == '\t'))
            arg.erase(arg.begin());
        std::transform(arg.begin(), arg.end(), arg.begin(),
            [](unsigned char c) { return char(std::tolower(c)); });

        if (arg != "confirm")
        {
            handler->PSendSysMessage(
                "This deletes ALL accounts whose username starts with '%s' (and their characters).",
                sPlayerbotMgr->GetAccountPrefix().c_str());
            handler->SendSysMessage("Usage: .playerbots wipe confirm");
            handler->SetSentErrorMessage(true);
            return false;
        }

        std::string error;
        if (!sPlayerbotMgr->CanDeleteBotAccounts(&error))
        {
            handler->SendSysMessage(error.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }

        handler->SendSysMessage("Wiping bot accounts; this may take a moment...");
        std::string report;
        sPlayerbotMgr->DeleteBotAccounts(&report);
        handler->PSendSysMessage("%s", report.c_str());
        return true;
    }

    // .playerbots self [on|off]
    // Attach cast-only AI to your logged-in character (you keep WASD movement).
    static bool HandlePlayerbotSelfCommand(ChatHandler* handler, char const* args)
    {
        Player* player = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
        if (!player)
        {
            handler->SendSysMessage("This command must be used in-game.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        if (!sPlayerbotMgr->IsEnabled())
        {
            handler->SendSysMessage("Playerbots module is disabled (set Playerbots.Enable = 1).");
            handler->SetSentErrorMessage(true);
            return false;
        }

        std::string arg = args ? args : "";
        std::transform(arg.begin(), arg.end(), arg.begin(),
            [](unsigned char c) { return char(std::tolower(c)); });

        std::string report;
        if (arg == "off" || arg == "detach" || arg == "disable")
        {
            if (!sPlayerbotMgr->DetachSelfBot(player))
            {
                handler->SendSysMessage("Self-bot AI is not attached.");
                handler->SetSentErrorMessage(true);
                return false;
            }
            handler->SendSysMessage("Self-bot AI detached. You control combat and movement again.");
            return true;
        }

        if (arg == "on" || arg == "attach" || arg == "enable")
        {
            if (!sPlayerbotMgr->AttachSelfBot(player, &report))
            {
                handler->PSendSysMessage("%s", report.c_str());
                handler->SetSentErrorMessage(true);
                return false;
            }
            handler->SendSysMessage("Self-bot AI attached. You move; the AI casts in combat. Whisper yourself nc +walk to let it path when it must.");
            return true;
        }

        if (!sPlayerbotMgr->ToggleSelfBot(player, &report))
        {
            handler->PSendSysMessage("%s", report.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }
        handler->PSendSysMessage("%s", report.c_str());
        return true;
    }

    // Parses a role or specialization token for .playerbots init.
    // Roles: tank / healer / dps. Specs: elemental, enhancement, feral, moonkin, etc.
    static bool ParseRoleOrSpecToken(std::string token, int& roleOut, uint32& specOut)
    {
        std::transform(token.begin(), token.end(), token.begin(),
            [](unsigned char c) { return char(std::tolower(c)); });

        roleOut = -1;
        specOut = 0;

        if (token == "tank")
        {
            roleOut = 0;
            return true;
        }
        if (token == "healer" || token == "heal" || token == "heals" || token == "resto" || token == "restoration")
        {
            // "resto" alone is ambiguous across classes - treat as healer role
            // so SpecIdForRole picks the class's resto tab. Explicit class specs
            // below still win when the token is unique (e.g. mistweaver).
            if (token == "resto" || token == "restoration")
            {
                // Prefer role mapping; per-class resto specs use the same word.
                roleOut = 1;
                return true;
            }
            roleOut = 1;
            return true;
        }
        if (token == "dps" || token == "damage" || token == "dd")
        {
            roleOut = 2;
            return true;
        }

        // Spec names (ChrSpecialization ids). Hybrids need these so DPS is not
        // stuck on the default tab (e.g. shaman ele vs enh, druid balance vs feral).
        if (token == "elemental" || token == "ele")
            specOut = SPEC_SHAMAN_ELEMENTAL;
        else if (token == "enhancement" || token == "enh" || token == "enhance")
            specOut = SPEC_SHAMAN_ENHANCEMENT;
        else if (token == "balance" || token == "moonkin" || token == "boomkin" || token == "boomie")
            specOut = SPEC_DRUID_BALANCE;
        else if (token == "feral")
            specOut = SPEC_DRUID_FERAL;
        else if (token == "guardian")
            specOut = SPEC_DRUID_GUARDIAN;
        else if (token == "retribution" || token == "ret")
            specOut = SPEC_PALADIN_RETRIBUTION;
        else if (token == "protection" || token == "prot")
        {
            // Ambiguous across warrior/pala/monk - leave as tank role.
            roleOut = 0;
            return true;
        }
        else if (token == "holy")
            specOut = SPEC_PRIEST_HOLY; // Holy paladin for a paladin (PlayerbotMgr::SpecForClass)
        else if (token == "shadow")
            specOut = SPEC_PRIEST_SHADOW;
        else if (token == "discipline" || token == "disc")
            specOut = SPEC_PRIEST_DISCIPLINE;
        else if (token == "windwalker" || token == "ww")
            specOut = SPEC_MONK_WINDWALKER;
        else if (token == "brewmaster" || token == "brm")
            specOut = SPEC_MONK_BREWMASTER;
        else if (token == "mistweaver" || token == "mw")
            specOut = SPEC_MONK_MISTWEAVER;
        else if (token == "beastmastery" || token == "beastmaster" || token == "bm")
            specOut = SPEC_HUNTER_BEAST_MASTERY;
        else if (token == "marksmanship" || token == "marks" || token == "mm")
            specOut = SPEC_HUNTER_MARKSMANSHIP;
        else if (token == "survival" || token == "surv")
            specOut = SPEC_HUNTER_SURVIVAL;
        else if (token == "affliction" || token == "aff")
            specOut = SPEC_WARLOCK_AFFLICTION;
        else if (token == "demonology" || token == "demo")
            specOut = SPEC_WARLOCK_DEMONOLOGY;
        else if (token == "destruction" || token == "destro")
            specOut = SPEC_WARLOCK_DESTRUCTION;
        else if (token == "arcane")
            specOut = SPEC_MAGE_ARCANE;
        else if (token == "fire")
            specOut = SPEC_MAGE_FIRE;
        else if (token == "frost")
            specOut = SPEC_MAGE_FROST;
        else if (token == "arms")
            specOut = SPEC_WARRIOR_ARMS;
        else if (token == "fury")
            specOut = SPEC_WARRIOR_FURY;
        else if (token == "assassination" || token == "mut")
            specOut = SPEC_ROGUE_ASSASSINATION;
        else if (token == "combat")
            specOut = SPEC_ROGUE_COMBAT;
        else if (token == "subtlety" || token == "sub")
            specOut = SPEC_ROGUE_SUBTLETY;
        else if (token == "blood")
            specOut = SPEC_DEATH_KNIGHT_BLOOD;
        else if (token == "unholy")
            specOut = SPEC_DEATH_KNIGHT_UNHOLY;
        else
            return false;

        return specOut != 0;
    }

    static bool SpecMatchesClass(uint32 specId, uint8 cls)
    {
        return PlayerbotMgr::SpecForClass(specId, cls) != 0;
    }

    // Parses a gear quality token for .playerbots init (caps ItemQuality).
    // Accepts names, colors, or quality=rare / =epic forms.
    static bool ParseQualityToken(std::string token, int& qualityOut)
    {
        std::transform(token.begin(), token.end(), token.begin(),
            [](unsigned char c) { return char(std::tolower(c)); });

        // Strip optional "quality=" / "q=" / leading '=' (e.g. init=rare style).
        if (token.compare(0, 8, "quality=") == 0)
            token = token.substr(8);
        else if (token.compare(0, 2, "q=") == 0)
            token = token.substr(2);
        else if (!token.empty() && token[0] == '=')
            token = token.substr(1);

        if (token == "poor" || token == "grey" || token == "gray" || token == "trash")
            qualityOut = ITEM_QUALITY_POOR;
        else if (token == "common" || token == "white")
            qualityOut = ITEM_QUALITY_NORMAL;
        else if (token == "uncommon" || token == "green")
            qualityOut = ITEM_QUALITY_UNCOMMON;
        else if (token == "rare" || token == "blue")
            qualityOut = ITEM_QUALITY_RARE;
        else if (token == "epic" || token == "purple")
            qualityOut = ITEM_QUALITY_EPIC;
        else if (token == "legendary" || token == "orange")
            qualityOut = ITEM_QUALITY_LEGENDARY;
        else
            return false;

        return true;
    }

    static char const* QualityName(int quality)
    {
        switch (quality)
        {
            case ITEM_QUALITY_POOR: return "poor";
            case ITEM_QUALITY_NORMAL: return "common";
            case ITEM_QUALITY_UNCOMMON: return "uncommon";
            case ITEM_QUALITY_RARE: return "rare";
            case ITEM_QUALITY_EPIC: return "epic";
            case ITEM_QUALITY_LEGENDARY: return "legendary";
            default: return "custom";
        }
    }

    // .playerbots init [<charname>|all|self] [tank|healer|dps|<spec>] [rare|epic|...] [relevel] [tele]
    // Tokens may appear in any order. Quality caps gear rolls (default: conf MaxQuality).
    // Without relevel, level is unchanged. With relevel, rolls AutoCreate.MinLevel–MaxLevel.
    // With tele/teleport, scatter to a level/faction-safe anchor after gear (uses post-relevel level).
    static bool HandlePlayerbotInitCommand(ChatHandler* handler, char const* args)
    {
        std::vector<std::string> tokens;
        if (args)
        {
            std::istringstream stream(args);
            std::string token;
            while (stream >> token)
                tokens.push_back(token);
        }

        std::string target;
        int roleOverride = -1;
        uint32 specOverride = 0;
        bool haveChoice = false;
        int maxItemQuality = -1; // use Playerbots.Gear.MaxQuality
        bool haveQuality = false;
        bool relevel = false;
        bool teleport = false;

        for (std::string const& raw : tokens)
        {
            std::string lower = raw;
            std::transform(lower.begin(), lower.end(), lower.begin(),
                [](unsigned char c) { return char(std::tolower(c)); });
            if (lower == "relevel" || lower == "re-level")
            {
                relevel = true;
                continue;
            }
            if (lower == "tele" || lower == "teleport")
            {
                teleport = true;
                continue;
            }

            int quality = 0;
            if (ParseQualityToken(raw, quality))
            {
                maxItemQuality = quality;
                haveQuality = true;
                continue;
            }

            int role = -1;
            uint32 spec = 0;
            if (ParseRoleOrSpecToken(raw, role, spec))
            {
                roleOverride = role;
                specOverride = spec;
                haveChoice = true;
                continue;
            }

            if (target.empty())
            {
                target = raw;
                continue;
            }

            handler->PSendSysMessage(
                "Unknown init token '%s'. Use self|all|<name>, a role/spec, "
                "a quality (poor…legendary), relevel, and/or tele.",
                raw.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }

        Player* master = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
        std::string choiceNote;
        if (haveChoice || haveQuality || relevel || teleport)
        {
            choiceNote = " (";
            bool firstNote = true;
            if (haveChoice)
            {
                choiceNote += specOverride ? "spec" : "role";
                firstNote = false;
            }
            if (haveQuality)
            {
                if (!firstNote)
                    choiceNote += ", ";
                choiceNote += "max quality ";
                choiceNote += QualityName(maxItemQuality);
                firstNote = false;
            }
            if (relevel)
            {
                if (!firstNote)
                    choiceNote += ", ";
                choiceNote += "relevel ";
                choiceNote += std::to_string(sPlayerbotMgr->GetAutoMinLevel());
                choiceNote += "-";
                choiceNote += std::to_string(sPlayerbotMgr->GetAutoMaxLevel());
                firstNote = false;
            }
            if (teleport)
            {
                if (!firstNote)
                    choiceNote += ", ";
                choiceNote += "tele";
            }
            choiceNote += ")";
        }

        if (target == "all")
        {
            uint64 notify = master ? master->GetGUID() : 0;
            uint32 count = sPlayerbotMgr->EnqueueInitializeAllBots(
                roleOverride, specOverride, maxItemQuality, relevel, teleport, notify);
            if (!count)
            {
                handler->SendSysMessage("No active bots to init.");
                return true;
            }
            handler->PSendSysMessage(
                "Queued background init for %u bot(s)%s (%u per tick). "
                "You will be notified when finished.",
                count, choiceNote.c_str(), sPlayerbotMgr->GetInitPerTick());
            return true;
        }

        if (target == "self" || (!target.empty() && master && target == master->GetName()))
        {
            if (!master)
            {
                handler->SendSysMessage("This command must be used in-game.");
                handler->SetSentErrorMessage(true);
                return false;
            }
            if (specOverride && !SpecMatchesClass(specOverride, master->getClass()))
            {
                handler->SendSysMessage("That specialization does not match your class.");
                handler->SetSentErrorMessage(true);
                return false;
            }
            sPlayerbotMgr->InitializeBot(master, roleOverride, specOverride, maxItemQuality,
                relevel, teleport, teleport);
            handler->PSendSysMessage("Initialized yourself%s.", choiceNote.c_str());
            return true;
        }

        if (!target.empty())
        {
            std::string name = target;
            if (!normalizePlayerName(name))
            {
                handler->SendSysMessage("Invalid character name.");
                handler->SetSentErrorMessage(true);
                return false;
            }

            uint64 guid = sObjectMgr->GetPlayerGUIDByName(name);
            Player* bot = guid ? ObjectAccessor::FindPlayer(guid) : nullptr;
            if (!bot || (!sPlayerbotMgr->IsBot(bot->GetGUID()) && !sPlayerbotMgr->IsSelfBot(bot->GetGUID())))
            {
                handler->PSendSysMessage("'%s' is not an active bot.", name.c_str());
                handler->SetSentErrorMessage(true);
                return false;
            }
            if (specOverride && !SpecMatchesClass(specOverride, bot->getClass()))
            {
                handler->PSendSysMessage("That specialization does not match %s's class.", name.c_str());
                handler->SetSentErrorMessage(true);
                return false;
            }

            sPlayerbotMgr->InitializeBot(bot, roleOverride, specOverride, maxItemQuality,
                relevel, teleport, teleport);
            handler->PSendSysMessage("Initialized bot '%s'%s.", name.c_str(), choiceNote.c_str());
            return true;
        }

        if (!master)
        {
            handler->SendSysMessage(
                "Usage: .playerbots init [<charname>|all|self] [tank|healer|dps|<spec>] "
                "[rare|epic|...] [relevel] [tele].");
            handler->SetSentErrorMessage(true);
            return false;
        }

        if (specOverride && !SpecMatchesClass(specOverride, master->getClass()))
        {
            handler->SendSysMessage("That specialization does not match your class.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        sPlayerbotMgr->InitializeBot(master, roleOverride, specOverride, maxItemQuality,
            relevel, teleport, teleport);
        uint32 queued = 0;

        if (Group* group = master->GetGroup())
        {
            for (GroupReference* itr = group->GetFirstMember(); itr != NULL; itr = itr->next())
            {
                Player* member = itr->GetSource();
                if (member && member != master && sPlayerbotMgr->IsBot(member->GetGUID()))
                {
                    if (specOverride && !SpecMatchesClass(specOverride, member->getClass()))
                        continue;
                    if (sPlayerbotMgr->EnqueueInitializeBot(member->GetGUID(), roleOverride,
                            specOverride, maxItemQuality, relevel, teleport, master->GetGUID()))
                        ++queued;
                }
            }
        }

        if (queued)
            handler->PSendSysMessage(
                "Initialized yourself%s; queued %u grouped bot(s) for background init.",
                choiceNote.c_str(), queued);
        else
            handler->PSendSysMessage("Initialized yourself%s.", choiceNote.c_str());
        return true;
    }

    // .playerbots findings [type] [page] | types | go <id> | clear <id|all>
    // .playerbots bg <battleground type id> <level> [minutes]: random bots of that
    // level's bracket fill both sides of the battleground for a while (default 30
    // minutes), as if a real player were queued. Type ids: 2 Warsong Gulch, 3 Arathi
    // Basin, 7 Eye of the Storm, 108 Twin Peaks, 120 Battle for Gilneas.
    static bool HandlePlayerbotBgCommand(ChatHandler* handler, char const* args)
    {
        // status, or players: with everyone's kills, deaths, damage and healing.
        bool const players = args && !std::strcmp(args, "players");
        if (players || (args && !std::strcmp(args, "status")))
        {
            for (std::string const& line : BotBattlegrounds::Status(players))
                handler->SendSysMessage(line.c_str());
            return true;
        }
        std::istringstream in(args ? args : "");
        uint32 type = 0;
        uint32 level = 0;
        uint32 minutes = 30;
        in >> type >> level;
        if (!(in >> minutes))
            minutes = 30;
        if (!type || !level)
        {
            handler->SendSysMessage("Usage: .playerbots bg <battleground type id> <level> [minutes] | .playerbots bg status");
            handler->SetSentErrorMessage(true);
            return false;
        }
        std::string const error = BotBattlegrounds::Force(type, level, minutes);
        if (!error.empty())
        {
            handler->PSendSysMessage("Battleground %u: %s.", type, error.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }
        handler->PSendSysMessage("Random bots of level %u's bracket fill battleground %u for %u minute(s).", level, type, minutes);
        return true;
    }

    // `.playerbots arena <2|3|5> <level> [minutes]`: two teams of random bots fight each other.
    static bool HandlePlayerbotArenaCommand(ChatHandler* handler, char const* args)
    {
        std::istringstream in(args ? args : "");
        uint32 size = 0;
        uint32 level = 0;
        uint32 minutes = 30;
        in >> size >> level;
        if (!(in >> minutes))
            minutes = 30;
        if ((size != 2 && size != 3 && size != 5) || !level)
        {
            handler->SendSysMessage("Usage: .playerbots arena <2|3|5> <level> [minutes]");
            handler->SetSentErrorMessage(true);
            return false;
        }
        std::string const error = BotBattlegrounds::Force(uint32(BattlegroundTypeId::BATTLEGROUND_AA), level, minutes, uint8(size));
        if (!error.empty())
        {
            handler->PSendSysMessage("Arena: %s.", error.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }
        handler->PSendSysMessage("Random bots of level %u's bracket fight %uv%u arena matches for %u minute(s).", level, size, size, minutes);
        return true;
    }

    static bool HandlePlayerbotFindingsCommand(ChatHandler* handler, char const* args)
    {
        std::istringstream in(args ? args : "");
        std::string first;
        std::string second;
        in >> first >> second;

        if (first == "types")
        {
            handler->SendSysMessage("Finding types:");
            for (uint8 type = 1; type < uint8(BotFindingType::Max); ++type)
                handler->PSendSysMessage("  %s", BotFindings::TypeName(BotFindingType(type)));
            return true;
        }

        if (first == "go")
        {
            Player* player = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
            BotFinding finding;
            if (!player || second.empty() || !sBotFindings->Get(uint32(atoi(second.c_str())), finding))
            {
                handler->SendSysMessage("Usage (in game): .playerbots findings go <id>");
                handler->SetSentErrorMessage(true);
                return false;
            }
            if (player->IsInFlight())
            {
                player->GetMotionMaster()->MovementExpired();
                player->CleanupAfterTaxiFlight();
            }
            else
                player->SaveRecallPosition();
            player->TeleportTo(finding.mapId, finding.x, finding.y, finding.z, player->GetOrientation());
            handler->SendSysMessage(BotFindings::Describe(finding).c_str());
            return true;
        }

        if (first == "clear")
        {
            if (second.empty())
            {
                handler->SendSysMessage("Usage: .playerbots findings clear <id|all>");
                handler->SetSentErrorMessage(true);
                return false;
            }
            uint32 const removed = sBotFindings->Remove(second == "all" ? 0 : uint32(atoi(second.c_str())));
            if (second != "all" && !removed)
            {
                handler->PSendSysMessage("There is no finding %s.", second.c_str());
                handler->SetSentErrorMessage(true);
                return false;
            }
            handler->PSendSysMessage("Removed %u finding(s).", removed);
            return true;
        }

        // List: optional type name, optional page number, in either order.
        BotFindingType type = BotFindingType::None;
        uint32 page = 1;
        for (std::string const& token : { first, second })
        {
            if (token.empty())
                continue;
            if (isdigit(static_cast<unsigned char>(token[0])))
                page = std::max(1, atoi(token.c_str()));
            else
            {
                type = BotFindings::TypeFromName(token);
                if (type == BotFindingType::None)
                {
                    handler->PSendSysMessage("Unknown finding type '%s' (see .playerbots findings types).", token.c_str());
                    handler->SetSentErrorMessage(true);
                    return false;
                }
            }
        }

        std::vector<BotFinding> findings;
        sBotFindings->GetList(findings, type);
        if (!sBotFindings->IsEnabled())
            handler->SendSysMessage("Findings are not being recorded (Playerbots.Tester.Enable = 0).");
        if (findings.empty())
        {
            handler->SendSysMessage("No findings.");
            return true;
        }

        uint32 const perPage = 15;
        uint32 const pages = (uint32(findings.size()) + perPage - 1) / perPage;
        page = std::min(page, pages);
        handler->PSendSysMessage("Findings: %u, most hits first (page %u/%u).", uint32(findings.size()), page, pages);
        for (uint32 i = (page - 1) * perPage; i < findings.size() && i < page * perPage; ++i)
            handler->SendSysMessage(BotFindings::Describe(findings[i]).c_str());
        return true;
    }

    // .playerbots test quest <id> [bot [prep]] | zone [id] | status | results [fail] | stop
    // .playerbots testbot add <alliance|horde> <level> [race] [class] [tank|healer|dps] [here|<tele name>]
    // .playerbots testbot list | login <name> | remove <name>
    // A single bot for a test, on its own account, outside the random pool.
    static bool HandlePlayerbotTestbotCommand(ChatHandler* handler, char const* args)
    {
        if (!sPlayerbotMgr->IsEnabled())
        {
            handler->SendSysMessage("Playerbots module is disabled (set Playerbots.Enable = 1).");
            handler->SetSentErrorMessage(true);
            return false;
        }

        std::istringstream in(args ? args : "");
        std::string action;
        in >> action;
        std::transform(action.begin(), action.end(), action.begin(),
            [](unsigned char c) { return char(std::tolower(c)); });
        auto usage = [handler]() -> bool
        {
            handler->SendSysMessage("Usage: .playerbots testbot add <alliance|horde> <level> [race] [class] [tank|healer|dps] [here|<tele name>]");
            handler->SendSysMessage("       .playerbots testbot list | login <name> | remove <name>");
            handler->SetSentErrorMessage(true);
            return false;
        };

        if (action == "list" || action.empty())
        {
            std::vector<std::string> lines;
            sPlayerbotMgr->ListTestBots(lines);
            if (lines.empty())
                handler->SendSysMessage("No test bots.");
            for (std::string const& line : lines)
                handler->PSendSysMessage("%s", line.c_str());
            return true;
        }

        if (action == "login" || action == "remove")
        {
            std::string name;
            in >> name;
            if (name.empty() || !normalizePlayerName(name))
                return usage();
            std::string report;
            bool const ok = action == "login" ? sPlayerbotMgr->LoginTestBot(name, &report)
                : sPlayerbotMgr->DeleteTestBot(name, &report);
            handler->PSendSysMessage("%s", report.c_str());
            if (!ok)
                handler->SetSentErrorMessage(true);
            return ok;
        }

        if (action != "add")
            return usage();

        std::string faction;
        uint32 level = 0;
        in >> faction >> level;
        std::transform(faction.begin(), faction.end(), faction.begin(),
            [](unsigned char c) { return char(std::tolower(c)); });
        if ((faction != "alliance" && faction != "horde") || !level)
            return usage();
        bool const alliance = faction == "alliance";

        static std::pair<char const*, uint8> const classes[] =
        {
            { "warrior", CLASS_WARRIOR }, { "paladin", CLASS_PALADIN }, { "hunter", CLASS_HUNTER },
            { "rogue", CLASS_ROGUE }, { "priest", CLASS_PRIEST }, { "shaman", CLASS_SHAMAN },
            { "mage", CLASS_MAGE }, { "warlock", CLASS_WARLOCK }, { "monk", CLASS_MONK }, { "druid", CLASS_DRUID },
        };
        // Races by name; "pandaren" is neutral below level 10 (the Wandering Isle), else the faction's.
        static std::pair<char const*, uint8> const races[] =
        {
            { "human", RACE_HUMAN }, { "dwarf", RACE_DWARF }, { "nightelf", RACE_NIGHTELF }, { "gnome", RACE_GNOME },
            { "draenei", RACE_DRAENEI }, { "worgen", RACE_WORGEN }, { "orc", RACE_ORC }, { "undead", RACE_UNDEAD_PLAYER },
            { "forsaken", RACE_UNDEAD_PLAYER }, { "tauren", RACE_TAUREN }, { "troll", RACE_TROLL },
            { "goblin", RACE_GOBLIN }, { "bloodelf", RACE_BLOODELF }, { "pandaren", RACE_PANDAREN_NEUTRAL },
        };
        uint8 cls = 0;
        uint8 race = 0;
        int role = -1;
        std::string place;
        std::string word;
        while (in >> word)
        {
            std::string lower = word;
            std::transform(lower.begin(), lower.end(), lower.begin(),
                [](unsigned char c) { return char(std::tolower(c)); });
            bool known = false;
            for (auto const& c : classes)
                if (lower == c.first)
                {
                    cls = c.second;
                    known = true;
                }
            for (auto const& r : races)
                if (lower == r.first)
                {
                    race = r.second;
                    known = true;
                }
            if (lower == "tank")
                role = 0, known = true; // tank
            else if (lower == "healer" || lower == "heal")
                role = 1, known = true; // healer
            else if (lower == "dps")
                role = 2, known = true; // dps (PlayerbotMgr.cpp BotRole order)
            if (!known)
                place = place.empty() ? word : place + " " + word;
        }

        if (race == RACE_PANDAREN_NEUTRAL && level >= 10)
            race = alliance ? RACE_PANDAREN_ALLIANCE : RACE_PANDAREN_HORDE;
        if (race && race != RACE_PANDAREN_NEUTRAL)
        {
            bool const raceAlliance = ((1 << (race - 1)) & RACEMASK_ALLIANCE) != 0;
            if (raceAlliance != alliance)
            {
                handler->PSendSysMessage("That race is not %s.", alliance ? "Alliance" : "Horde");
                handler->SetSentErrorMessage(true);
                return false;
            }
        }

        uint32 mapId = 0;
        float x = 0.0f, y = 0.0f, z = 0.0f, o = 0.0f;
        std::string where;
        Player* issuer = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
        if (place == "here")
        {
            if (!issuer)
            {
                handler->SendSysMessage("'here' only works in game; give a .tele name instead.");
                handler->SetSentErrorMessage(true);
                return false;
            }
            mapId = issuer->GetMapId();
            issuer->GetPosition(x, y, z, o);
            where = "your position";
        }
        else
        {
            if (place.empty())
                place = alliance ? "Stormwind" : "Orgrimmar";
            GameTele const* tele = sObjectMgr->GetGameTele(place);
            if (!tele)
            {
                handler->PSendSysMessage("No .tele location called '%s'.", place.c_str());
                handler->SetSentErrorMessage(true);
                return false;
            }
            mapId = tele->mapId;
            x = tele->position_x;
            y = tele->position_y;
            z = tele->position_z;
            o = tele->orientation;
            where = tele->name;
        }

        std::string report;
        if (!sPlayerbotMgr->CreateTestBot(alliance, uint8(std::min<uint32>(level, 255)), cls, role, mapId, x, y, z, o, &report, race))
        {
            handler->PSendSysMessage("%s", report.c_str());
            handler->SetSentErrorMessage(true);
            return false;
        }
        handler->PSendSysMessage("%s Location: %s.", report.c_str(), where.c_str());
        return true;
    }

    static bool HandlePlayerbotTestCommand(ChatHandler* handler, char const* args)
    {
        if (!sPlayerbotMgr->IsEnabled())
        {
            handler->SendSysMessage("Playerbots module is disabled (set Playerbots.Enable = 1).");
            handler->SetSentErrorMessage(true);
            return false;
        }

        std::istringstream in(args ? args : "");
        std::string action;
        std::string first;
        std::string second;
        std::string third;
        in >> action >> first >> second >> third;

        Player* issuer = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
        uint64 const issuerGuid = issuer ? issuer->GetGUID() : 0;

        if (action == "quest")
        {
            uint32 const questId = uint32(atoi(first.c_str()));
            Quest const* quest = questId ? sObjectMgr->GetQuestTemplate(questId) : nullptr;
            if (!quest)
            {
                handler->SendSysMessage("Usage: .playerbots test quest <quest id> [bot name [prep]]");
                handler->SetSentErrorMessage(true);
                return false;
            }

            uint64 botGuid = 0;
            if (!second.empty())
            {
                std::string name = second;
                if (normalizePlayerName(name))
                    botGuid = sObjectMgr->GetPlayerGUIDByName(name);
                if (!botGuid || !sPlayerbotMgr->IsBot(botGuid))
                {
                    handler->PSendSysMessage("'%s' is not an active bot.", second.c_str());
                    handler->SetSentErrorMessage(true);
                    return false;
                }
            }

            bool const prep = third == "prep";
            if (prep && !sPlayerbotMgr->IsTestBot(botGuid))
            {
                handler->SendSysMessage("prep changes the bot's quest history: name a test bot (.playerbots testbot add).");
                handler->SetSentErrorMessage(true);
                return false;
            }
            if (!sBotTestMgr->QueueQuest(questId, issuerGuid, botGuid, prep))
            {
                handler->PSendSysMessage("Quest %u is disabled or already queued.", questId);
                handler->SetSentErrorMessage(true);
                return false;
            }
            handler->PSendSysMessage("Queued quest %u '%s'. The result is announced here and kept in .playerbots test results.",
                questId, quest->GetTitle().c_str());
            return true;
        }

        if (action == "zone")
        {
            uint32 zoneId = uint32(atoi(first.c_str()));
            if (!zoneId && issuer)
                zoneId = issuer->GetZoneId();
            if (!zoneId)
            {
                handler->SendSysMessage("Usage: .playerbots test zone [zone id] (your own zone when left out)");
                handler->SetSentErrorMessage(true);
                return false;
            }
            uint32 const queued = sBotTestMgr->QueueZone(zoneId, issuerGuid);
            handler->PSendSysMessage("Queued %u quest(s) of zone %u; %u run at a time.",
                queued, zoneId, sPlayerbotMgr->GetTestMaxConcurrent());
            return true;
        }

        if (action == "stop")
        {
            handler->PSendSysMessage("Dropped %u queued or running test(s).", sBotTestMgr->StopAll());
            return true;
        }

        if (action == "results")
        {
            std::vector<BotTestResult> results;
            sBotTestMgr->GetResults(results);
            bool const failsOnly = first == "fail";
            uint32 shown = 0;
            for (auto itr = results.rbegin(); itr != results.rend() && shown < 20; ++itr)
            {
                if (failsOnly && itr->outcome != BotTestOutcome::Fail)
                    continue;
                Quest const* quest = sObjectMgr->GetQuestTemplate(itr->questId);
                handler->PSendSysMessage("#%u %s quest %u '%s'%s%s%s%s%s (%s, %us)", itr->id, BotTestMgr::OutcomeName(itr->outcome),
                    itr->questId, quest ? quest->GetTitle().c_str() : "?", itr->message.empty() ? "" : " - ", itr->message.c_str(),
                    itr->objectives.empty() ? "" : " {", itr->objectives.c_str(), itr->objectives.empty() ? "" : "}",
                    itr->bot.empty() ? "-" : itr->bot.c_str(), itr->seconds);
                ++shown;
            }
            if (!shown)
                handler->SendSysMessage("No test results yet.");
            return true;
        }

        if (action == "status")
        {
            uint32 pass = 0;
            uint32 fail = 0;
            uint32 skipped = 0;
            sBotTestMgr->GetCounts(pass, fail, skipped);
            std::vector<std::string> running;
            sBotTestMgr->GetRunning(running);
            handler->PSendSysMessage("Bot tests: %u queued, %u running. Since startup: %u passed, %u failed, %u skipped.",
                sBotTestMgr->GetQueuedCount(), uint32(running.size()), pass, fail, skipped);
            for (std::string const& line : running)
                handler->PSendSysMessage("  %s", line.c_str());
            return true;
        }

        handler->SendSysMessage("Usage: .playerbots test quest <id> [bot] | zone [id] | status | results [fail] | stop");
        handler->SetSentErrorMessage(true);
        return false;
    }

    static bool HandlePlayerbotListCommand(ChatHandler* handler, char const* /*args*/)
    {
        std::vector<uint64> guids;
        sPlayerbotMgr->GetBotGuids(guids);

        handler->PSendSysMessage("Active bots: %u", uint32(guids.size()));
        for (uint64 guid : guids)
        {
            std::string name;
            if (!sObjectMgr->GetPlayerNameByGUID(guid, name))
                name = "<unknown>";
            handler->PSendSysMessage("  %s (GUID %u)", name.c_str(), GUID_LOPART(guid));
        }
        return true;
    }

    // .playerbots state [name]: one line per bot (or the named one) with its AI state.
    static bool HandlePlayerbotStateCommand(ChatHandler* handler, char const* args)
    {
        std::string wanted = args ? args : "";
        if (!wanted.empty() && !normalizePlayerName(wanted))
        {
            handler->SendSysMessage("Invalid character name.");
            handler->SetSentErrorMessage(true);
            return false;
        }

        std::vector<uint64> guids;
        sPlayerbotMgr->GetBotGuids(guids);
        uint32 shown = 0;
        for (uint64 guid : guids)
        {
            PlayerbotAI* ai = sPlayerbotMgr->GetBotAI(guid);
            if (!ai || !ai->GetBot())
                continue;
            if (!wanted.empty() && ai->GetBot()->GetName() != wanted)
                continue;
            handler->SendSysMessage(ai->DescribeState().c_str());
            ++shown;
        }
        if (!shown)
            handler->PSendSysMessage("No active bot%s%s.", wanted.empty() ? "" : " named ", wanted.c_str());
        return true;
    }
};

void AddSC_playerbot_scripts()
{
    new playerbot_world_script();
    new playerbot_player_script();
    new playerbot_commandscript();
}
