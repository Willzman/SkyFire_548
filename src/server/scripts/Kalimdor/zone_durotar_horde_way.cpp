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
 * (src/server/scripts/Kalimdor/zone_durotar.cpp, GPL v2 or later).
 * Mechanical API changes by skyfire_port_plan/tools/loa2sf.ps1, the rest by hand.
 */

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
#include "CreatureTextMgr.h"

// MoP's Horde intro "The Horde Way" (Garrosh and Ji Firepaw in Orgrimmar, the trial at the Ring of Valor) and five Durotar
// quest spells, from LoA-Pandaria-Playerbots' zone_durotar.cpp. The rest of that file (the lazy peons, the jailor and the
// Spitescale scouts, Voodoo, Thonk's spyglass, Garrosh in Grommash Hold, the watershed patrol) we already have in
// zone_durotar.cpp and zone_kalimdor_ported.cpp, so it is left out; this namespace keeps the file's enums apart from theirs.
namespace durotar_horde_way
{

/*######
## Quest 25134: Lazy Peons
## npc_lazy_peon
######*/

enum eYells
{
    SAY_SPELL_HIT,

    SAY_INTRO = 0,
    SAY_SPECIAL_1,
    SAY_SPECIAL_2,
    SAY_SPECIAL_3,
    SAY_SPECIAL_4,
    SAY_SPECIAL_5,
    SAY_SPECIAL_6,
    SAY_SPECIAL_7,
    SAY_SPECIAL_8,
    SAY_SPECIAL_9,
    SAY_SPECIAL_10,
    SAY_SPECIAL_11,
    SAY_SPECIAL_12,
    SAY_SPECIAL_13,
    SAY_SPECIAL_14,
    SAY_SPECIAL_15,
    SAY_SPECIAL_16,
    SAY_SPECIAL_17,
    SAY_SPECIAL_18,
    SAY_SPECIAL_19,
    SAY_SPECIAL_20,
    SAY_SPECIAL_21,
    SAY_SPECIAL_22,
};

enum eSpells
{
    SPELL_BUFF_SLEEP                 = 17743,
    SPELL_AWAKEN_PEON                = 19938,
    SPELL_SUMMON_GARROSH_JI          = 121139,
    SPELL_SUMMON_JI                  = 120749,
                                     
    // Garrosh Abilities             
    SPELL_BERSERK_CHARGE             = 84742,
    SPELL_WHIRLWIND                  = 84724,
    SPELL_SHOCKWAVE                  = 84715,

    // Quest: Gift of Hellscream 
    // So, will use 6td phase for player and 2 for creatures because i didn`t find phase aura.
    SPELL_TELEPORT_OUT_BLACKOUT      = 121123,
    SPELL_RING_OF_VALOR_IN_THE_ARENA = 132633,
    SPELL_VISUAL_TELEPORT            = 132629, // for creatures
};

enum eEvents
{
    EVENT_CHARGE_B  = 1,
    EVENT_WHIRLWIND = 2,
    EVENT_SHOCKWAVE = 3,
};

enum eQuests
{
    QUEST_LAZY_PEONS                   = 25134,
    QUEST_THE_HORDE_WAY                = 31013,
    QUEST_GIFT_OF_HELLSCREAM           = 31014,
    QUEST_LOST_IN_THE_FLOODS           = 25187,
    QUEST_WATERSHED_PATROL             = 25188,
    QUEST_LOST_BUT_NOT_FORGOTTEN       = 25193, // trigger kc3
    QUEST_SPIRIT_BE_PRAISED            = 25189, // trigger kc1
    QUEST_RAGGARANS_FURY               = 25192, // trigger kc2
    QUEST_THATS_THE_END_OF_THIS_RAPTOR = 25195, // trigger kc4
};

enum eGameObjects
{
    GO_LUMBERPILE = 175784,
};

enum eCreatures
{
    NPC_GARROSH_HORDE_WAY        = 62087, // should be summoned to trigged (DEST_NEARBY_ENTRY) cuz used by same spell in prev quest
    NPC_JI_FIREPAWN_HORDE_WAY    = 62081, // Same like Garrosh
    NPC_GARROSH_HORDE_WAY_CREDIT = 62089,

    /*Lost in the Floods*/
    NPC_LOST_IN_THE_FLOOD_KC1    = 39357,
    NPC_LOST_IN_THE_FLOOD_KC2    = 39358,
    NPC_LOST_IN_THE_FLOOD_KC3    = 39359,
    NPC_LOST_IN_THE_FLOOD_KC4    = 39360,

