/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Playerbots module - team play on a battleground with bases (Arathi Basin, the Battle
* for Gilneas, the towers of Eye of the Storm): who goes to which base, and what the
* calls in the chat ("inc farm", "help bs", "3 lm") mean.
*
* Plain logic, no core types (tests/BotBgTeamTests.cpp).
*/

#ifndef _SF_BOT_BG_TEAM_H
#define _SF_BOT_BG_TEAM_H

#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdint>
#include <string>
#include <string_view>
#include <vector>

namespace BotBgTeam
{
    // How a team plays this match (idea from mod-playerbots): no two matches alike.
    enum class Style { Balanced, Offensive, Defensive };

    inline char const* Name(Style style)
    {
        return style == Style::Offensive ? "offensive" : style == Style::Defensive ? "defensive" : "balanced";
    }

    // Flag maps: how many in ten stay at the own flag.
    inline unsigned DefendersInTen(Style style)
    {
        return style == Style::Offensive ? 2 : style == Style::Defensive ? 5 : 3;
    }

    // Deepwind Gorge: how many go for the enemy's cart.
    inline unsigned CartRaiders(unsigned bots, Style style)
    {
        unsigned const raiders = style == Style::Offensive ? 3 : style == Style::Defensive ? 1 : 2;
        return std::min(raiders, bots / 3);
    }

    // Temple of Kotmogu: who fetches which orb. Each free orb gets the nearest one left, the
    // shortest way first. Returns an index into `bots` per orb, -1 for none.
    struct Spot
    {
        float x = 0.0f, y = 0.0f;
    };

    inline std::vector<int> ShareOrbs(std::vector<Spot> const& orbs, std::vector<Spot> const& bots)
    {
        std::vector<int> taker(orbs.size(), -1);
        std::vector<bool> busy(bots.size(), false);
        for (size_t round = 0; round < orbs.size(); ++round)
        {
            int bestOrb = -1, bestBot = -1;
            float best = 0.0f;
            for (size_t orb = 0; orb < orbs.size(); ++orb)
                for (size_t bot = 0; bot < bots.size() && taker[orb] < 0; ++bot)
                {
                    float const way = std::hypot(orbs[orb].x - bots[bot].x, orbs[orb].y - bots[bot].y);
                    if (!busy[bot] && (bestOrb < 0 || way < best))
                    {
                        bestOrb = int(orb);
                        bestBot = int(bot);
                        best = way;
                    }
                }
            if (bestOrb < 0)
                break;
            taker[bestOrb] = bestBot;
            busy[bestBot] = true;
        }
        return taker;
    }

    // Of those without an orb, how many in six hunt the enemy's carriers; the others guard the own.
    inline unsigned HuntersInSix(Style style)
    {
        return style == Style::Offensive ? 4 : style == Style::Defensive ? 2 : 3;
    }

    enum class Owner { Neutral, Ours, OursSoon, Theirs, TheirsSoon };

    struct Base
    {
        float x = 0.0f, y = 0.0f;
        Owner owner = Owner::Neutral;
        unsigned enemies = 0;       // enemy players there
        unsigned players = 0;       // real players of the team there: they count, but take no orders
        bool called = false;        // a player asked for help here
    };

    struct Bot
    {
        uint64_t guid = 0;
        float x = 0.0f, y = 0.0f;
        int base = -1;              // where it was going; in: the last plan, out: this one
    };

    inline float Distance(Base const& base, Bot const& bot)
    {
        return std::hypot(base.x - bot.x, base.y - bot.y);
    }

    inline bool Holding(Base const& base) { return base.owner == Owner::Ours || base.owner == Owner::OursSoon; }

    // How many the base should have. Quiet bases get a sentry, attacked ones enough to win.
    inline unsigned Wanted(Base const& base, unsigned team, Style style = Style::Balanced)
    {
        unsigned const most = std::max(2u, team / 2);
        unsigned wanted = 0;
        if (Holding(base))
        {
            wanted = base.enemies ? base.enemies + 1 : (base.owner == Owner::OursSoon || team >= 12 ? 2u : 1u);
            if (!base.enemies && style == Style::Offensive)
                wanted = 1;
            if (style == Style::Defensive)
                ++wanted;
        }
        else if (base.owner == Owner::TheirsSoon)
            wanted = std::max(3u, base.enemies + 1); // just lost: it can still be taken back
        if (base.called)
            wanted = std::max({ wanted + 1, base.enemies + 2, 3u });
        return std::min(wanted, most);
    }

    // Lower comes first.
    inline int Priority(Base const& base)
    {
        if (base.called)
            return 0;
        if (base.owner == Owner::TheirsSoon)
            return 1;
        if (Holding(base))
            return base.enemies ? 2 : 3;
        return 4;
    }

