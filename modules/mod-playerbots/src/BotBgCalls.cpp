/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "BotBgCalls.h"
#include "Battleground.h"
#include "Battlegrounds/Zones/BattlegroundAB.h"
#include "Battlegrounds/Zones/BattlegroundBFG.h"
#include "Battlegrounds/Zones/BattlegroundDG.h"
#include "Battlegrounds/Zones/BattlegroundIC.h"
#include "Battlegrounds/Zones/BattlegroundSM.h"
#include "Battlegrounds/Zones/BattlegroundVOP.h"
#include "Creature.h"
#include "Chat.h"
#include "GameObject.h"
#include "Group.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "PlayerbotAI.h"
#include "PlayerbotMgr.h"
#include "Player.h"
#include "WorldPacket.h"
#include "rotations/BotRotation_Pvp.h"
#include <array>
#include <map>
#include <mutex>
#include <set>

namespace
{
    using BotBgTeam::Base;
    using BotBgTeam::BaseName;
    using BotBgTeam::Owner;

    uint32 const PLAN_INTERVAL = 2 * IN_MILLISECONDS;
    uint32 const CALL_LASTS = 30 * IN_MILLISECONDS;
    // Not a word more often than this, for the team and about one base.
    uint32 const CHAT_TEAM_PAUSE = 8 * IN_MILLISECONDS;
    uint32 const CHAT_BASE_PAUSE = 30 * IN_MILLISECONDS;
    uint32 const STATE_LASTS = 60 * IN_MILLISECONDS;
    float const BASE_RADIUS = 45.0f;
    // A cart takes up to 200 gold from its team: not worth the way for less than this.
    uint32 const CART_WORTH_IT = 100;

    struct Site
    {
        float x, y, z;
        char const* name; // as the bots write it
    };

    struct BaseMap
    {
        uint32 map;
        std::vector<Site> sites;
        std::vector<BaseName> names;
    };

