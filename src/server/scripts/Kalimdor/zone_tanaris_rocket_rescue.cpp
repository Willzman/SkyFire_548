/*
* This file is part of the Pandaria 5.4.8 Project. See THANKS file for Copyright information
*
* This program is free software; you can redistribute it and/or modify it
* under the terms of the GNU General Public License as published by the
* Free Software Foundation; either version 2 of the License, or (at your
* option) any later version.
*
* This program is distributed in the hope that it will be useful, but WITHOUT
* ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
* FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
* more details.
*
* You should have received a copy of the GNU General Public License along
* with this program. If not, see <http://www.gnu.org/licenses/>.
*/

/*
 * Ported to Project SkyFire from Legends-of-Azeroth-Pandaria-5.4.8
 * (src/server/scripts/Kalimdor/zone_tanaris.cpp, GPL v2 or later).
 * Mechanical API changes by skyfire_port_plan/tools/loa2sf.ps1, the rest by hand.
 */

/* ScriptData
SDName: Tanaris
SD%Complete: 80
SDComment: Quest support: 648, 10277, 10279(Special flight path).
SDCategory: Tanaris
EndScriptData */

/* ContentData
npc_custodian_of_time
npc_steward_of_time
npc_OOX17
EndContentData */

#include "ScriptMgr.h"
#include "../Pandaria/pandaria_loa_compat.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "InstanceScript.h"
#include "SpellScript.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "Spell.h"
#include "Player.h"
#include "Group.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "CellImpl.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "PassiveAI.h"
#include "CombatAI.h"
#include "Vehicle.h"
#include "MoveSplineInit.h"
#include "TemporarySummon.h"
#include "Containers.h"
#include <random>
#include "ScriptedEscortAI.h"
#include "ScriptedFollowerAI.h"
#include "WorldSession.h"
#include "SpellAuras.h"

// "Rocket Rescue" (24910 Horde / 25050 Alliance): the Steamwheedle rescue balloon's flight from Gadgetzan over the
// Steamwheedle Port ruins, its throwing station, the emergency rocket pack and the life rockets, from
// LoA-Pandaria-Playerbots' zone_tanaris.cpp. The rest of that file is in our zone_tanaris.cpp already.
namespace tanaris_rocket_rescue
{
enum TanarisData
{
    SPELL_EMERGENCY_ROCKET_PACK             = 75730,
    SPELL_ENABLE_ABILITIES                  = 75990,
    SPELL_TEMP_INVISIBILITY                 = 3680,
    SPELL_ROCKET_RESCUE_PACK_BLASTOFF       = 75710,
    SPELL_SLOW_FALL                         = 130,

    NPC_STEAMWHEEDLE_BALLOON                = 40505,
    NPC_STEAMWHEEDLE_SURVIVOR               = 38571,
    NPC_STEAMWHEEDLE_SURVIVOR_CREDIT        = 38576,

    EVENT_RIDE_INVOKER                      = 1,
    EVENT_START_WAYPOINT                    = 2,
    EVENT_BOARD_TIMEOUT                     = 3,

    ACTION_RIDE_INVOKER                     = 1,
    ACTION_ENABLE_ABILITIES                 = 2,
    ACTION_START_WP                         = 3,

    POINT_BALLOON_TAKEOFF                   = 1,
    POINT_BALLOON_PATROL                    = 2,

