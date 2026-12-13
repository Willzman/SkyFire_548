/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

/*
Name:     Black_Temple
Complete: 100%
Comment:  Spirit of Olum: Player Teleporter to Seer Kanai Teleport after defeating Naj'entus and Supremus.
*/

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "black_temple.h"
#include "Player.h"
#include "SpellScript.h"

enum Spells
{
    // Spirit of Olum
    SPELL_TELEPORT                   = 41566,
    // Wrathbone Flayer
    SPELL_CLEAVE                     = 15496,
    SPELL_IGNORED                    = 39544,
    SPELL_SUMMON_CHANNEL             = 40094
};

enum Creatures
{
    NPC_BLOOD_MAGE                   = 22945,
    NPC_DEATHSHAPER                  = 22882
};

enum Events
{
    // Wrathbone Flayer
    EVENT_GET_CHANNELERS             = 1,
    EVENT_SET_CHANNELERS             = 2,
    EVENT_CLEAVE                     = 3,
    EVENT_IGNORED                    = 4,
};

// ########################################################
// Spirit of Olum
// ########################################################

class npc_spirit_of_olum : public CreatureScript
{
public:
    npc_spirit_of_olum() : CreatureScript("npc_spirit_of_olum") { }

    struct npc_spirit_of_olumAI : public ScriptedAI
    {
        npc_spirit_of_olumAI(Creature* creature) : ScriptedAI(creature) { }

        void sGossipSelect(Player* player, uint32 /*sender*/, uint32 action) OVERRIDE
        {
            if (action == 1)
            {
                player->CLOSE_GOSSIP_MENU();
                player->InterruptNonMeleeSpells(false);
                player->CastSpell(player, SPELL_TELEPORT, false);
            }
        }
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_spirit_of_olumAI(creature);
    }
};

// ########################################################
// Wrathbone Flayer
// ########################################################

class npc_wrathbone_flayer : public CreatureScript
{
public:
    npc_wrathbone_flayer() : CreatureScript("npc_wrathbone_flayer") { }

    struct npc_wrathbone_flayerAI : public ScriptedAI
    {
        npc_wrathbone_flayerAI(Creature* creature) : ScriptedAI(creature)
        {
            instance = creature->GetInstanceScript();
        }

        void Reset() OVERRIDE
        {
            events.ScheduleEvent(EVENT_GET_CHANNELERS, 3000);
            enteredCombat = false;
        }

        void JustDied(Unit* /*killer*/) OVERRIDE { }

        void EnterCombat(Unit* /*who*/) OVERRIDE
        {
            events.ScheduleEvent(EVENT_CLEAVE, 5000);
            events.ScheduleEvent(EVENT_IGNORED, 7000);
            enteredCombat = true;
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (!enteredCombat)
            {
                events.Update(diff);

                while (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_GET_CHANNELERS:
                        {
                            std::list<Creature*> BloodMageList;
                            me->GetCreatureListWithEntryInGrid(BloodMageList, NPC_BLOOD_MAGE, 15.0f);

                            if (!BloodMageList.empty())
                                for (std::list<Creature*>::const_iterator itr = BloodMageList.begin(); itr != BloodMageList.end(); ++itr)
                                {
                                    bloodmage.push_back((*itr)->GetGUID());
                                    if ((*itr)->isDead())
                                        (*itr)->Respawn();
                                }

                            std::list<Creature*> DeathShaperList;
                            me->GetCreatureListWithEntryInGrid(DeathShaperList, NPC_DEATHSHAPER, 15.0f);

                            if (!DeathShaperList.empty())
                                for (std::list<Creature*>::const_iterator itr = DeathShaperList.begin(); itr != DeathShaperList.end(); ++itr)
                                {
                                    deathshaper.push_back((*itr)->GetGUID());
                                    if ((*itr)->isDead())
                                        (*itr)->Respawn();
                                }

                            events.ScheduleEvent(EVENT_SET_CHANNELERS, 3000);

                            break;
                        }
                        case EVENT_SET_CHANNELERS:
                        {
                            for (std::list<uint64>::const_iterator itr = bloodmage.begin(); itr != bloodmage.end(); ++itr)
                                if (Creature* bloodmage = (Unit::GetCreature(*me, *itr)))
                                    bloodmage->AI()->DoCast(SPELL_SUMMON_CHANNEL);

                            for (std::list<uint64>::const_iterator itr = deathshaper.begin(); itr != deathshaper.end(); ++itr)
                                if (Creature* deathshaper = (Unit::GetCreature(*me, *itr)))
                                    deathshaper->AI()->DoCast(SPELL_SUMMON_CHANNEL);

                            events.ScheduleEvent(EVENT_SET_CHANNELERS, 12000);

                            break;
                        }
                        default:
                            break;
                    }
                }
            }

