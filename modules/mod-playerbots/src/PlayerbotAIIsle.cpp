/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - Isle of Conquest.
*
* Each bot takes its base (docks, workshop, hangar, a mine), then drives what stands there
* against the enemy's front gate while a few keep the bases. Once a gate is broken the
* drivers get out and the team goes for the general. The jobs and the way through the walls
* are in BotIsle.h.
*/

#include "PlayerbotAI.h"
#include "BotBgCalls.h"
#include "BotIsle.h"
#include "BotSiege.h"
#include "engine/BotMovement.h"
#include "Battleground.h"
#include "Battlegrounds/Zones/BattlegroundIC.h"
#include "Creature.h"
#include "GameObject.h"
#include "Map.h"
#include "MotionMaster.h"
#include "MoveSpline.h"
#include "Player.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "Vehicle.h"
#include "WorldSession.h"

namespace
{
    constexpr uint32 MAP_ISLE = 628;
    constexpr uint32 SPELL_HURL_BOULDER = 67440;
    constexpr uint32 SPELL_GLAIVE_ALLIANCE = 66456;
    constexpr uint32 SPELL_GLAIVE_HORDE = 67034;
    constexpr uint32 SPELL_ENGINE_RAM = 67796;
    constexpr uint32 SPELL_CANNON = 67452;
    constexpr float SHOT_RANGE = 60.0f;          // the DBC range is unlimited
    constexpr float SHOT_AT_VEHICLES = 50.0f;
    constexpr float SHOT_PLACE = 40.0f;          // yards before the gate
    constexpr float RAM_RANGE = 9.0f;
    constexpr float RAM_PLACE = 7.0f;
    constexpr float CANNON_MIN = 10.0f;
    constexpr float CANNON_MAX = 70.0f;
    constexpr float CANNON_ALARM = 130.0f;       // siege weapons this close to the gate
    constexpr uint32 CANNON_IDLE = 20 * IN_MILLISECONDS;
    constexpr float BOARD_RANGE = 5.0f;
    constexpr float FIGHT_RANGE = 40.0f;
    constexpr float DRIVER_RUSH_RANGE = 40.0f;   // this close to its vehicle it does not stop to fight
    constexpr float FOCUS_RANGE = 35.0f;
    constexpr float GATHER_RANGE = 35.0f;        // from the general
    constexpr float PULL_RANGE = 25.0f;
    constexpr uint32 ATTACKERS = 8;              // before they take on the general
    constexpr uint32 STEP_INTERVAL = 3 * IN_MILLISECONDS;
    constexpr uint32 VEHICLE_TICK = 500;         // the AI tick

    static_assert(uint32(BotIsle::HordeFront) == BG_IC_H_FRONT && uint32(BotIsle::HordeWest) == BG_IC_H_WEST
        && uint32(BotIsle::HordeEast) == BG_IC_H_EAST && uint32(BotIsle::AllianceFront) == BG_IC_A_FRONT
        && uint32(BotIsle::AllianceWest) == BG_IC_A_WEST && uint32(BotIsle::AllianceEast) == BG_IC_A_EAST
        && uint32(BotIsle::Refinery) == NODE_TYPE_REFINERY && uint32(BotIsle::Quarry) == NODE_TYPE_QUARRY
        && uint32(BotIsle::Docks) == NODE_TYPE_DOCKS && uint32(BotIsle::Hangar) == NODE_TYPE_HANGAR
        && uint32(BotIsle::Workshop) == NODE_TYPE_WORKSHOP && uint32(BotIsle::AllianceKeep) == NODE_TYPE_GRAVEYARD_A
        && uint32(BotIsle::HordeKeep) == NODE_TYPE_GRAVEYARD_H, "Isle of Conquest changed");

    BattlegroundIC* IsleOf(Player const* bot)
    {
        Battleground* bg = bot && bot->GetMapId() == MAP_ISLE ? bot->GetBattleground() : nullptr;
        return bg && bg->GetTypeID(true) == BattlegroundTypeId::BATTLEGROUND_IC ? static_cast<BattlegroundIC*>(bg) : nullptr;
    }

