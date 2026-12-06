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
 * (Legends-of-Azeroth-Pandaria-5.4.8 src/server/scripts/EasternKingdoms/ZulAman/zulaman.cpp, GPL v2 or later).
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
#include "zulaman.h"

namespace
{

enum Spells
{
    SPELL_REMOVE_AMANI_CURSE        = 43732,
    SPELL_PUSH_MOJO                 = 43923,
    SPELL_SUMMON_MONEY_BAG          = 43774,
    SPELL_SUMMON_AMANI_CHARM_CHEST1 = 43835,
    SPELL_SUMMON_AMANI_CHARM_CHEST2 = 43756,

    // Amani'shi Tempest
    SPELL_THUNDERCLAP               = 44033,
    SPELL_CHAIN_LIGHTNING           = 97496,

    // Amani Eagle
    SPELL_TALON                     = 43517,

    // Amani'shi Warrior
    SPELL_CHARGE                    = 43519,
    SPELL_KICK                      = 43518,

    // Achievement Hex Mix
    SPELL_MELISSA_ACHIEVEMENT       = 97905,
    SPELL_MAWAGO_ACHIEVEMENT        = 97906,
    SPELL_TYLLAN_ACHIEVEMENT        = 97907,
    SPELL_MICAH_ACHIEVEMENT         = 97908,
    SPELL_ARINOTH_ACHIEVEMENT       = 97909,
    SPELL_KALDRICK_ACHIEVEMENT      = 97910,
    SPELL_LENZO_ACHIEVEMENT         = 97911,
    SPELL_MELASONG_ACHIEVEMENT      = 97912,
    SPELL_HARALD_ACHIEVEMENT        = 97913,
    SPELL_RELISSA_ACHIEVEMENT       = 97914,
    SPELL_EULINDA_ACHIEVEMENT       = 97915,
    SPELL_ROSA_ACHIEVEMENT          = 97916,

    /*Amani Lynx*/
    SPELL_FERAL_SWIPE               = 43357,
    SPELL_STEALTH                   = 42866,

};

enum Events
{
    // Amani'shi Tempest
    EVENT_SUMMON_EAGLES     = 1,
    EVENT_SUMMON_MOBS       = 2,
    EVENT_THUNDERCLAP       = 3,
    EVENT_CHAIN_LIGHTNING   = 4,

    // Amani'shi Warrior
    EVENT_CHARGE1            = 5,
    EVENT_KICK              = 6,

    // Amani Eagle
    SPELL_TALON1             = 7,

    // Amani Lynx
    EVENT_FERAL_SWIPE,
};

enum Points
{
    POINT_TURN  = 1,
    POINT_DOWN  = 2,
};

enum Actions
{
    ACTION_START_EVENT  = 1,
};

const Position posTurnPoint = {232.83f, 1367.78f, 48.58f, 1.79f};
const Position posDownPoint = {227.75f, 1460.83f, 25.98f, 4.75f};
const Position posUpPoint   = {280.12f, 1380.63f, 49.35f, 3.46f};

class npc_zulaman_forest_frog : public CreatureScript
{
    public:
        npc_zulaman_forest_frog() : CreatureScript("npc_zulaman_forest_frog") { }

        struct npc_zulaman_forest_frogAI : public ScriptedAI
        {
            npc_zulaman_forest_frogAI(Creature* creature) : ScriptedAI(creature)
            {
                instance = creature->GetInstanceScript();
                reward = 0;
            }

            InstanceScript *instance;
            uint8 reward;