    QUEST_ENTRY_ROCKET_RESCUE_A             = 25050,
    QUEST_ENTRY_ROCKET_RESCUE_H             = 24910
};

// Rocket Rescue balloon flight: a short take-off leg from the Gadgetzan docks to the
// Steamwheedle Port ruins, then a closed patrol loop over the ruins (its last point is the
// last take-off point, so the loop restarts seamlessly).
Position const SteamwheedleBalloonTakeoffPath[] =
{
    { -7090.10f, -3909.76f, 75.0f },
    { -7050.32f, -4211.33f, 75.0f },
    { -6875.14f, -4618.66f, 75.0f }
};

Position const SteamwheedleBalloonPatrolPath[] =
{
    { -6796.45f, -4735.78f, 75.0f },
    { -6767.71f, -4796.64f, 75.0f },
    { -6767.39f, -4889.12f, 75.0f },
    { -6869.06f, -4908.59f, 75.0f },
    { -6980.09f, -4898.15f, 75.0f },
    { -7089.12f, -4832.38f, 75.0f },
    { -7098.96f, -4682.06f, 75.0f },
    { -7086.16f, -4553.28f, 75.0f },
    { -7141.32f, -4441.87f, 75.0f },
    { -7068.47f, -4360.89f, 75.0f },
    { -6998.87f, -4385.42f, 75.0f },
    { -6929.76f, -4617.46f, 75.0f },
    { -6875.14f, -4618.66f, 75.0f }
};

class npc_steamwheedle_balloon : public CreatureScript
{
public:
    npc_steamwheedle_balloon() : CreatureScript("npc_steamwheedle_balloon") { }

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        if (player->GetQuestStatus(QUEST_ENTRY_ROCKET_RESCUE_H) == QUEST_STATUS_INCOMPLETE ||
            player->GetQuestStatus(QUEST_ENTRY_ROCKET_RESCUE_A) == QUEST_STATUS_INCOMPLETE)
        {
            if (!player->GetVehicleBase() && !creature->HasAura(SPELL_TEMP_INVISIBILITY))
            {
                if (Creature* balloon = player->SummonCreature(NPC_STEAMWHEEDLE_BALLOON,
                    creature->GetPositionX(), creature->GetPositionY(), creature->GetPositionZ(),
                    creature->GetOrientation(), TempSummonType::TEMPSUMMON_MANUAL_DESPAWN, 600000))
                {
                    // The summoned balloon uses vehicle 752, which provides the controllable casting seat
                    // (rocket / bomb action bar) on the balloon itself; no nested accessory vehicle.
                    player->EnterVehicle(balloon, 0);
                    creature->AddAura(SPELL_TEMP_INVISIBILITY, creature);
                }
            }
        }
        return true;
    }
};

class npc_steamwheedle_balloon_escort : public CreatureScript
{
public:
    npc_steamwheedle_balloon_escort() : CreatureScript("npc_steamwheedle_balloon_escort") { }

    struct npc_steamwheedle_balloon_escortAI : public ScriptedAI
    {
        npc_steamwheedle_balloon_escortAI(Creature* creature) : ScriptedAI(creature) { }

        void OnCharmed(bool /*apply*/) override { }

        void MovementInform(uint32 type, uint32 point) override
        {
            if (type != EFFECT_MOTION_TYPE)
                return;

            switch (point)
            {
                case POINT_BALLOON_TAKEOFF:
                case POINT_BALLOON_PATROL:
                    StartPatrol();
                    break;
                default:
                    break;
            }
        }

        void IsSummonedBy(Unit* owner) override
        {
            if (owner->GetTypeId() != TypeID::TYPEID_PLAYER)
            {
                me->DespawnOrUnsummon();
                return;
            }

            playerGuid = owner->GetGUID();
            me->SetReactState(REACT_PASSIVE);
            me->SetDisableGravity(true);

            // Boarding is asynchronous. Poll as a fallback in case the passenger callback is
            // delivered before the AI update begins.
            events.ScheduleEvent(EVENT_START_WAYPOINT, 250);
            // Never leave an unattended balloon flying: if the player does not get on, remove it.
            events.ScheduleEvent(EVENT_BOARD_TIMEOUT, 10s);
        }

