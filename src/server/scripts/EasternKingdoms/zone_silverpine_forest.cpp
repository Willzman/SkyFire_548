/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

/* ScriptData
SDName: Silverpine_Forest
SD%Complete: 100
SDComment: Quest support: 435, 26965 (The Warchief Cometh, from TrinityCore cata_classic)
SDCategory: Silverpine Forest
EndScriptData */

/* ContentData
npc_deathstalker_erland
npc_silverpine_grand_executor_mortuus
npc_silverpine_fallen_human
spell_silverpine_raise_forsaken_83173
spell_silverpine_forsaken_trooper_masterscript_high_command
EndContentData */

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedEscortAI.h"
#include "Player.h"
#include "ObjectAccessor.h"
#include "SpellAuraEffects.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "TemporarySummon.h"
#include "Vehicle.h"
#include "CombatAI.h"
#include "GridNotifiers.h"

/*######
## npc_deathstalker_erland
######*/

enum eErland
{
    SAY_QUESTACCEPT     = 0,
    SAY_START           = 1,
    SAY_AGGRO           = 2,
    SAY_PROGRESS        = 3,
    SAY_LAST            = 4,

    SAY_RANE            = 0,
    SAY_RANE_ANSWER     = 5,
    SAY_MOVE_QUINN      = 6,

    SAY_QUINN           = 7,
    SAY_QUINN_ANSWER    = 0,
    SAY_BYE             = 8,

    QUEST_ESCORTING     = 435,
    NPC_RANE            = 1950,
    NPC_QUINN           = 1951
};

class npc_deathstalker_erland : public CreatureScript
{
public:
    npc_deathstalker_erland() : CreatureScript("npc_deathstalker_erland") { }

    struct npc_deathstalker_erlandAI : public npc_escortAI
    {
        npc_deathstalker_erlandAI(Creature* creature) : npc_escortAI(creature) { }

        void WaypointReached(uint32 waypointId) OVERRIDE
        {
            Player* player = GetPlayerForEscort();
            if (!player)
                return;

            switch (waypointId)
            {
                case 1:
                    Talk(SAY_START, player);
                    break;
                case 10:
                    Talk(SAY_PROGRESS);
                    break;
                case 13:
                    Talk(SAY_LAST, player);
                    player->GroupEventHappens(QUEST_ESCORTING, me);
                    break;
                case 15:
                    if (Creature* rane = me->FindNearestCreature(NPC_RANE, 20.0f))
                        rane->AI()->Talk(SAY_RANE);
                    break;
                case 16:
                    Talk(SAY_RANE_ANSWER);
                    break;
                case 17:
                    Talk(SAY_MOVE_QUINN);
                    break;
                case 24:
                    Talk(SAY_QUINN);
                    break;
                case 25:
                    if (Creature* quinn = me->FindNearestCreature(NPC_QUINN, 20.0f))
                        quinn->AI()->Talk(SAY_QUINN_ANSWER);
                    break;
                case 26:
                    Talk(SAY_BYE);
                    break;
            }
        }

        void Reset() OVERRIDE { }

        void EnterCombat(Unit* who) OVERRIDE
        {
            Talk(SAY_AGGRO, who);
        }
    };

    bool OnQuestAccept(Player* player, Creature* creature, Quest const* quest) OVERRIDE
    {
        if (quest->GetQuestId() == QUEST_ESCORTING)
        {
            creature->AI()->Talk(SAY_QUESTACCEPT, player);

            if (npc_escortAI* pEscortAI = CAST_AI(npc_deathstalker_erland::npc_deathstalker_erlandAI, creature->AI()))
                pEscortAI->Start(true, false, player->GetGUID());
        }

        return true;
    }

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_deathstalker_erlandAI(creature);
    }
};

/*######
## Quest 26965 "The Warchief Cometh" (Forsaken High Command)
## Ported from TrinityCore cata_classic zone_silverpine_forest.cpp (GPL v2).
######*/

namespace
{
    Position const OrgrimmarPortalPos[3] =
    {
        { 1358.62f, 1054.72f, 53.1200f, 0.0f },
        { 1393.27f, 1021.20f, 53.2225f, 0.0f },
        { 1404.71f, 1063.73f, 60.5617f, 0.0f }
    };

    Position const HellscreamElitePos[16] =
    {
        { 1387.90f, 1029.71f, 53.21853f, 2.827433f },
        { 1389.79f, 1024.51f, 53.20833f, 2.827433f },
        { 1388.05f, 1026.91f, 53.20833f, 2.827433f },
        { 1388.16f, 1020.88f, 53.25523f, 2.827433f },
        { 1385.79f, 1025.99f, 53.22593f, 2.827433f },
        { 1386.69f, 1023.26f, 53.24393f, 2.827433f },
        { 1384.33f, 1022.04f, 53.28123f, 2.827433f },
        { 1391.10f, 1027.73f, 53.20483f, 2.827433f },

        { 1359.10f, 1046.55f, 52.97053f, 5.253441f },
        { 1360.89f, 1051.81f, 53.19793f, 5.253441f },
        { 1360.75f, 1048.84f, 53.12893f, 5.253441f },
        { 1364.43f, 1053.62f, 53.29343f, 5.253441f },
        { 1363.08f, 1048.15f, 53.22223f, 5.253441f },
        { 1364.08f, 1050.84f, 53.29163f, 5.253441f },
        { 1366.69f, 1050.31f, 53.34203f, 5.253441f },
        { 1357.85f, 1050.12f, 52.99823f, 5.253441f }
    };

    Position const GarroshPos       = { 1402.45f, 1061.62f, 60.56173f, 3.926991f };
    Position const GarroshJumpPos   = { 1378.65f, 1044.23f, 53.8389f, 5.51524f };
    Position const CromushPos       = { 1404.71f, 1063.73f, 60.5617f, 2.827433f };
    Position const AgathaPreRisePos = { 1364.02f, 1028.54f, 66.99143f, 0.0f };
    Position const AgathaRisePos    = { 1368.65f, 1032.19f, 63.3033f, 0.0f };
    Position const AgathaPreResetPos = { 1364.02f, 1028.54f, 55.9914f, 0.855211f };
    Position const AgathaResetPos   = { 1364.02f, 1028.54f, 58.1319f, 0.7155f };

    enum QuestTheWarchiefCometh
    {
        QUEST_THE_WARCHIEF_COMETH               = 26965,

        NPC_LADY_SYLVANAS_WINDRUNNER_COMETH     = 44365,
        NPC_AGATHA_COMETH                       = 44608,
        NPC_PORTAL_FROM_ORGRIMMAR               = 44630,
        NPC_GARROSH_HELLSCREAM_COMETH           = 44629,
        NPC_HIGH_WARLORD_CROMUSH_COMETH         = 44640,
        NPC_HELLSCREAM_ELITE_COMETH             = 44636,

        SPELL_RAISE_FORSAKEN_COMETH             = 83173,
        SPELL_AIR_REVENANT_ENTRANCE             = 55761,
        SPELL_SIMPLE_TELEPORT                   = 12980,
        SPELL_WELCOME_TO_SILVERPINE_CREDIT      = 83384, // kill credit 44629, 30 yd around the caster

        EVENT_START_SCENE_COMETH                = 1,
        EVENT_SUMMON_PORTAL_COMETH              = 2,
        EVENT_SUMMON_GARROSH_COMETH             = 3,
        EVENT_AGATHA_RAISE_FORSAKEN             = 4,  // 4-8 are used
        EVENT_SCENE_TALK_COMETH                 = 9,  // 9-36 are used

        ACTION_START_SCENE_COMETH               = 1,

        // Sylvanas 0-10, Garrosh 0-8, Cromush 0-1 (creature_text groups)
        PATH_GARROSH_COMETH                     = 96940000, // walk off towards the portal
        PATH_CROMUSH_COMETH                     = 96940010, // run in from the portal

        POINT_AGATHA_PRE_RISE                   = 1,
        POINT_AGATHA_RISE                       = 2,
        POINT_AGATHA_PRE_RESET                  = 3,
        POINT_AGATHA_RESET                      = 4,

