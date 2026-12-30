/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "Farsight.h"
#include "FarsightSnapshot.h"

#include "AccountMgr.h"
#include "Bag.h"
#include "CellImpl.h"
#include "Config.h"
#include "Creature.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Group.h"
#include "Log.h"
#include "Map.h"
#include "PathGenerator.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "QuestDef.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "World.h"
#include "WorldSession.h"
#include "revision.h"

// mod-playerbots is optional: with it, bots' AI state goes in the feed (read-only accessor).
#if __has_include("PlayerbotMgr.h") && __has_include("PlayerbotAI.h")
#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#define FARSIGHT_WITH_PLAYERBOTS 1
#endif

#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdlib>
#include <list>
#include <sstream>
#include <unordered_set>
#include <vector>

namespace Farsight
{
    namespace
    {
        constexpr uint64 BudgetWindowMs = 10 * IN_MILLISECONDS;   // how often the budget is checked
        constexpr uint32 MaxLevel = 2;                              // above this the module switches off

        std::string ResolveConfigPath()
        {
            std::string mainConfig = sConfigMgr->GetFilename();
            std::string::size_type slash = mainConfig.find_last_of("/\\");
            std::string directory = (slash != std::string::npos) ? mainConfig.substr(0, slash + 1) : "";
            return directory + "farsight.conf";
        }

        std::string Upper(std::string s)
        {
            std::transform(s.begin(), s.end(), s.begin(), [](unsigned char c) { return char(std::toupper(c)); });
            return s;
        }

        std::vector<std::string> SplitList(std::string const& list)
        {
            std::vector<std::string> out;
            std::stringstream ss(list);
            std::string item;
            while (std::getline(ss, item, ','))
            {
                item.erase(std::remove_if(item.begin(), item.end(), [](unsigned char c) { return std::isspace(c); }), item.end());
                if (!item.empty())
                    out.push_back(Upper(item));
            }
            return out;
        }

        bool StartsWith(std::string const& s, std::string const& prefix)
        {
            return !prefix.empty() && s.size() >= prefix.size() && s.compare(0, prefix.size(), prefix) == 0;
        }

        // Creatures (alive or dead) within range of a player, same phase.
        struct CreatureInRange
        {
            WorldObject const* source;
            float range;
            bool operator()(Creature* c) const { return source->IsWithinDistInMap(c, range); }
        };

        LifeState LifeOf(Player const* player)
        {
            if (player->IsAlive())
                return LifeState::Alive;
            return player->HasFlag(PLAYER_FIELD_PLAYER_FLAGS, PLAYER_FLAGS_GHOST) ? LifeState::Ghost : LifeState::Dead;
        }

        uint32 CurrentSpellId(Player const* player)
        {
            for (CurrentSpellTypes type : { CURRENT_CHANNELED_SPELL, CURRENT_GENERIC_SPELL })
                if (Spell* spell = player->GetCurrentSpell(type))
                    if (spell->m_spellInfo)
                        return spell->m_spellInfo->Id;
            return 0;
        }
    }

    uint64 NowMs()
    {
        return uint64(std::chrono::duration_cast<std::chrono::milliseconds>(
            std::chrono::system_clock::now().time_since_epoch()).count());
    }

    Core& Core::Instance()
    {
        static Core instance;
        return instance;
    }

    Core::Core() : _http(HttpServer::Callbacks{
        [this] { return HealthJson(); },
        [this](uint64_t since, size_t limit) { return EventsJson(since, limit); },
        [this](std::string_view query) { return PathJson(query); },
        [this](std::string_view query) { return UnitsJson(query); },
        [this](std::string_view path, std::string_view query)
        {
            if (!Active())
                return std::pair<int, std::string>{ 503, R"({"error":"mod-farsight is not active"})" };
            return _combat.Handle(path, query, _combatEnabled.load());
        },
        [this](std::string_view query) { return PlayerJson(query); } })
    {
        _revision = _HASH;
        _branch = _BRANCH;
    }

