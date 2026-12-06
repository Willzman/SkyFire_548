/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - flight paths.
*
* Idea from AzerothCore mod-playerbots (TaxiAction, RememberTaxiAction and the
* taxi routing in TravelMgr; GPL v2); written for the 5.4.8 core. A bot learns
* a flight point when it passes its flight master, as a player does by talking
* to one. For a long trip on the same map it flies between the known flight
* points nearest to it and to the destination instead of teleporting, so the
* flight masters, the routes and their prices get used like a player uses them.
*/

#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#include "BotFindings.h"
#include "CellImpl.h"
#include "Creature.h"
#include "DBCStores.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Log.h"
#include "MotionMaster.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "Timer.h"

#include <deque>
#include <sstream>
#include <map>

namespace
{
    // Farthest the bot walks to the flight master it starts from.
    constexpr float BOT_TAXI_START_REACH = 500.0f;
    // Farthest a flight point may be from where the bot is going.
    constexpr float BOT_TAXI_END_REACH = 600.0f;
    // A flight must save at least this share of the distance to be worth it.
    constexpr float BOT_TAXI_MIN_SAVING = 0.4f;
    // Within this range of the flight point, look for its flight master.
    constexpr float BOT_TAXI_MASTER_SEARCH = 40.0f;
    // A bot this close to a flight master learns its flight point.
    constexpr float BOT_TAXI_DISCOVER_RANGE = 10.0f;
    constexpr uint32 BOT_TAXI_DISCOVER_INTERVAL = 5 * IN_MILLISECONDS;
    // A plan not flown by then (fights on the way, no path) is dropped.
    constexpr uint32 BOT_TAXI_PLAN_MS = 5 * MINUTE * IN_MILLISECONDS;

    // The core's ObjectMgr::GetNearestTaxiNode test: on the taxi network, with a mount
    // for the bot's team (or the death knight flight).
    bool NodeUsable(uint32 nodeId, TaxiNodesEntry const* node, uint32 team)
    {
        if (!node || (!node->MountCreatureID[team == ALLIANCE ? 1 : 0] && node->MountCreatureID[0] != 32981))
            return false;
        uint8 const field = uint8((nodeId - 1) / 8);
        uint32 const submask = 1 << ((nodeId - 1) % 8);
        return (sTaxiNodesMask[field] & submask) != 0;
    }

    // Nearest flight point the bot knows on a map, no farther than maxDist.
    uint32 NearestKnownNode(Player* bot, uint32 mapId, float x, float y, float z, float maxDist)
    {
        uint32 best = 0;
        float bestDist = maxDist * maxDist;
        for (uint32 i = 1; i < sTaxiNodesStore.GetNumRows(); ++i)
        {
            TaxiNodesEntry const* node = sTaxiNodesStore.LookupEntry(i);
            if (!node || node->map_id != mapId || !NodeUsable(i, node, bot->GetTeam())
                || !bot->m_taxi.IsTaximaskNodeKnown(i))
                continue;
            float const dx = node->x - x;
            float const dy = node->y - y;
            float const dz = node->z - z;
            float const dist = dx * dx + dy * dy + dz * dz;
            if (dist < bestDist)
            {
                bestDist = dist;
                best = i;
            }
        }
        return best;
    }

    // Fewest-hops route over flight points the bot knows (the client works the route
    // out for a player; the core only flies a given list of nodes).
    std::vector<uint32> Route(Player* bot, uint32 from, uint32 to)
    {
        std::map<uint32, uint32> cameFrom;
        std::deque<uint32> open;
        cameFrom[from] = 0;
        open.push_back(from);
        while (!open.empty())
        {
            uint32 const node = open.front();
            open.pop_front();
            if (node == to)
                break;
            auto const paths = sTaxiPathSetBySource.find(node);
            if (paths == sTaxiPathSetBySource.end())
                continue;
            for (auto const& path : paths->second)
            {
                uint32 const next = path.first;
                if (cameFrom.count(next) || !bot->m_taxi.IsTaximaskNodeKnown(next))
                    continue;
                if (!NodeUsable(next, sTaxiNodesStore.LookupEntry(next), bot->GetTeam()))
                    continue;
                cameFrom[next] = node;
                open.push_back(next);
            }
        }
        std::vector<uint32> route;
        if (!cameFrom.count(to))
            return route;
        for (uint32 node = to; node; node = cameFrom[node])
            route.insert(route.begin(), node);
        return route;
    }

