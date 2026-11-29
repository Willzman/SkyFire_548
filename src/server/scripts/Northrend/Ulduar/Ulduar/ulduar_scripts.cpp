/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

// Ulduar trash, ported from the Legends of Azeroth Pandaria 5.4.8 core (GPL v2).

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "InstanceScript.h"
#include "ObjectAccessor.h"
#include "ulduar.h"

namespace
{

enum UlduarTrash
{
    NPC_SALVAGED_CHOPPER        = 33062,
    NPC_STORM_TEMPERED_KEEPER_1 = 33699,
    NPC_STORM_TEMPERED_KEEPER_2 = 33722,
    NPC_CHARGED_SPHERE          = 33715,

    // Ironwork Cannon
    SPELL_FLAME_CANNON          = 62395,

    // Runeforged Sentry
    SPELL_FLAMING_RUNE          = 64852,
    SPELL_LAVA_BURST            = 64870,
    SPELL_LAVA_BURST_25         = 64991,
    SPELL_RUNED_FLAME_JETS      = 64847,
    SPELL_RUNED_FLAME_JETS_25   = 64988,

    // Mechagnome Battletank
    SPELL_JUMP                  = 64953,
    SPELL_FLAME_CANNON_TANK     = 64692,

    // Storm Tempered Keeper
    SPELL_FORKED_LIGHTNING      = 63541,
    SPELL_SUMMON_CHARGED_SPHERE = 63527,
    SPELL_SEPARATION_ANXIETY    = 63539,
    SPELL_VENGEFUL_SURGE        = 63630,
    SPELL_SUPERCHARGED          = 63528,

    EVENT_FLAME_CANNON          = 1,
    EVENT_CHECK_AVAILABLE,
    EVENT_FLAMING_RUNE,
    EVENT_LAVA_BURST,
    EVENT_RUNED_FLAME_JETS,
    EVENT_FLAME_CANNON_TANK,
    EVENT_FORKED_LIGHTNING,
    EVENT_SUMMON_CHARGED_SPHERE,
    EVENT_CHECK_COMPANION,
    EVENT_UPDATE_MOVEMENT
};

struct RangeCheck
{
    RangeCheck(Unit* base, float min, float max) : _base(base), _minDist(min), _maxDist(max) { }

    bool operator()(Unit* const other) const
    {
        float dist = _base->GetDistance(other->GetPositionX(), other->GetPositionY(), other->GetPositionZ());
        return dist >= _minDist && dist <= _maxDist;
    }

private:
    Unit* _base;
    float _minDist;
    float _maxDist;
};

// True when no player and no siege vehicle is left near the creature.
bool NobodyLeftToFight(Creature* me)
{
    return !me->FindNearestPlayer(100.0f)
        && !me->FindNearestCreature(NPC_SALVAGED_SIEGE_ENGINE, 100.0f, true)
        && !me->FindNearestCreature(NPC_SALVAGED_CHOPPER, 100.0f, true)
        && !me->FindNearestCreature(NPC_SALVAGED_DEMOLISHER, 100.0f, true);
}

// Ironwork Cannon - 33264
class npc_ironwork_cannon : public CreatureScript
{
public:
    npc_ironwork_cannon() : CreatureScript("npc_ironwork_cannon") { }

    struct npc_ironwork_cannonAI : public ScriptedAI
    {
        npc_ironwork_cannonAI(Creature* creature) : ScriptedAI(creature) { }

        void Reset() OVERRIDE
        {
            events.Reset();
            events.ScheduleEvent(EVENT_FLAME_CANNON, 1200);
            me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_DISABLE_MOVE);
        }

        void EnterCombat(Unit* /*who*/) OVERRIDE
        {
            events.ScheduleEvent(EVENT_CHECK_AVAILABLE, 5 * IN_MILLISECONDS);
        }

