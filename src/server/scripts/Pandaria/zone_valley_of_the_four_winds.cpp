/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "Player.h"
#include "Spell.h"

class npc_glade_glimmer : public CreatureScript
{
public:
    npc_glade_glimmer() : CreatureScript("npc_glade_glimmer") {}

    struct npc_glade_glimmerAI : public ScriptedAI
    {
        npc_glade_glimmerAI(Creature* creature) : ScriptedAI(creature)
        {
            cooldown = 0;
        }

        void Reset() OVERRIDE
        {
            cooldown = 0;
            me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);
            me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE);
        }

        void JustRespawned() OVERRIDE
        {
            Reset();
        }

        void OnSpellClick(Unit* clicker, bool& result) OVERRIDE
        {
            if (!result)
                return;

            cooldown = 60000;
            me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);

        }
        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (cooldown)
            {
                if (cooldown <= diff)
                {
                    Reset();
                    cooldown = 0;
                }
                else
                    cooldown -= diff;
            }
        }
    private:
        uint32 cooldown;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_glade_glimmerAI(creature);
    }
};

// Li Li's Day Off (29950): "Bring Li Li to the Silken Fields, New Cifera, and Huangtze Falls." Li Li's
// Wishing-Stone casts 106276, which summons this Li Li (56549), but nothing made her follow or gave the three
// exploration credits. She follows the player who summoned her; while that player has the quest, reaching each
// area (AreaTable 5986 Silken Fields, 5973 New Cifera, 6021 Huangtze Falls) with her close by gives its credit
// (56546, 56547, 56548). No source scripts this quest.
class npc_li_li_day_off : public CreatureScript
{
public:
    npc_li_li_day_off() : CreatureScript("npc_li_li_day_off") { }

    struct npc_li_li_day_offAI : public ScriptedAI
    {
        npc_li_li_day_offAI(Creature* creature) : ScriptedAI(creature), checkTimer(2000), playerGuid(0) { }

        void IsSummonedBy(Unit* summoner) OVERRIDE
        {
            if (summoner->GetTypeId() != TypeID::TYPEID_PLAYER)
                return;

            playerGuid = summoner->GetGUID();
            me->GetMotionMaster()->MoveFollow(summoner, PET_FOLLOW_DIST, PET_FOLLOW_ANGLE);
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (checkTimer > diff)
            {
                checkTimer -= diff;
                return;
            }
            checkTimer = 2000;

            Player* player = ObjectAccessor::GetPlayer(*me, playerGuid);
            if (!player || player->GetQuestStatus(QUEST_LI_LIS_DAY_OFF) != QUEST_STATUS_INCOMPLETE || !me->IsWithinDistInMap(player, 30.0f))
                return;

            uint32 credit = 0;
            switch (player->GetAreaId())
            {
                case 5986: credit = 56546; break; // Silken Fields
                case 5973: credit = 56547; break; // New Cifera
                case 6021: credit = 56548; break; // Huangtze Falls
                default: return;
            }

            if (!player->GetReqKillOrCastCurrentCount(QUEST_LI_LIS_DAY_OFF, int32(credit)))
                player->KilledMonsterCredit(credit);
        }

    private:
        enum { QUEST_LI_LIS_DAY_OFF = 29950 };
        uint32 checkTimer;
        uint64 playerGuid;
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_li_li_day_offAI(creature);
    }
};