        ANIMKIT_GENERAL_1                       = 609,
        ANIMKIT_SYLV_1                          = 595,
        ANIMKIT_SYLV_2                          = 606,
        ANIMKIT_GARROSH_1                       = 662,
        ANIMKIT_GARROSH_2                       = 595
    };

    // 44615 - Grand Executor Mortuus
    struct npc_silverpine_grand_executor_mortuus : public ScriptedAI
    {
        npc_silverpine_grand_executor_mortuus(Creature* creature) : ScriptedAI(creature), _summons(me), _eventInProgress(false) { }

        void sQuestAccept(Player* /*player*/, Quest const* quest) OVERRIDE
        {
            if (quest->GetQuestId() == QUEST_THE_WARCHIEF_COMETH && !_eventInProgress)
                DoAction(ACTION_START_SCENE_COMETH);
        }

        void Reset() OVERRIDE
        {
            _events.Reset();
            _summons.DespawnAll();
            _garroshGUID = 0;
            _cromushGUID = 0;
            _sylvanasGUID = 0;
            _agathaGUID = 0;
            _eventInProgress = false;
        }

        void JustSummoned(Creature* summon) OVERRIDE
        {
            _summons.Summon(summon);

            switch (summon->GetEntry())
            {
                case NPC_GARROSH_HELLSCREAM_COMETH:
                    _garroshGUID = summon->GetGUID();
                    summon->CastSpell(summon, SPELL_SIMPLE_TELEPORT, false);
                    break;
                case NPC_HELLSCREAM_ELITE_COMETH:
                    summon->CastSpell(summon, SPELL_SIMPLE_TELEPORT, false);
                    break;
                case NPC_PORTAL_FROM_ORGRIMMAR:
                    summon->CastSpell(summon, SPELL_AIR_REVENANT_ENTRANCE, false);
                    break;
                case NPC_HIGH_WARLORD_CROMUSH_COMETH:
                    _cromushGUID = summon->GetGUID();
                    summon->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_QUESTGIVER);
                    summon->GetMotionMaster()->MovePath(PATH_CROMUSH_COMETH, false);
                    break;
                default:
                    break;
            }
        }

        void DoAction(int32 action) OVERRIDE
        {
            if (action != ACTION_START_SCENE_COMETH)
                return;

            _eventInProgress = true;

            // Unlike TrinityCore the scene also runs (and gives the credit) when Sylvanas or Agatha is missing.
            if (Creature* sylvanas = me->FindNearestCreature(NPC_LADY_SYLVANAS_WINDRUNNER_COMETH, 100.0f))
                _sylvanasGUID = sylvanas->GetGUID();
            if (Creature* agatha = me->FindNearestCreature(NPC_AGATHA_COMETH, 100.0f))
                _agathaGUID = agatha->GetGUID();

            _events.ScheduleEvent(EVENT_START_SCENE_COMETH, 250);
        }

        Creature* Actor(uint64 guid) const { return guid ? ObjectAccessor::GetCreature(*me, guid) : NULL; }

        void Say(uint64 guid, uint8 group, float facing = -1.0f, uint32 animKit = 0)
        {
            Creature* actor = Actor(guid);
            if (!actor)
                return;

            if (facing >= 0.0f)
                actor->SetFacingTo(facing);
            if (animKit)
                actor->PlayOneShotAnimKit(animKit);
            if (actor->IsAIEnabled)
                actor->AI()->Talk(group);
        }

