/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - what a bot does inside a battleground or arena.
*
* Bots wait for the gates, then play the map's objective where they know it
* (flags in Warsong Gulch and Twin Peaks; bases in Arathi Basin and the Battle
* for Gilneas; towers and the flag in Eye of the Storm; graveyards, towers, the
* captain and the general in Alterac Valley; the siege of Strand of the Ancients is
* in PlayerbotAIStrand.cpp, the battlegrounds of Mists of Pandaria in
* PlayerbotAIBgPandaria.cpp), and otherwise go for the nearest
* enemy player and fight. The goals follow LoA-Pandaria-Playerbots'
* BattleGroundTactics (GPL v2), but the bot walks with mmaps instead of fixed
* routes and reads the map's state from the battleground's own objects.
* A bot that dies in a battleground releases to its graveyard and gets up
* there; in an arena it stays down until the match ends.
* Queueing and entering are BotBattlegrounds' job.
*/

#include "PlayerbotAI.h"
#include "BotAlteracValley.h"
#include "BotBgCalls.h"
#include "BotPvp.h"
#include "PlayerbotMgr.h"
#include "engine/BotMovement.h"
#include "rotations/BotRotation_Pvp.h"
#include "Battleground.h"
#include "Battlegrounds/Zones/BattlegroundAV.h"
#include "Creature.h"
#include "DBCStores.h"
#include "GameObject.h"
#include "Map.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "Spell.h"
#include "SpellMgr.h"
#include "WorldSession.h"
#include <algorithm>
#include <cmath>

namespace
{
    // Enemy players this close are fought; farther ones are walked toward.
    float const PVP_ENGAGE_RANGE = 40.0f;
    uint32 const PVP_ADVANCE_INTERVAL = 3 * IN_MILLISECONDS;
    uint32 const BG_RELEASE_MS = 5 * IN_MILLISECONDS;
    uint32 const BG_REVIVE_MS = 30 * IN_MILLISECONDS;
    // Farther than this the bot rides.
    float const BG_MOUNT_DIST = 80.0f;
    uint32 const BG_MOUNT_RETRY_MS = 20 * IN_MILLISECONDS;

    // Alterac Valley: where the attackers gather before a captain or general, how close
    // they then go before the fight starts, and how many it takes.
    float const AV_LEADER_GATHER_DIST = 60.0f;
    float const AV_LEADER_PULL_DIST = 30.0f;
    uint32 const AV_CAPTAIN_ATTACKERS = 4;
    uint32 const AV_GENERAL_ATTACKERS = 8;

    Battleground* BattlegroundOf(Player const* bot)
    {
        Map* map = bot->GetMap();
        if (!map || !map->IsBattlegroundOrArena())
            return nullptr;
        return static_cast<BattlegroundMap*>(map)->GetBG();
    }

    enum BgObjectiveMap : uint32
    {
        MAP_ALTERAC_VALLEY  = 30,
        MAP_STRAND          = 607,
        MAP_ISLE_OF_CONQUEST = 628,
        MAP_WARSONG_GULCH   = 489,
        MAP_ARATHI_BASIN    = 529,
        MAP_EYE_OF_STORM    = 566,
        MAP_TWIN_PEAKS      = 726,
        MAP_GILNEAS         = 761,
        MAP_EYE_OF_STORM_RATED = 968,
        MAP_SILVERSHARD     = 727,
        MAP_KOTMOGU         = 998,
        MAP_DEEPWIND        = 1105,
        MAP_DALARAN_SEWERS  = 617,
    };

    // What the client casts on a locked battleground object (a banner, the Netherstorm flag).
    uint32 const SPELL_BG_OPENING = 21651;
    // How far the bot looks for a flag on the ground.
    float const BG_DROPPED_FLAG_RANGE = 40.0f;

    // Warsong Gulch and Twin Peaks, per TeamId: that team's flag stand (its base, as an
    // index into the battleground's objects), the capture trigger there, and its flag
    // on the ground.
    struct FlagMap
    {
        uint32 map;
        uint32 stand[2];
        uint32 trigger[2];
        uint32 dropped[2];
        float hide[2][3][3]; // where its carrier waits while the own flag is away
    };
    // Hiding places from mod-playerbots (Warsong Gulch) and LoA-Pandaria-Playerbots (Twin Peaks).
    FlagMap const FLAG_MAPS[] =
    {
        { MAP_WARSONG_GULCH, { 10, 11 }, { 3646, 3647 }, { 179785, 179786 },
            { { { 1529.2f, 1456.5f, 353.0f }, { 1540.3f, 1476.0f, 352.7f }, { 1495.8f, 1466.8f, 352.4f } },
              { { 926.1f, 1460.6f, 346.1f }, { 925.2f, 1458.1f, 356.0f }, { 924.9f, 1423.7f, 345.5f } } } },
        { MAP_TWIN_PEAKS,    {  8,  9 }, { 5904, 5905 }, { 179785, 179786 },
            { { { 2101.1f, 183.7f, 43.7f }, { 2112.0f, 173.1f, 43.7f }, { 2114.4f, 213.1f, 43.7f } },
              { { 1596.5f, 334.9f, 1.4f }, { 1594.7f, 354.1f, 1.6f }, { 1576.0f, 362.7f, 1.9f } } } },
    };

