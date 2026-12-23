/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - the siege of Strand of the Ancients.
*
* Attackers ride the boat in, four of them drive demolishers against the gates, three
* take the graveyards, the rest goes with the demolishers; once the last gate is down
* everyone runs for the relic. Defenders man the cannons behind the red and the purple
* gate and stand by, then fall back from gate to gate. The way through the gates and
* the jobs are in BotStrand.h. Aiming the siege weapons follows
* ProjectSkyFire-Modules/mod-playerbots (GPL v3).
*/

#include "PlayerbotAI.h"
#include "BotStrand.h"
#include "engine/BotMovement.h"
#include "Battleground.h"
#include "Battlegrounds/Zones/BattlegroundSA.h"
#include "Creature.h"
#include "GameObject.h"
#include "Map.h"
#include "MotionMaster.h"
#include "MoveSpline.h"
#include "Player.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "Transport.h"
#include "Vehicle.h"
#include "WorldPacket.h"
#include "WorldSession.h"
#include <array>
#include <cmath>

namespace
{
    constexpr uint32 MAP_STRAND = 607;
    constexpr uint32 SPELL_RAM = 60206;
    constexpr uint32 SPELL_HURL_BOULDER = 52338;
    constexpr uint32 SPELL_CANNON_BLAST = 96212;
    constexpr float RAM_RANGE = 14.0f;            // hits what is right in front
    constexpr float BOULDER_RANGE = 60.0f;        // the DBC range is unlimited
    constexpr float SIEGE_SHOT_SPEED = 30.0f;
    constexpr float BOARD_RANGE = 5.0f;
    constexpr float CANNON_BOARD_RANGE = 14.0f;   // from its post, the gun stands on a wall
    constexpr float FIGHT_RANGE = 40.0f;
    constexpr float DRIVER_RUSH_RANGE = 40.0f;    // this close to its demolisher it does not stop to fight
    constexpr float RELIC_RUSH_RANGE = 45.0f;
    constexpr float CAST_FOCUS_RANGE = 35.0f;     // from where it stands, also over a wall
    constexpr float HUNT_RANGE = 90.0f;           // defenders run to a demolisher this close on their side of the gates
    constexpr uint32 STEP_INTERVAL = 3 * IN_MILLISECONDS;
    constexpr uint32 VEHICLE_TICK = 500;          // the AI tick

    // Where the two boats' passengers go ashore.
    constexpr BotStrand::Point LANDING[2] = { { 1600.4f, -106.3f, 8.9f }, { 1597.0f, 40.0f, 7.7f } };

    static_assert(uint32(BotStrand::Green) == BG_SA_GREEN_GATE && uint32(BotStrand::Yellow) == BG_SA_YELLOW_GATE
        && uint32(BotStrand::Blue) == BG_SA_BLUE_GATE && uint32(BotStrand::Red) == BG_SA_RED_GATE
        && uint32(BotStrand::Purple) == BG_SA_PURPLE_GATE && uint32(BotStrand::Ancient) == BG_SA_ANCIENT_GATE
        && uint32(BotStrand::RightGraveyard) == BG_SA_RIGHT_CAPTURABLE_GY
        && uint32(BotStrand::LeftGraveyard) == BG_SA_LEFT_CAPTURABLE_GY
        && uint32(BotStrand::CentralGraveyard) == BG_SA_CENTRAL_CAPTURABLE_GY, "Strand of the Ancients changed");

    BattlegroundSA* StrandOf(Player const* bot)
    {
        Battleground* bg = bot && bot->GetMapId() == MAP_STRAND ? bot->GetBattleground() : nullptr;
        return bg && bg->GetTypeID(true) == BattlegroundTypeId::BATTLEGROUND_SA ? static_cast<BattlegroundSA*>(bg) : nullptr;
    }

    BotStrand::Broken BrokenGates(BattlegroundSA const* sa)
    {
        BotStrand::Broken broken{};
        for (uint32 gate = 0; gate < BotStrand::GATES; ++gate)
            broken[gate] = sa->GetGateState(gate) == BG_SA_GATE_DESTROYED;
        return broken;
    }