    BotIsle::Side SideOf(Player const* bot) { return bot->GetBGTeam() == HORDE ? BotIsle::Horde : BotIsle::Alliance; }
    BotIsle::Point PointOf(WorldObject const* what) { return { what->GetPositionX(), what->GetPositionY(), what->GetPositionZ() }; }

    BotIsle::Open BrokenGates(BattlegroundIC const* isle)
    {
        BotIsle::Open broken{};
        for (uint32 gate = 0; gate < BotIsle::GATES; ++gate)
            broken[gate] = isle->IsGateDestroyed(ICDoorList(gate));
        return broken;
    }

    // Also the front gates in the first seconds, before they shut.
    BotIsle::Open OpenGates(BattlegroundIC const* isle)
    {
        BotIsle::Open open = BrokenGates(isle);
        if (!isle->AreFrontGatesShut())
            open[BotIsle::HordeFront] = open[BotIsle::AllianceFront] = true;
        return open;
    }

    GameObject* IsleObject(BattlegroundIC* isle, uint32 index)
    {
        GameObject* go = index < isle->BgObjects.size() && isle->BgObjects[index]
            ? isle->GetBgMap()->GetGameObject(isle->BgObjects[index]) : nullptr;
        return go && go->IsInWorld() && go->isSpawned() ? go : nullptr;
    }

    Creature* IsleCreature(BattlegroundIC* isle, uint32 index)
    {
        return index < isle->BgCreatures.size() && isle->BgCreatures[index]
            ? isle->GetBgMap()->GetCreature(isle->BgCreatures[index]) : nullptr;
    }

    // Not the side's, nor about to be.
    bool IsWanted(BattlegroundIC const* isle, uint32 node, BotIsle::Side side)
    {
        uint32 const state = isle->GetNodeState(uint8(node));
        return side == BotIsle::Alliance ? state != NODE_STATE_CONTROLLED_A && state != NODE_STATE_CONFLICT_A
            : state != NODE_STATE_CONTROLLED_H && state != NODE_STATE_CONFLICT_H;
    }

    // The nearest siege weapon with a driver, the enemy's or the own side's.
    Creature* DrivenSiege(Player* bot, BattlegroundIC* isle, BotIsle::Point const& from, bool enemy, float range)
    {
        Creature* best = nullptr;
        for (uint32 n = BG_IC_NPC_SIEGE_ENGINE_A; n <= BG_IC_NPC_GLAIVE_THROWER_2_H; ++n)
        {
            Creature* vehicle = IsleCreature(isle, n);
            if (!vehicle || !vehicle->IsAlive() || !vehicle->GetVehicleKit())
                continue;
            Unit* driver = vehicle->GetVehicleKit()->GetPassenger(0);
            if (!driver || driver == bot || driver->GetTypeId() != TypeID::TYPEID_PLAYER
                || (driver->ToPlayer()->GetBGTeam() != bot->GetBGTeam()) != enemy)
                continue;
            float const distance = vehicle->GetExactDist(from.x, from.y, from.z);
            if (distance < range)
            {
                best = vehicle;
                range = distance;
            }
        }
        return best;
    }

