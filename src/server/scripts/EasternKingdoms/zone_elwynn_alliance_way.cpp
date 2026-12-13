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
 * (src/server/scripts/EasternKingdoms/zone_elwynn_forest.cpp, GPL v2 or later).
 * Mechanical API changes by skyfire_port_plan/tools/loa2sf.ps1, the rest by hand.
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
#include "../AI/SmartScripts/SmartAI.h"
#include "../Pandaria/pandaria_loa_compat.h"

// MoP's Alliance intro "The Alliance Way" (King Varian summons Aysa Cloudsinger and Jojo Ironbrow), Hogger's minions and
// "Extinguishing Hope", from LoA-Pandaria-Playerbots' zone_elwynn_forest.cpp. Varian's escort (npc_varian_wrynn_alliance_way_quest)
// is already in zone_eastern_kingdoms_ported.cpp and the rest of that file in zone_elwynn_forest.cpp, so they are left out.
namespace elwynn_alliance_way
{

enum ElwynnForest
{
    SPELL_FIRE_EXTINGUISHER_AURA            = 80209,

    /// Infantries vs. Wolfs
    // Texts
    INFANTRY_HELP_YELL                      = 0,
    INFANTRY_COMBAT_YELL                    = 1,
    // Creatures
    NPC_BLACKROCK_BATTLE_WORG               = 49871,
    NPC_STORMWIND_INFANTRY                  = 49869,
    // Spells
    WORG_GROWL                              = 2649,
    // Misc
    WORG_FIGHTING_FACTION                   = 232,
    WORG_FACTION_RESTORE                    = 32,
    AI_HEALTH_MIN                           = 85,
    INFANTRY_YELL_CHANCE                    = 10,

    /// Brother Paxton
    // Spells
    SPELL_FORTITUDE                         = 13864,
    SPELL_PENANCE                           = 66097,
    SPELL_FLASH_HEAL                        = 38588,
    SPELL_RENEW                             = 8362,
    SPELL_REVIVE                            = 93799,
    // Texts
    BROTHER_PAXTON_TEXT                     = 0,
    BROTHER_PAXTON_TEXT_PLAYER              = 1,
    // Events
    BROTHER_PAXTON_HEAL_EVENT_01            = 0,
    BROTHER_PAXTON_HEAL_EVENT_02            = 1,
    BROTHER_PAXTON_HEAL_EVENT_03            = 2,
    BROTHER_PAXTON_HEAL_EVENT_04            = 3,
    HEAL_EVENT_01_STEP_01                   = 1,
    HEAL_EVENT_01_STEP_02                   = 2,
    HEAL_EVENT_01_STEP_03                   = 3,
    HEAL_EVENT_01_STEP_04                   = 4,
    HEAL_EVENT_02_STEP_01                   = 5,
    HEAL_EVENT_02_STEP_02                   = 6,
    HEAL_EVENT_02_STEP_03                   = 7,
    HEAL_EVENT_02_STEP_04                   = 8,
    HEAL_EVENT_03_STEP_01                   = 9,
    HEAL_EVENT_03_STEP_02                   = 10,
    HEAL_EVENT_03_STEP_03                   = 11,
    HEAL_EVENT_03_STEP_04                   = 12,
    HEAL_EVENT_04_STEP_01                   = 13,
    HEAL_EVENT_04_STEP_02                   = 14,
    HEAL_EVENT_04_STEP_03                   = 15,
    HEAL_EVENT_04_STEP_04                   = 16,
    HEAL_EVENT_RESET                        = 17,

    /// Blackrock Spy
    // Texts
    TEXT_BLACKROCK_SPY_COMBAT               = 0,

    /// Blackrock Invader
    // Texts
    TEXT_BLACKROCK_INVADER_COMBAT           = 0,

    /// Goblin Assassin
    // Texts
    ASSASSIN_SAY_COMBAT                     = 0,