// Sunsong Ranch farm (owner 2026-12-09: place the plots by hand and make the farm work). No source has the farm:
// the plots, crops and credits exist only as creature templates and server-side spells. MADE UP, simplified:
//  - Each plot (spawned as Untilled Soil 58562) is one creature that changes entry through the farming stages.
//  - Click an untilled plot to till it (it becomes yours): credit 59985 (Learn and Grow II "Soil Tilled").
//  - Plant a seed on your Tilled Soil (58563): the seed spell's credit (e.g. 65480 Juicycrunch Carrot Credit);
//    EZ-Gro Green Cabbage Seeds give 59990 (Learn and Grow II "Seeds Planted") and grow Parched.
//  - Parched EZ-Gro Green Cabbage (59987): click it with the Rusty Watering Can in your bags, or use the can next
//    to it: credit 59987 (Learn and Grow III); it is ripe a few seconds later.
//  - Other crops ripen after CROP_GROW_TIME instead of "the next day" (plots are shared world creatures and are
//    not saved across restarts).
//  - Crop problems: halfway through growing, a crop may come up Alluring (crows), Infested, Parched, Runty, Smothered,
//    Tangled, Wiggling (worms) or Wild (weeds). It stops growing until its owner clicks it (Parched needs the Rusty
//    Watering Can). Some ripe crops come up Plump (double harvest) or Bursting (triple). Chances are our choice.
//  - Click a ripe crop to harvest it: 5 of the crop (1 EZ-Gro Green Cabbage) and the harvest credit
//    (e.g. 66907 Harvest Juicycrunch Carrots Credit); the plot is untilled again for anyone.
//  - A plot left tilled and unplanted for 10 minutes, or a ripe crop left for 2 hours, goes back to untilled.
// Crops, credits and items are matched by name from the world_dev templates and the client's Spell.dbc.
namespace SunsongFarm
{
    enum Entries
    {
        NPC_UNTILLED_SOIL           = 58562,
        NPC_TILLED_SOIL             = 58563,
        NPC_PARCHED_EZ_GRO          = 59987,
        CREDIT_SOIL_TILLED          = 59985,
        CREDIT_EZ_GRO_PLANTED       = 59990,
        CREDIT_EZ_GRO_WATERED       = 59987,
        ITEM_RUSTY_WATERING_CAN     = 79104,
        SPELL_PLANT_EZ_GRO          = 115347,
    };

    enum States
    {
        STATE_UNTILLED,
        STATE_TILLED,
        STATE_PARCHED,
        STATE_GROWING,
        STATE_RIPE,
        STATE_PROBLEM,
    };

    enum Problems
    {
        PROBLEM_ALLURING, PROBLEM_INFESTED, PROBLEM_PARCHED, PROBLEM_RUNTY, PROBLEM_SMOTHERED, PROBLEM_TANGLED,
        PROBLEM_WIGGLING, PROBLEM_WILD, MAX_PROBLEMS
    };

    uint32 const PROBLEM_CHANCE   = 35;   // % of crops that get a problem
    uint32 const PLUMP_CHANCE     = 15;   // % of ripe crops that are Plump (x2)
    uint32 const BURSTING_CHANCE  = 5;    // % that are Bursting (x3)

    char const* const ProblemFixText[MAX_PROBLEMS] =
    {
        "<You shoo the crows away from the crop.>",
        "<You pick the bugs off the leaves.>",
        "<You water the dry soil.>",
        "<You loosen the soil around the runty sprout.>",
        "<You pull away the weeds smothering the crop.>",
        "<You untangle the vines.>",
        "<You pull the worms out of the soil.>",
        "<You pull up the wild weeds.>",
    };

    // Per ripe crop: the problem templates (in Problems order), then Plump and Bursting (world_dev names).
    struct CropVariants
    {
        uint32 Ripe;
        uint32 Problem[MAX_PROBLEMS];
        uint32 Plump;
        uint32 Bursting;
    };

    CropVariants const Variants[] =
    {
        { 58567, { 60070, 60026, 58565, 60218, 60181, 60270, 60029, 60207 }, 60113, 63157 }, // Green Cabbage
        { 63154, { 63147, 63145, 63144, 63150, 63148, 63151, 63146, 63149 }, 63156, 63158 }, // Juicycrunch Carrot
        { 63165, { 63159, 63162, 63163, 63166, 63167, 63168, 63169, 63170 }, 63164, 63160 }, // Scallions
        { 63185, { 63178, 63182, 63183, 63186, 63187, 63188, 63189, 63190 }, 63184, 63180 }, // Mogu Pumpkin
        { 63229, { 63222, 63226, 63227, 63230, 63231, 63232, 63233, 63234 }, 63228, 63223 }, // Red Blossom Leek
        { 63250, { 63243, 63247, 63248, 63251, 63252, 63253, 63254, 63255 }, 63249, 63245 }, // Pink Turnip
        { 63265, { 63259, 63262, 63263, 63267, 63268, 63269, 63270, 63271 }, 63264, 63260 }, // White Turnip
        { 66085, { 66079, 66082, 66083, 66086, 66087, 66088, 66089, 66090 }, 66084, 66080 }, // Witchberries
        { 66113, { 66107, 66110, 66111, 66114, 66115, 66116, 66117, 66118 }, 66112, 66108 }, // Jade Squash
        { 66129, { 66122, 66125, 66127, 66130, 66131, 66132, 66133, 66134 }, 66128, 66123 }, // Striped Melon
    };