    FlagMap const* FlagMapFor(uint32 mapId)
    {
        for (FlagMap const& fm : FLAG_MAPS)
            if (fm.map == mapId)
                return &fm;
        return nullptr;
    }

    // Arathi Basin and the Battle for Gilneas share the faction banners; the neutral
    // node banners differ.
    uint32 const BANNER_ALLIANCE = 180058;
    uint32 const BANNER_CONTESTED_ALLIANCE = 180059; // the Alliance is taking it
    uint32 const BANNER_HORDE = 180060;
    uint32 const BANNER_CONTESTED_HORDE = 180061;    // the Horde is taking it

    bool IsNeutralBanner(uint32 entry)
    {
        return (entry >= 180087 && entry <= 180091) || (entry >= 208779 && entry <= 208781);
    }

    // Eye of the Storm, per tower (Fel Reaver, Blood Elf, Draenei Ruins, Mage Tower):
    // the flag capture trigger, and the object indexes of the centre banners, the
    // capture point and the Netherstorm flag.
    uint32 const EY_TOWER_TRIGGER[4] = { 4514, 4476, 4518, 4516 };
    uint32 const EY_OBJECT_A_BANNER = 2;   // + 3 per tower
    uint32 const EY_OBJECT_H_BANNER = 14;  // + 3 per tower
    uint32 const EY_OBJECT_TOWER_CAP = 38; // + 1 per tower
    uint32 const EY_OBJECT_FLAG_STAND = 42;
    uint32 const EY_FLAG_DROPPED = 184142;

    GameObject* BgObject(Battleground* bg, uint32 index)
    {
        if (index >= bg->BgObjects.size() || !bg->BgObjects[index])
            return nullptr;
        return bg->GetBgMap()->GetGameObject(bg->BgObjects[index]);
    }

    bool IsUp(GameObject const* go)
    {
        return go && go->IsInWorld() && go->isSpawned();
    }

    TeamId BgTeamOf(Player const* bot)
    {
        return bot->GetBGTeam() == ALLIANCE ? TEAM_ALLIANCE : TEAM_HORDE;
    }

    // Spreads bots over jobs: 0 defends, 1 and 2 attack.
    uint32 BgRole(Player const* bot)
    {
        return GUID_LOPART(bot->GetGUID()) % 3;
    }

    // Power-ups, see Buff_Entries.
    float const POWER_UP_RANGE = 25.0f;
    float const POWER_UP_CARRIER_RANGE = 12.0f;
    uint32 const POWER_UP_CHECK = 1500;

    // Who carries a flag of the battleground (either team's, or Eye of the Storm's), an orb or a cart.
    bool IsBgFlagCarrier(Battleground* bg, Player const* player)
    {
        uint64 const guid = player->GetGUID();
        return bg->GetFlagPickerGUID(TEAM_ALLIANCE) == guid || bg->GetFlagPickerGUID(TEAM_HORDE) == guid
            || BotRotation::CarriesFlag(player);
    }

    // Start platforms that are navmesh islands: a small polygon group with no link to the field,
    // ending in a low edge 8-12 yd above it, where players jump down. Boxes (+1 yd), edges and
    // landing points from LoA-Pandaria-Playerbots (BGTactics::eyJumpDown, BgTacticsSM.cpp),
    // measured on the 5.4.8 navmeshes.
    struct Platform
    {
        uint32 map;
        float minX, maxX, minY, maxY, minZ, maxZ;
        float edge[3];
        float land[3];
    };
    Platform const PLATFORMS[] =
    {
        { MAP_EYE_OF_STORM, 2489.5f, 2564.0f, 1565.0f, 1628.5f, 1229.0f, 1265.0f, { 2492.3f, 1597.5f, 1232.4f }, { 2484.0f, 1593.0f, 1220.1f } },
        { MAP_EYE_OF_STORM, 1768.0f, 1841.5f, 1508.0f, 1570.5f, 1230.0f, 1265.0f, { 1839.2f, 1538.5f, 1232.1f }, { 1845.5f, 1533.5f, 1223.0f } },
        { MAP_SILVERSHARD, 819.0f, 876.0f, 112.0f, 172.0f, 325.5f, 334.0f, { 823.0f, 144.7f, 329.0f }, { 817.0f, 145.5f, 320.7f } },
        { MAP_SILVERSHARD, 605.0f, 663.0f, 194.0f, 254.0f, 325.5f, 334.0f, { 659.8f, 229.8f, 329.0f }, { 665.5f, 229.0f, 320.7f } },
        // Not islands but pipes; the water that flushes players out does not move bots.
        { MAP_DALARAN_SEWERS, 1195.0f, 1253.0f, 750.0f, 782.0f, 13.0f, 25.0f, { 1249.5f, 771.0f, 17.0f }, { 1268.0f, 773.5f, 7.3f } },
        { MAP_DALARAN_SEWERS, 1330.0f, 1390.0f, 799.0f, 832.0f, 13.0f, 25.0f, { 1333.8f, 811.0f, 17.3f }, { 1315.5f, 808.5f, 7.3f } },
    };
}

