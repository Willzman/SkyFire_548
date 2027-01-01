/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - vehicles.
*
* Idea from AzerothCore mod-playerbots (VehicleActions: enter, leave and cast a
* vehicle spell; GPL v2), written for the 5.4.8 core and for quests. A bot in the
* driver's seat uses the vehicle's own spells on the quest's targets and on what
* attacks it, and drives toward them or toward the quest's site; a passenger
* sits out the ride the script gives it. A vehicle in which nothing happens for a
* while is left, so a bot no longer sits in one until the stuck rescue.
*/

#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#include "BotFindings.h"
#include "BotSpawnIndex.h"
#include "CellImpl.h"
#include "Creature.h"
#include "DBCStores.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Log.h"
#include "MotionMaster.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "Timer.h"
#include "Vehicle.h"

#include <unordered_set>

namespace
{
    // The AI tick (BotUpdateSchedule::Interval).
    constexpr uint32 BOT_VEHICLE_TICK = 500;
    // Driving with no target, no site and no quest progress this long: get out.
    constexpr uint32 BOT_VEHICLE_DRIVER_IDLE_MS = 90 * IN_MILLISECONDS;
    // A ride the bot does not drive that stands still this long: get out.
    constexpr uint32 BOT_VEHICLE_RIDE_IDLE_MS = 4 * MINUTE * IN_MILLISECONDS;
    constexpr float BOT_VEHICLE_TARGET_RANGE = 80.0f;
    // Farthest quest site a bot drives a vehicle to.
    constexpr float BOT_VEHICLE_SITE_RANGE = 400.0f;
    // The same when the quest's credit comes only by vehicle (Ace waits 494 yd from Izzy).
    constexpr float BOT_VEHICLE_CREDIT_RANGE = 1000.0f;
    constexpr float BOT_VEHICLE_SITE_ARRIVED = 20.0f;
    constexpr float BOT_VEHICLE_MOVED = 5.0f;
    constexpr uint32 BOT_VEHICLE_CAST_GAP_MS = 1500;
    // A spell with no range of its own is a melee one.
    constexpr float BOT_VEHICLE_MELEE_RANGE = 5.0f;

    class VehicleTargetCheck
    {
    public:
        VehicleTargetCheck(Unit* base, Player* bot, std::unordered_set<uint32> const& entries, float range)
            : _base(base), _bot(bot), _entries(entries), _range(range) { }

        bool operator()(Unit* u)
        {
            if (!u->IsAlive() || u == _base || u == _bot || !_base->IsWithinDistInMap(u, _range))
                return false;
            Creature const* creature = u->ToCreature();
            bool const wanted = (creature && _entries.count(creature->GetEntry()))
                || u->GetVictim() == _base || u->GetVictim() == _bot;
            if (!wanted || !(_base->IsValidAttackTarget(u) || _bot->IsValidAttackTarget(u)))
                return false;
            _range = _base->GetDistance(u);
            return true;
        }

    private:
        Unit* _base;
        Player* _bot;
        std::unordered_set<uint32> const& _entries;
        float _range;
    };

    // The best harmful spell of the vehicle that can hit the target from here; with
    // none, wantRange says how close the shortest one needs to be.
    SpellInfo const* PickVehicleSpell(Creature* base, Unit* target, float& wantRange)
    {
        wantRange = 0.0f;
        float const dist = base->GetDistance(target);
        for (uint8 i = 0; i < CREATURE_MAX_SPELLS; ++i)
        {
            uint32 const spellId = base->m_spells[i];
            SpellInfo const* info = spellId ? sSpellMgr->GetSpellInfo(spellId) : nullptr;
            if (!info || info->IsPassive() || info->IsPositive())
                continue;
            float maxRange = info->GetMaxRange(false, base);
            if (maxRange <= 0.0f)
                maxRange = BOT_VEHICLE_MELEE_RANGE;
            float const minRange = info->GetMinRange(false);
            if (dist > maxRange || dist < minRange)
            {
                if (dist > maxRange && (wantRange <= 0.0f || maxRange < wantRange))
                    wantRange = maxRange;
                continue;
            }
            if (base->HasSpellCooldown(spellId))
                continue;
            return info;
        }
        return nullptr;
    }

    void DriveTo(Unit* base, float x, float y, float z)
    {
        base->UpdateAllowedPositionZ(x, y, z);
        base->GetMotionMaster()->MovePoint(0, x, y, z);
    }
}

uint32 PlayerbotAI::QuestLogProgressSignature() const
{
    uint32 signature = 0;
    for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
        if (uint32 const questId = _bot->GetQuestSlotQuestId(slot))
            if (Quest const* quest = sObjectMgr->GetQuestTemplate(questId))
                signature = signature * 31 + QuestProgressSignature(quest)
                    + uint32(_bot->GetQuestStatus(questId));
    return signature;
}