        void MoveAgatha(uint32 pointId, Position const& pos)
        {
            if (Creature* agatha = Actor(_agathaGUID))
                agatha->GetMotionMaster()->MovePoint(pointId, pos, false);
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            _events.Update(diff);

            while (uint32 eventId = _events.ExecuteEvent())
            {
                // Every step schedules the next one even when its actor is gone, so the scene always ends and resets.
                switch (eventId)
                {
                    case EVENT_START_SCENE_COMETH:
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH, 1000);
                        _events.ScheduleEvent(EVENT_SUMMON_PORTAL_COMETH, 4000);
                        _events.ScheduleEvent(EVENT_SUMMON_GARROSH_COMETH, 7500);
                        break;
                    case EVENT_SUMMON_PORTAL_COMETH:
                        for (Position const& pos : OrgrimmarPortalPos)
                            me->SummonCreature(NPC_PORTAL_FROM_ORGRIMMAR, pos, TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 300000);
                        break;
                    case EVENT_SUMMON_GARROSH_COMETH:
                        for (Position const& pos : HellscreamElitePos)
                            me->SummonCreature(NPC_HELLSCREAM_ELITE_COMETH, pos, TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 300000);
                        me->SummonCreature(NPC_GARROSH_HELLSCREAM_COMETH, GarroshPos, TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 300000);
                        me->SummonCreature(NPC_HIGH_WARLORD_CROMUSH_COMETH, CromushPos, TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 300000);
                        break;
                    case EVENT_SCENE_TALK_COMETH:
                        Say(_sylvanasGUID, 0); // Where is that ogre-headed buffoon?
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 1, 4500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 1:
                        Say(_sylvanasGUID, 1, 0.808979f);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 2, 3500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 2:
                        if (Creature* garrosh = Actor(_garroshGUID))
                            garrosh->GetMotionMaster()->MoveJump(GarroshJumpPos, 16.0f, 10.0f);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 3, 2500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 3:
                        if (Creature* sylvanas = Actor(_sylvanasGUID))
                            sylvanas->SetFacingTo(3.924652f);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 4, 1000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 4:
                        if (Creature* garrosh = Actor(_garroshGUID))
                            if (Creature* sylvanas = Actor(_sylvanasGUID))
                                garrosh->SetFacingToObject(sylvanas);
                        Say(_garroshGUID, 0, -1.0f, ANIMKIT_GARROSH_1);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 5, 12000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 5:
                        Say(_garroshGUID, 1, 3.9444442f);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 6, 7000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 6:
                        Say(_sylvanasGUID, 2, 2.4260077f);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 7, 5000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 7:
                        Say(_sylvanasGUID, 3, 3.7350047f, ANIMKIT_SYLV_1);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 8, 16000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 8:
                        Say(_sylvanasGUID, 4);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 9, 4000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 9:
                        Say(_garroshGUID, 2);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 10, 3000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 10:
                        Say(_sylvanasGUID, 5);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 11, 6000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 11:
                        Say(_sylvanasGUID, 6);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 12, 6000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 12:
                        Say(_sylvanasGUID, 7, -1.0f, ANIMKIT_SYLV_2);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 13, 9000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 13:
                        Say(_sylvanasGUID, 8); // Agatha, show the Warchief!
                        _events.ScheduleEvent(EVENT_AGATHA_RAISE_FORSAKEN, 3000);
                        break;
                    case EVENT_AGATHA_RAISE_FORSAKEN:
                        MoveAgatha(POINT_AGATHA_PRE_RISE, AgathaPreRisePos);
                        _events.ScheduleEvent(EVENT_AGATHA_RAISE_FORSAKEN + 1, 2500);
                        break;
                    case EVENT_AGATHA_RAISE_FORSAKEN + 1:
                        if (Creature* agatha = Actor(_agathaGUID))
                            agatha->SetWalk(true);
                        MoveAgatha(POINT_AGATHA_RISE, AgathaRisePos);
                        _events.ScheduleEvent(EVENT_AGATHA_RAISE_FORSAKEN + 2, 6000);
                        break;
                    case EVENT_AGATHA_RAISE_FORSAKEN + 2:
                        if (Creature* agatha = Actor(_agathaGUID))
                            agatha->CastSpell(agatha, SPELL_RAISE_FORSAKEN_COMETH, false);
                        _events.ScheduleEvent(EVENT_AGATHA_RAISE_FORSAKEN + 3, 10000);
                        break;
                    case EVENT_AGATHA_RAISE_FORSAKEN + 3:
                        MoveAgatha(POINT_AGATHA_PRE_RESET, AgathaPreResetPos);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 14, 750);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 14:
                        Say(_cromushGUID, 0); // ABBERATION!
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 15, 3500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 15:
                        Say(_garroshGUID, 3, -1.0f, ANIMKIT_GENERAL_1);
                        if (Creature* agatha = Actor(_agathaGUID))
                        {
                            // SkyFire's MovePoint has no final facing: turn her here.
                            agatha->SetFacingTo(AgathaPreResetPos.GetOrientation());
                            agatha->SetWalk(false);
                        }
                        _events.ScheduleEvent(EVENT_AGATHA_RAISE_FORSAKEN + 4, 12000);
                        break;
                    case EVENT_AGATHA_RAISE_FORSAKEN + 4:
                        MoveAgatha(POINT_AGATHA_RESET, AgathaResetPos);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 16, 1000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 16:
                        Say(_sylvanasGUID, 9, -1.0f, ANIMKIT_GENERAL_1);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 17, 10000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 17:
                        if (Creature* agatha = Actor(_agathaGUID))
                            agatha->SetFacingTo(AgathaResetPos.GetOrientation());
                        Say(_garroshGUID, 4);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 18, 6000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 18:
                        Say(_garroshGUID, 5);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 19, 6000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 19:
                        Say(_sylvanasGUID, 10); // Isn't it obvious, Warchief? I serve the Horde.
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 20, 5000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 20:
                        Say(_garroshGUID, 6, 5.51524f);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 21, 4500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 21:
                        if (Creature* garrosh = Actor(_garroshGUID))
                            if (Creature* cromush = Actor(_cromushGUID))
                                garrosh->SetFacingToObject(cromush);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 22, 500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 22:
                        Say(_garroshGUID, 7, -1.0f, ANIMKIT_GARROSH_2);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 23, 14000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 23:
                        if (Creature* cromush = Actor(_cromushGUID))
                            if (Creature* garrosh = Actor(_garroshGUID))
                                cromush->SetFacingToObject(garrosh);
                        Say(_cromushGUID, 1);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 24, 2500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 24:
                        Say(_garroshGUID, 8, 5.6199603f, ANIMKIT_GARROSH_2);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 25, 8500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 25:
                        if (Creature* garrosh = Actor(_garroshGUID))
                        {
                            garrosh->CastSpell(garrosh, SPELL_WELCOME_TO_SILVERPINE_CREDIT, true);
                            garrosh->GetMotionMaster()->MovePath(PATH_GARROSH_COMETH, false);
                        }
                        else
                            DoCast(me, SPELL_WELCOME_TO_SILVERPINE_CREDIT, true); // still credit the players around Mortuus
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 26, 9000);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 26:
                        for (uint64 guid : _summons)
                            if (Creature* summon = Actor(guid))
                                summon->CastSpell(summon, SPELL_SIMPLE_TELEPORT, false);
                        _events.ScheduleEvent(EVENT_SCENE_TALK_COMETH + 27, 500);
                        break;
                    case EVENT_SCENE_TALK_COMETH + 27:
                        Reset(); // despawns the summons
                        break;
                    default:
                        break;
                }
            }

            if (!UpdateVictim())
                return;

            DoMeleeAttackIfReady();
        }

    private:
        EventMap _events;
        SummonList _summons;
        uint64 _garroshGUID = 0;
        uint64 _cromushGUID = 0;
        uint64 _sylvanasGUID = 0;
        uint64 _agathaGUID = 0;
        bool _eventInProgress;
    };

    enum RaiseForsakenCometh
    {
        ACTION_RISE_DURING_RAISE                = 1,
        ACTION_DESCEND_AFTER_RAISE              = 2,

        POINT_BEING_RISEN                       = 1
        // TrinityCore also sets AI anim kit 721 (floating pose) while risen; SkyFire has no SMSG_SET_AI_ANIM_KIT.
    };

    // 83173 - Raise Forsaken
    class spell_silverpine_raise_forsaken_83173 : public AuraScript
    {
        PrepareAuraScript(spell_silverpine_raise_forsaken_83173);

        void OnApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
        {
            if (Creature* fallenHuman = GetTarget()->ToCreature())
                if (fallenHuman->IsAIEnabled)
                    fallenHuman->AI()->DoAction(ACTION_RISE_DURING_RAISE);
        }

        void OnRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
        {
            if (Creature* fallenHuman = GetTarget()->ToCreature())
                if (fallenHuman->IsAIEnabled)
                    fallenHuman->AI()->DoAction(ACTION_DESCEND_AFTER_RAISE);
        }

        void Register() OVERRIDE
        {
            OnEffectApply += AuraEffectApplyFn(spell_silverpine_raise_forsaken_83173::OnApply, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
            OnEffectRemove += AuraEffectRemoveFn(spell_silverpine_raise_forsaken_83173::OnRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
        }
    };

    enum FallenHuman
    {
        SPELL_FEIGNED                           = 80636,
        SPELL_FORSAKEN_TROOPER_MS_COMETH        = 83149,

        EVENT_ASCEND                            = 1,
        EVENT_TRANSFORM_INTO_FORSAKEN           = 2,
        EVENT_FACE_TOWARDS_SYLVANAS             = 3,
        EVENT_EMOTE_TO_SYLVANAS                 = 4
    };

    // 44592, 44593 - Fallen Human
    struct npc_silverpine_fallen_human : public ScriptedAI
    {
        npc_silverpine_fallen_human(Creature* creature) : ScriptedAI(creature), _transformDone(false) { }

        void Reset() OVERRIDE
        {
            _transformDone = false;
            _events.Reset();
        }

        void DoAction(int32 action) OVERRIDE
        {
            switch (action)
            {
                case ACTION_RISE_DURING_RAISE:
                    _events.ScheduleEvent(EVENT_ASCEND, 1000);
                    break;
                case ACTION_DESCEND_AFTER_RAISE:
                    me->SetWalk(false);
                    me->GetMotionMaster()->MoveFall();
                    _events.ScheduleEvent(EVENT_TRANSFORM_INTO_FORSAKEN, 1000);
                    break;
                default:
                    break;
            }
        }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            _events.Update(diff);

            while (uint32 eventId = _events.ExecuteEvent())
            {
                switch (eventId)
                {
                    case EVENT_ASCEND:
                        me->SetWalk(true);
                        me->GetMotionMaster()->MovePoint(POINT_BEING_RISEN, me->GetPositionX(), me->GetPositionY(), me->GetPositionZ() + 3.5f, false);
                        break;
                    case EVENT_TRANSFORM_INTO_FORSAKEN:
                        if (_transformDone)
                            break;
                        _transformDone = true;
                        DoCast(me, SPELL_FORSAKEN_TROOPER_MS_COMETH);
                        _events.ScheduleEvent(EVENT_FACE_TOWARDS_SYLVANAS, 1500);
                        break;
                    case EVENT_FACE_TOWARDS_SYLVANAS:
                        me->SetFacingTo(0.706837f);
                        _events.ScheduleEvent(EVENT_EMOTE_TO_SYLVANAS, 2500);
                        break;
                    case EVENT_EMOTE_TO_SYLVANAS:
                        me->HandleEmoteCommand(EMOTE_ONESHOT_SALUTE);
                        me->DespawnOrUnsummon(80000); // respawns lying down (spawntimesecs 1)
                        break;
                    default:
                        break;
                }
            }
        }

    private:
        EventMap _events;
        bool _transformDone;
    };

    enum SpellForsakenTrooperMasterScriptCometh
    {
        SPELL_FORSAKEN_TROOPER_MALE_01_HC       = 83150,
        SPELL_FORSAKEN_TROOPER_MALE_02_HC       = 83163,
        SPELL_FORSAKEN_TROOPER_MALE_03_HC       = 83164,
        SPELL_FORSAKEN_TROOPER_MALE_04_HC       = 83165,
        SPELL_FORSAKEN_TROOPER_FEMALE_01_HC     = 83152,
        SPELL_FORSAKEN_TROOPER_FEMALE_02_HC     = 83166,
        SPELL_FORSAKEN_TROOPER_FEMALE_03_HC     = 83167,
        SPELL_FORSAKEN_TROOPER_FEMALE_04_HC     = 83168,

        DISPLAY_MALE_01_HC                      = 33978,
        DISPLAY_MALE_02_HC                      = 33980,
        DISPLAY_MALE_03_HC                      = 33979,
        DISPLAY_MALE_04_HC                      = 33981,
        DISPLAY_FEMALE_01_HC                    = 33982,
        DISPLAY_FEMALE_02_HC                    = 33983,
        DISPLAY_FEMALE_03_HC                    = 33984,
        DISPLAY_FEMALE_04_HC                    = 33985
    };

    // 83149 - Forsaken Trooper Master Script (Forsaken High Command)
    class spell_silverpine_forsaken_trooper_masterscript_high_command : public SpellScript
    {
        PrepareSpellScript(spell_silverpine_forsaken_trooper_masterscript_high_command);

        bool Validate(SpellInfo const* /*spellInfo*/) OVERRIDE
        {
            for (uint32 spellId : { SPELL_FORSAKEN_TROOPER_MALE_01_HC, SPELL_FORSAKEN_TROOPER_MALE_02_HC, SPELL_FORSAKEN_TROOPER_MALE_03_HC,
                SPELL_FORSAKEN_TROOPER_MALE_04_HC, SPELL_FORSAKEN_TROOPER_FEMALE_01_HC, SPELL_FORSAKEN_TROOPER_FEMALE_02_HC,
                SPELL_FORSAKEN_TROOPER_FEMALE_03_HC, SPELL_FORSAKEN_TROOPER_FEMALE_04_HC })
                if (!sSpellMgr->GetSpellInfo(spellId))
                    return false;
            return true;
        }

        void HandleScriptEffect(SpellEffIndex /*effIndex*/)
        {
            Unit* caster = GetCaster();
            if (!caster)
                return;

            caster->RemoveAurasDueToSpell(SPELL_FEIGNED);

            uint32 spellId = SPELL_FORSAKEN_TROOPER_MALE_01_HC;
            switch (caster->GetDisplayId())
            {
                case DISPLAY_MALE_01_HC:   spellId = SPELL_FORSAKEN_TROOPER_MALE_01_HC;   break;
                case DISPLAY_MALE_02_HC:   spellId = SPELL_FORSAKEN_TROOPER_MALE_02_HC;   break;
                case DISPLAY_MALE_03_HC:   spellId = SPELL_FORSAKEN_TROOPER_MALE_03_HC;   break;
                case DISPLAY_MALE_04_HC:   spellId = SPELL_FORSAKEN_TROOPER_MALE_04_HC;   break;
                case DISPLAY_FEMALE_01_HC: spellId = SPELL_FORSAKEN_TROOPER_FEMALE_01_HC; break;
                case DISPLAY_FEMALE_02_HC: spellId = SPELL_FORSAKEN_TROOPER_FEMALE_02_HC; break;
                case DISPLAY_FEMALE_03_HC: spellId = SPELL_FORSAKEN_TROOPER_FEMALE_03_HC; break;
                case DISPLAY_FEMALE_04_HC: spellId = SPELL_FORSAKEN_TROOPER_FEMALE_04_HC; break;
                default: break;
            }

            caster->CastSpell(caster, spellId, true);
        }

        void Register() OVERRIDE
        {
            OnEffectHitTarget += SpellEffectFn(spell_silverpine_forsaken_trooper_masterscript_high_command::HandleScriptEffect, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
        }
    };
}

/*######
## Worgen Sentry - 44987 (from TrinityCore cata_classic, GPL v2)
######*/

namespace
{
enum WorgenSentry
{
    SPELL_SENTRY_BATTLE_ROAR    = 6507,
    SPELL_SENTRY_UNDYING_FRENZY = 80515,

    EVENT_SENTRY_UNDYING_FRENZY = 1,

    TALK_SENTRY_WARNING         = 0
};

struct npc_silverpine_worgen_sentry : public ScriptedAI
{
    npc_silverpine_worgen_sentry(Creature* creature) : ScriptedAI(creature) { }

    void Reset() OVERRIDE
    {
        _events.Reset();
    }

    void JustDied(Unit* /*killer*/) OVERRIDE
    {
        Talk(TALK_SENTRY_WARNING);
    }

    void EnterCombat(Unit* /*who*/) OVERRIDE
    {
        DoCastSelf(SPELL_SENTRY_BATTLE_ROAR);
        _events.ScheduleEvent(EVENT_SENTRY_UNDYING_FRENZY, 3000);
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
        {
            if (eventId == EVENT_SENTRY_UNDYING_FRENZY)
            {
                DoCastVictim(SPELL_SENTRY_UNDYING_FRENZY);
                _events.ScheduleEvent(EVENT_SENTRY_UNDYING_FRENZY, urand(10000, 12000));
            }
        }

        DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};
} // namespace

/*######
## Forsaken Rear Guard, North Tide's Beachhead and the Skittering Dark
## (from TrinityCore Cata Classic, zone_silverpine_forest.cpp)
######*/

namespace
{
enum RearGuard
{
    QUEST_STEEL_THUNDER                         = 27069,
    QUEST_ITS_ONLY_POISONOUS_IF_YOU_INGEST_IT   = 27088,
    QUEST_LOST_IN_THE_DARKNESS                  = 27093,
    QUEST_DEEPER_INTO_DARKNESS                  = 27094,

    NPC_FOREST_ETTIN                            = 44367,
    NPC_APOTHECARY_WORMCRUD                     = 44912,
    NPC_DRUNKEN_ORC_SEA_DOG                     = 44913,
    NPC_ORC_SEA_PUP                             = 44914,
    NPC_ORC_CRATE                               = 44915,
    NPC_ADMIRAL_HATCHET                         = 44916,
    NPC_WARLORD_TOROK                           = 44917,
    NPC_MUTANT_BUSH_CHICKEN                     = 44935,
    NPC_ORC_SEA_DOG                             = 44942,
    NPC_SALTY_GORGAR                            = 45497,
    NPC_BLOODFANG_SCAVENGER                     = 44547,
    NPC_RABID_DOG                               = 1766,
    NPC_GIANT_RABID_BEAR                        = 1797,

    SPELL_DRINK_TANKARD                         = 42871,
    SPELL_SINISTER_STRIKE                       = 60195,
    SPELL_BONK                                  = 80146,
    SPELL_COSMETIC_FEELING_SICK                 = 83832,
    SPELL_SUMMON_ORC_CRATE                      = 83835,
    SPELL_PICK_UP_ORC_CRATE                     = 83838,
    SPELL_SUMMON_ORC_SEA_PUP                    = 83839,
    SPELL_DESPAWN_ALL_SUMMONS_STEEL_THUNDER     = 83840,
    SPELL_SEA_PUP_TRIGGER                       = 83865,
    SPELL_SICK                                  = 83885,
    SPELL_RELEASE_BUSH_CHICKEN                  = 83902,
    SPELL_BUSH_EXPLOSION                        = 83903,
    SPELL_RIDE_REVERSE_CAST_ITS_POISONOUS       = 83904,
    SPELL_ETTIN_MOUTH                           = 83907,
    SPELL_FREE_WEBBED_VICTIM_RANDOM             = 83919,
    SPELL_FREE_WEBBED_VICTIM                    = 83927,
    SPELL_DESPAWN_ALL_SUMMONS_LOST_IN_DARKNESS  = 83935,
    SPELL_COSMETIC_SLEEP                        = 84186,
    SPELL_LOG_SMASH                             = 88421,

    ACTION_HATCHET_START_CONVERSATION           = 1,
    ACTION_WORMCRUD_START_CONVERSATION          = 2,
    ACTION_NOTICE_CHICKEN                       = 3,

    ANIMKIT_TOROK                               = 594,
    SOUND_CHICKEN_MOUNT_WOUND                   = 15936,

    SEAT_ETTIN_ARM                              = 0,
    SEAT_ETTIN_MOUTH                            = 1,

    POINT_NEAR_FOREST_ETTIN                     = 1
};

bool HasDoneQuest(Player* player, uint32 questId)
{
    return player->GetQuestStatus(questId) == QUEST_STATUS_COMPLETE || player->IsQuestRewarded(questId);
}

// The unit that summoned this creature, if it is still around.
Unit* GetSummonerOf(Creature* creature)
{
    if (TempSummon* summon = creature->ToTempSummon())
        return summon->GetSummoner();
    return NULL;
}

bool WasSummonedBy(Creature* creature, Unit* unit)
{
    TempSummon* summon = creature->ToTempSummon();
    return summon && unit && summon->GetSummonerGUID() == unit->GetGUID();
}

// 6222 - Forsaken Rear Guard
class at_silverpine_forsaken_rear_guard : public AreaTriggerScript
{
public:
    at_silverpine_forsaken_rear_guard() : AreaTriggerScript("at_silverpine_forsaken_rear_guard") { }

    bool OnTrigger(Player* player, AreaTriggerEntry const* /*trigger*/) OVERRIDE
    {
        if (!player->IsAlive())
            return true;

        if (!HasDoneQuest(player, QUEST_LOST_IN_THE_DARKNESS) && !HasDoneQuest(player, QUEST_DEEPER_INTO_DARKNESS))
        {
            if (Creature* hatchet = player->FindNearestCreature(NPC_ADMIRAL_HATCHET, 50.0f))
                hatchet->AI()->DoAction(ACTION_HATCHET_START_CONVERSATION);
        }
        else if (!HasDoneQuest(player, QUEST_ITS_ONLY_POISONOUS_IF_YOU_INGEST_IT))
        {
            if (Creature* wormcrud = player->FindNearestCreature(NPC_APOTHECARY_WORMCRUD, 50.0f))
                wormcrud->AI()->DoAction(ACTION_WORMCRUD_START_CONVERSATION);
        }

        return true;
    }
};

// 45498 - "Salty" Rocka: shouts across the camp at "Salty" Gorgar
struct npc_silverpine_salty_rocka : public ScriptedAI
{
    npc_silverpine_salty_rocka(Creature* creature) : ScriptedAI(creature), _onCooldown(false), _conversation(0) { }

    enum
    {
        EVENT_ROCKA_FIRST_LINE = 1,
        EVENT_GORGAR_ANSWER,
        EVENT_ROCKA_LAST_LINE,
        EVENT_ROCKA_COOLDOWN
    };

    void Reset() OVERRIDE
    {
        _onCooldown = false;
        _events.Reset();
    }

    void MoveInLineOfSight(Unit* who) OVERRIDE
    {
        if (_onCooldown || who->GetTypeId() != TypeID::TYPEID_PLAYER || who->GetDistance2d(me) >= 20.0f)
            return;

        _onCooldown = true;
        _conversation = urand(0, 4);
        _events.ScheduleEvent(EVENT_ROCKA_FIRST_LINE, 1000);
        _events.ScheduleEvent(EVENT_ROCKA_COOLDOWN, 180000);
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_ROCKA_FIRST_LINE:
                    Talk(_conversation * 2);
                    _events.ScheduleEvent(EVENT_GORGAR_ANSWER, 20000);
                    break;
                case EVENT_GORGAR_ANSWER:
                    if (Creature* gorgar = me->FindNearestCreature(NPC_SALTY_GORGAR, 50.0f))
                        gorgar->AI()->Talk(_conversation);
                    _events.ScheduleEvent(EVENT_ROCKA_LAST_LINE, 20000);
                    break;
                case EVENT_ROCKA_LAST_LINE:
                    Talk(_conversation * 2 + 1);
                    break;
                case EVENT_ROCKA_COOLDOWN:
                    Reset();
                    break;
                default:
                    break;
            }
        }
    }

private:
    EventMap _events;
    bool _onCooldown;
    uint32 _conversation;
};

// 44912 - Apothecary Wormcrud: the three drunk sea dogs beside him eye his chicken
struct npc_silverpine_apothecary_wormcrud : public ScriptedAI
{
    npc_silverpine_apothecary_wormcrud(Creature* creature) : ScriptedAI(creature), _onCooldown(false) { }

    enum
    {
        EVENT_WORMCRUD_SEA_DOG_LINE = 1,   // +0, +1, +2: one per sea dog
        EVENT_WORMCRUD_ANSWER       = 4,
        EVENT_WORMCRUD_COOLDOWN     = 5
    };

    void Reset() OVERRIDE
    {
        _events.Reset();
        _onCooldown = false;
    }

    void DoAction(int32 action) OVERRIDE
    {
        if (action != ACTION_WORMCRUD_START_CONVERSATION || _onCooldown)
            return;

        _onCooldown = true;
        _events.ScheduleEvent(EVENT_WORMCRUD_SEA_DOG_LINE, 15000);
        _events.ScheduleEvent(EVENT_WORMCRUD_COOLDOWN, 215000);
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_WORMCRUD_SEA_DOG_LINE:
                case EVENT_WORMCRUD_SEA_DOG_LINE + 1:
                case EVENT_WORMCRUD_SEA_DOG_LINE + 2:
                {
                    uint32 index = eventId - EVENT_WORMCRUD_SEA_DOG_LINE;
                    std::list<Creature*> seaDogs;
                    me->GetCreatureListWithEntryInGrid(seaDogs, NPC_DRUNKEN_ORC_SEA_DOG, 8.0f);
                    seaDogs.sort(Skyfire::ObjectDistanceOrderPred(me));
                    uint32 i = 0;
                    for (std::list<Creature*>::const_iterator itr = seaDogs.begin(); itr != seaDogs.end(); ++itr, ++i)
                        if (i == index)
                            (*itr)->AI()->Talk(index);
                    _events.ScheduleEvent(eventId + 1, 12000);
                    break;
                }
                case EVENT_WORMCRUD_ANSWER:
                    Talk(0);
                    break;
                case EVENT_WORMCRUD_COOLDOWN:
                    Reset();
                    break;
                default:
                    break;
            }
        }
    }

