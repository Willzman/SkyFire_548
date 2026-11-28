/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-autobal-skyfire hooks and the .autobalance GM command.
*/

#include "AutoBalance.h"
#include "Chat.h"
#include "Creature.h"
#include "Map.h"
#include "Player.h"
#include "RBAC.h"
#include "ScriptMgr.h"
#include "WorldSession.h"

#include <vector>

class autobalance_world_script : public WorldScript
{
public:
    autobalance_world_script() : WorldScript("autobalance_world_script") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        sAutoBalance->LoadConfig();
    }
};

class autobalance_player_script : public PlayerScript
{
public:
    autobalance_player_script() : PlayerScript("autobalance_player_script") { }

    void OnUpdate(Player* player, uint32 /*diff*/) override
    {
        sAutoBalance->OnPlayerUpdate(player);
    }

    void OnMapChanged(Player* player) override
    {
        sAutoBalance->OnPlayerMapChanged(player);
    }

    void OnLogout(Player* player) override
    {
        sAutoBalance->OnPlayerMapChanged(player);
    }
};

class autobalance_unit_script : public UnitScript
{
public:
    autobalance_unit_script() : UnitScript("autobalance_unit_script") { }

    // A creature hit before any scan reached it (pulled from far away,
    // spawned mid-fight) is scaled before the damage lands.
    void OnDamage(Unit* attacker, Unit* victim, uint32& /*damage*/) override
    {
        if (!attacker || !victim || victim->GetTypeId() != TypeID::TYPEID_UNIT)
            return;

        Player* player = attacker->GetCharmerOrOwnerPlayerOrPlayerItself();
        if (!player || player->GetMap() != victim->GetMap())
            return;

        sAutoBalance->EnsureScaled(victim->ToCreature(), player);
    }
};

class autobalance_commandscript : public CommandScript
{
public:
    autobalance_commandscript() : CommandScript("autobalance_commandscript") { }

    std::vector<ChatCommand> GetCommands() const override
    {
        static std::vector<ChatCommand> autobalanceCommandTable =
        {
            { "info",   rbac::RBAC_PERM_COMMAND_GM, false, &HandleInfoCommand,   "", },
            { "reload", rbac::RBAC_PERM_COMMAND_GM, true,  &HandleReloadCommand, "", },
        };
        static std::vector<ChatCommand> commandTable =
        {
            { "autobalance", rbac::RBAC_PERM_COMMAND_GM, true, nullptr, "", autobalanceCommandTable },
        };
        return commandTable;
    }

    // .autobalance info: the current instance's player count and multiplier,
    // and the selected creature's applied multiplier and health.
    static bool HandleInfoCommand(ChatHandler* handler, char const* /*args*/)
    {
        Player* player = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
        if (!player)
            return false;

        AutoBalanceConfig const& config = sAutoBalance->Config();
        Map* map = player->GetMap();
        handler->PSendSysMessage("AutoBalance: %s.", config.enabled ? "enabled" : "disabled");

        if (!sAutoBalance->IsMapScaled(map))
        {
            handler->PSendSysMessage("Map %u (%s) is not scaled (only dungeons, raids and scenarios that are switched on in autobalance.conf).",
                map->GetId(), map->GetMapName());
            return true;
        }

        InstanceMap* instance = map->ToInstanceMap();
        handler->PSendSysMessage("Map %u (%s), instance %u, difficulty %u: %u player(s) of %u (GMs with .gm on don't count). Health multiplier x%.3f.",
            map->GetId(), map->GetMapName(), map->GetInstanceId(), uint32(map->GetDifficulty()),
            map->GetPlayersCountExceptGMs(), instance ? instance->GetMaxPlayers() : 0,
            sAutoBalance->TargetMultiplier(map));

        if (Creature* creature = handler->getSelectedCreature())
        {
            handler->PSendSysMessage("%s (entry %u): applied x%.3f, health %u / %u.",
                creature->GetName().c_str(), creature->GetEntry(),
                sAutoBalance->AppliedMultiplier(creature),
                creature->GetHealth(), creature->GetMaxHealth());
        }
        return true;
    }

    static bool HandleReloadCommand(ChatHandler* handler, char const* /*args*/)
    {
        sAutoBalance->LoadConfig();
        AutoBalanceConfig const& config = sAutoBalance->Config();
        handler->PSendSysMessage("AutoBalance config reloaded (enabled: %s; floors dungeon %.2f, raid %.2f, scenario %.2f).",
            config.enabled ? "yes" : "no",
            config.dungeonMinMultiplier, config.raidMinMultiplier, config.scenarioMinMultiplier);
        return true;
    }
};

void AddSC_autobalance()
{
    new autobalance_world_script();
    new autobalance_player_script();
    new autobalance_unit_script();
    new autobalance_commandscript();
}
