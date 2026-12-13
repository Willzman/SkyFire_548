# Creature pathing and scripting: summary (2026-12-08)

The goal was creature pathing and scripting on the Development realm (`world_dev`) that makes the world feel alive. Pathing used GPL data first and generated the rest. Scripting ported scripts first and wrote new ones only where nothing existed.

Every change is a pull request into `Development`; none of them has been merged. The test steps for each one are in `skyfire_port_plan/TESTING.md`, and the open questions are in `PATHING_QUESTIONS.md` in the workspace.

## Part A: pathing

**Tools.** The tools are in `tools/pathaudit` (#528) and documented in its README.
- The audit checks every creature that walks a path or wanders against the server's navmesh (Detour), the map heights and the liquid data. A path fails when:
  - a point is off the walkable surface;
  - the path goes through a wall;
  - the creature floats or sinks;
  - the path jumps back to its start;
  - the creature spawns far from its path.
- A wander radius fails when it leads off a ledge or into a wall.
- `reports/path-audit.csv` is the state before the fixes. `reports/path-audit-remaining.csv` is the state after all zone files.

| findings | high | medium | low | total |
|---|---|---|---|---|
| before | 5,062 | 5,889 | 14,499 | 25,450 |
| after all zone PRs | 1,503 | 1,303 | 10,497 | 13,303 |

**From sources (2,784 changes).** Paths and wander radii were matched by creature entry plus the nearest spawn of that entry within 10 yd, in both directions, and every point was checked again on the navmesh.
- In Pandaria the sources were LoA and TrinityCore 12.1. The Vale of Eternal Blossoms never takes TrinityCore data, because the zone was rebuilt after MoP.
- Everywhere else the sources were TrinityCore 4.4.2 and LoA.
- Result: 221 paths and 2,564 wander radii.

**Generated (9,476 changes).** Every generated row carries a `-- generated (replace if real data turns up)` comment.
- 4,962 paths repaired:
  - points snapped onto the ground and unreachable points dropped;
  - blocked legs routed along the navmesh;
  - short loops closed, long open paths made to walk back;
  - pauses added at the turning points.
- 3,310 wander radii: critters 5 yd, idle animals 3 yd, broken radii fixed, every radius checked against drops and walls.
- 784 formations (1,572 followers): patrollers that spawn together on one route now walk as one group.
- 67 new guard patrols in friendly Pandaria camps. Pandaria had 26 patrolling spawns out of 40,535, and LoA has 35, so there was nothing to copy.

| PR | zone batch | from sources | generated |
|---|---|---|---|
| #529 | The Jade Forest | 135 | 196 |
| #530 | Valley of the Four Winds | 19 | 131 |
| #531 | Krasarang Wilds | 37 | 136 |
| #532 | Kun-Lai Summit | 215 | 63 |
| #533 | Townlong Steppes | 171 | 97 |
| #534 | Dread Wastes | 43 | 89 |
| #535 | Vale of Eternal Blossoms and the Veiled Stair | 0 | 69 |
| #536 | Isle of Thunder and the Timeless Isle | 0 | 12 |
| #537 | Pandaria dungeons, raids and scenarios | 0 | 268 |
| #538 | Eastern Kingdoms | 440 | 2,150 |
| #539 | Kalimdor | 626 | 1,938 |
| #540 | Outland | 141 | 328 |
| #541 | Northrend | 165 | 992 |
| #542 | Deepholm, Gilneas, the Lost Isles, Tol Barad, the Maelstrom | 155 | 519 |
| #543 | older dungeons, raids and other maps | 637 | 2,488 |

**Still broken (pathing).** 13,303 findings remain in `reports/path-audit-remaining.csv`.
- **About 640 high findings belong to scripted creatures.** Their C++ script or SmartAI moves them, or their path carries waypoint scripts. These were left alone on purpose and need a look one script at a time.
- **2,440 low findings are template movement speeds.** They were listed, not changed, because the speeds come from sniffs and also drive combat chasing.
- **The rest are mostly minor.** They are low-severity spawn heights and paths that could not be repaired without losing their shape.

## Part B: scripting

**Audit (#544).** `tools/pathaudit/script_audit.py` writes `reports/script-audit.csv` (1,377 rows, Pandaria first). It reads `world_dev`, the client DBCs and the C++ sources. The checks were tightened as the work went on:
- intro and event copies of working bosses are skipped;
- crates, torches and doodads are not counted as doors;
- doors with a lock are skipped, because a key or lockpicking opens them;
- kill credit given by spell effects 90 and 134 counts as given.

The final file is in the branch with this report.

| category | Pandaria | older |
|---|---|---|
| journal bosses with no AI or never spawned | 1 (Trial of the King: an event, not a creature) | 0 |
| instances with no instance script | 2 (Domination Point, Lion's Landing) | 1 (Ancient Zul'Gurub) |
| closed doors nothing opens | 95 | 44 |
| creatures with spells and no AI | 174 | 743 |
| quests whose event or credit nothing gives | 100 | 217 |

**Ported (credits in `THANKS.md`).**

| PR | what | source |
|---|---|---|
| #546 | Pursuing the Black Harvest (warlock green fire scenario, map 1112): instance and event scripts (about 2,000 lines), bindings, texts, the 9 creatures the scripts summon, 4 spawns | LoA 5.4.8, converted with `loa2sf.ps1` |
| #548 | One Last Grasp (Horde Dalaran scenario): area trigger credit and teleport | LoA world DB |
| #545 | English names for 68 creatures that had French, cut-off names (Mogu'shan Vaults mostly) | LoA world DB |

**Written new (no source existed).**

| PR | what | built from |
|---|---|---|
| #547 | Old Serra'kis (Blackfathom Deeps): SmartAI that applies Leech Pulse on aggro | Encounter Journal section 4385, spell 8434 (4 s periodic trigger of 8433) from the client spell data |

**Other sources.** No C++ multi-phase fight needed to be written: every Pandaria raid and dungeon boss already has a script in the fork. DBM was not used for anything.

**Still broken (scripting).**
- **Domination Point (1102) and Lion's Landing (1103).** These scenarios have their spawns, but no GPL source has scripts for them; LoA's rows are empty too. Writing them is a full scenario built from the client data.
- **139 closed doors.** LoA also spawns them closed, and no GPL script names them; many are scenery. They are listed by guid in the CSV.
- **917 creatures with spells and no AI.** In the open world they only melee. These are SmartAI candidates, best done zone by zone with the spell data.
- **317 quests whose credit nothing gives.** These are mostly credit bunnies given by vehicle, gossip or spell scripts that were never written. LoA had usable rows for only one (#548). Three other LoA rows did not fit: Bugging Out, The Crumbling Hall and Dark Offerings (see #548).
- **Not seen in game.** Nothing was tested in a game client. Each PR was applied to `world_dev` (twice, to prove it is safe to re-run). The worldserver was restarted and its DB error log compared with the previous start. The in-game checks are in TESTING.md.

## Where things are

- **Dev realm.** It runs the newest branch of the stack, which includes every PR above (see TESTING.md for the current branch). No test config is set.
- **Backups.**
  - `~/skyfire/backups/world_dev_before_paths_20261208_2036.sql.gz`, taken before the path files.
  - `~/skyfire/backups/world_dev_before_scripts_20261208_2147.sql.gz`, taken before the scripting files.
- **Stack order.** #528 → #529 … #543 → #544 → #545 → #546 → #547 → #548 → this report's PR. Each PR is a branch on top of the previous one, so they merge in that order.