    // Place among the bots of the team: the jobs are for bots, players do as they like.
    uint32 BotSlot(Player const* bot)
    {
        uint32 slot = 0;
        Map::PlayerList const& players = bot->GetMap()->GetPlayers();
        for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
            if (Player const* player = itr->GetSource())
                if (player->GetTeamId() == bot->GetTeamId() && player->GetGUID() < bot->GetGUID()
                    && player->GetSession() && player->GetSession()->IsBot())
                    ++slot;
        return slot;
    }

    GameObject* StrandObject(Player* bot, BattlegroundSA* sa, uint32 index)
    {
        return index < sa->BgObjects.size() ? bot->GetMap()->GetGameObject(sa->BgObjects[index]) : nullptr;
    }

    Creature* StrandCreature(Player* bot, BattlegroundSA* sa, uint32 index)
    {
        return index < sa->BgCreatures.size() ? bot->GetMap()->GetCreature(sa->BgCreatures[index]) : nullptr;
    }

    bool CanBoard(Player* bot, Creature* vehicle)
    {
        return vehicle && vehicle->IsAlive() && vehicle->GetVehicleKit() && vehicle->GetVehicleKit()->HasEmptySeat(0)
            && !vehicle->GetCharmerGUID() && bot->IsFriendlyTo(vehicle)
            && !vehicle->HasFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NOT_SELECTABLE | UNIT_FLAG_NON_ATTACKABLE);
    }

    // The driver's own demolisher (one of the beach's or the workshops' per slot), else the
    // nearest free one it can walk to.
    Creature* DemolisherFor(Player* bot, BattlegroundSA* sa, uint32 slot, BotStrand::Broken const& broken)
    {
        Creature* best = nullptr;
        float bestDistance = 0.0f;
        BotStrand::Point const here{ bot->GetPositionX(), bot->GetPositionY(), bot->GetPositionZ() };
        for (uint32 n = 0; n < 8; ++n)
        {
            Creature* vehicle = StrandCreature(bot, sa, BG_SA_DEMOLISHER_1 + n);
            if (!CanBoard(bot, vehicle))
                continue;
            BotStrand::Point const there{ vehicle->GetPositionX(), vehicle->GetPositionY(), vehicle->GetPositionZ() };
            if (BotStrand::NextStep(here, there, broken).move == BotStrand::Move::Blocked)
                continue;
            // Not all four to the same one.
            float const distance = bot->GetDistance(vehicle) + (n % 4 == slot ? 0.0f : 60.0f);
            if (!best || distance < bestDistance)
            {
                best = vehicle;
                bestDistance = distance;
            }
        }
        return best;
    }

    // Nearest siege weapon of the enemy the unit can hit. Guns only with somebody in them.
    // hunt: also what it does not see from here, but can walk to.
    Creature* EnemySiege(Player* bot, Unit* from, BattlegroundSA* sa, bool demolishers, float range, bool hunt = false)
    {
        Creature* best = nullptr;
        BotStrand::Zone const zone = BotStrand::ZoneOf({ from->GetPositionX(), from->GetPositionY(), from->GetPositionZ() });
        uint32 const first = demolishers ? BG_SA_DEMOLISHER_1 : BG_SA_GUN_1;
        uint32 const last = demolishers ? BG_SA_DEMOLISHER_8 : BG_SA_GUN_10;
        for (uint32 n = first; n <= last; ++n)
        {
            Creature* target = StrandCreature(bot, sa, n);
            if (!target || !target->IsAlive() || !bot->IsValidAttackTarget(target))
                continue;
            if (!target->GetCharmerGUID() && !demolishers)
                continue; // nobody in it
            float const distance = from->GetDistance(target);
            bool const reachable = hunt
                ? BotStrand::ZoneOf({ target->GetPositionX(), target->GetPositionY(), target->GetPositionZ() }) == zone
                : from->IsWithinLOSInMap(target);
            if (distance < range && reachable)
            {
                best = target;
                range = distance;
            }
        }
        return best;
    }

    // A shot or a ram, as the driver's client sends it.
    bool SiegeCast(Creature* vehicle, uint32 spellId, WorldObject* target, float minRange, float maxRange)
    {
        SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId);
        if (!info || vehicle->HasSpellCooldown(spellId) || vehicle->IsNonMeleeSpellCasted(false))
            return false;
        float const distance = vehicle->GetExactDist(target);
        // The gate's own collision is in the line to it.
        if (distance < minRange || distance > maxRange || (target->ToUnit() && !vehicle->IsWithinLOSInMap(target)))
            return false;

        vehicle->StopMoving();
        vehicle->SetInFront(target);
        SpellCastTargets targets;
        targets.SetSrc(*vehicle);
        targets.SetDst(*target);
        if (info->HasTargetType(TARGET_DEST_TRAJ))
        {
            targets.SetElevation(std::atan2(target->GetPositionZ() - vehicle->GetPositionZ(), vehicle->GetExactDist2d(target)) + 0.25f);
            targets.SetSpeed(SIEGE_SHOT_SPEED);
        }
        Spell* spell = new Spell(vehicle, info, TRIGGERED_NONE);
        spell->m_targets = targets;
        SpellCastResult const result = spell->CheckPetCast(nullptr);
        if (result != SpellCastResult::SPELL_CAST_OK)
        {
            SF_LOG_DEBUG("modules", "[mod-playerbots] Strand: spell %u fails with %u at %.0f yd.", spellId, uint32(result), distance);
            spell->finish(false);
            delete spell;
            return false;
        }
        spell->prepare(&spell->m_targets);
        vehicle->AddCreatureSpellCooldown(spellId);
        return true;
    }
}

