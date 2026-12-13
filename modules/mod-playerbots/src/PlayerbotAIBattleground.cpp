/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - what a bot does inside a battleground or arena.
*
* Bots wait for the gates, then play the map's objective where they know it
* (flags in Warsong Gulch and Twin Peaks; bases in Arathi Basin and the Battle
* for Gilneas; towers and the flag in Eye of the Storm), and otherwise go for
* the nearest enemy player and fight. The goals follow LoA-Pandaria-Playerbots'
* BattleGroundTactics (GPL v2), but the bot walks with mmaps instead of fixed
* routes and reads the map's state from the battleground's own objects.
* A bot that dies in a battleground releases to its graveyard and gets up
* there; in an arena it stays down until the match ends.
* Queueing and entering are BotBattlegrounds' job.
*/

#include "PlayerbotAI.h"
#include "engine/BotMovement.h"
#include "Battleground.h"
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

namespace
{
    // Enemy players this close are fought; farther ones are walked toward.
    float const PVP_ENGAGE_RANGE = 40.0f;
    uint32 const PVP_ADVANCE_INTERVAL = 3 * IN_MILLISECONDS;
    uint32 const BG_RELEASE_MS = 5 * IN_MILLISECONDS;
    uint32 const BG_REVIVE_MS = 30 * IN_MILLISECONDS;

    Battleground* BattlegroundOf(Player const* bot)
    {
        Map* map = bot->GetMap();
        if (!map || !map->IsBattlegroundOrArena())
            return nullptr;
        return static_cast<BattlegroundMap*>(map)->GetBG();
    }

