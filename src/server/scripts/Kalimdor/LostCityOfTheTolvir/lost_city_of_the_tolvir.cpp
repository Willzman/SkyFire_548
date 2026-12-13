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
 * (Legends-of-Azeroth-Pandaria-5.4.8 src/server/scripts/Kalimdor/LostCityOfTheTolvir/lost_city_of_the_tolvir.cpp, GPL v2 or later).
 * Mechanical API changes by skyfire_port_plan/tools/loa2sf.ps1, the rest by hand.
 */

#include "ScriptMgr.h"
#include "../../Pandaria/pandaria_loa_compat.h"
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
#include "lost_city_of_the_tolvir.h"

namespace
{

enum Spells
{
    // Pygmy Brute
    SPELL_IMPALE                = 83783,
    SPELL_SHOCKWAVE             = 83785,

    // Wind Tunnel
    SPELL_SLIPSTREAM            = 85016,
};


const Position RopeBeamPos[8]=
{
    { -11095.3f, -1357.22f, 11.5751f, 0.0f },
    { -11093.6f, -1356.25f, 17.2975f, 0.0f },
    { -11097.3f, -1347.20f, 17.1596f, 0.0f },
    { -11099.0f, -1347.01f, 11.4107f, 0.0f },
    { -11087.8f, -1379.89f, 11.4035f, 0.0f },
    { -11086.9f, -1378.05f, 17.2635f, 0.0f },
    { -11090.6f, -1369.01f, 17.2757f, 0.0f },
    { -11092.2f, -1367.89f, 11.1261f, 0.0f },
};

const uint32 SpellRopBeam[4] = { 84168, 84167, 84171, 84172 };

class npc_enslaved_bandit_tv : public CreatureScript
{
    public:
        npc_enslaved_bandit_tv() : CreatureScript("npc_enslaved_bandit_tv") { }

        struct npc_enslaved_bandit_tvAI : public ScriptedAI
        {
            npc_enslaved_bandit_tvAI(Creature* creature) : ScriptedAI(creature)
            {
                RopeBeam();
            }

            void Reset() override { }

            void RopeBeam()
            {
                if (me->GetDistance2d(RopeBeamPos[0].m_positionX, RopeBeamPos[0].m_positionY) < 10.0f)
                {
                    me->SetCanFly(true);
                    me->setActive(true);
                    me->SetReactState(REACT_PASSIVE);
                    me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE);

                    for (int i = 0; i < 4; ++i)
                        if (Creature* beam = me->SummonCreature(37231, RopeBeamPos[i]))
                        {
                            beam->setActive(true);
                            beam->SetCanFly(true);
                            me->CastSpell(beam, SpellRopBeam[i], true);
                        }
                }
                else if (me->GetDistance2d(RopeBeamPos[4].m_positionX, RopeBeamPos[4].m_positionY) < 10.0f)
                {
                    me->SetCanFly(true);
                    me->setActive(true);
                    me->SetReactState(REACT_PASSIVE);
                    me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE);

                    for (int i = 4; i < 8; ++i)
                        if (Creature* beam = me->SummonCreature(37231, RopeBeamPos[i]))
                        {
                            beam->setActive(true);
                            beam->SetCanFly(true);
                            me->CastSpell(beam, SpellRopBeam[i - 4], true);
                        }
                }

                ScriptedAI::EnterEvadeMode();
            }

            void UpdateAI(uint32 /*diff*/) override
            {
                if (!UpdateVictim())
                    return;

                DoMeleeAttackIfReady();
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return GetInstanceAI<npc_enslaved_bandit_tvAI>(creature);
        }
};

class npc_pygmy_brute_tv : public CreatureScript
{
    public:
        npc_pygmy_brute_tv() : CreatureScript("npc_pygmy_brute_tv") { }

        struct npc_pygmy_brute_tvAI : public ScriptedAI
        {
            npc_pygmy_brute_tvAI(Creature* creature) : ScriptedAI(creature) { }

            uint32 uiSummonTimer;
            uint32 uiImpaleTimer;
            uint32 uiShockwaveTimer;
            uint8 uiSummonMask;

            void Reset() override
            {
                uiSummonTimer = 500;
                uiImpaleTimer = urand(3000, 7000);
                uiShockwaveTimer = urand(7000, 15000);
                uiSummonMask = 1;
            }

