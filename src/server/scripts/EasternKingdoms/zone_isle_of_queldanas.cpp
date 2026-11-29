/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

/* ScriptData
SDName: Isle_of_Queldanas
SD%Complete: 100
SDComment: Quest support: 11524, 11525, 11532, 11533, 11542, 11543, 11541
SDCategory: Isle Of Quel'Danas
EndScriptData */

/* ContentData
npc_converted_sentry
npc_greengill_slave
EndContentData */

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "Player.h"
#include "ObjectAccessor.h"
#include "ScriptedGossip.h"
#include "Pet.h"
#include "SpellInfo.h"

/*######
## npc_converted_sentry
######*/
enum ConvertedSentry
{
    SAY_CONVERTED           = 0,

    SPELL_CONVERT_CREDIT    = 45009
};

class npc_converted_sentry : public CreatureScript
{
public:
    npc_converted_sentry() : CreatureScript("npc_converted_sentry") { }

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_converted_sentryAI(creature);
    }

    struct npc_converted_sentryAI : public ScriptedAI
    {
        npc_converted_sentryAI(Creature* creature) : ScriptedAI(creature)
        {
            Credit = false;
            Timer = 0;
        }

        void Reset() OVERRIDE
        {
            Credit = false;
            Timer = 2500;
        }

        void MoveInLineOfSight(Unit* /*who*/) OVERRIDE { }

        void EnterCombat(Unit* /*who*/) OVERRIDE { }

        void UpdateAI(uint32 diff) OVERRIDE
        {
            if (!Credit)
            {
                if (Timer <= diff)
                {
                    Talk(SAY_CONVERTED);

                    DoCast(me, SPELL_CONVERT_CREDIT);
                    if (me->IsPet())
                        me->ToPet()->SetDuration(7500);
                    Credit = true;
                } else Timer -= diff;
            }
        }

    private:
        bool Credit;
        uint32 Timer;
    };
};

/*######
## npc_greengill_slave
######*/

#define ENRAGE  45111
#define ORB     45109
#define QUESTG  11541
#define DM      25060

class npc_greengill_slave : public CreatureScript
{
public:
    npc_greengill_slave() : CreatureScript("npc_greengill_slave") { }

    CreatureAI* GetAI(Creature* creature) const OVERRIDE
    {
        return new npc_greengill_slaveAI(creature);
    }

    struct npc_greengill_slaveAI : public ScriptedAI
    {
        npc_greengill_slaveAI(Creature* creature) : ScriptedAI(creature) { }

        void EnterCombat(Unit* /*who*/) OVERRIDE { }

        void SpellHit(Unit* caster, SpellInfo const* spellInfo) OVERRIDE
        {
            Player* player = caster->ToPlayer();
            if (!player)
                return;

            if (spellInfo->Id == ORB && !me->HasAura(ENRAGE))
            {
                if (player->GetQuestStatus(QUESTG) == QUEST_STATUS_INCOMPLETE)
                    DoCast(player, 45110, true);

                DoCast(me, ENRAGE);

                if (Creature* Myrmidon = me->FindNearestCreature(DM, 70))
                {
                    me->AddThreat(Myrmidon, 100000.0f);
                    AttackStart(Myrmidon);
                }
            }
        }

        void UpdateAI(uint32 /*diff*/) OVERRIDE
        {
            DoMeleeAttackIfReady();
        }
    };
};

/*######
## npc_thalorien_dawnseeker (the remains, 37552), quests 24535 / 24563 "Thalorien Dawnseeker"
## Ported from TrinityCore 3.3.5 zone_isle_of_queldanas.cpp (GPL v2).
######*/

enum ThalorienDawnseeker
{
    SAY_THALORIEN_1             = 0,
    SAY_THALORIEN_2             = 1,
    SAY_THALORIEN_3             = 2,
    SAY_THALORIEN_4             = 3,
    SAY_THALORIEN_5             = 4,
    SAY_THALORIEN_6             = 5,
    SAY_THALORIEN_7             = 6,
    SAY_THALORIEN_8             = 7,
    SAY_THALORIEN_9             = 8,
    SAY_THALORIEN_10            = 9,

    SAY_MORLEN_1                = 0,
    SAY_MORLEN_2                = 1,
    SAY_MORLEN_3                = 2,
    SAY_MORLEN_4                = 3,
    SAY_MORLEN_5                = 4,

    SUMMON_SUNWELL_DEFENDER     = 1,
    SUMMON_SCOURGE_ZOMBIE       = 2,
    SUMMON_GHOUL_INVADER        = 3,
    SUMMON_CRYPT_RAIDER         = 4,

