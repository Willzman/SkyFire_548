# Path audit tools

`audit.py` lists creature movement problems in a world database and writes
`reports/path-audit.csv`. It runs on the Linux server, next to a built `navcheck`.

    D=src-dev/dep/recastnavigation/Detour
    g++ -O2 -std=c++17 -I$D navcheck.cpp $D/*.cpp -o navcheck
    python3 audit.py world_dev path-audit.csv

Inputs: the world DB (`mysql` with `~/.my.cnf`), `~/skyfire/data/maps` (zone and
liquid level per point, read the same way `GridMap` reads them),
`~/skyfire/data/dbc/AreaTable.dbc` and `Map.dbc` (zone names, expansion), and
`~/skyfire/data/mmaps` through `navcheck`.

`navcheck` reads queries on stdin and answers on stdout, loading one map's
navmesh at a time (sort the input by map):

    P key map x y z              -> P key found dxy dz area
    S key map x1 y1 z1 x2 y2 z2  -> S key ok pathlen straight partial

`P` finds the nearest navmesh polygon (3 yd across, 30 yd up and down; 15 yd
across as a fallback): `dxy` is how far off the surface the point is, `dz` the
point's height above it. `S` finds a navmesh path between two points: a partial
path or one more than twice the straight line (+10 yd) means a wall or a drop
between them.

## Checks

| Issue | Severity | Rule |
|---|---|---|
| waypoint movement with no path / path id has no points | high | `MovementType` 2 with no `path_id`, or no `waypoint_data` rows (low when scripted) |
| path far from spawn | high | nearest point more than 30 yd from the spawn |
| big jump between points | high | consecutive points more than 50 yd apart (150 for flyers; medium when scripted) |
| path does not return to its start | high | last point more than 50 yd from point 0 (the core always walks from the last point back to point 0; low when scripted) |
| points off the navmesh / underground / floating | high | no polygon within 3 yd across, or more than 4 yd below / 6 yd above it; skipped for flyers, hovering creatures, triggers and points in liquid |
| no walkable straight line between points | medium | `S` partial or long detour |
| 2-point path, 1-point path | medium | |
| path reverses at the end | medium | points mirror each other around a turning point (A B C B) |
| wander area includes a big drop | medium | 2+ of 8 points on the wander circle more than 8 yd below the spawn's surface (random movement does not use pathfinding) |
| critter standing still | medium | critter, `MovementType` 0, no script, no pose or emote, not in a formation, no NPC flag |
| very short path | low | loop under 12 yd |
| tiny wander radius | low | under 2 yd |
| animal standing still | low | normal-rank beast with no script, pose, emote, path or formation |
| spawn underground / wandering spawn floating | low | the navmesh does not cover every object, so these need a look in game |
| path set but not used | low/medium | `path_id` set, `MovementType` not 2 |
| unusual movement speed | low | `speed_walk` > 3 or < 0.4, `speed_run` > 3.5, on a moving creature |
| humanoid runs its whole patrol | low | every point `move_flag` 1 on a short loop, unscripted humanoid |

Rows are sorted with every high-severity issue first (Pandaria first), then by
zone with Pandaria zones (Map.dbc expansion 4) first.

## Fixes (Part A steps 2 and 3)

`run.sh <world_dev backup .sql.gz>` runs the whole chain on the server and tests it on a
copy (`world_pathtest`): audit, sources, fixes, patrols, SQL, apply twice, audit the copy,
compare.

1. `pathsrc.py`: paths and wander radii from the same creature at the same spot (same
   entry, mutual nearest spawn within 10 yd, heights within 10 yd) in TrinityCore TDB 4.4.2
   (`tc442`), TDB 12.1 (`tc1210`, Pandaria only, never the Vale of Eternal Blossoms, which
   8.3 rebuilt) and LoA (`loa_base`, default phase). TC paths flagged
   `FollowPathBackwardsFromEndToStart` are written out and back, since our core only loops.
   A path is kept only if every point and leg passes the audit checks on our navmesh. Also
   lists spawns a source keeps standing (`pathsrc_still.tsv`), which stay standing.
2. `pathfix.py`: everything else, generated on our navmesh, in rounds until each path is
   clean: points off the walkable surface moved onto it (within 10 yd) or dropped; blocked
   legs routed along the navmesh's corners; legs over 40 yd split; a path that ends far from
   its start closes along the navmesh when the way back is under 120 yd, otherwise walks back
   the way it came; out-and-back and 2-point paths pause 3-8 s at each end facing ahead;
   short loops pause; spawns with no usable path stand (animals and critters wander 3 yd).
   Wander radii: critters 5 yd, idle animals 3 yd (unless a source keeps them standing),
   broken radii fixed, every radius checked on 8 points of its circle for drops (>5 yd below)
   and walls and cut down when needed. Patrollers that spawn within 6 yd of each other on the
   same route become a formation (followers stop walking their own copy of the path).
   Paths with waypoint scripts and creatures whose script moves them (C++ script, or SmartAI
   with waypoint/move/follow/jump actions or events, `common.smart_movers`) are left alone.
3. `patrolgen.py`: patrols for friendly guard posts with none (the Pandaria continent had
   26 patrolling spawns of 40,535, LoA 35): about one guard in four per camp walks from its
   post past the camp's other NPCs of its faction and back, pausing by each.
   `--hostile` does the same for hostile humanoid camps (5+ chained within 30 yd, one in six walks,
   2026-12-09: 176 in Pandaria); `--maps 0,1,530,571` for friendly guard posts in older zones,
   skipping any camp with a walker of its faction within 60 yd (115). `--out` names the file.
4. `flyfix.py` (2026-12-10): flying paths, which the audit only measures. Ground is the terrain
   from the map files (max of each cell's corners, terrain holes skipped) or the navmesh surface
   near the point; a path with a point 10+ yd under the terrain is indoors (caves, Ironforge,
   overhangs) and only the navmesh counts. Each leg, the way back to point 0 included, must stay
   4 yd up (less near a low point, so flyers still land; legs between two low points only stay
   above the ground; swimming samples skipped); clipping legs get points every 25 yd lifted 6 yd
   over the ground near them, points under the ground go 3 yd above it, legs over 150 yd are
   split, and a spawn 15 yd off its own path moves onto it. Writes `flyfix.tsv` (feed it to
   `mksql.py` as `fixes.tsv`). Building collision isn't read, so paths still clipping after 6
   rounds are left as they are.
   `flyvmap.py` then checks the same paths against the vmaps (buildings, WMOs, trees and big
   rocks) with `losck` (`losck.cpp`, linked against the core's collision library; build line at
   its top): every leg, ends 2 yd up, needs a clear line and, outdoors, to stay over the terrain;
   blocked legs get points every 20 yd lifted 6 yd over the vmap surface/terrain near them, up to
   6 rounds. 2026-12-10: the two passes were combined so that no path ends up more blocked than
   it was (a flyfix change the vmaps still find blocked went back to the original), leaving 177
   paths (`reports/flying-paths-left.csv`: Hyjal's Falling Boulders, which drop through rock on
   purpose, moths and wisps under tree canopies, Thundermar's gryphons among the buildings).
5. `natfix.py` (2026-12-10): natural movement in the open world. `pathfix.py` had made every
   path that can't close on the ground walk back the way it came with pauses at the ends, flyers
   included (Stormwind's gryphon riders hovered, then flew their route backwards; `pathfix.py`
   now loops flyers), and short paths shuffled. Flyers flying out and back now loop, straight
   back to the start, the way back checked on the vmaps and terrain and lifted if needed (if it
   can't be cleared, the route stays without the hovering); a 2-point flight becomes an oval.
   Anything shuffling back and forth over less than 8 yd or looping less than 5 yd across stands,
   or wanders 3 yd if it's a beast or critter whose spawn is on the ground; a path with a stop of
   10 s or more (a routine at a forge or anvil) stays. Scripted creatures, formation leaders and
   paths with waypoint scripts are left alone.
6. `mksql.py`: one `paths_<zone>.sql` per zone batch; generated rows carry a
   `-- generated (replace if real data turns up)` comment, sourced ones `-- from <source>`.

`reports/path-audit.csv` is the state before the fixes, `reports/path-audit-remaining.csv`
after all zone files are applied (2026-12-08: 25,450 -> 13,303 findings).

## Script audit (`script_audit.py`)

Writes `reports/script-audit.csv` from `world_dev`, the client DBCs and the C++ scripts in
`src/server/scripts` (any number in the source counts as "referenced"), Pandaria first:

| category | what it lists |
|---|---|
| `boss` | creatures named in DungeonEncounter / the Encounter Journal with no ScriptName or SmartAI, and journal bosses never spawned or summoned; names that a scripted template also carries (intro or event copies) are skipped |
| `instance` | dungeon, raid and scenario maps with spawns and no instance script |
| `door` | closed (state 1) doors, gates, grates and walls in instances that nothing refers to (crates, torches and doodads are skipped) |
| `spells` | spawned creatures with spells in `spell1`-`spell8` and no AI to cast them |
| `quest` | event/exploration quests nothing completes, and kill objectives whose creature is never spawned or summoned |

Priority: 0 Pandaria bosses and instances, 1 Pandaria doors and casters, 2 Pandaria quests,
3 Pandaria open-world casters, 4-7 the same for older content.
