/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

/*
 * Domination Point (Horde, map 1102, scenario 201, LFG 595) and Lion's Landing (Alliance, map 1103, scenario 184,
 * LFG 590): the Krasarang beach-head scenarios. No source has a script for them (LoA, pandaria and TrinityCore leave
 * the maps unscripted), so this one is written from the client data alone and is partly MADE UP:
 *  - The seven steps, their titles and their criteria trees are the client's (ScenarioStep.dbc, CriteriaTree.dbc).
 *  - What completes each criterion is chosen from the creatures spawned on the maps (world_dev):
 *      0 The Flight Master   talk to the flight master
 *      1 (Death on the Docks / A.C.E.s High)  reach the first leader (within 30 yd)
 *      2 Reclaim the Court!  every spawn of three enemy officers' entries dead (one criterion each)
 *      3 The Warlord / The High Marshal  reach the second leader (25 yd), then beat the wave that attacks him
 *      4 Legwork             talk to three NPCs (one criterion each)
 *      5 Setting Up          click the three "Place ... Here!" spots (bombs, boomsticks, rockets)
 *      6 Hold the Line!      three waves of six attackers, then their commander (six times the health)
 *  - Finishing it completes the LFG dungeon (rewards from lfg_dungeon_rewards).
 */

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "InstanceScript.h"
#include "ScenarioMgr.h"
#include "Player.h"
#include "TemporarySummon.h"
#include <set>

namespace KrasarangBeach
{
    enum Steps
    {
        STEP_FLIGHT_MASTER,
        STEP_FIRST_LEADER,
        STEP_RECLAIM_THE_COURT,
        STEP_SECOND_LEADER,
        STEP_LEGWORK,
        STEP_SETTING_UP,
        STEP_HOLD_THE_LINE,
        STEP_DONE,
    };

    enum Misc
    {
        DATA_INTERACT       = 1,  // SetData(DATA_INTERACT, creature entry) from the helper's gossip
        DATA_STEP           = 2,
    };

    uint32 const WAVE_SIZE = 6;

    struct Criterion
    {
        uint32 Entry;
        uint32 Tree;
    };

    struct BeachConfig
    {
        uint32 MapId, ScenarioId, LfgId;
        Criterion FlightMaster;          // step 0
        Criterion FirstLeader;           // step 1
        Criterion Court[3];              // step 2
        uint32 SecondLeader, ApproachTree, RepelTree;   // step 3
        Criterion Legwork[3];            // step 4
        Criterion Weapons[3];            // step 5
        uint32 WaveTrees[3];             // step 6
        Criterion Commander;
        uint32 Wave[WAVE_SIZE];
        float WaveX, WaveY, WaveZ;
    };

    BeachConfig const DominationPoint =
    {
        1102, 201, 595,
        { 68998, 31476 },                                              // Kromthar
        { 68997, 31478 },                                              // General Nazgrim
        { { 67690, 31480 }, { 67550, 31481 }, { 67530, 31482 } },      // Thaumaturge Moonspire, Priestess Laralla, Joan Lorraine
        69002, 31484, 31485,                                           // Warlord Bloodhilt
        { { 69001, 31487 }, { 69000, 31488 }, { 68999, 31489 } },      // Shokia, Shademaster Kiryn, Rivett Clutchpop
        { { 68884, 31493 }, { 68885, 31491 }, { 68886, 31492 } },      // bombs (135654), boomsticks (135655), rockets (135656)
        { 31495, 31496, 31497 },
        { 67305, 31498 },                                              // Knight of the Lion leads the last attack
        { 67811, 67811, 67811, 67811, 69006, 69005 },                  // Lion's Footman x4, Vindicator, Arcanist
        -2030.0f, 2420.0f, 4.66f,                                      // the Alliance officers' corner of the court
    };

    BeachConfig const LionsLanding =
    {
        1103, 184, 590,
        { 68226, 31197 },                                              // Daggin Windbeard
        { 68685, 31203 },                                              // Admiral Taylor
        { { 68640, 31285 }, { 68508, 31284 }, { 67920, 31286 } },      // Bloodhilt Lightsworn, Earth-Singers, Uduji Hexers
        68851, 31289, 31290,                                           // High Marshal Twinbraid
        { { 68870, 31297 }, { 68883, 31298 }, { 68685, 31299 } },      // Mishka, Sully "The Pickle" McLeary, Admiral Taylor
        { { 68884, 31301 }, { 68885, 31302 }, { 68886, 31303 } },
        { 31292, 31293, 31294 },
        { 68639, 31295 },                                              // Bloodhilt Battlemage leads the last attack
        { 67814, 67814, 67814, 67814, 67430, 68669 },                  // Bloodhilt Grunt x4, Uduji Berserker, S.H.A.R.K. Rocketeer
        -905.0f, -998.0f, 10.01f,                                      // the Dreadguard Cavalry's spot
    };
}

