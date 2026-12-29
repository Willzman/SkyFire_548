/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "BattlegroundMgr.h"
#include "BattlegroundVOP.h"
#include "Creature.h"
#include "Language.h"
#include "Object.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "World.h"
#include "WorldPacket.h"
#include <cmath>

namespace
{
    // By orb: blue, purple, green, orange (the object entries follow each other).
    float const ORB_POSITIONS[BG_VOP_ORB_COUNT][4] =
    {
        { 1716.83f, 1249.93f, 13.5706f, 4.71397f },
        { 1850.26f, 1416.77f, 13.5709f, 1.56061f },
        { 1716.78f, 1416.64f, 13.5709f, 1.57239f },
        { 1850.29f, 1250.31f, 13.5708f, 4.70848f }
    };
    uint32 const ORB_SPELLS[BG_VOP_ORB_COUNT] = { BG_VOP_SPELL_ORB_PICKED_UP_1, BG_VOP_SPELL_ORB_PICKED_UP_2,
        BG_VOP_SPELL_ORB_PICKED_UP_3, BG_VOP_SPELL_ORB_PICKED_UP_4 };
    uint32 const ORB_AURAS[BG_VOP_ORB_COUNT] = { BG_VOP_SPELL_ORB_AURA_1, BG_VOP_SPELL_ORB_AURA_2,
        BG_VOP_SPELL_ORB_AURA_3, BG_VOP_SPELL_ORB_AURA_4 };
    int32 const ORB_TAKEN[BG_VOP_ORB_COUNT] = { LANG_BG_VOP_TAKEN_BLUE, LANG_BG_VOP_TAKEN_PURPLE,
        LANG_BG_VOP_TAKEN_GREEN, LANG_BG_VOP_TAKEN_ORANGE };
    int32 const ORB_DROPPED[BG_VOP_ORB_COUNT] = { LANG_BG_VOP_DROPPED_BLUE, LANG_BG_VOP_DROPPED_PURPLE,
        LANG_BG_VOP_DROPPED_GREEN, LANG_BG_VOP_DROPPED_ORANGE };

    // The boxes of the area triggers 7735 (the sunken centre) and 7734 (the temple). Read from the
    // position, not from the triggers the client sends: those only say "crossed".
    uint32 ZoneOf(Player const* player)
    {
        float const x = std::fabs(player->GetPositionX() - 1783.2f);
        float const y = std::fabs(player->GetPositionY() - 1333.4f);
        float const z = player->GetPositionZ();
        if (x <= 33.0f && y <= 45.5f && z >= 4.0f && z <= 9.8f)
            return 2;
        return x <= 72.5f && y <= 89.0f ? 1 : 0;
    }
}

BattlegroundVOP::BattlegroundVOP()
{
    m_BuffChange = true;
    BgObjects.resize(BG_VOP_OBJECT_MAX);
    BgCreatures.resize(BG_VOP_CREATURE_MAX);

    StartMessageIds[BG_STARTING_EVENT_FIRST] = LANG_BG_VOP_START_TWO_MINUTES;
    StartMessageIds[BG_STARTING_EVENT_SECOND] = LANG_BG_VOP_START_ONE_MINUTE;
    StartMessageIds[BG_STARTING_EVENT_THIRD] = LANG_BG_VOP_START_HALF_MINUTE;
    StartMessageIds[BG_STARTING_EVENT_FOURTH] = LANG_BG_VOP_HAS_BEGUN;
}

void BattlegroundVOP::PostUpdateImpl(uint32 diff)
{
    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT && GetStatus() == STATUS_IN_PROGRESS; ++orb)
    {
        if (!m_OrbKeeper[orb])
            continue;
        m_OrbTimer[orb] += diff;
        if (m_OrbTimer[orb] < BG_VOP_ORB_TICK)
            continue;
        m_OrbTimer[orb] -= BG_VOP_ORB_TICK;
        Player* player = ObjectAccessor::FindPlayer(m_OrbKeeper[orb]);
        if (!player)
            continue;
        uint32 const zone = ZoneOf(player);
        player->CastSpell(player, BG_VOP_ORB_POINT_SPELLS[zone], true);
        AddPoints(player, BG_VOP_ORB_POINTS[zone]);
    }
}