        void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
        {
            if (passenger->GetTypeId() != TypeID::TYPEID_PLAYER || passenger->GetGUID() != playerGuid)
                return;

            if (!apply)
            {
                // The rider left (rocket pack, death, logout, dismount): the balloon is private to
                // that player, so it goes away with them.
                if (!despawning)
                {
                    despawning = true;
                    me->DespawnOrUnsummon(1000);
                }
                return;
            }

            boarded = true;

            // Arm the rescue spells as soon as the player is seated: all of them require the
            // "Enable Abilities" aura on the vehicle.
            DoAction(ACTION_ENABLE_ABILITIES);
            passenger->ToPlayer()->VehicleSpellInitialize();
            events.RescheduleEvent(EVENT_START_WAYPOINT, 500);
        }

        void DoAction(int32 action) override
        {
            switch (action)
            {
                case ACTION_START_WP:
                    if (started)
                        break;

                    started = true;
                    me->GetMotionMaster()->MoveSmoothPath(
                        POINT_BALLOON_TAKEOFF, SteamwheedleBalloonTakeoffPath,
                        std::size(SteamwheedleBalloonTakeoffPath), false, true);
                    break;
                case ACTION_ENABLE_ABILITIES:
                    me->AddAura(SPELL_ENABLE_ABILITIES, me);
                    break;
                default:
                    break;
            }
        }

        void UpdateAI(uint32 diff) override
        {
            events.Update(diff);

            while (uint32 eventId = events.ExecuteEvent())
            {
                switch (eventId)
                {
                    case EVENT_START_WAYPOINT:
                    {
                        Player* player = ObjectAccessor::GetPlayer(*me, playerGuid);
                        if (player && player->GetVehicleBase() == me)
                            DoAction(ACTION_START_WP);
                        else if (!started)
                            events.ScheduleEvent(EVENT_START_WAYPOINT, 250);
                        break;
                    }
                    case EVENT_BOARD_TIMEOUT:
                        if (!boarded && !despawning)
                        {
                            despawning = true;
                            me->DespawnOrUnsummon();
                        }
                        break;
                    default:
                        break;
                }
            }
        }

    private:
        void StartPatrol()
        {
            me->GetMotionMaster()->MoveSmoothPath(
                POINT_BALLOON_PATROL, SteamwheedleBalloonPatrolPath,
                std::size(SteamwheedleBalloonPatrolPath), false, true);
        }

        EventMap events;
        uint64 playerGuid;
        bool started = false;
        bool boarded = false;
        bool despawning = false;
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_steamwheedle_balloon_escortAI(creature);
    }
};

struct npc_balloon_throwing_station : public ScriptedAI
{
    npc_balloon_throwing_station(Creature* creature) : ScriptedAI(creature) { }

    EventMap events;

    void OnCharmed(bool apply) override { }

    void IsSummonedBy(Unit* owner) override
    {
        events.ScheduleEvent(EVENT_RIDE_INVOKER, Milliseconds(1 * IN_MILLISECONDS + 500));
        me->SetReactState(REACT_PASSIVE);
    }

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_RIDE_INVOKER:
            {
                if (Unit* myOwner = me->ToTempSummon()->GetSummoner())
                {
                    if (Unit* ownerOwner = myOwner->ToTempSummon()->GetSummoner())
                        ownerOwner->EnterVehicle(me, 0);
                }
                break;
            }
            case ACTION_ENABLE_ABILITIES:
            {
                me->AddAura(SPELL_ENABLE_ABILITIES, me);
                break;
            }
            default:
                break;
        }
    }

    void UpdateAI(uint32 diff) override
    {
        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_RIDE_INVOKER:
                {
                    events.CancelEvent(EVENT_RIDE_INVOKER);
                    DoAction(ACTION_RIDE_INVOKER);
                    break;
                }
                default:
                    break;
            }
        }
    }
};

class spell_emergency_rocket_pack : public SpellScript
{
    PrepareSpellScript(spell_emergency_rocket_pack);