    std::vector<BaseMap> const& BaseMaps()
    {
        static std::vector<BaseMap> const maps = []
        {
            std::vector<BaseMap> all;
            BaseMap basin{ 529, {}, { { "stables", 0 }, { "stable", 0 }, { "st", 0 }, { "blacksmith", 1 }, { "bs", 1 },
                { "smith", 1 }, { "farm", 2 }, { "lumber", 3 }, { "lumbermill", 3 }, { "mill", 3 }, { "lm", 3 },
                { "mine", 4 }, { "gm", 4 }, { "goldmine", 4 } } };
            char const* const basinNames[] = { "stables", "bs", "farm", "lm", "mine" };
            for (uint32 n = 0; n < BG_AB_DYNAMIC_NODES_COUNT; ++n)
                basin.sites.push_back({ BG_AB_NodePositions[n][0], BG_AB_NodePositions[n][1], BG_AB_NodePositions[n][2], basinNames[n] });
            all.push_back(basin);

            BaseMap gilneas{ 761, {}, { { "lighthouse", 0 }, { "lh", 0 }, { "waterworks", 1 }, { "ww", 1 }, { "water", 1 },
                { "mine", 2 }, { "mines", 2 } } };
            char const* const gilneasNames[] = { "lh", "ww", "mine" };
            for (uint32 n = 0; n < GILNEAS_BG_DYNAMIC_NODES_COUNT; ++n)
                gilneas.sites.push_back({ GILNEAS_BG_NodePositions[n][0], GILNEAS_BG_NodePositions[n][1],
                    GILNEAS_BG_NodePositions[n][2], gilneasNames[n] });
            all.push_back(gilneas);

            // Eye of the Storm: the towers' capture points are game objects (38 + tower).
            for (uint32 map : { 566u, 968u })
                all.push_back({ map, { { 0, 0, 0, "fel reaver" }, { 0, 0, 0, "blood elf" }, { 0, 0, 0, "draenei" }, { 0, 0, 0, "mage tower" } },
                    { { "frr", 0 }, { "fr", 0 }, { "fel", 0 }, { "reaver", 0 }, { "be", 1 }, { "bet", 1 }, { "blood", 1 },
                      { "dr", 2 }, { "draenei", 2 }, { "mt", 3 }, { "mage", 3 } } });

            BaseMap gorge{ 1105, {}, { { "goblin", 0 }, { "gob", 0 }, { "west", 0 }, { "center", 1 }, { "centre", 1 },
                { "mid", 1 }, { "middle", 1 }, { "panda", 2 }, { "pandaren", 2 }, { "east", 2 } } };
            char const* const gorgeNames[] = { "goblin", "mid", "panda" };
            for (uint32 n = 0; n < BG_DG_ALL_NODES_COUNT; ++n)
                gorge.sites.push_back({ BG_DG_NodePositions[n][0], BG_DG_NodePositions[n][1], BG_DG_NodePositions[n][2], gorgeNames[n] });
            all.push_back(gorge);

            // Silvershard Mines: the bases are the three carts, and they move.
            BaseMap mines{ 727, {}, { { "east", 0 }, { "lava", 0 }, { "water", 1 }, { "waterfall", 1 }, { "west", 1 },
                { "north", 2 }, { "troll", 2 } } };
            char const* const cartNames[] = { "east cart", "water cart", "north cart" };
            for (uint32 n = 0; n < SM_MINE_CART_MAX; ++n)
                mines.sites.push_back({ BG_SM_StartPos[n][0], BG_SM_StartPos[n][1], BG_SM_StartPos[n][2], cartNames[n] });
            all.push_back(mines);

            // Isle of Conquest, ICNodePointType order: the keeps are another matter (BotIsle.h).
            BaseMap isle{ 628, {}, { { "refinery", 0 }, { "ref", 0 }, { "oil", 0 }, { "quarry", 1 }, { "cobalt", 1 },
                { "docks", 2 }, { "dock", 2 }, { "hangar", 3 }, { "hanger", 3 }, { "airship", 3 },
                { "workshop", 4 }, { "ws", 4 }, { "shop", 4 } } };
            char const* const isleNames[] = { "refinery", "quarry", "docks", "hangar", "workshop" };
            for (uint32 n = NODE_TYPE_REFINERY; n <= NODE_TYPE_WORKSHOP; ++n)
                for (ICGo const& go : BG_IC_ObjSpawnlocs)
                    if (go.type == nodePointInitial[n].gameobject_type)
                        isle.sites.push_back({ go.x, go.y, go.z, isleNames[n] });
            all.push_back(isle);
            return all;
        }();
        return maps;
    }

    BaseMap const* BaseMapFor(uint32 mapId)
    {
        for (BaseMap const& map : BaseMaps())
            if (map.map == mapId)
                return &map;
        return nullptr;
    }

    // Carts are held by standing within 22 yards of them.
    float RadiusOf(BaseMap const& map) { return map.map == 727 ? 25.0f : BASE_RADIUS; }

    struct Line
    {
        uint32 due = 0;
        uint64 speaker = 0;
        std::string text;
    };

    struct TeamState
    {
        uint32 lastUse = 0;
        uint32 lastPlan = 0;
        std::map<uint64, int> plan;
        std::set<uint64> raiders; // Deepwind Gorge: off to the enemy cart
        std::vector<Base> bases;
        // Half the teams play it balanced.
        BotBgTeam::Style style = std::array{ BotBgTeam::Style::Balanced, BotBgTeam::Style::Balanced,
            BotBgTeam::Style::Offensive, BotBgTeam::Style::Defensive }[urand(0, 3)];

        int calledBase = -1;
        bool answered = true;
        uint32 callUntil = 0;
        float callX = 0.0f, callY = 0.0f, callZ = 0.0f;
        uint64 caller = 0;

        std::array<uint32, 8> baseSaid{ };
        uint32 teamSaid = 0;
        uint64 ownFlagBy = 0, foeFlagBy = 0;
        std::vector<Line> lines;
    };

    std::mutex stateLock;
    std::map<uint64, TeamState> states;

    bool Before(uint32 time) { return int32(time - getMSTime()) > 0; }

