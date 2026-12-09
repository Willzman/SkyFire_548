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
