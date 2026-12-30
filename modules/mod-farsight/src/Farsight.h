/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight: read-only live world feed for the Farsight viewer.
*
* Threading:
*  - Snapshots are taken in WorldScript::OnUpdate, on the world thread, after
*    MapManager::Update has waited for every map update to finish. Only plain
*    values are copied out; no game pointers leave the world thread.
*  - Event hooks may run on the world thread or a map update thread. They copy
*    a few ids into a small JSON string and push it into a mutex-guarded buffer.
*  - The HTTP/WebSocket server runs on its own thread and only reads the
*    module's own copies.
*  - Every hook and every snapshot is timed. If the average cost per world tick
*    goes over Farsight.BudgetMsPerTick, the module slows down, then switches
*    itself off (it never writes anything, anywhere).
*/

#ifndef MOD_FARSIGHT_H
#define MOD_FARSIGHT_H

#include "Define.h"
#include "FarsightCombat.h"
#include "FarsightEvents.h"
#include "FarsightHttp.h"
#include "FarsightJson.h"

#include <atomic>
#include <chrono>
#include <deque>
#include <future>
#include <string_view>
#include <utility>
#include <memory>
#include <mutex>
#include <string>
#include <unordered_map>
#include <vector>

class Player;

namespace Farsight
{
    uint64 NowMs();

    struct Config
    {
        bool enable = false;
        std::string bindIp = "127.0.0.1";
        uint16 port = 8095;
        std::string token;
        uint32 snapshotIntervalMs = 1000;
        float creatureRadius = 60.0f;
        uint32 maxCreatures = 300;
        uint32 eventBufferSize = 10000;
        float budgetMsPerTick = 1.0f;
        uint32 maxClients = 8;
        bool spellCastEvents = false;
        std::vector<std::string> botAccountPrefixes;
        std::string testerBotAccountPrefix;
        bool combatLog = false;
    };

    struct AccountFlags
    {
        bool bot = false;
        bool testerBot = false;
    };

    class Core
    {
    public:
        static Core& Instance();

        // WorldScript entry points (world thread).
        void LoadConfig(bool reload);
        void Startup();
        void Shutdown();
        void Update(uint32 diff);

        // Hooks: cheap check first, everything else only when active.
        bool Active() const { return _active.load(std::memory_order_relaxed); }
        bool SpellCastEvents() const { return _spellCastEvents.load(std::memory_order_relaxed); }
        void AddHookCost(uint64 ns) { _hookNs.fetch_add(ns, std::memory_order_relaxed); }

        AccountFlags FlagsFor(Player const* player);

        // GET /v1/path (io thread): a navmesh path for an online character, computed by the world thread.
        std::pair<int, std::string> PathJson(std::string_view query);
        // GET /v1/units (io thread): live creatures near an online character (their in-map guids, which in
        // instances differ from the DB spawn guid), from the world thread. Same queue as /v1/path.
        std::pair<int, std::string> UnitsJson(std::string_view query);
        // GET /v1/player (io thread): one online character's live stats (spell power, attack power, ratings),
        // equipment and bags, and the state of the quests asked for, from the world thread. Same queue.
        std::pair<int, std::string> PlayerJson(std::string_view query);

        CombatLog& Combat() { return _combat; }

        // Adds one event: {"v":1,"kind":"event","seq":..,"t":..,"realm":..,"type":..,<fields>}.
        template<class Fields>
        void Emit(char const* type, Fields&& fields)
        {
            uint32 const realm = _realm;
            auto json = _events.Push([&](uint64_t seq)
            {
                std::string out;
                out.reserve(192);
                JsonWriter w(out);
                w.BeginObject();
                w.Key("v").Value(1);
                w.Key("kind").Value("event");
                w.Key("seq").Value(seq);
                w.Key("t").Value(NowMs());
                w.Key("realm").Value(realm);
                w.Key("type").Value(type);
                fields(w);
                w.EndObject();
                return out;
            });
            _http.PublishEvent(std::move(json));
        }

    private:
        Core();

        void StartHttp();
        void StopHttp();
        void Collect(uint32 diff);
        void RunPathJobs();

        struct PathJob
        {
            uint32 guid = 0;
            bool units = false;          // GET /v1/units: creatures around the character instead of a path
            bool objects = false;        // GET /v1/units?objects=1: game objects (chests, doors) instead of creatures
            bool player = false;         // GET /v1/player: the character's own live state
            std::vector<uint32> quests;  // GET /v1/player: quests to report (status, rewarded)
            uint32 entry = 0;
            float radius = 0;
            bool hasSrc = false;
            float sx = 0, sy = 0, sz = 0, x = 0, y = 0, z = 0;
            std::promise<std::pair<int, std::string>> done;
        };
        std::mutex _pathLock;
        std::deque<std::shared_ptr<PathJob>> _pathJobs;
        void RunUnitsJob(PathJob& job, Player* player);
        void RunPlayerJob(PathJob& job, Player* player);
        std::pair<int, std::string> QueueJob(std::shared_ptr<PathJob> const& job);
        void EvaluateBudget();
        void ApplyLevel();
        void Disable(std::string reason);
        std::string HealthJson() const;
        std::string EventsJson(uint64_t since, size_t limit) const;

        Config _cfg;
        uint32 _realm = 0;
        std::string _revision;
        std::string _branch;

        std::atomic<bool> _active{ false };
        std::atomic<bool> _spellCastEvents{ false };
        std::atomic<uint64> _hookNs{ 0 };

        EventBuffer _events;
        CombatLog _combat;
        std::atomic<bool> _combatEnabled{ false };
        HttpServer _http;

        // World thread only.
        uint32 _level = 0;               // 0 normal, 1 and 2 throttled
        uint32 _intervalMs = 1000;
        float _radius = 60.0f;
        uint32 _sinceSnapshotMs = 0;
        uint64 _snapshotSeq = 0;
        std::unordered_map<uint32, uint8> _lastLife;   // player guid -> LifeState

        uint64 _winTicks = 0;
        uint64 _winElapsedMs = 0;
        uint64 _winTotalNs = 0;
        uint64 _winHookNs = 0;
        uint64 _winCollectNs = 0;
        uint64 _winSnapshots = 0;
        uint64 _winMaxTickNs = 0;

        // Read by the HTTP thread.
        struct Health
        {
            std::string disabledReason;
            uint32 level = 0;
            uint32 intervalMs = 0;
            float radius = 0;
            uint32 maxCreatures = 0;
            float budgetMsPerTick = 0;
            uint32 eventCapacity = 0;
            double avgMsPerTick = 0;
            double hookMsPerTick = 0;
            double collectMsPerSnapshot = 0;
            double maxTickMs = 0;
            uint64 windowTicks = 0;
            uint64 snapshotSeq = 0;
            uint32 players = 0;
            uint32 creatures = 0;
            bool creaturesTruncated = false;
            uint32 uptime = 0;
        };
        mutable std::mutex _healthLock;
        Health _health;

        mutable std::mutex _accountLock;
        std::unordered_map<uint32, AccountFlags> _accountFlags;
    };

    // Times a hook and adds the cost to the budget.
    class ScopedCost
    {
    public:
        explicit ScopedCost(Core& core) : _core(core), _start(std::chrono::steady_clock::now()) { }
        ~ScopedCost()
        {
            _core.AddHookCost(uint64(std::chrono::duration_cast<std::chrono::nanoseconds>(
                std::chrono::steady_clock::now() - _start).count()));
        }

    private:
        Core& _core;
        std::chrono::steady_clock::time_point _start;
    };
}

#endif