    enum BgObjectiveMap : uint32
    {
        MAP_WARSONG_GULCH   = 489,
        MAP_ARATHI_BASIN    = 529,
        MAP_EYE_OF_STORM    = 566,
        MAP_TWIN_PEAKS      = 726,
        MAP_GILNEAS         = 761,
        MAP_EYE_OF_STORM_RATED = 968,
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
    };
    FlagMap const FLAG_MAPS[] =
    {
        { MAP_WARSONG_GULCH, { 10, 11 }, { 3646, 3647 }, { 179785, 179786 } },
        { MAP_TWIN_PEAKS,    {  8,  9 }, { 5904, 5905 }, { 179785, 179786 } },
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

    // Who carries a flag of the battleground (either team's, or Eye of the Storm's).
    bool IsBgFlagCarrier(Battleground* bg, uint64 guid)
    {
        return guid && (bg->GetFlagPickerGUID(TEAM_ALLIANCE) == guid || bg->GetFlagPickerGUID(TEAM_HORDE) == guid);
    }
}

bool PlayerbotAI::IsInPvpMap() const
{
    return _bot && _bot->IsInWorld() && _bot->GetMap()->IsBattlegroundOrArena();
}

Unit* PlayerbotAI::SelectPvpTarget(float range) const
{
    if (!IsInPvpMap())
        return nullptr;

    // The map's own player list: safe to walk from this map's update thread.
    // Flag carriers count as three times closer: they are the ones to stop.
    Battleground* bg = BattlegroundOf(_bot);
    Player* best = nullptr;
    float bestDist = range;
    Map::PlayerList const& players = _bot->GetMap()->GetPlayers();
    for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
    {
        Player* player = itr->GetSource();
        if (!player || player == _bot || !player->IsInWorld() || !player->IsAlive())
            continue;
        if (!_bot->IsValidAttackTarget(player) || !_bot->CanSeeOrDetect(player))
            continue;
        float dist = _bot->GetDistance(player);
        if (dist >= range)
            continue;
        if (bg && !bg->isArena() && IsBgFlagCarrier(bg, player->GetGUID()))
            dist /= 3.0f;
        if (dist >= bestDist)
            continue;
        bestDist = dist;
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

    // Behind the gates, and after the final whistle: stand and wait.
    if (bg->GetStatus() != STATUS_IN_PROGRESS)
    {
        _bgCastGuid = 0;
        return true;
    }

    // A banner or flag cast runs to its end: the rotation must not cut it short.
    if (_bgCastGuid)
    {
        if (BotMovement::IsCasting(_bot))
            return true;
        _bgCastGuid = 0;
    }

    // Eye of the Storm: off the start platform first (it has no path down).
    if (TryLeaveEyePlatform(bg))
        return true;

    // A flag carrier runs for home even when hit.
    if (!bg->isArena() && HandleBgFlagCarrier(bg, elapsed))
        return true;

    if (_bot->IsInCombat() || !_bot->getAttackers().empty() || NeedsRestPublic() || BotMovement::IsCasting(_bot))
        return false;

    if (!bg->isArena() && HandleBgObjective(bg, elapsed))
        return true;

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

// Eye of the Storm's start platforms are navmesh islands: each is a small polygon
// group with no link to the field, ending in a low edge 10-12 yd above it, where
// players jump down. A bot on a platform walks to that edge and jumps to the field.
// Edge and landing points from LoA-Pandaria-Playerbots (BGTactics::eyJumpDown, #834),
// measured on the 5.4.8 navmesh of map 566.
bool PlayerbotAI::TryLeaveEyePlatform(Battleground* bg)
{
    uint32 const mapId = bg->GetMapId();
    if (mapId != MAP_EYE_OF_STORM && mapId != MAP_EYE_OF_STORM_RATED)
        return false;

    bool const horde = BgTeamOf(_bot) == TEAM_HORDE;
    // Platform bounding box (+1 yd); bots on it stand at z >= 1230.8 (A) / 1231.1 (H).
    float const minX = horde ? 1768.0f : 2489.5f, maxX = horde ? 1841.5f : 2564.0f;
    float const minY = horde ? 1508.0f : 1565.0f, maxY = horde ? 1570.5f : 1628.5f;
    float const minZ = horde ? 1230.0f : 1229.0f;
    float const bx = _bot->GetPositionX(), by = _bot->GetPositionY(), bz = _bot->GetPositionZ();
    if (bz < minZ || bz > 1265.0f || bx < minX || bx > maxX || by < minY || by > maxY)
        return false;

    MovementGeneratorType const moveType = _bot->GetMotionMaster()->GetCurrentMovementGeneratorType();
    if (moveType == EFFECT_MOTION_TYPE)
        return true; // in the air

    float const edgeX = horde ? 1839.2f : 2492.3f, edgeY = horde ? 1538.5f : 1597.5f, edgeZ = horde ? 1232.1f : 1232.4f;
    float const landX = horde ? 1845.5f : 2484.0f, landY = horde ? 1533.5f : 1593.0f, landZ = horde ? 1223.0f : 1220.1f;
    if (_bot->GetExactDist2d(edgeX, edgeY) < 4.0f)
    {
        TryDismount();
        BotMovement::StopAndIdle(_bot);
        float const speed = _bot->GetSpeed(MOVE_RUN);
        _bot->GetMotionMaster()->MoveJump(landX, landY, landZ, speed, speed);
        return true;
    }
    if (moveType != POINT_MOTION_TYPE)
        BotMovement::MoveTo(_bot, edgeX, edgeY, edgeZ);
    return true;
}

bool PlayerbotAI::BgMoveTo(float x, float y, float z, uint32 elapsed)
{
    _pvpAdvanceMs += elapsed;
    if (_pvpAdvanceMs < PVP_ADVANCE_INTERVAL
        && _bot->GetMotionMaster()->GetCurrentMovementGeneratorType() == POINT_MOTION_TYPE)
        return true;
    _pvpAdvanceMs = 0;
    BotMovement::MoveTo(_bot, x, y, z);
    return true;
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

    if (FlagMap const* fm = FlagMapFor(mapId))
    {
        if (bg->GetFlagPickerGUID(foe) != guid)
            return false;
        AreaTriggerEntry const* trigger = sAreaTriggerStore.LookupEntry(fm->trigger[team]);
        if (!trigger)
            return false;
        // No client to report the trigger: the bot steps in itself.
        if (IsInsideAreaTrigger(trigger))
        {
            bg->HandleAreaTrigger(_bot, fm->trigger[team]);
            if (!_bot->IsInCombat())
                BotMovement::StopAndIdle(_bot);
            return !_bot->IsInCombat();
        }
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
        return BgMoveTo(best->x, best->y, best->z, elapsed);
    }
    return false;
}

bool PlayerbotAI::HandleBgObjective(Battleground* bg, uint32 elapsed)
{
    TeamId const team = BgTeamOf(_bot);
    TeamId const foe = team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE;
    uint32 const role = BgRole(_bot);
    uint32 const mapId = bg->GetMapId();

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

    if (FlagMap const* fm = FlagMapFor(mapId))
    {
        if (takeDroppedFlag(fm->dropped[team]) || takeDroppedFlag(fm->dropped[foe]))
            return true;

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
                            return false;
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
        return false;
    }

    if (mapId == MAP_ARATHI_BASIN || mapId == MAP_GILNEAS)
    {
        uint32 const ownBanner = team == TEAM_ALLIANCE ? BANNER_ALLIANCE : BANNER_HORDE;
        uint32 const ownAssault = team == TEAM_ALLIANCE ? BANNER_CONTESTED_ALLIANCE : BANNER_CONTESTED_HORDE;
        uint32 const foeBanner = team == TEAM_ALLIANCE ? BANNER_HORDE : BANNER_ALLIANCE;
        uint32 const foeAssault = team == TEAM_ALLIANCE ? BANNER_CONTESTED_HORDE : BANNER_CONTESTED_ALLIANCE;

        // Banners to click (neutral, the enemy's, the enemy's assaults on ours) and
        // banners to guard (ours, our assaults in progress).
        std::vector<GameObject*> take, guard;
        for (uint64 const objGuid : bg->BgObjects)
        {
            if (!objGuid)
                continue;
            GameObject* go = bg->GetBgMap()->GetGameObject(objGuid);
            if (!IsUp(go))
                continue;
            uint32 const entry = go->GetEntry();
            if (IsNeutralBanner(entry) || entry == foeBanner || entry == foeAssault)
                take.push_back(go);
            else if (entry == ownBanner || entry == ownAssault)
                guard.push_back(go);
        }
        auto byDistance = [this](GameObject* a, GameObject* b) { return _bot->GetDistance(a) < _bot->GetDistance(b); };
        std::sort(take.begin(), take.end(), byDistance);
        std::sort(guard.begin(), guard.end(), byDistance);

        // Defenders hold the nearest base we have, while there is one.
        if (role == 0 && !guard.empty())
        {
            GameObject* go = guard.front();
            if (_bot->GetDistance(go) <= 15.0f)
                return false;
            return BgMoveTo(go->GetPositionX(), go->GetPositionY(), go->GetPositionZ(), elapsed);
        }
        if (!take.empty())
        {
            // Attackers split between the two nearest, so they do not all run to one.
            GameObject* go = take[std::min<size_t>(role == 2 ? 1 : 0, take.size() - 1)];
            return BgUseObject(go, elapsed);
        }
        return false;
    }

    if (mapId == MAP_EYE_OF_STORM || mapId == MAP_EYE_OF_STORM_RATED)
    {
        if (takeDroppedFlag(EY_FLAG_DROPPED))
            return true;

        // The flag is in the middle: one bot in three goes for it.
        GameObject* stand = BgObject(bg, EY_OBJECT_FLAG_STAND);
        if (role == 1 && !bg->GetFlagPickerGUID() && IsUp(stand))
            return BgUseObject(stand, elapsed);

        // Towers are taken by standing at them: go to one the team does not hold.
        uint32 const own = team == TEAM_ALLIANCE ? EY_OBJECT_A_BANNER : EY_OBJECT_H_BANNER;
        std::vector<GameObject*> towers;
        for (uint32 tower = 0; tower < 4; ++tower)
        {
            if (IsUp(BgObject(bg, own + tower * 3)))
                continue;
            if (GameObject* cap = BgObject(bg, EY_OBJECT_TOWER_CAP + tower))
                towers.push_back(cap);
        }
        if (towers.empty())
            return false;
        std::sort(towers.begin(), towers.end(),
            [this](GameObject* a, GameObject* b) { return _bot->GetDistance(a) < _bot->GetDistance(b); });
        GameObject* cap = towers[std::min<size_t>(role == 2 ? 1 : 0, towers.size() - 1)];
        if (_bot->GetDistance(cap) <= 10.0f)
            return false;
        return BgMoveTo(cap->GetPositionX(), cap->GetPositionY(), cap->GetPositionZ(), elapsed);
    }
    return false;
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

    if (_deadMs >= BG_REVIVE_MS)
    {
        _deadMs = 0;
        _pvpReleased = false;
        _bot->ResurrectPlayer(1.0f, false);
        _bot->SpawnCorpseBones();
    }
    return true;
}