    /// Hogger + End Event
    // Texts
    SAY_AGGRO                               = 0,
    SAY_HELP                                = 1,
    SAY_GRR                                 = 2,
    SAY_NO                                  = 3,
    SAY_EATING                              = 4,
    SAY_STUNNED                             = 5,
    SAY_NO_HURT                             = 6,
    // Spells
    SPELL_TELEPORT_VISUAL_ONLY              = 64446,
    SPELL_VICIOUS_SLICE                     = 87337,
    SPELL_EATING                            = 87351,
    SPELL_UPSET_STOMACH                     = 87352,
    SPELL_SUMMON_MINIONS                    = 87366,
    SPELL_BLOODY_STRIKE                     = 87359,
    // Creatures
    NPC_HOGGER                              = 448,
    NPC_DUMAS                               = 46940,
    NPC_ANDROMATH                           = 46941,
    NPC_JONATHAN                            = 46942,
    NPC_RAGAMUFFIN                          = 46943,
    NPC_TRIGGER_MEAT                        = 45979,
    // Phases
    PHASE_EATING                            = 1,
    PHASE_EATING_ENDED                      = 2,
    PHASE_FINAL                             = 3,
    // Events
    EVENT_CAST_VICIOUS_SLICE                = 1,
    EVENT_HALF_HP_ONCE                      = 2,
    EVENT_CAST_BLOODY_STRIKE                = 3,
    EVENT_BACK_TO_FIGHT                     = 4,
    EVENT_SUMMON_GUARDS                     = 5,
    EVENT_SUMMON_KIDS                       = 6,
    EVENT_SAY_GRR                           = 7,
    EVENT_SAY_NO                            = 8,
    // Hogger Minion Spells
    SPELL_ADVENTURERS_RUSH                  = 87402,

    /// Alliance Way
    // Texts
    SAY_INTRO                               = 0,
    SAY_SPECIAL_1                           = 1,
    SAY_SPECIAL_2                           = 2,
    SAY_SPECIAL_3                           = 3,
    SAY_SPECIAL_4                           = 4,
    SAY_SPECIAL_5                           = 5,
    SAY_SPECIAL_6                           = 6,
    SAY_SPECIAL_7                           = 7,
    SAY_SPECIAL_8                           = 8,
    SAY_SPECIAL_9                           = 9,
    SAY_SPECIAL_10                          = 10,
    SAY_SPECIAL_11                          = 11,
    SAY_SPECIAL_12                          = 12,
    SAY_SPECIAL_13                          = 13,
    SAY_SPECIAL_14                          = 14,
    SAY_SPECIAL_15                          = 15,
    SAY_SPECIAL_16                          = 16,
    SAY_SPECIAL_17                          = 17,
    SAY_SPECIAL_18                          = 18,
    SAY_SPECIAL_19                          = 19,
    // Quests
    QUEST_ALLIANCE_WAY                      = 30988,
    QUEST_AN_OLD_PIT_FIGHTER                = 30989,
    // Creatures
    NPC_KING_VARIAN_WRYNN                   = 29611,
    NPC_VARIAN_WRYNN_ALLIANCE_WAY           = 61796,
    NPC_AYISA_ALLIANCE_WAY                  = 61792,
    NPC_JO_JO_ALLIANCE_WAY                  = 61793,
    NPC_WALK_WITH_VARIAN_CREDIT             = 61798,
    NPC_FIGHT_WITH_VARIAN_CREDIT            = 61824,
    // Spells
    SPELL_SUMMON_VARIAN                     = 120352,
    SPELL_SUMMON_AYSA_AND_JOJO              = 120344,
    SPELL_SPYING                            = 92857,
    SPELL_SNEAKING                          = 93046,
    SPELL_SPYGLASS                          = 80676,
    SPELL_VARIAN_GET_PUNCHED_SCENE          = 120568, // SPELL_EFFECT_186 not implemented in core
    // Actions
    ACTION_AN_OLD_PIT_FIGHTER               = 1
};

const Position AysaJojoStandPos[2]
{
    { -8331.30f, 290.36f, 156.83f, 5.99f }, // Ayisa
    { -8313.47f, 277.04f, 156.83f, 2.26f },
};

const Position VarianPath[9]
{
    { -8363.68f, 241.96f, 155.31f, 1.50f },
    { -8358.11f, 258.80f, 155.34f, 1.25f },
    { -8343.70f, 269.41f, 155.34f, 0.63f },
    { -8325.33f, 246.29f, 155.34f, 5.39f },
    { -8277.68f, 283.86f, 155.34f, 0.67f },
    { -8315.63f, 331.37f, 155.34f, 2.25f },
    { -8339.31f, 312.58f, 155.34f, 3.76f },
    { -8334.64f, 307.08f, 157.34f, 5.34f },
    { -8323.51f, 293.86f, 156.83f, 5.34f },
};

const Position VarianHomePath[3]
{
    { -8338.44f, 274.53f, 157.34f, 3.78f },
    { -8362.87f, 254.89f, 155.34f, 3.78f },
    { -8363.05f, 232.23f, 157.07f, 2.23f },
};


class npc_king_varian_wrynn : public CreatureScript
{
    public:
        npc_king_varian_wrynn() : CreatureScript("npc_king_varian_wrynn") { }