    /*Watershed Patrol*/
    NPC_WATERSHED_PATROL_KC1     = 39331,
    NPC_WATERSHED_PATROL_KC2     = 39332,
    NPC_WATERSHED_PATROL_KC3     = 39333,
    NPC_WATERSHED_PATROL_KC4     = 39334,

    /*Gift of Hellscream*/
    NPC_ARENA_CREDIT             = 62209,
    NPC_GADOON                   = 62100,
    NPC_FROZENGORE               = 62097,
    NPC_OGGAX                    = 62102,
};

enum eActions
{
    ACTION_GIFT_OF_HELLSCREAM,
    ACTION_CREAURE_SLAIN,
    ACTION_INIT_TRIAL,
    ACTION_TRIAL_WON,       // #510: Garrosh -> Ji, the third challenger fell
};

const Position GarroshHordeWayPath[6]
{
    { 1658.80f, -4348.18f, 26.35f, 3.61f },
    { 1662.11f, -4342.89f, 26.36f, 1.28f },
    { 1659.93f, -4337.30f, 26.45f, 1.19f },
    { 1646.26f, -4359.82f, 26.76f, 3.29f },
    { 1633.08f, -4362.12f, 26.77f, 3.52f },
    { 1624.11f, -4366.82f, 24.61f, 3.54f },
};

const Position TrialSpawnPoints[3]
{
    { 2001.87f, -4730.90f, 86.77f, 6.03f},
    { 1999.71f, -4739.68f, 86.77f, 6.23f },
    { 2000.45f, -4747.63f, 86.77f, 6.28f },
};

const Position GarroshArenaPos  = { 2030.34f, -4713.97f, 95.93f, 4.75f };
const Position RingOfValor      = { 2031.56f, -4753.59f, 86.77f, 1.56f };
const Position LeaveRingOfValor = { 2125.208f, -4731.869f, 50.304f, 2.581132f };

const std::map<uint32, uint32> trialMatchType =
{
    { NPC_GADOON,     0 },
    { NPC_FROZENGORE, 1 },
    { NPC_OGGAX,      2 },
};

const std::map<uint32, uint32> watershedMatchType =
{
    { QUEST_SPIRIT_BE_PRAISED,            NPC_WATERSHED_PATROL_KC1 },
    { QUEST_RAGGARANS_FURY,               NPC_WATERSHED_PATROL_KC2 },
    { QUEST_LOST_BUT_NOT_FORGOTTEN,       NPC_WATERSHED_PATROL_KC3 },
    { QUEST_THATS_THE_END_OF_THIS_RAPTOR, NPC_WATERSHED_PATROL_KC4 },
};


// Garrosh Hellscream warchief 39605

// Garrosh Horde Way 62087
class npc_garrosh_horde_way_quest : public CreatureScript
{
    public:
        npc_garrosh_horde_way_quest() : CreatureScript("npc_garrosh_horde_way_quest") { }

        struct npc_garrosh_horde_way_questAI : public ScriptedAI
        {
            npc_garrosh_horde_way_questAI(Creature* creature) : ScriptedAI(creature) { }

            uint64 summonerGUID;
            uint32 delay, slainCount;
            std::vector<uint64> challengerGUIDs;
            bool trialRunning = false;      // #510: Ring of Valor trial in progress (player alive and on this map)
            uint32 trialCheckTimer = 1000;

            // #510: the arena Ji 62081 that AreaTrigger_at_ring_of_valor_entrance summoned for this Garrosh's player.
            Creature* FindOwnerJi()
            {
                std::list<Creature*> jiList;
                me->GetCreatureListWithEntryInGrid(jiList, NPC_JI_FIREPAWN_HORDE_WAY, 100.0f);
                for (Creature* ji : jiList)
                    if (ji->IsAlive() && ji->IsSummon() && ji->ToTempSummon()->GetSummonerGUID() == summonerGUID)
                        return ji;
                return nullptr;
            }

