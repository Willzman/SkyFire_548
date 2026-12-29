/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - fighting players. Spell ids and targets checked against the
* 5.4.8 client's Spell.dbc and SpellEffect.dbc; range, cooldown and cost are the core's.
*/

#include "BotRotation_Pvp.h"
#include "BotPvp.h"
#include "BotRotation.h"
#include "Item.h"
#include "Map.h"
#include "Pet.h"
#include "Player.h"
#include "PlayerbotMgr.h"
#include "Spell.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include <algorithm>
#include <array>
#include <initializer_list>
#include <vector>

namespace BotRotation
{
namespace
{
    PvpCounters counters;

    bool Count(std::atomic<uint32>& counter, bool done)
    {
        if (done)
            ++counter;
        return done;
    }

    float const PVP_SIGHT = 40.0f;
    uint32 const SPELL_PVP_TRINKET = 42292;
    // Chance to be quick enough, per bot and cast.
    unsigned const INTERRUPT_CHANCE = 45;
    unsigned const INTERRUPT_HEAL_CHANCE = 65;
    // Crowd control effects a player takes within the diminishing returns window before
    // the bots leave him alone for a while: a whole team could hold one player for good.
    uint32 const MAX_RECENT_CONTROL = 3;

    float HealthPct(Unit const* unit)
    {
        return unit->GetMaxHealth() ? 100.0f * float(unit->GetHealth()) / float(unit->GetMaxHealth()) : 100.0f;
    }

    bool OutOfControl(Unit const* unit)
    {
        return unit->HasUnitState(UNIT_STATE_STUNNED | UNIT_STATE_CONFUSED | UNIT_STATE_FLEEING);
    }

    bool Controlled(Unit const* unit)
    {
        return OutOfControl(unit) || unit->HasAuraType(SPELL_AURA_MOD_SILENCE)
            || unit->HasAuraType(SPELL_AURA_MOD_PACIFY_SILENCE);
    }

    bool Slowed(Unit const* unit)
    {
        return unit->HasAuraType(SPELL_AURA_MOD_DECREASE_SPEED) || unit->HasAuraType(SPELL_AURA_MOD_ROOT);
    }

    bool OutOfReach(Player const* bot, Unit const* enemy, uint32 spellId)
    {
        SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId);
        if (!info)
            return true;
        float const range = info->GetMaxRange(false);
        // Melee range spells have a range of 5 yd between the edges.
        if (range <= 5.0f ? !bot->IsWithinMeleeRange(enemy) : bot->GetDistance(enemy) > range)
            return true;
        return bot->GetDistance(enemy) < info->GetMinRange(false);
    }

    // How often the player was controlled lately, over all diminishing returns groups.
    uint32 RecentControl(Unit* unit)
    {
        static std::array<DiminishingGroup, 13> const groups =
        { {
            DiminishingGroup::DIMINISHING_OPENING_STUN, DiminishingGroup::DIMINISHING_CONTROLLED_STUN,
            DiminishingGroup::DIMINISHING_STUN, DiminishingGroup::DIMINISHING_CYCLONE,
            DiminishingGroup::DIMINISHING_DISORIENT, DiminishingGroup::DIMINISHING_FEAR,
            DiminishingGroup::DIMINISHING_HORROR, DiminishingGroup::DIMINISHING_MIND_CONTROL,
            DiminishingGroup::DIMINISHING_SCATTER_SHOT, DiminishingGroup::DIMINISHING_SILENCE,
            DiminishingGroup::DIMINISHING_SLEEP, DiminishingGroup::DIMINISHING_DRAGONS_BREATH,
            DiminishingGroup::DIMINISHING_CONTROLLED_ROOT
        } };
        uint32 sum = 0;
        for (DiminishingGroup group : groups)
            sum += uint32(unit->GetDiminishing(group));
        return sum;
    }