        bool OnQuestAccept(Player* player, Creature* creature, Quest const* quest) override
        {
            if (quest->GetQuestId() == QUEST_ALLIANCE_WAY)
                player->CastSpell(creature, SPELL_SUMMON_VARIAN, true);

            return false;
        }

        struct npc_king_varian_wrynnAI : public SmartAI
        {
            npc_king_varian_wrynnAI(Creature* creature) : SmartAI(creature) { }

            void EnterCombat(Unit* who) override
            {
                SmartAI::EnterCombat(who);
            }

            void UpdateAI(uint32 diff) override
            {
                SmartAI::UpdateAI(diff);
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return new npc_king_varian_wrynnAI(creature);
        }
};

class npc_ayisa_jojo_alliance_way_quest : public CreatureScript
{
    public:
        npc_ayisa_jojo_alliance_way_quest() : CreatureScript("npc_ayisa_jojo_alliance_way_quest") { }

        struct npc_ayisa_jojo_alliance_way_questAI : public ScriptedAI
        {
            npc_ayisa_jojo_alliance_way_questAI(Creature* creature) : ScriptedAI(creature) { }

            uint64 summonerGUID;
            uint32 delay;
            uint8 point;
            bool follow;

            void IsSummonedBy(Unit* summoner) override
            {
                point = 0;
                summonerGUID = summoner->GetGUID();
                me->SetPhaseMask(2, true);
                me->DespawnOrUnsummon(2 * MINUTE * IN_MILLISECONDS + 30 * IN_MILLISECONDS);
                follow = true;

                if (summoner->ToPlayer() && summoner->ToPlayer()->GetQuestStatus(QUEST_ALLIANCE_WAY) == QUEST_STATUS_REWARDED)
                {
                    DoAction(ACTION_AN_OLD_PIT_FIGHTER);
                    follow = false;
                    return;
                }

                if (me->GetEntry() == NPC_AYISA_ALLIANCE_WAY)
                {
                    delay = 0;
                    me->m_Events.Schedule(delay += 300, 1, [this]()
                    {
                        follow = false;
                    });
                    
                    me->m_Events.Schedule(delay += 6000, 2, [this]()
                    {
                        Talk(SAY_INTRO);
                    });

                    me->m_Events.Schedule(delay += 46000, 3, [this]()
                    {
                        Talk(SAY_SPECIAL_1);
                    });

                    me->m_Events.Schedule(delay += 51000, 4, [this]()
                    {
                        Talk(SAY_SPECIAL_2);
                    });
                }
                
                if (me->GetEntry() == NPC_JO_JO_ALLIANCE_WAY)
                {
                    delay = 0;
                    me->m_Events.Schedule(delay += 600, 1, [this]()
                    {
                        follow = false;
                    });
                }
            }

