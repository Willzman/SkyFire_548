/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight: script hooks. Every hook only copies a few ids into an event;
* nothing here changes game state.
*/

#include "Farsight.h"

#include "Creature.h"
#include "Item.h"
#include "Map.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellInfo.h"

using namespace Farsight;

// Returns from the hook unless the module is active, and times the rest of it.
#define FARSIGHT_HOOK() \
    Core& core = Core::Instance(); \
    if (!core.Active()) \
        return; \
    ScopedCost farsightCost(core)

namespace
{
    void WritePlayer(JsonWriter& w, Player* player)
    {
        w.Key("guid").Value(player->GetGUIDLow());
        w.Key("name").Value(player->GetName());
    }

    char const* MapKind(Map const* map)
    {
        if (!map)
            return "unknown";
        if (map->IsBattlegroundOrArena())
            return "battleground";
        if (map->IsRaid())
            return "raid";
        if (map->IsDungeon())
            return "dungeon";
        return "world";
    }
}

class farsight_world_script : public WorldScript
{
public:
    farsight_world_script() : WorldScript("farsight_world_script") { }

    void OnConfigLoad(bool reload) override
    {
        Core::Instance().LoadConfig(reload);
    }

    void OnStartup() override
    {
        Core::Instance().Startup();
    }

    void OnShutdown() override
    {
        Core::Instance().Shutdown();
    }

    void OnUpdate(uint32 diff) override
    {
        Core::Instance().Update(diff);
    }

    void OnShutdownInitiate(ShutdownExitCode code, ShutdownMask mask) override
    {
        FARSIGHT_HOOK();
        core.Emit("shutdown_initiated", [&](JsonWriter& w)
        {
            w.Key("restart").Value(code == RESTART_EXIT_CODE);
            w.Key("exit_code").Value(uint32(code));
            w.Key("mask").Value(uint32(mask));
            w.Key("seconds").Value(sWorld->GetShutDownTimeLeft());
        });
    }

    void OnShutdownCancel() override
    {
        FARSIGHT_HOOK();
        core.Emit("shutdown_cancelled", [](JsonWriter&) { });
    }

    void OnEncounterStateChange(Map* map, uint32 bossId, uint32 oldState, uint32 newState) override
    {
        FARSIGHT_HOOK();
        core.Emit("encounter", [&](JsonWriter& w)
        {
            w.Key("map").Value(map ? map->GetId() : 0u);
            w.Key("instance").Value(map ? map->GetInstanceId() : 0u);
            w.Key("difficulty").Value(map ? uint32(map->GetSpawnMode()) : 0u);
            w.Key("boss").Value(bossId);
            w.Key("old_state").Value(oldState);
            w.Key("state").Value(newState);
        });
    }
};

class farsight_player_script : public PlayerScript
{
public:
    farsight_player_script() : PlayerScript("farsight_player_script") { }