    class FlightMasterCheck
    {
    public:
        FlightMasterCheck(Player* bot, float range) : _bot(bot), _range(range) { }
        bool operator()(Creature* c)
        {
            if (!c->IsAlive() || !c->HasFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_FLIGHTMASTER)
                || !_bot->IsWithinDistInMap(c, _range) || _bot->IsHostileTo(c) || !_bot->CanSeeOrDetect(c))
                return false;
            _range = _bot->GetDistance(c);
            return true;
        }
    private:
        Player* _bot;
        float _range;
    };

    Creature* NearestFlightMaster(Player* bot, float range)
    {
        Creature* master = nullptr;
        FlightMasterCheck check(bot, range);
        Skyfire::CreatureLastSearcher<FlightMasterCheck> searcher(bot, master, check);
        bot->VisitNearbyObject(range, searcher);
        return master;
    }
}

void PlayerbotAI::DiscoverNearbyFlightMaster()
{
    if (!_bot || _bot->IsInCombat() || _bot->IsInFlight() || !sPlayerbotMgr->UseFlightPaths())
        return;
    uint32 const now = getMSTime();
    if (int32(_taxiDiscoverMs - now) > 0)
        return;
    _taxiDiscoverMs = now + BOT_TAXI_DISCOVER_INTERVAL;

    Creature* master = NearestFlightMaster(_bot, BOT_TAXI_DISCOVER_RANGE);
    if (!master)
        return;
    uint32 const node = sObjectMgr->GetNearestTaxiNode(master->GetPositionX(), master->GetPositionY(),
        master->GetPositionZ(), master->GetMapId(), _bot->GetTeam());
    if (node && _bot->m_taxi.SetTaximaskNode(node))
        SF_LOG_DEBUG("modules", "[mod-playerbots] %s learned flight point %u at %s.",
            _bot->GetName().c_str(), node, master->GetName().c_str());
}

void PlayerbotAI::JoinLeaderFlight(Player* leader)
{
    if (!leader || !_bot || _bot->IsInFlight() || _bot->IsInCombat() || _bot->GetTransport()
        || leader->GetMap() != _bot->GetMap())
        return;
    // One try every few seconds while the leader is in the air.
    uint32 const now = getMSTime();
    if (_leaderFlightJoinAt && getMSTimeDiff(_leaderFlightJoinAt, now) < BOT_TAXI_DISCOVER_INTERVAL)
        return;
    _leaderFlightJoinAt = now;

    // Only while the leader is still near the flight master the bot stands by.
    if (!_bot->IsWithinDistInMap(leader, 80.0f))
        return;
    Creature* master = NearestFlightMaster(_bot, BOT_TAXI_MASTER_SEARCH);
    if (!master)
        return;

    // The leader's whole route, current leg first ("source next ... last").
    std::vector<uint32> nodes;
    std::istringstream route(leader->m_taxi.SaveTaxiDestinationsToString());
    for (uint32 node; route >> node; )
        nodes.push_back(node);
    if (nodes.size() < 2)
        return;
    // The bot starts from this flight master's node, which may be the leader's source.
    uint32 const here = sObjectMgr->GetNearestTaxiNode(master->GetPositionX(), master->GetPositionY(),
        master->GetPositionZ(), master->GetMapId(), _bot->GetTeam());
    if (!here || here == nodes.back())
        return;
    nodes.front() = here;
    // A route the leader knows is one the bot rides along on.
    for (uint32 node : nodes)
        _bot->m_taxi.SetTaximaskNode(node);

    _taxiPlan.active = false;
    ClearTravelDestination();
    if (_bot->IsMounted())
        _bot->Dismount();
    _bot->RemoveAurasByType(SPELL_AURA_MOUNTED);
    // Pay like a player; a bot short of gold still comes along.
    if (_bot->ActivateTaxiPathTo(nodes, master) || _bot->ActivateTaxiPathTo(nodes, master, 0, true))
        SF_LOG_DEBUG("modules", "[mod-playerbots] %s followed %s onto a flight (node %u to %u).",
            _bot->GetName().c_str(), leader->GetName().c_str(), nodes.front(), nodes.back());
}