    void Core::LoadConfig(bool reload)
    {
        std::string const path = ResolveConfigPath();
        if (!sConfigMgr->LoadMore(path.c_str()))
            SF_LOG_INFO("modules", "[mod-farsight] No '%s'; using defaults (module off).", path.c_str());

        Config cfg;
        cfg.enable = sConfigMgr->GetBoolDefault("Farsight.Enable", false);
        cfg.bindIp = sConfigMgr->GetStringDefault("Farsight.BindIP", "127.0.0.1");
        cfg.port = uint16(std::clamp(sConfigMgr->GetIntDefault("Farsight.Port", 8095), 1, 65535));
        cfg.token = sConfigMgr->GetStringDefault("Farsight.Token", "");
        cfg.snapshotIntervalMs = uint32(std::clamp(sConfigMgr->GetIntDefault("Farsight.SnapshotIntervalMs", 1000), 200, 60000));
        cfg.creatureRadius = std::clamp(sConfigMgr->GetFloatDefault("Farsight.CreatureRadius", 60.0f), 0.0f, 200.0f);
        cfg.maxCreatures = uint32(std::clamp(sConfigMgr->GetIntDefault("Farsight.MaxCreatures", 300), 0, 5000));
        cfg.eventBufferSize = uint32(std::clamp(sConfigMgr->GetIntDefault("Farsight.EventBufferSize", 10000), 100, 1000000));
        cfg.budgetMsPerTick = std::clamp(sConfigMgr->GetFloatDefault("Farsight.BudgetMsPerTick", 1.0f), 0.001f, 50.0f);
        cfg.maxClients = uint32(std::clamp(sConfigMgr->GetIntDefault("Farsight.MaxClients", 8), 1, 64));
        cfg.spellCastEvents = sConfigMgr->GetBoolDefault("Farsight.SpellCastEvents", false);
        cfg.botAccountPrefixes = SplitList(sConfigMgr->GetStringDefault("Farsight.BotAccountPrefixes", "RNDBOT,AHBOT"));
        cfg.testerBotAccountPrefix = Upper(sConfigMgr->GetStringDefault("Farsight.TesterBotAccountPrefix", "RNDBOTTEST"));
        cfg.combatLog = sConfigMgr->GetBoolDefault("Farsight.CombatLog.Enable", false);

        bool const httpChanged = cfg.bindIp != _cfg.bindIp || cfg.port != _cfg.port || cfg.token != _cfg.token
            || cfg.maxClients != _cfg.maxClients;

        _cfg = std::move(cfg);
        _realm = realmID;
        _events.SetCapacity(_cfg.eventBufferSize);
        _spellCastEvents = _cfg.spellCastEvents;
        _combatEnabled = _cfg.combatLog;
        if (!_cfg.combatLog)
            _combat.Clear();
        {
            std::lock_guard<std::mutex> guard(_accountLock);
            _accountFlags.clear();
        }

        // A (re)load always starts again from the normal rate: this is how a module that
        // switched itself off for performance is turned back on.
        _level = 0;
        {
            std::lock_guard<std::mutex> guard(_healthLock);
            _health.disabledReason.clear();
        }
        ApplyLevel();

        if (!_cfg.enable)
        {
            _active = false;
            if (reload)
                StopHttp();
            SF_LOG_INFO("modules", "[mod-farsight] Disabled (Farsight.Enable = 0).");
            return;
        }

        if (_cfg.token.empty())
        {
            _active = false;
            StopHttp();
            SF_LOG_ERROR("modules", "[mod-farsight] Farsight.Token is empty; the module stays off.");
            return;
        }

        SF_LOG_INFO("modules", "[mod-farsight] Enabled: %s:%u, snapshot every %u ms, creatures within %.0f yd (max %u), budget %.3f ms/tick.",
            _cfg.bindIp.c_str(), unsigned(_cfg.port), _cfg.snapshotIntervalMs, _cfg.creatureRadius, _cfg.maxCreatures,
            _cfg.budgetMsPerTick);

        if (reload)
        {
            if (httpChanged || !_http.Running())
                StartHttp();
            _active = _http.Running();
        }
    }

    void Core::Startup()
    {
        if (!_cfg.enable || _cfg.token.empty())
            return;
        StartHttp();
        _active = _http.Running();
    }

    void Core::Shutdown()
    {
        if (_active)
            Emit("server_stop", [](JsonWriter&) { });
        _active = false;
        StopHttp();
    }

    void Core::StartHttp()
    {
        std::string error;
        if (!_http.Start(_cfg.bindIp, _cfg.port, _cfg.token, _cfg.maxClients, error))
        {
            SF_LOG_ERROR("modules", "[mod-farsight] HTTP server not started: %s", error.c_str());
            return;
        }
        SF_LOG_INFO("modules", "[mod-farsight] Listening on %s:%u (read-only).", _cfg.bindIp.c_str(), unsigned(_cfg.port));
    }

    void Core::StopHttp()
    {
        _http.Stop();
    }

    void Core::ApplyLevel()
    {
        static float const radiusFactor[MaxLevel + 1] = { 1.0f, 0.75f, 0.5f };
        static uint32 const intervalFactor[MaxLevel + 1] = { 1, 2, 5 };

        _intervalMs = _cfg.snapshotIntervalMs * intervalFactor[_level];
        if (_level == MaxLevel)
            _intervalMs = std::max<uint32>(_intervalMs, 5000);
        _radius = _cfg.creatureRadius * radiusFactor[_level];

        _winTicks = _winElapsedMs = _winTotalNs = _winHookNs = _winCollectNs = _winSnapshots = _winMaxTickNs = 0;
        _hookNs = 0;

        std::lock_guard<std::mutex> guard(_healthLock);
        _health.level = _level;
        _health.intervalMs = _intervalMs;
        _health.radius = _radius;
        _health.maxCreatures = _cfg.maxCreatures;
        _health.budgetMsPerTick = _cfg.budgetMsPerTick;
        _health.eventCapacity = _cfg.eventBufferSize;
    }

    void Core::Disable(std::string reason)
    {
        _active = false;
        SF_LOG_ERROR("modules", "[mod-farsight] Switched off: %s. Turn it back on with '.reload config' or a restart.",
            reason.c_str());
        {
            std::lock_guard<std::mutex> guard(_healthLock);
            _health.disabledReason = reason;
        }
        // Tell the backend directly (the HTTP server keeps running for /v1/health).
        std::string const r = reason;
        Emit("farsight_disabled", [&r](JsonWriter& w) { w.Key("reason").Value(r); });
    }