            // #510: the player died or left the Ring of Valor before the three challengers fell ("Victory, or death!").
            // Nothing ended the trial: Garrosh, Ji and the challengers (all TempSummonType::TEMPSUMMON_MANUAL_DESPAWN) stayed on map 1043,
            // the player kept the arena aura 132633 (effect 2 = aura 314 PREVENT_RESURRECTION) and phase 6, and the
            // area trigger refuses a phase-6 player, so the quest could not be retried. End it so the player can.
            void FailTrial()
            {
                trialRunning = false;
                me->m_Events.KillAllEvents(false);

                for (auto&& itr : challengerGUIDs)
                    if (Creature* challenger = ObjectAccessor::GetCreature(*me, itr))
                        challenger->DespawnOrUnsummon();
                challengerGUIDs.clear();

                if (Creature* ji = FindOwnerJi())
                    ji->DespawnOrUnsummon();

                // Map-local lookup only (a player who left map 1043 is updated by another map thread; the zone change
                // there recomputes his phase).
                if (Player* owner = ObjectAccessor::GetPlayer(*me, summonerGUID))
                {
                    owner->RemoveAurasDueToSpell(SPELL_RING_OF_VALOR_IN_THE_ARENA);
                    if (owner->GetPhaseMask() == 6)
                        owner->SetPhaseMask(PHASEMASK_NORMAL, true);
                }

                me->DespawnOrUnsummon();
            }

            void UpdateAI(uint32 diff) override
            {
                if (trialRunning)
                {
                    if (trialCheckTimer <= diff)
                    {
                        trialCheckTimer = 1000;
                        Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID);
                        if (!owner || !owner->IsAlive())
                        {
                            FailTrial();
                            return;
                        }
                    }
                    else
                        trialCheckTimer -= diff;
                }

                ScriptedAI::UpdateAI(diff);
            }

            void IsSummonedBy(Unit* summoner) override
            {
                summonerGUID = summoner->GetGUID();
                challengerGUIDs.clear();

                if (summoner->ToPlayer() && summoner->ToPlayer()->GetQuestStatus(QUEST_THE_HORDE_WAY) == QUEST_STATUS_REWARDED)
                {
                    slainCount = 0;
                    DoAction(ACTION_GIFT_OF_HELLSCREAM);
                    return;
                }
                me->SetWalk(true);
                delay = 0;
                me->SetPhaseMask(2, true);
                // #541: 120753 effect 0 is TARGET_DEST_NEARBY_ENTRY with range 0 and no target conditions (none in LoA), so the summon point is whatever object the nearby search returns. In waves 6 and 7 Garrosh
                // needed ~74 s to reach the first waypoint (11 yd from the throne) and his intro was never heard, while
                // the rest of the walk ran in normal time - and Ji's 45-s "Yes, warchief." (an answer to "Do you
                // understand this, pandaren?", Wowpedia "The Horde Way") came before the walk had even started. Start
                // the walk on the hall floor next to the first waypoint instead of wherever the search put him.
                me->NearTeleportTo(GarroshHordeWayPath[1].GetPositionX(), GarroshHordeWayPath[1].GetPositionY(), GarroshHordeWayPath[1].GetPositionZ(), GarroshHordeWayPath[1].GetOrientation());
                me->SetFacingToObject(summoner);
                // #516: said after spell_summ_garrosh_horde_way's AfterCast has put the player into phase 3.
                me->m_Events.Schedule(1000, [this]() { Talk(SAY_INTRO); });
                me->m_Events.Schedule(3000, [this]() { me->GetMotionMaster()->MovePoint(0, GarroshHordeWayPath[0]); });
            }

            void DoAction(int32 actionId) override
            {
                switch (actionId)
                {
                    case ACTION_GIFT_OF_HELLSCREAM:
                        me->SetPhaseMask(2, true);
                        delay = 0;
                        trialRunning = true;

                        me->m_Events.Schedule(delay += 1000, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_17);
                        });

                        me->m_Events.Schedule(delay += 10000, 2, [this]()
                        {
                            if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                                owner->CastSpell(owner, SPELL_RING_OF_VALOR_IN_THE_ARENA, true);

                            Talk(SAY_SPECIAL_18);

                            for (auto&& itr : trialMatchType)
                                if (Creature* challenger = me->SummonCreature(itr.first, TrialSpawnPoints[itr.second], TempSummonType::TEMPSUMMON_MANUAL_DESPAWN))
                                    challengerGUIDs.push_back(challenger->GetGUID());
                        });

