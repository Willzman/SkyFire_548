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
 * (src/server/scripts/World/npcs_special.cpp, GPL v2 or later).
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
#include "TaskScheduler.h"
#include <queue>

// Toys and companions from LoA-Pandaria-Playerbots' World/npcs_special.cpp (GPL v2) that nothing here scripted: the Sky
// Lantern, the Anatomical Dummy's lines, the Vision of the Naaru with its kneeling draenei, the Sword Dancers' show, the
// Mini Mana Bomb (Toys/npc_toy.cpp), the Haunted Memento's Scourge Haunt, the Ethereal Soul-Trader and the Pandaren firework launcher.
namespace toys_and_companions
{
enum SkyLatern
{
    SPELL_KITE_STRING = 149049,
};

// Sky Latern 73809
struct npc_sky_lantern : public ScriptedAI
{
    npc_sky_lantern(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(Unit* summoner) override
    {
        if (summoner->GetTypeId() == TypeID::TYPEID_PLAYER)
        {
            me->IsInEvadeMode();
            DoCast(summoner, SPELL_KITE_STRING);
            me->ClearUnitState(UNIT_STATE_CASTING); // dirty hack
            me->GetMotionMaster()->MoveFollow(summoner, PET_FOLLOW_DIST, PET_FOLLOW_ANGLE);
        }
    }

    void EnterEvadeMode() override { }
    bool CanAIAttack(Unit const* /*who*/) const override { return false; }
    void AttackStart(Unit* /*who*/) override { }
    void EnterCombat(Unit* /*who*/) override { }
    void UpdateAI(uint32 /*diff*/) override { }
};

struct npc_anatomical_dummy : public ScriptedAI
{
    npc_anatomical_dummy(Creature* creature) : ScriptedAI(creature) { }

    void EnterCombat(Unit* /*who*/) override
    {
        talk_timer = 5000;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!talk_timer)
            return;

        talk_timer -= diff;
        if (talk_timer <= 0)
        {
            if (!me->IsInCombat())
            {
                talk_timer = 0;
                return;
            }
            talk_timer = urand(20000, 40000);
            Talk(0);
        }
    }

private:
    int32 talk_timer = 0;
};

enum naaruArrivedsMisc
{
    SPELL_ARRIVA_OF_THE_NAARU      = 91752,
    SPELL_SUMMON_VISION_OF_NAARU   = 94443,
    SPELL_VISION_OF_NAARU_COSMETIC = 94444,
    NPC_VISION_OF_THE_NAARU        = 51190,
    NPC_VERY_TINY_DRANEI           = 51191,
};

struct npc_vision_of_the_naaru : public ScriptedAI
{
    npc_vision_of_the_naaru(Creature* creature) : ScriptedAI(creature) { }

    float angleFacing, x, y;
    std::vector<uint64> tinyDraneiGUIDs;

    void IsSummonedBy(Unit* summoner) override
    {
        // shoul`ve size more than default
        me->SetObjectScale(2.0f);
        x = 0.0f; y = 0.0f;
        angleFacing = Position::NormalizeOrientation(me->GetOrientation() + M_PI - M_PI / 6);
        tinyDraneiGUIDs.resize(3, 0);

        for (uint32 i = 0; i < 3; i++)
        {
            GetPositionWithDistInOrientation(me, 6.0f, Position::NormalizeOrientation(angleFacing + i * (M_PI / 6)), x, y);

            if (Creature* tinyDranei = me->SummonCreature(NPC_VERY_TINY_DRANEI, x, y, me->GetPositionZ(), Position::NormalizeOrientation(angleFacing + i * (M_PI / 6) + M_PI), TempSummonType::TEMPSUMMON_TIMED_DESPAWN, (8 * IN_MILLISECONDS)))
            {
                GetPositionWithDistInOrientation(tinyDranei, 4.5f, tinyDranei->GetOrientation(), x, y);
                tinyDraneiGUIDs[i] = tinyDranei->GetGUID();

                // move towards the naaru
                Movement::MoveSplineInit init(tinyDranei);
                init.MoveTo(x, y, me->GetPositionZ());
                init.Launch();

                tinyDranei->m_Events.Schedule(tinyDranei->GetSplineDuration(), [this, i]()
                {
                    if (Creature* dranei = ObjectAccessor::GetCreature(*me, tinyDraneiGUIDs[i]))
                        dranei->HandleEmoteCommand(EMOTE_ONESHOT_KNEEL);
                });
            }
        }
    }
};

enum swordDancersMisc
{
    SPELL_SUMMON_SWORD_DANCERS = 94691,
};

// Sword Dancer Invisible Stalker 51268
struct npc_sword_dancers_stalker : public ScriptedAI
{
    npc_sword_dancers_stalker(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(Unit* summoner) override
    {
        DoCast(me, SPELL_SUMMON_SWORD_DANCERS);
    }

    void EnterEvadeMode() override { }
};

struct npc_sword_dancer : public ScriptedAI
{
    npc_sword_dancer(Creature* creature) : ScriptedAI(creature) { }