    TeamState& StateOf(Player const* player)
    {
        TeamState& state = states[uint64(player->GetInstanceId()) << 1 | (player->GetBGTeam() == HORDE)];
        state.lastUse = getMSTime();
        return state;
    }

    bool IsRealPlayer(Player const* player) { return !player->GetSession()->IsBot(); }

    // Whether anyone would read it.
    bool HasListener(Player const* bot)
    {
        Map::PlayerList const& players = bot->GetMap()->GetPlayers();
        for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
            if (Player* player = itr->GetSource())
                if (player->GetBGTeam() == bot->GetBGTeam() && IsRealPlayer(player))
                    return true;
        return false;
    }

    void Say(TeamState& state, uint64 speaker, std::string text)
    {
        state.lines.push_back({ getMSTime() + urand(700, 2500), speaker, std::move(text) });
        state.teamSaid = getMSTime() + CHAT_TEAM_PAUSE;
    }

    bool IsUp(GameObject const* go) { return go && go->IsInWorld() && go->isSpawned(); }

    // Owner and place of every base for the bot's team.
    void ReadBases(Player const* bot, Battleground* bg, BaseMap const& map, std::vector<Base>& bases)
    {
        bool const alliance = bot->GetBGTeam() == ALLIANCE;
        bases.assign(map.sites.size(), Base());
        BattlegroundMap* bgMap = bg->GetBgMap();
        auto object = [&](size_t index) -> GameObject*
        {
            return index < bg->BgObjects.size() && bg->BgObjects[index] ? bgMap->GetGameObject(bg->BgObjects[index]) : nullptr;
        };

        if (map.map == 566 || map.map == 968)
        {
            for (size_t n = 0; n < bases.size(); ++n)
            {
                if (GameObject* cap = object(38 + n))
                {
                    bases[n].x = cap->GetPositionX();
                    bases[n].y = cap->GetPositionY();
                }
                bool const ours = IsUp(object((alliance ? 2 : 14) + n * 3));
                bool const theirs = IsUp(object((alliance ? 14 : 2) + n * 3));
                bases[n].owner = ours ? Owner::Ours : theirs ? Owner::Theirs : Owner::Neutral;
            }
            return;
        }

        for (size_t n = 0; n < bases.size(); ++n)
        {
            bases[n].x = map.sites[n].x;
            bases[n].y = map.sites[n].y;
        }
        auto creature = [&](size_t index) -> Creature*
        {
            return index < bg->BgCreatures.size() && bg->BgCreatures[index] ? bgMap->GetCreature(bg->BgCreatures[index]) : nullptr;
        };
        if (map.map == 628)
        {
            BattlegroundIC const* isle = static_cast<BattlegroundIC const*>(bg);
            for (size_t n = 0; n < bases.size(); ++n)
                switch (isle->GetNodeState(uint8(n)))
                {
                    case NODE_STATE_CONTROLLED_A: bases[n].owner = alliance ? Owner::Ours : Owner::Theirs; break;
                    case NODE_STATE_CONFLICT_A:   bases[n].owner = alliance ? Owner::OursSoon : Owner::TheirsSoon; break;
                    case NODE_STATE_CONTROLLED_H: bases[n].owner = alliance ? Owner::Theirs : Owner::Ours; break;
                    case NODE_STATE_CONFLICT_H:   bases[n].owner = alliance ? Owner::TheirsSoon : Owner::OursSoon; break;
                    default: break;
                }
            return;
        }
        if (map.map == 727 || map.map == 1105)
        {
            for (size_t n = 0; n < bases.size(); ++n)
            {
                Creature* thing = creature(map.map == 727 ? BG_SM_CartTypes[n] : BG_DG_OBJECT_CAPT_POINT_START + n);
                if (!thing)
                    continue;
                bases[n].x = thing->GetPositionX();
                bases[n].y = thing->GetPositionY();
                auto held = [&](uint32 byAlliance, uint32 byHorde, Owner ours, Owner theirs)
                {
                    if (thing->HasAura(alliance ? byAlliance : byHorde))
                        bases[n].owner = ours;
                    else if (thing->HasAura(alliance ? byHorde : byAlliance))
                        bases[n].owner = theirs;
                };
                if (map.map == 727)
                    held(BG_SM_CONTROL_VISUAL_ALLIANCE, BG_SM_CONTROL_VISUAL_HORDE, Owner::Ours, Owner::Theirs);
                else
                {
                    held(BG_DG_CAPT_POINT_ALLIANCE_CONTEST, BG_DG_CAPT_POINT_HORDE_CONTEST, Owner::OursSoon, Owner::TheirsSoon);
                    held(BG_DG_CAPT_POINT_ALLIANCE_CONTROL, BG_DG_CAPT_POINT_HORDE_CONTROL, Owner::Ours, Owner::Theirs);
                }
            }
            return;
        }

        for (uint64 const guid : bg->BgObjects)
        {
            GameObject* go = guid ? bgMap->GetGameObject(guid) : nullptr;
            if (!IsUp(go))
                continue;
            Owner owner;
            switch (go->GetEntry())
            {
                case 180058: owner = alliance ? Owner::Ours : Owner::Theirs; break;
                case 180059: owner = alliance ? Owner::OursSoon : Owner::TheirsSoon; break;
                case 180060: owner = alliance ? Owner::Theirs : Owner::Ours; break;
                case 180061: owner = alliance ? Owner::TheirsSoon : Owner::OursSoon; break;
                default: continue; // a neutral banner, an aura, a door
            }
            for (Base& base : bases)
                if (go->GetExactDist2d(base.x, base.y) < 20.0f)
                    base.owner = owner;
        }
    }