                        // #510: Ji's yell when the challengers come out (Wowpedia "Hellscream's Gift": "Ji Firepaw yells:
                        // What is that thing?" between "...prepare to fight." and "This is my gift to you"; BroadcastText
                        // 61608 = creature_text 62081 group 3, added by 2026_10_06_63_world_hellscreams_gift_ji_yell.sql).
                        me->m_Events.Schedule(delay + 4000, 2, [this]()
                        {
                            if (Creature* ji = FindOwnerJi())
                                ji->AI()->Talk(SAY_SPECIAL_3);
                        });

                        me->m_Events.Schedule(delay += 11000, 3, [this]()
                        {
                            Talk(SAY_SPECIAL_19);
                        });

                        me->m_Events.Schedule(delay += 7000, 4, [this]()
                        {
                            Talk(SAY_SPECIAL_20);
                        });

                        me->m_Events.Schedule(delay += 11000, 5, [this]()
                        {
                            Talk(SAY_SPECIAL_21);

                            // #510: Ji fights at the player's back (Wowpedia "Hellscream's Gift", fetched 2026-10-05: "Well
                            // fought. I don't think I could have survived that battle without you at my back." = creature_text
                            // 62081 group 2). The challengers open on him, so a level-10 pandaren is not killed by three elites
                            // at once (t445 H4 wave 9: dead 7 s after the release, before the first swing).
                            Creature* ji = FindOwnerJi();
                            for (auto&& itr : challengerGUIDs)
                                if (Creature* challenger = ObjectAccessor::GetCreature(*me, itr))
                                {
                                    if (ji)
                                        challenger->AI()->SetGUID(ji->GetGUID());
                                    challenger->AI()->DoAction(ACTION_INIT_TRIAL);
                                }

                            if (ji)
                                ji->AI()->DoAction(ACTION_INIT_TRIAL);
                        });

                        me->m_Events.Schedule(delay += 4500, 6, [this]()
                        {
                            Talk(SAY_SPECIAL_22);
                        });
                        break;
                    case ACTION_CREAURE_SLAIN:
                        if (++slainCount >= 3)
                        {
                            trialRunning = false;

                            // #510: Ji's "Well fought." (Wowpedia "Hellscream's Gift", said after the monsters are
                            // defeated). It cannot come from Ji's EnterEvadeMode: the last challenger's death ends Ji's
                            // only combat reference (Unit::CombatStop -> CombatManager::EndAllPvECombat), Ji leaves combat,
                            // and CreatureAI::UpdateVictim returns at its !IsInCombat() check (CreatureAI.cpp:472) before
                            // SelectVictim could call EnterEvadeMode - so in wave 12 Ji never spoke (t445 H4 chat=0).
                            if (Creature* ji = FindOwnerJi())
                                ji->AI()->DoAction(ACTION_TRIAL_WON);

                            delay = 0;
                            me->m_Events.Schedule(delay += 6000, 7, [this]()
                            {
                                if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                                    owner->CastSpell(owner, SPELL_TELEPORT_OUT_BLACKOUT, true);

                                // #510: the arena Ji (summoned by the owner through AreaTrigger_at_ring_of_valor_entrance,
                                // TempSummonType::TEMPSUMMON_MANUAL_DESPAWN) leaves with the trial instead of staying on map 1043 forever.
                                if (Creature* ji = FindOwnerJi())
                                    ji->DespawnOrUnsummon();

                                me->DespawnOrUnsummon();
                            });
                        }
                        break;
                }
            }

            void MovementInform(uint32 type, uint32 pointId) override
            {
                if (type != POINT_MOTION_TYPE)
                    return;

                switch (pointId)
                {
                    case 0:
                        Talk(SAY_SPECIAL_1);
                        me->m_Events.Schedule(delay += 8000, 1, [this]()
                        {
                            if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                                me->SetFacingTo(me->GetAngle(owner));

                            Talk(SAY_SPECIAL_2);
                        });

                        me->m_Events.Schedule(delay += 6000, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_3);
                            me->GetMotionMaster()->MovePoint(1, GarroshHordeWayPath[1]);
                        });

                        me->m_Events.Schedule(delay += 3000, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_4);
                            me->GetMotionMaster()->MovePoint(2, GarroshHordeWayPath[2]);
                        });
                        break;
                    case 2:
                        delay = 0;
                        me->m_Events.Schedule(delay += 4500, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_5);
                            me->GetMotionMaster()->MovePoint(3, GarroshHordeWayPath[0]);
                        });
                        break;
                    case 3:
                        me->SetFacingTo(3.59f);
                        Talk(SAY_SPECIAL_6);

                        delay = 0;
                        me->m_Events.Schedule(delay += 9000, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_7);
                        });

                        me->m_Events.Schedule(delay += 6500, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_8);
                        });

                        me->m_Events.Schedule(delay += 4000, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_9);
                            me->GetMotionMaster()->MovePoint(4, GarroshHordeWayPath[3]);
                        });
                        break;
                    case 4:
                        Talk(SAY_SPECIAL_10);

                        delay = 0;
                        me->m_Events.Schedule(delay += 5000, 1, [this]()
                        {
                            if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                                me->SetFacingTo(me->GetAngle(owner));

                            Talk(SAY_SPECIAL_11);
                        });

                        me->m_Events.Schedule(delay += 3000, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_12);
                        });

                        me->m_Events.Schedule(delay += 13500, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_13);
                            me->GetMotionMaster()->MovePoint(5, GarroshHordeWayPath[4]);
                        });
                        break;
                    case 5:
                        me->SetFacingTo(Position::NormalizeOrientation(me->GetOrientation() + M_PI));

                        delay = 0;
                        me->m_Events.Schedule(delay += 6500, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_14);
                        });

                        me->m_Events.Schedule(delay += 6500, 1, [this]()
                        {
                            me->SetFacingTo(Position::NormalizeOrientation(me->GetOrientation() + M_PI));
                            Talk(SAY_SPECIAL_15);
                        });

                        me->m_Events.Schedule(delay += 5500, 1, [this]()
                        {
                            Talk(SAY_SPECIAL_16);

                            if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                                owner->RemoveAurasDueToSpell(SPELL_SUMMON_JI);

                            me->GetMotionMaster()->MovePoint(6, GarroshHordeWayPath[5]);
                        });
                        break;
                    case 6:
                        me->DespawnOrUnsummon();
                        break;
                }
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return new npc_garrosh_horde_way_questAI(creature);
        }
};