    uint32 delay;
    float spawnedOri, x, y;

    void IsSummonedBy(Unit* summoner) override
    {
        x = 0.0f; y = 0.0f;
        spawnedOri = me->GetOrientation();

        delay = 0;
        me->m_Events.Schedule(delay += 500, [this]()
        {
            me->HandleEmoteCommand(EMOTE_ONESHOT_BOW);
        });

        me->m_Events.Schedule(delay += 2500, [this]()
        {
            me->HandleEmoteStateCommand(EMOTE_STATE_DANCE);
        });

        me->m_Events.Schedule(delay += 2500, [this]()
        {
            GetPositionWithDistInOrientation(me, 1.5f, Position::NormalizeOrientation(spawnedOri + M_PI / 2), x, y);
            me->GetMotionMaster()->MovePoint(0, x, y, me->GetPositionZ(), Position::NormalizeOrientation(spawnedOri + M_PI / 2));
        });

        me->m_Events.Schedule(delay += 3600, [this]()
        {
            GetPositionWithDistInOrientation(me, 1.5f, Position::NormalizeOrientation(spawnedOri - M_PI / 2), x, y);
            me->GetMotionMaster()->MovePoint(0, x, y, me->GetPositionZ(), Position::NormalizeOrientation(spawnedOri - M_PI / 2));
        });

        me->m_Events.Schedule(delay += 3600, [this]()
        {
            GetPositionWithDistInOrientation(me, 2.0f, spawnedOri, x, y);
            me->GetMotionMaster()->MovePoint(0, x, y, me->GetPositionZ(), spawnedOri);
        });

        me->m_Events.Schedule(delay += 2200, [this]()
        {
            me->HandleEmoteCommand(EMOTE_ONESHOT_APPLAUD);
        });

        me->m_Events.Schedule(delay += 1500, [this]()
        {
            me->HandleEmoteCommand(EMOTE_ONESHOT_BOW);
        });
    }
};

// Mini Mana Bomb 65903 (from LoA-Pandaria-Playerbots' Toys/npc_toy.cpp, the script that fork binds to it): explodes after 4.9 s
struct npc_toy_mini_maba_bomb : public ScriptedAI
{
    npc_toy_mini_maba_bomb(Creature* creature) : ScriptedAI(creature), _explodeTimer(4 * IN_MILLISECONDS + 900) { }

    enum eSpell
    {
        ArcaneExplosionVisualLarge = 98122
    };

    void Reset() override
    {
        _explodeTimer = 4 * IN_MILLISECONDS + 900;
    }

    void UpdateAI(uint32 diff) override
    {
        if (_explodeTimer <= diff)
        {
            me->CastSpell(me, eSpell::ArcaneExplosionVisualLarge, true);
            me->DespawnOrUnsummon();
            return;
        }
        _explodeTimer -= diff;
    }

    uint32 _explodeTimer;
};

enum HauntedMementoEnums
{
    NPC_SCOURGE_HAUNT = 29238,

    SPELL_HAUNTED                                   = 53768,
    SPELL_THROW_HAUNTED_MEMENTO                     = 54039,
    SPELL_REMOVE_HAUNTED_MEMENTO                    = 54041,
    SPELL_FORCE_PLAYER_TO_REMOVE_HAUNTED_MEMENTO    = 54042,

    EVENT_UPDATE_SUMMONER = 1,
    EVENT_CHECK_SUMMONER_AURA,
};

struct npc_scourge_haunt : public ScriptedAI
{
    npc_scourge_haunt(Creature* creature) : ScriptedAI(creature) { }

    void IsSummonedBy(Unit* summoner) override
    {
        me->SetReactState(REACT_PASSIVE);
        me->GetMotionMaster()->MoveFollow(summoner, PET_FOLLOW_DIST, summoner->GetRelativeAngle(me));
        events.ScheduleEvent(EVENT_UPDATE_SUMMONER, 1000);
        events.ScheduleEvent(EVENT_CHECK_SUMMONER_AURA, 5000);
    }

