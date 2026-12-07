/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "SpellScript.h"
#include "Player.h"
#include "SpellInfo.h"
#include "Vehicle.h"

enum Quests
{
    QUEST_SCENT_OF_BATTLE       = 27811,
    QUEST_BLOODEYE_BRUISER      = 27863,
    QUEST_DEADLY_DRAGONMAW      = 27864,
    QUEST_WAYWARD_WILDHUMMER    = 27865,
    QUEST_CALDERS_CREATION      = 27866,
    QUEST_EARL_OF_EVILSCERATION = 27867,
    QUEST_TWILIGHT_TERROR       = 27868,
    QUEST_ONLY_HOMES_WE_HAVE    = 27804,
    QUEST_TOTAL_WAR                = 27747,
};

enum Creatures
{
    NPC_TWILIGHT_TRAPPER   = 46984,
    NPC_GURGTHOCK          = 46935,
    NPC_HURP_DERP          = 46944,
    NPC_SULLY_KNEECAPPER   = 46946,
    NPC_TORG_DRAKEFLAYER   = 46945,
    NPC_CALDER_GRAY        = 47512,
    NPC_COLDERS_CREATION   = 46947,
    NPC_LORD_TULVAN        = 46948,
    NPC_EMBERSCAR_DEVOURER = 46949,
    NPC_POOL_OF_LAVA       = 48549,
    NPC_FIREBEADS_PATROL   = 46849,
};

enum Spells
{
    SPELL_MULLAN_GRYPHON_CREDIT   = 87513,

    // Crucible of Carnage
    SPELL_OVERHEAD_SMASH          = 88482,
    SPELL_INTIMIDATING_ROAR       = 91933,
    SPELL_WHIRLWIND               = 83016,
    SPELL_WHIRLWIND_EFF           = 33239,
    SPELL_CHARGE_MISC             = 88288,
    SPELL_UPPERCUT                = 80182,
    SPELL_BELCH                   = 88607,
    SPELL_BELCH_EFF               = 88609,
    SPELL_INHALE                  = 88615,
    SPELL_PLAGUE_EXPLOSION        = 88614,
    SPELL_POISON_CLOUD            = 90447,
    SPELL_POISON_CLOUD_TRIGGERING = 90449,
    SPELL_POISON_CLOUD_EFF        = 90448,
    SPELL_REPULSIVE_KICK          = 88605,
    SPELL_DEATH_BY_PEASANT        = 88619,
    SPELL_WORGEN_TRANSFORM        = 84798,
    SPELL_UNDYING_FRENZY          = 80515,
    SPELL_UNDYING_FRENZY_EFF      = 80514,
    SPELL_ACTIVATE_POOLS          = 90409,
    SPELL_FIREBALL                = 90446,
    SPELL_MAGMATIC_FAULT          = 90333,
    SPELL_LAVA_POOL               = 90391,
    SPELL_LAVA_POOL_EFF           = 90406,
    SPELL_VOLCANIC_SKYBOX         = 90418,
    SPELL_BUILDING_FIRE           = 87252,
};

enum Actions
{
    ACTION_START_INTRO,
    ACTION_BRUISER,
    ACTION_FACTION_CHAMPION_A,
    ACTION_FACTION_CHAMPION_H,
    ACTION_ABOMINATION,
    ACTION_LORD,
    ACTION_TWILIGHT_TERROR,
    ACTION_CADAVER_OUTRO,
    ACTION_LORD_OUTRO,
};

enum Types
{
    TYPE_TRIAL,
};

enum CrucibleYells
{
    TALK_MISC_INTRO, // for whole
    TALK_BRUISER_INTRO_1,
    TALK_BRUISER_INTRO_2,
    TALK_BRUISER_DEFEAT,
    TALK_WILDHUMMER_INTRO_1,
    TALK_WILDHUMMER_INTRO_2,
    TALK_WILDHUMMER_INTRO_3,
    TALK_WILDHUMMER_DEFEAT,
    TALK_DRAGONMAW_INTRO,
    TALK_DRAGONMAW_DEFEAT,
    TALK_ABOMINATION_INTRO_1,
    TALK_ABOMINATION_INTRO_2,
    TALK_ABOMINATION_DEFEAT_1,
    TALK_ABOMINATION_DEFEAT_2,
    TALK_LORD_INTRO,
    TALK_LORD_DEFEAT_1,
    TALK_LORD_DEFEAT_2,
    TALK_TWILIGHT_TERROR_INTRO_1,
    TALK_TWILIGHT_TERROR_INTRO_2,
    TALK_TWILIGHT_TERROR_DEFEAT,