    // Not controlled now, not too often lately, and this spell would last.
    bool MayControl(Unit* enemy, uint32 spellId)
    {
        if (Controlled(enemy) || RecentControl(enemy) >= MAX_RECENT_CONTROL)
            return false;
        SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId);
        if (!info || enemy->IsImmunedToSpell(info))
            return false;
        DiminishingGroup const group = GetDiminishingReturnsGroupForSpell(info, false);
        return group == DiminishingGroup::DIMINISHING_NONE || enemy->GetDiminishing(group) < DIMINISHING_LEVEL_3;
    }

    // Casts the first of the spells that is ready, on the enemy.
    bool Control(Player* bot, Unit* enemy, std::initializer_list<uint32> spells)
    {
        for (uint32 const id : spells)
            if (CanTryCast(bot, id) && !OutOfReach(bot, enemy, id) && MayControl(enemy, id) && CastSpell(bot, enemy, id))
                return true;
        return false;
    }

    bool CastOnSelf(Player* bot, std::initializer_list<uint32> spells)
    {
        for (uint32 const id : spells)
            if (CanTryCast(bot, id) && CastSpell(bot, bot, id))
                return true;
        return false;
    }

    // An interruptible spell in the making; `heal` when it is a helpful one.
    uint32 InterruptibleCast(Unit const* enemy, bool& heal)
    {
        for (uint32 slot : { uint32(CURRENT_GENERIC_SPELL), uint32(CURRENT_CHANNELED_SPELL) })
        {
            Spell const* spell = enemy->GetCurrentSpell(slot);
            if (!spell || (slot == CURRENT_GENERIC_SPELL
                && (spell->getState() != SPELL_STATE_PREPARING || spell->GetCastTime() <= 0)))
                continue;
            SpellInfo const* info = spell->GetSpellInfo();
            bool const stoppable = slot == CURRENT_GENERIC_SPELL
                ? (info->InterruptFlags & SPELL_INTERRUPT_FLAG_INTERRUPT) != 0
                : (info->ChannelInterruptFlags & CHANNEL_INTERRUPT_FLAG_INTERRUPT) != 0;
            if (!stoppable || info->PreventionType != SPELL_PREVENTION_TYPE_SILENCE)
                continue;
            heal = info->IsPositive();
            return info->Id;
        }
        return 0;
    }

    struct Around
    {
        std::vector<Player*> enemies;
        std::vector<Player*> allies;
        uint32 onBot = 0;    // enemies in melee range that have the bot as their target
        Player* closest = nullptr;
    };

    Around LookAround(Player* bot)
    {
        Around around;
        float closest = PVP_SIGHT;
        Map::PlayerList const& players = bot->GetMap()->GetPlayers();
        for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        {
            Player* player = itr->GetSource();
            if (!player || player == bot || !player->IsInWorld() || !player->IsAlive())
                continue;
            float const dist = bot->GetDistance(player);
            if (dist > PVP_SIGHT)
                continue;
            if (player->GetBGTeam() == bot->GetBGTeam())
            {
                around.allies.push_back(player);
                continue;
            }
            if (!bot->IsValidAttackTarget(player) || !bot->CanSeeOrDetect(player))
                continue;
            around.enemies.push_back(player);
            if (player->GetVictim() == bot && player->IsWithinMeleeRange(bot))
                ++around.onBot;
            if (dist < closest)
            {
                closest = dist;
                around.closest = player;
            }
        }
        return around;
    }

    bool InterruptSomeone(Player* bot, Around const& around)
    {
        Player* best = nullptr;
        bool bestHeal = false;
        for (Player* enemy : around.enemies)
        {
            bool heal = false;
            uint32 const spell = InterruptibleCast(enemy, heal);
            if (!spell || (best && (bestHeal || !heal)))
                continue;
            if (!BotPvp::Reacts(bot->GetGUID(), enemy->GetGUID(), spell, getMSTime() / 3000,
                heal ? INTERRUPT_HEAL_CHANCE : INTERRUPT_CHANCE))
                continue;
            if (bot->GetDistance(enemy) > 30.0f || !bot->IsWithinLOSInMap(enemy))
                continue;
            best = enemy;
            bestHeal = heal;
        }
        return best && TryInterrupt(bot, best);
    }

    bool FreeSomeone(Player* bot, Around const& around)
    {
        uint32 spell = 0;
        switch (bot->getClass())
        {
            case CLASS_PALADIN: spell = 1044; break;   // Hand of Freedom
            case CLASS_HUNTER:  spell = 53271; break;  // Master's Call
            case CLASS_MONK:    spell = 116841; break; // Tiger's Lust
            default: return false;
        }
        if (!CanTryCast(bot, spell))
            return false;
        for (Player* ally : around.allies)
            if (CarriesFlag(ally) && Slowed(ally) && !OutOfReach(bot, ally, spell) && bot->IsWithinLOSInMap(ally)
                && CastHealSpell(bot, ally, spell))
                return true;
        return Slowed(bot) && (CarriesFlag(bot) || bot->HasAuraType(SPELL_AURA_MOD_ROOT) || around.onBot)
            && CastHealSpell(bot, bot, spell);
    }

    // A caster, hunter or healer with someone on it: make room.
    bool GetAway(Player* bot, Around const& around)
    {
        if (!around.onBot || !around.closest)
            return false;
        Player* enemy = around.closest;
        auto area = [&](uint32 id, float radius)
        {
            return bot->GetDistance(enemy) <= radius && CanTryCast(bot, id) && MayControl(enemy, id)
                && CastSpell(bot, bot, id);
        };
        switch (bot->getClass())
        {
            case CLASS_PRIEST:
                return area(8122, 7.0f)                       // Psychic Scream (talent)
                    || Control(bot, enemy, { 64044 });        // Psychic Horror (Shadow)
            case CLASS_WARLOCK:
                return area(5484, 9.0f)                       // Howl of Terror (talent)
                    || Control(bot, enemy, { 6789 });         // Mortal Coil (talent)
            case CLASS_MAGE:
                if (!Slowed(enemy) && area(122, 10.0f))       // Frost Nova
                    return true;
                return (Slowed(enemy) || Slowed(bot)) && CastOnSelf(bot, { 1953 }); // Blink
            case CLASS_HUNTER:
                return Control(bot, enemy, { 19503 })         // Scatter Shot
                    || CastOnSelf(bot, { 781 });              // Disengage
            case CLASS_SHAMAN:
                if (IsHealerSpec(bot) || bot->GetTalentSpecialization(bot->GetActiveSpec()) == SPEC_SHAMAN_ELEMENTAL)
                    return area(51490, 9.0f)                  // Thunderstorm (Elemental)
                        || (!Slowed(enemy) && CanTryCast(bot, 8056) && CastSpell(bot, enemy, 8056)); // Frost Shock
                return false;
            case CLASS_DRUID:
                if (bot->GetShapeshiftForm() == FORM_CAT || bot->GetShapeshiftForm() == FORM_BEAR)
                    return false;
                return area(99, 9.0f)                         // Disorienting Roar (talent)
                    || Control(bot, enemy, { 5211 });         // Mighty Bash (talent)
            case CLASS_PALADIN:
                return IsHealerSpec(bot) && (Control(bot, enemy, { 105593, 853 }) // Fist / Hammer of Justice
                    || area(115750, 9.0f));                   // Blinding Light
            case CLASS_MONK:
                return IsHealerSpec(bot) && (area(119381, 5.0f) // Leg Sweep (talent)
                    || Control(bot, enemy, { 115078 }));      // Paralysis
            default:
                return false;
        }
    }

    // Someone the team is not hitting: a healer first, or the one after the bot.
    bool ControlOther(Player* bot, Player* target, Around const& around)
    {
        Player* best = nullptr;
        bool bestHealer = false;
        for (Player* enemy : around.enemies)
        {
            if (enemy == target || !enemy->getAttackers().empty() || Controlled(enemy))
                continue;
            bool const healer = IsHealerSpec(enemy);
            if (!healer && enemy->GetVictim() != bot && around.enemies.size() < 2)
                continue;
            if (best && (bestHealer || !healer))
                continue;
            if (!bot->IsWithinLOSInMap(enemy))
                continue;
            best = enemy;
            bestHealer = healer;
        }
        // One try in a while each, or every mage turns the same healer into a sheep.
        if (!best || !BotPvp::Reacts(bot->GetGUID(), best->GetGUID(), 0, getMSTime() / 5000, 40))
            return false;
        switch (bot->getClass())
        {
            case CLASS_MAGE:    return Control(bot, best, { 118 });              // Polymorph
            case CLASS_WARLOCK: return Control(bot, best, { 5782 });             // Fear
            case CLASS_SHAMAN:  return Control(bot, best, { 51514 });            // Hex
            case CLASS_DRUID:   return Control(bot, best, { 33786 });            // Cyclone
            case CLASS_HUNTER:  return Control(bot, best, { 19386, 19503 });     // Wyvern Sting (talent), Scatter Shot
            case CLASS_PALADIN: return Control(bot, best, { 20066, 105593, 853 }); // Repentance, Fist, Hammer of Justice
            case CLASS_ROGUE:   return Control(bot, best, { 2094 });             // Blind
            case CLASS_MONK:    return Control(bot, best, { 115078 });           // Paralysis
            case CLASS_WARRIOR: return Control(bot, best, { 5246 });             // Intimidating Shout
            case CLASS_DEATH_KNIGHT: return bestHealer && Control(bot, best, { 47476 }); // Strangulate
            case CLASS_PRIEST:  return bestHealer && Control(bot, best, { 15487 }); // Silence
            default: return false;
        }
    }

    // Holds the target for the kill, or because it is a healer or runs with the flag.
    bool StunTarget(Player* bot, Player* target)
    {
        if (HealthPct(target) > 55.0f && !IsHealerSpec(target) && !CarriesFlag(target))
            return false;
        switch (bot->getClass())
        {
            case CLASS_PALADIN: return Control(bot, target, { 105593, 853 });
            case CLASS_ROGUE:   return bot->GetComboPoints() >= 4 && Control(bot, target, { 408 }); // Kidney Shot
            case CLASS_DRUID:
                if (bot->GetShapeshiftForm() == FORM_CAT && bot->GetComboPoints() >= 4 && Control(bot, target, { 22570 })) // Maim
                    return true;
                return Control(bot, target, { 5211 });                           // Mighty Bash (talent)
            case CLASS_WARRIOR: return Control(bot, target, { 107570 });         // Storm Bolt (talent)
            case CLASS_DEATH_KNIGHT: return Control(bot, target, { 108194 });    // Asphyxiate (talent)
            case CLASS_MAGE:    return Control(bot, target, { 44572 });          // Deep Freeze (Frost, on a frozen target)
            case CLASS_MONK:
                return bot->GetDistance(target) <= 5.0f && MayControl(target, 119381) && CastOnSelf(bot, { 119381 });
            default: return false;
        }
    }

    bool SlowTarget(Player* bot, Player* target)
    {
        if (Slowed(target) || OutOfControl(target) || (!target->isMoving() && !CarriesFlag(target)))
            return false;
        uint32 spell = 0;
        switch (bot->getClass())
        {
            case CLASS_WARRIOR:      spell = 1715; break;   // Hamstring
            case CLASS_DEATH_KNIGHT: spell = 45524; break;  // Chains of Ice
            case CLASS_HUNTER:       spell = 5116; break;   // Concussive Shot
            case CLASS_SHAMAN:       spell = 8056; break;   // Frost Shock
            case CLASS_MONK:         spell = 116095; break; // Disable
            case CLASS_WARLOCK:      spell = 18223; break;  // Curse of Exhaustion
            default: return false;                          // the others slow with their rotation
        }
        SpellInfo const* info = sSpellMgr->GetSpellInfo(spell);
        return info && CanTryCast(bot, spell) && !OutOfReach(bot, target, spell) && !target->IsImmunedToSpell(info)
            && CastSpell(bot, target, spell);
    }

    bool UsePvpTrinket(Player* bot)
    {
        if (CastOnSelf(bot, { 59752 })) // Every Man for Himself
            return true;
        SpellInfo const* info = sSpellMgr->GetSpellInfo(SPELL_PVP_TRINKET);
        if (!info || bot->HasSpellCooldown(SPELL_PVP_TRINKET))
            return false;
        for (uint8 slot : { EQUIPMENT_SLOT_TRINKET1, EQUIPMENT_SLOT_TRINKET2 })
        {
            Item* item = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot);
            if (!item || bot->CanUseItem(item) != InventoryResult::EQUIP_ERR_OK)
                continue;
            for (_Spell const& spell : item->GetTemplate()->Spells)
                if (spell.SpellId == int32(SPELL_PVP_TRINKET) && spell.SpellTrigger == ITEM_SPELLTRIGGER_ON_USE)
                {
                    SpellCastTargets targets;
                    targets.SetUnitTarget(bot);
                    bot->CastItemUseSpell(item, targets, 0, 0);
                    // An instant waits for the next update otherwise.
                    if (Spell* pending = bot->FindCurrentSpellBySpellId(SPELL_PVP_TRINKET))
                        if (pending->getState() == SPELL_STATE_PREPARING)
                            pending->cast(true);
                    return !OutOfControl(bot);
                }
        }
        return false;
    }
}