    // ------------------------------------------------------------------ path queries (read-only)
    namespace
    {
        bool PathParam(std::string_view query, std::string_view name, float& out)
        {
            size_t pos = 0;
            while (pos <= query.size())
            {
                size_t const amp = query.find('&', pos);
                std::string_view const kv = query.substr(pos, amp == std::string_view::npos ? std::string_view::npos : amp - pos);
                size_t const eq = kv.find('=');
                if (eq != std::string_view::npos && kv.substr(0, eq) == name)
                {
                    std::string const v(kv.substr(eq + 1));
                    char* end = nullptr;
                    out = std::strtof(v.c_str(), &end);
                    return !v.empty() && end && *end == '\0' && std::isfinite(out);
                }
                if (amp == std::string_view::npos)
                    break;
                pos = amp + 1;
            }
            return false;
        }
    }

    std::pair<int, std::string> Core::PathJson(std::string_view query)
    {
        if (!Active())
            return { 503, R"({"error":"mod-farsight is not active"})" };
        auto job = std::make_shared<PathJob>();
        float g = 0;
        if (!PathParam(query, "guid", g) || g < 1 || g > 4294967295.0f
            || !PathParam(query, "x", job->x) || !PathParam(query, "y", job->y) || !PathParam(query, "z", job->z))
            return { 400, R"j({"error":"need guid (character low guid), x, y, z; optional sx, sy, sz (start)"})j" };
        job->guid = uint32(g);
        job->hasSrc = PathParam(query, "sx", job->sx) && PathParam(query, "sy", job->sy) && PathParam(query, "sz", job->sz);
        return QueueJob(job);
    }

    std::pair<int, std::string> Core::UnitsJson(std::string_view query)
    {
        if (!Active())
            return { 503, R"({"error":"mod-farsight is not active"})" };
        auto job = std::make_shared<PathJob>();
        job->units = true;
        float g = 0, e = 0, r = 50;
        if (!PathParam(query, "guid", g) || g < 1 || g > 4294967295.0f)
            return { 400, R"j({"error":"need guid (character low guid); optional entry, radius (yards, max 200), objects=1 (game objects)"})j" };
        job->guid = uint32(g);
        if (PathParam(query, "entry", e) && e > 0 && e < 16777216.0f)
            job->entry = uint32(e);
        PathParam(query, "radius", r);
        job->radius = std::clamp(r, 1.0f, 200.0f);
        float o = 0;
        job->objects = PathParam(query, "objects", o) && o > 0;
        return QueueJob(job);
    }

    std::pair<int, std::string> Core::PlayerJson(std::string_view query)
    {
        if (!Active())
            return { 503, R"({"error":"mod-farsight is not active"})" };
        auto job = std::make_shared<PathJob>();
        job->player = true;
        float g = 0;
        if (!PathParam(query, "guid", g) || g < 1 || g > 4294967295.0f)
            return { 400, R"j({"error":"need guid (character low guid); optional quests=<id>,<id>,... (at most 50)"})j" };
        job->guid = uint32(g);
        // quests=1,2,3
        size_t pos = 0;
        while (pos < query.size())
        {
            size_t const amp = query.find('&', pos);
            std::string_view kv = query.substr(pos, amp == std::string_view::npos ? std::string_view::npos : amp - pos);
            if (kv.substr(0, 7) == "quests=")
            {
                std::string const list(kv.substr(7));
                std::stringstream ss(list);
                std::string item;
                while (std::getline(ss, item, ',') && job->quests.size() < 50)
                {
                    char* end = nullptr;
                    unsigned long const id = std::strtoul(item.c_str(), &end, 10);
                    if (!item.empty() && end && *end == '\0' && id > 0 && id < 1000000)
                        job->quests.push_back(uint32(id));
                }
            }
            if (amp == std::string_view::npos)
                break;
            pos = amp + 1;
        }
        return QueueJob(job);
    }

    std::pair<int, std::string> Core::QueueJob(std::shared_ptr<PathJob> const& job)
    {
        std::future<std::pair<int, std::string>> result = job->done.get_future();
        {
            std::lock_guard<std::mutex> guard(_pathLock);
            if (_pathJobs.size() >= 8)
                return { 429, R"({"error":"too many path queries waiting"})" };
            _pathJobs.push_back(job);
        }
        if (result.wait_for(std::chrono::milliseconds(1500)) != std::future_status::ready)
            return { 504, R"({"error":"the world thread did not answer in time"})" };
        try
        {
            return result.get();
        }
        catch (std::future_error const&)
        {
            return { 503, R"({"error":"shutting down"})" };
        }
    }