    Creature* VehicleFor(Player* bot, BattlegroundIC* isle, uint32 slot, BotIsle::Job const& job, BotIsle::Side side)
    {
        uint32 first = 0, count = 0, own = 0;
        switch (job.drive)
        {
            case BotIsle::Drive::Glaive:
                first = side == BotIsle::Alliance ? BG_IC_NPC_GLAIVE_THROWER_1_A : BG_IC_NPC_GLAIVE_THROWER_1_H;
                count = 2;
                own = slot % 10 / 2;
                break;
            case BotIsle::Drive::Demolisher:
                first = side == BotIsle::Alliance ? BG_IC_NPC_DEMOLISHER_1_A : BG_IC_NPC_DEMOLISHER_1_H;
                count = 4;
                own = slot % 10 - 5;
                break;
            case BotIsle::Drive::Engine:
                first = side == BotIsle::Alliance ? BG_IC_NPC_SIEGE_ENGINE_A : BG_IC_NPC_SIEGE_ENGINE_H;
                count = 1;
                break;
            default:
                return nullptr;
        }
        Creature* best = nullptr;
        float bestDistance = 0.0f;
        for (uint32 n = 0; n < count; ++n)
        {
            Creature* vehicle = IsleCreature(isle, first + n);
            if (!BotSiege::CanBoard(bot, vehicle))
                continue;
            // Not all to the same one.
            float const distance = bot->GetDistance(vehicle) + (n == own ? 0.0f : 60.0f);
            if (!best || distance < bestDistance)
            {
                best = vehicle;
                bestDistance = distance;
            }
        }
        return best;
    }

    bool IsSiege(uint32 entry)
    {
        return entry == NPC_DEMOLISHER || entry == NPC_GLAIVE_THROWER_A || entry == NPC_GLAIVE_THROWER_H
            || entry == NPC_SIEGE_ENGINE_A || entry == NPC_SIEGE_ENGINE_H;
    }
}

bool PlayerbotAI::IsleApart(WorldObject const* other) const
{
    BattlegroundIC const* isle = IsleOf(_bot);
    return isle && BotIsle::Apart(PointOf(_bot), PointOf(other), OpenGates(isle));
}

bool PlayerbotAI::IsleMoveTo(float x, float y, float z, float radius, uint32 elapsed)
{
    BattlegroundIC* isle = IsleOf(_bot);
    if (!isle)
        return false;
    BotIsle::Step const step = BotIsle::NextStep(PointOf(_bot), { x, y, z }, OpenGates(isle), SideOf(_bot));
    if (step.move == BotIsle::Move::Walk && _bot->GetExactDist(x, y, z) <= radius)
        return false;

    bool const straight = step.move == BotIsle::Move::Straight;
    if (straight != _isleStraight)
    {
        _isleStraight = straight;
        _pvpAdvanceMs = STEP_INTERVAL; // a new stretch: do not wait for the old one to end
    }
    else if (straight && _bot->GetMotionMaster()->GetCurrentMovementGeneratorType() == POINT_MOTION_TYPE
        && !_bot->movespline->Finalized())
        return true;

    switch (step.move)
    {
        case BotIsle::Move::Straight:
            TryDismount();
            BotMovement::MoveStraight(_bot, step.to.x, step.to.y, step.to.z);
            return true;
        case BotIsle::Move::Teleport:
        {
            if (_bot->GetExactDist2d(step.to.x, step.to.y) > 3.0f)
                break;
            for (uint32 n = 0; n < MAX_FORTRESS_TELEPORTERS_SPAWNS; ++n)
            {
                GameObject* portal = IsleObject(isle, BG_IC_Teleporters[n].type);
                if (!portal || portal->GetGOInfo()->type != GAMEOBJECT_TYPE_SPELLCASTER
                    || portal->GetExactDist2d(step.to.x, step.to.y) > 2.0f)
                    continue;
                TryDismount();
                BotMovement::StopAndIdle(_bot);
                portal->Use(_bot);
                if (_bot->IsBeingTeleportedNear())
                    _bot->GetSession()->FinalizeBotTeleport();
                break;
            }
            return true;
        }
        case BotIsle::Move::Blocked:
            if (_bot->GetExactDist2d(step.to.x, step.to.y) <= 30.0f)
                return false;
            break;
        default:
            break;
    }
    return BgMoveTo(step.to.x, step.to.y, step.to.z, elapsed);
}