    CropVariants const* FindVariants(uint32 ripe)
    {
        for (CropVariants const& v : Variants)
            if (v.Ripe == ripe)
                return &v;
        return nullptr;
    }

    uint32 const CROP_GROW_TIME   = 10 * MINUTE * IN_MILLISECONDS;
    uint32 const EZ_GRO_GROW_TIME = 5 * IN_MILLISECONDS;
    uint32 const TILLED_TIMEOUT   = 10 * MINUTE * IN_MILLISECONDS;
    uint32 const RIPE_TIMEOUT     = 2 * HOUR * IN_MILLISECONDS;

    struct Crop
    {
        uint32 PlantSpell;
        uint32 Growing;
        uint32 Ripe;
        uint32 PlantCredit;
        uint32 HarvestCredit;
        uint32 Item;
        uint32 Count;
    };

    Crop const Crops[] =
    {
        { 115347, 59991, 59833, 59990,     0, 80314, 1 }, // EZ-Gro Green Cabbage (Learn and Grow II-IV)
        { 111102, 58566, 58567, 65479, 66908, 74840, 5 }, // Green Cabbage
        { 123361, 63153, 63154, 65480, 66907, 74841, 5 }, // Juicycrunch Carrot
        { 123388, 63161, 63165, 65481, 66906, 74843, 5 }, // Scallions
        { 123485, 63181, 63185, 65482, 70192, 74842, 5 }, // Mogu Pumpkin
        { 123535, 63224, 63229, 65483, 70180, 74844, 5 }, // Red Blossom Leek
        { 123565, 63246, 63250, 65484,     0, 74849, 5 }, // Pink Turnip
        { 123568, 63261, 63265, 65485, 70190, 74850, 5 }, // White Turnip
        { 129974, 66081, 66085, 66737, 66909, 74846, 5 }, // Witchberries
        { 129976, 66109, 66113, 66735,     0, 74847, 5 }, // Jade Squash
        { 129978, 66124, 66129, 66736, 66910, 74848, 5 }, // Striped Melon
    };

    Crop const* FindCrop(uint32 spellId)
    {
        for (Crop const& crop : Crops)
            if (crop.PlantSpell == spellId)
                return &crop;
        return nullptr;
    }
}

class npc_sunsong_farm_plot : public CreatureScript
{
public:
    npc_sunsong_farm_plot() : CreatureScript("npc_sunsong_farm_plot") { }

    struct npc_sunsong_farm_plotAI : public ScriptedAI
    {
        npc_sunsong_farm_plotAI(Creature* creature) : ScriptedAI(creature), state(SunsongFarm::STATE_UNTILLED), ownerGuid(0), crop(nullptr), timer(0), problem(0), halfway(false), yield(1)
        {
            SetClickable();
        }

        void Reset() OVERRIDE { }
        void EnterCombat(Unit* /*who*/) OVERRIDE { }
        void AttackStart(Unit* /*who*/) OVERRIDE { }
        void MoveInLineOfSight(Unit* /*who*/) OVERRIDE { }

        uint32 GetData(uint32 /*type*/) const OVERRIDE { return state; }
        uint64 GetGUID(int32 /*type*/) const OVERRIDE { return ownerGuid; }