    void UpdateAI(uint32 diff) override
    {
        events.Update(diff);

        switch (events.ExecuteEvent())
        {
            case EVENT_UPDATE_SUMMONER:
            {
                if (TempSummon* summon = me->ToTempSummon())
                {
                    if (Unit* summoner = summon->GetSummoner())
                    {
                        if (AdjustMovementFlag(MOVEMENTFLAG_FLYING | MOVEMENTFLAG_DISABLE_GRAVITY, MOVEMENTFLAG_FLYING, summoner) ||
                            AdjustMovementFlag(MOVEMENTFLAG_WALKING, MOVEMENTFLAG_WALKING, summoner))
                            // me->SendMovementFlagUpdate(); // LoA: not in SkyFire

                        me->SetSpeed(GetSpeedType(), summoner->GetSpeedRate(GetSpeedType()));

                        if (!me->IsWithinDistInMap(summoner, PET_FOLLOW_DIST + 1.0f))
                            me->GetMotionMaster()->MoveFollow(summoner, PET_FOLLOW_DIST, summoner->GetRelativeAngle(me));

                        events.ScheduleEvent(EVENT_UPDATE_SUMMONER, 1000);
                        break;
                    }
                }
                me->DespawnOrUnsummon();
                break;
            }
            case EVENT_CHECK_SUMMONER_AURA:
            {
                if (TempSummon* summon = me->ToTempSummon())
                {
                    if (Unit* summoner = summon->GetSummoner())
                    {
                        if (summoner->HasAura(SPELL_HAUNTED))
                        {
                            events.ScheduleEvent(EVENT_CHECK_SUMMONER_AURA, 5000);
                            break;
                        }
                    }
                }
                me->DespawnOrUnsummon();
                break;
            }
            default:
                break;
        }
    }

private:
    EventMap events;

    bool AdjustMovementFlag(uint32 myFlag, uint32 summonerFlag, Unit* summoner)
    {
        if ((me->HasUnitMovementFlag(myFlag) != 0) ^ (summoner->HasUnitMovementFlag(summonerFlag) != 0))
        {
            if (summoner->HasUnitMovementFlag(summonerFlag))
                me->AddUnitMovementFlag(myFlag);
            else
                me->RemoveUnitMovementFlag(myFlag);

            return true;
        }
        return false;
    }
    UnitMoveType GetSpeedType() const
    {
        if (me->HasUnitMovementFlag(MOVEMENTFLAG_WALKING))
            return MOVE_WALK;
        if (me->HasUnitMovementFlag(MOVEMENTFLAG_FLYING))
            return MOVE_FLIGHT;
        return MOVE_RUN;
    }
};

enum EtherealSoulTraderEnums
{
    SPELL_SUMMON_ETHEREAL_PET                       = 50049,
    SPELL_ETHEREAL_PET_AURA_ONKILL                  = 50050,
    SPELL_ETHEREAL_PET_AURA                         = 50051,
    SPELL_ETHEREAL_PET_ONSUMMON                     = 50052,
    SPELL_ETHEREAL_PET_AURA_REMOVE                  = 50055,
    SPELL_PET_ONKILL_STEAL_ESSENCE_GET_TARGET       = 50059,
    SPELL_ETHEREAL_PET_ONKILL_GIVE_TOKEN_MISSILE    = 50063,
    SPELL_ETHEREAL_PET_ONKILL_GIVE_TOKEN            = 50067,
    SPELL_ETHEREAL_PET_ONKILL_STEAL_ESSENCE         = 50101,

    SAY_SUMMON     = 0,
    SAY_STEAL      = 1,
    SAY_GIVE_TOKEN = 2,

    EVENT_SAY_SUMMON = 1,
    EVENT_STEAL_ESSENCE,
    EVENT_SAY_GIVE_TOKEN,
};

struct npc_ethereal_soul_trader : public ScriptedAI
{
    npc_ethereal_soul_trader(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        me->SetReactState(REACT_PASSIVE);
    }

    void IsSummonedBy(Unit* summoner) override
    {
        DoCast(summoner, SPELL_ETHEREAL_PET_ONSUMMON, true);

        events.Reset();
        events.ScheduleEvent(EVENT_SAY_SUMMON, 3000);
        events.ScheduleEvent(EVENT_STEAL_ESSENCE, 1000);
    }

    void Unsummoned() override
    {
        DoCastAOE(SPELL_ETHEREAL_PET_AURA_REMOVE, true);
    }