bool PlayerbotAI::IsInPvpMap() const
{
    return _bot && _bot->IsInWorld() && _bot->GetMap()->IsBattlegroundOrArena();
}

Unit* PlayerbotAI::SelectPvpTarget(float range) const
{
    if (!IsInPvpMap())
        return nullptr;

    // Whom the real players near the bot have targeted: help them.
    std::vector<uint64> playerTargets;
    // The map's own player list: safe to walk from this map's update thread.
    Map::PlayerList const& players = _bot->GetMap()->GetPlayers();
    for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        if (Player* player = itr->GetSource())
            if (player != _bot && player->GetBGTeam() == _bot->GetBGTeam() && player->GetTarget()
                && !sPlayerbotMgr->GetBotAI(player) && _bot->GetDistance(player) <= PVP_ENGAGE_RANGE)
                playerTargets.push_back(player->GetTarget());

    uint64 const current = _bot->GetVictim() ? _bot->GetVictim()->GetGUID() : _bot->GetTarget();
    Player* best = nullptr;
    float bestScore = 0.0f;
    for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
    {
        Player* player = itr->GetSource();
        if (!player || player == _bot || !player->IsInWorld() || !player->IsAlive())
            continue;
        float const dist = _bot->GetDistance(player);
        if (dist >= range || !_bot->IsValidAttackTarget(player) || !_bot->CanSeeOrDetect(player) || IsleApart(player))
            continue;

        // Leave a sheep alone: the first hit would wake it.
        if (BotRotation::IsSleeping(player))
            continue;

        BotPvp::Enemy enemy;
        enemy.distance = dist;
        enemy.carrier = BotRotation::CarriesFlag(player);
        // The rest only matters once it is close enough to fight.
        if (dist <= PVP_ENGAGE_RANGE)
        {
            enemy.healthPct = player->GetHealthPct();
            enemy.healer = BotRotation::IsHealerSpec(player);
            enemy.current = player->GetGUID() == current;
            enemy.attacksBot = player->GetVictim() == _bot;
            enemy.playerTarget = std::find(playerTargets.begin(), playerTargets.end(), player->GetGUID()) != playerTargets.end();
            enemy.attackers = uint32(player->getAttackers().size());
            enemy.immune = player->IsImmunedToDamage(SPELL_SCHOOL_MASK_NORMAL) && player->IsImmunedToDamage(SPELL_SCHOOL_MASK_MAGIC);
        }
        float const score = BotPvp::TargetScore(enemy);
        if (best && score >= bestScore)
            continue;
        bestScore = score;
        best = player;
    }
    return best;
}

bool PlayerbotAI::HandleBattleground(uint32 elapsed)
{
    if (!_bot || _clientControlled)
        return false;
    Battleground* bg = BattlegroundOf(_bot);
    if (!bg)
        return false;

    if (bg->GetMapId() == MAP_STRAND)
        return HandleStrand(bg, elapsed);

    // Behind the gates, and after the final whistle: stand and wait.
    if (bg->GetStatus() != STATUS_IN_PROGRESS)
    {
        _bgCastGuid = 0;
        return true;
    }

    if (!bg->isArena())
        BotBgCalls::Speak(_bot);

    // A banner or flag cast runs to its end: the rotation must not cut it short.
    if (_bgCastGuid)
    {
        if (BotMovement::IsCasting(_bot))
            return true;
        _bgCastGuid = 0;
    }

    // Off the start platform first (it has no path down).
    if (TryLeavePlatform(bg))
        return true;

    // A power-up on the way, before sitting down to eat.
    if (!bg->isArena() && !BotMovement::IsCasting(_bot)
        && (IsBgFlagCarrier(bg, _bot) || (!_bot->IsInCombat() && _bot->getAttackers().empty()))
        && TakePowerUp(bg, elapsed))
        return true;

    // A flag carrier runs for home even when hit.
    if (!bg->isArena() && HandleBgFlagCarrier(bg, elapsed))
        return true;

    // A leader left far behind (a death, a chase) is no longer the target.
    if ((bg->GetMapId() == MAP_ALTERAC_VALLEY || bg->GetMapId() == MAP_ISLE_OF_CONQUEST) && _forcedTargetGuid)
    {
        Unit* forced = GetForcedTarget();
        if (forced && forced->GetTypeId() == TypeID::TYPEID_UNIT && _bot->GetDistance(forced) > AV_LEADER_GATHER_DIST)
        {
            ClearForcedTarget();
            if (_bot->GetVictim() == forced)
                _bot->AttackStop();
        }
    }

    // A free orb is worth more than the fight: whoever is to fetch it goes, the others carry on.
    if (bg->GetMapId() == MAP_KOTMOGU && !BotMovement::IsCasting(_bot))
        if (GameObject* orb = KotmoguOrbFor(bg))
            return BgUseObject(orb, elapsed);

    if (bg->GetMapId() == MAP_ISLE_OF_CONQUEST)
        return HandleIsle(bg, elapsed);

    if (_bot->IsInCombat() || !_bot->getAttackers().empty() || NeedsRestPublic() || BotMovement::IsCasting(_bot))
        return false;

    _bgHold = false;
    if (!bg->isArena() && HandleBgObjective(bg, elapsed))
        return true;
    // On its post, or at a leader: do not run off to the nearest player.
    if (_bgHold)
        return false;

    Unit* enemy = SelectPvpTarget(100000.0f);
    if (!enemy || _bot->GetDistance(enemy) <= PVP_ENGAGE_RANGE)
        return false;

    _pvpAdvanceMs += elapsed;
    if (_pvpAdvanceMs < PVP_ADVANCE_INTERVAL
        && _bot->GetMotionMaster()->GetCurrentMovementGeneratorType() == POINT_MOTION_TYPE)
        return true;
    _pvpAdvanceMs = 0;

    BotMovement::MoveTo(_bot, enemy->GetPositionX(), enemy->GetPositionY(), enemy->GetPositionZ());
    return true;
}