            void UpdateAI(uint32 diff) override
            {
                if (uiSummonMask)
                {
                    if (uiSummonTimer <= diff)
                    {
                        if (Vehicle* vehicle = me->GetVehicleKit())
                        {
                            float x, y, z;
                            me->GetPosition(x, y, z);
                            uiSummonTimer = 500;

                            switch (uiSummonMask)
                            {
                                case 1:
                                    {
                                        ++uiSummonMask;

                                        if (!vehicle->GetPassenger(0))
                                            if (TempSummon* pygmy = me->SummonCreature(44897, x, y, z, 0.0f, TempSummonType::TEMPSUMMON_CORPSE_DESPAWN, 30000))
                                                pygmy->EnterVehicle(me);
                                    }
                                    break;
                                case 2:
                                    {
                                        uiSummonMask = 0;

                                        if (Unit* passenger = vehicle->GetPassenger(0))
                                            if (Vehicle* veh_pygmy = passenger->GetVehicleKit())
                                                if (!veh_pygmy->GetPassenger(0))
                                                    if (Creature* pygmy = me->SummonCreature(44898, x, y, z, 0.0f, TempSummonType::TEMPSUMMON_CORPSE_DESPAWN, 30000))
                                                        pygmy->EnterVehicle(passenger);
                                    }
                                    break;
                            }
                        }
                    }
                    else
                        uiSummonTimer -= diff;
                }

                if (!UpdateVictim())
                    return;

                if (uiImpaleTimer <= diff)
                {
                    uiImpaleTimer = urand(10000, 25000);
                    me->CastSpell(me->GetVictim(), 83783, false);
                }
                else
                    uiImpaleTimer -= diff;

                if (uiShockwaveTimer <= diff)
                {
                    uiShockwaveTimer = urand(10000, 25000);
                    me->CastSpell(me, 83785, false);
                }
                else
                    uiShockwaveTimer -= diff;

                DoMeleeAttackIfReady();
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return GetInstanceAI<npc_pygmy_brute_tvAI>(creature);
        }
};

// The wind tunnel is upstream SkyFire's (ported there from The Cataclysm Preservation Project 4.3.4):
// the same ride as LoA's, with the passenger crash fixed, a wider landing range and the unlock checked live.
enum WindTunnelMisc
{
    SPELL_RIDE_VEHICLE_HARDCODED = 46598,

    NPC_WIND_TUNNEL_LANDING_ZONE = 48097,

    WIND_TUNNEL_RIDE_TIME       = 2000,
    LANDING_RIDE_TIME           = 1000,
    LANDING_ZONE_RANGE          = 130,
    UNLOCK_CHECK_TIME           = 1000
};

// The wind tunnels around the ruins take the party up to the platform of Siamat once the three other bosses are dead:
// a passenger rides for two seconds, then the slipstream throws him on the landing zone
struct npc_wind_tunnel : public ScriptedAI
{
    explicit npc_wind_tunnel(Creature* creature) : ScriptedAI(creature), _unlockTimer(0)
    {
        me->setActive(true);
    }

    void Reset() override
    {
        // The core takes the click flag off a vehicle that has no usable seat
        me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);
        UpdateVisibility();
    }

    void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
    {
        if (passenger->GetTypeId() != TypeID::TYPEID_PLAYER)
            return;

        _passengers.remove_if(PassengerCheck(passenger->GetGUID()));
        if (apply)
            _passengers.push_back(std::make_pair(passenger->GetGUID(), uint32(WIND_TUNNEL_RIDE_TIME)));
    }

    void UpdateAI(uint32 diff) override
    {
        if (_unlockTimer <= diff)
        {
            UpdateVisibility();
            _unlockTimer = UNLOCK_CHECK_TIME;
        }
        else
            _unlockTimer -= diff;

        for (std::list<std::pair<uint64, uint32> >::iterator itr = _passengers.begin(); itr != _passengers.end();)
        {
            if (itr->second > diff)
            {
                itr->second -= diff;
                ++itr;
                continue;
            }

            // The entry leaves the list first: ExitVehicle() calls PassengerBoarded(), which removes it from the list too
            uint64 passengerGuid = itr->first;
            itr = _passengers.erase(itr);

            // Only a player who still sits in this tunnel is taken on, and one that finds no landing zone gets out
            Player* player = Unit::GetPlayer(*me, passengerGuid);
            if (player && player->GetVehicleBase() == me)
            {
                Creature* landing = me->FindNearestCreature(NPC_WIND_TUNNEL_LANDING_ZONE, float(LANDING_ZONE_RANGE));
                player->ExitVehicle();
                if (landing)
                {
                    player->CastSpell(player, SPELL_SLIPSTREAM, true);
                    player->CastSpell(landing, SPELL_RIDE_VEHICLE_HARDCODED, true);

                    if (Aura* aura = landing->GetAura(SPELL_RIDE_VEHICLE_HARDCODED, player->GetGUID()))
                        aura->SetDuration(LANDING_RIDE_TIME);
                }
            }
        }
    }

private:
    void UpdateVisibility()
    {
        InstanceScript* instance = me->GetInstanceScript();
        bool unlocked = instance && instance->GetBossState(DATA_GENERAL_HUSAM) == DONE && instance->GetBossState(DATA_LOCKMAW) == DONE
            && instance->GetBossState(DATA_HIGH_PROPHET_BARIM) == DONE;

        if (me->IsVisible() != unlocked)
            me->SetVisible(unlocked);
    }

    struct PassengerCheck
    {
        explicit PassengerCheck(uint64 guid) : _guid(guid) { }
        bool operator()(std::pair<uint64, uint32> const& passenger) const { return passenger.first == _guid; }
        uint64 _guid;
    };

    std::list<std::pair<uint64, uint32> > _passengers;
    uint32 _unlockTimer;
};

} // namespace

void AddSC_lost_city_of_the_tolvir()
{
    new npc_enslaved_bandit_tv();
    new npc_pygmy_brute_tv();
    RegisterCreatureAI(npc_wind_tunnel);
}