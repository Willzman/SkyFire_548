/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* mod-farsight: combat log capture (see FarsightCombat.h).
*/

#include "FarsightCombat.h"

#include "Farsight.h"
#include "FarsightJson.h"

#include "Player.h"
#include "ScriptMgr.h"
#include "Unit.h"

#include <algorithm>
#include <charconv>

namespace Farsight
{
    namespace
    {
        std::string_view Param(std::string_view query, std::string_view name)
        {
            size_t pos = 0;
            while (pos <= query.size())
            {
                size_t const amp = query.find('&', pos);
                std::string_view const kv = query.substr(pos, amp == std::string_view::npos ? std::string_view::npos : amp - pos);
                size_t const eq = kv.find('=');
                if (eq != std::string_view::npos && kv.substr(0, eq) == name)
                    return kv.substr(eq + 1);
                if (amp == std::string_view::npos)
                    break;
                pos = amp + 1;
            }
            return {};
        }

        bool ParseU32(std::string_view s, uint32& out)
        {
            auto [p, ec] = std::from_chars(s.data(), s.data() + s.size(), out);
            return ec == std::errc() && p == s.data() + s.size() && !s.empty();
        }

        // The tracked character a unit belongs to (itself, or its pet/totem/guardian's owner); 0 if none.
        uint32 Owner(Unit* unit, std::unordered_set<uint32> const& tracked, bool& isPet)
        {
            isPet = false;
            if (!unit)
                return 0;
            if (Player* p = unit->ToPlayer())
                return tracked.count(p->GetGUIDLow()) ? p->GetGUIDLow() : 0;
            if (Player* p = unit->GetCharmerOrOwnerPlayerOrPlayerItself())
            {
                if (tracked.count(p->GetGUIDLow()))
                {
                    isPet = true;
                    return p->GetGUIDLow();
                }
            }
            return 0;
        }

        char const* const KindNames[] = { "damage", "heal", "miss" };
    }

    bool CombatLog::Expired(uint64 now) const
    {
        return _maxMs && now - _started > _maxMs;
    }

    void CombatLog::Record(Unit* source, Unit* target, CombatLogEntry const& e)
    {
        if (!Running())
            return;
        uint64 const now = NowMs();
        std::lock_guard<std::mutex> guard(_lock);
        if (!_running.load(std::memory_order_relaxed))
            return;
        if (Expired(now))
        {
            _running = false;
            _stopped = now;
            return;
        }
        bool srcPet = false, dstPet = false;
        uint32 const src = Owner(source, _tracked, srcPet);
        uint32 const dst = Owner(target, _tracked, dstPet);
        if (!src && !dst)
            return;

        auto add = [&](uint32 actor, uint8 dir, bool pet)
        {
            Key const key{ actor, dir, uint8(e.kind), e.spellId, pet, e.spellId ? uint8(0) : e.attackType, e.missInfo };
            auto it = _rows.find(key);
            if (it == _rows.end())
            {
                if (_rows.size() >= MaxRows)
                {
                    ++_dropped;
                    return;
                }
                it = _rows.emplace(key, Row()).first;
            }
            Row& r = it->second;
            r.school = e.schoolMask;
            ++r.count;
            if (e.kind == CombatLogEntry::MISS)
                ++r.misses;
            else
            {
                ++r.hits;
                r.crits += e.critical ? 1 : 0;
                r.periodic += e.periodic ? 1 : 0;
                r.amount += e.amount;
                r.over += e.over;
                r.absorb += e.absorb;
                r.resist += e.resist;
                r.block += e.block;
                r.max = std::max<uint64>(r.max, e.amount);
            }
        };

        if (src)
        {
            add(src, 0, srcPet);
            Actor& a = _actors[src];
            if (!a.first)
                a.first = now;
            a.last = now;
            if (e.kind == CombatLogEntry::DAMAGE && target && target != source)
            {
                uint32 const low = target->GetGUIDLow();
                auto it = _targets.find(low);
                if (it == _targets.end() && _targets.size() < MaxTargets)
                {
                    Target t;
                    t.entry = target->GetEntry();
                    t.player = target->GetTypeId() == TypeID::TYPEID_PLAYER;
                    t.first = now;
                    it = _targets.emplace(low, t).first;
                }
                if (it != _targets.end())
                {
                    it->second.last = now;
                    it->second.damage += e.amount;
                    if (e.over > 0 && !it->second.killed)
                    {
                        it->second.killed = now;
                        it->second.killedBy = src;
                        it->second.killedByPet = srcPet;
                    }
                }
            }
        }
        if (dst && !(src == dst && srcPet == dstPet))
            add(dst, 1, dstPet);
    }

    void CombatLog::Clear()
    {
        std::lock_guard<std::mutex> guard(_lock);
        _running = false;
        _tracked.clear();
        _rows.clear();
        _actors.clear();
        _targets.clear();
        _started = _stopped = _maxMs = _dropped = 0;
    }

