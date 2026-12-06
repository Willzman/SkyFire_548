/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "BotEncounters.h"
#include "CellImpl.h"
#include "Creature.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "Map.h"
#include "Player.h"

#include <initializer_list>
#include <list>
#include <vector>

namespace
{
    enum class Who : uint8
    {
        Tank, // the tank picks up the add that is not on him
        Dps,  // damage dealers kill it first (the tank keeps the boss)
        All   // everyone but healers: the add is the fight now
    };

    struct KillFirst
    {
        uint32 map;
        uint32 boss;                 // the fight's boss, alive and in combat within 100 yd; 0 = any fight on the map
        std::vector<uint32> adds;    // in priority order
        Who who;
        float range;
    };

    // Entries from LoA-Pandaria-Playerbots' MoP strategies, checked against our world DB.
    std::vector<KillFirst> const KILL_FIRST =
    {
        // Temple of the Jade Serpent
        { 960, 56448, { 56511 }, Who::Dps, 60.0f },                  // Wise Mari: Corrupt Living Water
        { 960, 56732, { 56762 }, Who::All, 80.0f },                  // Liu Flameheart: Yu'lon at 30%
        { 960, 0, { 58856, 56915, 58826 }, Who::Dps, 60.0f },        // Lorewalker: Haunting Sha, Suns, Zao (never aggro)
        { 960, 56439, { 56792 }, Who::All, 60.0f },                  // Sha of Doubt: Figments of Doubt
        // Stormstout Brewery
        { 961, 56717, { 56718 }, Who::Dps, 40.0f },                  // Hoptallus: Hoppers before they blow up
        { 961, 59479, { 59494 }, Who::Dps, 60.0f },                  // Yan-Zhu: Yeasty Brew Alementals
        // Gate of the Setting Sun
        { 962, 56877, { 56895 }, Who::All, 60.0f },                  // Raigonn: the Weak Spot
        // Shado-Pan Monastery
        { 959, 56884, { 59804 }, Who::Dps, 60.0f },                  // Taran Zhu: Gripping Hatred
        // Mogu'shan Palace
        { 994, 61243, { 61339, 61340 }, Who::Dps, 50.0f },           // Gekkan: Oracle (heals), then Hexxer
        // Siege of Niuzao Temple
        { 1011, 61485, { 61448 }, Who::Tank, 60.0f },                // Pa'valak: Sik'thik Soldiers to the tank
        // Scarlet Monastery
        { 1004, 59789, { 59893, 59974 }, Who::Dps, 50.0f },          // Thalnos: Empowering Spirits, Evicted Souls
        { 1004, 59789, { 59930, 59884 }, Who::Tank, 50.0f },         // Thalnos: zombies and crusaders to the tank
        // Scholomance
        { 1007, 58633, { 58664 }, Who::All, 60.0f },                 // Chillheart: her Phylactery
        { 1007, 59080, { 59078 }, Who::Tank, 60.0f },                // Gandling: Failed Students to the tank
        // Mogu'shan Vaults
        { 1008, 60410, { 60913 }, Who::Dps, 60.0f },                 // Elegon: Energy Charges before they reach him
        // Heart of Fear
        { 1009, 62397, { 65498 }, Who::Dps, 60.0f },                 // Mel'jarak: Zar'thik Battle-Menders (heal)
        // Terrace of Endless Spring
        { 996, 60586, { 60646 }, Who::Dps, 60.0f },                  // Asani: Cleansing Waters (heal the elders)
        { 996, 62442, { 62969 }, Who::Dps, 60.0f },                  // Tsulong: Embodied Terror
    };

    bool RoleMatches(Who who, bool tank, bool healer)
    {
        switch (who)
        {
            case Who::Tank: return tank;
            case Who::Dps:  return !tank && !healer;
            case Who::All:  return !healer;
        }
        return false;
    }

    bool Usable(Player* bot, Creature* c)
    {
        return c && c->IsAlive() && c->IsInWorld() && !c->IsInEvadeMode() && bot->IsValidAttackTarget(c)
            && !BotEncounters::IsDamageImmune(c);
    }

    // Damage dealers focus the weakest; the tank takes the nearest that is not on him.
    Unit* PickAdd(Player* bot, KillFirst const& rule, bool tank)
    {
        for (uint32 entry : rule.adds)
        {
            std::list<Creature*> found;
            bot->GetCreatureListWithEntryInGrid(found, entry, rule.range);
            Creature* best = nullptr;
            for (Creature* c : found)
            {
                if (!Usable(bot, c))
                    continue;
                if (tank && rule.who == Who::Tank && c->GetVictim() == bot)
                    continue;
                if (!best)
                    best = c;
                else if (tank ? bot->GetDistance(c) < bot->GetDistance(best) : c->GetHealthPct() < best->GetHealthPct())
                    best = c;
            }
            if (best)
                return best;
        }
        return nullptr;
    }

    // Something else of the fight: a hostile in combat with the bot's group, nearest first.
    Unit* PickInsteadOfImmune(Player* bot, Unit* immune)
    {
        Skyfire::AnyUnfriendlyUnitInObjectRangeCheck check(bot, bot, 40.0f);
        std::list<Unit*> units;
        Skyfire::UnitListSearcher<Skyfire::AnyUnfriendlyUnitInObjectRangeCheck> searcher(bot, units, check);
        bot->VisitNearbyObject(40.0f, searcher);
        Unit* best = nullptr;
        for (Unit* u : units)
        {
            if (u == immune || u->GetTypeId() != TypeID::TYPEID_UNIT || !u->IsInCombat())
                continue;
            if (!Usable(bot, u->ToCreature()))
                continue;
            if (!best || bot->GetDistance(u) < bot->GetDistance(best))
                best = u;
        }
        return best;
    }
}

bool BotEncounters::IsDamageImmune(Unit const* unit)
{
    return unit && unit->IsImmunedToDamage(SPELL_SCHOOL_MASK_NORMAL)
        && unit->IsImmunedToDamage(SPELL_SCHOOL_MASK_FIRE) && unit->IsImmunedToDamage(SPELL_SCHOOL_MASK_SHADOW);
}

Unit* BotEncounters::PickTarget(Player* bot, bool tank, bool healer)
{
    if (!bot || !bot->IsAlive() || !bot->IsInCombat() || healer)
        return nullptr;
    Map* map = bot->GetMap();
    if (!map || !map->IsDungeon())
        return nullptr;

    uint32 const mapId = bot->GetMapId();
    for (KillFirst const& rule : KILL_FIRST)
    {
        if (rule.map != mapId || !RoleMatches(rule.who, tank, healer))
            continue;
        if (rule.boss)
        {
            Creature* boss = bot->FindNearestCreature(rule.boss, 100.0f, true);
            if (!boss || !boss->IsInCombat())
                continue;
        }
        if (Unit* add = PickAdd(bot, rule, tank))
            return add;
    }

    // A target in a bubble or a phase shield: hit something else of the fight meanwhile.
    Unit* victim = bot->GetVictim();
    if (victim && victim->IsAlive() && IsDamageImmune(victim))
        return PickInsteadOfImmune(bot, victim);
    return nullptr;
}