PvpCounters const& GetPvpCounters()
{
    return counters;
}

bool InPvpMatch(Unit const* unit)
{
    return unit && unit->IsInWorld() && unit->GetMap()->IsBattlegroundOrArena();
}

bool IsHealerSpec(Player const* player)
{
    switch (player->GetTalentSpecialization(player->GetActiveSpec()))
    {
        case SPEC_PALADIN_HOLY:
        case SPEC_PRIEST_DISCIPLINE:
        case SPEC_PRIEST_HOLY:
        case SPEC_SHAMAN_RESTORATION:
        case SPEC_DRUID_RESTORATION:
        case SPEC_MONK_MISTWEAVER:
            return true;
        default:
            return false;
    }
}

bool CarriesFlag(Unit const* unit)
{
    if (!unit)
        return false;
    // The flags, the orbs of the Temple of Kotmogu, the carts of Deepwind Gorge.
    for (uint32 const aura : { 23333, 23335, 34976, 121164, 121175, 121176, 121177, 140876, 141210 })
        if (unit->HasAura(aura))
            return true;
    return false;
}

bool DropsFlag(uint32 spellId)
{
    switch (spellId)
    {
        case 642:   // Divine Shield
        case 1022:  // Hand of Protection
        case 45438: // Ice Block
        case 1784:  // Stealth
        case 1856:  // Vanish
        case 5215:  // Prowl
        case 58984: // Shadowmeld
        case 47585: // Dispersion
        case 19263: // Deterrence
        case 5384:  // Feign Death
            return true;
        default:
            return false;
    }
}