        // Seed planted by a player (spell_sunsong_plant_crop): id is the planting spell.
        void SetGUID(uint64 guid, int32 id) OVERRIDE
        {
            using namespace SunsongFarm;
            Crop const* planted = FindCrop(uint32(id));
            if (!planted || state != STATE_TILLED || guid != ownerGuid)
                return;

            Player* player = ObjectAccessor::GetPlayer(*me, guid);
            if (!player)
                return;

            crop = planted;
            player->KilledMonsterCredit(crop->PlantCredit);
            if (crop->PlantSpell == SPELL_PLANT_EZ_GRO)
                SetState(STATE_PARCHED, NPC_PARCHED_EZ_GRO, 0);
            else
            {
                halfway = false;
                SetState(STATE_GROWING, crop->Growing, CROP_GROW_TIME / 2);
            }
        }

        // Rusty Watering Can used next to the plot (spell_sunsong_rusty_watering_can).
        void DoAction(int32 action) OVERRIDE
        {
            if (action == 1)
                Water();
        }

        bool OnGossipHello(Player* player) OVERRIDE
        {
            using namespace SunsongFarm;
            player->PlayerTalkClass->ClearMenus();
            player->CLOSE_GOSSIP_MENU();

            switch (state)
            {
                case STATE_UNTILLED:
                    ownerGuid = player->GetGUID();
                    player->KilledMonsterCredit(CREDIT_SOIL_TILLED);
                    SetState(STATE_TILLED, NPC_TILLED_SOIL, TILLED_TIMEOUT);
                    break;
                case STATE_PARCHED:
                    if (player->GetGUID() == ownerGuid && player->HasItemCount(ITEM_RUSTY_WATERING_CAN))
                        Water();
                    break;
                case STATE_PROBLEM:
                    if (player->GetGUID() != ownerGuid || !crop)
                        break;
                    if (problem == PROBLEM_PARCHED && !player->HasItemCount(ITEM_RUSTY_WATERING_CAN))
                    {
                        me->MonsterTextEmote("<The soil is bone dry. You need your Rusty Watering Can.>", player);
                        break;
                    }
                    me->MonsterTextEmote(ProblemFixText[problem], player);
                    halfway = true;
                    SetState(STATE_GROWING, crop->Growing, CROP_GROW_TIME / 2);
                    break;
                case STATE_RIPE:
                    if (player->GetGUID() == ownerGuid && crop)
                    {
                        player->AddItem(crop->Item, crop->Count * yield);
                        if (crop->HarvestCredit)
                            player->KilledMonsterCredit(crop->HarvestCredit);
                        ResetPlot();
                    }
                    break;
                default:
                    break;
            }
            return true;
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            using namespace SunsongFarm;
            if (!timer)
                return;

            if (timer > diff)
            {
                timer -= diff;
                return;
            }
            timer = 0;

            switch (state)
            {
                case STATE_GROWING:
                {
                    CropVariants const* variants = FindVariants(crop->Ripe);
                    if (!halfway && crop->PlantSpell != SPELL_PLANT_EZ_GRO)
                    {
                        halfway = true;
                        if (variants && urand(1, 100) <= PROBLEM_CHANCE)
                        {
                            problem = urand(0, MAX_PROBLEMS - 1);
                            SetState(STATE_PROBLEM, variants->Problem[problem], RIPE_TIMEOUT);
                        }
                        else
                            timer = CROP_GROW_TIME / 2;
                        break;
                    }
                    uint32 roll = urand(1, 100);
                    yield = 1;
                    uint32 entry = crop->Ripe;
                    if (variants && roll <= BURSTING_CHANCE)
                        yield = 3, entry = variants->Bursting;
                    else if (variants && roll <= BURSTING_CHANCE + PLUMP_CHANCE)
                        yield = 2, entry = variants->Plump;
                    SetState(STATE_RIPE, entry, RIPE_TIMEOUT);
                    break;
                }
                case STATE_TILLED:
                case STATE_RIPE:
                case STATE_PROBLEM:
                    ResetPlot();
                    break;
                default:
                    break;
            }
        }

    private:
        uint32 state;
        uint64 ownerGuid;
        SunsongFarm::Crop const* crop;
        uint32 timer;
        uint32 problem;
        bool halfway;
        uint32 yield;