void BattlegroundVOP::AddPoints(Player* player, uint32 points)
{
    if (GetStatus() != STATUS_IN_PROGRESS)
        return;

    TeamId const team = GetTeamIndexByTeamId(player->GetBGTeam());
    m_TeamScores[team] = std::min<int32>(m_TeamScores[team] + points, BG_VOP_MAX_TEAM_SCORE);
    UpdatePlayerScore(player, SCORE_ORB_SCORE, points);

    m_HonorScoreTics[team] += points;
    if (m_HonorScoreTics[team] >= m_HonorTics)
    {
        RewardHonorToTeam(GetBonusHonorFromKill(1), player->GetBGTeam());
        m_HonorScoreTics[team] -= m_HonorTics;
    }

    UpdateWorldState(team == TEAM_ALLIANCE ? BG_VOP_OP_RESOURCES_A : BG_VOP_OP_RESOURCES_H, m_TeamScores[team]);
    if (m_TeamScores[team] >= BG_VOP_MAX_TEAM_SCORE)
        EndBattleground(player->GetBGTeam());
}

void BattlegroundVOP::StartingEventCloseDoors()
{
    SpawnBGObject(BG_VOP_OBJECT_DOOR_A, RESPAWN_IMMEDIATELY);
    SpawnBGObject(BG_VOP_OBJECT_DOOR_H, RESPAWN_IMMEDIATELY);

    DoorClose(BG_VOP_OBJECT_DOOR_A);
    DoorClose(BG_VOP_OBJECT_DOOR_H);
}

void BattlegroundVOP::StartingEventOpenDoors()
{
    DoorOpen(BG_VOP_OBJECT_DOOR_A);
    DoorOpen(BG_VOP_OBJECT_DOOR_H);

    for (uint32 i = BG_VOP_OBJECT_ORB_1; i < BG_VOP_OBJECT_MAX; ++i)
        SpawnBGObject(i, RESPAWN_IMMEDIATELY);
}

void BattlegroundVOP::RemovePlayer(Player* player, uint64 guid, uint32 /*team*/)
{
    if (player)
        ReleaseOrb(player);

    // Gone without a player object: the orb must not go with it.
    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
        if (m_OrbKeeper[orb] && m_OrbKeeper[orb] == guid)
        {
            m_OrbKeeper[orb] = 0;
            SpawnBGObject(BG_VOP_OBJECT_ORB_1 + orb, RESPAWN_IMMEDIATELY);
        }
}

void BattlegroundVOP::EventPlayerClickedOnFlag(Player* player, GameObject* target_obj)
{
    if (GetStatus() != STATUS_IN_PROGRESS || !player->IsWithinDistInMap(target_obj, 10.0f))
        return;

    uint32 const orb = target_obj->GetEntry() - BG_VOP_OBJECT_ORB_1_ENTRY;
    if (orb >= BG_VOP_ORB_COUNT || m_OrbKeeper[orb])
        return;

    for (uint64 const keeper : m_OrbKeeper)
        if (keeper == player->GetGUID())
            return;

    bool const alliance = player->GetBGTeam() == ALLIANCE;
    m_OrbKeeper[orb] = player->GetGUID();
    m_OrbTimer[orb] = 0;

    player->RemoveAurasWithInterruptFlags(AURA_INTERRUPT_FLAG_ENTER_PVP_COMBAT);
    player->CastSpell(player, alliance ? BG_VOP_SPELL_ALLIANCE_INSIGNIA : BG_VOP_SPELL_HORDE_INSIGNIA, true);
    player->CastSpell(player, ORB_SPELLS[orb], true);
    if (!player->HasAura(ORB_SPELLS[orb]))
    {
        m_OrbKeeper[orb] = 0;
        player->RemoveAurasDueToSpell(alliance ? BG_VOP_SPELL_ALLIANCE_INSIGNIA : BG_VOP_SPELL_HORDE_INSIGNIA);
        return;
    }

    SpawnBGObject(BG_VOP_OBJECT_ORB_1 + orb, RESPAWN_ONE_DAY);
    if (Creature* aura = GetBgMap()->GetCreature(BgCreatures[BG_VOP_CREATURE_ORB_AURA_1 + orb]))
        aura->RemoveAllAuras();

    PlaySoundToAll(BG_VOP_SOUND_ORB);
    SendMessageToAll(ORB_TAKEN[orb], alliance ? ChatMsg::CHAT_MSG_BG_SYSTEM_ALLIANCE : ChatMsg::CHAT_MSG_BG_SYSTEM_HORDE, player);
    UpdateWorldState(BG_VOP_OP_ORB_BLUE + orb, 0);
    UpdatePlayerScore(player, SCORE_ORB_CONTROL, 1);
}