bool PlayerbotAI::StrandMoveTo(Unit* mover, float x, float y, float z, float radius, uint32 elapsed)
{
    BattlegroundSA* sa = StrandOf(_bot);
    if (!sa || mover->GetExactDist(x, y, z) <= radius)
        return false;

    BotStrand::Step const step = BotStrand::NextStep({ mover->GetPositionX(), mover->GetPositionY(), mover->GetPositionZ() },
        { x, y, z }, BrokenGates(sa));
    bool const moving = mover->GetMotionMaster()->GetCurrentMovementGeneratorType() == POINT_MOTION_TYPE
        && !mover->movespline->Finalized();
    bool const breach = step.move == BotStrand::Move::Breach;
    if (breach != _strandBreach)
    {
        _strandBreach = breach;
        _pvpAdvanceMs = STEP_INTERVAL; // a new stretch: do not wait for the old one to end
    }
    else if (breach && moving)
        return true;

    if (step.move == BotStrand::Move::Blocked && mover->GetExactDist2d(step.to.x, step.to.y) <= radius + 3.0f)
        return false;

    if (breach)
    {
        if (mover == _bot)
            TryDismount();
        BotMovement::MoveStraight(mover, step.to.x, step.to.y, step.to.z);
        return true;
    }
    if (mover == _bot)
        return BgMoveTo(step.to.x, step.to.y, step.to.z, elapsed);

    _pvpAdvanceMs += elapsed;
    if (_pvpAdvanceMs < STEP_INTERVAL && moving)
        return true;
    _pvpAdvanceMs = 0;
    return BotMovement::Drive(mover, step.to.x, step.to.y, step.to.z);
}