    EVENT_INTRO_0               = 1,
    EVENT_INTRO_1,
    EVENT_INTRO_2,
    EVENT_INTRO_3,
    EVENT_SALUTE,
    EVENT_DEFENDERS_RUN,
    EVENT_DEFENDERS_RUN_2,
    EVENT_THALORIEN_GO,
    EVENT_INTRO_4,
    EVENT_SUMMON_MORLEN,
    EVENT_INTRO_5,
    EVENT_MORLEN_1,
    EVENT_SPAWN_WAVE_1,
    EVENT_SPAWN_WAVE_2,
    EVENT_SPAWN_WAVE_3,
    EVENT_WAVE_ATTACK,
    EVENT_MORLEN_2,
    EVENT_MORLEN_ATTACK,
    EVENT_OUTRO_1,
    EVENT_OUTRO_2,
    EVENT_OUTRO_3,
    EVENT_OUTRO_4,
    EVENT_KNEEL,

    MENU_EXAMINE_REMAINS        = 10908,

    NPC_THALORIEN_DAWNSEEKER    = 37205,
    NPC_SUNWELL_DEFENDER        = 37211,
    NPC_MORLEN_GOLDGRIP         = 37542,
    NPC_SCOURGE_ZOMBIE          = 37538,
    NPC_GHOUL_INVADER           = 37539,
    NPC_CRYPT_RAIDER            = 37541,

    SPELL_BLOOD_PRESENCE        = 50689,
    SPELL_THALORIEN_KILL_CREDIT = 70265,
    SPELL_POLYMORPH_VISUAL      = 27123
};

uint8 const defenders = 10;
float const defendersOrientation = 5.67232f;
Position const defendersRun[] =
{
    { 11934.78f, -7064.424f, 33.38046f, 0.0f },
    { 11927.9f,  -7061.303f, 32.00986f, 0.0f },
    { 11927.81f, -7067.289f, 31.81058f, 0.0f },
    { 11927.89f, -7058.299f, 32.13486f, 0.0f },
    { 11927.9f,  -7061.303f, 32.00986f, 0.0f },

    { 11934.78f, -7064.424f, 33.38046f, 0.0f },
    { 11920.69f, -7061.134f, 30.40684f, 0.0f },
    { 11920.56f, -7067.133f, 30.41605f, 0.0f },
    { 11920.76f, -7058.135f, 30.61656f, 0.0f },
    { 11920.5f,  -7070.132f, 30.40836f, 0.0f }
};

Position const thalorienSummon = { 11795.32f, -7070.476f, 26.27511f, 5.67232f  };
Position const thalorienFight  = { 11788.46f, -7063.375f, 25.79677f, 3.054326f };
Position const morlenSummon    = { 11766.46f, -7050.078f, 26.19846f, 5.637414f };

struct npc_thalorien_dawnseeker : public ScriptedAI
{
    npc_thalorien_dawnseeker(Creature* creature) : ScriptedAI(creature), _summons(me), _playerGUID(0), _thalorienGUID(0), _morlenGUID(0) { }

    void sGossipSelect(Player* player, uint32 menuId, uint32 /*gossipListId*/) OVERRIDE
    {
        if (menuId != MENU_EXAMINE_REMAINS)
            return;

        player->CLOSE_GOSSIP_MENU();
        if (_thalorienGUID)
            return;

        me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
        _playerGUID = player->GetGUID();

        if (Creature* thalorien = me->SummonCreature(NPC_THALORIEN_DAWNSEEKER, thalorienSummon, TempSummonType::TEMPSUMMON_CORPSE_DESPAWN))
            _thalorienGUID = thalorien->GetGUID();
        me->SummonCreatureGroup(SUMMON_SUNWELL_DEFENDER);

        _events.ScheduleEvent(EVENT_INTRO_0, 3000);
    }

    void Reset() OVERRIDE
    {
        me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
        _summons.DespawnAll();
        _playerGUID = 0;
        _morlenGUID = 0;
        _thalorienGUID = 0;
        _events.Reset();
    }

    void ThalorienTalk(uint8 id)
    {
        if (Creature* thalorien = ObjectAccessor::GetCreature(*me, _thalorienGUID))
            thalorien->AI()->Talk(id);
    }