    void OnLogin(Player* player, bool firstLogin) override
    {
        FARSIGHT_HOOK();
        AccountFlags const flags = core.FlagsFor(player);
        core.Emit("login", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("account").Value(player->GetSession() ? player->GetSession()->GetAccountId() : 0u);
            w.Key("bot").Value(flags.bot);
            w.Key("tester_bot").Value(flags.testerBot);
            w.Key("first_login").Value(firstLogin);
            w.Key("level").Value(player->getLevel());
            w.Key("map").Value(player->GetMapId());
            w.Key("zone").Value(player->GetZoneId());
        });
    }

    void OnLogout(Player* player) override
    {
        FARSIGHT_HOOK();
        core.Emit("logout", [&](JsonWriter& w) { WritePlayer(w, player); });
    }

    void OnLevelChanged(Player* player, uint8 oldLevel) override
    {
        FARSIGHT_HOOK();
        core.Emit("level", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("old_level").Value(oldLevel);
            w.Key("level").Value(player->getLevel());
        });
    }

    void OnCreatureKill(Player* killer, Creature* killed) override
    {
        FARSIGHT_HOOK();
        core.Emit("kill", [&](JsonWriter& w)
        {
            WritePlayer(w, killer);
            w.Key("creature").Value(killed->GetGUIDLow());
            w.Key("spawn").Value(killed->GetDBTableGUIDLow());
            w.Key("entry").Value(killed->GetEntry());
            w.Key("map").Value(killed->GetMapId());
            w.Key("instance").Value(killed->GetInstanceId());
        });
    }

    void OnPVPKill(Player* killer, Player* killed) override
    {
        FARSIGHT_HOOK();
        core.Emit("pvp_kill", [&](JsonWriter& w)
        {
            WritePlayer(w, killer);
            w.Key("victim").Value(killed->GetGUIDLow());
            w.Key("victim_name").Value(killed->GetName());
            w.Key("map").Value(killed->GetMapId());
        });
    }

    void OnPlayerKilledByCreature(Creature* killer, Player* killed) override
    {
        FARSIGHT_HOOK();
        core.Emit("killed_by_creature", [&](JsonWriter& w)
        {
            WritePlayer(w, killed);
            w.Key("creature").Value(killer->GetGUIDLow());
            w.Key("spawn").Value(killer->GetDBTableGUIDLow());
            w.Key("entry").Value(killer->GetEntry());
            w.Key("map").Value(killed->GetMapId());
        });
    }

    void OnQuestAdd(Player* player, Quest const* quest) override
    {
        FARSIGHT_HOOK();
        core.Emit("quest_accept", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("quest").Value(quest->GetQuestId());
        });
    }

    void OnQuestStatusChange(Player* player, Quest const* quest, QuestStatus oldStatus, QuestStatus newStatus) override
    {
        FARSIGHT_HOOK();
        core.Emit("quest_status", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("quest").Value(quest->GetQuestId());
            w.Key("old_status").Value(uint32(oldStatus));
            w.Key("status").Value(uint32(newStatus));
        });
    }

    void OnQuestReward(Player* player, Quest const* quest, Object* questGiver) override
    {
        FARSIGHT_HOOK();
        core.Emit("quest_reward", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("quest").Value(quest->GetQuestId());
            w.Key("giver_entry").Value(questGiver ? questGiver->GetEntry() : 0u);
        });
    }

    void OnLootItem(Player* player, Item* item, uint32 count) override
    {
        FARSIGHT_HOOK();
        core.Emit("loot", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("item").Value(item ? item->GetEntry() : 0u);
            w.Key("count").Value(count);
        });
    }

    void OnQuestRewardItem(Player* player, Item* item, Quest const* quest) override
    {
        FARSIGHT_HOOK();
        core.Emit("quest_reward_item", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("item").Value(item ? item->GetEntry() : 0u);
            w.Key("count").Value(item ? item->GetCount() : 0u);
            w.Key("quest").Value(quest ? quest->GetQuestId() : 0u);
        });
    }

    void OnUpdateZone(Player* player, uint32 newZone, uint32 newArea) override
    {
        FARSIGHT_HOOK();
        core.Emit("zone", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("map").Value(player->GetMapId());
            w.Key("zone").Value(newZone);
            w.Key("area").Value(newArea);
        });
    }

    void OnMapChanged(Player* player) override
    {
        FARSIGHT_HOOK();
        Map const* map = player->GetMap();
        core.Emit("map", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("map").Value(player->GetMapId());
            w.Key("instance").Value(player->GetInstanceId());
            w.Key("map_kind").Value(MapKind(map));
            w.Key("difficulty").Value(map ? uint32(map->GetSpawnMode()) : 0u);
        });
    }

    void OnBindToInstance(Player* player, DifficultyID difficulty, uint32 mapId, bool permanent) override
    {
        FARSIGHT_HOOK();
        core.Emit("instance_bind", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("map").Value(mapId);
            w.Key("difficulty").Value(uint32(difficulty));
            w.Key("permanent").Value(permanent);
        });
    }

    void OnSpellCast(Player* player, Spell* spell, bool /*skipCheck*/) override
    {
        FARSIGHT_HOOK();
        if (!core.SpellCastEvents() || !spell || !spell->m_spellInfo)
            return;
        core.Emit("spell_cast", [&](JsonWriter& w)
        {
            WritePlayer(w, player);
            w.Key("spell").Value(spell->m_spellInfo->Id);
        });
    }
};

// Combat log capture for the Farsight test runner: does nothing unless a capture is running
// (Farsight.CombatLog.Enable = 1 and GET /v1/combat/start).
class farsight_unit_script : public UnitScript
{
public:
    farsight_unit_script() : UnitScript("farsight_unit_script") { }

    void OnCombatLog(Unit* source, Unit* target, CombatLogEntry const& entry) override
    {
        Core& core = Core::Instance();
        if (!core.Combat().Running() || !core.Active())
            return;
        ScopedCost farsightCost(core);
        core.Combat().Record(source, target, entry);
    }
};

void AddSC_mod_farsight()
{
    new farsight_world_script();
    new farsight_player_script();
    new farsight_unit_script();
}