            void DoSpawnRandom()
            {
                if (instance)
                {
                    uint32 cEntry = 0;
                    uint32 spellId = 0; // For Achievement
                    switch (urand(0, 11))
                    {
                        case 0: cEntry = NPC_HARALD;                spellId = SPELL_HARALD_ACHIEVEMENT;   break;
                        case 1: cEntry = NPC_EULINDA;               spellId = SPELL_EULINDA_ACHIEVEMENT;  break;
                        case 2: cEntry = NPC_ARINOTH;   reward = 1; spellId = SPELL_ARINOTH_ACHIEVEMENT;  break;
                        case 3: cEntry = NPC_LENZO;     reward = 1; spellId = SPELL_LENZO_ACHIEVEMENT;    break;
                        case 4: cEntry = NPC_MELISSA;   reward = 2; spellId = SPELL_MELISSA_ACHIEVEMENT;  break;
                        case 5: cEntry = NPC_MAWAGO;    reward = 2; spellId = SPELL_MAWAGO_ACHIEVEMENT;   break;
                        case 6: cEntry = NPC_MELASONG;  reward = 2; spellId = SPELL_MELASONG_ACHIEVEMENT; break;
                        case 7: cEntry = NPC_ROSA;      reward = 2; spellId = SPELL_ROSA_ACHIEVEMENT;     break;
                        case 8: cEntry = NPC_RELISSA;   reward = 2; spellId = SPELL_RELISSA_ACHIEVEMENT;  break;
                        case 9: cEntry = NPC_TYLLAN;    reward = 2; spellId = SPELL_TYLLAN_ACHIEVEMENT;   break;
                        case 10: cEntry = NPC_KALDRICK; reward = 2; spellId = SPELL_KALDRICK_ACHIEVEMENT; break;
                        case 11: cEntry = NPC_MICAH;    reward = 2; spellId = SPELL_MICAH_ACHIEVEMENT;    break;
                    }

                    if (cEntry == NPC_HARALD && instance->GetData(DATA_VENDOR_1))
                        cEntry = NPC_TYLLAN;
                    if (cEntry == NPC_EULINDA && instance->GetData(DATA_VENDOR_2))
                        cEntry = NPC_ARINOTH;

                    if (cEntry) 
                        me->UpdateEntry(cEntry);

                    if (spellId)
                        DoCastAOE(spellId, true);
                    
                    // There must be only one vendor per instance
                    if (cEntry == NPC_HARALD)
                        instance->SetData(DATA_VENDOR_1, DONE);
                    else if (cEntry == NPC_EULINDA)
                        instance->SetData(DATA_VENDOR_2, DONE);
                    else
                    {
                        if (reward == 1)
                            me->CastSpell(me, SPELL_SUMMON_MONEY_BAG, true);
                        else if (reward == 2)
                            me->CastSpell(me, urand(0, 1)? SPELL_SUMMON_AMANI_CHARM_CHEST1: SPELL_SUMMON_AMANI_CHARM_CHEST2, true);

                        me->DespawnOrUnsummon(5000);
                    }
                }
            }

            void SpellHit(Unit* caster, const SpellInfo* spell) override
            {
                if (spell->Id == SPELL_REMOVE_AMANI_CURSE && caster->GetTypeId() == TypeID::TYPEID_PLAYER && me->GetEntry() == NPC_FOREST_FROG)
                {
                    if (roll_chance_i(6))
                    {
                        if (!caster->ToPlayer()->HasItemCount(33993) && !caster->HasSpell(43918))
                        {
                            DoCast(caster, SPELL_PUSH_MOJO, true);
                            me->DespawnOrUnsummon();
                        }
                        else
                            DoSpawnRandom();
                    }
                    else
                        DoSpawnRandom();
                }
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return GetInstanceAI<npc_zulaman_forest_frogAI>(creature);
        }
};

// 52924 - Vol'jin at the entrance (ported from TrinityCore cata_classic, npc_voljin_zulaman, GPL v2).
// The Strange Gong spawns unselectable; Vol'jin's gossip walks him to it, he starts banging it
// and it becomes usable. A player striking it then opens the Massive Gate (go_strange_gong).
enum VoljinZulAman
{
    SAY_VOLJIN_INTRO_1          = 0, // Follow me, $c...
    SAY_VOLJIN_INTRO_2          = 1, // Da ritual to open da gates...
    SAY_VOLJIN_INTRO_3          = 2, // Hear me, Zandalari schemers...
    SAY_VOLJIN_INTRO_4          = 3, // Da Amani know we're here...
    SAY_VOLJIN_INTRO_FAIL       = 4, // Perhaps we're not ready yet...

    SPELL_BANGING_THE_GONG      = 45225,
    ITEM_VOLJIN_GONG_MALLET     = 5301,
    GOSSIP_MENU_VOLJIN_INTRO    = 12797,

    EVENT_VOLJIN_MOVE_1         = 1,
    EVENT_VOLJIN_MOVE_2         = 2,
    EVENT_VOLJIN_RITUAL_SAY     = 3,
    EVENT_VOLJIN_BANG_GONG      = 4,
    EVENT_VOLJIN_GIVE_UP        = 5,
    EVENT_VOLJIN_GATE_1         = 6,
    EVENT_VOLJIN_GATE_2         = 7,
    EVENT_VOLJIN_GATE_3         = 8,
    EVENT_VOLJIN_GATE_4         = 9,

    POINT_VOLJIN_INTRO          = 1,
    POINT_VOLJIN_GONG           = 2,
    POINT_VOLJIN_GATE_1         = 3,
    POINT_VOLJIN_GATE_2         = 4,
};

static Position const VoljinIntroPath[4] =
{
    { 117.7349f, 1662.77f, 42.02156f, 0.0f },
    { 132.14f,   1645.143f, 42.02158f, 0.0f },
    { 121.8901f, 1639.118f, 42.23253f, 0.0f },
    { 122.618f,  1639.546f, 42.11659f, 0.0f },
};

class npc_voljin_zulaman : public CreatureScript
{
    public:
        npc_voljin_zulaman() : CreatureScript("npc_voljin_zulaman") { }

