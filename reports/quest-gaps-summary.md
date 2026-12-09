# Quest gap fill: summary (2026-12-08)

Quests in `world_dev` with no starter, no ender or neither, filled from TrinityCore's world DB and Questie's MoP data (data only). Pull requests: #508 (Pandaria), #509 (Outland and Northrend), #510 (Kalimdor, Eastern Kingdoms and Cataclysm zones, plus these reports). Scripts: `skyfire_port_plan/tools/questgap/` in the workspace.

## Numbers

| | |
|---|---|
| Quests missing a starter, an ender or both (not unused) | 453 |
| Skipped as unused (`quest-gaps-unused.csv`) | 5,659 |
| Rows added | 196, for 187 quests |
| Quests now with both a starter and an ender | 94 |
| Removed from the game before 5.4.8, so not missing (`quest-gaps-removed.csv`) | 206 |
| Not given by an NPC by design (`quest-gaps-scripted.csv`, steps 3 and 6) | 27 |
| Quests still missing something (`quest-gaps-remaining.csv`, after step 8) | 1 |
| ... of which blocked on an unspawned or missing giver | 0 |
| ... of which a source has a giver that was held back or rejected | 0 |
| ... of which no source has anything | 1 |
| **Coverage: live 5.4.8 quests with a starter and an ender** (see below) | **10,119 of 10,120 = 99.99%** |
| Conflicts logged (`quest-gaps-conflicts.csv`) | 26 |

## Rows added, by source

| Source | Rows | Quests |
|---|---|---|
| TrinityCore TDB 12.1.0 | 137 | 133 |
| TrinityCore TDB 4.4.2 | 42 | 42 |
| Questie (MoP data, 11.38.0) | 17 | 16 |

TrinityCore TDB 3.3.5 was read too; links only it has are pre-Cataclysm and were held back as likely removed. When more than one source had the same giver, the row comment in the SQL names them all.

## By batch