bool PlayerbotAI::TryLeavePlatform(Battleground* bg)
{
    uint32 const mapId = bg->GetMapId() == MAP_EYE_OF_STORM_RATED ? uint32(MAP_EYE_OF_STORM) : bg->GetMapId();
    if (mapId != MAP_EYE_OF_STORM && mapId != MAP_SILVERSHARD && mapId != MAP_DALARAN_SEWERS)
        return false;

    // In the air: leave it alone until it lands. First of all, as the jump leaves the
    // platform's box half way down, and an order there (ride, walk) would cut it short.
    MovementGeneratorType const moveType = _bot->GetMotionMaster()->GetCurrentMovementGeneratorType();
    if (moveType == EFFECT_MOTION_TYPE)
        return true;

    float const x = _bot->GetPositionX(), y = _bot->GetPositionY(), z = _bot->GetPositionZ();
    for (Platform const& p : PLATFORMS)
    {
        if (p.map != mapId || z < p.minZ || z > p.maxZ || x < p.minX || x > p.maxX || y < p.minY || y > p.maxY)
            continue;
        if (_bot->GetExactDist2d(p.edge[0], p.edge[1]) < 4.0f)
        {
            TryDismount();
            BotMovement::StopAndIdle(_bot);
            float const speed = _bot->GetSpeed(MOVE_RUN);
            _bot->GetMotionMaster()->MoveJump(p.land[0], p.land[1], p.land[2], speed, speed);
            return true;
        }
        if (moveType != POINT_MOTION_TYPE)
            BotMovement::MoveTo(_bot, p.edge[0], p.edge[1], p.edge[2]);
        return true;
    }
    return false;
}

// The bot is where it has to be. It fights and rests from here; false, so the rest of
// the AI step runs.
bool PlayerbotAI::BgHold()
{
    _bgHold = true;
    return false;
}

// Holding a post is not standing on one spot: an enemy round the corner (another floor of
// the tower, behind the banner's hut) takes it all the same.
bool PlayerbotAI::BgHoldPost(uint32 elapsed)
{
    Unit* enemy = SelectPvpTarget(30.0f);
    if (enemy && !_bot->IsWithinLOSInMap(enemy, VMAP::ModelIgnoreFlags::M2))
    {
        if (_bot->IsSitState())
            _bot->SetStandState(UNIT_STAND_STATE_STAND);
        return BgMoveTo(enemy->GetPositionX(), enemy->GetPositionY(), enemy->GetPositionZ(), elapsed);
    }
    return BgHold();
}

bool PlayerbotAI::TakePowerUp(Battleground* bg, uint32 elapsed)
{
    bool const carrier = IsBgFlagCarrier(bg, _bot);
    auto useful = [&](GameObject* go)
    {
        if (!IsUp(go) || std::fabs(go->GetPositionZ() - _bot->GetPositionZ()) > 6.0f
            || _bot->GetDistance(go) > (carrier ? POWER_UP_CARRIER_RANGE : POWER_UP_RANGE))
            return false;
        switch (go->GetEntry())
        {
            case BG_OBJECTID_SPEEDBUFF_ENTRY:
                return carrier; // the others ride
            case BG_OBJECTID_REGENBUFF_ENTRY:
                return _bot->GetHealthPct() < 60.0f || (_bot->GetMaxPower(POWER_MANA) > 0
                    && _bot->GetPower(POWER_MANA) * 100 < _bot->GetMaxPower(POWER_MANA) * 40);
            case BG_OBJECTID_BERSERKERBUFF_ENTRY:
                return !carrier && !BotRotation::IsHealerSpec(_bot); // it raises the damage taken as well
            default:
                return false;
        }
    };

    GameObject* target = _powerUpGuid ? bg->GetBgMap()->GetGameObject(_powerUpGuid) : nullptr;
    if (!target || !useful(target))
    {
        target = nullptr;
        _powerUpGuid = 0;
        _powerUpCheckMs += elapsed;
        if (_powerUpCheckMs < POWER_UP_CHECK)
            return false;
        _powerUpCheckMs = 0;
        for (uint32 const entry : Buff_Entries)
        {
            std::list<GameObject*> found;
            _bot->GetGameObjectListWithEntryInGrid(found, entry, POWER_UP_RANGE);
            for (GameObject* go : found)
                if (useful(go) && (!target || _bot->GetDistance(go) < _bot->GetDistance(target)))
                    target = go;
        }
        if (!target)
            return false;
        _powerUpGuid = target->GetGUID();
    }
    // A trap: it goes off when someone steps on it.
    if (_bot->GetExactDist2d(target->GetPositionX(), target->GetPositionY()) < 1.0f)
        return false;
    return BgMoveTo(target->GetPositionX(), target->GetPositionY(), target->GetPositionZ(), elapsed);
}