using namespace KrasarangBeach;

struct instance_krasarang_beach_InstanceScript : public InstanceScript
{
    instance_krasarang_beach_InstanceScript(Map* map, BeachConfig const& config) : InstanceScript(map), cfg(config),
        step(STEP_FLIGHT_MASTER), done(0), approached(false), wave(0), waveTimer(0), checkTimer(1000), commanderGuid(0)
    {
    }

    void OnPlayerEnter(Player* player) override
    {
        SendState(player);
    }

    void OnCreatureCreate(Creature* creature) override
    {
        spawned[creature->GetEntry()].push_back(creature->GetGUID());
    }

    void SetData(uint32 type, uint32 data) override
    {
        if (type != DATA_INTERACT)
            return;

        switch (step)
        {
            case STEP_FLIGHT_MASTER:
                if (data == cfg.FlightMaster.Entry)
                {
                    Mark(0, cfg.FlightMaster.Tree);
                    Advance();
                }
                break;
            case STEP_LEGWORK:
                for (uint32 i = 0; i < 3; ++i)
                    if (data == cfg.Legwork[i].Entry)
                        Mark(i, cfg.Legwork[i].Tree);
                if (done == 7)
                    Advance();
                break;
            case STEP_SETTING_UP:
                for (uint32 i = 0; i < 3; ++i)
                    if (data == cfg.Weapons[i].Entry)
                        Mark(i, cfg.Weapons[i].Tree);
                if (done == 7)
                    Advance();
                break;
            default:
                break;
        }
    }

    uint32 GetData(uint32 type) const override
    {
        return type == DATA_STEP ? step : 0;
    }

    void OnUnitDeath(Unit* unit) override
    {
        Creature* creature = unit->ToCreature();
        if (!creature)
            return;

        if (step == STEP_RECLAIM_THE_COURT)
        {
            CheckCourt();
            return;
        }

        uint64 guid = creature->GetGUID();
        if (step == STEP_HOLD_THE_LINE && guid == commanderGuid)
        {
            Mark(3, cfg.Commander.Tree);
            Finish();
            return;
        }

        if (!waveGuids.erase(guid) || !waveGuids.empty())
            return;

        if (step == STEP_SECOND_LEADER)
        {
            Mark(1, cfg.RepelTree);
            Advance();
        }
        else if (step == STEP_HOLD_THE_LINE)
        {
            Mark(wave, cfg.WaveTrees[wave]);
            ++wave;
            waveTimer = 8 * IN_MILLISECONDS;
        }
    }

    void Update(uint32 diff) override
    {
        if (waveTimer)
        {
            if (waveTimer <= diff)
            {
                waveTimer = 0;
                if (step == STEP_HOLD_THE_LINE)
                {
                    if (wave < 3)
                        SpawnWave();
                    else if (!commanderGuid)
                        SpawnCommander();
                }
            }
            else
                waveTimer -= diff;
        }

        if (checkTimer > diff)
        {
            checkTimer -= diff;
            return;
        }
        checkTimer = 1000;

        if (step == STEP_FIRST_LEADER && PlayerNear(cfg.FirstLeader.Entry, 30.0f))
        {
            Mark(0, cfg.FirstLeader.Tree);
            Advance();
        }
        else if (step == STEP_SECOND_LEADER && !approached && PlayerNear(cfg.SecondLeader, 25.0f))
        {
            approached = true;
            Mark(0, cfg.ApproachTree);
            SpawnWave();
        }
    }

private:
    BeachConfig const& cfg;
    uint32 step;
    uint32 done;                // completed criteria of the current step (bits)
    bool approached;
    uint32 wave;
    uint32 waveTimer;
    uint32 checkTimer;
    uint64 commanderGuid;
    std::map<uint32, std::vector<uint64>> spawned;
    std::set<uint64> waveGuids;

    void SendState(Player* player)
    {
        if (step >= STEP_DONE)
            return;
        sScenarioMgr->SendScenarioState(player, cfg.MapId, int32(step), 0, 0, cfg.ScenarioId);
    }

    void Mark(uint32 bit, uint32 tree)
    {
        if (done & (1 << bit))
            return;
        done |= 1 << bit;
        for (auto&& itr : instance->GetPlayers())
            if (Player* player = itr.GetSource())
                sScenarioMgr->SendScenarioState(player, cfg.MapId, int32(step), 0, tree, cfg.ScenarioId);
    }

    void Advance()
    {
        ++step;
        done = 0;
        for (auto&& itr : instance->GetPlayers())
            if (Player* player = itr.GetSource())
                SendState(player);

        if (step == STEP_RECLAIM_THE_COURT)
            CheckCourt();
        else if (step == STEP_HOLD_THE_LINE)
            waveTimer = 10 * IN_MILLISECONDS;
    }