        void MoveInLineOfSight(Unit* who) OVERRIDE
        {
            if (!me->IsInCombat() && me->IsWithinDistInMap(who, 100.0f) && (who->GetTypeId() == TypeID::TYPEID_PLAYER || who->IsVehicle()) && me->IsValidAttackTarget(who))
                AttackStart(who);
        }

        void AttackStart(Unit* who) OVERRIDE
        {
            // It is a fixed gun: it never walks to its target.
            if (who && me->Attack(who, false))
                me->SetInCombatWith(who);
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (!UpdateVictim())
                return;

            events.Update(diff);

            while (uint32 eventId = events.ExecuteEvent())
            {
                switch (eventId)
                {
                    case EVENT_FLAME_CANNON:
                        if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, RangeCheck(me, 30.0f, 200.0f)))
                            DoCast(target, SPELL_FLAME_CANNON);
                        events.ScheduleEvent(EVENT_FLAME_CANNON, 1500);
                        break;
                    case EVENT_CHECK_AVAILABLE:
                        if (NobodyLeftToFight(me))
                        {
                            EnterEvadeMode();
                            return;
                        }
                        events.ScheduleEvent(EVENT_CHECK_AVAILABLE, 5 * IN_MILLISECONDS);
                        break;
                    default:
                        break;
                }
            }
        }

    private:
        EventMap events;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return GetUlduarAI<npc_ironwork_cannonAI>(creature);
    }
};

// Runeforged Sentry - 34234
class npc_ulduar_runeforged_sentry : public CreatureScript
{
public:
    npc_ulduar_runeforged_sentry() : CreatureScript("npc_ulduar_runeforged_sentry") { }

    struct npc_ulduar_runeforged_sentryAI : public ScriptedAI
    {
        npc_ulduar_runeforged_sentryAI(Creature* creature) : ScriptedAI(creature) { }

        void Reset() OVERRIDE
        {
            events.Reset();
        }

        void EnterCombat(Unit* /*who*/) OVERRIDE
        {
            events.ScheduleEvent(EVENT_FLAMING_RUNE, 8 * IN_MILLISECONDS);
            events.ScheduleEvent(EVENT_LAVA_BURST, urand(3000, 3500));
            events.ScheduleEvent(EVENT_RUNED_FLAME_JETS, urand(5500, 6500));
            events.ScheduleEvent(EVENT_CHECK_AVAILABLE, 5 * IN_MILLISECONDS);
        }

        void UpdateAI(uint32 diff) OVERRIDE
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
                    case EVENT_FLAMING_RUNE:
                        DoCastVictim(SPELL_FLAMING_RUNE);
                        events.ScheduleEvent(EVENT_FLAMING_RUNE, urand(18000, 22000));
                        break;
                    case EVENT_LAVA_BURST:
                        DoCastVictim(RAID_MODE<uint32>(SPELL_LAVA_BURST, SPELL_LAVA_BURST_25));
                        events.ScheduleEvent(EVENT_LAVA_BURST, urand(11000, 12000));
                        break;
                    case EVENT_RUNED_FLAME_JETS:
                        DoCastVictim(RAID_MODE<uint32>(SPELL_RUNED_FLAME_JETS, SPELL_RUNED_FLAME_JETS_25));
                        events.ScheduleEvent(EVENT_RUNED_FLAME_JETS, urand(15000, 15500));
                        break;
                    case EVENT_CHECK_AVAILABLE:
                        if (NobodyLeftToFight(me))
                        {
                            EnterEvadeMode();
                            return;
                        }
                        events.ScheduleEvent(EVENT_CHECK_AVAILABLE, 5 * IN_MILLISECONDS);
                        break;
                    default:
                        break;
                }

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    break;
            }

            DoMeleeAttackIfReady();
        }

    private:
        EventMap events;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return GetUlduarAI<npc_ulduar_runeforged_sentryAI>(creature);
    }
};

// Mechagnome Battletank - 34164
class npc_ulduar_mechagnome_battletank : public CreatureScript
{
public:
    npc_ulduar_mechagnome_battletank() : CreatureScript("npc_ulduar_mechagnome_battletank") { }

