/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

/*
 * MADE UP: scripts for Pandaria quests that no source scripts (LoA, pandaria_5.4.8, TrinityCore) and that have no
 * sniffed data (owner's choice, 2026-12-09: "place and script them", marked as made up). What happens is chosen from
 * the quest text and from Questie's objective hints; none of it is how the retail game plays the quest. The real
 * quests are often scenes, phases or vehicles; here they are talk-and-credit, a follower, attack waves or an item used
 * next to a creature. Replace any of them when real data turns up.
 *
 *  - npc_madeup_quest_talker: a table of gossip options (TalkRows). Choosing one makes the creature say a few lines,
 *    then gives the quest credit(s); a row can also take an item, teleport the player or summon a follower.
 *  - npc_madeup_quest_follower: a summoned NPC who follows the player and gives the credit at a place.
 *  - go_madeup_quest_credit / go_madeup_quest_waves: objects that give a credit, or start attack waves.
 *  - Chao the Voice's duel, Jiao the leviathan, Kaz'tik's dig, Instructor Windblade's course, and item spells.
 */

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "GameObjectAI.h"
#include "SpellScript.h"
#include "Player.h"
#include "ObjectMgr.h"
#include "ObjectAccessor.h"
#include "TemporarySummon.h"
#include "MoveSplineInit.h"
#include <iterator>
#include <list>
#include "Vehicle.h"
#include <set>
#include <vector>

namespace MadeUp
{
    struct Place
    {
        uint32 Map;
        float X, Y, Z, O;
    };

    // Report quests that send you to the place they tell about: on completion you are taken back to the teller.
    struct QuestReturn
    {
        uint32 Quest;
        Place Back;
    };

    QuestReturn const Returns[] =
    {
        { 29726, { 870, -171.0f, -2674.0f, 0.5f, 3.9f } },  // SI:7 Report: Hostile Natives -> Little Lu
        { 29727, { 870, -160.0f, -2661.0f, 1.0f, 3.9f } },  // SI:7 Report: Take No Prisoners -> Amber Kearnen
    };

    bool CreditDone(Player* player, uint32 quest, uint32 objectId)
    {
        Quest const* q = sObjectMgr->GetQuestTemplate(quest);
        QuestObjective const* objective = q ? q->GetQuestObjectiveXObjectId(objectId) : nullptr;
        if (!objective)
            return true;
        return player->IsQuestObjectiveComplete(q, *objective);
    }

    void GiveCredit(Player* player, uint32 quest, uint32 credit, bool gameObject = false)
    {
        if (!credit || player->GetQuestStatus(quest) != QUEST_STATUS_INCOMPLETE || CreditDone(player, quest, credit))
            return;

        if (gameObject)
            player->KillCreditGO(credit);
        else
            player->KilledMonsterCredit(credit);

        if (player->GetQuestStatus(quest) != QUEST_STATUS_COMPLETE)
            return;

        for (QuestReturn const& r : Returns)
            if (r.Quest == quest)
            {
                Place back = r.Back;
                player->m_Events.Schedule(3000, [player, back]()
                {
                    player->TeleportTo(back.Map, back.X, back.Y, back.Z, back.O);
                });
            }
    }

    void SayLine(Creature* creature, char const* line, Player* player)
    {
        if (line[0] == '<')
            creature->MonsterTextEmote(line, player);
        else
            creature->MonsterSay(line, Language::LANG_UNIVERSAL, player);
    }

    enum TalkFlags
    {
        TF_TAKE_ITEM        = 0x01,  // ReqItem is taken when the option is chosen
        TF_ONCE_PER_SPAWN   = 0x02,  // each spawn helps a player once
        TF_DESPAWN          = 0x04,  // the creature despawns afterwards (and respawns)
        TF_NEXT_CREDIT      = 0x08,  // give only the first of Credits not yet done
    };

    struct TalkRow
    {
        uint32 Entry;
        uint32 Quest;
        uint32 Credits[2];
        char const* Option;
        char const* Lines[4];       // said 4 s apart; "<...>" is an emote
        uint32 ReqItem;
        uint32 ReqCredit;           // objective that must be done first
        uint32 Summon;              // follower summoned next to the player at the end
        Place Tele;                 // teleport at the end (Map 0: none)
        uint32 Flags;
    };

    Place const NoTele = { 0, 0.0f, 0.0f, 0.0f, 0.0f };