bool PlayerbotAI::HandleIsleGeneral(Battleground* bg, bool attack, uint32 elapsed)
{
    BattlegroundIC* isle = static_cast<BattlegroundIC*>(bg);
    bool const halford = (SideOf(_bot) == BotIsle::Alliance) != attack;
    ICNpc const& spawn = BG_IC_NpcSpawnlocs[halford ? BG_IC_NPC_HIGH_COMMANDER_HALFORD_WYRMBANE : BG_IC_NPC_OVERLORD_AGMAR];
    Creature* general = IsleCreature(isle, spawn.type);
    BotIsle::Point const at = general && general->IsAlive() ? PointOf(general) : BotIsle::Point{ spawn.x, spawn.y, spawn.z };
    float const distance = _bot->GetExactDist(at.x, at.y, at.z);

    if (!attack)
        return distance <= 15.0f || !IsleMoveTo(at.x, at.y, at.z, 12.0f, elapsed) ? BgHoldPost(elapsed) : true;

    if (distance > GATHER_RANGE || !general)
        return IsleMoveTo(at.x, at.y, at.z, 5.0f, elapsed) || BgHold();

    // Not alone: wait for the others, unless they are at it already.
    uint32 near = 0, team = 0;
    Map::PlayerList const& players = _bot->GetMap()->GetPlayers();
    for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        if (Player* player = itr->GetSource())
            if (player->GetBGTeam() == _bot->GetBGTeam())
            {
                ++team;
                if (player->IsAlive() && player->GetExactDist(at.x, at.y, at.z) <= GATHER_RANGE + 10.0f)
                    ++near;
            }
    if (near < std::min(ATTACKERS, std::max<uint32>(team / 2, 1)) && !general->IsInCombat())
    {
        BotMovement::StopAndIdle(_bot);
        return BgHold();
    }
    if (distance > PULL_RANGE || !_bot->IsWithinLOSInMap(general))
        return IsleMoveTo(at.x, at.y, at.z, 3.0f, elapsed) || BgHold();
    if (GetForcedTarget() != general)
        SetForcedTarget(general);
    return BgHold();
}