        struct npc_voljin_zulamanAI : public ScriptedAI
        {
            npc_voljin_zulamanAI(Creature* creature) : ScriptedAI(creature)
            {
                _instance = creature->GetInstanceScript();
                _atEntrance = creature->GetPositionY() > VOLJIN_ENTRANCE_MIN_Y;
                _started = false;
            }

            void Reset() override
            {
                if (!_atEntrance || _started)
                    return;

                _events.Reset();
                if (GateOpen())
                    me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
                else
                    me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
            }

            void sGossipSelect(Player* player, uint32 sender, uint32 action) override
            {
                if (!_atEntrance || _started || GateOpen() || sender != GOSSIP_MENU_VOLJIN_INTRO || action != 0)
                    return;

                player->CLOSE_GOSSIP_MENU();
                _started = true;
                _events.Reset();
                me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
                me->SetWalk(true);
                Talk(SAY_VOLJIN_INTRO_1, player);
                _events.ScheduleEvent(EVENT_VOLJIN_MOVE_1, 1 * IN_MILLISECONDS);
            }

            void DoAction(int32 action) override
            {
                if (action != ACTION_MAIN_GATE_OPENED || !_atEntrance)
                    return;

                _events.Reset();
                _started = true;
                me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
                _events.ScheduleEvent(EVENT_VOLJIN_GATE_1, 500);
            }

            void MovementInform(uint32 type, uint32 pointId) override
            {
                if (type != POINT_MOTION_TYPE)
                    return;

                switch (pointId)
                {
                    case POINT_VOLJIN_GONG:
                        if (GameObject* gong = me->FindNearestGameObject(GO_STRANGE_GONG, 40.0f))
                            me->SetFacingToObject(gong);
                        break;
                    case POINT_VOLJIN_GATE_1:
                        me->SetFacingTo(4.747295f);
                        me->GetMotionMaster()->MovePoint(POINT_VOLJIN_GATE_2, VoljinIntroPath[3]);
                        Talk(SAY_VOLJIN_INTRO_3);
                        _events.ScheduleEvent(EVENT_VOLJIN_GATE_4, 6 * IN_MILLISECONDS);
                        break;
                    default:
                        break;
                }
            }

            void UpdateAI(uint32 diff) override
            {
                _events.Update(diff);

                while (uint32 eventId = _events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_VOLJIN_MOVE_1:
                            me->GetMotionMaster()->MovePoint(POINT_VOLJIN_INTRO, VoljinIntroPath[0]);
                            _events.ScheduleEvent(EVENT_VOLJIN_MOVE_2, 1 * IN_MILLISECONDS);
                            break;
                        case EVENT_VOLJIN_MOVE_2:
                            me->GetMotionMaster()->MovePoint(POINT_VOLJIN_GONG, VoljinIntroPath[1]);
                            _events.ScheduleEvent(EVENT_VOLJIN_RITUAL_SAY, 4 * IN_MILLISECONDS);
                            break;
                        case EVENT_VOLJIN_RITUAL_SAY:
                            Talk(SAY_VOLJIN_INTRO_2);
                            _events.ScheduleEvent(EVENT_VOLJIN_BANG_GONG, 3 * IN_MILLISECONDS);
                            break;
                        case EVENT_VOLJIN_BANG_GONG:
                            me->SetUInt32Value(UNIT_FIELD_VIRTUAL_ITEM_ID + 0, ITEM_VOLJIN_GONG_MALLET);
                            DoCast(me, SPELL_BANGING_THE_GONG);
                            SetGongSelectable(true);
                            // nobody strikes it: he gives up and can be asked again
                            _events.ScheduleEvent(EVENT_VOLJIN_GIVE_UP, 3 * MINUTE * IN_MILLISECONDS);
                            break;
                        case EVENT_VOLJIN_GIVE_UP:
                            if (GateOpen())
                                break;
                            StopBanging();
                            SetGongSelectable(false);
                            Talk(SAY_VOLJIN_INTRO_FAIL);
                            _started = false;
                            me->GetMotionMaster()->MoveTargetedHome();
                            me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
                            break;
                        case EVENT_VOLJIN_GATE_1:
                            StopBanging();
                            _events.ScheduleEvent(EVENT_VOLJIN_GATE_2, 500);
                            break;
                        case EVENT_VOLJIN_GATE_2:
                            me->SetWalk(true);
                            me->GetMotionMaster()->MovePoint(POINT_VOLJIN_GATE_1, VoljinIntroPath[2]);
                            break;
                        case EVENT_VOLJIN_GATE_4:
                            Talk(SAY_VOLJIN_INTRO_4);
                            break;
                        default:
                            break;
                    }
                }
            }