private:
    EventMap _events;
    bool _onCooldown;
};

// 44916 - Admiral Hatchet
struct npc_silverpine_admiral_hatchet : public ScriptedAI
{
    npc_silverpine_admiral_hatchet(Creature* creature) : ScriptedAI(creature), _onCooldown(false) { }

    enum
    {
        EVENT_HATCHET_TALK      = 1,       // +0 .. +3
        EVENT_HATCHET_COOLDOWN  = 5
    };

    void sQuestAccept(Player* player, Quest const* quest) OVERRIDE
    {
        if (quest->GetQuestId() == QUEST_STEEL_THUNDER)
            player->CastSpell(player, SPELL_SUMMON_ORC_SEA_PUP, false);
    }

    void sQuestReward(Player* player, Quest const* quest, uint32 /*opt*/) OVERRIDE
    {
        if (quest->GetQuestId() == QUEST_STEEL_THUNDER)
            player->CastSpell(player, SPELL_SEA_PUP_TRIGGER, true);
        else if (quest->GetQuestId() == QUEST_LOST_IN_THE_DARKNESS)
            player->CastSpell((Unit*)NULL, SPELL_DESPAWN_ALL_SUMMONS_LOST_IN_DARKNESS, true);
    }

    // "I seem to have misplaced my sea pup, admiral."
    void sGossipSelect(Player* player, uint32 /*sender*/, uint32 /*action*/) OVERRIDE
    {
        if (player->GetQuestStatus(QUEST_STEEL_THUNDER) == QUEST_STATUS_INCOMPLETE && !player->HasAura(SPELL_SUMMON_ORC_SEA_PUP))
            player->CastSpell(player, SPELL_SUMMON_ORC_SEA_PUP, false);

        player->PlayerTalkClass->SendCloseGossip();
    }