// Ji Firepawn Horde Way 62081
class npc_ji_firepaw_horde_way_quest : public CreatureScript
{
    public:
        npc_ji_firepaw_horde_way_quest() : CreatureScript("npc_ji_firepaw_horde_way_quest") { }

        struct npc_ji_firepaw_horde_way_questAI : public ScriptedAI
        {
            npc_ji_firepaw_horde_way_questAI(Creature* creature) : ScriptedAI(creature) { }

            uint64 summonerGUID;
            uint32 delay;
            bool allowFollow;
            bool inTrial = false;           // #510: fighting the Ring of Valor challengers next to the player

            // #510: the nearest released challenger of this player's trial (summoned by the Garrosh this player summoned).
            Creature* SelectChallenger()
            {
                std::list<Creature*> challengers;
                for (uint32 entry : { NPC_GADOON, NPC_FROZENGORE, NPC_OGGAX })
                    me->GetCreatureListWithEntryInGridAppend(challengers, entry, 100.0f);

                Creature* nearest = nullptr;
                for (Creature* challenger : challengers)
                {
                    if (!challenger->IsAlive() || !challenger->IsSummon() || challenger->HasFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_PACIFIED))
                        continue;

                    Unit* garrosh = challenger->ToTempSummon()->GetSummoner();
                    if (!garrosh || !garrosh->IsSummon() || garrosh->ToTempSummon()->GetSummonerGUID() != summonerGUID)
                        continue;

                    if (!nearest || me->GetExactDist2d(challenger) < me->GetExactDist2d(nearest))
                        nearest = challenger;
                }
                return nearest;
            }

            void IsSummonedBy(Unit* summoner) override
            {
                summonerGUID = summoner->GetGUID();
                me->SetPhaseMask(2, true);
                allowFollow = true;

                if (summoner->ToPlayer() && summoner->ToPlayer()->GetQuestStatus(QUEST_THE_HORDE_WAY) == QUEST_STATUS_REWARDED)
                {
                    allowFollow = false;
                    DoAction(ACTION_GIFT_OF_HELLSCREAM);
                    return;
                }

                me->DespawnOrUnsummon(1 * MINUTE * IN_MILLISECONDS + 50 * IN_MILLISECONDS);
                delay = 0;
                me->m_Events.Schedule(delay += 45000, 1, [this]()
                {
                    Talk(SAY_INTRO);
                });

                me->m_Events.Schedule(delay += 50000, 1, [this]()
                {
                    Talk(SAY_SPECIAL_1);
                });
            }