void BattlegroundVOP::ReleaseOrb(Player* player)
{
    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
    {
        if (!m_OrbKeeper[orb] || m_OrbKeeper[orb] != player->GetGUID())
            continue;

        // First, as removing the aura calls this again.
        m_OrbKeeper[orb] = 0;
        player->RemoveAurasDueToSpell(ORB_SPELLS[orb]);
        player->RemoveAurasDueToSpell(BG_VOP_SPELL_ALLIANCE_INSIGNIA);
        player->RemoveAurasDueToSpell(BG_VOP_SPELL_HORDE_INSIGNIA);
        if (GetStatus() != STATUS_IN_PROGRESS)
            return;

        SpawnBGObject(BG_VOP_OBJECT_ORB_1 + orb, RESPAWN_IMMEDIATELY);
        if (Creature* aura = GetBgMap()->GetCreature(BgCreatures[BG_VOP_CREATURE_ORB_AURA_1 + orb]))
            aura->AddAura(ORB_AURAS[orb], aura);

        PlaySoundToAll(BG_VOP_SOUND_ORB);
        SendMessageToAll(ORB_DROPPED[orb], player->GetBGTeam() == ALLIANCE ? ChatMsg::CHAT_MSG_BG_SYSTEM_ALLIANCE
            : ChatMsg::CHAT_MSG_BG_SYSTEM_HORDE, player);
        UpdateWorldState(BG_VOP_OP_ORB_BLUE + orb, 1);
        return;
    }
}

bool BattlegroundVOP::SetupBattleground()
{
    // Doors
    if (!AddObject(BG_VOP_OBJECT_DOOR_A, BG_VOP_OBJECT_DOOR_ENTRY, 1783.84f, 1100.66f, 20.60f, 1.625020f, 0, 0, sin(1.625020f / 2), cos(1.625020f / 2), RESPAWN_IMMEDIATELY)
        || !AddObject(BG_VOP_OBJECT_DOOR_H, BG_VOP_OBJECT_DOOR_ENTRY, 1780.15f, 1570.22f, 24.59f, 4.711630f, 0, 0, sin(4.711630f / 2), cos(4.711630f / 2), RESPAWN_IMMEDIATELY))
    {
        SF_LOG_ERROR("battlegrounds", "BattlegroundVOP: Failed to spawn doors object. Battleground not created!");
        return false;
    }

    if (!AddSpiritGuide(BG_VOP_CREATURE_SPIRIT_1, 1892.61f, 1151.69f, 14.7160f, 2.523528f, ALLIANCE)
        || !AddSpiritGuide(BG_VOP_CREATURE_SPIRIT_2, 1672.40f, 1524.10f, 16.7387f, 6.032206f, HORDE))
    {
        SF_LOG_ERROR("battlegrounds", "BattlegroundVOP: Failed to spawn spirit guides. Battleground not created!");
        return false;
    }

    // Buffs
    if (!AddObject(BG_VOP_OBJECT_BUFF_NORTH, Buff_Entries[2], 1856.007935f, 1333.637392f, 10.554197f, 3.147876f, 0, 0, sin(3.147876f / 2), cos(3.147876f / 2), BUFF_RESPAWN_TIME)
        || !AddObject(BG_VOP_OBJECT_BUFF_SOUTH, Buff_Entries[2], 1710.443604f, 1333.375000f, 10.554073f, 0.002354f, 0, 0, sin(0.002354f / 2), cos(0.002354f / 2), BUFF_RESPAWN_TIME))
    {
        SF_LOG_ERROR("battlegrounds", "BattlegroundVOP: Failed to spawn buff object. Battleground not created!");
        return false;
    }

    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
    {
        float const* pos = ORB_POSITIONS[orb];
        if (!AddObject(BG_VOP_OBJECT_ORB_1 + orb, BG_VOP_OBJECT_ORB_1_ENTRY + orb, pos[0], pos[1], pos[2], pos[3], 0, 0,
            std::sin(pos[3] / 2), std::cos(pos[3] / 2), RESPAWN_ONE_DAY))
        {
            SF_LOG_ERROR("battlegrounds", "BattlegroundVOP: Failed to spawn ball object. Battleground not created!");
            return false;
        }

        if (Creature* trigger = AddCreature(WORLD_TRIGGER, BG_VOP_CREATURE_ORB_AURA_1 + orb, TEAM_NEUTRAL, pos[0], pos[1], pos[2], pos[3], RESPAWN_IMMEDIATELY))
            trigger->AddAura(ORB_AURAS[orb], trigger);
    }

    return true;
}

