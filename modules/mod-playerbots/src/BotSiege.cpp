/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Aiming the siege weapons follows ProjectSkyFire-Modules/mod-playerbots (GPL v3).
*/

#include "BotSiege.h"
#include "Creature.h"
#include "Log.h"
#include "Map.h"
#include "Player.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "Vehicle.h"
#include "WorldSession.h"
#include <cmath>

namespace
{
    constexpr float SIEGE_SHOT_SPEED = 30.0f;
}

bool BotSiege::CanBoard(Player* bot, Creature* vehicle)
{
    return vehicle && vehicle->IsAlive() && vehicle->GetVehicleKit() && vehicle->GetVehicleKit()->HasEmptySeat(0)
        && !vehicle->GetCharmerGUID() && bot->IsFriendlyTo(vehicle)
        && !vehicle->HasFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NOT_SELECTABLE | UNIT_FLAG_NON_ATTACKABLE);
}

bool BotSiege::SiegeCast(Creature* vehicle, uint32 spellId, WorldObject* target, float minRange, float maxRange)
{
    SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId);
    if (!info || vehicle->HasSpellCooldown(spellId) || vehicle->IsNonMeleeSpellCasted(false))
        return false;
    float const distance = vehicle->GetExactDist(target);
    // The gate's own collision is in the line to it.
    if (distance < minRange || distance > maxRange || (target->ToUnit() && !vehicle->IsWithinLOSInMap(target)))
        return false;

    vehicle->StopMoving();
    vehicle->SetInFront(target);
    SpellCastTargets targets;
    targets.SetSrc(*vehicle);
    targets.SetDst(*target);
    if (info->HasTargetType(TARGET_DEST_TRAJ))
    {
        targets.SetElevation(std::atan2(target->GetPositionZ() - vehicle->GetPositionZ(), vehicle->GetExactDist2d(target)) + 0.25f);
        targets.SetSpeed(SIEGE_SHOT_SPEED);
    }
    Spell* spell = new Spell(vehicle, info, TRIGGERED_NONE);
    spell->m_targets = targets;
    SpellCastResult const result = spell->CheckPetCast(nullptr);
    if (result != SpellCastResult::SPELL_CAST_OK)
    {
        SF_LOG_DEBUG("modules", "[mod-playerbots] Siege weapon: spell %u fails with %u at %.0f yd.", spellId, uint32(result), distance);
        spell->finish(false);
        delete spell;
        return false;
    }
    spell->prepare(&spell->m_targets);
    vehicle->AddCreatureSpellCooldown(spellId);
    return true;
}

uint32 BotSiege::BotSlot(Player const* bot)
{
    uint32 slot = 0;
    Map::PlayerList const& players = bot->GetMap()->GetPlayers();
    for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        if (Player const* player = itr->GetSource())
            if (player->GetTeamId() == bot->GetTeamId() && player->GetGUID() < bot->GetGUID()
                && player->GetSession() && player->GetSession()->IsBot())
                ++slot;
    return slot;
}
