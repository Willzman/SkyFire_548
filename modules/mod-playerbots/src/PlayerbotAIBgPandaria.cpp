/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - the battlegrounds of Mists of Pandaria.
*
* Temple of Kotmogu: whoever is nearest fetches a free orb and holds it in the middle, where
* it pays most; the others guard the own carriers or hunt the enemy's.
* Silvershard Mines: the carts are bases that move. The team planner (BotBgTeam.h) shares the
* bots out, and one sets the track switch so that the cart ends near the own side.
* Deepwind Gorge: the three mines are bases as well; a few bots go for the enemy's cart.
* The goals follow LoA-Pandaria-Playerbots' BgTacticsTOK/SM/DG (GPL v2).
*/

#include "PlayerbotAI.h"
#include "BotBgCalls.h"
#include "engine/BotMovement.h"
#include "rotations/BotRotation_Pvp.h"
#include "Battleground.h"
#include "Battlegrounds/Zones/BattlegroundDG.h"
#include "Battlegrounds/Zones/BattlegroundSM.h"
#include "Battlegrounds/Zones/BattlegroundVOP.h"
#include "Creature.h"
#include "DBCStores.h"
#include "GameObject.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "WorldSession.h"
#include <cmath>

namespace
{
    TeamId BgTeamOf(Player const* bot)
    {
        return bot->GetBGTeam() == ALLIANCE ? TEAM_ALLIANCE : TEAM_HORDE;
    }

    // Kotmogu: the sunken middle.
    float const CENTRE[3] = { 1783.5f, 1333.0f, 5.7f };
    float const CENTRE_SPOTS[4][2] = { { -9.0f, -9.0f }, { 9.0f, 9.0f }, { -9.0f, 9.0f }, { 9.0f, -9.0f } };

    // Silvershard: how near to a cart, and where to stand for a track switch (it is on the rails,
    // off the navmesh). From LoA-Pandaria-Playerbots.
    float const CART_NEAR = 9.0f;
    float const SWITCH_STAND[2][3] = { { 715.6f, 93.3f, 320.2f }, { 847.5f, 300.0f, 347.1f } };
    float const SWITCH_REACH = 90.0f;

    Creature* BgCreature(Battleground* bg, uint32 index)
    {
        return index < bg->BgCreatures.size() && bg->BgCreatures[index]
            ? bg->GetBgMap()->GetCreature(bg->BgCreatures[index]) : nullptr;
    }

    GameObject* UpObject(Battleground* bg, uint32 index)
    {
        GameObject* go = index < bg->BgObjects.size() && bg->BgObjects[index]
            ? bg->GetBgMap()->GetGameObject(bg->BgObjects[index]) : nullptr;
        return go && go->IsInWorld() && go->isSpawned() ? go : nullptr;
    }

    BattlegroundVOP* TempleOf(Battleground* bg)
    {
        return bg->GetTypeID(true) == BattlegroundTypeId::BATTLEGROUND_VOP ? static_cast<BattlegroundVOP*>(bg) : nullptr;
    }

    // A player of the battleground, when it can be walked to.
    Player* OnField(Player const* bot, uint64 guid)
    {
        Player* player = guid ? ObjectAccessor::GetPlayer(*bot, guid) : nullptr;
        return player && player->IsInWorld() && player->IsAlive() && player->GetMap() == bot->GetMap() ? player : nullptr;
    }
}

// --- Temple of Kotmogu ---

// The free orb this bot is to fetch, if any.
GameObject* PlayerbotAI::KotmoguOrbFor(Battleground* bg) const
{
    if (!TempleOf(bg) || BotRotation::CarriesFlag(_bot))
        return nullptr;
    std::vector<GameObject*> orbs;
    std::vector<BotBgTeam::Spot> places;
    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
        if (GameObject* go = UpObject(bg, BG_VOP_OBJECT_ORB_1 + orb))
        {
            orbs.push_back(go);
            places.push_back({ go->GetPositionX(), go->GetPositionY() });
        }
    if (orbs.empty())
        return nullptr;

    // Healers keep the carriers alive instead: only when nobody else is left.
    int me = -1;
    std::vector<BotBgTeam::Spot> mates;
    for (bool const healers : { false, true })
    {
        Map::PlayerList const& players = _bot->GetMap()->GetPlayers();
        for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        {
            Player* player = itr->GetSource();
            if (!player || !player->IsAlive() || player->GetBGTeam() != _bot->GetBGTeam()
                || BotRotation::CarriesFlag(player) || BotRotation::IsHealerSpec(player) != healers)
                continue;
            // A player does as he likes; he counts where he stands at an orb already.
            if (player != _bot && !player->GetSession()->IsBot())
            {
                bool there = false;
                for (GameObject* go : orbs)
                    there |= player->GetDistance(go) <= 8.0f;
                if (!there)
                    continue;
            }
            if (player == _bot)
                me = int(mates.size());
            mates.push_back({ player->GetPositionX(), player->GetPositionY() });
        }
        if (!mates.empty())
            break;
    }
    if (me < 0)
        return nullptr;
    std::vector<int> const taker = BotBgTeam::ShareOrbs(places, mates);
    for (size_t orb = 0; orb < orbs.size(); ++orb)
        if (taker[orb] == me)
            return orbs[orb];
    return nullptr;
}

