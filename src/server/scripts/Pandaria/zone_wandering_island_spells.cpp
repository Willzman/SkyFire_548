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
 * (src/server/scripts/Pandaria/WanderingIsland/zone_wandering_island_north.cpp, GPL v2 or later).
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
#include "SpellAuras.h"

// Wandering Isle quest spells from LoA-Pandaria-Playerbots' zone_wandering_island_*.cpp: the Challenger's Fires braziers
// (no second credit from the same brazier), Master Li Fei's Feet of Fury (aimed at his target) and Monkey Wisdom. The
// creature scripts of those files are ours (zone_wandering_island.cpp, _loa.cpp). Left out: the Huo and Shu benedictions
// (our scripts summon Huo and Shu themselves) and Grab Carriage / Grab Air Balloon (our carts and balloon are spawned
// vehicles, a different design).
namespace wandering_isle_spells
{
// from zone_wandering_island_north.cpp
class spell_lit_brazier_of_flame : public SpellScriptLoader
{
    public:
        spell_lit_brazier_of_flame() : SpellScriptLoader("spell_lit_brazier_of_flame") { }

        class spell_lit_brazier_of_flame_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_lit_brazier_of_flame_SpellScript)

            enum
            {
                QUEST_THE_CHALLENGERS_FIRES = 29664
            };

            SpellCastResult CheckCast()
            {
                auto const caster = GetCaster()->ToPlayer();
                if (!caster)
                    return SpellCastResult::SPELL_FAILED_DONT_REPORT;
                switch (caster->GetQuestStatus(QUEST_THE_CHALLENGERS_FIRES))
                {
                    case QUEST_STATUS_NONE:
                        return SpellCastResult::SPELL_FAILED_DONT_REPORT;
                    case QUEST_STATUS_COMPLETE:
                    case QUEST_STATUS_REWARDED:
                        return SpellCastResult::SPELL_CAST_OK;
                    default:
                        // For spell_area casts only
                        if (GetSpell()->IsTriggered())
                        {
                            auto const killCredit = GetSpellInfo()->Effects[EFFECT_2].MiscValue;
                            if (caster->GetReqKillOrCastCurrentCount(QUEST_THE_CHALLENGERS_FIRES, killCredit) != 0)
                                return SpellCastResult::SPELL_FAILED_DONT_REPORT;

                        }
                        return SpellCastResult::SPELL_CAST_OK;
                }
            }

            void Register() override
            {
                OnCheckCast += SpellCheckCastFn(spell_lit_brazier_of_flame_SpellScript::CheckCast);
            }
        };

        SpellScript* GetSpellScript() const override
        {
            return new spell_lit_brazier_of_flame_SpellScript;
        }
};

// from zone_wandering_island_north.cpp
class spell_feet_of_fury : public SpellScriptLoader
{
    public:
        spell_feet_of_fury() : SpellScriptLoader("spell_feet_of_fury") { }

        class spell_feet_of_fury_AuraScript : public AuraScript
        {
            PrepareAuraScript(spell_feet_of_fury_AuraScript)

            uint64 targetGuid;

            bool Load() override
            {
                targetGuid = 0;
                return true;
            }

            void OnApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
            {
                auto const caster = GetCaster();
                if (!caster)
                    return;

                if (auto const target = caster->GetVictim())
                    targetGuid = target->GetGUID();
            }

            void PeriodicTick(AuraEffect const* /*aurEff*/)
            {
                PreventDefaultAction();

                if (targetGuid == 0)
                    return;

                auto const caster = GetCaster();
                auto const target = ObjectAccessor::GetUnit(*caster, targetGuid);

                if (!target)
                {
                    targetGuid = 0;
                    return;
                }

                auto const spellId = GetSpellInfo()->Effects[EFFECT_0].TriggerSpell;
                caster->CastSpell(target, spellId, true);
            }

            void Register() override
            {
                OnEffectApply += AuraEffectApplyFn(spell_feet_of_fury_AuraScript::OnApply,  EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL, AURA_EFFECT_HANDLE_REAL_OR_REAPPLY_MASK);
                OnEffectPeriodic += AuraEffectPeriodicFn(spell_feet_of_fury_AuraScript::PeriodicTick, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
            }
        };

        AuraScript* GetAuraScript() const override
        {
            return new spell_feet_of_fury_AuraScript;
        }
};

// from zone_wandering_island_west.cpp
class spell_monkey_wisdom : public SpellScriptLoader
{
    public:
        spell_monkey_wisdom() : SpellScriptLoader("spell_monkey_wisdom") { }

        class spell_monkey_wisdom_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_monkey_wisdom_SpellScript);

            void HandleScript(SpellEffIndex /*eff*/)
            {
                // the monkey's sayings (broadcast texts 54073-54080 in LoA-Playerbots; this core has no broadcast text store)
                static char const* const wisdoms[] =
                {
                    "Peel banana first, eat second.",
                    "Wet fur not fun to sleep on.",
                    "Don't roll in own poo unless want to smell like poo all day.",
                    "Steal a banana from a hozen, expect a angry hozen.",
                    "Poo not good to eat, but very good to throw.",
                    "Don't throw banana peel where going to walk.",
                    "Firecracker for throwing, banana for eating.",
                    "Don't pull own tail when there are other tails to pull."
                };

                auto target = GetHitUnit();
                if (GetCaster() != target)
                    target->MonsterTextEmote(wisdoms[urand(0, 7)], target, false);
            }

            void Register() override
            {
                OnEffectHitTarget += SpellEffectFn(spell_monkey_wisdom_SpellScript::HandleScript, EFFECT_0, SPELL_EFFECT_KILL_CREDIT2);
            }
        };

        SpellScript* GetSpellScript() const override
        {
            return new spell_monkey_wisdom_SpellScript();
        }
};

}

void AddSC_wandering_isle_spells()
{
    using namespace wandering_isle_spells;
    new spell_lit_brazier_of_flame();
    new spell_feet_of_fury();
    new spell_monkey_wisdom();
}