            void EnterEvadeMode() override 
            {
                // #510: a challenger fell and the next one is not on Ji's threat list yet - go on with the trial.
                if (inTrial)
                {
                    if (Creature* challenger = SelectChallenger())
                    {
                        AttackStart(challenger);
                        return;
                    }
                    inTrial = false;
                }

                me->HandleEmoteStateCommand(EMOTE_STATE_NONE);
                Talk(SAY_SPECIAL_2);
                me->DespawnOrUnsummon(6 * IN_MILLISECONDS);
            }

            void DoAction(int32 actionId) override
            {
                if (actionId == ACTION_GIFT_OF_HELLSCREAM)
                {
                    me->SetPhaseMask(2, true);
                    me->HandleEmoteStateCommand(EMOTE_STATE_READY_UNARMED);
                }
                else if (actionId == ACTION_INIT_TRIAL)
                {
                    // #510: faction 35 cannot attack the faction-16 challengers; fight under the player's faction.
                    if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                        me->setFaction(owner->getFaction());
                    me->SetReactState(REACT_AGGRESSIVE);
                    inTrial = true;
                }
                else if (actionId == ACTION_TRIAL_WON)
                {
                    // #510: the third challenger fell (npc_garrosh_horde_way_quest, ACTION_CREAURE_SLAIN). Garrosh
                    // despawns Ji with the teleport out 6 s later.
                    inTrial = false;
                    me->AttackStop();
                    me->SetReactState(REACT_PASSIVE);
                    me->HandleEmoteStateCommand(EMOTE_STATE_NONE);
                    if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                        me->SetFacingToObject(owner);
                    Talk(SAY_SPECIAL_2);
                }
            }

            void UpdateAI(uint32 diff) override
            {
                if (allowFollow)
                {
                    if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                        me->GetMotionMaster()->MoveFollow(owner, 2.5f, me->GetAngle(owner));
                    return;
                }

                if (!inTrial)
                    return;

                if (!UpdateVictim())
                {
                    // The challengers are unpacified 2 s after the release (npc_trial_challengers).
                    if (Creature* challenger = SelectChallenger())
                        AttackStart(challenger);
                    return;
                }

                DoMeleeAttackIfReady();
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return new npc_ji_firepaw_horde_way_questAI(creature);
        }
};

// Trial Challengers 62100, 62097, 62102
struct npc_trial_challengers : public ScriptedAI
{
    npc_trial_challengers(Creature* creature) : ScriptedAI(creature) { }

    uint64 ownerGUID;
    uint64 jiGUID;  // #510: the player's Ji, who takes the challengers' first rush
    uint32 delay;
    float x, y;

    void SetGUID(uint64 guid, int32 /*id*/) override
    {
        jiGUID = guid;
    }

    void IsSummonedBy(Unit* summoner) override
    {
        ownerGUID = summoner->GetGUID();
        x = 0.0f; y = 0.0f;
        me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_PACIFIED | UNIT_FLAG_IMMUNE_TO_PC);
        delay = 0;
    }

    // Idk how it should work? 8.4m HP...
    void DamageTaken(Unit* attacker, uint32& damage) override
    {
        // #510: Ji is level 90; his swings only wear the challengers down (10% each), the pandaren's blows finish them.
        if (attacker && attacker->GetTypeId() == TypeID::TYPEID_UNIT && attacker->GetEntry() == NPC_JI_FIREPAWN_HORDE_WAY)
        {
            damage = std::min(damage, me->CountPctFromMaxHealth(10));
            return;
        }

        damage *= 10000;
    }

    void DoAction(int32 actionId) override
    {
        if (actionId == ACTION_INIT_TRIAL)
        {
            if (Unit* owner = ObjectAccessor::GetUnit(*me, ownerGUID))
            {
                GetPositionWithDistInOrientation(owner, 25.0f, owner->GetOrientation(), x, y);
                DoCast(me, SPELL_VISUAL_TELEPORT);
                me->NearTeleportTo(x + frand(-10.0f, 10.0f), y, 86.77f, owner->GetOrientation());

                me->m_Events.Schedule(delay += 2000, 1, [this]()
                {
                    me->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_PACIFIED | UNIT_FLAG_IMMUNE_TO_PC);

                    // #510: open on Ji (see npc_garrosh_horde_way_quest, event 5).
                    if (Creature* ji = ObjectAccessor::GetCreature(*me, jiGUID))
                        if (ji->IsAlive())
                        {
                            me->AddThreat(ji, 100.0f);
                            AttackStart(ji);
                        }
                });
            }
        }
    }

    void JustDied(Unit* /*killer*/) override
    {
        if (Creature* owner = ObjectAccessor::GetCreature(*me, ownerGUID))
            owner->AI()->DoAction(ACTION_CREAURE_SLAIN);

    }
};