        private:
            bool GateOpen() const
            {
                return _instance && _instance->GetData(DATA_MAIN_GATE) == 1;
            }

            void StopBanging()
            {
                me->RemoveAurasDueToSpell(SPELL_BANGING_THE_GONG);
                me->InterruptNonMeleeSpells(false);
                me->SetUInt32Value(UNIT_FIELD_VIRTUAL_ITEM_ID + 0, 0);
            }

            void SetGongSelectable(bool selectable)
            {
                if (GameObject* gong = me->FindNearestGameObject(GO_STRANGE_GONG, 60.0f))
                {
                    if (selectable)
                        gong->RemoveFlag(GAMEOBJECT_FIELD_FLAGS, GO_FLAG_NOT_SELECTABLE);
                    else
                        gong->SetFlag(GAMEOBJECT_FIELD_FLAGS, GO_FLAG_NOT_SELECTABLE);
                }
            }

            InstanceScript* _instance;
            EventMap _events;
            bool _atEntrance;
            bool _started;
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return GetInstanceAI<npc_voljin_zulamanAI>(creature);
        }
};

class go_strange_gong : public GameObjectScript
{
    public:
        go_strange_gong() : GameObjectScript("go_strange_gong") { }
        
        bool OnGossipHello(Player* /*player*/, GameObject* go) override
        {
            if (InstanceScript* instance = go->GetInstanceScript())
                instance->SetData(DATA_MAIN_GATE, 1);

            return false;
        }
};

class npc_amanishi_tempest : public CreatureScript
{
    public:
        npc_amanishi_tempest() : CreatureScript("npc_amanishi_tempest") { }

        struct npc_amanishi_tempestAI : public ScriptedAI
        {
            npc_amanishi_tempestAI(Creature* creature) : ScriptedAI(creature)
            {
                me->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE | UNIT_FLAG_NOT_ATTACKABLE_1 | UNIT_FLAG_IMMUNE_TO_PC);
            }

            EventMap events;

            void Reset() override
            {
                events.Reset();
            }

            void EnterCombat(Unit* /*who*/) override
            {
                events.ScheduleEvent(EVENT_THUNDERCLAP, urand(5000, 10000));
                events.ScheduleEvent(EVENT_CHAIN_LIGHTNING, urand(6000, 12000));
            }

            void UpdateAI(uint32 diff) override
            {
                if (!UpdateVictim())
                    return;

                events.Update(diff);

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    return;

                while (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_THUNDERCLAP:
                            DoCastAOE(SPELL_THUNDERCLAP);
                            events.ScheduleEvent(EVENT_THUNDERCLAP, urand(14000, 18000));
                            break;
                        case EVENT_CHAIN_LIGHTNING:
                            if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, 0.0f, true))
                                DoCast(target, SPELL_CHAIN_LIGHTNING);
                            events.ScheduleEvent(EVENT_CHAIN_LIGHTNING, urand(10000, 12000));
                            break;
                    }
                }
                DoMeleeAttackIfReady();
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return GetInstanceAI<npc_amanishi_tempestAI>(creature);
        }
};

// Amani Lynx 24043
struct npc_amani_lynx : public customCreatureAI
{
    npc_amani_lynx(Creature* creature) : customCreatureAI(creature) { }

    void Reset() override
    {
        DoCast(me, SPELL_STEALTH, true);
        events.Reset();
    }

    void EnterCombat(Unit* /*who*/) override
    {
        me->RemoveAurasDueToSpell(SPELL_STEALTH);
        events.ScheduleEvent(EVENT_FERAL_SWIPE, urand(2 * IN_MILLISECONDS, 4.5 * IN_MILLISECONDS));
    }

    void EnterEvadeMode() override
    {
        ScriptedAI::EnterEvadeMode();
        DoCast(me, SPELL_STEALTH, true);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = events.ExecuteEvent())
        {
            ExecuteTargetEvent(SPELL_FERAL_SWIPE, urand(12 * IN_MILLISECONDS, 14 * IN_MILLISECONDS), EVENT_FERAL_SWIPE, eventId);
            break;
        }

        DoMeleeAttackIfReady();
    }
};

} // namespace

void AddSC_zulaman()
{
    new npc_zulaman_forest_frog();
    new go_strange_gong();
    new npc_voljin_zulaman();
    new npc_amanishi_tempest();
    new creature_script<npc_amani_lynx>("npc_amani_lynx");
    //new npc_amanishi_lookout();
    //new npc_amani_eagle();
    //new npc_amanishi_warrior();
}