bool PlayerbotAI::HandleStrand(Battleground* bg, uint32 elapsed)
{
    BattlegroundSA* sa = static_cast<BattlegroundSA*>(bg);
    bool const attacking = _bot->GetTeamId() == sa->Attackers;
    bool const active = sa->IsSiegeRoundActive();
    if (bg->GetStatus() == STATUS_WAIT_LEAVE)
        return true;
    if (!active && attacking)
        return true; // on the boat

    // The boat has landed: ashore.
    if (Transport* boat = _bot->GetTransport())
    {
        if (!active)
            return true;
        boat->RemovePassenger(_bot);
        BotStrand::Point const& land = _bot->GetExactDist2d(LANDING[0].x, LANDING[0].y) < _bot->GetExactDist2d(LANDING[1].x, LANDING[1].y)
            ? LANDING[0] : LANDING[1];
        _bot->NearTeleportTo(land.x, land.y, land.z, _bot->GetOrientation());
        if (_bot->IsBeingTeleportedNear())
            _bot->GetSession()->FinalizeBotTeleport();
        return true;
    }

    // Taking a flag runs to its end: the rotation must not cut it short.
    if (_bgCastGuid)
    {
        if (BotMovement::IsCasting(_bot))
            return true;
        _bgCastGuid = 0;
    }

    BotStrand::Broken const broken = BrokenGates(sa);
    uint32 const slot = BotSlot(_bot);
    uint32 const gate = BotStrand::NextGate(broken, slot);
    Unit* enemy = SelectPvpTarget(FIGHT_RANGE);
    // Hit by a cannon with nobody in reach is no fight: go on.
    bool const busy = BotMovement::IsCasting(_bot) || (_bot->IsInCombat() && (enemy || GetForcedTarget()))
        || (!_bot->IsInCombat() && NeedsRestPublic());

    // A siege weapon in reach comes before the players (the rotation takes it from here).
    auto focusSiege = [&](bool demolishers) -> bool
    {
        if (GetForcedTarget())
            return true;
        if (GetCombatRole() == CombatRole::Healer)
            return false;
        Creature* target = nullptr;
        if (IsRangedClass()) // the others do not get up the walls the guns stand on
            target = EnemySiege(_bot, _bot, sa, demolishers, CAST_FOCUS_RANGE);
        if (!target && demolishers)
            target = EnemySiege(_bot, _bot, sa, true, HUNT_RANGE, true);
        if (!target)
            return false;
        SetForcedTarget(target);
        return true;
    };

    if (!attacking)
    {
        if (!BotStrand::InnerOpen(broken))
        {
            BotStrand::Post const post = BotStrand::DefenderPost(slot);
            Creature* cannon = post.cannon >= 0 ? StrandCreature(_bot, sa, uint32(post.cannon)) : nullptr;
            if (!CanBoard(_bot, cannon))
                cannon = nullptr;
            if (cannon && _bot->GetExactDist(post.at.x, post.at.y, post.at.z) < 4.0f && _bot->GetDistance(cannon) < CANNON_BOARD_RANGE)
            {
                TryDismount();
                BotMovement::StopAndIdle(_bot);
                cannon->HandleSpellClick(_bot, 0);
                return true;
            }
            if (busy)
                return false;
            if (active && !cannon && focusSiege(true))
                return false;
            return StrandMoveTo(_bot, post.at.x, post.at.y, post.at.z, cannon ? 2.0f : 6.0f, elapsed);
        }
        if (busy)
            return false;
        // Fall back: stand before the next gate, at the end around the relic.
        BotStrand::Point at = gate == BotStrand::Relic ? BotStrand::Point{ 840.0f, -108.8f, 112.1f } : BotStrand::FrontOf(gate);
        at.y += (float(slot % 3) - 1.0f) * 6.0f;
        at.x += gate == BotStrand::Relic ? 0.0f : float(slot % 9 / 3) * 5.0f;
        if (focusSiege(true))
            return false;
        return StrandMoveTo(_bot, at.x, at.y, at.z, 6.0f, elapsed);
    }

    if (gate == BotStrand::Relic)
    {
        GameObject* relic = StrandObject(_bot, sa, BG_SA_TITAN_RELIC);
        if (!relic || (busy && _bot->GetDistance(relic) > RELIC_RUSH_RANGE))
            return false;
        if (_bot->IsWithinDistInMap(relic, INTERACTION_DISTANCE))
        {
            TryDismount();
            BotMovement::StopAndIdle(_bot);
            relic->Use(_bot);
            return true;
        }
        return StrandMoveTo(_bot, relic->GetPositionX(), relic->GetPositionY(), relic->GetPositionZ(), 2.0f, elapsed);
    }

    BotStrand::Job const job = BotStrand::AttackJob(slot);
    if (job == BotStrand::Job::Driver)
        if (Creature* vehicle = DemolisherFor(_bot, sa, slot, broken))
        {
            float const distance = _bot->GetDistance(vehicle);
            if (busy && distance > DRIVER_RUSH_RANGE)
                return false;
            if (distance <= BOARD_RANGE)
            {
                TryDismount();
                BotMovement::StopAndIdle(_bot);
                vehicle->HandleSpellClick(_bot, 0);
                return true;
            }
            return StrandMoveTo(_bot, vehicle->GetPositionX(), vehicle->GetPositionY(), vehicle->GetPositionZ(), 1.0f, elapsed);
        }

    if (busy)
        return false;

    if (job == BotStrand::Job::Graveyard)
    {
        std::array<bool, 5> ours{};
        for (uint32 n = BotStrand::RightGraveyard; n <= BotStrand::CentralGraveyard; ++n)
            ours[n] = sa->GetGraveyardOwner(n) == uint32(sa->Attackers);
        if (uint32 const graveyard = BotStrand::GraveyardToTake(broken, ours, slot))
        {
            uint32 const flag = graveyard == BotStrand::RightGraveyard ? BG_SA_RIGHT_FLAG
                : graveyard == BotStrand::LeftGraveyard ? BG_SA_LEFT_FLAG : BG_SA_CENTRAL_FLAG;
            if (GameObject* banner = StrandObject(_bot, sa, flag))
            {
                if (_bot->IsWithinDistInMap(banner, INTERACTION_DISTANCE - 1.0f))
                    return BgUseObject(banner, elapsed);
                return StrandMoveTo(_bot, banner->GetPositionX(), banner->GetPositionY(), banner->GetPositionZ(), 1.0f, elapsed);
            }
        }
    }

    // With the demolishers: behind the place they stand to break the gate.
    if (focusSiege(false))
        return false;
    BotStrand::Point at = BotStrand::FrontOf(gate);
    at.x += 6.0f;
    at.y += (float(slot % 3) - 1.0f) * 6.0f;
    return StrandMoveTo(_bot, at.x, at.y, at.z, 6.0f, elapsed);
}

