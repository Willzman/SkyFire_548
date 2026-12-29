/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SF_BATTLEGROUND_VOP_H
#define SF_BATTLEGROUND_VOP_H

#include "Battleground.h"

#define BG_VOP_MAX_TEAM_SCORE 1600

enum BG_VOP_Spells
{
    BG_VOP_SPELL_ORB_PICKED_UP_1 = 121164,
    BG_VOP_SPELL_ORB_PICKED_UP_2 = 121175,
    BG_VOP_SPELL_ORB_PICKED_UP_3 = 121176,
    BG_VOP_SPELL_ORB_PICKED_UP_4 = 121177,

    BG_VOP_SPELL_ORB_AURA_1 = 121217,
    BG_VOP_SPELL_ORB_AURA_2 = 121219,
    BG_VOP_SPELL_ORB_AURA_3 = 121220,
    BG_VOP_SPELL_ORB_AURA_4 = 121221,

    BG_VOP_SPELL_ALLIANCE_INSIGNIA = 131527,
    BG_VOP_SPELL_HORDE_INSIGNIA = 131528,
    BG_VOP_SPELL_KILL_POINTS = 112910        // "+10 Victory Points!"
};

enum BG_VOP_Objects
{
    BG_VOP_OBJECT_DOOR_A = 0,
    BG_VOP_OBJECT_DOOR_H = 1,
    BG_VOP_OBJECT_ORB_1 = 2,
    BG_VOP_OBJECT_ORB_2 = 3,
    BG_VOP_OBJECT_ORB_3 = 4,
    BG_VOP_OBJECT_ORB_4 = 5,
    BG_VOP_OBJECT_BUFF_NORTH = 6,
    BG_VOP_OBJECT_BUFF_SOUTH = 7,
    BG_VOP_OBJECT_MAX = 8
};

enum BG_VOP_Creatures
{
    BG_VOP_CREATURE_ORB_AURA_1 = 0,
    BG_VOP_CREATURE_ORB_AURA_2 = 1,
    BG_VOP_CREATURE_ORB_AURA_3 = 2,
    BG_VOP_CREATURE_ORB_AURA_4 = 3,
    BG_VOP_CREATURE_SPIRIT_1 = 4,
    BG_VOP_CREATURE_SPIRIT_2 = 5,
    BG_VOP_CREATURE_MAX = 6
};

enum BG_VOP_Objets_Entry
{
    BG_VOP_OBJECT_DOOR_ENTRY = 213172,
    BG_VOP_OBJECT_ORB_1_ENTRY = 212091,
    BG_VOP_OBJECT_ORB_2_ENTRY = 212092,
    BG_VOP_OBJECT_ORB_3_ENTRY = 212093,
    BG_VOP_OBJECT_ORB_4_ENTRY = 212094,
};
enum BG_VOP_WorldStates
{
    BG_VOP_OP_RESOURCES_MAX = 1780,
    BG_VOP_OP_RESOURCES_A = 6303,
    BG_VOP_OP_RESOURCES_H = 6304,
    BG_VOP_OP_ORB_BLUE = 6714, // then purple, green, orange: 1 = on its stand
};

// Each orb pays its carrier's team every 5 seconds, more the closer the carrier is to the
// middle: outside the temple, inside it, in the centre.
const uint32 BG_VOP_ORB_COUNT = 4;
const uint32 BG_VOP_ORB_TICK = 5000;
const uint32 BG_VOP_ORB_POINTS[3] = { 3, 4, 5 };
const uint32 BG_VOP_ORB_POINT_SPELLS[3] = { 112912, 112913, 112914 }; // "+3 Victory Points!"

const uint32 BG_VOP_PK_VP = 10;
const uint32 BG_VOP_SOUND_ORB = 8174;

struct BattlegroundVOPScore : public BattlegroundScore
{
    BattlegroundVOPScore() : OrbControl(0), OrbScore(0) { }
    ~BattlegroundVOPScore() { }
    uint32 OrbControl;
    uint32 OrbScore;
};

class BattlegroundVOP : public Battleground
{
public:
    BattlegroundVOP();
    ~BattlegroundVOP() { }

    /* inherited from BattlegroundClass */
    void AddPlayer(Player* player) OVERRIDE;
    void StartingEventCloseDoors() OVERRIDE;
    void StartingEventOpenDoors() OVERRIDE;
    /* Battleground Events */
    void EventPlayerClickedOnFlag(Player* Source, GameObject* target_obj) OVERRIDE;
    void RemovePlayer(Player* player, uint64 guid, uint32 team) OVERRIDE;
    void HandleKillPlayer(Player* player, Player* killer) OVERRIDE;
    WorldSafeLocsEntry const* GetClosestGraveYard(Player* player) OVERRIDE;
    bool SetupBattleground() OVERRIDE;
    void Reset() OVERRIDE;
    void UpdateTeamScore(uint32 Team);
    void EndBattleground(uint32 winner);
    void UpdatePlayerScore(Player* Source, uint32 type, uint32 value, bool doAddHonor = true) OVERRIDE;
    void FillInitialWorldStates(WorldStateBuilder& builder) OVERRIDE;
    uint32 GetPrematureWinner() OVERRIDE;
    void PostUpdateImpl(uint32 diff) OVERRIDE;

    // Who carries orb 0-3 (blue, purple, green, orange), 0 when it is on its stand.
    uint64 GetOrbKeeper(uint32 orb) const { return orb < BG_VOP_ORB_COUNT ? m_OrbKeeper[orb] : 0; }
    // The carrier lost its orb (death, leaving, the aura gone): back on its stand.
    void ReleaseOrb(Player* player);

private:
    void AddPoints(Player* player, uint32 points);

    uint64 m_OrbKeeper[BG_VOP_ORB_COUNT] = { };
    uint32 m_OrbTimer[BG_VOP_ORB_COUNT] = { };
    uint32 m_HonorScoreTics[BG_TEAMS_COUNT] = { };
    uint32 m_HonorTics = 260;
};

#endif