    // Deepwind Gorge: a few go for the enemy's cart once there is gold on it, the same ones until
    // it is home. They leave the bases to the others.
    void PickRaiders(Player* bot, Battleground* bg, TeamState& state, std::vector<BotBgTeam::Bot>& bots)
    {
        bool const alliance = bot->GetBGTeam() == ALLIANCE;
        TeamId const foe = alliance ? TEAM_HORDE : TEAM_ALLIANCE;
        size_t wanted = 0;
        if (bg->GetFlagPickerGUID(foe) || bg->GetTeamScore(foe) >= CART_WORTH_IT)
            wanted = BotBgTeam::CartRaiders(unsigned(bots.size()), state.style);
        Base cart;
        cart.x = BG_DG_CartPositions[foe][0];
        cart.y = BG_DG_CartPositions[foe][1];
        auto cost = [&](BotBgTeam::Bot const& one)
        {
            return BotBgTeam::Distance(cart, one) - (state.raiders.count(one.guid) ? 1000.0f : 0.0f);
        };
        std::sort(bots.begin(), bots.end(), [&](BotBgTeam::Bot const& a, BotBgTeam::Bot const& b)
        {
            float const costA = cost(a), costB = cost(b);
            return costA != costB ? costA < costB : a.guid < b.guid;
        });
        wanted = std::min(wanted, bots.size());
        std::set<uint64> raiders;
        for (size_t i = 0; i < wanted; ++i)
            raiders.insert(bots[i].guid);
        state.raiders = std::move(raiders);
        bots.erase(bots.begin(), bots.begin() + wanted);
    }