    void Finish()
    {
        step = STEP_DONE;
        DoFinishLFGDungeon(cfg.LfgId);
    }

    bool AllDead(uint32 entry)
    {
        for (uint64 guid : spawned[entry])
            if (Creature* creature = instance->GetCreature(guid))
                if (creature->IsAlive())
                    return false;
        return true;
    }

    void CheckCourt()
    {
        for (uint32 i = 0; i < 3; ++i)
            if (AllDead(cfg.Court[i].Entry))
                Mark(i, cfg.Court[i].Tree);
        if (done == 7)
            Advance();
    }

    Creature* FindFirst(uint32 entry)
    {
        for (uint64 guid : spawned[entry])
            if (Creature* creature = instance->GetCreature(guid))
                if (creature->IsAlive())
                    return creature;
        return nullptr;
    }

    bool PlayerNear(uint32 entry, float dist)
    {
        Creature* target = FindFirst(entry);
        if (!target)
            return false;
        for (auto&& itr : instance->GetPlayers())
            if (Player* player = itr.GetSource())
                if (player->IsAlive() && player->IsWithinDistInMap(target, dist))
                    return true;
        return false;
    }

    // Attackers appear at the wave spot and march on the leader this step defends.
    void SpawnWave()
    {
        Creature* leader = FindFirst(cfg.SecondLeader);
        if (!leader)
            return;

        waveGuids.clear();
        for (uint32 i = 0; i < WAVE_SIZE; ++i)
        {
            float angle = 2 * float(M_PI) * i / WAVE_SIZE;
            if (TempSummon* attacker = leader->SummonCreature(cfg.Wave[i], cfg.WaveX + 3.0f * std::cos(angle), cfg.WaveY + 3.0f * std::sin(angle), cfg.WaveZ, 0.0f,
                TempSummonType::TEMPSUMMON_CORPSE_TIMED_DESPAWN, 30 * IN_MILLISECONDS))
            {
                waveGuids.insert(attacker->GetGUID());
                attacker->SetHomePosition(leader->GetPositionX(), leader->GetPositionY(), leader->GetPositionZ(), leader->GetOrientation());
                attacker->GetMotionMaster()->MovePoint(1, leader->GetPositionX(), leader->GetPositionY(), leader->GetPositionZ());
            }
        }
    }

    void SpawnCommander()
    {
        Creature* leader = FindFirst(cfg.SecondLeader);
        if (!leader)
            return;

        if (TempSummon* commander = leader->SummonCreature(cfg.Commander.Entry, cfg.WaveX, cfg.WaveY, cfg.WaveZ, 0.0f,
            TempSummonType::TEMPSUMMON_CORPSE_TIMED_DESPAWN, 60 * IN_MILLISECONDS))
        {
            commanderGuid = commander->GetGUID();
            commander->SetMaxHealth(commander->GetMaxHealth() * 6);
            commander->SetFullHealth();
            commander->SetHomePosition(leader->GetPositionX(), leader->GetPositionY(), leader->GetPositionZ(), leader->GetOrientation());
            commander->GetMotionMaster()->MovePoint(1, leader->GetPositionX(), leader->GetPositionY(), leader->GetPositionZ());
        }
    }
};

class instance_domination_point_scenario : public InstanceMapScript
{
public:
    instance_domination_point_scenario() : InstanceMapScript("instance_domination_point_scenario", 1102) { }

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new instance_krasarang_beach_InstanceScript(map, DominationPoint);
    }
};

class instance_lions_landing_scenario : public InstanceMapScript
{
public:
    instance_lions_landing_scenario() : InstanceMapScript("instance_lions_landing_scenario", 1103) { }

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new instance_krasarang_beach_InstanceScript(map, LionsLanding);
    }
};

// Flight masters, report givers and Rivett's or Sully's weapon spots in both scenarios. Outside the two scenario maps
// (Daggin Windbeard and others also stand in Krasarang) the normal gossip is used.
class npc_krasarang_beach_helper : public CreatureScript
{
public:
    npc_krasarang_beach_helper() : CreatureScript("npc_krasarang_beach_helper") { }

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        uint32 map = creature->GetMapId();
        InstanceScript* instance = creature->GetInstanceScript();
        if ((map != 1102 && map != 1103) || !instance)
            return false;

        instance->SetData(DATA_INTERACT, creature->GetEntry());
        if (creature->IsQuestGiver())
            return false;

        player->PlayerTalkClass->ClearMenus();
        player->CLOSE_GOSSIP_MENU();
        return true;
    }
};

void AddSC_instance_krasarang_beach()
{
    new instance_domination_point_scenario();
    new instance_lions_landing_scenario();
    new npc_krasarang_beach_helper();
}