    void Reset() OVERRIDE
    {
        _events.Reset();
        _onCooldown = false;
    }

    void DoAction(int32 action) OVERRIDE
    {
        if (action != ACTION_HATCHET_START_CONVERSATION || _onCooldown)
            return;

        _onCooldown = true;
        _events.ScheduleEvent(EVENT_HATCHET_TALK, 1000);
        _events.ScheduleEvent(EVENT_HATCHET_COOLDOWN, 230000);
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_HATCHET_TALK:
                    Talk(0);
                    _events.ScheduleEvent(EVENT_HATCHET_TALK + 1, 8000);
                    break;
                case EVENT_HATCHET_TALK + 1:
                    if (Creature* torok = me->FindNearestCreature(NPC_WARLORD_TOROK, 30.0f))
                        torok->AI()->Talk(0);
                    _events.ScheduleEvent(EVENT_HATCHET_TALK + 2, 6000);
                    break;
                case EVENT_HATCHET_TALK + 2:
                    Talk(1);
                    _events.ScheduleEvent(EVENT_HATCHET_TALK + 3, 6000);
                    break;
                case EVENT_HATCHET_TALK + 3:
                    if (Creature* torok = me->FindNearestCreature(NPC_WARLORD_TOROK, 30.0f))
                    {
                        torok->PlayOneShotAnimKit(ANIMKIT_TOROK);
                        torok->AI()->Talk(1);
                    }
                    break;
                case EVENT_HATCHET_COOLDOWN:
                    Reset();
                    break;
                default:
                    break;
            }
        }
    }