    // World thread, while maps are idle: PathGenerator uses the character's own map, phase and navmesh query.
    void Core::RunPathJobs()
    {
        std::deque<std::shared_ptr<PathJob>> jobs;
        {
            std::lock_guard<std::mutex> guard(_pathLock);
            jobs.swap(_pathJobs);
        }
        for (std::shared_ptr<PathJob> const& job : jobs)
        {
            Player* player = ObjectAccessor::FindPlayer(MAKE_NEW_GUID(job->guid, 0, HIGHGUID_PLAYER));
            if (!player || !player->IsInWorld())
            {
                job->done.set_value({ 404, R"({"error":"character not online"})" });
                continue;
            }
            if (job->units)
            {
                RunUnitsJob(*job, player);
                continue;
            }
            if (job->player)
            {
                RunPlayerJob(*job, player);
                continue;
            }
            PathGenerator path(player);
            bool const ok = job->hasSrc
                ? path.CalculatePath(job->sx, job->sy, job->sz, job->x, job->y, job->z, false)
                : path.CalculatePath(job->x, job->y, job->z, false);
            std::string out;
            out.reserve(1024);
            JsonWriter w(out);
            w.BeginObject();
            w.Key("ok").Value(ok);
            w.Key("map").Value(player->GetMapId());
            uint32 const type = uint32(path.GetPathType());
            w.Key("type").Value(type);
            w.Key("type_names").BeginArray();
            static char const* const names[] = { "normal", "shortcut", "incomplete", "nopath", "not_using_path", "short" };
            for (uint32 i = 0; i < 6; ++i)
                if (type & (1u << i))
                    w.Value(names[i]);
            w.EndArray();
            float length = 0.0f;
            Movement::PointsArray const& pts = path.GetPath();
            w.Key("points").BeginArray();
            for (size_t i = 0; i < pts.size(); ++i)
            {
                if (i)
                    length += (pts[i] - pts[i - 1]).length();
                w.BeginArray().Value(double(pts[i].x)).Value(double(pts[i].y)).Value(double(pts[i].z)).EndArray();
            }
            w.EndArray();
            w.Key("length").Value(double(length), 1);
            w.EndObject();
            job->done.set_value({ 200, std::move(out) });
        }
    }

    // World thread: game objects around the character, nearest first (at most 100), the hidden ones (a chest
    // that waits for its boss) included. Read-only.
    static std::string ObjectsJson(Player* player, uint32 entry, float radius)
    {
        std::list<GameObject*> found;
        Skyfire::GameObjectInRangeCheck check(player->GetPositionX(), player->GetPositionY(), player->GetPositionZ(), radius, entry);
        Skyfire::GameObjectListSearcher<Skyfire::GameObjectInRangeCheck> searcher(player, found, check);
        player->VisitNearbyGridObject(radius, searcher);
        std::vector<std::pair<float, GameObject*>> list;
        for (GameObject* go : found)
            if (go->IsInWorld())
                list.emplace_back(player->GetDistance(go), go);
        std::sort(list.begin(), list.end(), [](auto const& a, auto const& b) { return a.first < b.first; });
        if (list.size() > 100)
            list.resize(100);
        std::string out;
        out.reserve(256 + list.size() * 200);
        JsonWriter w(out);
        w.BeginObject();
        w.Key("map").Value(player->GetMapId());
        w.Key("instance").Value(player->GetInstanceId());
        w.Key("objects").BeginArray();
        for (auto const& [dist, go] : list)
        {
            w.BeginObject();
            w.Key("guid").Value(uint64(go->GetGUID()));
            w.Key("entry").Value(go->GetEntry());
            w.Key("spawn").Value(go->GetDBTableGUIDLow());
            w.Key("name").Value(go->GetName());
            w.Key("type").Value(uint32(go->GetGoType()));
            w.Key("pos").BeginArray().Value(double(go->GetPositionX()), 2).Value(double(go->GetPositionY()), 2)
                .Value(double(go->GetPositionZ()), 2).EndArray();
            w.Key("dist").Value(double(dist), 1);
            w.Key("spawned").Value(go->isSpawned());
            w.Key("state").Value(uint32(go->GetGoState()));
            w.Key("loot").Value(go->GetGOInfo()->GetLootId());
            w.EndObject();
        }
        w.EndArray();
        w.EndObject();
        return out;
    }

    // World thread: creatures around the character, nearest first (at most 100). Read-only.
    void Core::RunUnitsJob(PathJob& job, Player* player)
    {
        if (job.objects)
        {
            job.done.set_value({ 200, ObjectsJson(player, job.entry, job.radius) });
            return;
        }

        std::list<Creature*> found;
        if (job.entry)
            player->GetCreatureListWithEntryInGrid(found, job.entry, job.radius);
        else
        {
            std::list<Unit*> units;
            Skyfire::AnyUnitInObjectRangeCheck check(player, job.radius);
            Skyfire::UnitListSearcher<Skyfire::AnyUnitInObjectRangeCheck> searcher(player, units, check);
            player->VisitNearbyObject(job.radius, searcher);
            for (Unit* u : units)
                if (Creature* c = u->ToCreature())
                    found.push_back(c);
        }
        std::vector<std::pair<float, Creature*>> list;
        for (Creature* c : found)
            if (c->IsInWorld() && c->InSamePhase(player))
                list.emplace_back(player->GetDistance(c), c);
        std::sort(list.begin(), list.end(), [](auto const& a, auto const& b) { return a.first < b.first; });
        if (list.size() > 100)
            list.resize(100);
        std::string out;
        out.reserve(256 + list.size() * 200);
        JsonWriter w(out);
        w.BeginObject();
        w.Key("map").Value(player->GetMapId());
        w.Key("instance").Value(player->GetInstanceId());
        w.Key("units").BeginArray();
        for (auto const& [dist, c] : list)
        {
            w.BeginObject();
            w.Key("guid").Value(uint64(c->GetGUID()));
            w.Key("entry").Value(c->GetEntry());
            w.Key("spawn").Value(c->GetDBTableGUIDLow());
            w.Key("name").Value(c->GetName());
            w.Key("pos").BeginArray().Value(double(c->GetPositionX()), 2).Value(double(c->GetPositionY()), 2)
                .Value(double(c->GetPositionZ()), 2).EndArray();
            w.Key("dist").Value(double(dist), 1);
            w.Key("alive").Value(c->IsAlive());
            w.Key("hp_pct").Value(double(c->GetHealthPct()), 1);
            w.Key("in_combat").Value(c->IsInCombat());
            w.Key("boss").Value(c->IsDungeonBoss() || c->isWorldBoss());
            w.EndObject();
        }
        w.EndArray();
        w.EndObject();
        job.done.set_value({ 200, std::move(out) });
    }

