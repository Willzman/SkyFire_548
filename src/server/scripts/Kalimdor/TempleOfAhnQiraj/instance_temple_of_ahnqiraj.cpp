/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

/* ScriptData
SDName: Instance_Temple_of_Ahnqiraj
SD%Complete: 80
SDComment:
SDCategory: Temple of Ahn'Qiraj
EndScriptData */

#include "ScriptMgr.h"
#include "InstanceScript.h"
#include "temple_of_ahnqiraj.h"

// Doors that open for good once their boss is dead (TrinityCore's AQ40 door data). The door after Sartura and
// Huhuran (180634) is spawned open. Boss state 1 is Skeram (his BossAI id); 2 is the Twin Emperors.
enum AQ40Doors
{
    BOSS_AQ40_SKERAM        = DATA_SKERAM,
    BOSS_AQ40_TWIN_EMPERORS = 2,
    AQ40_BOSS_COUNT         = 3,

    GO_AQ40_DOOR_TWINS      = 180635,
    GO_AQ40_DOOR_SKERAM     = 180636
};

DoorData const aq40DoorData[] =
{
    { GO_AQ40_DOOR_SKERAM, BOSS_AQ40_SKERAM,        DOOR_TYPE_PASSAGE, BOUNDARY_NONE },
    { GO_AQ40_DOOR_TWINS,  BOSS_AQ40_TWIN_EMPERORS, DOOR_TYPE_PASSAGE, BOUNDARY_NONE },
    { 0,                   0,                       DOOR_TYPE_ROOM,    BOUNDARY_NONE }
};

class instance_temple_of_ahnqiraj : public InstanceMapScript
{
    public:
        instance_temple_of_ahnqiraj() : InstanceMapScript("instance_temple_of_ahnqiraj", 531) { }

        InstanceScript* GetInstanceScript(InstanceMap* map) const OVERRIDE
        {
            return new instance_temple_of_ahnqiraj_InstanceMapScript(map);
        }

        struct instance_temple_of_ahnqiraj_InstanceMapScript : public InstanceScript
        {
            instance_temple_of_ahnqiraj_InstanceMapScript(Map* map) : InstanceScript(map)
            {
                SetBossNumber(AQ40_BOSS_COUNT);
                LoadDoorData(aq40DoorData);
            }

            void OnGameObjectCreate(GameObject* go) OVERRIDE
            {
                switch (go->GetEntry())
                {
                    case GO_AQ40_DOOR_SKERAM:
                    case GO_AQ40_DOOR_TWINS:
                        AddDoor(go, true);
                        break;
                }
            }

            void OnGameObjectRemove(GameObject* go) OVERRIDE
            {
                switch (go->GetEntry())
                {
                    case GO_AQ40_DOOR_SKERAM:
                    case GO_AQ40_DOOR_TWINS:
                        AddDoor(go, false);
                        break;
                }
            }

            // Skeram's and the Twins' scripts don't report their deaths, so the instance notes them here.
            void OnUnitDeath(Unit* unit) OVERRIDE
            {
                Creature* creature = unit->ToCreature();
                if (!creature || creature->IsSummon())
                    return;

                switch (creature->GetEntry())
                {
                    case NPC_SKERAM:
                        SetBossState(BOSS_AQ40_SKERAM, DONE);
                        break;
                    case NPC_VEKLOR:
                    case NPC_VEKNILASH:
                        SetBossState(BOSS_AQ40_TWIN_EMPERORS, DONE);
                        break;
                }
            }

            //If Vem is dead...
            bool IsBossDied[3];

            //Storing Skeram, Vem and Kri.
            uint64 SkeramGUID;
            uint64 VemGUID;
            uint64 KriGUID;
            uint64 VeklorGUID;
            uint64 VeknilashGUID;
            uint64 ViscidusGUID;

            uint32 BugTrioDeathCount;

            uint32 CthunPhase;

            void Initialize() OVERRIDE
            {
                IsBossDied[0] = false;
                IsBossDied[1] = false;
                IsBossDied[2] = false;

                SkeramGUID = 0;
                VemGUID = 0;
                KriGUID = 0;
                VeklorGUID = 0;
                VeknilashGUID = 0;
                ViscidusGUID = 0;

                BugTrioDeathCount = 0;

                CthunPhase = 0;
            }

            void OnCreatureCreate(Creature* creature) OVERRIDE
            {
                switch (creature->GetEntry())
                {
                case NPC_SKERAM:
                    SkeramGUID = creature->GetGUID();
                    break;
                case NPC_VEM:
                    VemGUID = creature->GetGUID();
                    break;
                case NPC_KRI:
                    KriGUID = creature->GetGUID();
                    break;
                case NPC_VEKLOR:
                    VeklorGUID = creature->GetGUID();
                    break;
                case NPC_VEKNILASH:
                    VeknilashGUID = creature->GetGUID();
                    break;
                case NPC_VISCIDUS:
                    ViscidusGUID = creature->GetGUID();
                    break;
                }
            }

            bool IsEncounterInProgress() const OVERRIDE
            {
                //not active in AQ40
                return false;
            }

            uint32 GetData(uint32 type) const OVERRIDE
            {
                switch (type)
                {
                case DATA_VEMISDEAD:
                    if (IsBossDied[0])
                        return 1;
                    break;

                case DATA_VEKLORISDEAD:
                    if (IsBossDied[1])
                        return 1;
                    break;

                case DATA_VEKNILASHISDEAD:
                    if (IsBossDied[2])
                        return 1;
                    break;

                case DATA_BUG_TRIO_DEATH:
                    return BugTrioDeathCount;

                case DATA_CTHUN_PHASE:
                    return CthunPhase;
                }
                return 0;
            }

            uint64 GetData64(uint32 identifier) const OVERRIDE
            {
                switch (identifier)
                {
                case DATA_SKERAM:
                    return SkeramGUID;
                case DATA_VEM:
                    return VemGUID;
                case DATA_KRI:
                    return KriGUID;
                case DATA_VEKLOR:
                    return VeklorGUID;
                case DATA_VEKNILASH:
                    return VeknilashGUID;
                case DATA_VISCIDUS:
                    return ViscidusGUID;
                }
                return 0;
            }                                                       // end GetData64

            void SetData(uint32 type, uint32 data) OVERRIDE
            {
                switch (type)
                {
                case DATA_VEM_DEATH:
                    IsBossDied[0] = true;
                    break;

                case DATA_BUG_TRIO_DEATH:
                    ++BugTrioDeathCount;
                    break;

                case DATA_VEKLOR_DEATH:
                    IsBossDied[1] = true;
                    break;

                case DATA_VEKNILASH_DEATH:
                    IsBossDied[2] = true;
                    break;

                case DATA_CTHUN_PHASE:
                    CthunPhase = data;
                    break;
                }
            }
        };
};

void AddSC_instance_temple_of_ahnqiraj()
{
    new instance_temple_of_ahnqiraj();
}