    void HandleReturnToGadgetzan()
    {
        Unit* caster = GetCaster();
        if (!caster)
            return;

        Vehicle* vehicle = caster->GetVehicleKit();
        if (!vehicle)
            return;

        if (Unit* passenger = vehicle->GetPassenger(0))
        {
            if (Creature* vehicleCreature = vehicle->GetBase()->ToCreature())
                vehicleCreature->DespawnOrUnsummon(2000);

            passenger->ExitVehicle();
            passenger->RemoveAurasDueToSpell(SPELL_EMERGENCY_ROCKET_PACK);
            passenger->CastSpell(caster, SPELL_EMERGENCY_ROCKET_PACK, true);
            // The rocket-pack visual is a permanent aura in the spell data: cap it.
            if (Aura* rocketPack = passenger->GetAura(SPELL_EMERGENCY_ROCKET_PACK))
            {
                rocketPack->SetMaxDuration(10 * IN_MILLISECONDS);
                rocketPack->SetDuration(10 * IN_MILLISECONDS);
            }
            // The flight back ends 64 yards above Gadgetzan: land softly.
            passenger->CastSpell(passenger, SPELL_SLOW_FALL, true);
            passenger->GetMotionMaster()->MoveJump(-7114.65f, -3888.82f, 75.0f, 45.0f, 25.0f, 10);
        }
    }

    void Register() override
    {
        AfterCast += SpellCastFn(spell_emergency_rocket_pack::HandleReturnToGadgetzan);
    }
};

// Rocket Delivery Impact (72337), triggered by Deliver Life-Rocket (75560): the dummy effect hits every
// Steamwheedle Survivor within 10 yards of the impact point (target list built from the spell's
// implicit-target conditions). Each survivor rescued gives the rider one 38576 credit.
class spell_rocket_rescue_deliver_life_rocket : public SpellScript
{
    PrepareSpellScript(spell_rocket_rescue_deliver_life_rocket);

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Creature* survivor = GetHitCreature();
        if (!caster || !survivor || survivor->GetEntry() != NPC_STEAMWHEEDLE_SURVIVOR || !survivor->IsAlive())
            return;

        Player* player = caster->GetCharmerOrOwnerPlayerOrPlayerItself();
        if (!player)
            if (Vehicle* vehicle = caster->GetVehicleKit())
                if (Unit* passenger = vehicle->GetPassenger(0))
                    player = passenger->ToPlayer();

        if (!player ||
            (player->GetQuestStatus(QUEST_ENTRY_ROCKET_RESCUE_H) != QUEST_STATUS_INCOMPLETE &&
             player->GetQuestStatus(QUEST_ENTRY_ROCKET_RESCUE_A) != QUEST_STATUS_INCOMPLETE))
            return;

        player->KilledMonsterCredit(NPC_STEAMWHEEDLE_SURVIVOR_CREDIT);
        // The survivor blasts off with the rocket pack and respawns later.
        survivor->CastSpell(survivor, SPELL_ROCKET_RESCUE_PACK_BLASTOFF, true);
        survivor->DespawnOrUnsummon(2000);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_rocket_rescue_deliver_life_rocket::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// The rocket-pack visual aura is permanent in the spell data; older rides could leave it saved on the character.
class player_rocket_rescue_aura_cleanup : public PlayerScript
{
public:
    player_rocket_rescue_aura_cleanup() : PlayerScript("player_rocket_rescue_aura_cleanup") { }

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        player->RemoveAurasDueToSpell(SPELL_EMERGENCY_ROCKET_PACK);
    }
};
}

void AddSC_tanaris_rocket_rescue()
{
    using namespace tanaris_rocket_rescue;
    new npc_steamwheedle_balloon();
    new npc_steamwheedle_balloon_escort();
    new creature_script<npc_balloon_throwing_station>("npc_balloon_throwing_station");
    new spell_script<spell_emergency_rocket_pack>("spell_emergency_rocket_pack");
    new spell_script<spell_rocket_rescue_deliver_life_rocket>("spell_rocket_rescue_deliver_life_rocket");
    new player_rocket_rescue_aura_cleanup();
}