    // World thread: the character's own live values, as the server uses them right now (gear, buffs, talents,
    // auras, "spell power from attack power" and the like), plus what it carries. Read-only.
    void Core::RunPlayerJob(PathJob& job, Player* player)
    {
        std::string out;
        out.reserve(4096);
        JsonWriter w(out);
        auto item = [&w](Item const* it, uint8 bag, uint8 slot)
        {
            w.BeginObject();
            w.Key("bag").Value(bag);
            w.Key("slot").Value(slot);
            w.Key("item").Value(it->GetEntry());
            w.Key("guid").Value(it->GetGUIDLow());
            w.Key("count").Value(it->GetCount());
            w.Key("durability").Value(it->GetUInt32Value(ITEM_FIELD_DURABILITY));
            w.EndObject();
        };
        w.BeginObject();
        w.Key("guid").Value(player->GetGUIDLow());
        w.Key("name").Value(player->GetName());
        w.Key("level").Value(uint32(player->getLevel()));
        w.Key("class").Value(uint32(player->getClass()));
        w.Key("spec").Value(uint32(player->GetTalentSpecialization()));
        w.Key("map").Value(player->GetMapId());
        w.Key("in_combat").Value(player->IsInCombat());

        w.Key("stats").BeginObject();
        static char const* const statNames[MAX_STATS] = { "strength", "agility", "stamina", "intellect", "spirit" };
        for (uint8 i = STAT_STRENGTH; i < MAX_STATS; ++i)
            w.Key(statNames[i]).Value(double(player->GetStat(Stats(i))), 1);
        w.Key("max_hp").Value(player->GetMaxHealth());
        w.Key("armor").Value(player->GetArmor());
        w.Key("attack_power").Value(double(player->GetTotalAttackPowerValue(WeaponAttackType::BASE_ATTACK)), 1);
        w.Key("ranged_attack_power").Value(double(player->GetTotalAttackPowerValue(WeaponAttackType::RANGED_ATTACK)), 1);
        w.Key("spell_power").BeginObject();   // SpellBaseDamageBonusDone per school (what spell coefficients scale)
        static char const* const schools[MAX_SPELL_SCHOOL] = { "physical", "holy", "fire", "nature", "frost", "shadow", "arcane" };
        for (uint8 i = SPELL_SCHOOL_HOLY; i < MAX_SPELL_SCHOOL; ++i)
            w.Key(schools[i]).Value(player->SpellBaseDamageBonusDone(SpellSchoolMask(1 << i)));
        w.EndObject();
        w.Key("spell_healing").Value(player->SpellBaseHealingBonusDone(SPELL_SCHOOL_MASK_ALL));
        w.Key("damage_done_pct").BeginObject();  // PLAYER_FIELD_MOD_DAMAGE_DONE_PERCENT per school (1.0 = none)
        for (uint8 i = SPELL_SCHOOL_NORMAL; i < MAX_SPELL_SCHOOL; ++i)
            w.Key(schools[i]).Value(double(player->GetFloatValue(PLAYER_FIELD_MOD_DAMAGE_DONE_PERCENT + i)), 4);
        w.EndObject();
        w.Key("healing_done_pct").Value(double(player->GetFloatValue(PLAYER_FIELD_MOD_HEALING_PERCENT)), 4);
        w.Key("crit_pct").Value(double(player->GetFloatValue(PLAYER_FIELD_CRIT_PERCENTAGE)), 2);
        w.Key("ranged_crit_pct").Value(double(player->GetFloatValue(PLAYER_FIELD_RANGED_CRIT_PERCENTAGE)), 2);
        w.Key("spell_crit_pct").Value(double(player->GetFloatValue(PLAYER_FIELD_SPELL_CRIT_PERCENTAGE + SPELL_SCHOOL_HOLY)), 2);
        w.Key("mastery").Value(double(player->GetFloatValue(PLAYER_FIELD_MASTERY)), 2);
        w.Key("mod_casting_speed").Value(double(player->GetFloatValue(UNIT_FIELD_MOD_CASTING_SPEED)), 4);
        w.Key("mod_spell_haste").Value(double(player->GetFloatValue(UNIT_FIELD_MOD_SPELL_HASTE)), 4);
        w.Key("mod_haste").Value(double(player->GetFloatValue(UNIT_FIELD_MOD_HASTE)), 4);
        w.Key("mod_ranged_haste").Value(double(player->GetFloatValue(UNIT_FIELD_MOD_RANGED_HASTE)), 4);
        w.Key("sp_from_ap_pct").Value(player->GetInt32Value(PLAYER_FIELD_OVERRIDE_SPELL_POWER_BY_APPERCENT));
        w.Key("ap_from_sp_pct").Value(double(player->GetFloatValue(PLAYER_FIELD_OVERRIDE_APBY_SPELL_POWER_PERCENT)), 2);
        w.EndObject();

        w.Key("equipment").BeginArray();
        for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
            if (Item const* it = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
                item(it, INVENTORY_SLOT_BAG_0, slot);
        w.EndArray();
        // bag 255 = the backpack (slots 23-38), bags 19-22 = the equipped bags' own slots (their slots 0-35):
        // how CMSG_USE_ITEM and the other item packets address an item
        w.Key("bags").BeginArray();
        for (uint8 slot = INVENTORY_SLOT_ITEM_START; slot < INVENTORY_SLOT_ITEM_END; ++slot)
            if (Item const* it = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
                item(it, INVENTORY_SLOT_BAG_0, slot);
        for (uint8 bag = INVENTORY_SLOT_BAG_START; bag < INVENTORY_SLOT_BAG_END; ++bag)
            if (Bag const* b = player->GetBagByPos(bag))
                for (uint32 slot = 0; slot < b->GetBagSize(); ++slot)
                    if (Item const* it = b->GetItemByPos(uint8(slot)))
                        item(it, bag, uint8(slot));
        w.EndArray();

        w.Key("quests").BeginArray();
        static char const* const statusNames[] = { "none", "complete", "unavailable", "incomplete", "available", "failed", "rewarded" };
        for (uint32 id : job.quests)
        {
            QuestStatus const st = player->GetQuestStatus(id);
            bool const rewarded = player->IsQuestRewarded(id);
            w.BeginObject();
            w.Key("id").Value(id);
            w.Key("status").Value(uint32(st) < 7 ? statusNames[uint32(st)] : "?");
            w.Key("rewarded").Value(rewarded);
            w.EndObject();
        }
        w.EndArray();
        w.EndObject();
        job.done.set_value({ 200, std::move(out) });
    }

    void Core::Update(uint32 diff)
    {
        if (!Active())
            return;

        RunPathJobs();

        uint64 const hookNs = _hookNs.exchange(0, std::memory_order_relaxed);
        uint64 collectNs = 0;

        _sinceSnapshotMs += diff;
        if (_sinceSnapshotMs >= _intervalMs)
        {
            _sinceSnapshotMs = 0;
            auto const start = std::chrono::steady_clock::now();
            Collect(diff);
            collectNs = uint64(std::chrono::duration_cast<std::chrono::nanoseconds>(
                std::chrono::steady_clock::now() - start).count());
            ++_winSnapshots;
        }

        uint64 const tickNs = hookNs + collectNs;
        ++_winTicks;
        _winElapsedMs += diff;
        _winTotalNs += tickNs;
        _winHookNs += hookNs;
        _winCollectNs += collectNs;
        _winMaxTickNs = std::max(_winMaxTickNs, tickNs);

        if (_winElapsedMs >= BudgetWindowMs)
            EvaluateBudget();
    }

    void Core::EvaluateBudget()
    {
        double const ticks = double(std::max<uint64>(_winTicks, 1));
        double const avgMs = double(_winTotalNs) / 1e6 / ticks;

        {
            std::lock_guard<std::mutex> guard(_healthLock);
            _health.avgMsPerTick = avgMs;
            _health.hookMsPerTick = double(_winHookNs) / 1e6 / ticks;
            _health.collectMsPerSnapshot = _winSnapshots ? double(_winCollectNs) / 1e6 / double(_winSnapshots) : 0.0;
            _health.maxTickMs = double(_winMaxTickNs) / 1e6;
            _health.windowTicks = _winTicks;
        }

        if (avgMs <= _cfg.budgetMsPerTick)
        {
            _winTicks = _winElapsedMs = _winTotalNs = _winHookNs = _winCollectNs = _winSnapshots = _winMaxTickNs = 0;
            return;
        }

        if (_level >= MaxLevel)
        {
            char buf[160];
            std::snprintf(buf, sizeof(buf), "over budget at the slowest rate: %.3f ms/tick on average (budget %.3f)",
                avgMs, double(_cfg.budgetMsPerTick));
            Disable(buf);
            return;
        }

        ++_level;
        ApplyLevel();
        SF_LOG_WARN("modules", "[mod-farsight] Over budget (%.3f ms/tick, budget %.3f): slowing down to level %u (snapshot every %u ms, radius %.0f yd).",
            avgMs, double(_cfg.budgetMsPerTick), _level, _intervalMs, _radius);
        uint32 const level = _level, interval = _intervalMs;
        float const radius = _radius;
        Emit("farsight_throttled", [&](JsonWriter& w)
        {
            w.Key("level").Value(level);
            w.Key("interval_ms").Value(interval);
            w.Key("radius").Value(double(radius), 1);
            w.Key("avg_ms_per_tick").Value(avgMs, 3);
        });
    }

    AccountFlags Core::FlagsFor(Player const* player)
    {
        WorldSession* session = player->GetSession();
        uint32 const accountId = session ? session->GetAccountId() : 0;
        {
            std::lock_guard<std::mutex> guard(_accountLock);
            auto it = _accountFlags.find(accountId);
            if (it != _accountFlags.end())
                return it->second;
        }

        // First time this account is seen since start/reload: one small auth DB query.
        AccountFlags flags;
        std::string name;
        if (accountId && AccountMgr::GetName(accountId, name))
        {
            name = Upper(name);
            for (std::string const& prefix : _cfg.botAccountPrefixes)
                if (StartsWith(name, prefix))
                    flags.bot = true;
            flags.testerBot = StartsWith(name, _cfg.testerBotAccountPrefix);
        }
        if (session && session->IsBot())
            flags.bot = true;
        if (flags.testerBot)
            flags.bot = true;

        std::lock_guard<std::mutex> guard(_accountLock);
        _accountFlags[accountId] = flags;
        return flags;
    }

    void Core::Collect(uint32 diff)
    {
        auto const start = std::chrono::steady_clock::now();

        auto snap = std::make_shared<Snapshot>();
        snap->seq = ++_snapshotSeq;
        snap->timeMs = NowMs();
        snap->realm = _realm;
        snap->uptime = sWorld->GetUptime();
        snap->worldDiffMs = diff;
        snap->intervalMs = _intervalMs;
        snap->radius = _radius;
        snap->maxCreatures = _cfg.maxCreatures;

        std::unordered_set<uint64> seenCreatures;
        std::unordered_map<uint32, uint8> life;

        // Only copy the list under the lock: it is not recursive, and what follows may look
        // a player up (a bot asked about a target with a player in it froze the server).
        // Nobody logs in or out meanwhile, and the maps are idle.
        std::vector<Player*> players;
        {
            SF_SHARED_GUARD guard(*HashMapHolder<Player>::GetLock());
            HashMapHolder<Player>::MapType const& all = sObjectAccessor->GetPlayers();
            players.reserve(all.size());
            for (auto const& entry : all)
                players.push_back(entry.second);
        }
        snap->players.reserve(players.size());

        {
            for (Player* player : players)
            {
                if (!player || !player->IsInWorld() || !player->GetSession())
                    continue;

                AccountFlags const flags = FlagsFor(player);

                PlayerSnap p;
                p.guid = player->GetGUIDLow();
                p.name = player->GetName();
                p.account = player->GetSession()->GetAccountId();
                p.bot = flags.bot;
                p.testerBot = flags.testerBot;
                p.gm = player->IsGameMaster();
                p.race = player->getRace();
                p.cls = player->getClass();
                p.gender = player->getGender();
                p.level = player->getLevel();
                p.map = player->GetMapId();
                p.zone = player->GetZoneId();
                p.area = player->GetAreaId();
                p.instance = player->GetInstanceId();
                p.x = player->GetPositionX();
                p.y = player->GetPositionY();
                p.z = player->GetPositionZ();
                p.o = player->GetOrientation();
                p.hp = player->GetHealth();
                p.maxHp = player->GetMaxHealth();
                Powers const powerType = player->getPowerType();
                p.powerType = uint8(powerType);
                p.power = player->GetPower(powerType);
                p.maxPower = player->GetMaxPower(powerType);
                p.life = LifeOf(player);
                p.combat = player->IsInCombat();
                p.target = player->GetTarget();
                p.group = player->GetGroup() ? player->GetGroup()->GetLowGUID() : 0;
                p.spell = CurrentSpellId(player);
                p.vehicle = player->GetVehicle() != nullptr;
                p.taxi = player->IsInFlight();
                for (uint16 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
                    if (uint32 questId = player->GetQuestSlotQuestId(slot))
                        p.quests.emplace_back(questId, uint8(player->GetQuestStatus(questId)));
#ifdef FARSIGHT_WITH_PLAYERBOTS
                if (PlayerbotAI const* ai = sPlayerbotMgr->GetBotAI(player))
                {
                    PlayerbotAI::StatusView const v = ai->GetStatusView();
                    auto enabled = [](std::string const& list)
                    {
                        // "+name, -name, ..." -> the names with "+"
                        std::vector<std::string> out;
                        std::stringstream ss(list);
                        std::string item;
                        while (std::getline(ss, item, ','))
                        {
                            size_t const b = item.find_first_not_of(' ');
                            if (b != std::string::npos && item[b] == '+')
                                out.push_back(item.substr(b + 1));
                        }
                        return out;
                    };
                    p.ai = true;
                    p.aiStep = v.lastStep;
                    p.aiRole = v.role;
                    p.aiTicks = v.ticks;
                    p.aiStillSec = v.stillSec;
                    p.aiCombat = enabled(v.combatStrategies);
                    p.aiNonCombat = enabled(v.nonCombatStrategies);
                    p.aiQuests = v.quests;
                    p.aiGrind = v.grind;
                    p.aiStay = v.stay;
                    p.aiResting = v.resting;
                    p.aiFollow = v.follow;
                    p.aiTravel = v.travel;
                    p.aiTravelMap = v.travelMap;
                    p.aiTravelX = v.travelX;
                    p.aiTravelY = v.travelY;
                    p.aiTravelZ = v.travelZ;
                }
#endif

                life[p.guid] = uint8(p.life);

                // Creatures near this player (maps are idle while OnUpdate runs).
                if (_radius > 0.0f && !snap->creaturesTruncated && player->GetMap())
                {
                    std::list<Creature*> found;
                    CellCoord pair(Skyfire::ComputeCellCoord(player->GetPositionX(), player->GetPositionY()));
                    Cell cell(pair);
                    cell.SetNoCreate();
                    CreatureInRange check{ player, _radius };
                    Skyfire::CreatureListSearcher<CreatureInRange> searcher(player, found, check);
                    TypeContainerVisitor<Skyfire::CreatureListSearcher<CreatureInRange>, GridTypeMapContainer> visitor(searcher);
                    cell.Visit(pair, visitor, *player->GetMap(), *player, _radius);

                    for (Creature* creature : found)
                    {
                        if (!seenCreatures.insert(creature->GetGUID()).second)
                            continue;
                        if (snap->creatures.size() >= _cfg.maxCreatures)
                        {
                            snap->creaturesTruncated = true;
                            break;
                        }
                        CreatureSnap c;
                        c.guid = creature->GetGUIDLow();
                        c.spawn = creature->GetDBTableGUIDLow();
                        c.entry = creature->GetEntry();
                        c.map = creature->GetMapId();
                        c.instance = creature->GetInstanceId();
                        c.x = creature->GetPositionX();
                        c.y = creature->GetPositionY();
                        c.z = creature->GetPositionZ();
                        c.o = creature->GetOrientation();
                        c.hpPct = uint8(creature->GetMaxHealth() ? (uint64(creature->GetHealth()) * 100 / creature->GetMaxHealth()) : 0);
                        c.alive = creature->IsAlive();
                        c.combat = creature->IsInCombat();
                        c.target = creature->GetTarget();
                        snap->creatures.push_back(c);
                    }
                }

                snap->players.push_back(std::move(p));
            }
        }

        // Deaths of any cause (falls, drowning, ...) that no hook reports: alive -> not alive.
        for (PlayerSnap const& p : snap->players)
        {
            auto it = _lastLife.find(p.guid);
            if (it != _lastLife.end() && it->second == uint8(LifeState::Alive) && p.life != LifeState::Alive)
            {
                Emit("death", [&p](JsonWriter& w)
                {
                    w.Key("guid").Value(p.guid);
                    w.Key("name").Value(p.name);
                    w.Key("map").Value(p.map);
                    w.Key("zone").Value(p.zone);
                    w.Key("pos").BeginArray().Value(double(p.x)).Value(double(p.y)).Value(double(p.z)).EndArray();
                });
            }
        }
        _lastLife = std::move(life);

        snap->collectMs = double(std::chrono::duration_cast<std::chrono::microseconds>(
            std::chrono::steady_clock::now() - start).count()) / 1000.0;

        {
            std::lock_guard<std::mutex> guard(_healthLock);
            _health.snapshotSeq = snap->seq;
            _health.players = uint32(snap->players.size());
            _health.creatures = uint32(snap->creatures.size());
            _health.creaturesTruncated = snap->creaturesTruncated;
            _health.uptime = snap->uptime;
        }

        _http.PublishSnapshot(std::move(snap), _revision);
    }

    std::string Core::HealthJson() const
    {
        Health h;
        {
            std::lock_guard<std::mutex> guard(_healthLock);
            h = _health;
        }
        uint64 const lastSnap = _http.LastSnapshotMs();
        uint64 const now = NowMs();

        std::string out;
        JsonWriter w(out);
        w.BeginObject();
        w.Key("v").Value(1);
        w.Key("kind").Value("health");
        w.Key("realm").Value(_realm);
        w.Key("rev").Value(_revision);
        w.Key("branch").Value(_branch);
        w.Key("t").Value(now);
        w.Key("uptime").Value(h.uptime);
        w.Key("active").Value(Active());
        if (h.disabledReason.empty())
            w.Key("disabled_reason").Null();
        else
            w.Key("disabled_reason").Value(h.disabledReason);
        w.Key("level").Value(h.level);
        w.Key("interval_ms").Value(h.intervalMs);
        w.Key("radius").Value(double(h.radius), 1);
        w.Key("max_creatures").Value(h.maxCreatures);
        w.Key("budget_ms_per_tick").Value(double(h.budgetMsPerTick), 3);
        w.Key("cost").BeginObject();
        w.Key("window_ticks").Value(h.windowTicks);
        w.Key("avg_ms_per_tick").Value(h.avgMsPerTick, 4);
        w.Key("hooks_ms_per_tick").Value(h.hookMsPerTick, 4);
        w.Key("collect_ms_per_snapshot").Value(h.collectMsPerSnapshot, 3);
        w.Key("max_tick_ms").Value(h.maxTickMs, 3);
        w.EndObject();
        w.Key("snapshot").BeginObject();
        w.Key("seq").Value(h.snapshotSeq);
        if (lastSnap)
            w.Key("age_ms").Value(now > lastSnap ? now - lastSnap : uint64(0));
        else
            w.Key("age_ms").Null();
        w.Key("players").Value(h.players);
        w.Key("creatures").Value(h.creatures);
        w.Key("creatures_truncated").Value(h.creaturesTruncated);
        w.EndObject();
        w.Key("events").BeginObject();
        w.Key("first_seq").Value(_events.FirstSeq());
        w.Key("last_seq").Value(_events.LastSeq());
        w.Key("buffered").Value(uint64(_events.Size()));
        w.Key("capacity").Value(h.eventCapacity);
        w.Key("spell_casts").Value(SpellCastEvents());
        w.EndObject();
        w.Key("clients").Value(_http.ClientCount());
        w.Key("streams").Value(_http.StreamCount());
        w.EndObject();
        return out;
    }

    std::string Core::EventsJson(uint64_t since, size_t limit) const
    {
        return _events.Since(since, limit);
    }
}