    struct npc_ulduar_mechagnome_battletankAI : public ScriptedAI
    {
        npc_ulduar_mechagnome_battletankAI(Creature* creature) : ScriptedAI(creature) { }

        void Reset() OVERRIDE
        {
            events.Reset();
        }

        void EnterCombat(Unit* /*who*/) OVERRIDE
        {
            DoCastVictim(SPELL_JUMP);
            events.ScheduleEvent(EVENT_FLAME_CANNON_TANK, urand(4000, 4500));
            events.ScheduleEvent(EVENT_CHECK_AVAILABLE, 5 * IN_MILLISECONDS);
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (!UpdateVictim())
                return;

            events.Update(diff);

            while (uint32 eventId = events.ExecuteEvent())
            {
                switch (eventId)
                {
                    case EVENT_FLAME_CANNON_TANK:
                        if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, 0.0f, true))
                            DoCast(target, SPELL_FLAME_CANNON_TANK);
                        events.ScheduleEvent(EVENT_FLAME_CANNON_TANK, urand(12000, 15000));
                        break;
                    case EVENT_CHECK_AVAILABLE:
                        if (NobodyLeftToFight(me))
                        {
                            EnterEvadeMode();
                            return;
                        }
                        events.ScheduleEvent(EVENT_CHECK_AVAILABLE, 5 * IN_MILLISECONDS);
                        break;
                    default:
                        break;
                }
            }

            DoMeleeAttackIfReady();
        }

    private:
        EventMap events;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return GetUlduarAI<npc_ulduar_mechagnome_battletankAI>(creature);
    }
};

// Storm Tempered Keeper - 33699, 33722 (they come in pairs)
class npc_storm_tempered_keeper : public CreatureScript
{
public:
    npc_storm_tempered_keeper() : CreatureScript("npc_storm_tempered_keeper") { }

    struct npc_storm_tempered_keeperAI : public ScriptedAI
    {
        npc_storm_tempered_keeperAI(Creature* creature) : ScriptedAI(creature), companionGUID(0) { }

        void Reset() OVERRIDE
        {
            events.Reset();
        }

        void JustDied(Unit* /*killer*/) OVERRIDE
        {
            if (Creature* companion = GetCompanion())
                companion->CastSpell(companion, SPELL_VENGEFUL_SURGE, true);
        }

        void EnterCombat(Unit* /*who*/) OVERRIDE
        {
            if (!companionGUID)
                FindCompanion();

            if (Creature* companion = GetCompanion())
                if (!companion->IsInCombat() && me->GetVictim())
                    companion->AI()->AttackStart(me->GetVictim());

            events.ScheduleEvent(EVENT_FORKED_LIGHTNING, urand(5000, 7000));
            events.ScheduleEvent(EVENT_SUMMON_CHARGED_SPHERE, IsPrimary() ? 16000 : 32000);
            events.ScheduleEvent(EVENT_CHECK_COMPANION, 2000);
        }

        void SpellHit(Unit* /*caster*/, SpellInfo const* spell) OVERRIDE
        {
            if (spell->Id == SPELL_VENGEFUL_SURGE)
                events.CancelEvent(EVENT_SUMMON_CHARGED_SPHERE);
        }

        void JustSummoned(Creature* summon) OVERRIDE
        {
            if (summon->GetEntry() == NPC_CHARGED_SPHERE)
                if (Creature* companion = GetCompanion())
                    summon->AI()->SetGUID(companion->GetGUID());
        }