bool PlayerbotAI::BgMoveTo(float x, float y, float z, uint32 elapsed)
{
    _pvpAdvanceMs += elapsed;
    if (_pvpAdvanceMs < PVP_ADVANCE_INTERVAL
        && _bot->GetMotionMaster()->GetCurrentMovementGeneratorType() == POINT_MOTION_TYPE)
        return true;
    _pvpAdvanceMs = 0;

    // A long way: ride. Never with a flag, mounting drops it.
    Battleground* bg = BattlegroundOf(_bot);
    if (bg && !bg->isArena() && !IsBgFlagCarrier(bg, _bot) && _bot->GetExactDist(x, y, z) > BG_MOUNT_DIST
        && int32(getMSTime() - _bgMountRetryMs) >= 0 && !_bot->IsMounted())
    {
        _bgMountRetryMs = getMSTime() + BG_MOUNT_RETRY_MS;
        if (TryMount(BotMountKind::SwiftGround))
            return true;
    }

    BotMovement::MoveTo(_bot, x, y, z);
    return true;
}

uint32 PlayerbotAI::BgTeamSlot(uint32& teamSize) const
{
    uint32 slot = 0;
    teamSize = 0;
    Map::PlayerList const& players = _bot->GetMap()->GetPlayers();
    for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
    {
        Player* player = itr->GetSource();
        if (!player || player->GetBGTeam() != _bot->GetBGTeam())
            continue;
        ++teamSize;
        if (player->GetGUID() < _bot->GetGUID())
            ++slot;
    }
    return slot;
}

bool PlayerbotAI::HandleAlteracValley(Battleground* bg, uint32 elapsed)
{
    BattlegroundAV* av = static_cast<BattlegroundAV*>(bg);
    bool const alliance = BgTeamOf(_bot) == TEAM_ALLIANCE;
    TeamId const foe = alliance ? TEAM_HORDE : TEAM_ALLIANCE;
    uint32 const team = _bot->GetBGTeam();

    BotAlteracValley::Nodes nodes;
    static_assert(BotAlteracValley::NODES == BG_AV_NODES_MAX, "Alterac Valley nodes changed");
    for (uint32 n = 0; n < BG_AV_NODES_MAX; ++n)
    {
        BG_AV_NodeInfo const* info = av->GetNodeInfo(n);
        BotAlteracValley::Node& node = nodes[n];
        node.distance = _bot->GetExactDist(BG_AV_ObjectPos[n][0], BG_AV_ObjectPos[n][1], BG_AV_ObjectPos[n][2]);
        if (info->State == POINT_DESTROYED)
            node.todo = BotAlteracValley::Todo::Nothing;
        else if (info->State == POINT_ASSAULTED)
        {
            if (info->Owner == team)
                node.todo = BotAlteracValley::Todo::Hold;
            else if (info->TotalOwner == team)
                node.todo = BotAlteracValley::Todo::Recapture;
            else
                node.todo = info->TotalOwner ? BotAlteracValley::Todo::Nothing : BotAlteracValley::Todo::Take;
        }
        else
            node.todo = info->Owner == team ? BotAlteracValley::Todo::Guard : BotAlteracValley::Todo::Take;
        if (n >= BG_AV_NODES_DUNBALDAR_SOUTH && info->State == POINT_DESTROYED)
            node.destroyed = true;
    }

    uint32 teamSize = 0;
    uint32 const slot = BgTeamSlot(teamSize);
    int const goal = BotAlteracValley::Select(nodes, alliance, slot, teamSize, av->IsCaptainAlive(foe));

    if (goal == BotAlteracValley::GOAL_CAPTAIN || goal == BotAlteracValley::GOAL_GENERAL)
    {
        bool const captain = goal == BotAlteracValley::GOAL_CAPTAIN;
        uint32 const place = foe == TEAM_ALLIANCE ? (captain ? AV_CPLACE_TRIGGER16 : AV_CPLACE_TRIGGER17)
            : (captain ? AV_CPLACE_TRIGGER18 : AV_CPLACE_TRIGGER19);
        float x = BG_AV_CreaturePos[place][0], y = BG_AV_CreaturePos[place][1], z = BG_AV_CreaturePos[place][2];
        Creature* leader = _bot->GetMap()->GetCreature(av->GetLeaderGuid(foe, captain));
        if (leader && leader->IsAlive())
            leader->GetPosition(x, y, z);

        if (_bot->GetExactDist(x, y, z) > AV_LEADER_GATHER_DIST)
            return BgMoveTo(x, y, z, elapsed);

        // Not alone: wait for the others, unless they are at it already.
        uint32 near = 0;
        Map::PlayerList const& players = _bot->GetMap()->GetPlayers();
        for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
            if (Player* player = itr->GetSource())
                if (player->IsAlive() && player->GetBGTeam() == team
                    && player->GetExactDist(x, y, z) <= AV_LEADER_GATHER_DIST + 10.0f)
                    ++near;
        uint32 const enough = std::min(captain ? AV_CAPTAIN_ATTACKERS : AV_GENERAL_ATTACKERS, std::max<uint32>(teamSize / 3, 1));
        if (near < enough && !(leader && leader->IsInCombat()))
        {
            BotMovement::StopAndIdle(_bot);
            return BgHold(); // rests, heals and fights players meanwhile
        }

        if (!leader || _bot->GetExactDist(x, y, z) > AV_LEADER_PULL_DIST || !_bot->IsWithinLOSInMap(leader))
            return BgMoveTo(x, y, z, elapsed);
        if (GetForcedTarget() != leader)
            SetForcedTarget(leader);
        return BgHold();
    }

    if (goal < 0)
        return false;

    BotAlteracValley::Node const& node = nodes[goal];
    if (node.todo == BotAlteracValley::Todo::Take || node.todo == BotAlteracValley::Todo::Recapture)
        if (GameObject* banner = av->GetNodeBanner(BG_AV_Nodes(goal)))
            if (IsUp(banner))
                return BgUseObject(banner, elapsed);

    // Ours: stand by it (not in the banner, which blocks the line of sight) and fight what comes.
    if (node.distance <= 12.0f && std::fabs(BG_AV_ObjectPos[goal][2] - _bot->GetPositionZ()) < 4.0f)
    {
        if (_bot->GetMotionMaster()->GetCurrentMovementGeneratorType() == POINT_MOTION_TYPE)
            BotMovement::StopAndIdle(_bot);
        return BgHold();
    }
    return BgMoveTo(BG_AV_ObjectPos[goal][0], BG_AV_ObjectPos[goal][1], BG_AV_ObjectPos[goal][2], elapsed);
}