bool PlayerbotAI::HandleKotmoguCarrier(Battleground* bg, uint32 elapsed)
{
    BattlegroundVOP* temple = TempleOf(bg);
    if (!temple)
        return false;
    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
    {
        if (temple->GetOrbKeeper(orb) != _bot->GetGUID())
            continue;
        float const x = CENTRE[0] + CENTRE_SPOTS[orb][0], y = CENTRE[1] + CENTRE_SPOTS[orb][1];
        // In the middle it fights; it does not chase anyone out of it.
        if (_bot->GetExactDist2d(CENTRE[0], CENTRE[1]) <= 28.0f)
            return false;
        BotRotation::TryCarrierActions(_bot);
        return BgMoveTo(x, y, CENTRE[2], elapsed);
    }
    return false;
}

bool PlayerbotAI::HandleKotmogu(Battleground* bg, uint32 elapsed)
{
    BattlegroundVOP* temple = TempleOf(bg);
    if (!temple)
        return false;
    if (BotRotation::CarriesFlag(_bot))
    {
        if (_bot->GetExactDist2d(CENTRE[0], CENTRE[1]) <= 16.0f)
            return BgHold();
        return BgMoveTo(CENTRE[0], CENTRE[1], CENTRE[2], elapsed);
    }

    if (GameObject* orb = KotmoguOrbFor(bg))
        return BgUseObject(orb, elapsed);

    float x, y, z;
    if (BotBgCalls::CalledTo(_bot, x, y, z))
        return _bot->GetExactDist(x, y, z) <= 12.0f ? BgHold() : BgMoveTo(x, y, z, elapsed);

    Player* own = nullptr;
    Player* foe = nullptr;
    for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
        if (Player* keeper = OnField(_bot, temple->GetOrbKeeper(orb)))
        {
            Player*& nearest = keeper->GetBGTeam() == _bot->GetBGTeam() ? own : foe;
            if (!nearest || _bot->GetDistance(keeper) < _bot->GetDistance(nearest))
                nearest = keeper;
        }

    uint32 teamSize = 0;
    bool const hunter = !BotRotation::IsHealerSpec(_bot)
        && BgTeamSlot(teamSize) * 5 % 6 < BotBgTeam::HuntersInSix(BotBgCalls::StyleOf(_bot));
    if (foe && (hunter || !own))
        return BgMoveTo(foe->GetPositionX(), foe->GetPositionY(), foe->GetPositionZ(), elapsed);
    if (own)
    {
        if (_bot->GetDistance(own) <= 10.0f)
            return BgHold();
        return BgMoveTo(own->GetPositionX(), own->GetPositionY(), own->GetPositionZ(), elapsed);
    }
    if (_bot->GetExactDist2d(CENTRE[0], CENTRE[1]) <= 15.0f)
        return false; // nobody has anything: look for a fight
    return BgMoveTo(CENTRE[0], CENTRE[1], CENTRE[2], elapsed);
}

// --- Silvershard Mines ---

