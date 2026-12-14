/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight: combat log capture for test characters (Farsight test runner).
* Off unless Farsight.CombatLog.Enable = 1 (DEV realm only), and then only while
* a capture is running, for at most 20 characters and their pets/totems.
* Aggregates what the combat log tells clients (UnitScript::OnCombatLog) per
* character, direction, kind and spell. Reads only; never changes game state.
*/

#ifndef MOD_FARSIGHT_COMBAT_H
#define MOD_FARSIGHT_COMBAT_H

#include "Define.h"

#include <atomic>
#include <map>
#include <mutex>
#include <string>
#include <string_view>
#include <tuple>
#include <unordered_set>
#include <utility>

class Unit;
struct CombatLogEntry;

namespace Farsight
{
    class CombatLog
    {
    public:
        static constexpr size_t MaxTracked = 20;
        static constexpr size_t MaxRows = 2000;
        static constexpr size_t MaxTargets = 500;

        bool Running() const { return _running.load(std::memory_order_relaxed); }

        // Any thread (map update threads included).
        void Record(Unit* source, Unit* target, CombatLogEntry const& entry);

        // HTTP thread. GET /v1/combat[/start|/stop]: status code and JSON body.
        std::pair<int, std::string> Handle(std::string_view path, std::string_view query, bool enabled);
        void Clear();

    private:
        struct Row
        {
            uint32 school = 0;
            uint64 count = 0, hits = 0, crits = 0, misses = 0, periodic = 0;
            uint64 amount = 0, over = 0, absorb = 0, resist = 0, block = 0, max = 0;
        };
        struct Actor
        {
            uint64 first = 0, last = 0;   // ms of the first and last line this character (or its pet) caused
        };
        struct Target
        {
            uint32 entry = 0;
            bool player = false;
            uint64 first = 0, last = 0, damage = 0;
            uint64 killed = 0;        // ms of the killing blow (a line with overkill), 0 if none seen
            uint32 killedBy = 0;      // tracked character (or its pet) that dealt it
            bool killedByPet = false;
        };
        // actor guid, "done"/"taken", kind, spell, by pet, attack type (melee), miss type
        using Key = std::tuple<uint32, uint8, uint8, uint32, bool, uint8, uint32>;

        std::string SummaryJson(bool lockedAlready);
        bool Expired(uint64 now) const;

        std::atomic<bool> _running{ false };
        mutable std::mutex _lock;
        std::unordered_set<uint32> _tracked;
        uint64 _started = 0, _stopped = 0, _maxMs = 0;
        uint64 _dropped = 0;
        std::map<Key, Row> _rows;
        std::map<uint32, Actor> _actors;
        std::map<uint32, Target> _targets;   // target low guid (creatures and players hit by tracked characters)
    };
}

#endif