private:
    EventMap _events;
    bool _onCooldown;
};

// 44913 - Orc Sea Dog (the drunk crew around the camp). Spawns that carry the
// "feeling sick" aura in creature_addon throw up now and then; the three beside
// Apothecary Wormcrud only talk; the others sit and drink, sleep or stagger about.
struct npc_silverpine_drunken_orc_sea_dog : public ScriptedAI
{
    npc_silverpine_drunken_orc_sea_dog(Creature* creature) : ScriptedAI(creature) { }

    enum
    {
        EVENT_SEA_DOG_DRINK = 1,
        EVENT_SEA_DOG_ROAM,
        EVENT_SEA_DOG_VOMIT
    };

    void JustAppeared() OVERRIDE
    {
        _events.Reset();

        if (me->HasAura(SPELL_COSMETIC_FEELING_SICK))
        {
            _events.ScheduleEvent(EVENT_SEA_DOG_VOMIT, urand(5000, 20000));
            return;
        }

        if (me->FindNearestCreature(NPC_APOTHECARY_WORMCRUD, 8.0f))
            return;

        switch (urand(1, 4))
        {
            case 1:
            case 2:
                _events.ScheduleEvent(EVENT_SEA_DOG_DRINK, urand(1000, 2000));
                break;
            case 3:
                DoCastSelf(SPELL_COSMETIC_SLEEP);
                break;
            default:
                DoCastSelf(SPELL_COSMETIC_FEELING_SICK);
                _events.ScheduleEvent(EVENT_SEA_DOG_ROAM, urand(1000, 5000));
                break;
        }
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_SEA_DOG_DRINK:
                    DoCastSelf(SPELL_DRINK_TANKARD);
                    _events.ScheduleEvent(EVENT_SEA_DOG_DRINK, urand(6000, 20000));
                    break;
                case EVENT_SEA_DOG_ROAM:
                    me->GetMotionMaster()->MoveCirclePath(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ(), 1.5f, true, 4);
                    break;
                case EVENT_SEA_DOG_VOMIT:
                    DoCastSelf(SPELL_SICK);
                    _events.ScheduleEvent(EVENT_SEA_DOG_VOMIT, urand(25000, 50000));
                    break;
                default:
                    break;
            }
        }
    }

private:
    EventMap _events;
};

// 44914 - Orc Sea Pup: follows the player and carries the crates (Steel Thunder)
struct npc_silverpine_orc_sea_pup : public VehicleAI
{
    npc_silverpine_orc_sea_pup(Creature* creature) : VehicleAI(creature), _justSummoned(true) { }

    enum
    {
        EVENT_ORC_PUP_JUST_SUMMONED = 1,
        EVENT_ORC_PUP_REMOVE_PROTECTION,
        EVENT_ORC_PUP_TALK,
        EVENT_ORC_PUP_DELIVER_CRATES,

        TALK_ORC_PUP_SUMMONED       = 0,   // 1 to 5: one per crate loaded
        TALK_ORC_PUP_DELIVER_CRATES = 6,
        TALK_ORC_PUP_WORN_OFF       = 7
    };

    void IsSummonedBy(Unit* summoner) OVERRIDE
    {
        me->SetReactState(REACT_PASSIVE);

        Player* player = summoner->ToPlayer();
        if (!player)
            return;

        me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);
        me->GetMotionMaster()->MoveFollow(player, 2.0f, float(M_PI / 2.0f));

        if (player->GetQuestStatus(QUEST_STEEL_THUNDER) != QUEST_STATUS_INCOMPLETE)
            return;

        _events.ScheduleEvent(EVENT_ORC_PUP_JUST_SUMMONED, 1000);
        _events.ScheduleEvent(EVENT_ORC_PUP_REMOVE_PROTECTION, 1500);
        _events.ScheduleEvent(EVENT_ORC_PUP_TALK, 5000);

        // a pup called again carries the crates already collected
        uint32 crates = player->GetReqKillOrCastCurrentCount(QUEST_STEEL_THUNDER, NPC_ORC_CRATE);
        for (uint32 i = 0; i < crates; ++i)
            DoCastSelf(SPELL_SUMMON_ORC_CRATE);
    }

    void PassengerBoarded(Unit* passenger, int8 seatId, bool apply) OVERRIDE
    {
        Creature* crate = passenger->ToCreature();
        if (!crate || crate->GetEntry() != NPC_ORC_CRATE)
            return;

        if (!apply)
            crate->DespawnOrUnsummon(3000);
        else if (!_justSummoned)
            if (Unit* summoner = GetSummonerOf(me))
                Talk(seatId + 1, summoner);
    }

    void SpellHit(Unit* caster, SpellInfo const* spellInfo) OVERRIDE
    {
        // all three are area spells that reach every pup nearby: only the owner's counts
        if (!WasSummonedBy(me, caster))
            return;

        switch (spellInfo->Id)
        {
            case SPELL_PICK_UP_ORC_CRATE:
                DoCastSelf(SPELL_SUMMON_ORC_CRATE);
                if (Player* player = caster->ToPlayer())
                    player->KilledMonsterCredit(NPC_ORC_CRATE);
                break;
            case SPELL_SEA_PUP_TRIGGER:
                Talk(TALK_ORC_PUP_DELIVER_CRATES, caster);
                _events.CancelEvent(EVENT_ORC_PUP_TALK);
                caster->CastSpell((Unit*)NULL, SPELL_DESPAWN_ALL_SUMMONS_STEEL_THUNDER, true);
                break;
            case SPELL_DESPAWN_ALL_SUMMONS_STEEL_THUNDER:
                _events.ScheduleEvent(EVENT_ORC_PUP_DELIVER_CRATES, 1250);
                me->DespawnOrUnsummon(4500);
                break;
            default:
                break;
        }
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_ORC_PUP_JUST_SUMMONED:
                    if (Unit* summoner = GetSummonerOf(me))
                        Talk(TALK_ORC_PUP_SUMMONED, summoner);
                    break;
                case EVENT_ORC_PUP_REMOVE_PROTECTION:
                    _justSummoned = false;
                    break;
                case EVENT_ORC_PUP_TALK:
                    if (Vehicle* vehicle = me->GetVehicleKit())
                        if (vehicle->IsVehicleInUse())
                            if (Unit* summoner = GetSummonerOf(me))
                                Talk(TALK_ORC_PUP_WORN_OFF, summoner);
                    _events.ScheduleEvent(EVENT_ORC_PUP_TALK, urand(30000, 75000));
                    break;
                case EVENT_ORC_PUP_DELIVER_CRATES:
                    if (Vehicle* vehicle = me->GetVehicleKit())
                        vehicle->RemoveAllPassengers();
                    me->GetMotionMaster()->Clear();
                    me->StopMoving();
                    me->SetStandState(UNIT_STAND_STATE_DEAD);
                    break;
                default:
                    break;
            }
        }
    }

private:
    EventMap _events;
    bool _justSummoned;
};

// 44915 - Orc Crate
struct npc_silverpine_orc_crate : public ScriptedAI
{
    npc_silverpine_orc_crate(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(Unit* summoner) OVERRIDE
    {
        if (summoner->GetEntry() != NPC_ORC_SEA_PUP)
            return;

        me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NOT_SELECTABLE);
        me->EnterVehicle(summoner);
    }
};