// Walks to a battleground object and uses it: a locked one (banner, Netherstorm flag)
// takes the Opening cast a player's client makes, an open one (flag stand, dropped
// flag) is clicked.
bool PlayerbotAI::BgUseObject(GameObject* go, uint32 elapsed)
{
    if (!IsUp(go))
        return false;
    if (!_bot->IsWithinDistInMap(go, INTERACTION_DISTANCE - 1.0f))
        return BgMoveTo(go->GetPositionX(), go->GetPositionY(), go->GetPositionZ(), elapsed);

    TryDismount();
    // Orientation only: SetFacingToObject marks the bot as moving and the cast fails.
    BotMovement::StopAndIdle(_bot);
    _bot->SetInFront(go);
    if (go->GetGOInfo()->GetLockId())
    {
        SpellInfo const* info = sSpellMgr->GetSpellInfo(SPELL_BG_OPENING);
        if (!info)
            return false;
        SpellCastTargets targets;
        targets.SetGOTarget(go);
        _bot->CastSpell(targets, info, nullptr);
        if (BotMovement::IsCasting(_bot))
            _bgCastGuid = go->GetGUID();
    }
    else
        go->Use(_bot);
    return true;
}

// Carrying a flag: Warsong Gulch and Twin Peaks to the own flag stand (the capture
// counts once the own flag is home, so the carrier waits there), Eye of the Storm to
// the nearest tower the team holds.
bool PlayerbotAI::HandleBgFlagCarrier(Battleground* bg, uint32 elapsed)
{
    uint64 const guid = _bot->GetGUID();
    TeamId const team = BgTeamOf(_bot);
    TeamId const foe = team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE;
    uint32 const mapId = bg->GetMapId();

    if (mapId == MAP_KOTMOGU)
        return HandleKotmoguCarrier(bg, elapsed);
    if (mapId == MAP_DEEPWIND)
        return HandleDeepwindCarrier(bg, elapsed);

    if (FlagMap const* fm = FlagMapFor(mapId))
    {
        if (bg->GetFlagPickerGUID(foe) != guid)
            return false;
        AreaTriggerEntry const* trigger = sAreaTriggerStore.LookupEntry(fm->trigger[team]);
        if (!trigger)
            return false;
        // The own flag is away, so there is nothing to score: wait out of sight, where the
        // others can guard him, rather than in the open on the stand.
        if (!IsUp(BgObject(bg, fm->stand[team])))
        {
            float const* const spot = fm->hide[team][GUID_LOPART(guid) % 3];
            if (_bot->GetExactDist(spot[0], spot[1], spot[2]) > 3.0f)
            {
                BotRotation::TryCarrierActions(_bot);
                return BgMoveTo(spot[0], spot[1], spot[2], elapsed);
            }
            if (!_bot->IsInCombat())
                BotMovement::StopAndIdle(_bot);
            return !_bot->IsInCombat();
        }
        // No client to report the trigger: the bot steps in itself.
        if (IsInsideAreaTrigger(trigger))
        {
            bg->HandleAreaTrigger(_bot, fm->trigger[team]);
            if (!_bot->IsInCombat())
                BotMovement::StopAndIdle(_bot);
            return !_bot->IsInCombat();
        }
        BotRotation::TryCarrierActions(_bot);
        return BgMoveTo(trigger->x, trigger->y, trigger->z, elapsed);
    }

    if (mapId == MAP_EYE_OF_STORM || mapId == MAP_EYE_OF_STORM_RATED)
    {
        if (bg->GetFlagPickerGUID() != guid)
            return false;
        AreaTriggerEntry const* best = nullptr;
        for (uint32 tower = 0; tower < 4; ++tower)
        {
            uint32 const own = team == TEAM_ALLIANCE ? EY_OBJECT_A_BANNER : EY_OBJECT_H_BANNER;
            if (!IsUp(BgObject(bg, own + tower * 3)))
                continue;
            AreaTriggerEntry const* trigger = sAreaTriggerStore.LookupEntry(EY_TOWER_TRIGGER[tower]);
            if (!trigger)
                continue;
            if (IsInsideAreaTrigger(trigger))
            {
                bg->HandleAreaTrigger(_bot, EY_TOWER_TRIGGER[tower]);
                return true;
            }
            if (!best || _bot->GetDistance(trigger->x, trigger->y, trigger->z) < _bot->GetDistance(best->x, best->y, best->z))
                best = trigger;
        }
        if (!best)
            return false; // no tower held: fight on with it
        BotRotation::TryCarrierActions(_bot);
        return BgMoveTo(best->x, best->y, best->z, elapsed);
    }
    return false;
}