| Batch | Quests | SQL |
|---|---|---|
| pandaria | 109 | `sql/pending_updates/world/quest_gap_fill_pandaria.sql` (#508) |
| outland northrend | 26 | `sql/pending_updates/world/quest_gap_fill_outland_northrend.sql` (#509) |
| kalimdor eastern kingdoms | 52 | `sql/pending_updates/world/quest_gap_fill_kalimdor_eastern_kingdoms.sql` (#510) |

## How candidates were checked

- Same quest title in the source as in our `quest_template` (IDs get reused). One mismatch: 7507 Foror's Compendium, where TrinityCore 12.1.0 has Nostro's Compendium; rejected.
- The giver exists in `creature_template` / `gameobject_template` with the same name as in the source.
- A gameobject giver is type 2 (quest giver); the core logs an error for any other type.
- The giver has at least one spawn. Givers without one are in `quest-giver-unspawned.csv` with the source's location (TrinityCore: map and coordinates; Questie: zone and map %); no spawns were invented.
- Creature givers without the quest giver flag got it (`npcflag | 2`).
- A starter whose giver only spawns during one game event would go to `game_event_*_quest` (none needed); holiday quests whose giver is spawned all year were held back. Enders are always static.
- TrinityCore: TDB 12.1.0 first for MoP quests, TDB 4.4.2 first for older ones. TrinityCore and Questie never named different givers for the same quest, so the zone/level tie-break was never needed.

## Conflicts

All 26 are quests where only Questie has a starter and TrinityCore 4.4.2 / 12.1.0 have the quest with an ender but no starter (it may have been removed there):

- 9025 Morgan's Discovery (Seasonal): held back: holiday quest, giver spawned all year
- 9027 Tracing the Source (Seasonal): held back: holiday quest, giver spawned all year
- 13240 Timear Foresees Centrifuge Constructs in your Future! (The Oculus): held back: rotating daily with no pool
- 13241 Timear Foresees Ymirjar Berserkers in your Future! (Utgarde Pinnacle): held back: rotating daily with no pool
- 13243 Timear Foresees Infinite Agents in your Future! (The Culling of Stratholme): held back: rotating daily with no pool
- 13244 Timear Foresees Titanium Vanguards in your Future! (Halls of Lightning): held back: rotating daily with no pool
- 13245 Proof of Demise: Ingvar the Plunderer (Utgarde Keep): held back: rotating daily with no pool
- 13246 Proof of Demise: Keristrasza (The Nexus): held back: rotating daily with no pool
- 13247 Proof of Demise: Ley-Guardian Eregos (The Oculus): held back: rotating daily with no pool
- 13248 Proof of Demise: King Ymiron (Utgarde Pinnacle): held back: rotating daily with no pool
- 13249 Proof of Demise: The Prophet Tharon'ja (Drak'Tharon Keep): held back: rotating daily with no pool
- 13250 Proof of Demise: Gal'darah (Gundrak): held back: rotating daily with no pool
- 13251 Proof of Demise: Mal'Ganis (The Culling of Stratholme): held back: rotating daily with no pool
- 13252 Proof of Demise: Sjonnir The Ironshaper (Halls of Stone): held back: rotating daily with no pool
- 13253 Proof of Demise: Loken (Halls of Lightning): held back: rotating daily with no pool
- 13254 Proof of Demise: Anub'arak (Azjol-Nerub): held back: rotating daily with no pool
- 13255 Proof of Demise: Herald Volazj (Ahn'kahet: The Old Kingdom): held back: rotating daily with no pool
- 13256 Proof of Demise: Cyanigosa (The Violet Hold): held back: rotating daily with no pool
- 13820 The Blastbolt Brothers (Tournament): questie (only source with a starter)
- 14199 Proof of Demise: The Black Knight (Trial of the Champion): held back: rotating daily with no pool
- 27637 Just You and Mathias (Twilight Highlands): questie (only source with a starter)
- 27639 Just You and Garona (Twilight Highlands): questie (only source with a starter)
- 31572 On The Mend (Battle Pets): questie (only source with a starter)
- 31586 On The Mend (Battle Pets): questie (only source with a starter)
- 31587 Got one! (Battle Pets): questie (only source with a starter)
- 32861 Cloak of Virtue (Legendary): questie (only source with a starter)

The 17 Wrath heroic dailies are held back: `world_dev` has no `pool_quest` rotation for them, so a static starter would offer all of them at once. Their enders were added. See `QUEST_GAP_QUESTIONS.md`.

## Still without a source

After step 3 (#516), 24 quests have nothing in any source; see "Step 3" below.

## Follow-up after the owner's answers (2026-12-08)

`sql/pending_updates/world/quest_gap_fill_wrath_dailies.sql` and `quest_gap_fill_giver_spawns.sql`. The CSV reports above are
as of the first pass; these changes come on top.

- **Wrath heroic dailies (17 quests):** two one-a-day pools of our own (9909 Archmage Timear, 4 normal dailies; 9910 Archmage
  Lan'dalock, 13 "Proof of Demise" heroic dailies, The Black Knight included) and their starters from Questie (MoP). All 17
  are now complete. TrinityCore 3.3.5 / 4.4.2 / 12.1.0 have no pool or starter for them.
- **Giver spawns:** of the 75 unspawned givers in `quest-giver-unspawned.csv`, only 10 have a spawn in any source
  (pandaria_5.4.8 / LoA, TDB 12.1.0); all 10 were added (GUIDs 9697000-9697008, gameobject 9697000):
  five battle pet tutorial tamers (Naleen, Ansel Fincap, Grady Bannson, Lehna, Jarson Everlong) and three Cataclysm-zone
  tamers (Bordin Steadyfist, Brok, Goz Banefury), Legionnaire Nazgrim in the Shimmering Expanse, and the Ice Stone in the
  Slave Pens (Midsummer only). That fills 24 quest links for 21 quests.
- **Not spawned, on purpose:** the Elemental Unrest (pre-Cataclysm event) NPCs Blood Guard Torek, Captain Anton, Overseer
  Jintak and Overseer Sylandra (20 quests) exist only as event-48 spawns in LoA, an event `world_dev` doesn't have (its 48 is
  Wintergrasp); the Pumpkin Shrine is only on the retired map 189 (old Scarlet Monastery); Ki'ta Arrowtusk has no template.
  The other 61 givers have no spawn in any source (most are summoned by scripts, for example the Pandaren starting-zone
  masters and the Hallow's End and Children's Week NPCs).
- **Hallow's End 9025 / 9027:** still held. Their enders (Aristan Mottar, Evert Sorisam) have no spawn in any source, so an
  event starter would hand out quests no one could turn in.

## Removed content is not missing (2026-12-08)

Owner's rule: content removed from the game before 5.4.8 stays out and is not counted as missing. 69 quests moved from
`quest-gaps-remaining.csv` / `quest-giver-unspawned.csv` to `quest-gaps-removed.csv`: a quest counts as removed when a role
it lacks can only be filled by removed givers (so it can't be done in 5.4.8):
- Golden Lotus, 30 quests (three of them because their only ender is one of these posts): the Golden Pagoda posts of Leven Dawnblade, Anji Autumnlight, Sun Tenderheart and Kun Autumnlight
  (58408, 58465, 58468, 58471), which QuestieDB empties as pre-Siege of Orgrimmar. The rest of the Golden Lotus givers are live
  5.4.8 content.
- Elemental Unrest (pre-Cataclysm event), 21; pre-3.3 Love is in the Air, 8 (Hallow's End 9025 / 9027 among them: their
  enders are the old Love is in the Air NPCs); pre-3.0 Midsummer, 5; developer test NPCs, 5.
Script: `skyfire_port_plan/tools/questgap/removed_quests.py`.

## Pandaren campaign and Golden Lotus givers (2026-12-08, PRs #513 and #514)

On top of the CSVs: the 5.1 / 5.3 campaign NPCs (13 spawns, 24 starters, 30 enders) and the live Golden Lotus givers
(13 spawns, 35 starters, 32 enders for 39 quests) were placed from QuestieDB positions, with phases from Questie's
`Phasing.lua`. See `sql/pending_updates/world/quest_gap_fill_pandaren_campaign.sql` and `quest_gap_fill_golden_lotus.sql`.


## Coverage and the remaining givers (2026-12-08, PR #515)

**Coverage metric.** `skyfire_port_plan/tools/questgap/04_coverage.sql`, run after `01_gaps.sql` on `world_dev`:
- Denominator: every `quest_template` row, minus the unused rules of `01_gaps.sql` (applied to all quests, not just the
  gaps: test titles, dungeon finder rewards, disabled, Method 1, tracking, auto-complete, removed in Cataclysm, Questie's
  MoP blacklist), minus `quest-gaps-removed.csv`. That leaves 10,261 live 5.4.8 quests.
- A quest counts as started if a creature, gameobject or game event relation starts it, or an item, a spell (effect 150)
  or a SmartAI script (action 7) does. 172 complete quests rely on those last three.
- Result: 10,116 have both a starter and an ender (98.59%); 107 lack a starter, 38 both.
- A looser count that keeps every complete quest except test titles, disabled and removed ones (many auto-complete
  quests do have givers) gives 11,902 of 12,047 = 98.80%.

**Removed rule fix.** `removed_quests.py` only checked quests missing both roles (the report says `starter` / `ender`, the
script looked for `start` / `end`). Fixed; 13 more quests moved to `quest-gaps-removed.csv` (82 now):
- 8 Golden Lotus quests whose only starter or ender is a removed Pagoda post (30631, 30637, 30649, 31131, 31242, 31243,
  31249, 31250), and 8980 / 8983, whose only ender is a pre-3.3 Love is in the Air NPC.
- 1479, 1558 and 1687, the old Human Orphan trips: Cataclysm replaced them with 29093, 29106 and 29107 (same previous
  quest 1468, same role); no source has a starter for the old three.

**Placed in #515** (`sql/pending_updates/world/quest_gap_fill_remaining_givers.sql`), from QuestieDB's corrections:
Obalis 66824 (Uldum) and Stone Cold Trixxy 66466 (Winterspring), Grand Master Pet Tamers, and Anduin Wrynn 58609 (Temple
of the Red Crane, Krasarang Wilds); plus the Blood Elf Orphan as Children's Week starter of 10960. Trixxy already had
three linked quests (31897, 31909, 31977) that his spawn also makes reachable.

**Owner's decisions (2026-12-08):**
- The 10 held Wrath launch event (3.0) city quests (12771, 12773, 12774, 12776, 12809 from Bishop Lazaril; 12785-12788,
  12812 from Grand Apothecary Putress) are removed (92 removed now).
- Isle of Thunder, Forge Ahead!: Scout Captain Elsia 70551 (Horde) and Daelin 70552 (Alliance) placed at Questie's raw
  point (58.4, 42, the Shado-Pan Garrison), each shown to one faction with the island's own invisibility auras (65052
  Horde / 65499 Alliance); Daelin's faction 14 fixed to 35. 32292 and 32587 are complete; 32722 and 32724 still have no
  starter in any source.
- The Shrine intro quests 30631 / 30649 stay removed; the rest below stays as it is.

**Still blocked (11), and why:**
- Hallow's End, Call the Headless Horseman (11392, 11401, 11405): the only Pumpkin Shrine position (TrinityCore) is on
  the old graveyard map 189, but our Headless Horseman is on the new Scarlet Monastery map 1004.
- Daggle Bombstrider 58158 (30125, 30126) and Wu Kao Hsieh 60515 (30765): no position in any source.
- Wrathion 71426 (33087 Meet Me Back at the Inn): his spot at Mason's Folly already has two Wrathions; 33087 is an
  optional breadcrumb, exclusive with 32870, which works. Needs the legendary chain's phases first.
- 13921, 24718, 33021: Questie names Legion-era NPC ids (100055, 100063, 110020); 32340: gameobject 216452 has no
  template (TrinityCore 12.1.0 has it with no spawn). Effectively no source.

## Step 3: the quests no source gives a giver (2026-12-08, PR #516)

The 145 quests left after #515 were read one by one (`skyfire_port_plan/tools/questgap/step3_classify.py`, decisions with a
reason each in `step3_decisions.tsv` there). What was searched: Questie's MoP quest data (no starter for any of them),
QuestieDB's corrections, all three TrinityCore world dumps in full (creature, gameobject, game event and area trigger
starters, 3.3.5 / 4.4.2 / 12.1.0), pandaria, LoA, the item tables (an item that starts the quest) and the quest chains
(the ender of the previous quest). Results:
- **Fixed (1):** Rolo's Riddle 32974. QuestieDB: item 102225 starts it and drops from Glinting Sand 222684 on the Timeless
  Isle; `world_dev` had the 64 Glinting Sand spawns but no template and no item. Template from pandaria, item from LoA,
  3% drop (`sql/pending_updates/world/quest_gap_step3_rolos_riddle.sql`).
- **Removed (91), moved to `quest-gaps-removed.csv`:**
  - 60 carry the client's `QUEST_FLAGS_DEPRECATED` (0x4000, "not generically available") and no source has a starter.
    The flag is on 97% of the quests removed in Cataclysm and on 0.3% (33 of 10,116) of the complete live ones. Among
    them: the Steam Pools (19, unreleased goblin resort), the old orphan trips, Metzen, the Cataclysm pre-launch
    Stormwind / Orgrimmar quests, the Kelp'thar Forest alternates, the old warlock quests, Quel'Serrar.
  - 3 duplicates of a quest with the same title that an item already starts (32105 / 31805, 29809 / 28132,
    32107 / 31443); 26565 "A Furious Catch (REMOVED)"; 8979 / 9024 (Love is in the Air hunches between removed quests);
    32360 (5.1 placeholder "To Be Continued in Patch 5.2"); 11691 / 11696 (old Ahune flow, only TrinityCore 3.3.5 starts
    them).
  - 22 **likely removed**: pre-Mists quests with no starter in any TrinityCore from 3.3.5 to 12.1.0, Questie, pandaria
    or LoA. Isle of Quel'Danas phase dailies (9), Argent Tournament building quests (2), old Midsummer (3), and
    single breadcrumbs. These are the least certain; any can come back if a source turns up.
- **Not given by an NPC (24), in `quest-gaps-scripted.csv` and out of the count:** 12 reward or tracking quests the game
  hands out itself (raid finder, scenarios, short-supply, Isle of Thunder assault trackers) and 12 auto-accept or
  player-cast quests (flags 0x80000 / 0x100000 / 0x200000) that a script, area or spell offers. These are step 5 work
  (are they offered in game?), not missing givers.
- **Still open (29):** 23 Mists quests with no data anywhere (Jewelcrafting "The Finer Things" 12, warlock 32311 /
  32313 / 32314, Forge Ahead! 32722 / 32724, 30961, 31289, 31877, 32369, 32630, 33139) and the 6 the owner chose to leave
  (Headless Horseman 4, 30765, 33087).

## Step 5: can the quests be done? (2026-12-08, playerbots play-tester)

Two passes with the fork's playerbots play-tester on the Development realm:
- **The tester's own findings** (`characters_dev.playerbots_findings`) were rechecked against `world_dev`
  (`skyfire_port_plan/tools/questgap/05_findings_recheck.sql`). Four quest enders existed but were spawned nowhere:
  Krokk 33889 (13808), Stikwad 34512 (13879), Horzak Zignibble 35091 (14162) and John J. Keeshan 43184 (26567, 26607).
  They are placed from pandaria / LoA (Keeshan is phased by aura in TrinityCore; here he stands plainly, as in pandaria
  and LoA). Most objectives "with nothing spawned" are kill-credit markers or script summons (Discovered Pandaria,
  Witness, Defend Amberstill Ranch, Darrowshire Spirit) and stay unspawned on purpose.
- **A directed test of every gap quest** (268 solo quests touched by the `quest_gap_*` SQL, `.playerbots test quest`).
  Each result is in `quest-gaps-step5.csv` with a category. Two more givers had no spawn at all: Cassius the White 45669
  (27637, TrinityCore 12.1.0) and the Whispering Pandaren Spirit 68464 (32440, pandaria). Both are placed.

All six are in `sql/pending_updates/world/quest_gap_step5_ender_spawns.sql`.

| Result (235 quests with a result) | Quests |
| --- | ---: |
| Pass (accepted, done and turned in by a bot) | 14 |
| Fixed in step 5 (giver had no spawn) | 2 (+4 enders from the findings) |
| Not an NPC starter (an item, spell or script starts it, or removed) | 65 |
| By design (phased giver, summoned beast) | 12 |
| Script work (objective is a script credit or a creature no source spawns) | 8 |
| Tester limits: bot busy, in combat or in flight, could not get there | 85 |
| Tester limits: no giver spawn the bot can use (other faction or phase) | 13 |
| Tester limits: needs a player (use an item, chain, class) | 12 |
| Tester limits: bot could not finish (deaths, time-out, slow farming) | 24 |

No data gap was found in the item objectives the bots timed out on: every item drops from a spawned creature or chest.
Script work left for later: Brazier Fire 63787 (30192), Pandaren Gravestone Credit (30238), Kor'kron Soulbreaker
(32320), Divine Bell Kill Credit (32327), Kor'kron Overseer (32372), Lady Jaina 68677 (32416), "A Little Field Work"
credit (32808), and 31679, which the bot accepted but which did not enter the log. Tester improvements that would turn
most "tester limits" into real results: pick a bot of the quest's side, wait for a bot to leave combat or flight
instead of failing, and give the test more time for farming quests.

The Whispering Pandaren Spirit has faction 14 (hostile) from an earlier LoA template sync; all sources agree, but its
three sibling spirits are friendly here. Check in game that a player can take 32440 from it.

## Step 6: online references for the open quests (2026-12-08)

The 29 still-open quests were looked up in Warcraft Wiki, Wowpedia, WoWDB and Icy Veins (not Wowhead; the 5.4.8
Twinhead database refuses automated reads). Decisions are in `skyfire_port_plan/tools/questgap/step3_classify.py`
(`ONLINE`), with the source named in each reason.
- **Fixed (1):** Research Project: The Pandaren Empire 31289. Master Liu 63984 starts it. He already ended it and
  started its sister daily 31288 (`sql/pending_updates/world/quest_gap_step6_research_daily.sql`).
- **Removed (10):**
  - 31877 duplicates 31876 (same title and ender; Lorewalker Huynh starts 31876).
  - 30961 Savior of the Inkgill and 30765 Regaining Honor never left the Mists beta.
  - The warlock green fire start 32311 / 32313 / 32314 never left the 5.1 test realms.
  - The four Call the Headless Horseman quests were removed in 4.0.3a, when the fight moved to the dungeon finder.
    This replaces the owner's earlier "leave as is" call, with the owner's go-ahead.
- **Not given by an NPC (3):** Forge Ahead! 32722 / 32724 start by themselves after Meta Lord Mono-Han dies. Secrets
  Lost, Forever? 33139 starts by itself after Bad Feeling, Worse Result.
- **Still open (15):**
  - The 12 Jewelcrafting "The Finer Things" dailies: no MoP reference found. Jasper Beryl 64958 is in the templates but
    spawned nowhere.
  - 32369 Secrets of the Past and 32630 Chief Engineer Jard's Journal: nothing found.
  - Wrathion's 33087: real in 5.4.8 (removed in 6.0.2), but Wrathion 71426 has no position in any source.

## Step 7: Wrathion at Mason's Folly (2026-12-08)

Meet Me Back at the Inn (33087) had no starter. QuestieDB says Wrathion 71426 starts it after Cloak of Virtue (32861),
at 75.3, 76.27 on The Veiled Stair, and Wowhead's map for 71426 lists the same point. That is where Wrathion 64822 and
70476 already stand, so 71426 is phased in only between Cloak of Virtue and this quest (our phase 2297 on The Veiled
Stair). Every source has npcflag 0 on 71426, so the quest giver flag is added
(`sql/pending_updates/world/quest_gap_step7_wrathion_inn.sql`). Remaining: the 12 "The Finer Things" dailies, 32369 and
32630, with no source anywhere.

## Step 8: the last 14 checked on Wowhead (2026-12-08, at the owner's request)

Wowhead (MoP Classic and retail) lists no starter or ender for any of the 14 quests still open after step 7.
- **Removed (13):**
  - The 12 Jewelcrafting "The Finer Things" dailies. Wowhead names no giver, only "any member of the Pandaria
    Treasure Society". The one member, Jasper Beryl 64958, has "location unknown" on both sites, and no source
    spawns him. They were never released.
  - 32630 Chief Engineer Jard's Journal. On the 5.2 PTR an item (94862) from Itoka started it. In 5.4 the quest was
    replaced by the world-drop Schematic: Chief Engineer Jard's Journal 100910, which already drops in `world_dev`.
    Item 94862 is not in our data.
- **Still open (1):** 32369 Secrets of the Past (Landfall, Horde on Wowhead). No starter anywhere; the only comment
  says it was not offered at Revered.

## Step 9: the bot tester's data leads (2026-12-08)

The tester rerun after PR #518 (`skyfire_port_plan/tools/questgap/step5_rerun_pickready.csv`) reported 11 quests whose
givers are hostile to every bot and 40 whose objective target has no spawn. Checked against our DB, LoA, LoA-playerbots,
pandaria, TrinityCore 4.4.2 and 12.1.0, Questie and the 5.4.8 spell data:
- **Fixed, hostile givers** (`sql/pending_updates/world/quest_gap_step9_hostile_givers.sql`): Lor'themar Theron 68370 and
  68084 (faction 1602; 32376, 32378, 32379, 32384, 32330), the Whispering Pandaren Spirit 68464 (35; 32440) and Card
  Trader Leila 70752 (84; the Alliance Brawler's Guild card quests 32836-32859). Every 5.4.8 source had faction 14.
- **Fixed, duplicate spawn:** step 5 spawned the Whispering Pandaren Spirit (guid 9698305) where guid 8228117 already
  stood. The step 5 file no longer adds it, and the step 9 file deletes it.
- **Fixed in a separate core PR, "On The Mend" (6):** 31549, 31568, 31574, 31577, 31580, 31586. Their credit comes
  from Heal Battle Pets (125801), which stable masters cast from "I'd like to heal and revive my battle pets." That
  option was missing (branch `port/battle-pet-heal-stable-master`).
- **By design (6):** Beastmaster's Quarry 32181-32186. The "giver" is the hostile beast the hunter defeats.
- **Need a player (12):** the pet battle quests Learning the Ropes, Got One! and Level Up!. The core already gives
  their credit (`BattlePetMgr.cpp`); bots don't pet battle.
- **Script work (22):** the credit comes from a spell, an escort or an event, and no source spawns the target.
  - Golden Lotus: 30192, 30238, 30283, 30288, 30289, 30305, 30313, 30341, 30639. The item spells 124528, 124907 and
    123193 are dummy effects that need spell scripts.
  - Krasarang / Lion's Landing: 32133.
  - Dominance Offensive, Echo Isles: 32320, 32372.
  - Darnassus and the Dalaran purge (map 1106): 32327, 32416, 32418, 32420, 32421. Questie has map points for
    Brasael, Aelon and the dragonhawks, but the Dalaran map has no bounds in WorldMapArea, and the dragonhawk item
    spell 135388 is a dummy.
  - Darkspear Rebellion: 32808, 32813, 32814, 32871.
  - Cloak of Virtue: 32861.
- **Giver phased (1):** 32810. Zen'tabra 71320 stands in the Darkspear Rebellion phase.

Coverage is unchanged (every one of these quests already had a starter and an ender).

## Scripts for the "script work" quests (batches 1 and 2)

All 22 quests from step 9's script list now have a way to finish. Positions are chosen, not sourced: no
5.4.8 source (SkyFire, LoA, pandaria) nor TrinityCore 12.1 spawns these creatures, and Questie has points only
for a few.

- **Batch 1** (`port/quest-scripts-batch1`): Golden Lotus 30192, 30288 (fires, visuals, spell conditions,
  SAI credit), 30289 (Mindbenders could not be attacked), 30305 (He's Poison Trap GameObject AI), 30283 (Ritual
  Statues, C++), 30313 and 30341 (Fog Walkers, stealthed Surveyors), 30639 (credit NPCs in the Guo-Lai Halls).
  30238 already worked (the gravestones cast the credit on the player). Cloak of Virtue 32861: the Mason's Folly
  area trigger summons Wrathion and gives the travel credit.
- **Batch 2** (`port/quest-scripts-batch2`): 32133 ward spots in Lion's Landing; 32320 and 32372 Kor'kron on the
  Echo Isles (phase 2287, now also while 32320 is in the log); 32813 and 32814 Kor'kron at Sen'jin Village and
  Razor Hill (new phases 2289 and 2290 while the quest is in the log); 32327 Cenarion Enclave and Divine Bell
  credits; 32416 Jaina's gossip teleport to Dalaran (map 1106); 32418, 32420 and 32421 Sunreaver targets and
  dragonhawks in Dalaran; 32808 and 32871 credit at Gleep, Amber Kearnen and Vol'jin.
- Still missing: 32814's "Free 6 Captives" objectives (indexes 0 and 1) have no `quest_objective` rows in any
  source, so the quest only asks for the three Kor'kron leaders.