        void UpdateAI(uint32 diff) OVERRIDE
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
                    case EVENT_FORKED_LIGHTNING:
                        if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM))
                            DoCast(target, SPELL_FORKED_LIGHTNING);
                        events.ScheduleEvent(EVENT_FORKED_LIGHTNING, urand(15000, 18000));
                        break;
                    case EVENT_SUMMON_CHARGED_SPHERE:
                        DoCast(me, SPELL_SUMMON_CHARGED_SPHERE);
                        events.ScheduleEvent(EVENT_SUMMON_CHARGED_SPHERE, 40000);
                        break;
                    case EVENT_CHECK_COMPANION:
                        if (companionGUID && !me->HasAura(SPELL_SEPARATION_ANXIETY))
                        {
                            Creature* companion = GetCompanion(false);
                            if (!companion || !me->IsWithinDistInMap(companion, 50.0f))
                                DoCast(me, SPELL_SEPARATION_ANXIETY);
                        }
                        events.ScheduleEvent(EVENT_CHECK_COMPANION, 2000);
                        break;
                    default:
                        break;
                }
            }

            DoMeleeAttackIfReady();
        }

    private:
        EventMap events;
        uint64 companionGUID;

        bool IsPrimary() const { return me->GetEntry() == NPC_STORM_TEMPERED_KEEPER_1; }
        uint32 GetCompanionEntry() const { return IsPrimary() ? NPC_STORM_TEMPERED_KEEPER_2 : NPC_STORM_TEMPERED_KEEPER_1; }

        // The living companion, or with alive = false one whose corpse is still there.
        Creature* GetCompanion(bool alive = true)
        {
            if (companionGUID)
                if (Creature* companion = ObjectAccessor::GetCreature(*me, companionGUID))
                    if (alive ? companion->IsAlive() : companion->getDeathState() != DeathState::DEAD)
                        return companion;

            return NULL;
        }

        void FindCompanion()
        {
            std::list<Creature*> keepers;
            me->GetCreatureListWithEntryInGrid(keepers, GetCompanionEntry(), 30.0f);
            keepers.sort(Skyfire::ObjectDistanceOrderPred(me));
            for (std::list<Creature*>::const_iterator itr = keepers.begin(); itr != keepers.end(); ++itr)
            {
                if ((*itr)->IsAlive())
                {
                    companionGUID = (*itr)->GetGUID();
                    return;
                }
            }
        }
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return GetUlduarAI<npc_storm_tempered_keeperAI>(creature);
    }
};

// Charged Sphere - 33715: flies to the other keeper and supercharges it
class npc_charged_sphere : public CreatureScript
{
public:
    npc_charged_sphere() : CreatureScript("npc_charged_sphere") { }

    struct npc_charged_sphereAI : public ScriptedAI
    {
        npc_charged_sphereAI(Creature* creature) : ScriptedAI(creature), targetGUID(0)
        {
            me->SetReactState(REACT_PASSIVE);
            targetPosition.Relocate(0.0f, 0.0f, 0.0f);
        }

        void SetGUID(uint64 guid, int32 /*type*/) OVERRIDE
        {
            targetGUID = guid;
            events.ScheduleEvent(EVENT_UPDATE_MOVEMENT, 1);
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            events.Update(diff);

            if (events.ExecuteEvent() != EVENT_UPDATE_MOVEMENT)
                return;

            Creature* target = ObjectAccessor::GetCreature(*me, targetGUID);
            if (!target || !target->IsAlive())
            {
                me->DespawnOrUnsummon();
                return;
            }

            if (me->GetExactDist2d(target) < 2.0f)
            {
                me->GetMotionMaster()->Clear();
                me->GetMotionMaster()->MoveIdle();
                DoCastAOE(SPELL_SUPERCHARGED, true);
                me->DespawnOrUnsummon(1500);
                return;
            }

            if (target->GetExactDist2d(&targetPosition) > 0.1f)
            {
                targetPosition.Relocate(target);
                targetPosition.m_positionZ += 3.0f;
                me->GetMotionMaster()->MovePoint(0, targetPosition);
            }
            events.ScheduleEvent(EVENT_UPDATE_MOVEMENT, 1000);
        }

    private:
        EventMap events;
        uint64 targetGUID;
        Position targetPosition;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return GetUlduarAI<npc_charged_sphereAI>(creature);
    }
};