// Watershed Patrol 3193, 39325, 39326, 39324

const Position questPos[6] =
{
    // Jailor 1
   { -1158.725464f, -5520.14746f, 12.086f, 0.0f },
   { -1153.468384f, -5519.44726f, 11.987f, 0.0f },
   // Jailor 2
   { -1137.682007f, -5428.35058f, 13.705f, 0.0f },
   { -1136.194702f, -5417.04003f, 13.269f, 0.0f },
   // Scout 1
   { -1150.157837f, -5526.10009f, 8.1050f, 0.0f },
   // Scout 2
   { -1142.019531f, -5415.30566f, 10.597f, 0.0f },
};

enum ProvingPit
{
    DATA_START_EVENT = 1,
    DATA_END_EVENT   = 1,

    NPC_JAILOR       = 39062,
    NPC_SCOUT        = 38142,
};



enum VoodooSpells
{
    SPELL_BREW      = 16712, // Special Brew
    SPELL_GHOSTLY   = 16713, // Ghostly
    SPELL_HEX1      = 16707, // Hex
    SPELL_HEX2      = 16708, // Hex
    SPELL_HEX3      = 16709, // Hex
    SPELL_GROW      = 16711, // Grow
    SPELL_LAUNCH    = 16716, // Launch (Whee!)
};

// 17009

// Summon Garrosh horde way 120753
class spell_summ_garrosh_horde_way : public SpellScript
{
    PrepareSpellScript(spell_summ_garrosh_horde_way);

    void HandleAfterCast()
    {
        if (Player* pCaster = GetCaster()->ToPlayer())
        {
            // #516: 120753 effect 1 (SPELL_EFFECT_FORCE_PLAYER_INTERACTION, trigger 120749) already makes the player
            // cast Summon Ji; casting it again here summoned a second Ji (every Ji line was said twice).
            pCaster->SetPhaseMask(3, true);
        }
    }

    void Register() override
    {
        AfterCast += SpellCastFn(spell_summ_garrosh_horde_way::HandleAfterCast);
    }
};

// Summon Ji horde way 120749
class spell_summ_ji_horde_way : public AuraScript
{
    PrepareAuraScript(spell_summ_ji_horde_way);

    void Remove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (Player* pCaster = GetCaster()->ToPlayer())
        {
            pCaster->KilledMonsterCredit(NPC_GARROSH_HORDE_WAY_CREDIT);
            
            uint32 delay = 0;
            pCaster->m_Events.Schedule(delay += 3500, 1, [pCaster]()
            {
                pCaster->SetPhaseMask(1, true);
            });
        }
    }

    void Register() override
    {
        OnEffectRemove += AuraEffectRemoveFn(spell_summ_ji_horde_way::Remove, EFFECT_1, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Place Territorial Fetish 72070
class spell_place_territorial_fetish : public SpellScript
{
    PrepareSpellScript(spell_place_territorial_fetish);

    SpellCastResult CheckCondition()
    {
        if (Player* player = GetCaster()->ToPlayer())
        {
            if (Creature* creature = player->FindNearestCreature(38560, 50.0f))
            {
                if (creature->HasAura(72072))
                    return SpellCastResult::SPELL_FAILED_BAD_TARGETS;
            }
            else
                return SpellCastResult::SPELL_FAILED_BAD_TARGETS;
        }

        return SpellCastResult::SPELL_CAST_OK;
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_place_territorial_fetish::CheckCondition);
    }
};

enum ThonksSpyglassSpells
{
    SPELL_TELESCOPE_1        = 73741,
    SPELL_TELESCOPE_2        = 73763,
    SPELL_TELESCOPE_3        = 73764,
    SPELL_TELESCOPE_4        = 73765,

    OBJECTIVE_RAGGARAN       = 256157,
    OBJECTIVE_FLOODED_HUT    = 256158,
    OBJECTIVE_MISHA          = 256159,
    OBJECTIVE_ZEN_TAJI       = 256160,
};

// Thonk's Spyglass 73817

// Shrink 72249
class spell_shrink : public SpellScript
{
    PrepareSpellScript(spell_shrink);

    void FilterTargets(std::list<WorldObject*>& targets)
    {
        targets.remove_if([=](WorldObject* obj) { return obj->GetEntry() != 38300 && obj->GetEntry() != 38301; });
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_shrink::FilterTargets, EFFECT_ALL, TARGET_UNIT_SRC_AREA_ENTRY);
    }
};