bool PlayerbotAI::PlanFlight(uint32 mapId, float x, float y, float z)
{
    if (!_bot || _clientControlled || _bot->GetGroup() || IsQuestTesting() || !sPlayerbotMgr->UseFlightPaths())
        return false;
    if (_bot->GetMapId() != mapId || _bot->IsInFlight() || _bot->GetTransport())
        return false;
    if (IsHeldAwayFrom(mapId, x, y))
        return false;

    float const direct = _bot->GetExactDist(x, y, z);
    uint32 const from = NearestKnownNode(_bot, mapId, _bot->GetPositionX(), _bot->GetPositionY(),
        _bot->GetPositionZ(), BOT_TAXI_START_REACH);
    uint32 const to = NearestKnownNode(_bot, mapId, x, y, z, BOT_TAXI_END_REACH);
    if (!from || !to || from == to)
        return false;

    TaxiNodesEntry const* start = sTaxiNodesStore.LookupEntry(from);
    TaxiNodesEntry const* end = sTaxiNodesStore.LookupEntry(to);
    float const walk = _bot->GetExactDist(start->x, start->y, start->z)
        + std::sqrt((end->x - x) * (end->x - x) + (end->y - y) * (end->y - y) + (end->z - z) * (end->z - z));
    if (walk > direct * (1.0f - BOT_TAXI_MIN_SAVING))
        return false;

    std::vector<uint32> route = Route(_bot, from, to);
    if (route.size() < 2)
        return false;
    if (!SetTravelDestination(mapId, start->x, start->y, start->z))
        return false;

    _taxiPlan.active = true;
    _taxiPlan.nodes = std::move(route);
    _taxiPlan.mapId = mapId;
    _taxiPlan.x = x;
    _taxiPlan.y = y;
    _taxiPlan.z = z;
    _taxiPlan.until = getMSTime() + BOT_TAXI_PLAN_MS;
    SF_LOG_DEBUG("modules", "[mod-playerbots] %s plans a flight from node %u to %u (%u hops) for a %.0f yd trip.",
        _bot->GetName().c_str(), from, to, uint32(_taxiPlan.nodes.size() - 1), direct);
    return true;
}

void PlayerbotAI::CancelFlightPlan(bool teleportInstead)
{
    if (!_taxiPlan.active)
        return;
    _taxiPlan.active = false;
    ClearTravelDestination();
    if (!teleportInstead || _bot->GetMapId() != _taxiPlan.mapId)
        return;
    // As the bot would have travelled without flight paths.
    _pendingTeleport.mapId = _taxiPlan.mapId;
    _pendingTeleport.x = _taxiPlan.x;
    _pendingTeleport.y = _taxiPlan.y;
    _pendingTeleport.z = _taxiPlan.z;
    _pendingTeleport.active = true;
}

bool PlayerbotAI::UpdateFlightPlan()
{
    if (!_taxiPlan.active || !_bot)
        return false;
    if (_bot->IsInFlight())
        return true;
    if (_bot->IsInCombat() || !_bot->getAttackers().empty())
        return false;
    if (int32(_taxiPlan.until - getMSTime()) <= 0 || _bot->GetMapId() != _taxiPlan.mapId)
    {
        CancelFlightPlan(false);
        return false;
    }

    TaxiNodesEntry const* start = sTaxiNodesStore.LookupEntry(_taxiPlan.nodes.front());
    if (!start)
    {
        CancelFlightPlan(true);
        return false;
    }
    if (_bot->GetExactDist(start->x, start->y, start->z) > BOT_TAXI_MASTER_SEARCH)
    {
        // A fight on the way cleared the trip to the flight master: set it again.
        if (!HasTravelDestination() && !SetTravelDestination(_taxiPlan.mapId, start->x, start->y, start->z))
            CancelFlightPlan(true);
        return false;
    }

    Creature* master = NearestFlightMaster(_bot, BOT_TAXI_MASTER_SEARCH);
    if (!master)
    {
        sBotFindings->RecordAt(BotFindingType::BadPosition, _bot, start->x, start->y, start->z,
            "flight point with no flight master the bot can see nearby", int32(_taxiPlan.mapId));
        CancelFlightPlan(true);
        return true;
    }
    if (!_bot->IsWithinDistInMap(master, INTERACTION_DISTANCE))
    {
        if (!HasTravelDestination())
            SetTravelDestination(master->GetMapId(), master->GetPositionX(), master->GetPositionY(), master->GetPositionZ());
        return false;
    }

    ClearTravelDestination();
    TryDismount();
    if (_bot->IsMounted() || _bot->IsNonMeleeSpellCasted(false))
        return true;

    std::vector<uint32> const nodes = _taxiPlan.nodes;
    uint64 const money = _bot->GetMoney();
    if (_bot->ActivateTaxiPathTo(nodes, master))
    {
        _taxiPlan.active = false;
        SF_LOG_DEBUG("modules", "[mod-playerbots] %s took a flight from %s (node %u to %u, paid %llu copper).",
            _bot->GetName().c_str(), master->GetName().c_str(), nodes.front(), nodes.back(),
            (unsigned long long)(money - _bot->GetMoney()));
        return true;
    }

    // Not enough money, or the core refused the route: travel as before.
    SF_LOG_DEBUG("modules", "[mod-playerbots] %s could not take a flight from %s (node %u to %u).",
        _bot->GetName().c_str(), master->GetName().c_str(), nodes.front(), nodes.back());
    CancelFlightPlan(true);
    return true;
}