bool PlayerbotAI::HandleIsle(Battleground* bg, uint32 elapsed)
{
    BattlegroundIC* isle = IsleOf(_bot);
    if (!isle)
        return false;
    // Never on to the nearest enemy from here: he may be behind a wall.
    _bgHold = true;

    BotIsle::Side const side = SideOf(_bot);
    BotIsle::Side const foe = BotIsle::Other(side);
    BotIsle::Open const broken = BrokenGates(isle);
    bool const breached = BotIsle::IsOpen(foe, broken);
    bool const homeBreached = BotIsle::IsOpen(side, broken);
    uint32 const slot = BotSiege::BotSlot(_bot);
    BotIsle::Job const job = BotIsle::JobOf(slot, side);

    // Its driver is gone: whatever it was after is no target any more.
    if (Unit* forced = GetForcedTarget())
        if (Creature* siege = forced->ToCreature())
            if (IsSiege(siege->GetEntry()) && (!siege->GetCharmerGUID() || IsleApart(siege)))
                ClearForcedTarget();

    Unit* enemy = SelectPvpTarget(FIGHT_RANGE);
    bool const busy = BotMovement::IsCasting(_bot) || (_bot->IsInCombat() && (enemy || GetForcedTarget()))
        || (!_bot->IsInCombat() && NeedsRestPublic());

    auto board = [&](Creature* vehicle) -> bool
    {
        if (_bot->GetDistance(vehicle) > BOARD_RANGE)
            return IsleMoveTo(vehicle->GetPositionX(), vehicle->GetPositionY(), vehicle->GetPositionZ(), 1.0f, elapsed);
        TryDismount();
        BotMovement::StopAndIdle(_bot);
        vehicle->HandleSpellClick(_bot, 0);
        return true;
    };
    auto holdAt = [&](WorldObject* where) -> bool
    {
        if (_bot->GetDistance(where) > 12.0f && IsleMoveTo(where->GetPositionX(), where->GetPositionY(), where->GetPositionZ(), 6.0f, elapsed))
            return true;
        return BgHoldPost(elapsed);
    };
    auto take = [&](GameObject* banner) -> bool
    {
        return BgPlayBase(banner, false, [&]
        {
            if (_bot->IsWithinDistInMap(banner, INTERACTION_DISTANCE - 1.0f))
                return BgUseObject(banner, elapsed);
            return IsleMoveTo(banner->GetPositionX(), banner->GetPositionY(), banner->GetPositionZ(), 1.0f, elapsed);
        }, elapsed);
    };
    auto bannerOf = [&](uint32 node) { return IsleObject(isle, nodePointInitial[node].gameobject_type); };

    bool const wanted = IsWanted(isle, job.node, side);
    Creature* vehicle = breached || wanted ? nullptr : VehicleFor(_bot, isle, slot, job, side);
    if (vehicle && _bot->GetDistance(vehicle) <= DRIVER_RUSH_RANGE && !BotMovement::IsCasting(_bot))
        return board(vehicle);
    if (busy)
        return false;

    // The enemy's siege weapons come before his players (the rotation takes it from here).
    if (GetCombatRole() != CombatRole::Healer)
        if (Creature* siege = DrivenSiege(_bot, isle, PointOf(_bot), true, FOCUS_RANGE))
            if (_bot->IsValidAttackTarget(siege) && !IsleApart(siege) && _bot->IsWithinLOSInMap(siege))
            {
                SetForcedTarget(siege);
                return false;
            }

    if (homeBreached)
    {
        if (BotIsle::DefendsGeneral(slot))
            return HandleIsleGeneral(bg, false, elapsed);
        if (BotIsle::DefendsKeep(slot))
        {
            uint32 const keep = side == BotIsle::Alliance ? NODE_TYPE_GRAVEYARD_A : NODE_TYPE_GRAVEYARD_H;
            if (GameObject* banner = bannerOf(keep))
                return IsWanted(isle, keep, side) ? take(banner) : holdAt(banner);
        }
    }
    else if (BotIsle::ManCannons(slot))
    {
        BotIsle::Point const& gate = BotIsle::WAYS[BotIsle::FrontGate(side)].out;
        if (Creature* siege = DrivenSiege(_bot, isle, gate, true, CANNON_ALARM))
        {
            Creature* best = nullptr;
            for (uint32 n = BG_IC_NPC_KEEP_CANNON_1; n <= BG_IC_NPC_KEEP_CANNON_25; ++n)
                if (Creature* cannon = IsleCreature(isle, n))
                    if (BotSiege::CanBoard(_bot, cannon) && (!best || cannon->GetDistance(siege) < best->GetDistance(siege)))
                        best = cannon;
            if (best)
                return board(best);
        }
    }

    if (breached && !BotIsle::Guards(slot))
    {
        uint32 const keep = foe == BotIsle::Alliance ? NODE_TYPE_GRAVEYARD_A : NODE_TYPE_GRAVEYARD_H;
        GameObject* banner = BotIsle::TakesKeep(slot) && IsWanted(isle, keep, side) ? bannerOf(keep) : nullptr;
        return banner ? take(banner) : HandleIsleGeneral(bg, true, elapsed);
    }

    // A player asked for help at a base.
    std::vector<BotBgTeam::Base> bases;
    int const planned = BotBgCalls::BaseFor(_bot, bg, bases);
    if (planned >= 0 && bases[planned].called)
        if (GameObject* banner = bannerOf(uint32(planned)))
            return IsWanted(isle, uint32(planned), side) ? take(banner) : holdAt(banner);

    GameObject* banner = bannerOf(job.node);
    if (wanted && banner)
        return take(banner);
    if (vehicle)
        return board(vehicle);

    // With the siege weapons of the team, else by the base until the next ones are built.
    if (!BotIsle::Guards(slot))
        if (Creature* siege = DrivenSiege(_bot, isle, PointOf(_bot), false, 100000.0f))
            return holdAt(siege);
    return banner ? holdAt(banner) : BgHoldPost(elapsed);
}