bool IsSleeping(Unit const* unit)
{
    // Not roots: a rooted enemy is there to be hit.
    return unit && (unit->HasBreakableByDamageAuraType(SPELL_AURA_MOD_CONFUSE)
        || unit->HasBreakableByDamageAuraType(SPELL_AURA_MOD_STUN)
        || unit->HasBreakableByDamageAuraType(SPELL_AURA_TRANSFORM));
}

bool HandleLossOfControl(Player* bot, uint32 heldMs)
{
    if (!bot || !OutOfControl(bot))
        return false;

    BotPvp::Held held;
    held.heldMs = heldMs;
    held.healthPct = HealthPct(bot);
    held.healer = IsHealerSpec(bot);
    held.carrier = CarriesFlag(bot);
    held.attacked = !bot->getAttackers().empty();
    bool stunned = false, feared = false;
    auto longest = [&](AuraType type, bool& flag)
    {
        for (AuraEffect const* effect : bot->GetAuraEffectsByType(type))
        {
            flag = true;
            int32 const left = effect->GetBase()->GetDuration();
            held.remainingMs = std::max(held.remainingMs, left < 0 ? 10000u : uint32(left));
        }
    };
    bool confused = false;
    longest(SPELL_AURA_MOD_STUN, stunned);
    longest(SPELL_AURA_MOD_FEAR, feared);
    longest(SPELL_AURA_MOD_FEAR_2, feared);
    longest(SPELL_AURA_MOD_CONFUSE, confused);

    if (BotPvp::WorthClassBreak(held))
    {
        bool free = false;
        switch (bot->getClass())
        {
            case CLASS_WARRIOR:
                free = feared && CastOnSelf(bot, { 18499 });            // Berserker Rage
                break;
            case CLASS_DEATH_KNIGHT:
                free = (stunned && CastOnSelf(bot, { 48792 }))          // Icebound Fortitude
                    || (feared && CastOnSelf(bot, { 49039 }));          // Lichborne (talent)
                break;
            case CLASS_MAGE:
                free = stunned && CastOnSelf(bot, { 1953 });            // Blink
                break;
            case CLASS_MONK:
                free = (stunned || feared) && CastOnSelf(bot, { 137562 }); // Nimble Brew
                break;
            default:
                break;
        }
        if (!free && feared)
            free = CastOnSelf(bot, { 7744 });                           // Will of the Forsaken
        if (Count(counters.classBreaks, free))
            return true; // not the trinket on top
    }
    if (BotPvp::WorthTrinket(held))
        Count(counters.trinkets, UsePvpTrinket(bot));
    return true;
}