bool PlayerbotAI::HandleBgObjective(Battleground* bg, uint32 elapsed)
{
    TeamId const team = BgTeamOf(_bot);
    TeamId const foe = team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE;
    uint32 role = BgRole(_bot);
    uint32 const mapId = bg->GetMapId();
    if (FlagMapFor(mapId))
    {
        // Who defends depends on how the team plays; of the others half go with the carrier.
        uint32 teamSize = 0;
        uint32 const slot = BgTeamSlot(teamSize);
        uint32 const defenders = BotBgTeam::DefendersInTen(BotBgCalls::StyleOf(_bot));
        role = slot * 10 < defenders * teamSize ? 0 : 1 + slot % 2;
    }

    // A flag on the ground nearby: return the own one, pick up the enemy's.
    auto takeDroppedFlag = [&](uint32 entry) -> bool
    {
        std::list<GameObject*> flags;
        _bot->GetGameObjectListWithEntryInGrid(flags, entry, BG_DROPPED_FLAG_RANGE);
        for (GameObject* go : flags)
            if (IsUp(go))
                return BgUseObject(go, elapsed);
        return false;
    };

    switch (mapId)
    {
        case MAP_ALTERAC_VALLEY: return HandleAlteracValley(bg, elapsed);
        case MAP_KOTMOGU:        return HandleKotmogu(bg, elapsed);
        case MAP_SILVERSHARD:    return HandleSilvershard(bg, elapsed);
        case MAP_DEEPWIND:       return HandleDeepwind(bg, elapsed);
        default: break;
    }

    if (FlagMap const* fm = FlagMapFor(mapId))
    {
        BotBgCalls::WatchFlags(_bot, bg);
        if (takeDroppedFlag(fm->dropped[team]) || takeDroppedFlag(fm->dropped[foe]))
            return true;

        // A player asked for help.
        float callX, callY, callZ;
        if (BotBgCalls::CalledTo(_bot, callX, callY, callZ))
        {
            if (_bot->GetExactDist(callX, callY, callZ) <= 12.0f)
                return BgHold();
            return BgMoveTo(callX, callY, callZ, elapsed);
        }

        // An enemy has the own flag: everyone but the defenders hunts the carrier.
        if (uint64 const thief = bg->GetFlagPickerGUID(team))
            if (role != 0)
                if (Player* carrier = ObjectAccessor::GetPlayer(*_bot, thief))
                    if (carrier->IsInWorld() && carrier->GetMap() == _bot->GetMap())
                        return BgMoveTo(carrier->GetPositionX(), carrier->GetPositionY(), carrier->GetPositionZ(), elapsed);

        // A team mate has the enemy flag: one bot in three runs with the carrier.
        if (uint64 const ours = bg->GetFlagPickerGUID(foe))
            if (role == 1 && ours != _bot->GetGUID())
                if (Player* carrier = ObjectAccessor::GetPlayer(*_bot, ours))
                    if (carrier->IsInWorld() && carrier->GetMap() == _bot->GetMap())
                    {
                        if (_bot->GetDistance(carrier) <= 10.0f)
                            return BgHold();
                        return BgMoveTo(carrier->GetPositionX(), carrier->GetPositionY(), carrier->GetPositionZ(), elapsed);
                    }

        // The enemy flag is on its stand: attackers go for it.
        GameObject* enemyStand = BgObject(bg, fm->stand[foe]);
        if (role != 0 && IsUp(enemyStand))
            return BgUseObject(enemyStand, elapsed);

        // Defenders stay by the own stand and fight what comes.
        GameObject* ownStand = BgObject(bg, fm->stand[team]);
        if (role == 0 && ownStand && _bot->GetDistance(ownStand) > 20.0f)
            return BgMoveTo(ownStand->GetPositionX(), ownStand->GetPositionY(), ownStand->GetPositionZ(), elapsed);
        if (role == 0 && ownStand)
            return BgHoldPost(elapsed);
        return false;
    }

    if (mapId == MAP_ARATHI_BASIN || mapId == MAP_GILNEAS)
    {
        std::vector<BotBgTeam::Base> bases;
        int const mine = BotBgCalls::BaseFor(_bot, bg, bases);
        if (mine < 0)
            return false;
        BotBgTeam::Base const& base = bases[mine];

        // The banner that is up there now (neutral, either team's, being taken).
        GameObject* banner = nullptr;
        for (uint64 const objGuid : bg->BgObjects)
        {
            GameObject* go = objGuid ? bg->GetBgMap()->GetGameObject(objGuid) : nullptr;
            if (!IsUp(go) || go->GetExactDist2d(base.x, base.y) > 20.0f)
                continue;
            uint32 const entry = go->GetEntry();
            if (IsNeutralBanner(entry) || (entry >= BANNER_ALLIANCE && entry <= BANNER_CONTESTED_HORDE))
                banner = go;
        }
        if (!banner)
            return false;
        return BgPlayBase(banner, BotBgTeam::Holding(base), [&] { return BgUseObject(banner, elapsed); }, elapsed);
    }

    if (mapId == MAP_EYE_OF_STORM || mapId == MAP_EYE_OF_STORM_RATED)
    {
        if (takeDroppedFlag(EY_FLAG_DROPPED))
            return true;

        // The flag is in the middle: one bot in three goes for it.
        GameObject* stand = BgObject(bg, EY_OBJECT_FLAG_STAND);
        if (role == 1 && !bg->GetFlagPickerGUID() && IsUp(stand))
            return BgUseObject(stand, elapsed);

        // Towers are taken and kept by standing at them.
        std::vector<BotBgTeam::Base> bases;
        int const mine = BotBgCalls::BaseFor(_bot, bg, bases);
        GameObject* cap = mine < 0 ? nullptr : BgObject(bg, EY_OBJECT_TOWER_CAP + uint32(mine));
        if (!cap)
            return false;
        if (_bot->GetDistance(cap) <= 10.0f)
            return BgHoldPost(elapsed);
        return BgMoveTo(cap->GetPositionX(), cap->GetPositionY(), cap->GetPositionZ(), elapsed);
    }
    return false;
}