    void Plan(Player* bot, Battleground* bg, BaseMap const& map, TeamState& state)
    {
        ReadBases(bot, bg, map, state.bases);
        bool const called = state.calledBase >= 0 && Before(state.callUntil);
        if (called)
            state.bases[state.calledBase].called = true;

        std::vector<BotBgTeam::Bot> bots;
        std::vector<unsigned> mates(state.bases.size(), 0);
        bool listener = false;
        Map::PlayerList const& players = bot->GetMap()->GetPlayers();
        for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        {
            Player* player = itr->GetSource();
            if (!player || !player->IsInWorld())
                continue;
            bool const mate = player->GetBGTeam() == bot->GetBGTeam();
            bool const real = IsRealPlayer(player);
            listener |= mate && real;
            if (!player->IsAlive())
                continue;
            for (size_t n = 0; n < state.bases.size(); ++n)
            {
                Base& base = state.bases[n];
                if (player->GetExactDist2d(base.x, base.y) > RadiusOf(map))
                    continue;
                if (mate)
                {
                    ++mates[n];
                    base.players += real;
                }
                else if (!player->HasStealthAura() && !player->HasInvisibilityAura())
                    ++base.enemies;
            }
            if (mate && !real && !BotRotation::CarriesFlag(player))
            {
                auto const last = state.plan.find(player->GetGUID());
                bots.push_back({ player->GetGUID(), player->GetPositionX(), player->GetPositionY(),
                    last == state.plan.end() ? -1 : last->second });
            }
        }

        if (map.map == 1105)
            PickRaiders(bot, bg, state, bots);
        BotBgTeam::Plan(state.bases, bots, state.style);
        state.plan.clear();
        for (BotBgTeam::Bot const& planned : bots)
            state.plan[planned.guid] = planned.base;

        if (!listener || !sPlayerbotMgr->BattlegroundChat())
            return;

        auto nearest = [&](size_t n) -> uint64
        {
            uint64 best = 0;
            float bestDist = 0.0f;
            for (BotBgTeam::Bot const& planned : bots)
            {
                float const dist = BotBgTeam::Distance(state.bases[n], planned);
                if (planned.base == int(n) && (!best || dist < bestDist))
                {
                    best = planned.guid;
                    bestDist = dist;
                }
            }
            return best;
        };
        if (called && !state.answered)
        {
            state.answered = true;
            static char const* const answers[] = { "omw ", "coming to ", "on my way, " };
            if (uint64 const speaker = nearest(state.calledBase))
                Say(state, speaker, std::string(answers[urand(0, 2)]) + map.sites[state.calledBase].name);
            return;
        }
        if (Before(state.teamSaid))
            return;
        for (size_t n = 0; n < state.bases.size(); ++n)
        {
            Base const& base = state.bases[n];
            // Only someone who is there can tell, and only when he needs the others.
            if (!BotBgTeam::Holding(base) || base.enemies <= mates[n] || !mates[n] || Before(state.baseSaid[n]))
                continue;
            uint64 const speaker = nearest(n);
            if (!speaker)
                continue;
            state.baseSaid[n] = getMSTime() + CHAT_BASE_PAUSE;
            Say(state, speaker, urand(0, 1) ? std::to_string(base.enemies) + " inc " + map.sites[n].name
                : std::string("inc ") + map.sites[n].name + " " + std::to_string(base.enemies));
            return;
        }
    }
}

BotBgTeam::Style BotBgCalls::StyleOf(Player const* bot)
{
    std::lock_guard<std::mutex> guard(stateLock);
    return StateOf(bot).style;
}

int BotBgCalls::BaseFor(Player* bot, Battleground* bg, std::vector<Base>& bases)
{
    BaseMap const* map = BaseMapFor(bg->GetMapId());
    if (!map)
        return -1;
    std::lock_guard<std::mutex> guard(stateLock);
    TeamState& state = StateOf(bot);
    auto planned = state.plan.find(bot->GetGUID());
    if (planned == state.plan.end() || getMSTimeDiff(state.lastPlan, getMSTime()) >= PLAN_INTERVAL)
    {
        state.lastPlan = getMSTime();
        Plan(bot, bg, *map, state);
        planned = state.plan.find(bot->GetGUID());
    }
    bases = state.bases;
    return planned == state.plan.end() ? -1 : planned->second;
}

bool BotBgCalls::IsRaider(Player const* bot)
{
    std::lock_guard<std::mutex> guard(stateLock);
    return StateOf(bot).raiders.count(bot->GetGUID()) != 0;
}