            void DoAction(int32 actionId) override
            {
                if (actionId == ACTION_AN_OLD_PIT_FIGHTER)
                {
                    delay = 0;
                    me->m_Events.Schedule(delay += 11000, 19, [this]()
                    {
                        Movement::MoveSplineInit init(me);
                        point = me->GetEntry() == NPC_AYISA_ALLIANCE_WAY ? 0 : 1;
                        init.MoveTo(AysaJojoStandPos[point].GetPositionX(), AysaJojoStandPos[point].GetPositionY(), AysaJojoStandPos[point].GetPositionZ());

                        init.Launch();

                        me->m_Events.Schedule(delay += 19000, 21, [this]()
                        {
                            if (me->GetEntry() == NPC_AYISA_ALLIANCE_WAY)
                                if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                                    Talk(SAY_SPECIAL_3, owner);
                        });

                        me->m_Events.Schedule(delay += 10800, 22, [this]()
                        {
                            follow = true;
                        });

                        delay = 0;
                        me->m_Events.Schedule(delay += me->GetSplineDuration(), 20, [this]()
                        {
                            me->SetFacingTo(AysaJojoStandPos[point].GetOrientation());
                        });
                    });
                }
            }

            void UpdateAI(uint32 diff) override
            {
                if (follow)
                    if (Unit* owner = ObjectAccessor::GetUnit(*me, summonerGUID))
                        me->GetMotionMaster()->MoveFollow(owner, 2.5f, me->GetAngle(owner));
            }
        };

        CreatureAI* GetAI(Creature* creature) const override
        {
            return new npc_ayisa_jojo_alliance_way_questAI(creature);
        }
};

class spell_summ_varian_alliance_way : public SpellScript
{
    PrepareSpellScript(spell_summ_varian_alliance_way);

    void HandleAfterCast()
    {
        if (Player* pCaster = GetCaster()->ToPlayer())
        {
            // #516: 120352 effect 1 (SPELL_EFFECT_FORCE_PLAYER_INTERACTION, trigger 120344) already makes the player
            // cast Summon Aysa (+ 120345 Summon Jojo); casting it again here summoned a second Aysa and Jojo.
            // LoA-Playerbots moves the player to a custom phase here (its PhaseMgr resets plain masks on zone updates);
            // this core has no PhaseMgr and our Varian escort (zone_eastern_kingdoms_ported.cpp) uses phase masks, so
            // this keeps LoA's SetPhaseMask(3).
            pCaster->SetPhaseMask(3, true);
        }
    }

    void Register() override
    {
        AfterCast += SpellCastFn(spell_summ_varian_alliance_way::HandleAfterCast);
    }
};

struct npc_minion_of_hogger : public ScriptedAI
{
    npc_minion_of_hogger(Creature* creature) : ScriptedAI(creature) { }

    void JustDied(Unit* /*killer*/) override
    {
        DoCastAOE(ElwynnForest::SPELL_ADVENTURERS_RUSH);
    }

    void IsSummonedBy(Unit* summoner) override
    {
        if (summoner->GetVictim())
            me->AI()->AttackStart(summoner->GetVictim());
    }
};

class quest_extinguishing_hope : public LoaQuestScript
{
public:
    quest_extinguishing_hope() : LoaQuestScript("quest_extinguishing_hope", { 26391 }) { }

    void OnStatusChange(Player* player, Quest const* /*quest*/, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
    {
        if (newStatus == QUEST_STATUS_INCOMPLETE)
            player->CastSpell(player, SPELL_FIRE_EXTINGUISHER_AURA, true);
        else if (newStatus == QUEST_STATUS_REWARDED || newStatus == QUEST_STATUS_NONE)
            player->RemoveAurasDueToSpell(SPELL_FIRE_EXTINGUISHER_AURA);
    }
};

}

void AddSC_elwynn_alliance_way()
{
    using namespace elwynn_alliance_way;
    new npc_king_varian_wrynn();
    new npc_ayisa_jojo_alliance_way_quest();
    new spell_script<spell_summ_varian_alliance_way>("spell_summ_varian_alliance_way");
    new creature_script<npc_minion_of_hogger>("npc_minion_of_hogger");
    new quest_extinguishing_hope();
}