        void Water()
        {
            using namespace SunsongFarm;
            if (state != STATE_PARCHED || !crop)
                return;

            if (Player* player = ObjectAccessor::GetPlayer(*me, ownerGuid))
                player->KilledMonsterCredit(CREDIT_EZ_GRO_WATERED);
            halfway = true;
            SetState(STATE_GROWING, crop->Growing, EZ_GRO_GROW_TIME);
        }

        void ResetPlot()
        {
            ownerGuid = 0;
            crop = nullptr;
            yield = 1;
            halfway = false;
            SetState(SunsongFarm::STATE_UNTILLED, SunsongFarm::NPC_UNTILLED_SOIL, 0);
        }

        void SetState(uint32 newState, uint32 entry, uint32 newTimer)
        {
            state = newState;
            timer = newTimer;
            me->UpdateEntry(entry);
            SetClickable();
        }

        // Every stage is clicked through gossip; spell click (Ride Vehicle on some crop templates) is cleared.
        void SetClickable()
        {
            me->SetUInt32Value(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
            me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE | UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_IMMUNE_TO_NPC);
            me->SetReactState(REACT_PASSIVE);
        }
    };

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_sunsong_farm_plotAI(creature);
    }
};

// The farm's "Plant X" seed spells (script effect on the targeted unit): only on your own Tilled Soil.
class spell_sunsong_plant_crop : public SpellScriptLoader
{
public:
    spell_sunsong_plant_crop() : SpellScriptLoader("spell_sunsong_plant_crop") { }

    class spell_sunsong_plant_crop_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_sunsong_plant_crop_SpellScript);

        SpellCastResult CheckCast()
        {
            Creature* plot = GetExplTargetUnit() ? GetExplTargetUnit()->ToCreature() : nullptr;
            if (!plot || plot->GetEntry() != SunsongFarm::NPC_TILLED_SOIL || !plot->AI()
                || plot->AI()->GetData(0) != SunsongFarm::STATE_TILLED || plot->AI()->GetGUID(0) != GetCaster()->GetGUID())
                return SpellCastResult::SPELL_FAILED_BAD_TARGETS;
            return SpellCastResult::SPELL_CAST_OK;
        }

        void HandleScript(SpellEffIndex /*effIndex*/)
        {
            if (Creature* plot = GetHitCreature())
                if (plot->AI())
                    plot->AI()->SetGUID(GetCaster()->GetGUID(), int32(GetSpellInfo()->Id));
        }

        void Register() OVERRIDE
        {
            OnCheckCast += SpellCheckCastFn(spell_sunsong_plant_crop_SpellScript::CheckCast);
            OnEffectHitTarget += SpellEffectFn(spell_sunsong_plant_crop_SpellScript::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
        }
    };

    SpellScript* GetSpellScript() const OVERRIDE
    {
        return new spell_sunsong_plant_crop_SpellScript();
    }
};

// Rusty Watering Can (111108): waters your Parched EZ-Gro Green Cabbage within 10 yards.
class spell_sunsong_rusty_watering_can : public SpellScriptLoader
{
public:
    spell_sunsong_rusty_watering_can() : SpellScriptLoader("spell_sunsong_rusty_watering_can") { }

    class spell_sunsong_rusty_watering_can_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_sunsong_rusty_watering_can_SpellScript);

        void HandleAfterCast()
        {
            std::list<Creature*> plots;
            GetCaster()->GetCreatureListWithEntryInGrid(plots, SunsongFarm::NPC_PARCHED_EZ_GRO, 10.0f);
            for (Creature* plot : plots)
                if (plot->AI() && plot->AI()->GetGUID(0) == GetCaster()->GetGUID())
                    plot->AI()->DoAction(1);
        }

        void Register() OVERRIDE
        {
            AfterCast += SpellCastFn(spell_sunsong_rusty_watering_can_SpellScript::HandleAfterCast);
        }
    };

    SpellScript* GetSpellScript() const OVERRIDE
    {
        return new spell_sunsong_rusty_watering_can_SpellScript();
    }
};

void AddSC_valley_of_the_four_winds()
{
    new npc_glade_glimmer();
    new npc_li_li_day_off();
    new npc_sunsong_farm_plot();
    new spell_sunsong_plant_crop();
    new spell_sunsong_rusty_watering_can();
}