    std::pair<int, std::string> CombatLog::Handle(std::string_view path, std::string_view query, bool enabled)
    {
        if (!enabled)
            return { 403, R"j({"error":"combat log capture is off (Farsight.CombatLog.Enable = 0)"})j" };
        uint64 const now = NowMs();
        if (path == "/v1/combat/start")
        {
            std::unordered_set<uint32> guids;
            std::string_view list = Param(query, "guids");
            while (!list.empty())
            {
                size_t const comma = list.find(',');
                std::string_view const one = list.substr(0, comma);
                uint32 g = 0;
                if (!ParseU32(one, g) || !g)
                    return { 400, R"({"error":"guids: comma-separated character low guids"})" };
                guids.insert(g);
                list = comma == std::string_view::npos ? std::string_view() : list.substr(comma + 1);
            }
            if (guids.empty() || guids.size() > MaxTracked)
                return { 400, R"({"error":"guids: 1 to 20 character low guids"})" };
            uint32 maxSeconds = 900;
            if (std::string_view m = Param(query, "max_seconds"); !m.empty() && (!ParseU32(m, maxSeconds) || !maxSeconds))
                return { 400, R"({"error":"bad max_seconds"})" };
            maxSeconds = std::min<uint32>(maxSeconds, 3600);
            std::lock_guard<std::mutex> guard(_lock);
            _tracked = std::move(guids);
            _rows.clear();
            _actors.clear();
            _targets.clear();
            _started = now;
            _stopped = 0;
            _dropped = 0;
            _maxMs = uint64(maxSeconds) * 1000;
            _running = true;
            return { 200, SummaryJson(true) };
        }
        std::lock_guard<std::mutex> guard(_lock);
        if (_running && Expired(now))
        {
            _running = false;
            _stopped = _started + _maxMs;
        }
        if (path == "/v1/combat/stop")
        {
            if (_running)
            {
                _running = false;
                _stopped = now;
            }
            return { 200, SummaryJson(true) };
        }
        if (path == "/v1/combat")
            return { 200, SummaryJson(true) };
        return { 404, R"({"error":"not found"})" };
    }

    std::string CombatLog::SummaryJson(bool /*lockedAlready*/)
    {
        std::string out;
        JsonWriter w(out);
        w.BeginObject();
        w.Key("running").Value(_running.load());
        w.Key("started").Value(_started);
        w.Key("stopped").Value(_stopped);
        w.Key("max_seconds").Value(_maxMs / 1000);
        w.Key("dropped").Value(_dropped);
        w.Key("tracked").BeginArray();
        for (uint32 g : _tracked)
            w.Value(g);
        w.EndArray();
        w.Key("actors").BeginArray();
        for (auto const& [guid, a] : _actors)
        {
            w.BeginObject();
            w.Key("guid").Value(guid);
            w.Key("first").Value(a.first);
            w.Key("last").Value(a.last);
            w.EndObject();
        }
        w.EndArray();
        w.Key("rows").BeginArray();
        for (auto const& [key, r] : _rows)
        {
            auto const& [actor, dir, kind, spell, pet, attack, miss] = key;
            w.BeginObject();
            w.Key("guid").Value(actor);
            w.Key("dir").Value(dir ? "taken" : "done");
            w.Key("kind").Value(KindNames[kind < 3 ? kind : 0]);
            w.Key("spell").Value(spell);
            if (!spell)
                w.Key("attack").Value(attack);
            if (miss)
                w.Key("miss").Value(miss);
            w.Key("pet").Value(pet);
            w.Key("school").Value(r.school);
            w.Key("count").Value(r.count);
            w.Key("hits").Value(r.hits);
            w.Key("crits").Value(r.crits);
            w.Key("periodic").Value(r.periodic);
            w.Key("amount").Value(r.amount);
            w.Key("over").Value(r.over);
            w.Key("absorb").Value(r.absorb);
            w.Key("resist").Value(r.resist);
            w.Key("block").Value(r.block);
            w.Key("max").Value(r.max);
            w.EndObject();
        }
        w.EndArray();
        w.Key("targets").BeginArray();
        for (auto const& [low, t] : _targets)
        {
            w.BeginObject();
            w.Key("guid").Value(low);
            w.Key("entry").Value(t.entry);
            w.Key("player").Value(t.player);
            w.Key("first").Value(t.first);
            w.Key("last").Value(t.last);
            w.Key("damage").Value(t.damage);
            if (t.killed)
            {
                w.Key("killed").Value(t.killed);
                w.Key("killed_by").Value(t.killedBy);
                w.Key("by_pet").Value(t.killedByPet);
            }
            w.EndObject();
        }
        w.EndArray();
        w.EndObject();
        return out;
    }
}