bool PlayerbotAI::UpdateStrandVehicle()
{
    BattlegroundSA* sa = StrandOf(_bot);
    Creature* vehicle = sa && _bot->GetVehicleBase() ? _bot->GetVehicleBase()->ToCreature() : nullptr;
    if (!vehicle)
        return false;

    bool const cannon = vehicle->GetEntry() == NPC_ANTI_PERSONNAL_CANNON;
    if (!cannon && vehicle->GetEntry() != NPC_DEMOLISHER_SA)
        return false;
    // Players may ride along in a bot's demolisher, bots only drive.
    if (vehicle->GetVehicleKit()->GetPassenger(0) != _bot)
        return true;

    bool const attacking = _bot->GetTeamId() == sa->Attackers;
    bool const active = sa->IsSiegeRoundActive();
    BotStrand::Broken const broken = BrokenGates(sa);
    if (attacking == cannon || !vehicle->IsAlive() || (!active && !cannon) || sa->GetStatus() == STATUS_WAIT_LEAVE)
    {
        _bot->ExitVehicle();
        return true;
    }
    if (vehicle->IsNonMeleeSpellCasted(false))
        return true;

    if (cannon)
    {
        if (!active)
            return true;
        SpellInfo const* shot = sSpellMgr->GetSpellInfo(SPELL_CANNON_BLAST);
        float const minRange = shot ? shot->GetMinRange(false) : 0.0f;
        float const maxRange = shot ? shot->GetMaxRange(false, vehicle) : 0.0f;
        Unit* target = EnemySiege(_bot, vehicle, sa, true, maxRange);
        if (!target)
            target = SelectPvpTarget(maxRange);
        if (target)
            SiegeCast(vehicle, SPELL_CANNON_BLAST, target, minRange, maxRange);
        else if (BotStrand::InnerOpen(broken))
            _bot->ExitVehicle(); // they are past it
        return true;
    }

    uint32 const gate = BotStrand::NextGate(broken, BotSlot(_bot));
    if (gate == BotStrand::Relic)
    {
        _bot->ExitVehicle(); // the relic is for hands
        return true;
    }
    GameObject* target = StrandObject(_bot, sa, gate);
    BotStrand::Point const front = BotStrand::FrontOf(gate);
    BotStrand::Point const here{ vehicle->GetPositionX(), vehicle->GetPositionY(), vehicle->GetPositionZ() };
    if (target && BotStrand::ZoneOf(here) == BotStrand::Before(gate) && !_strandBreach
        && (SiegeCast(vehicle, SPELL_RAM, target, 0.0f, RAM_RANGE)
            || SiegeCast(vehicle, SPELL_HURL_BOULDER, target, RAM_RANGE, BOULDER_RANGE)))
        return true;
    // Boulders on the way, up to the gate for the ram.
    StrandMoveTo(vehicle, front.x - (RAM_RANGE - 10.0f), front.y, front.z, 2.0f, VEHICLE_TICK);
    return true;
}