    // Gives every bot a base. Nearest first, and a bot stays with its base unless another
    // needs it: a team that turns round at every report defends nothing.
    inline void Plan(std::vector<Base> const& bases, std::vector<Bot>& bots, Style style = Style::Balanced)
    {
        if (bases.empty())
            return;
        unsigned team = unsigned(bots.size());
        for (Base const& base : bases)
            team += base.players;

        std::vector<int> last(bots.size());
        for (size_t i = 0; i < bots.size(); ++i)
        {
            last[i] = bots[i].base;
            bots[i].base = -1;
        }
        auto send = [&](size_t target, unsigned count)
        {
            while (count)
            {
                int best = -1;
                float bestCost = 0.0f;
                for (size_t i = 0; i < bots.size(); ++i)
                {
                    if (bots[i].base >= 0)
                        continue;
                    float cost = Distance(bases[target], bots[i]);
                    if (last[i] == int(target))
                        cost = cost * 0.5f - 20.0f;
                    if (best < 0 || cost < bestCost || (cost == bestCost && bots[i].guid < bots[best].guid))
                    {
                        best = int(i);
                        bestCost = cost;
                    }
                }
                if (best < 0)
                    return;
                bots[best].base = int(target);
                --count;
            }
        };

        std::vector<size_t> order(bases.size());
        for (size_t i = 0; i < order.size(); ++i)
            order[i] = i;
        std::stable_sort(order.begin(), order.end(),
            [&](size_t a, size_t b) { return Priority(bases[a]) < Priority(bases[b]); });
        for (size_t base : order)
        {
            unsigned const wanted = Wanted(bases[base], team, style);
            send(base, wanted > bases[base].players ? wanted - bases[base].players : 0);
        }

        // Everyone left attacks: two groups at most, on the bases nearest to them. A team that
        // holds nothing goes for one base together.
        std::vector<size_t> attack;
        for (size_t i = 0; i < bases.size(); ++i)
            if (!Holding(bases[i]))
                attack.push_back(i);
        unsigned left = 0;
        for (Bot const& bot : bots)
            left += bot.base < 0;
        if (!left)
            return;
        if (attack.empty())
        {
            // All bases held: spread over them.
            for (size_t i = 0; left; ++i, --left)
                send(order[i % order.size()], 1);
            return;
        }
        auto far = [&](size_t base)
        {
            float sum = 0.0f;
            for (size_t i = 0; i < bots.size(); ++i)
                if (bots[i].base < 0)
                    sum += Distance(bases[base], bots[i]) - (last[i] == int(base) ? 60.0f : 0.0f);
            return sum + 40.0f * float(bases[base].enemies * left);
        };
        std::stable_sort(attack.begin(), attack.end(), [&](size_t a, size_t b) { return far(a) < far(b); });
        bool const beaten = std::none_of(bases.begin(), bases.end(), Holding)
            && std::any_of(bases.begin(), bases.end(), [](Base const& base) { return base.owner == Owner::Theirs; });
        if (attack.size() > 1 && left >= 5 && !beaten)
        {
            send(attack[0], (left + 1) / 2);
            send(attack[1], left / 2);
        }
        else
            send(attack[0], left);
    }

    // --- Calls in the chat ---

    struct BaseName
    {
        char const* word; // lower case
        int base;
    };

    struct Call
    {
        bool call = false;
        int base = -1; // -1: where the caller is
    };

    // "inc farm", "3 at bs!!", "help", "def lm pls", "stables under attack". A plain sentence is no call.
    inline Call ParseCall(std::string_view text, std::vector<BaseName> const& names)
    {
        std::vector<std::string> words;
        std::string word;
        for (char const ch : text)
        {
            unsigned char const c = static_cast<unsigned char>(ch);
            if (std::isalnum(c))
                word += char(std::tolower(c));
            else if (!word.empty() && ch != '\'')
            {
                words.push_back(word);
                word.clear();
            }
        }
        if (!word.empty())
            words.push_back(word);

        Call result;
        if (words.empty() || words.size() > 6)
            return result;
        bool alarm = false, negative = false;
        for (std::string const& w : words)
        {
            for (char const* k : { "inc", "incoming", "incs", "help", "def", "defend", "attack", "go", "back", "need", "push", "cap", "retake" })
                alarm |= w == k;
            for (char const* k : { "no", "not", "dont", "safe", "clear", "nice", "gj", "lost", "leave" })
                negative |= w == k;
            alarm |= w.size() <= 2 && std::isdigit(static_cast<unsigned char>(w[0]));
            for (BaseName const& name : names)
                if (w == name.word)
                    result.base = name.base;
        }
        if (negative)
            return Call();
        // A bare base name is a call as well.
        result.call = result.base >= 0 ? alarm || words.size() == 1
            : words.size() <= 3 && (words[0] == "inc" || words[0] == "help" || words[0] == "incoming");
        if (!result.call)
            result.base = -1;
        return result;
    }
}

#endif