bool PlayerbotAI::HandleSilvershard(Battleground* bg, uint32 elapsed)
{
    std::vector<BotBgTeam::Base> bases;
    int const mine = BotBgCalls::BaseFor(_bot, bg, bases);
    if (mine < 0)
        return false;

    // The east cart ends in the lava depot (the Horde's side) when its switch is open, else in the
    // diamond depot; the north cart in the diamond depot when open, else in the troll one.
    bool const alliance = BgTeamOf(_bot) == TEAM_ALLIANCE;
    for (uint32 track = 0; track < 2; ++track)
    {
        Creature* lever = BgCreature(bg, track ? SM_TRACK_SWITCH_NORTH : SM_TRACK_SWITCH_EAST);
        Creature* cart = BgCreature(bg, track ? NPC_SM_MINE_CART_3 : NPC_SM_MINE_CART_1);
        if (!lever || !cart || lever->HasAura(BG_SM_PREVENTION_AURA))
            continue;
        // Past the fork the way is fixed.
        bool const before = track ? cart->GetPositionX() < 835.5f && cart->GetPositionY() < 299.5f
            : cart->GetPositionY() > 116.0f && cart->GetPositionX() < 760.0f;
        if (!before || lever->HasAura(BG_SM_TRACK_SWITCH_OPENED) == (track ? alliance : !alliance))
            continue;
        // Whoever goes with that cart and is nearest; it passes here anyway.
        if (mine != (track ? 2 : 0) || _bot->GetDistance(lever) > SWITCH_REACH || !IsNearestMateTo(lever))
            continue;
        if (_bot->GetExactDist2d(lever) <= 11.0f)
            return BgUseCreature(lever, 12.0f, elapsed);
        return BgMoveTo(SWITCH_STAND[track][0], SWITCH_STAND[track][1], SWITCH_STAND[track][2], elapsed);
    }

    Creature* cart = BgCreature(bg, BG_SM_CartTypes[mine]);
    if (!cart)
        return BgMoveTo(BG_SM_StartPos[mine][0], BG_SM_StartPos[mine][1], BG_SM_StartPos[mine][2], elapsed);
    // It is held by being near it, and it rolls on.
    if (_bot->GetDistance(cart) <= CART_NEAR)
        return BgHoldPost(elapsed);
    return BgMoveTo(cart->GetPositionX(), cart->GetPositionY(), cart->GetPositionZ(), elapsed);
}

// --- Deepwind Gorge ---

bool PlayerbotAI::HandleDeepwindCarrier(Battleground* bg, uint32 elapsed)
{
    TeamId const team = BgTeamOf(_bot);
    if (bg->GetFlagPickerGUID(team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE) != _bot->GetGUID())
        return false;
    uint32 const triggerId = team == TEAM_ALLIANCE ? 9012 : 9013;
    AreaTriggerEntry const* trigger = sAreaTriggerStore.LookupEntry(triggerId);
    if (!trigger)
        return false;
    if (IsInsideAreaTrigger(trigger))
    {
        bg->HandleAreaTrigger(_bot, triggerId);
        return true;
    }
    BotRotation::TryCarrierActions(_bot);
    return BgMoveTo(trigger->x, trigger->y, trigger->z, elapsed);
}

bool PlayerbotAI::HandleDeepwind(Battleground* bg, uint32 elapsed)
{
    TeamId const team = BgTeamOf(_bot);
    TeamId const foe = team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE;
    BotBgCalls::WatchFlags(_bot, bg);

    // A cart on the ground goes home by itself after ten seconds: only when it is near.
    for (TeamId const side : { team, foe })
        if (GameObject* cart = UpObject(bg, BG_DG_OBJECT_CART_ALLY_GROUND + side))
            if (_bot->GetDistance(cart) <= 60.0f)
                return BgUseObject(cart, elapsed);

    std::vector<BotBgTeam::Base> bases;
    int const mine = BotBgCalls::BaseFor(_bot, bg, bases);

    // Someone has the own cart: those near the way he takes stop him.
    if (Player* thief = OnField(_bot, bg->GetFlagPickerGUID(team)))
        if (_bot->GetDistance(thief) <= 120.0f)
            return BgMoveTo(thief->GetPositionX(), thief->GetPositionY(), thief->GetPositionZ(), elapsed);

    if (BotBgCalls::IsRaider(_bot))
    {
        if (Player* carrier = OnField(_bot, bg->GetFlagPickerGUID(foe)))
        {
            if (_bot->GetDistance(carrier) <= 10.0f)
                return BgHold();
            return BgMoveTo(carrier->GetPositionX(), carrier->GetPositionY(), carrier->GetPositionZ(), elapsed);
        }
        if (GameObject* cart = UpObject(bg, BG_DG_OBJECT_CART_ALLIANCE + foe))
            return BgUseObject(cart, elapsed);
        return false;
    }

    if (mine < 0)
        return false;
    Creature* banner = BgCreature(bg, BG_DG_OBJECT_CAPT_POINT_START + uint32(mine));
    if (!banner)
        return false;
    return BgPlayBase(banner, BotBgTeam::Holding(bases[mine]),
        [&] { return BgUseCreature(banner, INTERACTION_DISTANCE - 1.0f, elapsed); }, elapsed);
}