    TalkRow const TalkRows[] =
    {
        // ---- The Jade Forest ----
        // SI:7 Report: Hostile Natives (29726): Little Lu takes you to the place of her report.
        { 55284, 29726, { 0, 0 }, "Show me where it happened.",
          { "We went north, into the forest, past a sign telling us to stay out.", "There were jade statues everywhere. Some of them looked... too lifelike.", "Come, see for yourself.", nullptr },
          0, 0, 0, { 870, 1475.0f, -1335.0f, 246.5f, 1.2f }, 0 },
        { 55378, 29726, { 55378, 0 }, "Inspect the statue.", { "<The jade figure is carved in perfect detail, down to the fear on its face.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, 0 },
        { 55380, 29726, { 55380, 0 }, "Inspect the statue.", { "<Thin cracks run through the jade. Something moved inside it once.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, 0 },
        { 55381, 29726, { 55381, 0 }, "Who are you?",
          { "Visitors! How lovely. Few come up the hill any more.", "Do stay a while. My garden of statues is always growing.", nullptr, nullptr }, 0, 0, 0, NoTele, 0 },
        // SI:7 Report: Take No Prisoners (29727): Amber Kearnen takes you to the hozen camp; Sully follows you through it.
        { 55283, 29727, { 0, 0 }, "Show me what happened at the hozen village.",
          { "Sully went in alone to scout the village. Well, not quite alone.", "Someone had to get him past the guards. Take him through, and keep him out of trouble.", nullptr, nullptr },
          0, 0, 55408, { 870, 1276.0f, -520.0f, 345.5f, 1.3f }, 0 },
        // A Perfect Match (29903): hand the Alliance equipment to nine Pearlfin Aqualytes.
        { 54959, 29903, { 56601, 0 }, "Here, take this equipment.", { "<The jinyu tests the weight of the new weapon and nods.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, TF_ONCE_PER_SPAWN },
        { 56585, 29903, { 56601, 0 }, "Here, take this equipment.", { "<The jinyu straps on the new armor.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, TF_ONCE_PER_SPAWN },
        { 56591, 29903, { 56601, 0 }, "Here, take this equipment.", { "<The jinyu takes the gear with a bow.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, TF_ONCE_PER_SPAWN },
        { 56592, 29903, { 56601, 0 }, "Here, take this equipment.", { "<The jinyu looks the gear over and nods.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, TF_ONCE_PER_SPAWN },
        // What's Mined Is Yours (29930): ride the jade cart from the quarry to Emperor's Omen.
        { 56527, 29930, { 56508, 0 }, "Climb on the back of the cart.",
          { "<Hao grabs the cart's handles and starts pulling.>", "<The cart rattles down the road toward Emperor's Omen.>", nullptr, nullptr },
          0, 0, 0, { 870, 2396.0f, -2101.0f, 231.0f, 3.9f }, 0 },

        // ---- Valley of the Four Winds ----
        // The Fabulous Miss Fanny (29912): she throws each food down to Thunderfoot Ranch.
        { 56192, 29912, { 56229, 0 }, "Please send Ang's Summer Watermelon to Liang.", { "<Miss Fanny hurls the watermelon down the valley toward Thunderfoot Ranch.>", nullptr, nullptr, nullptr }, 75258, 0, 0, NoTele, TF_TAKE_ITEM },
        { 56192, 29912, { 56230, 0 }, "Please send Ang's Giant Pink Turnip to Liang.", { "<Miss Fanny hurls the turnip down the valley toward Thunderfoot Ranch.>", nullptr, nullptr, nullptr }, 75259, 0, 0, NoTele, TF_TAKE_ITEM },
        { 56192, 29912, { 55375, 0 }, "Please send Pang's Extra-Spicy Tofu to Liang.", { "<Miss Fanny hurls the tofu down the valley toward Thunderfoot Ranch.>", nullptr, nullptr, nullptr }, 75256, 0, 0, NoTele, TF_TAKE_ITEM },
        // Barreling Along (30172): Mudmug follows you to Halfhill (also given on accepting the quest).
        { 56474, 30172, { 0, 0 }, "Lead the way, Mudmug. Follow me.", { "Right behind ya!", nullptr, nullptr, nullptr }, 0, 0, 58341, NoTele, 0 },
        // Broken Dreams (29952): Chen tells his story.
        { 56133, 29952, { 56680, 0 }, "Tell me what happened at the brewery.",
          { "<Chen takes a long drink.>", "I found the Stormstout Brewery at last... and it was overrun. Hozen, virmen, and worse.", "Uncle Gao was nowhere to be seen. The family brewery, in ruins.", "So much for coming home." },
          0, 0, 0, NoTele, 0 },
        // Water, Water Everywhere (30317): water the Dusty Spots in the Heartland.
        { 59574, 30317, { 59574, 0 }, "Throw water on the dry ground.", { "<The dry earth soaks up the water.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, TF_ONCE_PER_SPAWN | TF_DESPAWN },

        // ---- Krasarang Wilds and Kun-Lai Summit ----
        // Bugging Out (32383): plant a bug on the three mogu statues around the camp.
        { 68913, 32383, { 68484, 68487 }, "Plant a disguised bug on the statue.", { "<You tuck the bug into the statue's base.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, TF_ONCE_PER_SPAWN | TF_NEXT_CREDIT },
        { 68913, 32383, { 68488, 0 }, "Plant a disguised bug on the statue.", { "<You tuck the bug into the statue's base.>", nullptr, nullptr, nullptr }, 0, 68487, 0, NoTele, TF_ONCE_PER_SPAWN },
        // Breath of Darkest Shadow (32401): with Ishi beaten, strike the Divine Bell.
        { 68873, 32401, { 68873, 0 }, "Strike the Divine Bell with the Harmonic Mallet.", { "<The bell cracks with a deafening note, then shatters.>", nullptr, nullptr, nullptr }, 0, 68936, 0, NoTele, 0 },

        // ---- Townlong Steppes ----
        // Bad Yak (30929): four ways to test Ruthers.
        { 61163, 30929, { 61606, 0 }, "Gently pet Ruthers.", { "<Ruthers snorts and leans into your hand.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, 0 },
        { 61163, 30929, { 61607, 0 }, "Offer Ruthers an apple.", { "<Ruthers sniffs the apple and turns away.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, 0 },
        { 61163, 30929, { 61608, 0 }, "Lightly nudge Ruthers.", { "<Ruthers does not move an inch.>", nullptr, nullptr, nullptr }, 0, 0, 0, NoTele, 0 },
        { 61163, 30929, { 61609, 0 }, "Attempt to mount Ruthers.", { "<Ruthers lies down the moment you try to climb on. This yak is not going anywhere.>", nullptr, nullptr, nullptr }, 0, 61608, 0, NoTele, 0 },

        // ---- Dread Wastes ----
        // Bind the Glamour (31084): Chief Rikkitun enchants the Forked Blade.
        { 62771, 31084, { 63119, 0 }, "I am ready. Enchant the blade.",
          { "Hold the blade still. The old words are long, and I am out of practice.", "<Chief Rikkitun chants over the Forked Blade. Its edge begins to shimmer.>", "It is done. The glamour is bound.", nullptr },
          0, 0, 0, NoTele, 0 },
        // Evie Stormstout (31077): Chen's eulogy at the Sunset Brewgarden.
        { 67138, 31077, { 65408, 62964 }, "I'm here, Chen.",
          { "Thank you for coming.", "Evie was small, but she never backed down from anything. Not once.", "She wanted to see the world, like her uncle. I hope she saw enough of it.", "Rest well, little warrior." },
          0, 0, 0, NoTele, 0 },
    };

    // Busy talks and spent spawns: (creature guid, player guid).
    std::set<std::pair<uint64, uint64>> Busy;
    std::set<std::pair<uint64, uint64>> Spent;

    bool RowVisible(TalkRow const& row, Player* player, Creature* creature)
    {
        if (player->GetQuestStatus(row.Quest) != QUEST_STATUS_INCOMPLETE)
            return false;
        if (row.ReqItem && !player->HasItemCount(row.ReqItem))
            return false;
        if (row.ReqCredit && !CreditDone(player, row.Quest, row.ReqCredit))
            return false;
        std::pair<uint64, uint64> key(creature->GetGUID(), player->GetGUID());
        if (Busy.count(key) || ((row.Flags & TF_ONCE_PER_SPAWN) && Spent.count(key)))
            return false;
        if (!row.Credits[0])
            return true;                                // teleport or summon rows
        return !CreditDone(player, row.Quest, row.Credits[0]) || (row.Credits[1] && !CreditDone(player, row.Quest, row.Credits[1]));
    }

    enum Misc
    {
        GOSSIP_SENDER_MADEUP = 9301,
    };

    void FinishTalk(TalkRow const& row, Creature* creature, Player* player)
    {
        if (row.Flags & TF_NEXT_CREDIT)
        {
            for (uint32 credit : row.Credits)
                if (credit && !CreditDone(player, row.Quest, credit))
                {
                    GiveCredit(player, row.Quest, credit);
                    break;
                }
        }
        else
            for (uint32 credit : row.Credits)
                GiveCredit(player, row.Quest, credit);

        if (row.Tele.Map)
            player->TeleportTo(row.Tele.Map, row.Tele.X, row.Tele.Y, row.Tele.Z, row.Tele.O);

        if (row.Summon)
        {
            uint32 entry = row.Summon;
            player->m_Events.Schedule(row.Tele.Map ? 2000 : 0, [player, entry]()
            {
                player->SummonCreature(entry, player->GetPositionX() + 2.0f, player->GetPositionY(), player->GetPositionZ(), player->GetOrientation(),
                    TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 15 * MINUTE * IN_MILLISECONDS);
            });
        }

        if (row.Flags & TF_DESPAWN)
            creature->DespawnOrUnsummon(1000);
    }
}

using namespace MadeUp;

class npc_madeup_quest_talker : public CreatureScript
{
public:
    npc_madeup_quest_talker() : CreatureScript("npc_madeup_quest_talker") { }

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        std::vector<uint32> rows;
        for (uint32 i = 0; i < std::size(TalkRows); ++i)
            if (TalkRows[i].Entry == creature->GetEntry() && RowVisible(TalkRows[i], player, creature))
                rows.push_back(i);

        if (rows.empty())
            return false;

        player->PrepareGossipMenu(creature, creature->GetCreatureTemplate()->GossipMenuId, true);
        for (uint32 i : rows)
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, TalkRows[i].Option, GOSSIP_SENDER_MADEUP, i);
        player->SendPreparedGossip(creature);
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* creature, uint32 sender, uint32 action) override
    {
        if (sender != GOSSIP_SENDER_MADEUP || action >= std::size(TalkRows))
            return false;

        player->CLOSE_GOSSIP_MENU();
        TalkRow const& row = TalkRows[action];
        if (row.Entry != creature->GetEntry() || !RowVisible(row, player, creature))
            return true;

        if ((row.Flags & TF_TAKE_ITEM) && row.ReqItem)
            player->DestroyItemCount(row.ReqItem, 1, true);

        std::pair<uint64, uint64> key(creature->GetGUID(), player->GetGUID());
        Busy.insert(key);
        if (row.Flags & TF_ONCE_PER_SPAWN)
            Spent.insert(key);

        creature->SetFacingToObject(player);
        uint64 playerGuid = player->GetGUID();
        uint32 delay = 0;
        for (char const* line : row.Lines)
        {
            if (!line)
                break;
            creature->m_Events.Schedule(delay, [creature, line, playerGuid]()
            {
                SayLine(creature, line, ObjectAccessor::GetPlayer(*creature, playerGuid));
            });
            delay += 4000;
        }

        creature->m_Events.Schedule(delay ? delay - 1000 : 0, [creature, action, playerGuid, key]()
        {
            Busy.erase(key);
            if (Player* target = ObjectAccessor::GetPlayer(*creature, playerGuid))
                FinishTalk(TalkRows[action], creature, target);
        });
        return true;
    }

    // Barreling Along: Mudmug comes along as soon as the quest is taken.
    bool OnQuestAccept(Player* player, Creature* creature, Quest const* quest) override
    {
        for (TalkRow const& row : TalkRows)
            if (row.Entry == creature->GetEntry() && row.Quest == quest->GetQuestId() && row.Summon && !row.Tele.Map)
                player->SummonCreature(row.Summon, creature->GetPositionX(), creature->GetPositionY(), creature->GetPositionZ(), creature->GetOrientation(),
                    TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 15 * MINUTE * IN_MILLISECONDS);
        return false;
    }
};

namespace MadeUp
{
    struct FollowRow
    {
        uint32 Entry;
        uint32 Quest;
        uint32 Credit;
        float X, Y, Z, Radius;
        char const* Start;
        char const* Arrive;
    };

    FollowRow const FollowRows[] =
    {
        // Sully through the Grookin hozen camp, to the ridge north of it.
        { 55408, 29727, 55408, 1318.4f, -398.4f, 361.9f, 12.0f, "Lead on. Quietly, if ye can manage it.", "Made it through! Not a scratch on me. Let's get back to the others." },
        // Mudmug to the Gilded Fan in Halfhill.
        { 58341, 30172, 58341, -195.0f, 484.3f, 187.4f, 15.0f, "These barrels ain't gettin' any lighter. Lead the way!", "Halfhill! Home sweet home. Chen's gonna love these." },
    };
}

class npc_madeup_quest_follower : public CreatureScript
{
public:
    npc_madeup_quest_follower() : CreatureScript("npc_madeup_quest_follower") { }

    struct npc_madeup_quest_followerAI : public ScriptedAI
    {
        npc_madeup_quest_followerAI(Creature* creature) : ScriptedAI(creature), row(nullptr), playerGuid(0), checkTimer(1000), done(false)
        {
            for (FollowRow const& r : FollowRows)
                if (r.Entry == creature->GetEntry())
                    row = &r;
        }

        void IsSummonedBy(Unit* summoner) override
        {
            if (!row || summoner->GetTypeId() != TypeID::TYPEID_PLAYER)
                return;
            playerGuid = summoner->GetGUID();
            me->SetReactState(REACT_PASSIVE);
            me->GetMotionMaster()->MoveFollow(summoner, PET_FOLLOW_DIST, PET_FOLLOW_ANGLE);
            me->MonsterSay(row->Start, Language::LANG_UNIVERSAL, summoner);
        }

        void UpdateAI(uint32 diff) override
        {
            if (!row || !playerGuid || done)
                return;
            if (checkTimer > diff)
            {
                checkTimer -= diff;
                return;
            }
            checkTimer = 1000;

            Player* player = ObjectAccessor::GetPlayer(*me, playerGuid);
            if (!player || !player->IsInWorld() || player->GetQuestStatus(row->Quest) != QUEST_STATUS_INCOMPLETE || !me->IsWithinDistInMap(player, 100.0f))
            {
                done = true;
                me->DespawnOrUnsummon(1000);
                return;
            }

            if (me->GetDistance(row->X, row->Y, row->Z) <= row->Radius)
            {
                done = true;
                me->MonsterSay(row->Arrive, Language::LANG_UNIVERSAL, player);
                GiveCredit(player, row->Quest, row->Credit);
                me->GetMotionMaster()->Clear();
                me->DespawnOrUnsummon(5000);
            }
        }

        FollowRow const* row;
        uint64 playerGuid;
        uint32 checkTimer;
        bool done;
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_madeup_quest_followerAI(creature);
    }
};

namespace MadeUp
{
    // Objects that give a credit (and maybe an item) when used.
    struct GoCreditRow
    {
        uint32 Entry;
        uint32 Quest;
        uint32 Credit;
        bool CreditIsObject;
        uint32 Item;
        bool Block;         // true: the object does nothing else
    };

    GoCreditRow const GoCreditRows[] =
    {
        { 209615, 29726, 209615, true,  0,     false },  // SI:7 Report: Hostile Natives: the "Stay out" sign
        { 214477, 30277, 65286,  false, 87790, true  },  // The Crumbling Hall: the final spirit wall hides the Ancient Guo-Lai Artifact
    };
}

class go_madeup_quest_credit : public GameObjectScript
{
public:
    go_madeup_quest_credit() : GameObjectScript("go_madeup_quest_credit") { }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        for (GoCreditRow const& row : GoCreditRows)
        {
            if (row.Entry != go->GetEntry() || player->GetQuestStatus(row.Quest) != QUEST_STATUS_INCOMPLETE)
                continue;
            if (row.Item && !player->HasItemCount(row.Item, 1, true))
                player->AddItem(row.Item, 1);
            GiveCredit(player, row.Quest, row.Credit, row.CreditIsObject);
            return row.Block;
        }
        return false;
    }
};

namespace MadeUp
{
    struct WaveRow
    {
        uint32 Owner;           // object or creature entry
        uint32 Quest;
        uint32 StartCredit;     // given when the waves start
        uint32 EndCredit;       // given when every wave is dead
        uint32 Waves[3][3];
        float Distance;
        char const* Start;      // emote when the waves start
    };

    WaveRow const WaveRows[] =
    {
        // Kypari Zar (31022): the Sonar Tower wakes the coldbite nest; hold them off while Korven looks at the tree.
        { 212933, 31022, 63286, 63287, { { 62228, 62228, 62228 }, { 62228, 62228, 62228 }, { 0, 0, 0 } }, 18.0f,
          "<The Sonar Tower hums. Something stirs in the nest below the tree.>" },
        // Battle Axe of the Thunder King (30642): the guardians of the axe wake when someone reaches for it.
        { 211396, 30642, 0, 60376, { { 60373, 60373, 0 }, { 61451, 0, 0 }, { 0, 0, 0 } }, 14.0f,
          "<The chamber's guardians stir as you reach for the axe.>" },
        // Reunited (31091): Kaz'tik digs; crabs come out of the mud.
        { 63876, 31091, 0, 64013, { { 63368, 63368, 0 }, { 63368, 63368, 63368 }, { 0, 0, 0 } }, 16.0f,
          "<Kaz'tik begins to dig.>" },
    };

    WaveRow const* FindWaveRow(uint32 owner)
    {
        for (WaveRow const& row : WaveRows)
            if (row.Owner == owner)
                return &row;
        return nullptr;
    }

    // Shared by the object and creature owners.
    struct WaveRunner
    {
        WaveRow const* Row = nullptr;
        uint64 PlayerGuid = 0;
        uint32 Wave = 0;
        uint32 Timer = 0;
        uint32 Elapsed = 0;
        std::vector<uint64> Alive;

        bool Running() const { return PlayerGuid != 0; }

        void Start(WorldObject* owner, WaveRow const* row, Player* player)
        {
            Row = row;
            PlayerGuid = player->GetGUID();
            Wave = 0;
            Timer = 3000;
            Elapsed = 0;
            Alive.clear();
            owner->MonsterTextEmote(row->Start, player);
            GiveCredit(player, row->Quest, row->StartCredit);
        }

        void Stop(WorldObject* owner)
        {
            for (uint64 guid : Alive)
                if (Creature* c = ObjectAccessor::GetCreature(*owner, guid))
                    c->DespawnOrUnsummon();
            Alive.clear();
            PlayerGuid = 0;
        }

        // Returns true once every wave is dead (credit given).
        bool Update(WorldObject* owner, uint32 diff)
        {
            if (!Running())
                return false;

            Elapsed += diff;
            Player* player = ObjectAccessor::GetPlayer(*owner, PlayerGuid);
            if (!player || !player->IsAlive() || !owner->IsWithinDistInMap(player, 80.0f) || Elapsed > 5 * MINUTE * IN_MILLISECONDS
                || player->GetQuestStatus(Row->Quest) != QUEST_STATUS_INCOMPLETE)
            {
                Stop(owner);
                return false;
            }

            for (auto itr = Alive.begin(); itr != Alive.end();)
            {
                Creature* c = ObjectAccessor::GetCreature(*owner, *itr);
                if (!c || !c->IsAlive())
                    itr = Alive.erase(itr);
                else
                    ++itr;
            }
            if (!Alive.empty())
                return false;

            if (Timer > diff)
            {
                Timer -= diff;
                return false;
            }

            if (Wave < 3 && Row->Waves[Wave][0])
            {
                for (uint32 i = 0; i < 3; ++i)
                {
                    if (!Row->Waves[Wave][i])
                        continue;
                    float angle = owner->GetAngle(player) + float(i) * 0.6f - 0.6f;
                    float x = owner->GetPositionX() + Row->Distance * std::cos(angle);
                    float y = owner->GetPositionY() + Row->Distance * std::sin(angle);
                    float z = owner->GetPositionZ();
                    owner->UpdateAllowedPositionZ(x, y, z);
                    if (TempSummon* c = owner->SummonCreature(Row->Waves[Wave][i], x, y, z, 0.0f, TempSummonType::TEMPSUMMON_CORPSE_TIMED_DESPAWN, 30 * IN_MILLISECONDS))
                    {
                        c->setFaction(14);
                        c->AI()->AttackStart(player);
                        Alive.push_back(c->GetGUID());
                    }
                }
                ++Wave;
                Timer = 4000;
                return false;
            }

            GiveCredit(player, Row->Quest, Row->EndCredit);
            PlayerGuid = 0;
            return true;
        }
    };
}

class go_madeup_quest_waves : public GameObjectScript
{
public:
    go_madeup_quest_waves() : GameObjectScript("go_madeup_quest_waves") { }

    struct go_madeup_quest_wavesAI : public GameObjectAI
    {
        go_madeup_quest_wavesAI(GameObject* go) : GameObjectAI(go) { }

        WaveRunner runner;

        bool GossipHello(Player* player) override
        {
            WaveRow const* row = FindWaveRow(go->GetEntry());
            if (!row || player->GetQuestStatus(row->Quest) != QUEST_STATUS_INCOMPLETE || CreditDone(player, row->Quest, row->EndCredit))
                return false;           // normal use (the axe chest opens once the trial is passed)
            if (!runner.Running())
                runner.Start(go, row, player);
            return true;
        }

        void UpdateAI(uint32 diff) override
        {
            runner.Update(go, diff);
        }
    };

    GameObjectAI* GetAI(GameObject* go) const override
    {
        return new go_madeup_quest_wavesAI(go);
    }
};

// Reunited (31091): Kaz'tik the Manipulator walks to the Undisturbed Soil, digs while you hold off the crabs, and
// brings out Kovok, his greatest weapon.
class npc_madeup_kaztik : public CreatureScript
{
public:
    npc_madeup_kaztik() : CreatureScript("npc_madeup_kaztik") { }

    enum
    {
        QUEST_REUNITED      = 31091,
        NPC_KOVOK           = 62542,
        POINT_SOIL          = 1,
    };

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        if (player->GetQuestStatus(QUEST_REUNITED) != QUEST_STATUS_INCOMPLETE || creature->AI()->GetData(0))
            return false;
        player->PrepareGossipMenu(creature, creature->GetCreatureTemplate()->GossipMenuId, true);
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "I will protect you while you dig.", GOSSIP_SENDER_MADEUP, 1);
        player->SendPreparedGossip(creature);
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* creature, uint32 sender, uint32 /*action*/) override
    {
        if (sender != GOSSIP_SENDER_MADEUP)
            return false;
        player->CLOSE_GOSSIP_MENU();
        creature->AI()->SetGUID(player->GetGUID(), 0);
        return true;
    }

    struct npc_madeup_kaztikAI : public ScriptedAI
    {
        npc_madeup_kaztikAI(Creature* creature) : ScriptedAI(creature), playerGuid(0), state(0) { }

        uint64 playerGuid;
        uint32 state;           // 0 idle, 1 walking, 2 digging, 3 done
        WaveRunner runner;

        uint32 GetData(uint32 /*type*/) const override { return state; }

        void Reset() override
        {
            if (state != 3)
                return;
            state = 0;                  // back at the spawn after a dig or a failed one
            playerGuid = 0;
            me->SetUInt32Value(UNIT_FIELD_NPC_EMOTESTATE, 0);
            me->SetUInt32Value(UNIT_FIELD_NPC_FLAGS, me->GetCreatureTemplate()->npcflag);
        }

        void SetGUID(uint64 guid, int32 /*type*/) override
        {
            if (state)
                return;
            playerGuid = guid;
            state = 1;
            me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP | UNIT_NPC_FLAG_QUESTGIVER);
            if (Player* player = ObjectAccessor::GetPlayer(*me, guid))
                me->MonsterSay("Stay close, Wakener. The soil is to the west, by the water.", Language::LANG_UNIVERSAL, player);
            me->GetMotionMaster()->MovePoint(POINT_SOIL, -1125.0f, 3925.0f, 0.6f, true);
        }

        void MovementInform(uint32 type, uint32 id) override
        {
            if (type != POINT_MOTION_TYPE || id != POINT_SOIL || state != 1)
                return;
            Player* player = ObjectAccessor::GetPlayer(*me, playerGuid);
            if (!player)
            {
                me->DespawnOrUnsummon(1000);
                return;
            }
            state = 2;
            me->SetUInt32Value(UNIT_FIELD_NPC_EMOTESTATE, EMOTE_STATE_WORK);
            runner.Start(me, FindWaveRow(me->GetEntry()), player);
        }

        void UpdateAI(uint32 diff) override
        {
            if (state != 2)
                return;

            if (runner.Update(me, diff))
            {
                state = 3;
                me->SetUInt32Value(UNIT_FIELD_NPC_EMOTESTATE, 0);
                if (Player* player = ObjectAccessor::GetPlayer(*me, playerGuid))
                {
                    me->MonsterSay("There. Kovok, my old friend. Rise.", Language::LANG_UNIVERSAL, player);
                    me->SummonCreature(NPC_KOVOK, me->GetPositionX() + 3.0f, me->GetPositionY(), me->GetPositionZ(), me->GetOrientation(),
                        TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 60 * IN_MILLISECONDS);
                    GiveCredit(player, QUEST_REUNITED, NPC_KOVOK);
                }
                me->DespawnOrUnsummon(20 * IN_MILLISECONDS);
            }
            else if (!runner.Running())
            {
                state = 3;          // player left or died: start over at the spawn
                me->DespawnOrUnsummon(2000);
            }
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_madeup_kaztikAI(creature);
    }
};

// The Challenger's Ring: Chao the Voice (31127): challenge her, then beat her until she yields.
class npc_madeup_chao_the_voice : public CreatureScript
{
public:
    npc_madeup_chao_the_voice() : CreatureScript("npc_madeup_chao_the_voice") { }

    enum
    {
        QUEST_CHAO              = 31127,
        NPC_CHALLENGE_CREDIT    = 63126,
        NPC_DEFEAT_CREDIT       = 63127,
        SPELL_MORTAL_STRIKE     = 32736,
        SPELL_PUMMEL            = 123287,
    };

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        if (player->GetQuestStatus(QUEST_CHAO) != QUEST_STATUS_INCOMPLETE || creature->IsInCombat())
            return false;
        player->PrepareGossipMenu(creature, creature->GetCreatureTemplate()->GossipMenuId, true);
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_BATTLE, "I challenge you, Chao.", GOSSIP_SENDER_MADEUP, 1);
        player->SendPreparedGossip(creature);
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* creature, uint32 sender, uint32 /*action*/) override
    {
        if (sender != GOSSIP_SENDER_MADEUP)
            return false;
        player->CLOSE_GOSSIP_MENU();
        GiveCredit(player, QUEST_CHAO, NPC_CHALLENGE_CREDIT);
        creature->MonsterSay("You? Fine. Let's see if the stories are true.", Language::LANG_UNIVERSAL, player);
        creature->setFaction(14);
        creature->AI()->AttackStart(player);
        return true;
    }

    struct npc_madeup_chao_the_voiceAI : public ScriptedAI
    {
        npc_madeup_chao_the_voiceAI(Creature* creature) : ScriptedAI(creature), strikeTimer(5000), pummelTimer(9000), yielded(false) { }

        uint32 strikeTimer, pummelTimer;
        bool yielded;

        void Reset() override
        {
            me->RestoreFaction();
            yielded = false;
            strikeTimer = 5000;
            pummelTimer = 9000;
        }

        void DamageTaken(Unit* attacker, uint32& damage) override
        {
            if (yielded || (damage < me->GetHealth() && (me->GetHealth() - damage) * 100 > uint64(me->GetMaxHealth()) * 15))
                return;
            damage = 0;
            yielded = true;
            me->MonsterSay("Enough! Enough. You fight well. You have my respect.", Language::LANG_UNIVERSAL, attacker);
            for (auto&& ref : me->getThreatManager().getThreatList())
                if (Unit* unit = ref->getTarget())
                    if (Player* player = unit->ToPlayer())
                        GiveCredit(player, QUEST_CHAO, NPC_DEFEAT_CREDIT);
            if (Player* player = attacker->ToPlayer())
                GiveCredit(player, QUEST_CHAO, NPC_DEFEAT_CREDIT);
            me->RestoreFaction();
            me->CombatStop(true);
            EnterEvadeMode();
        }

        void UpdateAI(uint32 diff) override
        {
            if (!UpdateVictim())
                return;
            if (strikeTimer <= diff)
            {
                DoCastVictim(SPELL_MORTAL_STRIKE);
                strikeTimer = 7000;
            }
            else
                strikeTimer -= diff;
            if (pummelTimer <= diff)
            {
                DoCastVictim(SPELL_PUMMEL);
                pummelTimer = 12000;
            }
            else
                pummelTimer -= diff;
            DoMeleeAttackIfReady();
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_madeup_chao_the_voiceAI(creature);
    }
};

// The Mariner's Revenge (31190): Jiao the Dread Leviathan. Every hit counts for the side of Jiao it lands on (bow,
// port, starboard, stern), as the quest's four "weak points" do. Jiao never dies; she heals back up.
class npc_madeup_jiao : public CreatureScript
{
public:
    npc_madeup_jiao() : CreatureScript("npc_madeup_jiao") { }

    enum
    {
        QUEST_MARINERS_REVENGE  = 31190,
        NPC_WEAK_POINT_BOW      = 64222,
        NPC_WEAK_POINT_PORT     = 64228,
        NPC_WEAK_POINT_STARBOARD = 64229,
        NPC_WEAK_POINT_STERN    = 64230,
    };

    struct npc_madeup_jiaoAI : public ScriptedAI
    {
        npc_madeup_jiaoAI(Creature* creature) : ScriptedAI(creature) { }

        void Reset() override
        {
            me->SetControlled(true, UNIT_STATE_ROOT);
        }

        void DamageTaken(Unit* attacker, uint32& damage) override
        {
            if (Player* player = attacker->GetCharmerOrOwnerPlayerOrPlayerItself())
            {
                if (player->GetQuestStatus(QUEST_MARINERS_REVENGE) == QUEST_STATUS_INCOMPLETE)
                {
                    float angle = Position::NormalizeOrientation(me->GetRelativeAngle(attacker));   // 0 = in front of Jiao
                    uint32 credit = NPC_WEAK_POINT_STERN;
                    if (angle < float(M_PI) / 4 || angle > 7 * float(M_PI) / 4)
                        credit = NPC_WEAK_POINT_BOW;
                    else if (angle < 3 * float(M_PI) / 4)
                        credit = NPC_WEAK_POINT_PORT;
                    else if (angle > 5 * float(M_PI) / 4)
                        credit = NPC_WEAK_POINT_STARBOARD;
                    GiveCredit(player, QUEST_MARINERS_REVENGE, credit);
                }
            }

            if (damage >= me->GetHealth() || (me->GetHealth() - damage) * 100 < uint64(me->GetMaxHealth()) * 30)
            {
                damage = 0;
                me->SetFullHealth();
            }
        }

        void UpdateAI(uint32 /*diff*/) override
        {
            if (!UpdateVictim())
                return;
            DoMeleeAttackIfReady();
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_madeup_jiaoAI(creature);
    }
};

// Flight Training: Full Speed Ahead (30145): Instructor Windblade flies a lap above the Arboretum; stay with him.
class npc_madeup_windblade_course : public CreatureScript
{
public:
    npc_madeup_windblade_course() : CreatureScript("npc_madeup_windblade_course") { }

    enum
    {
        QUEST_FULL_SPEED_AHEAD  = 30145,
        NPC_WINDBLADE_CREDIT    = 58444,
    };

    struct npc_madeup_windblade_courseAI : public ScriptedAI
    {
        npc_madeup_windblade_courseAI(Creature* creature) : ScriptedAI(creature), playerGuid(0), checkTimer(3000), checks(0), near(0), flying(false) { }

        uint64 playerGuid;
        uint32 checkTimer, checks, near;
        bool flying;

        void IsSummonedBy(Unit* summoner) override
        {
            if (summoner->GetTypeId() != TypeID::TYPEID_PLAYER)
                return;
            playerGuid = summoner->GetGUID();
            me->SetReactState(REACT_PASSIVE);
            me->MonsterSay("Mount up and keep up! Stay close the whole way.", Language::LANG_UNIVERSAL, summoner);

            // A made-up lap: up from the Arboretum, a loop of about 1,100 yards at 280-310, and back down.
            static float const path[][3] =
            {
                { 1625.0f, -2645.0f, 175.0f }, { 1660.0f, -2620.0f, 240.0f }, { 1760.0f, -2600.0f, 290.0f }, { 1810.0f, -2680.0f, 300.0f },
                { 1770.0f, -2780.0f, 310.0f }, { 1670.0f, -2810.0f, 300.0f }, { 1570.0f, -2760.0f, 290.0f }, { 1550.0f, -2660.0f, 300.0f },
                { 1600.0f, -2580.0f, 290.0f }, { 1680.0f, -2600.0f, 260.0f }, { 1640.0f, -2640.0f, 200.0f }, { 1624.0f, -2645.0f, 155.0f },
            };

            me->m_Events.Schedule(4000, [this]()
            {
                Movement::MoveSplineInit init(me);
                for (auto const& p : path)
                    init.Path().push_back(G3D::Vector3(p[0], p[1], p[2]));
                init.SetFly();
                init.SetSmooth();
                init.SetUncompressed();
                init.SetVelocity(14.0f);
                init.Launch();
                flying = true;
                me->m_Events.Schedule(me->GetSplineDuration(), [this]() { Finish(); });
            });
        }

        void Finish()
        {
            flying = false;
            Player* player = ObjectAccessor::GetPlayer(*me, playerGuid);
            if (player && checks && near * 4 >= checks * 3)
            {
                me->MonsterSay("Well flown! You kept up the whole way.", Language::LANG_UNIVERSAL, player);
                GiveCredit(player, QUEST_FULL_SPEED_AHEAD, NPC_WINDBLADE_CREDIT);
            }
            else if (player)
                me->MonsterSay("You fell behind. Talk to me when you want to try again.", Language::LANG_UNIVERSAL, player);
            me->DespawnOrUnsummon(4000);
        }

        void UpdateAI(uint32 diff) override
        {
            if (!flying)
                return;
            if (checkTimer > diff)
            {
                checkTimer -= diff;
                return;
            }
            checkTimer = 2000;
            ++checks;
            if (Player* player = ObjectAccessor::GetPlayer(*me, playerGuid))
                if (player->IsWithinDistInMap(me, 60.0f))
                    ++near;
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_madeup_windblade_courseAI(creature);
    }
};

// Catch! (30151): Throw Ball (Bouncy Ball). With a hatchling within 25 yards it fetches the ball back: one catch.
class spell_madeup_throw_ball : public SpellScriptLoader
{
public:
    spell_madeup_throw_ball() : SpellScriptLoader("spell_madeup_throw_ball") { }

    class spell_madeup_throw_ball_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_madeup_throw_ball_SpellScript);

        void HandleAfterCast()
        {
            Player* player = GetCaster()->ToPlayer();
            if (!player || player->GetQuestStatus(30151) != QUEST_STATUS_INCOMPLETE)
                return;
            for (uint32 entry : { 65669u, 65670u, 65671u, 65672u, 65673u, 65674u, 58384u, 65724u })
                if (Creature* hatchling = player->FindNearestCreature(entry, 25.0f))
                {
                    hatchling->MonsterTextEmote("<The hatchling darts after the ball and brings it back.>", player);
                    player->KilledMonsterCredit(58395);
                    return;
                }
        }

        void Register() override
        {
            AfterCast += SpellCastFn(spell_madeup_throw_ball_SpellScript::HandleAfterCast);
        }
    };

    SpellScript* GetSpellScript() const override
    {
        return new spell_madeup_throw_ball_SpellScript();
    }
};

// Feeding Time (30156): Feed Hatchling (Saltback Meat) on a hatchling.
class spell_madeup_feed_hatchling : public SpellScriptLoader
{
public:
    spell_madeup_feed_hatchling() : SpellScriptLoader("spell_madeup_feed_hatchling") { }

    class spell_madeup_feed_hatchling_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_madeup_feed_hatchling_SpellScript);

        static bool IsHatchling(uint32 entry)
        {
            switch (entry)
            {
                case 65669: case 65670: case 65671: case 65672: case 65673: case 65674: case 58384: case 65724:
                    return true;
            }
            return false;
        }

        SpellCastResult CheckCast()
        {
            Unit* target = GetExplTargetUnit();
            if (!target || !target->ToCreature() || !IsHatchling(target->GetEntry()))
                return SpellCastResult::SPELL_FAILED_BAD_TARGETS;
            return SpellCastResult::SPELL_CAST_OK;
        }

        void HandleDummy(SpellEffIndex /*effIndex*/)
        {
            if (Player* player = GetCaster()->ToPlayer())
                if (Creature* hatchling = GetHitCreature())
                {
                    hatchling->MonsterTextEmote("<The hatchling gulps down the meat.>", player);
                    if (player->GetQuestStatus(30156) == QUEST_STATUS_INCOMPLETE)
                        player->KilledMonsterCredit(58351);
                }
        }

        void Register() override
        {
            OnCheckCast += SpellCheckCastFn(spell_madeup_feed_hatchling_SpellScript::CheckCast);
            OnEffectHitTarget += SpellEffectFn(spell_madeup_feed_hatchling_SpellScript::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
        }
    };

    SpellScript* GetSpellScript() const override
    {
        return new spell_madeup_feed_hatchling_SpellScript();
    }
};

// Pick a Yak (30930): Yak Lasso on a Wild Townlong Yak makes it fight; its SmartAI gives the credit when beaten.
class spell_madeup_yak_lasso : public SpellScriptLoader
{
public:
    spell_madeup_yak_lasso() : SpellScriptLoader("spell_madeup_yak_lasso") { }

    class spell_madeup_yak_lasso_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_madeup_yak_lasso_SpellScript);

        SpellCastResult CheckCast()
        {
            Unit* target = GetExplTargetUnit();
            if (!target || target->GetEntry() != 61635 || target->IsInCombat())
                return SpellCastResult::SPELL_FAILED_BAD_TARGETS;
            return SpellCastResult::SPELL_CAST_OK;
        }

        void HandleAfterHit()
        {
            Creature* yak = GetHitCreature();
            Unit* caster = GetCaster();
            if (!yak || !caster || !yak->IsAlive())
                return;
            yak->MonsterTextEmote("<The yak bucks against the lasso and charges!>", caster);
            yak->setFaction(14);
            yak->AI()->AttackStart(caster);
        }

        void Register() override
        {
            OnCheckCast += SpellCheckCastFn(spell_madeup_yak_lasso_SpellScript::CheckCast);
            AfterHit += SpellHitFn(spell_madeup_yak_lasso_SpellScript::HandleAfterHit);
        }
    };

    SpellScript* GetSpellScript() const override
    {
        return new spell_madeup_yak_lasso_SpellScript();
    }
};

// The Mariner's Revenge (31190): the Mist-Hopper Jr. (64350, at Soggy's dock) is a boat you steer, with its Harpoon
// Cannon accessory (64235). Its Harpoon Cannon (125243, client spell) fires Harpoon (125245); a harpoon landing on Jiao
// counts for the side it lands on. MADE UP: how the hits are counted; the boat, cannon and spells are the client's.
class npc_madeup_mist_hopper : public CreatureScript
{
public:
    npc_madeup_mist_hopper() : CreatureScript("npc_madeup_mist_hopper") { }

    struct npc_madeup_mist_hopperAI : public ScriptedAI
    {
        npc_madeup_mist_hopperAI(Creature* creature) : ScriptedAI(creature) { }

        // Back to the dock once the captain gets off.
        void PassengerBoarded(Unit* passenger, int8 /*seatId*/, bool apply) override
        {
            if (!apply && passenger->GetTypeId() == TypeID::TYPEID_PLAYER)
                me->DespawnOrUnsummon(3000);
        }

        void UpdateAI(uint32 /*diff*/) override { }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_madeup_mist_hopperAI(creature);
    }
};

class spell_madeup_mist_hopper_harpoon : public SpellScriptLoader
{
public:
    spell_madeup_mist_hopper_harpoon() : SpellScriptLoader("spell_madeup_mist_hopper_harpoon") { }

    class spell_madeup_mist_hopper_harpoon_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_madeup_mist_hopper_harpoon_SpellScript);

        void HandleDummy(SpellEffIndex /*effIndex*/)
        {
            WorldLocation const* dest = GetHitDest();
            Unit* caster = GetOriginalCaster() ? GetOriginalCaster() : GetCaster();
            if (!dest || !caster)
                return;
            Player* player = caster->GetCharmerOrOwnerPlayerOrPlayerItself();
            if (!player && caster->GetVehicleKit())
                if (Unit* driver = caster->GetVehicleKit()->GetPassenger(2))
                    player = driver->ToPlayer();
            Creature* jiao = caster->FindNearestCreature(63330, 200.0f);
            if (!player || !jiao || jiao->GetExactDist2d(dest->GetPositionX(), dest->GetPositionY()) > 30.0f)
                return;

            float angle = Position::NormalizeOrientation(jiao->GetRelativeAngle(dest->GetPositionX(), dest->GetPositionY()));
            uint32 credit = 64230;                                              // stern
            if (angle < float(M_PI) / 4 || angle > 7 * float(M_PI) / 4)
                credit = 64222;                                                 // bow
            else if (angle < 3 * float(M_PI) / 4)
                credit = 64228;                                                 // port
            else if (angle > 5 * float(M_PI) / 4)
                credit = 64229;                                                 // starboard
            GiveCredit(player, 31190, credit);
        }

        void Register() override
        {
            OnEffectHit += SpellEffectFn(spell_madeup_mist_hopper_harpoon_SpellScript::HandleDummy, EFFECT_1, SPELL_EFFECT_DUMMY);
        }
    };

    SpellScript* GetSpellScript() const override
    {
        return new spell_madeup_mist_hopper_harpoon_SpellScript();
    }
};

// Do a Barrel Roll! (30991): take a keg from the pile by Lao-Chin (60553); you steer the Keg Bomb (60552) down the
// hill and Ignite Keg (120842, its own spell) blows it up 3 seconds later, killing the Osul it rolls into. MADE UP:
// the control and the blast are ours (the client's Keg Detonation is cast for the look).
namespace MadeUp
{
    enum KegRoll
    {
        QUEST_BARREL_ROLL       = 30991,
        NPC_KEG_BOMB            = 60552,
        NPC_OSUL_INVADER        = 60455,
        NPC_OSUL_TREELAUNCHER   = 60483,
        SPELL_KEG_DETONATION    = 120843,
        ACTION_IGNITE           = 1,
    };
}

class npc_madeup_keg_pile : public CreatureScript
{
public:
    npc_madeup_keg_pile() : CreatureScript("npc_madeup_keg_pile") { }

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        if (player->GetQuestStatus(QUEST_BARREL_ROLL) != QUEST_STATUS_INCOMPLETE || player->GetCharm() || player->GetVehicle())
            return false;
        player->PrepareGossipMenu(creature, creature->GetCreatureTemplate()->GossipMenuId, true);
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "Take a keg and roll it down the hill.", GOSSIP_SENDER_MADEUP, 1);
        player->SendPreparedGossip(creature);
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* creature, uint32 sender, uint32 /*action*/) override
    {
        if (sender != GOSSIP_SENDER_MADEUP)
            return false;
        player->CLOSE_GOSSIP_MENU();
        if (player->GetCharm() || player->GetVehicle())
            return true;
        if (TempSummon* keg = player->SummonCreature(NPC_KEG_BOMB, creature->GetPositionX() - 3.0f, creature->GetPositionY() + 3.0f, creature->GetPositionZ(),
            creature->GetAngle(3000.0f, 2925.0f), TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 90 * IN_MILLISECONDS))
        {
            keg->SetLevel(player->getLevel());
            keg->setFaction(player->getFaction());
            if (!keg->SetCharmedBy(player, CHARM_TYPE_POSSESS))
                keg->DespawnOrUnsummon();
            else
                creature->MonsterTextEmote("<Roll the keg down to the Osul camp, then use Ignite Keg.>", player);
        }
        return true;
    }
};

class npc_madeup_keg_bomb : public CreatureScript
{
public:
    npc_madeup_keg_bomb() : CreatureScript("npc_madeup_keg_bomb") { }

    struct npc_madeup_keg_bombAI : public ScriptedAI
    {
        npc_madeup_keg_bombAI(Creature* creature) : ScriptedAI(creature), fuse(0), wasCharmed(false), done(false) { }

        uint32 fuse;
        bool wasCharmed, done;

        void Reset() override { }
        void AttackStart(Unit* /*who*/) override { }
        void MoveInLineOfSight(Unit* /*who*/) override { }

        void OnCharmed(bool apply) override
        {
            if (apply)
                wasCharmed = true;
            else if (!done)
            {
                done = true;
                me->DespawnOrUnsummon(500);
            }
        }

        void DoAction(int32 action) override
        {
            if (action == ACTION_IGNITE && !fuse && !done)
            {
                fuse = 3000;
                me->MonsterTextEmote("<The fuse hisses!>", me->GetCharmerOrOwnerPlayerOrPlayerItself());
            }
        }

        void UpdateAI(uint32 diff) override
        {
            if (!fuse || done)
                return;
            if (fuse > diff)
            {
                fuse -= diff;
                return;
            }
            fuse = 0;
            done = true;

            Player* player = me->GetCharmerOrOwnerPlayerOrPlayerItself();
            me->CastSpell(me, SPELL_KEG_DETONATION, true);
            if (player)
            {
                std::list<Creature*> targets;
                me->GetCreatureListWithEntryInGrid(targets, NPC_OSUL_INVADER, 12.0f);
                me->GetCreatureListWithEntryInGridAppend(targets, NPC_OSUL_TREELAUNCHER, 12.0f);
                for (Creature* target : targets)
                {
                    if (!target->IsAlive())
                        continue;
                    target->LowerPlayerDamageReq(target->GetHealth());
                    target->SetLootRecipient(player);
                    me->DealDamage(target, target->GetHealth(), nullptr, DIRECT_DAMAGE, SPELL_SCHOOL_MASK_FIRE);
                }
                me->RemoveCharmedBy(player);
            }
            me->DespawnOrUnsummon(1000);
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_madeup_keg_bombAI(creature);
    }
};

class spell_madeup_ignite_keg : public SpellScriptLoader
{
public:
    spell_madeup_ignite_keg() : SpellScriptLoader("spell_madeup_ignite_keg") { }

    class spell_madeup_ignite_keg_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_madeup_ignite_keg_SpellScript);

        void HandleAfterCast()
        {
            if (Creature* keg = GetCaster()->ToCreature())
                if (keg->GetEntry() == NPC_KEG_BOMB && keg->AI())
                    keg->AI()->DoAction(ACTION_IGNITE);
        }

        void Register() override
        {
            AfterCast += SpellCastFn(spell_madeup_ignite_keg_SpellScript::HandleAfterCast);
        }
    };

    SpellScript* GetSpellScript() const override
    {
        return new spell_madeup_ignite_keg_SpellScript();
    }
};

void AddSC_pandaria_madeup_quests()
{
    new npc_madeup_quest_talker();
    new npc_madeup_quest_follower();
    new go_madeup_quest_credit();
    new go_madeup_quest_waves();
    new npc_madeup_kaztik();
    new npc_madeup_chao_the_voice();
    new npc_madeup_jiao();
    new npc_madeup_windblade_course();
    new spell_madeup_throw_ball();
    new spell_madeup_feed_hatchling();
    new spell_madeup_yak_lasso();
    new npc_madeup_mist_hopper();
    new spell_madeup_mist_hopper_harpoon();
    new npc_madeup_keg_pile();
    new npc_madeup_keg_bomb();
    new spell_madeup_ignite_keg();
}