bool PlayerbotAI::UpdateVehicle()
{
    Vehicle* vehicle = _bot ? _bot->GetVehicle() : nullptr;
    Unit* base = vehicle ? vehicle->GetBase() : nullptr;
    if (!base || _clientControlled)
    {
        _vehicleBaseGuid = 0;
        return false;
    }
    if (UpdateStrandVehicle() || UpdateIsleVehicle())
        return true;

    VehicleSeatEntry const* seat = vehicle->GetSeatForPassenger(_bot);
    bool const driver = seat && (seat->m_flags & VEHICLE_SEAT_FLAG_CAN_CONTROL);
    uint32 const signature = QuestLogProgressSignature();
    if (base->GetGUID() != _vehicleBaseGuid)
    {
        _vehicleBaseGuid = base->GetGUID();
        _vehicleIdleMs = 0;
        _vehicleCastMs = 0;
        _vehicleSignature = signature;
        _vehicleLastX = base->GetPositionX();
        _vehicleLastY = base->GetPositionY();
        SF_LOG_DEBUG("modules", "[mod-playerbots] %s is in vehicle %s (%s).", _bot->GetName().c_str(),
            base->GetName().c_str(), driver ? "driving" : "riding");
    }

    // Quest progress, or (for a ride) moving on, is the vehicle doing something.
    bool progress = signature != _vehicleSignature;
    _vehicleSignature = signature;
    if (base->GetExactDist2d(_vehicleLastX, _vehicleLastY) > BOT_VEHICLE_MOVED)
    {
        _vehicleLastX = base->GetPositionX();
        _vehicleLastY = base->GetPositionY();
        if (!driver)
            progress = true;
    }

    bool acted = false;
    Creature* baseCreature = base->ToCreature();
    if (driver && baseCreature)
    {
        std::unordered_set<uint32> entries;
        CollectQuestKillEntries(entries);
        Unit* target = nullptr;
        VehicleTargetCheck check(base, _bot, entries, BOT_VEHICLE_TARGET_RANGE);
        Skyfire::UnitLastSearcher<VehicleTargetCheck> searcher(base, target, check);
        base->VisitNearbyObject(BOT_VEHICLE_TARGET_RANGE, searcher);

        if (target)
        {
            float wantRange = 0.0f;
            uint32 const now = getMSTime();
            if (SpellInfo const* spell = PickVehicleSpell(baseCreature, target, wantRange))
            {
                acted = true;
                if (int32(_vehicleCastMs - now) <= 0)
                {
                    _vehicleCastMs = now + BOT_VEHICLE_CAST_GAP_MS;
                    base->StopMoving();
                    base->SetFacingToObject(target);
                    SpellCastTargets targets;
                    uint32 const mask = spell->GetExplicitTargetMask();
                    if (mask & TARGET_FLAG_DEST_LOCATION)
                        targets.SetDst(*target);
                    if ((mask & TARGET_FLAG_UNIT_MASK) || !(mask & TARGET_FLAG_DEST_LOCATION))
                        targets.SetUnitTarget(target);
                    base->CastSpell(targets, spell, nullptr, TRIGGERED_NONE);
                }
            }
            else if (wantRange > 0.0f)
            {
                // Drive into range of the shortest spell that is too short now.
                acted = true;
                if (base->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
                {
                    float x, y;
                    target->GetNearPoint2D(x, y, wantRange * 0.7f, target->GetAngle(base));
                    DriveTo(base, x, y, target->GetPositionZ());
                }
            }
        }

        // Nothing to shoot: drive to where the quest is (a site to reach, a place to burn).
        if (!acted)
        {
            for (uint8 slot = 0; slot < MAX_QUEST_LOG_SIZE && !acted; ++slot)
            {
                uint32 const questId = _bot->GetQuestSlotQuestId(slot);
                if (!questId || _bot->GetQuestStatus(questId) != QUEST_STATUS_INCOMPLETE)
                    continue;
                Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
                BotSpawn spawn;
                if (!quest || !FindObjectiveSpawn(quest, spawn) || spawn.mapId != base->GetMapId())
                    continue;
                bool credit = false;
                for (QuestObjective const* objective : quest->m_questObjectives)
                    credit |= objective && objective->Type == QUEST_OBJECTIVE_TYPE_NPC
                        && sBotSpawnIndex->IsVehicleCredit(uint32(objective->ObjectId));
                float const dist = base->GetExactDist2d(spawn.x, spawn.y);
                if (dist <= BOT_VEHICLE_SITE_ARRIVED
                    || dist > (credit ? BOT_VEHICLE_CREDIT_RANGE : BOT_VEHICLE_SITE_RANGE))
                    continue;
                acted = true;
                if (base->GetMotionMaster()->GetCurrentMovementGeneratorType() != POINT_MOTION_TYPE)
                    DriveTo(base, spawn.x, spawn.y, spawn.z);
            }
        }
    }

    if (progress || (driver && acted))
        _vehicleIdleMs = 0;
    else
        _vehicleIdleMs += BOT_VEHICLE_TICK;

    uint32 const idleLimit = driver ? BOT_VEHICLE_DRIVER_IDLE_MS : BOT_VEHICLE_RIDE_IDLE_MS;
    if (_vehicleIdleMs >= idleLimit)
    {
        _vehicleIdleMs = 0;
        if (seat && seat->CanEnterOrExit())
        {
            char note[200];
            snprintf(note, sizeof(note), "sat in vehicle %s (entry %u, %s) for %u s with nothing to do; left it",
                base->GetName().c_str(), base->GetEntry(), driver ? "driving" : "riding", idleLimit / IN_MILLISECONDS);
            sBotFindings->RecordAt(BotFindingType::Stuck, _bot, _bot->GetPositionX(), _bot->GetPositionY(),
                _bot->GetPositionZ(), note);
            _bot->ExitVehicle();
            _vehicleBaseGuid = 0;
            return true;
        }
        // A seat that cannot be left: the stuck rescue's teleport takes the bot out.
    }
    return true;
}