    void MorlenTalk(uint8 id)
    {
        if (Creature* morlen = ObjectAccessor::GetCreature(*me, _morlenGUID))
            morlen->AI()->Talk(id);
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        _events.Update(diff);

        // Thalorien died: the event is over, the remains can be examined again
        if (_thalorienGUID && !ObjectAccessor::GetCreature(*me, _thalorienGUID))
        {
            Reset();
            return;
        }

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_INTRO_0:
                    ThalorienTalk(SAY_THALORIEN_1);
                    _events.ScheduleEvent(EVENT_INTRO_1, 5000);
                    break;
                case EVENT_INTRO_1:
                    ThalorienTalk(SAY_THALORIEN_2);
                    _events.ScheduleEvent(EVENT_INTRO_2, 6000);
                    break;
                case EVENT_INTRO_2:
                    ThalorienTalk(SAY_THALORIEN_3);
                    _events.ScheduleEvent(EVENT_INTRO_3, 7000);
                    break;
                case EVENT_INTRO_3:
                    ThalorienTalk(SAY_THALORIEN_4);
                    _events.ScheduleEvent(EVENT_SALUTE, 4000);
                    break;
                case EVENT_SALUTE:
                    for (SummonList::iterator itr = _summons.begin(); itr != _summons.end(); ++itr)
                        if (Creature* creature = ObjectAccessor::GetCreature(*me, *itr))
                            creature->HandleEmoteCommand(EMOTE_ONESHOT_SALUTE);
                    _events.ScheduleEvent(EVENT_DEFENDERS_RUN, 3000);
                    break;
                case EVENT_DEFENDERS_RUN:
                {
                    _events.ScheduleEvent(EVENT_DEFENDERS_RUN_2, 3000);
                    _events.ScheduleEvent(EVENT_THALORIEN_GO, 2000);

                    uint8 defendersCount = 0;
                    for (SummonList::iterator itr = _summons.begin(); itr != _summons.end(); ++itr)
                    {
                        Creature* creature = ObjectAccessor::GetCreature(*me, *itr);
                        if (!creature || creature->GetEntry() != NPC_SUNWELL_DEFENDER)
                            continue;

                        ++defendersCount;
                        if (defendersCount <= 5)
                            creature->SetFacingTo(defendersOrientation);
                        else if (defendersCount - 1 < defenders)
                            creature->GetMotionMaster()->MovePoint(0, defendersRun[defendersCount - 1]);
                    }
                    break;
                }
                case EVENT_DEFENDERS_RUN_2:
                {
                    uint8 defendersCount = 0;
                    for (SummonList::iterator itr = _summons.begin(); itr != _summons.end(); ++itr)
                    {
                        Creature* creature = ObjectAccessor::GetCreature(*me, *itr);
                        if (!creature || creature->GetEntry() != NPC_SUNWELL_DEFENDER)
                            continue;

                        ++defendersCount;
                        if (defendersCount < defenders)
                            creature->GetMotionMaster()->MovePoint(0, defendersRun[defendersCount]);
                    }
                    break;
                }
                case EVENT_THALORIEN_GO:
                    if (Creature* thalorien = ObjectAccessor::GetCreature(*me, _thalorienGUID))
                    {
                        thalorien->SetWalk(true);
                        thalorien->GetMotionMaster()->MovePoint(0, thalorienFight);
                        thalorien->SetUInt32Value(UNIT_FIELD_NPC_EMOTESTATE, EMOTE_STATE_READY2H);
                        thalorien->SetHomePosition(thalorienFight);
                    }
                    _events.ScheduleEvent(EVENT_INTRO_4, 4000);
                    break;
                case EVENT_INTRO_4:
                    ThalorienTalk(SAY_THALORIEN_5);
                    _events.ScheduleEvent(EVENT_SUMMON_MORLEN, 6000);
                    _events.ScheduleEvent(EVENT_INTRO_5, 9000);
                    break;
                case EVENT_INTRO_5:
                    ThalorienTalk(SAY_THALORIEN_6);
                    _events.ScheduleEvent(EVENT_MORLEN_1, 6000);
                    break;
                case EVENT_SUMMON_MORLEN:
                    if (Creature* morlen = me->SummonCreature(NPC_MORLEN_GOLDGRIP, morlenSummon, TempSummonType::TEMPSUMMON_CORPSE_DESPAWN))
                    {
                        _morlenGUID = morlen->GetGUID();
                        morlen->CastSpell(morlen, SPELL_BLOOD_PRESENCE, false);
                    }
                    break;
                case EVENT_MORLEN_1:
                    MorlenTalk(SAY_MORLEN_1);
                    _events.ScheduleEvent(EVENT_SPAWN_WAVE_1, 7000);
                    break;
                case EVENT_SPAWN_WAVE_1:
                    MorlenTalk(SAY_MORLEN_2);
                    me->SummonCreatureGroup(SUMMON_SCOURGE_ZOMBIE);
                    _events.ScheduleEvent(EVENT_WAVE_ATTACK, 3000);
                    break;
                case EVENT_SPAWN_WAVE_2:
                    MorlenTalk(SAY_MORLEN_3);
                    me->SummonCreatureGroup(SUMMON_GHOUL_INVADER);
                    _events.ScheduleEvent(EVENT_WAVE_ATTACK, 3000);
                    break;
                case EVENT_SPAWN_WAVE_3:
                    MorlenTalk(SAY_MORLEN_4);
                    me->SummonCreatureGroup(SUMMON_CRYPT_RAIDER);
                    _events.ScheduleEvent(EVENT_WAVE_ATTACK, 3000);
                    break;
                case EVENT_WAVE_ATTACK:
                    for (SummonList::iterator itr = _summons.begin(); itr != _summons.end(); ++itr)
                    {
                        Creature* creature = ObjectAccessor::GetCreature(*me, *itr);
                        if (!creature || creature->GetEntry() == NPC_THALORIEN_DAWNSEEKER || creature->GetEntry() == NPC_MORLEN_GOLDGRIP
                            || creature->GetEntry() == NPC_SUNWELL_DEFENDER)
                            continue;

                        creature->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_IMMUNE_TO_NPC);
                        if (Creature* thalorien = ObjectAccessor::GetCreature(*me, _thalorienGUID))
                            creature->AI()->AttackStart(thalorien);
                    }
                    break;
                case EVENT_MORLEN_2:
                    MorlenTalk(SAY_MORLEN_5);
                    _events.ScheduleEvent(EVENT_MORLEN_ATTACK, 1000);
                    break;
                case EVENT_MORLEN_ATTACK:
                    if (Creature* morlen = ObjectAccessor::GetCreature(*me, _morlenGUID))
                    {
                        morlen->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_IMMUNE_TO_NPC);
                        if (Creature* thalorien = ObjectAccessor::GetCreature(*me, _thalorienGUID))
                            morlen->AI()->AttackStart(thalorien);
                    }
                    break;
                case EVENT_OUTRO_1:
                    if (Creature* thalorien = ObjectAccessor::GetCreature(*me, _thalorienGUID))
                        if (Player* player = ObjectAccessor::GetPlayer(*me, _playerGUID))
                            thalorien->CastSpell(player, SPELL_THALORIEN_KILL_CREDIT, false);
                    ThalorienTalk(SAY_THALORIEN_7);
                    _events.ScheduleEvent(EVENT_OUTRO_2, 5000);
                    break;
                case EVENT_OUTRO_2:
                    ThalorienTalk(SAY_THALORIEN_8);
                    _events.ScheduleEvent(EVENT_OUTRO_3, 7000);
                    break;
                case EVENT_OUTRO_3:
                    if (Creature* thalorien = ObjectAccessor::GetCreature(*me, _thalorienGUID))
                        thalorien->CastSpell(thalorien, SPELL_POLYMORPH_VISUAL, false);
                    ThalorienTalk(SAY_THALORIEN_9);
                    _events.ScheduleEvent(EVENT_OUTRO_4, 5000);
                    break;
                case EVENT_OUTRO_4:
                    ThalorienTalk(SAY_THALORIEN_10);
                    _events.ScheduleEvent(EVENT_KNEEL, 6000);
                    break;
                case EVENT_KNEEL:
                    if (Creature* thalorien = ObjectAccessor::GetCreature(*me, _thalorienGUID))
                    {
                        thalorien->SetStandState(UNIT_STAND_STATE_KNEEL);
                        thalorien->DespawnOrUnsummon(5000);
                    }
                    break;
                default:
                    break;
            }
        }
    }

    void JustSummoned(Creature* summon) OVERRIDE
    {
        _summons.Summon(summon);
    }

    void SummonedCreatureDespawn(Creature* summon) OVERRIDE
    {
        _summons.Despawn(summon);

        // The defenders have left by now: Thalorien, Morlen and the wave are what is counted
        uint32 left = 0;
        for (SummonList::iterator itr = _summons.begin(); itr != _summons.end(); ++itr)
            if (Creature* creature = ObjectAccessor::GetCreature(*me, *itr))
                if (creature->GetEntry() != NPC_SUNWELL_DEFENDER)
                    ++left;

        if (left == 2)
        {
            if (summon->GetEntry() == NPC_SCOURGE_ZOMBIE)
                _events.ScheduleEvent(EVENT_SPAWN_WAVE_2, 1000);
            else if (summon->GetEntry() == NPC_GHOUL_INVADER)
                _events.ScheduleEvent(EVENT_SPAWN_WAVE_3, 1000);
            else if (summon->GetEntry() == NPC_CRYPT_RAIDER)
                _events.ScheduleEvent(EVENT_MORLEN_2, 1000);
        }
        else if (left == 1 && summon->GetEntry() == NPC_MORLEN_GOLDGRIP)
            _events.ScheduleEvent(EVENT_OUTRO_1, 2000);
    }

private:
    EventMap _events;
    SummonList _summons;
    uint64 _playerGUID;
    uint64 _thalorienGUID;
    uint64 _morlenGUID;
};

void AddSC_isle_of_queldanas()
{
    RegisterCreatureAI(npc_thalorien_dawnseeker);
    new npc_converted_sentry();
    new npc_greengill_slave();
}