    void JustDied(Unit* killer) override
    {
        events.Reset();
        DoCastAOE(SPELL_ETHEREAL_PET_AURA_REMOVE, true);
    }

    void SpellHit(Unit* caster, SpellInfo const* spell) override
    {
        if (spell->Id == SPELL_ETHEREAL_PET_AURA_ONKILL)
        {
            DoCast(me, SPELL_PET_ONKILL_STEAL_ESSENCE_GET_TARGET, true);
            queuedTargets.push(caster->GetGUID());
        }
    }

    void SpellHitTarget(Unit* target, SpellInfo const* spell) override
    {
        switch (spell->Id)
        {
            case SPELL_ETHEREAL_PET_ONSUMMON:
                if (target)
                    target->CastSpell(target, SPELL_ETHEREAL_PET_AURA, true);
                break;
            case SPELL_ETHEREAL_PET_AURA_REMOVE:
                if (target)
                    target->RemoveAurasDueToSpell(SPELL_ETHEREAL_PET_AURA);
                break;
            default:
                break;
        }
    }

    void AttackStart(Unit* victim) override { }

    void MoveInLineOfSight(Unit* who) override { }

    void UpdateAI(uint32 diff) override
    {
        UpdateVictim();

        events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        switch (events.ExecuteEvent())
        {
            case EVENT_SAY_SUMMON:
                Talk(SAY_SUMMON);
                break;
            case EVENT_SAY_GIVE_TOKEN:
                if (roll_chance_i(50))
                    Talk(SAY_GIVE_TOKEN);
                break;
            case EVENT_STEAL_ESSENCE:
                events.ScheduleEvent(EVENT_STEAL_ESSENCE, 1000);
                while (queuedTargets.size())
                {
                    uint64 targetGuid = queuedTargets.front();
                    queuedTargets.pop();
                    if (Unit* target = ObjectAccessor::GetUnit(*me, targetGuid))
                        DoCast(target, SPELL_ETHEREAL_PET_ONKILL_STEAL_ESSENCE);

                    if (me->HasUnitState(UNIT_STATE_CASTING))
                    {
                        me->HandleEmoteCommand(EMOTE_ONESHOT_SPELL_CAST_OMNI);
                        if (roll_chance_i(25))
                        {
                            Talk(SAY_STEAL);
                            events.ScheduleEvent(EVENT_SAY_GIVE_TOKEN, 3900);
                        }
                        break;
                    }
                }

                if (TempSummon* summon = me->ToTempSummon())
                {
                    if (Unit* summoner = summon->GetSummoner())
                    {
                        if (me->IsWalking() != summoner->IsWalking())
                            me->SetWalk(summoner->IsWalking());

                        if (!me->IsWithinDistInMap(summoner, 100.0f, false))
                            me->DespawnOrUnsummon();
                    }
                }
                break;
            default:
                break;
        }
    }

private:
    EventMap events;
    std::queue<uint64> queuedTargets;
};

enum pandarenFireworkSpells
{
    SPELL_PANDAREN_FIREWORK_LAUNCHER = 129704,
};

// Pandaren`s Firework Launcher 65934
struct npc_pandaren_firework_launcher : public ScriptedAI
{
    npc_pandaren_firework_launcher(Creature* creature) : ScriptedAI(creature) { }

    TaskScheduler scheduler;

    void Reset() override
    {
        me->SetDisplayFromModel(1);

        scheduler
            .Schedule(Milliseconds(500), [this](TaskContext context)
        {
            DoCast(me, SPELL_PANDAREN_FIREWORK_LAUNCHER);
        });
    }

    void UpdateAI(uint32 diff) override 
    {
        scheduler.Update(diff);
    }
};
}

void AddSC_toys_and_companions()
{
    using namespace toys_and_companions;
    new creature_script<npc_sky_lantern>("npc_sky_lantern");
    new creature_script<npc_anatomical_dummy>("npc_anatomical_dummy");
    new creature_script<npc_vision_of_the_naaru>("npc_vision_of_the_naaru");
    new creature_script<npc_sword_dancers_stalker>("npc_sword_dancers_stalker");
    new creature_script<npc_sword_dancer>("npc_sword_dancer");
    new creature_script<npc_toy_mini_maba_bomb>("npc_toy_mini_maba_bomb");
    new creature_script<npc_scourge_haunt>("npc_scourge_haunt");
    new creature_script<npc_ethereal_soul_trader>("npc_ethereal_soul_trader");
    new creature_script<npc_pandaren_firework_launcher>("npc_pandaren_firework_launcher");
}
