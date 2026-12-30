/*
* This file is part of the Legends of Azeroth Pandaria Project. See THANKS file for Copyright information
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
 * (src/server/scripts/Pandaria/WanderingIsland/zone_wandering_island_{north,east,south}.cpp, GPL v2 or later).
 * Mechanical API changes by skyfire_port_plan/tools/loa2sf.ps1, the rest by hand.
 */


/*
 * Wandering Isle scripts SkyFire's DB binds but zone_wandering_island.cpp lacks (PLAN.md P1).
 * The rest of the zone stays in zone_wandering_island.cpp, where SkyFire is ahead.
 */

#include "ScriptMgr.h"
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

namespace
{

// From LoA zone_wandering_island_north.cpp
class boss_li_fei : public CreatureScript
{
    public:
        boss_li_fei() : CreatureScript("boss_li_fei") { }

        bool OnQuestAccept(Player* /*player*/, Creature* /*creature*/, Quest const* /*quest*/) override
        {
            // TODO: there is some kick spell casted on retail at quest accept
            return true;
        }
};

// From LoA zone_wandering_island_east.cpp
class npc_nourished_yak : public CreatureScript
{
    public:
        npc_nourished_yak() : CreatureScript("npc_nourished_yak") { }

        struct npc_nourished_yakAI : public npc_escortAI
        {
            npc_nourished_yakAI(Creature* creature) : npc_escortAI(creature)
            { }

            uint32 IntroTimer;
            uint8 waypointToEject;

            void Reset() override
            {
                waypointToEject = 100;

                if (me->IsSummon())
                {
                    IntroTimer = 2500;

                    // Each ride has its own yak, summoned with its cart by the cart's click spell
                    // (107784, 108933, 114453). The last two routes were generated on the navmesh
                    // (sql 2026_12_10_world_wandering_isle_carts.sql): drop the rider at their end.
                    switch (me->GetEntry())
                    {
                        case 57207: waypointToEject = 24; break; // The Singing Pools -> Dai-Lo Farmstead
                        case 59498: waypointToEject = 24; break; // Dai-Lo Farmstead -> Temple of Five Dawns
                        case 57742: waypointToEject = 26; break; // Wreck of the Skyseeker -> Temple of Five Dawns
                        default: break;
                    }
                }
                else
                    IntroTimer = 0;
            }

            void WaypointReached(uint32 waypointId) override
            {
                if (waypointId == waypointToEject)
                {
                    if (Creature* vehicle = GetClosestCreatureWithEntry(me, 57208, 50.0f))
                        vehicle->DespawnOrUnsummon();
                    if (Creature* vehicle = GetClosestCreatureWithEntry(me, 59496, 50.0f))
                        vehicle->DespawnOrUnsummon();
                    if (Creature* vehicle = GetClosestCreatureWithEntry(me, 57740, 50.0f))
                        vehicle->DespawnOrUnsummon();
                }
            }

            void UpdateAI(uint32 diff) override
            {
                if (IntroTimer)
                {
                    if (IntroTimer <= diff)
                    {
                        SetRun(true); Start(false);
                        IntroTimer = 0;
                    }
                    else
                        IntroTimer -= diff;
                }

                npc_escortAI::UpdateAI(diff);
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return new npc_nourished_yakAI(creature);
        }
};

// From LoA zone_wandering_island_south.cpp. Quest 29798 An Ancient Evil.
class boss_vordraka : public CreatureScript
{
public:
    boss_vordraka() : CreatureScript("boss_vordraka") { }

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new boss_vordrakaAI(creature);
    }

    struct boss_vordrakaAI : public ScriptedAI
    {
        boss_vordrakaAI(Creature* creature) : ScriptedAI(creature) { }

        bool summonedAllies;
        bool lowHealthTalk;
        EventMap _events;

        enum eVordraka
        {
            EVENT_DEEP_ATTACK       = 1,
            EVENT_DEEP_SEA_RUPTURE  = 2,

            SPELL_DEEP_ATTACK       = 117287,
            SPELL_DEEP_SEA_RUPTURE  = 117456,

            NPC_DEEPSCALE_AGGRESSOR = 60685,
            NPC_AYSA                = 56416,

            QUEST_AN_ANCIENT_EVIL   = 29798,

            // SetData(0, x) on Aysa, handled by her SmartAI rows
            AYSA_DATA_ENGAGE        = 1,
            AYSA_DATA_ALLIES        = 3,
            AYSA_DATA_LOW_HEALTH    = 4,
            AYSA_DATA_DEAD          = 5
        };

        void Reset() OVERRIDE
        {
            summonedAllies = false;
            lowHealthTalk = false;
            _events.Reset();
        }

        void InformAysa(uint32 data)
        {
            if (Creature* aysa = GetClosestCreatureWithEntry(me, NPC_AYSA, 40.0f))
                aysa->AI()->SetData(0, data);
        }

        void EnterCombat(Unit* /*who*/) OVERRIDE
        {
            _events.ScheduleEvent(EVENT_DEEP_ATTACK, 10000);
            // LoA scheduled this under the spell id, so it never fired
            _events.ScheduleEvent(EVENT_DEEP_SEA_RUPTURE, 15000);
            InformAysa(AYSA_DATA_ENGAGE);
        }

        void DamageTaken(Unit* attacker, uint32& damage) OVERRIDE
        {
            if (attacker && attacker->GetEntry() == NPC_AYSA)
                damage /= 2;
        }

        void JustSummoned(Creature* summon) OVERRIDE
        {
            if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, 50.0f, true))
                summon->AI()->AttackStart(target);
        }

        void JustDied(Unit* /*killer*/) OVERRIDE
        {
            InformAysa(AYSA_DATA_DEAD);

            std::list<Player*> playerList;
            GetPlayerListInGrid(playerList, me, 30.0f);

            for (std::list<Player*>::iterator itr = playerList.begin(); itr != playerList.end(); ++itr)
                if ((*itr)->IsAlive() && (*itr)->GetQuestStatus(QUEST_AN_ANCIENT_EVIL) == QUEST_STATUS_INCOMPLETE)
                    (*itr)->KilledMonsterCredit(me->GetEntry());
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (!UpdateVictim())
                return;

            if (!summonedAllies && me->HealthBelowPct(50))
            {
                summonedAllies = true;
                InformAysa(AYSA_DATA_ALLIES);

                for (int i = 0; i < 3; ++i)
                {
                    Position pos = me->GetRandomNearPosition(10.0f);
                    me->SummonCreature(NPC_DEEPSCALE_AGGRESSOR, pos, TempSummonType::TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 120000);
                }
            }

            if (!lowHealthTalk && me->HealthBelowPct(10))
            {
                lowHealthTalk = true;
                InformAysa(AYSA_DATA_LOW_HEALTH);
            }

            _events.Update(diff);

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;

            switch (_events.ExecuteEvent())
            {
                case EVENT_DEEP_ATTACK:
                    if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, 25.0f, true))
                        me->CastSpell(target, SPELL_DEEP_ATTACK, false);

                    _events.ScheduleEvent(EVENT_DEEP_ATTACK, 12000);
                    break;
                case EVENT_DEEP_SEA_RUPTURE:
                    if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, 25.0f, true))
                        me->CastSpell(target, SPELL_DEEP_SEA_RUPTURE, false);

                    _events.ScheduleEvent(EVENT_DEEP_SEA_RUPTURE, 17000);
                    break;
                default:
                    break;
            }

            DoMeleeAttackIfReady();
        }
    };
};

} // namespace

void AddSC_wandering_island_loa()
{
    new boss_vordraka();
    new boss_li_fei();
    new npc_nourished_yak();
}