bool BotBgCalls::Hear(Player* from, std::string const& text)
{
    Battleground* bg = from ? from->GetBattleground() : nullptr;
    if (!bg || bg->isArena() || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;
    static std::vector<BaseName> const none;
    BaseMap const* map = BaseMapFor(bg->GetMapId());
    BotBgTeam::Call const call = BotBgTeam::ParseCall(text, map ? map->names : none);
    if (!call.call)
        return false;

    std::lock_guard<std::mutex> guard(stateLock);
    TeamState& state = StateOf(from);
    state.callUntil = getMSTime() + CALL_LASTS;
    state.answered = false;
    state.caller = from->GetGUID();
    from->GetPosition(state.callX, state.callY, state.callZ);
    state.calledBase = call.base;
    if (map && call.base < 0)
    {
        // "help": the base nearest to the player.
        float best = 0.0f;
        for (size_t n = 0; n < state.bases.size(); ++n)
        {
            float const dist = from->GetExactDist2d(state.bases[n].x, state.bases[n].y);
            if (state.calledBase < 0 || dist < best)
            {
                best = dist;
                state.calledBase = int(n);
            }
        }
    }
    state.lastPlan = 0;
    return true;
}

bool BotBgCalls::CalledTo(Player const* bot, float& x, float& y, float& z)
{
    std::lock_guard<std::mutex> guard(stateLock);
    TeamState& state = StateOf(bot);
    if (!Before(state.callUntil) || state.calledBase >= 0)
        return false;
    // The caller moves.
    if (Player* caller = ObjectAccessor::GetPlayer(*bot, state.caller))
        if (caller->IsAlive())
            caller->GetPosition(state.callX, state.callY, state.callZ);
    x = state.callX;
    y = state.callY;
    z = state.callZ;

    // The three nearest come, however far; one in a fight counts as further away.
    auto cost = [&](Player const* mate) { return mate->GetExactDist(x, y, z) + (mate->IsInCombat() ? 80.0f : 0.0f); };
    float const mine = cost(bot);
    unsigned nearer = 0;
    Map::PlayerList const& players = bot->GetMap()->GetPlayers();
    for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
        if (Player* mate = itr->GetSource())
            if (mate != bot && mate->IsAlive() && mate->GetBGTeam() == bot->GetBGTeam() && !IsRealPlayer(mate)
                && !BotRotation::CarriesFlag(mate))
            {
                float const other = cost(mate);
                nearer += other < mine || (other == mine && mate->GetGUID() < bot->GetGUID());
            }
    if (nearer >= 3)
        return false;
    if (!state.answered && sPlayerbotMgr->BattlegroundChat())
        Say(state, bot->GetGUID(), "omw");
    state.answered = true;
    return true;
}

void BotBgCalls::WatchFlags(Player* bot, Battleground* bg)
{
    TeamId const team = bot->GetBGTeam() == ALLIANCE ? TEAM_ALLIANCE : TEAM_HORDE;
    TeamId const foe = team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE;
    uint64 const ownFlagBy = bg->GetFlagPickerGUID(team);
    uint64 const foeFlagBy = bg->GetFlagPickerGUID(foe);
    std::lock_guard<std::mutex> guard(stateLock);
    TeamState& state = StateOf(bot);
    if (ownFlagBy == state.ownFlagBy && foeFlagBy == state.foeFlagBy)
        return;
    bool const stolen = ownFlagBy && ownFlagBy != state.ownFlagBy;
    bool const taken = foeFlagBy && foeFlagBy != state.foeFlagBy;
    state.ownFlagBy = ownFlagBy;
    state.foeFlagBy = foeFlagBy;
    if (Before(state.teamSaid) || !sPlayerbotMgr->BattlegroundChat() || !HasListener(bot))
        return;
    bool const cart = bg->GetMapId() == 1105;
    std::string const what = cart ? "cart" : "flag";
    if (taken)
    {
        Player* carrier = ObjectAccessor::GetPlayer(*bot, foeFlagBy);
        if (carrier && !IsRealPlayer(carrier))
            Say(state, foeFlagBy, urand(0, 1) ? "got the " + what + ", cover me" : "have " + what + ", need heals");
        else
            Say(state, bot->GetGUID(), cart ? "protect our cart" : "protect our fc");
    }
    else if (stolen)
        Say(state, bot->GetGUID(), urand(0, 1) || cart ? "they have our " + what : "get their fc");
}

void BotBgCalls::Speak(Player* bot)
{
    std::vector<std::string> texts;
    {
        std::lock_guard<std::mutex> guard(stateLock);
        TeamState& state = StateOf(bot);
        for (auto itr = state.lines.begin(); itr != state.lines.end();)
        {
            if (itr->speaker == bot->GetGUID() && !Before(itr->due))
            {
                texts.push_back(itr->text);
                itr = state.lines.erase(itr);
            }
            else if (getMSTimeDiff(itr->due, getMSTime()) > 10 * IN_MILLISECONDS && !Before(itr->due))
                itr = state.lines.erase(itr); // the speaker has left
            else
                ++itr;
        }
    }
    Group* group = bot->GetGroup();
    if (!group || !group->isBGGroup())
        return;
    for (std::string const& text : texts)
    {
        WorldPacket data;
        ChatHandler::BuildChatPacket(data, ChatMsg::CHAT_MSG_INSTANCE, Language::LANG_UNIVERSAL, bot, nullptr, text);
        group->BroadcastPacket(&data, false);
    }
}

std::string BotBgCalls::Describe(Battleground* bg)
{
    if (!bg->FindBgMap())
        return "";
    std::lock_guard<std::mutex> guard(stateLock);
    std::string text;
    for (uint32 team : { 0u, 1u })
    {
        auto const state = states.find(uint64(bg->GetInstanceID()) << 1 | team);
        if (state != states.end())
            text += std::string(team ? ", H " : ", A ") + BotBgTeam::Name(state->second.style);
    }
    if (bg->GetTypeID(true) == BattlegroundTypeId::BATTLEGROUND_VOP)
    {
        static char const* const orbNames[] = { "blue", "purple", "green", "orange" };
        text += ", orbs";
        for (uint32 orb = 0; orb < BG_VOP_ORB_COUNT; ++orb)
        {
            Player* keeper = ObjectAccessor::FindPlayer(static_cast<BattlegroundVOP*>(bg)->GetOrbKeeper(orb));
            text += std::string(" ") + orbNames[orb] + (keeper ? keeper->GetBGTeam() == HORDE ? " H" : " A" : " -");
        }
    }
    if (bg->GetTypeID(true) == BattlegroundTypeId::BATTLEGROUND_SM)
        for (uint32 lever : { SM_TRACK_SWITCH_EAST, SM_TRACK_SWITCH_NORTH })
            if (Creature* trackSwitch = bg->GetBgMap()->GetCreature(bg->BgCreatures[lever]))
                text += std::string(lever == SM_TRACK_SWITCH_EAST ? ", track switches east " : " north ")
                    + (trackSwitch->HasAura(BG_SM_TRACK_SWITCH_OPENED) ? "open" : "closed");
    BaseMap const* map = BaseMapFor(bg->GetMapId());
    if (!map)
        return text;
    text += ", bases (A there/sent, H there/sent)";
    for (size_t n = 0; n < map->sites.size(); ++n)
    {
        text += std::string(n ? ", " : " ") + map->sites[n].name;
        for (uint32 team : { 0u, 1u })
        {
            auto const state = states.find(uint64(bg->GetInstanceID()) << 1 | team);
            if (state == states.end() || n >= state->second.bases.size())
                continue;
            Base const& base = state->second.bases[n];
            unsigned there = 0, sent = 0;
            for (auto const& entry : bg->GetPlayers())
                if (Player* player = ObjectAccessor::FindPlayer(entry.first))
                    there += player->IsAlive() && (player->GetBGTeam() == HORDE) == (team == 1)
                        && player->GetExactDist2d(base.x, base.y) <= RadiusOf(*map);
            for (auto const& planned : state->second.plan)
                sent += planned.second == int(n);
            text += (team ? " H" : " A") + std::to_string(there) + "/" + std::to_string(sent)
                + (base.owner == Owner::Ours ? "*" : base.owner == Owner::OursSoon ? "+" : "");
        }
    }
    return text;
}

void BotBgCalls::Cleanup()
{
    std::lock_guard<std::mutex> guard(stateLock);
    for (auto itr = states.begin(); itr != states.end();)
        if (getMSTimeDiff(itr->second.lastUse, getMSTime()) > STATE_LASTS)
            itr = states.erase(itr);
        else
            ++itr;
}