void BattlegroundVOP::EndBattleground(uint32 winner)
{
    // Win reward
    if (winner == ALLIANCE)
        RewardHonorToTeam(GetBonusHonorFromKill(1), ALLIANCE);
    if (winner == HORDE)
        RewardHonorToTeam(GetBonusHonorFromKill(1), HORDE);
    // Complete map reward
    RewardHonorToTeam(GetBonusHonorFromKill(1), ALLIANCE);
    RewardHonorToTeam(GetBonusHonorFromKill(1), HORDE);

    Battleground::EndBattleground(winner);
}

void BattlegroundVOP::Reset()
{
    //call parent's class reset
    Battleground::Reset();

    m_TeamScores[TEAM_ALLIANCE] = 0;
    m_TeamScores[TEAM_HORDE] = 0;
    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
    {
        m_OrbKeeper[orb] = 0;
        m_OrbTimer[orb] = 0;
    }
    m_HonorScoreTics[TEAM_ALLIANCE] = 0;
    m_HonorScoreTics[TEAM_HORDE] = 0;
    m_HonorTics = 260;
}

void BattlegroundVOP::AddPlayer(Player* player)
{
    Battleground::AddPlayer(player);
    //create score and add it to map
    BattlegroundVOPScore* sc = new BattlegroundVOPScore;
    PlayerScores[player->GetGUID()] = sc;
}

void BattlegroundVOP::HandleKillPlayer(Player* player, Player* killer)
{
    if (GetStatus() != STATUS_IN_PROGRESS)
        return;

    ReleaseOrb(player);

    Battleground::HandleKillPlayer(player, killer);

    // Not for a suicide or a team mate's doing.
    if (killer && killer->GetBGTeam() != player->GetBGTeam())
    {
        killer->CastSpell(killer, BG_VOP_SPELL_KILL_POINTS, true);
        AddPoints(killer, BG_VOP_PK_VP);
    }
}

void BattlegroundVOP::UpdatePlayerScore(Player* player, uint32 type, uint32 value, bool doAddHonor)
{
    BattlegroundScoreMap::iterator itr = PlayerScores.find(player->GetGUID());
    if (itr == PlayerScores.end())                         // player not found
        return;

    switch (type)
    {
        case SCORE_ORB_CONTROL:
            ((BattlegroundVOPScore*)itr->second)->OrbControl += value;
            break;
        case SCORE_ORB_SCORE:
            ((BattlegroundVOPScore*)itr->second)->OrbScore += value;
            break;
        default:
            Battleground::UpdatePlayerScore(player, type, value, doAddHonor);
            break;
    }
}

WorldSafeLocsEntry const* BattlegroundVOP::GetClosestGraveYard(Player* player)
{
    uint32 g_id = 0;

    // Before the gates open: the start area, or a death would let a player out early.
    bool const started = GetStatus() == STATUS_IN_PROGRESS;
    switch (player->GetBGTeam())
    {
        case ALLIANCE: g_id = started ? 3552 : 4059; break;
        case HORDE:    g_id = started ? 3553 : 4060; break;
        default:       return NULL;
    }

    WorldSafeLocsEntry const* entry = NULL;
    entry = sWorldSafeLocsStore.LookupEntry(g_id);

    if (!entry)
    {
        SF_LOG_ERROR("bg.battleground", "BattlegroundVOP: Not found the main team graveyard. Graveyard system isn't working!");
        return NULL;
    }

    //@TODO: check nearest gy.

    return entry;
}

void BattlegroundVOP::FillInitialWorldStates(WorldStateBuilder& builder)
{
    // Team scores
    builder.AppendState(BG_VOP_OP_RESOURCES_MAX, BG_VOP_MAX_TEAM_SCORE);
    //builder.AppendState(BG_VOP_OP_RESOURCES_WARNING, BG_VOP_WARNING_NEAR_VICTORY_SCORE);
    builder.AppendState(BG_VOP_OP_RESOURCES_A, m_TeamScores[TEAM_ALLIANCE]);
    builder.AppendState(BG_VOP_OP_RESOURCES_H, m_TeamScores[TEAM_HORDE]);
    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
        builder.AppendState(BG_VOP_OP_ORB_BLUE + orb, m_OrbKeeper[orb] ? 0 : 1);
}

uint32 BattlegroundVOP::GetPrematureWinner()
{
    if (GetTeamScore(TEAM_ALLIANCE) > GetTeamScore(TEAM_HORDE))
        return ALLIANCE;
    else if (GetTeamScore(TEAM_HORDE) > GetTeamScore(TEAM_ALLIANCE))
        return HORDE;

    return Battleground::GetPrematureWinner();
}