// Teleport Out Blackout 121123
class spell_teleport_out_blackout : public AuraScript
{
    PrepareAuraScript(spell_teleport_out_blackout);

    void OnApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (Player* owner = GetOwner()->ToPlayer())
            owner->KilledMonsterCredit(NPC_ARENA_CREDIT);
    }

    void OnRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (Player* owner = GetOwner()->ToPlayer())
        {
            // #510: the trial is over. Drop the arena fight aura (infinite duration, PREVENT_RESURRECTION) the way the
            // Brawler's Guild does at the end of a fight (brawlers_guild.cpp:521), and the trial phase 6 set by
            // AreaTrigger_at_ring_of_valor_entrance - otherwise Garrosh 39605 (the quest ender) and every phase-1 NPC
            // stay invisible until relog. The Alliance twin (npc_varian_wrynn_alliance_way_quest) also resets phase 1.
            owner->RemoveAurasDueToSpell(SPELL_RING_OF_VALOR_IN_THE_ARENA);
            owner->SetPhaseMask(PHASEMASK_NORMAL, true);
            owner->TeleportTo(1, LeaveRingOfValor.GetPositionX(), LeaveRingOfValor.GetPositionY(), LeaveRingOfValor.GetPositionZ(), LeaveRingOfValor.GetOrientation(), TELE_TO_NOT_UNSUMMON_PET);
        }
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(spell_teleport_out_blackout::OnApply, EFFECT_1, SPELL_AURA_SCREEN_EFFECT, AURA_EFFECT_HANDLE_REAL);
        OnEffectRemove += AuraEffectRemoveFn(spell_teleport_out_blackout::OnRemove, EFFECT_1, SPELL_AURA_SCREEN_EFFECT, AURA_EFFECT_HANDLE_REAL);
    }
};

// Areatrigger 8730
class AreaTrigger_at_ring_of_valor_entrance : public AreaTriggerScript
{
    public:
        AreaTrigger_at_ring_of_valor_entrance() : AreaTriggerScript("AreaTrigger_at_ring_of_valor_entrance") { }

        bool OnTrigger(Player* player, AreaTriggerEntry const* trigger) override
        {
            if (player->GetQuestStatus(QUEST_GIFT_OF_HELLSCREAM) == QUEST_STATUS_INCOMPLETE && player->GetPhaseMask() != 6)
            {
                player->SetPhaseMask(6, true);

                player->SummonCreature(NPC_GARROSH_HORDE_WAY, GarroshArenaPos, TempSummonType::TEMPSUMMON_MANUAL_DESPAWN);
                player->SummonCreature(NPC_JI_FIREPAWN_HORDE_WAY, RingOfValor.GetPositionX() + frand(-5.0f, 5.0f), RingOfValor.GetPositionY() + frand(-2.0f, 4.0f), RingOfValor.GetPositionZ(), RingOfValor.GetOrientation(), TempSummonType::TEMPSUMMON_MANUAL_DESPAWN);
                return true;
            }
            return false;
    }
};
}

void AddSC_durotar_horde_way()
{
    using namespace durotar_horde_way;
    new npc_garrosh_horde_way_quest();
    new npc_ji_firepaw_horde_way_quest();
    new creature_script<npc_trial_challengers>("npc_trial_challengers");
    new spell_script<spell_summ_garrosh_horde_way>("spell_summ_garrosh_horde_way");
    new aura_script<spell_summ_ji_horde_way>("spell_summ_ji_horde_way");
    new spell_script<spell_place_territorial_fetish>("spell_place_territorial_fetish");
    new spell_script<spell_shrink>("spell_shrink");
    new aura_script<spell_teleport_out_blackout>("spell_teleport_out_blackout");
    new AreaTrigger_at_ring_of_valor_entrance();
}