bool PlayerbotAI::UpdateIsleVehicle()
{
    BattlegroundIC* isle = IsleOf(_bot);
    Creature* vehicle = isle && _bot->GetVehicleBase() ? _bot->GetVehicleBase()->ToCreature() : nullptr;
    if (!vehicle)
        return false;
    uint32 const entry = vehicle->GetEntry();
    bool const cannon = entry == NPC_KEEP_CANNON;
    if (!cannon && !IsSiege(entry))
        return false;
    // Players may ride along in a bot's vehicle, bots only drive.
    if (vehicle->GetVehicleKit()->GetPassenger(0) != _bot)
        return true;

    BotIsle::Side const foe = BotIsle::Other(SideOf(_bot));
    if (!vehicle->IsAlive() || isle->GetStatus() != STATUS_IN_PROGRESS
        || (!cannon && BotIsle::IsOpen(foe, BrokenGates(isle)))) // the general is for hands
    {
        _bot->ExitVehicle();
        return true;
    }
    if (vehicle->IsNonMeleeSpellCasted(false))
        return true;

    if (cannon)
    {
        Unit* target = DrivenSiege(_bot, isle, PointOf(vehicle), true, CANNON_MAX);
        if (!target)
        {
            // SelectPvpTarget leaves out those behind the wall, whom a cannon is there for.
            Map::PlayerList const& players = _bot->GetMap()->GetPlayers();
            float range = CANNON_MAX;
            for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
                if (Player* player = itr->GetSource())
                    if (player->IsAlive() && vehicle->GetExactDist(player) < range && vehicle->GetExactDist(player) > CANNON_MIN
                        && _bot->IsValidAttackTarget(player) && _bot->CanSeeOrDetect(player) && vehicle->IsWithinLOSInMap(player))
                    {
                        target = player;
                        range = vehicle->GetExactDist(player);
                    }
        }
        if (target && BotSiege::SiegeCast(vehicle, SPELL_CANNON, target, CANNON_MIN, CANNON_MAX))
            _isleCannonIdleMs = 0;
        else if ((_isleCannonIdleMs += VEHICLE_TICK) > CANNON_IDLE)
        {
            _isleCannonIdleMs = 0;
            _bot->ExitVehicle();
        }
        return true;
    }

    bool const engine = entry == NPC_SIEGE_ENGINE_A || entry == NPC_SIEGE_ENGINE_H;
    uint32 const shot = entry == NPC_DEMOLISHER ? SPELL_HURL_BOULDER
        : entry == NPC_GLAIVE_THROWER_A ? SPELL_GLAIVE_ALLIANCE : SPELL_GLAIVE_HORDE;
    if (!engine)
        if (Creature* enemy = DrivenSiege(_bot, isle, PointOf(vehicle), true, SHOT_AT_VEHICLES))
            if (BotSiege::SiegeCast(vehicle, shot, enemy, 5.0f, SHOT_AT_VEHICLES))
                return true;

    GameObject* gate = IsleObject(isle, foe == BotIsle::Alliance ? BG_IC_GO_ALLIANCE_GATE_3 : BG_IC_GO_HORDE_GATE_1);
    if (gate && (engine ? BotSiege::SiegeCast(vehicle, SPELL_ENGINE_RAM, gate, 0.0f, RAM_RANGE)
        : BotSiege::SiegeCast(vehicle, shot, gate, 0.0f, SHOT_RANGE)))
        return true;

    uint32 const slot = BotSiege::BotSlot(_bot);
    BotIsle::Point const place = BotIsle::SiegePlace(foe, engine ? RAM_PLACE : SHOT_PLACE, slot % 10 < 5 ? slot % 10 / 2 : slot % 10 - 3);
    if (vehicle->GetExactDist2d(place.x, place.y) <= 2.0f)
        return true;
    _pvpAdvanceMs += VEHICLE_TICK;
    if (_pvpAdvanceMs < STEP_INTERVAL && !vehicle->movespline->Finalized())
        return true;
    _pvpAdvanceMs = 0;
    BotMovement::Drive(vehicle, place.x, place.y, place.z);
    return true;
}