    TALK_WILDHUMMER_SELF_INTRO = 0,
    TALK_DRAGONMAW_SELF_INTRO = 0,
    TALK_DRAGONMAW_SPELL,

    TALK_COLDER_INTRO = 0,
    TALK_COLDER_ULTIMATE,
    TALK_COLDER_OUTRO_1,
    TALK_COLDER_OUTRO_2,
    TALK_COLDER_OUTRO_3,
    TALK_ABOMINATION_SELF_INTRO = 0,
    TALK_ABOMINATION_SPELL,
    TALK_ABOMINATION_OUTRO_1,
    TALK_ABOMINATION_OUTRO_2,

    TALK_LORD_SELF_INTRO = 0,
    TALK_LORD_WOLF,
    TALK_LORD_ENRAGE,

    TALK_TWILIGHT_TERROR_SELF_INTRO = 0,
    TALK_TWILIGHT_TERROR_SPELL_LIQUID,
    TALK_TWILIGHT_TERROR_SKY,
};

// Firebeads Patrol 46849
struct npc_twilight_firebeads_patrol : public customCreatureAI
{
    npc_twilight_firebeads_patrol(Creature* creature) : customCreatureAI(creature) { }

    TaskScheduler scheduler;
    bool inRestore;

    void Reset() OVERRIDE
    {
        scheduler.CancelAll();
        inRestore = false;
    }

    void DoAction(int32 actionId) OVERRIDE
    {
        if (actionId == ACTION_START_INTRO && !inRestore)
        {
            inRestore = true;

            scheduler
                .Schedule(Seconds(20), [this](TaskContext context)
            {
                inRestore = false;
                DoCast(me, SPELL_BUILDING_FIRE);
            });
        }
    }
    void UpdateAI(uint32 diff) OVERRIDE
    {
        scheduler.Update(diff);
    }
};

// Activate Pools 90409
class spell_twilight_activate_pools : public SpellScript
{
    PrepareSpellScript(spell_twilight_activate_pools);

    void HandleHit(SpellEffIndex effIndex)
    {
        if (Unit* target = GetHitUnit())
            target->CastSpell(target, SPELL_LAVA_POOL, true);
    }

    void SelectTargets(std::list<WorldObject*>&targets)
    {
        targets.remove_if([=](WorldObject* target) { return target->GetEntry() != NPC_POOL_OF_LAVA; });
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_twilight_activate_pools::HandleHit, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_twilight_activate_pools::SelectTargets, EFFECT_0, TARGET_UNIT_DEST_AREA_ENTRY);
    }
};

// Douse Fire 87250
class spell_twilight_douse_fire : public SpellScript
{
    PrepareSpellScript(spell_twilight_douse_fire);

    void HandleHit(SpellEffIndex effIndex)
    {
        if (Player* caster = GetCaster()->ToPlayer())
            if (Creature* target = GetHitCreature())
                caster->KilledMonsterCredit(target->GetEntry());
    }

    void HandleAfterCast()
    {
        if (Player* caster = GetCaster()->ToPlayer())
            if (caster->GetQuestStatus(QUEST_ONLY_HOMES_WE_HAVE) == QUEST_STATUS_INCOMPLETE)
                caster->AddItem(62508, 1);
    }

    void SelectTargets(std::list<WorldObject*>&targets)
    {
        targets.remove_if([=](WorldObject* target) { return target->GetEntry() != NPC_FIREBEADS_PATROL || target->ToCreature() && target->ToCreature()->GetEntry()== NPC_FIREBEADS_PATROL && !target->ToCreature()->HasAura(SPELL_BUILDING_FIRE); });
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_twilight_douse_fire::HandleHit, EFFECT_0, SPELL_EFFECT_REMOVE_AURA);
        AfterCast += SpellCastFn(spell_twilight_douse_fire::HandleAfterCast);
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_twilight_douse_fire::SelectTargets, EFFECT_0, TARGET_UNIT_DEST_AREA_ENTRY);
    }
};

void AddSC_twilight_highlands()
{
    new creature_script<npc_twilight_firebeads_patrol>("npc_twilight_firebeads_patrol");

    new GenericSpellScriptLoader<spell_twilight_activate_pools>("spell_twilight_activate_pools");
    new GenericSpellScriptLoader<spell_twilight_douse_fire>("spell_twilight_douse_fire");
}
