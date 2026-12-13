/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "FarsightSnapshot.h"
#include "FarsightJson.h"

namespace Farsight
{
    namespace
    {
        char const* LifeName(LifeState s)
        {
            switch (s)
            {
                case LifeState::Dead: return "dead";
                case LifeState::Ghost: return "ghost";
                default: return "alive";
            }
        }
    }

    std::string SerializeSnapshot(Snapshot const& snap, std::string const& revision)
    {
        std::string out;
        out.reserve(512 + snap.players.size() * 400 + snap.creatures.size() * 160);
        JsonWriter w(out);

        w.BeginObject();
        w.Key("v").Value(1);
        w.Key("kind").Value("snapshot");
        w.Key("seq").Value(snap.seq);
        w.Key("t").Value(snap.timeMs);
        w.Key("realm").Value(snap.realm);
        w.Key("rev").Value(revision);
        w.Key("uptime").Value(snap.uptime);
        w.Key("world_diff_ms").Value(snap.worldDiffMs);
        w.Key("interval_ms").Value(snap.intervalMs);
        w.Key("radius").Value(double(snap.radius), 1);
        w.Key("max_creatures").Value(snap.maxCreatures);
        w.Key("creatures_truncated").Value(snap.creaturesTruncated);
        w.Key("collect_ms").Value(snap.collectMs, 3);

        w.Key("players").BeginArray();
        for (PlayerSnap const& p : snap.players)
        {
            w.BeginObject();
            w.Key("guid").Value(p.guid);
            w.Key("name").Value(p.name);
            w.Key("account").Value(p.account);
            w.Key("bot").Value(p.bot);
            w.Key("tester_bot").Value(p.testerBot);
            w.Key("gm").Value(p.gm);
            w.Key("race").Value(p.race);
            w.Key("class").Value(p.cls);
            w.Key("gender").Value(p.gender);
            w.Key("level").Value(p.level);
            w.Key("map").Value(p.map);
            w.Key("zone").Value(p.zone);
            w.Key("area").Value(p.area);
            w.Key("instance").Value(p.instance);
            w.Key("pos").BeginArray()
                .Value(double(p.x)).Value(double(p.y)).Value(double(p.z)).Value(double(p.o), 3)
                .EndArray();
            w.Key("hp").Value(p.hp);
            w.Key("max_hp").Value(p.maxHp);
            w.Key("power_type").Value(p.powerType);
            w.Key("power").Value(p.power);
            w.Key("max_power").Value(p.maxPower);
            w.Key("life").Value(LifeName(p.life));
            w.Key("combat").Value(p.combat);
            if (p.target)
                w.Key("target").Guid(p.target);
            else
                w.Key("target").Null();
            w.Key("group").Value(p.group);
            w.Key("spell").Value(p.spell);
            w.Key("vehicle").Value(p.vehicle);
            w.Key("taxi").Value(p.taxi);
            w.Key("quests").BeginArray();
            for (auto const& q : p.quests)
                w.BeginArray().Value(q.first).Value(q.second).EndArray();
            w.EndArray();
            if (p.ai)
            {
                // bot AI state (mod-playerbots): the last step of its AI tick, role, enabled strategies
                w.Key("ai").BeginObject();
                w.Key("step").Value(p.aiStep);
                w.Key("role").Value(p.aiRole);
                w.Key("ticks").Value(p.aiTicks);
                w.Key("still_s").Value(p.aiStillSec);
                w.Key("co").BeginArray();
                for (std::string const& n : p.aiCombat)
                    w.Value(n);
                w.EndArray();
                w.Key("nc").BeginArray();
                for (std::string const& n : p.aiNonCombat)
                    w.Value(n);
                w.EndArray();
                w.Key("quests").Value(p.aiQuests);
                w.Key("grind").Value(p.aiGrind);
                w.Key("stay").Value(p.aiStay);
                w.Key("resting").Value(p.aiResting);
                w.Key("follow").Value(p.aiFollow);
                if (p.aiTravel)
                    w.Key("travel").BeginArray().Value(p.aiTravelMap).Value(double(p.aiTravelX))
                        .Value(double(p.aiTravelY)).Value(double(p.aiTravelZ)).EndArray();
                else
                    w.Key("travel").Null();
                w.EndObject();
            }
            w.EndObject();
        }
        w.EndArray();

        w.Key("creatures").BeginArray();
        for (CreatureSnap const& c : snap.creatures)
        {
            w.BeginObject();
            w.Key("guid").Value(c.guid);
            w.Key("spawn").Value(c.spawn);
            w.Key("entry").Value(c.entry);
            w.Key("map").Value(c.map);
            w.Key("instance").Value(c.instance);
            w.Key("pos").BeginArray()
                .Value(double(c.x)).Value(double(c.y)).Value(double(c.z)).Value(double(c.o), 3)
                .EndArray();
            w.Key("hp_pct").Value(c.hpPct);
            w.Key("alive").Value(c.alive);
            w.Key("combat").Value(c.combat);
            if (c.target)
                w.Key("target").Guid(c.target);
            else
                w.Key("target").Null();
            w.EndObject();
        }
        w.EndArray();

        w.EndObject();
        return out;
    }
}
