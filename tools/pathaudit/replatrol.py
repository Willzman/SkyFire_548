#!/usr/bin/env python3
"""Last step for the ground paths no repair could save (owner's go-ahead, 2026-12-10): the high rows left in the
audit (points off the navmesh, points underground, path that cuts straight back to its start) on plain patrols:
no script, no waypoint scripts, not a flyer, not a formation follower, path used by this spawn only.

Each gets a made-up patrol: a loop of 4 points around its spawn (radius 20, then 14, then 8 yd), every point
snapped onto the navmesh (its height taken from there) and the whole loop passing common.path_problems (no point off/under/above the navmesh,
no blocked or long leg), with a 3-8 s pause at two of the points. If no loop fits, the creature stands at its
spawn instead (beasts and critters wander 3 yd). Spawns with no navmesh near them are left alone: that is a gap
in the navmesh data, and the server walks their own points without pathfinding.
usage: replatrol.py <audit.csv>  -> replatrol.tsv (mksql.py format)"""
import sys, os, csv, math, json, hashlib, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as K

ISSUES = ('points off the navmesh', 'points underground', 'path does not return')
C = K.load_creatures('world_dev'); byg = {c['guid']: c for c in C}
wp = K.load_paths('world_dev')
users = collections.defaultdict(list)
for c in C:
    if c['path']: users[c['path']].append(c)
import re
AIRBORNE = re.compile(r'\(DND\)|Vehicle|Parachute|Gryphon|Wyvern|Hippogryph|Drake|Dragon(?!maw)|Whelp|Wyrm|Firebird|Bird|Hawk|Buzzard|Vulture|Bat\b|Serpent|Spitfire|Bonepicker|Wasp|Moth|Dragonhawk|Windrider|Pterrordax|Wisp|Wing|Broodling|Hatchling|Crow|Raven|Owl|Phoenix|Eagle|Gull|Parrot|Stormwaker', re.I)
def H(g, lo, hi): return lo + int(hashlib.md5(str(g).encode()).hexdigest()[:8], 16) % (hi - lo + 1)

todo = {}; zid = {}
for x in csv.DictReader(open(sys.argv[1])):
    if x['severity'] != 'high' or not x['issue'].startswith(ISSUES): continue
    c = byg.get(int(x['guid']))
    if not c or c['mt'] != 2 or not c['path'] or c['path'] not in wp: continue
    if c['scripted'] or c['flyer'] or c['trigger'] or c['guid'] in K.FOLLOWERS: continue
    if any(p[7] for p in wp[c['path']]) or len(users[c['path']]) != 1: continue
    if any(K.wet(c['map'], p[1], p[2], p[3]) for p in wp[c['path']]): continue   # swims part of its path: off the navmesh on purpose
    if AIRBORNE.search(c['name']): continue
    if c['guid'] in (86860, 110306, 9560832): continue   # Nuramoc flies; Segacedi and the Fathom-Stalker swim (water the liquid map misses)   # flies in game though not flagged a flyer here: its points are in the air on purpose
    todo[c['guid']] = c; zid[c['guid']] = int(x['zone_id'] or 0)

RADII = (20.0, 14.0, 8.0)
# round 1: snap the spawn and 4 candidate points per radius
q = []
for g, c in todo.items():
    q.append((c['map'], 'P\t%d_c\t%d\t%.2f\t%.2f\t%.2f' % (g, c['map'], c['x'], c['y'], c['z'])))
    a0 = H(g, 0, 359) * math.pi / 180
    for ri, r in enumerate(RADII):
        for k in range(4):
            a = a0 + k * math.pi / 2
            q.append((c['map'], 'P\t%d_r%dk%d\t%d\t%.2f\t%.2f\t%.2f' % (g, ri, k, c['map'], c['x'] + r * math.cos(a), c['y'] + r * math.sin(a), c['z'])))
res = K.navcheck(q)
def snap(key, c):
    r = res.get(key)
    if not r or r[0] != '1': return None
    if float(r[1]) > 6: return None   # the navmesh height is used, so a slope is fine
    p = [float(r[4]), float(r[5]), float(r[6])]
    # a lower or higher layer (a sea floor under a dock, a ledge over a cave) or water: not where it stands
    if abs(p[2] - c['z']) > 8 or K.wet(c['map'], p[0], p[1], p[2]): return None
    return p

# no navmesh near the spawn at all: a gap in the navmesh data, not a broken path. The server can't pathfind there
# either, so the creature walks its own points as before; leave it.
gap = [g for g in todo if not res.get('%d_c' % g) or res['%d_c' % g][0] != '1']
for g in gap: del todo[g]
cands = {}
for g, c in todo.items():
    for ri in range(len(RADII)):
        pts = [snap('%d_r%dk%d' % (g, ri, k), c) for k in range(4)]
        if any(p is None for p in pts): continue
        cands[(g, ri)] = pts
q = [qq for (g, ri), pts in cands.items() for qq in K.path_queries('%d_%d' % (g, ri), todo[g]['map'], pts)]
res2 = K.navcheck(q)

out = open('replatrol.tsv', 'w'); stat = collections.Counter()
def heading(a, b): return math.atan2(b[1] - a[1], b[0] - a[0]) % (2 * math.pi)
for g, c in todo.items():
    chosen = None
    for ri in range(len(RADII)):
        pts = cands.get((g, ri))
        if not pts: continue
        if K.path_problems('%d_%d' % (g, ri), c, pts, res2) == []:
            chosen = (ri, pts); break
    if chosen:
        ri, pts = chosen
        P = []
        for i, p in enumerate(pts):
            o = 0.0; d = 0
            if i in (0, 2):
                d = H(g + i, 3, 8) * 1000; o = heading(pts[(i + 1) % 4], p) + math.pi   # face outward from the loop
            P.append((round(p[0], 3), round(p[1], 3), round(p[2], 3), round(o % (2 * math.pi), 4), d, 0))
        f = dict(guid=g, kind='repath', source='generated', pid=c['path'], pts=P, users=[g],
                 note='made-up patrol: a %.0f yd loop around its spawn on the navmesh (its own path could not be repaired)' % RADII[ri])
        stat['patrol r%.0f' % RADII[ri]] += 1
    else:
        w = 3.0 if c['type'] in (1, 8) else 0.0
        f = dict(guid=g, kind='stand', source='generated', wander=w, override_template_path=not c['gpath'],
                 note='its path could not be repaired and no loop fits around its spawn: ' + ('wanders 3 yd' if w else 'stands'))
        stat['wander' if w else 'stand'] += 1
    out.write('%d\t%d\t%s\t%s\n' % (g, zid[g], K.map_name.get(c['map'], str(c['map'])), json.dumps(f)))
print(len(todo), 'spawns changed;', len(gap), 'left (no navmesh near the spawn);', dict(stat))