// 44367 - Forest Ettin
struct npc_silverpine_forest_ettin : public ScriptedAI
{
    npc_silverpine_forest_ettin(Creature* creature) : ScriptedAI(creature), _chickenGUID(0), _playerGUID(0), _grabbing(false) { }

    enum
    {
        EVENT_LOG_SMASH = 1,
        EVENT_BONK,
        EVENT_GRAB_BUSH_CHICKEN,
        EVENT_AFTER_GRABBING_BUSH_CHICKEN,
        EVENT_BUSH_CHICKEN_CHANGE_SEATS,
        EVENT_BUSH_CHICKEN_BLASTS,
        EVENT_RESET
    };

    void Reset() OVERRIDE
    {
        _events.Reset();
        _grabbing = false;
        _chickenGUID = 0;
        _playerGUID = 0;
        me->SetControlled(false, UNIT_STATE_ROOT);
    }

    void SpellHit(Unit* caster, SpellInfo const* spellInfo) OVERRIDE
    {
        if (spellInfo->Id == SPELL_RELEASE_BUSH_CHICKEN)
            _playerGUID = caster->GetGUID();
    }

    void SetGUID(uint64 guid, int32 id) OVERRIDE
    {
        if (id == NPC_MUTANT_BUSH_CHICKEN)
            _chickenGUID = guid;
    }

    void PassengerBoarded(Unit* /*passenger*/, int8 seatId, bool apply) OVERRIDE
    {
        if (!_grabbing || !apply)
            return;

        if (seatId == SEAT_ETTIN_ARM)
            _events.ScheduleEvent(EVENT_AFTER_GRABBING_BUSH_CHICKEN, 2000);
        else if (seatId == SEAT_ETTIN_MOUTH)
            _events.ScheduleEvent(EVENT_BUSH_CHICKEN_BLASTS, 2000);
    }

    void DoAction(int32 action) OVERRIDE
    {
        if (action != ACTION_NOTICE_CHICKEN || me->IsInCombat())
            return;

        if (Creature* chicken = ObjectAccessor::GetCreature(*me, _chickenGUID))
        {
            // stands still (its patrol waits) while it picks the chicken up
            me->SetControlled(true, UNIT_STATE_ROOT);
            me->SetFacingToObject(chicken);
            _events.ScheduleEvent(EVENT_GRAB_BUSH_CHICKEN, 1250);
        }
    }

    void EnterCombat(Unit* /*who*/) OVERRIDE
    {
        me->SetControlled(false, UNIT_STATE_ROOT);
        _events.ScheduleEvent(EVENT_BONK, 2000);
        _events.ScheduleEvent(EVENT_LOG_SMASH, 8000);
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_BONK:
                    if (me->GetVictim())
                        DoCastVictim(SPELL_BONK);
                    _events.ScheduleEvent(EVENT_BONK, urand(9000, 11000));
                    break;
                case EVENT_LOG_SMASH:
                    if (me->GetVictim())
                        DoCastVictim(SPELL_LOG_SMASH);
                    _events.ScheduleEvent(EVENT_LOG_SMASH, urand(15000, 16000));
                    break;
                case EVENT_GRAB_BUSH_CHICKEN:
                    if (Creature* chicken = ObjectAccessor::GetCreature(*me, _chickenGUID))
                    {
                        _grabbing = true;
                        me->CastSpell(chicken, SPELL_RIDE_REVERSE_CAST_ITS_POISONOUS, true);
                        _events.ScheduleEvent(EVENT_RESET, 25000);
                    }
                    else
                        me->SetControlled(false, UNIT_STATE_ROOT);
                    break;
                case EVENT_AFTER_GRABBING_BUSH_CHICKEN:
                    me->SetControlled(false, UNIT_STATE_ROOT);
                    _events.ScheduleEvent(EVENT_BUSH_CHICKEN_CHANGE_SEATS, 2000);
                    break;
                case EVENT_BUSH_CHICKEN_CHANGE_SEATS:
                    if (Creature* chicken = ObjectAccessor::GetCreature(*me, _chickenGUID))
                    {
                        chicken->CastSpell(me, SPELL_ETTIN_MOUTH, true);
                        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGUID))
                            chicken->PlayDirectSound(SOUND_CHICKEN_MOUNT_WOUND, player);
                    }
                    break;
                case EVENT_BUSH_CHICKEN_BLASTS:
                    if (Creature* chicken = ObjectAccessor::GetCreature(*me, _chickenGUID))
                    {
                        chicken->CastSpell(me, SPELL_BUSH_EXPLOSION, true);
                        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGUID))
                            AttackStart(player);
                    }
                    break;
                case EVENT_RESET:
                    if (!me->IsInCombat())
                        Reset();
                    break;
                default:
                    break;
            }
        }

        if (!UpdateVictim())
            return;

        DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
    uint64 _chickenGUID;
    uint64 _playerGUID;
    bool _grabbing;
};

// 44935 - Mutant Bush Chicken
struct npc_silverpine_mutant_bush_chicken : public ScriptedAI
{
    npc_silverpine_mutant_bush_chicken(Creature* creature) : ScriptedAI(creature), _forestEttinGUID(0) { }

    enum { EVENT_MOVE_TO_FOREST_ETTIN = 1 };

    void IsSummonedBy(Unit* summoner) OVERRIDE
    {
        me->SetReactState(REACT_PASSIVE);
        me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_IMMUNE_TO_NPC);

        if (Player* player = summoner->ToPlayer())
            if (player->GetQuestStatus(QUEST_ITS_ONLY_POISONOUS_IF_YOU_INGEST_IT) == QUEST_STATUS_INCOMPLETE)
                me->PlayDirectSound(SOUND_CHICKEN_MOUNT_WOUND, player);
    }

    // the Forest Ettin the cage was opened at
    void SetGUID(uint64 guid, int32 id) OVERRIDE
    {
        if (id != NPC_FOREST_ETTIN)
            return;

        _forestEttinGUID = guid;
        if (Creature* forestEttin = ObjectAccessor::GetCreature(*me, _forestEttinGUID))
            me->SetFacingToObject(forestEttin);
        _events.ScheduleEvent(EVENT_MOVE_TO_FOREST_ETTIN, 1000);
    }

    void MovementInform(uint32 type, uint32 id) OVERRIDE
    {
        if (type != POINT_MOTION_TYPE || id != POINT_NEAR_FOREST_ETTIN)
            return;

        if (Creature* forestEttin = ObjectAccessor::GetCreature(*me, _forestEttinGUID))
            forestEttin->AI()->DoAction(ACTION_NOTICE_CHICKEN);
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        if (TempSummon* summon = me->ToTempSummon())
            if (!summon->GetSummoner())
            {
                me->DespawnOrUnsummon();
                return;
            }

        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
            if (eventId == EVENT_MOVE_TO_FOREST_ETTIN)
                if (Creature* forestEttin = ObjectAccessor::GetCreature(*me, _forestEttinGUID))
                {
                    float x, y, z;
                    forestEttin->GetContactPoint(me, x, y, z, 1.0f);
                    me->GetMotionMaster()->MovePoint(POINT_NEAR_FOREST_ETTIN, x, y, z);
                }
    }

private:
    EventMap _events;
    uint64 _forestEttinGUID;
};

// 83902 - Release Diseased Mutant Bush Chicken (item 60808, Mutant Bush Chicken Cage)
class spell_silverpine_release_diseased_mutant_bush_chicken : public SpellScript
{
    PrepareSpellScript(spell_silverpine_release_diseased_mutant_bush_chicken);

    void HandleHit(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Creature* forestEttin = GetHitCreature();
        if (!caster || !forestEttin || forestEttin->GetEntry() != NPC_FOREST_ETTIN)
            return;

        std::list<Creature*> chickens;
        caster->GetCreatureListWithEntryInGrid(chickens, NPC_MUTANT_BUSH_CHICKEN, 10.0f);
        for (std::list<Creature*>::const_iterator itr = chickens.begin(); itr != chickens.end(); ++itr)
        {
            if (!WasSummonedBy(*itr, caster))
                continue;

            forestEttin->AI()->SetGUID((*itr)->GetGUID(), NPC_MUTANT_BUSH_CHICKEN);
            (*itr)->AI()->SetGUID(forestEttin->GetGUID(), NPC_FOREST_ETTIN);
            break;
        }
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_silverpine_release_diseased_mutant_bush_chicken::HandleHit, EFFECT_1, SPELL_EFFECT_DUMMY);
    }
};