            if (!UpdateVictim())
                return;

            events.Update(diff);

            while (uint32 eventId = events.ExecuteEvent())
            {
                switch (eventId)
                {
                    case EVENT_CLEAVE:
                        DoCastVictim(SPELL_CLEAVE);
                        events.ScheduleEvent(EVENT_CLEAVE, urand (1000, 2000));
                        break;
                    case EVENT_IGNORED:
                        if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0))
                            DoCast(target, SPELL_IGNORED);
                        events.ScheduleEvent(EVENT_IGNORED, 10000);
                        break;
                    default:
                        break;
                }
            }
            DoMeleeAttackIfReady();
        }

        private:
            InstanceScript* instance;
            EventMap events;
            std::list<uint64> bloodmage;
            std::list<uint64> deathshaper;
            bool enteredCombat;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_wrathbone_flayerAI(creature);
    }
};

// ########################################################
// Angered Soul Fragment (23398)
// Ported from TrinityCore 3.3.5 (black_temple.cpp, GPL v2): out of combat it keeps turning
// invisible and showing again; in combat it casts Anger once its victim is in melee range,
// and Anger ends it.
// ########################################################

enum AngeredSoulFragment
{
    SPELL_GREATER_INVISIBILITY       = 41253,
    SPELL_ANGER                      = 41986,

    EVENT_FRAGMENT_INVISIBLE         = 10,
    EVENT_FRAGMENT_VISIBLE           = 11,
    EVENT_FRAGMENT_ANGER             = 12
};

class npc_angered_soul_fragment : public CreatureScript
{
public:
    npc_angered_soul_fragment() : CreatureScript("npc_angered_soul_fragment") { }

    struct npc_angered_soul_fragmentAI : public ScriptedAI
    {
        npc_angered_soul_fragmentAI(Creature* creature) : ScriptedAI(creature) { }

        void Reset() OVERRIDE
        {
            events.Reset();
            events.ScheduleEvent(EVENT_FRAGMENT_INVISIBLE, 1000);
        }

        void EnterCombat(Unit* /*who*/) OVERRIDE
        {
            me->RemoveAurasDueToSpell(SPELL_GREATER_INVISIBILITY);
            events.Reset();
            events.ScheduleEvent(EVENT_FRAGMENT_ANGER, 1000);
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            events.Update(diff);

            while (uint32 eventId = events.ExecuteEvent())
            {
                switch (eventId)
                {
                    case EVENT_FRAGMENT_INVISIBLE:
                        DoCast(me, SPELL_GREATER_INVISIBILITY);
                        // On retail it shows again now and then; no sniffed aura update, so timed as in TrinityCore
                        events.ScheduleEvent(EVENT_FRAGMENT_VISIBLE, urand(5000, 10000));
                        events.ScheduleEvent(EVENT_FRAGMENT_INVISIBLE, urand(15000, 25000));
                        break;
                    case EVENT_FRAGMENT_VISIBLE:
                        me->RemoveAurasDueToSpell(SPELL_GREATER_INVISIBILITY);
                        break;
                    case EVENT_FRAGMENT_ANGER:
                    {
                        Unit* victim = me->GetVictim();
                        if (victim && me->IsWithinMeleeRange(victim))
                            DoCast(me, SPELL_ANGER);
                        else
                            events.ScheduleEvent(EVENT_FRAGMENT_ANGER, 1000);
                        break;
                    }
                    default:
                        break;
                }
            }

            if (!UpdateVictim())
                return;

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;

            DoMeleeAttackIfReady();
        }

    private:
        EventMap events;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_angered_soul_fragmentAI(creature);
    }
};

// 41986 - Anger: the fragment is spent once it lashes out
class spell_soul_fragment_anger : public SpellScriptLoader
{
public:
    spell_soul_fragment_anger() : SpellScriptLoader("spell_soul_fragment_anger") { }

    class spell_soul_fragment_anger_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_soul_fragment_anger_SpellScript);

        void HandleKill()
        {
            if (Creature* caster = GetCaster()->ToCreature())
                caster->DespawnOrUnsummon(200);
        }

        void Register() OVERRIDE
        {
            AfterCast += SpellCastFn(spell_soul_fragment_anger_SpellScript::HandleKill);
        }
    };

    SpellScript* GetSpellScript() const OVERRIDE
    {
        return new spell_soul_fragment_anger_SpellScript();
    }
};

void AddSC_black_temple()
{
    new npc_wrathbone_flayer();
    new npc_angered_soul_fragment();
    new spell_soul_fragment_anger();
}