bool TryPvpActions(Player* bot, Player* target)
{
    if (!bot || !InPvpMatch(bot) || bot->HasUnitState(UNIT_STATE_CASTING) || !StrategyEnabled(bot, "cc"))
        return false;
    Around const around = LookAround(bot);
    if (around.enemies.empty())
        return false;
    if (Count(counters.interrupts, InterruptSomeone(bot, around)) || Count(counters.freed, FreeSomeone(bot, around))
        || Count(counters.escapes, GetAway(bot, around)))
        return true;
    if (target && (Count(counters.stuns, StunTarget(bot, target)) || Count(counters.slows, SlowTarget(bot, target))))
        return true;
    return Count(counters.controls, ControlOther(bot, target, around));
}

bool TryCarrierActions(Player* bot)
{
    if (!bot || bot->HasUnitState(UNIT_STATE_CASTING))
        return false;
    float const health = HealthPct(bot);
    bool const chased = bot->IsInCombat();
    switch (bot->getClass())
    {
        case CLASS_WARRIOR:
            return health < 50.0f && CastOnSelf(bot, { 871, 12975, 118038 }); // Shield Wall, Last Stand, Die by the Sword
        case CLASS_PALADIN:
            return (Slowed(bot) && CanTryCast(bot, 1044) && CastHealSpell(bot, bot, 1044)) // Hand of Freedom
                || (health < 60.0f && CastOnSelf(bot, { 498 }))               // Divine Protection
                || (health < 20.0f && !bot->HasAura(25771) && CanTryCast(bot, 633) && CastHealSpell(bot, bot, 633)); // Lay on Hands
        case CLASS_HUNTER:
            return Slowed(bot) && CanTryCast(bot, 53271) && CastHealSpell(bot, bot, 53271); // Master's Call
        case CLASS_ROGUE:
            return (chased && CastOnSelf(bot, { 2983 }))                      // Sprint
                || (health < 60.0f && CastOnSelf(bot, { 5277, 31224 }));      // Evasion, Cloak of Shadows
        case CLASS_PRIEST:
            return !bot->HasAura(6788) && CanTryCast(bot, 17) && CastHealSpell(bot, bot, 17); // Power Word: Shield
        case CLASS_DEATH_KNIGHT:
            return health < 60.0f && CastOnSelf(bot, { 48792, 48707 });       // Icebound Fortitude, Anti-Magic Shell
        case CLASS_SHAMAN:
            return health < 60.0f && CastOnSelf(bot, { 108271, 30823 });      // Astral Shift, Shamanistic Rage
        case CLASS_MAGE:
            return chased && CastOnSelf(bot, { 1953 });                       // Blink
        case CLASS_WARLOCK:
            return health < 60.0f && CastOnSelf(bot, { 104773 });             // Unending Resolve
        case CLASS_MONK:
            return (Slowed(bot) && CanTryCast(bot, 116841) && CastHealSpell(bot, bot, 116841)) // Tiger's Lust
                || (health < 60.0f && CastOnSelf(bot, { 115203 }));           // Fortifying Brew
        case CLASS_DRUID:
            return (chased && bot->GetShapeshiftForm() == FORM_CAT && CastOnSelf(bot, { 1850 })) // Dash
                || (health < 60.0f && CastOnSelf(bot, { 22812, 61336 }));     // Barkskin, Survival Instincts
        default:
            return false;
    }
}

} // namespace BotRotation