// 83904 - Ride Reverse Cast: the target casts the ride spell (the effect's value) on the caster
class spell_silverpine_ride_reverse_cast : public SpellScript
{
    PrepareSpellScript(spell_silverpine_ride_reverse_cast);

    void HandleScriptEffect(SpellEffIndex /*effIndex*/)
    {
        if (Unit* caster = GetCaster())
            GetHitUnit()->CastSpell(caster, uint32(GetEffectValue()), true);
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_silverpine_ride_reverse_cast::HandleScriptEffect, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

// 83903 - Bush Explosion: the spell's own value is far too high for these creatures;
// the ettin loses 80% of its health instead (TrinityCore's note on the retail behaviour).
class spell_silverpine_bush_explosion : public SpellScript
{
    PrepareSpellScript(spell_silverpine_bush_explosion);

    void HandleDamage(SpellEffIndex /*effIndex*/)
    {
        Unit* target = GetHitUnit();
        if (target->GetEntry() != NPC_FOREST_ETTIN || !GetCaster() || GetCaster()->GetVehicleBase() != target)
        {
            PreventHitDamage();
            return;
        }

        int32 damage = int32(target->GetMaxHealth() * 0.8f);
        if (damage >= int32(target->GetHealth()))
            damage = int32(target->GetHealth()) - 1;
        SetHitDamage(std::max(damage, 0));
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_silverpine_bush_explosion::HandleDamage, EFFECT_0, SPELL_EFFECT_SCHOOL_DAMAGE);
    }
};

// 44941 - Webbed Victim: a sea dog or something hungry comes out of the cocoon
struct npc_silverpine_webbed_victim : public ScriptedAI
{
    npc_silverpine_webbed_victim(Creature* creature) : ScriptedAI(creature) { }

    void Reset() OVERRIDE
    {
        me->SetReactState(REACT_PASSIVE);
    }

    void JustDied(Unit* killer) OVERRIDE
    {
        Player* player = killer ? killer->GetCharmerOrOwnerPlayerOrPlayerItself() : NULL;
        if (player && player->GetQuestStatus(QUEST_LOST_IN_THE_DARKNESS) == QUEST_STATUS_INCOMPLETE)
            player->CastSpell(me, roll_chance_i(50) ? SPELL_FREE_WEBBED_VICTIM : SPELL_FREE_WEBBED_VICTIM_RANDOM, true);
    }
};

// 83919 - Free Webbed Victim: an enemy, or nothing at all
class spell_silverpine_free_webbed_victim_random : public SpellScript
{
    PrepareSpellScript(spell_silverpine_free_webbed_victim_random);

    void HandleHit(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        if (!caster)
            return;

        static uint32 const creatures[4] = { NPC_BLOODFANG_SCAVENGER, NPC_RABID_DOG, NPC_GIANT_RABID_BEAR, 0 };
        if (uint32 entry = creatures[urand(0, 3)])
            if (Creature* enemy = caster->SummonCreature(entry, *GetHitUnit(), TempSummonType::TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 60000))
                enemy->AI()->AttackStart(caster);
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_silverpine_free_webbed_victim_random::HandleHit, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

// 44942 - Orc Sea Dog: freed from a cocoon, follows and fights for the player
struct npc_silverpine_orc_sea_dog : public ScriptedAI
{
    npc_silverpine_orc_sea_dog(Creature* creature) : ScriptedAI(creature) { }

    enum
    {
        EVENT_FREED_ORC_TALK = 1,
        EVENT_SINISTER_STRIKE,
        EVENT_CHECK_SUMMONER
    };

    void IsSummonedBy(Unit* summoner) OVERRIDE
    {
        me->SetReactState(REACT_DEFENSIVE);

        Player* player = summoner->ToPlayer();
        if (!player)
            return;

        player->KilledMonsterCredit(NPC_ORC_SEA_DOG);
        me->GetMotionMaster()->MoveFollow(player, 5.0f, frand(1.57f, 4.71f));
        _events.ScheduleEvent(EVENT_FREED_ORC_TALK, 1500);
        _events.ScheduleEvent(EVENT_CHECK_SUMMONER, 2000);
    }

    // 83935, cast when Lost in the Darkness is handed in: the player's sea dogs leave
    void SpellHit(Unit* caster, SpellInfo const* spellInfo) OVERRIDE
    {
        if (spellInfo->Id == SPELL_DESPAWN_ALL_SUMMONS_LOST_IN_DARKNESS && WasSummonedBy(me, caster))
            me->DespawnOrUnsummon(1000);
    }

    void EnterCombat(Unit* /*who*/) OVERRIDE
    {
        _events.ScheduleEvent(EVENT_SINISTER_STRIKE, urand(2000, 4000));
    }

    void EnterEvadeMode() OVERRIDE
    {
        _events.CancelEvent(EVENT_SINISTER_STRIKE);
        me->DeleteThreatList();
        me->CombatStop(true);
        if (Unit* summoner = GetSummonerOf(me))
            me->GetMotionMaster()->MoveFollow(summoner, 5.0f, frand(1.57f, 4.71f));
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        _events.Update(diff);

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_FREED_ORC_TALK:
                    if (Unit* summoner = GetSummonerOf(me))
                        Talk(0, summoner);
                    break;
                case EVENT_SINISTER_STRIKE:
                    if (me->GetVictim())
                        DoCastVictim(SPELL_SINISTER_STRIKE);
                    _events.ScheduleEvent(EVENT_SINISTER_STRIKE, urand(6000, 8000));
                    break;
                case EVENT_CHECK_SUMMONER:
                {
                    Unit* summoner = GetSummonerOf(me);
                    if (!summoner || !summoner->IsAlive() || !summoner->IsInWorld() || !me->IsWithinDistInMap(summoner, 100.0f))
                    {
                        me->DespawnOrUnsummon();
                        return;
                    }
                    // helps whoever the player is fighting
                    if (!me->GetVictim())
                        if (Unit* victim = summoner->GetVictim())
                            if (me->IsValidAttackTarget(victim))
                                AttackStart(victim);
                    _events.ScheduleEvent(EVENT_CHECK_SUMMONER, 2000);
                    break;
                }
                default:
                    break;
            }
        }

        if (!UpdateVictim())
            return;

        DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};
} // namespace

/*######
## AddSC
######*/

void AddSC_silverpine_forest()
{
    new npc_deathstalker_erland();
    RegisterCreatureAI(npc_silverpine_grand_executor_mortuus);
    RegisterAuraScript(spell_silverpine_raise_forsaken_83173);
    RegisterCreatureAI(npc_silverpine_fallen_human);
    RegisterCreatureAI(npc_silverpine_worgen_sentry);
    RegisterSpellScript(spell_silverpine_forsaken_trooper_masterscript_high_command);

    // Forsaken Rear Guard, North Tide's Beachhead, the Skittering Dark
    new at_silverpine_forsaken_rear_guard();
    RegisterCreatureAI(npc_silverpine_salty_rocka);
    RegisterCreatureAI(npc_silverpine_apothecary_wormcrud);
    RegisterCreatureAI(npc_silverpine_admiral_hatchet);
    RegisterCreatureAI(npc_silverpine_drunken_orc_sea_dog);
    RegisterCreatureAI(npc_silverpine_orc_sea_pup);
    RegisterCreatureAI(npc_silverpine_orc_crate);
    RegisterCreatureAI(npc_silverpine_forest_ettin);
    RegisterCreatureAI(npc_silverpine_mutant_bush_chicken);
    RegisterSpellScript(spell_silverpine_release_diseased_mutant_bush_chicken);
    RegisterSpellScript(spell_silverpine_ride_reverse_cast);
    RegisterSpellScript(spell_silverpine_bush_explosion);
    RegisterCreatureAI(npc_silverpine_webbed_victim);
    RegisterSpellScript(spell_silverpine_free_webbed_victim_random);
    RegisterCreatureAI(npc_silverpine_orc_sea_dog);
}