enum FacelessHorror
{
    NPC_VOID_BEAST            = 33806,

    SPELL_DEATH_GRIP          = 64429,
    SPELL_SHADOW_CRASH_FH     = 63722,
    SPELL_SUMMON_VOID_BEAST   = 63708,
    SPELL_VOID_BARRIER        = 63710,

    EVENT_DEATH_GRIP          = 1,
    EVENT_SHADOW_CRASH_FH
};

// Faceless Horror - 33772 (before General Vezax): at 75, 50 and 25% it calls a Void Beast
// and is shielded by Void Barrier until the beast dies
class npc_faceless_horror : public CreatureScript
{
public:
    npc_faceless_horror() : CreatureScript("npc_faceless_horror") { }

    struct npc_faceless_horrorAI : public ScriptedAI
    {
        npc_faceless_horrorAI(Creature* creature) : ScriptedAI(creature), summons(creature) { }

        void Reset() OVERRIDE
        {
            events.Reset();
            summons.DespawnAll();
            percentagesHandled[0] = false;
            percentagesHandled[1] = false;
            percentagesHandled[2] = false;
        }

        void EnterCombat(Unit* /*who*/) OVERRIDE
        {
            events.Reset();
            events.ScheduleEvent(EVENT_DEATH_GRIP, urand(6000, 8000));
            events.ScheduleEvent(EVENT_SHADOW_CRASH_FH, urand(2000, 4000));
        }

        void JustDied(Unit* /*killer*/) OVERRIDE
        {
            summons.DespawnAll();
        }

        void DamageTaken(Unit* /*who*/, uint32& damage) OVERRIDE
        {
            if (!percentagesHandled[0] && me->HealthBelowPctDamaged(75, damage))
                Summon(0);
            if (!percentagesHandled[1] && me->HealthBelowPctDamaged(50, damage))
                Summon(1);
            if (!percentagesHandled[2] && me->HealthBelowPctDamaged(25, damage))
                Summon(2);
        }

        void JustSummoned(Creature* summon) OVERRIDE
        {
            summons.Summon(summon);
        }

        void SummonedCreatureDies(Creature* summon, Unit* /*killer*/) OVERRIDE
        {
            summons.Despawn(summon);
            if (summon->GetEntry() == NPC_VOID_BEAST)
                me->RemoveAurasDueToSpell(SPELL_VOID_BARRIER);
        }

        void UpdateAI(uint32 diff) OVERRIDE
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
                    case EVENT_DEATH_GRIP:
                        if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, SpellTargetSelector(me, SPELL_DEATH_GRIP)))
                            DoCast(target, SPELL_DEATH_GRIP);
                        events.ScheduleEvent(EVENT_DEATH_GRIP, urand(6000, 8000));
                        break;
                    case EVENT_SHADOW_CRASH_FH:
                        if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, SpellTargetSelector(me, SPELL_SHADOW_CRASH_FH)))
                            DoCast(target, SPELL_SHADOW_CRASH_FH);
                        events.ScheduleEvent(EVENT_SHADOW_CRASH_FH, urand(8000, 10000));
                        break;
                    default:
                        break;
                }
            }

            DoMeleeAttackIfReady();
        }

    private:
        EventMap events;
        SummonList summons;
        bool percentagesHandled[3];

        void Summon(uint8 index)
        {
            percentagesHandled[index] = true;
            DoCast(me, SPELL_SUMMON_VOID_BEAST, true);
            DoCast(me, SPELL_VOID_BARRIER, true);
        }
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return GetUlduarAI<npc_faceless_horrorAI>(creature);
    }
};

} // namespace

void AddSC_ulduar_scripts()
{
    new npc_faceless_horror();
    new npc_ironwork_cannon();
    new npc_ulduar_runeforged_sentry();
    new npc_ulduar_mechagnome_battletank();
    new npc_storm_tempered_keeper();
    new npc_charged_sphere();
}