bool PlayerbotAI::BgPlayBase(WorldObject* banner, bool holding, std::function<bool()> const& use, uint32 elapsed)
{
    float const dist = _bot->GetDistance(banner);
    // Hold: near the banner, where nobody takes it unseen.
    if (holding)
    {
        if (dist <= 12.0f)
            return BgHoldPost(elapsed);
        return BgMoveTo(banner->GetPositionX(), banner->GetPositionY(), banner->GetPositionZ(), elapsed);
    }
    // Fight for it first: a banner cast ends with the first hit. The nearest bot tries
    // all the same while the others keep the enemies busy.
    if (dist <= 40.0f && !IsNearestMateTo(banner))
        if (Unit* enemy = SelectPvpTarget(30.0f))
            if (_bot->IsWithinLOSInMap(enemy))
                return BgHold();
    return use();
}

bool PlayerbotAI::BgUseCreature(Creature* creature, float range, uint32 elapsed)
{
    if (!_bot->IsWithinDistInMap(creature, range))
        return BgMoveTo(creature->GetPositionX(), creature->GetPositionY(), creature->GetPositionZ(), elapsed);
    TryDismount();
    BotMovement::StopAndIdle(_bot);
    _bot->SetInFront(creature);
    creature->HandleSpellClick(_bot);
    if (BotMovement::IsCasting(_bot))
        _bgCastGuid = creature->GetGUID();
    return true;
}

bool PlayerbotAI::IsNearestMateTo(WorldObject const* place) const
{
    float const mine = _bot->GetDistance(place);
    Map::PlayerList const& players = _bot->GetMap()->GetPlayers();
    for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        if (Player* player = itr->GetSource())
            if (player != _bot && player->IsAlive() && player->GetBGTeam() == _bot->GetBGTeam()
                && player->GetDistance(place) < mine)
                return false;
    return true;
}

bool PlayerbotAI::HandleBattlegroundDeath(uint32 diff)
{
    Battleground* bg = BattlegroundOf(_bot);
    if (!bg || _clientControlled)
        return false;
    if (bg->isArena())
        return true;

    _deadMs += diff;
    if (_deadMs >= BG_RELEASE_MS && !_pvpReleased)
    {
        // Release to the battleground's graveyard (a teleport on this map).
        _pvpReleased = true;
        if (!_bot->HasFlag(PLAYER_FIELD_PLAYER_FLAGS, PLAYER_FLAGS_GHOST))
            _bot->BuildPlayerRepop();
        _bot->RepopAtGraveyard();
        if (_bot->IsBeingTeleportedNear())
            _bot->GetSession()->FinalizeBotTeleport();
        return true;
    }

    // The spirit guide raises everyone at once every 30 seconds, so the team comes back as a
    // group and not one by one.
    uint32 const wave = bg->GetElapsedTime() / BG_REVIVE_MS;
    if (!_pvpReleased)
        _pvpWave = wave;
    if (_pvpReleased && (wave != _pvpWave || _deadMs >= 2 * BG_REVIVE_MS))
    {
        _deadMs = 0;
        _pvpReleased = false;
        _bot->ResurrectPlayer(1.0f, false);
        _bot->SpawnCorpseBones();
    }
    return true;
}
