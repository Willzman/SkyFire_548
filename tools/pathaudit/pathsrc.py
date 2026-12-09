#!/usr/bin/env python3
"""Step 2: take waypoint paths (and wander radii) for our flagged or idle spawns from
TrinityCore TDB 12.1 (tc1210; Pandaria only, never the post-MoP Vale of Eternal Blossoms),
TDB 4.4.2 (tc442; everything else) and LoA (loa_base). Match: same entry, source spawn within
MATCH yd. A path is taken only if every point and segment passes the navmesh checks.
Writes pathsrc_paths.tsv / pathsrc_wander.tsv (consumed by mksql.py)."""
import subprocess, math, csv, sys, collections, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as K
MATCH = 10.0
VALE_ZONES = {5840}          # changed in 8.3, don't copy from retail TC

def sq(db, sql):
    r = subprocess.run(['sudo', 'mysql', '-B', '-N', '--quick', db, '-e', sql], capture_output=True, text=True, check=True)
    return [l.split('\t') for l in r.stdout.splitlines() if l]

C = K.load_creatures('world_dev')
byg = {c['guid']: c for c in C}
wp = K.load_paths('world_dev')
audit = collections.defaultdict(set)
for r in csv.DictReader(open('path-audit.csv')):
    audit[int(r['guid'])].add(r['issue'])
BROKEN = {'points off the navmesh (inside walls/objects or unreachable)', 'points underground', 'points floating above the ground',
          'big jump between points', 'path does not return to its start (walks straight back to point 0)', 'path far from spawn',
          '2-point path (paces back and forth)', '1-point path', 'waypoint movement with no path', 'path id has no points',
          'no walkable straight line between points (wall/obstacle or detour)', 'very short path'}
STILL = {'critter standing still', 'animal standing still', 'random movement with wander distance 0 (stands still)'}

def zone(c):
    return K.zone_of(c['map'], c['x'], c['y'])[0]

# ---- sources: list of (name, spawns{(map,entry): [(x,y,z,guid,mt,wander,path)]}, paths{pid:[(x,y,z,o,delay,run)]}, flags{pid})
def tc_source(db):
    sp = collections.defaultdict(list)
    addon = {int(g): int(p) for g, p in sq(db, 'SELECT guid,PathId FROM creature_addon WHERE PathId>0')}
    taddon = {int(e): int(p) for e, p in sq(db, 'SELECT entry,PathId FROM creature_template_addon WHERE PathId>0')}
    for g, e, m, x, y, z, mt, w in sq(db, 'SELECT guid,id,map,position_x,position_y,position_z,MovementType,wander_distance FROM creature'):
        g, e = int(g), int(e)
        sp[(int(m), e)].append((float(x), float(y), float(z), g, int(mt), float(w), addon.get(g) or taddon.get(e, 0)))
    pth = collections.defaultdict(list); meta = {}
    for pid, mtp, fl in sq(db, 'SELECT PathId,MoveType,Flags FROM waypoint_path'):
        meta[int(pid)] = (int(mtp), int(fl))
    for pid, nid, x, y, z, o, d in sq(db, 'SELECT PathId,NodeId,PositionX,PositionY,PositionZ,IFNULL(Orientation,0),Delay FROM waypoint_path_node ORDER BY PathId,NodeId'):
        mtp = meta.get(int(pid), (0, 0))[0]
        pth[int(pid)].append((float(x), float(y), float(z), float(o), int(d), 1 if mtp == 1 else 0))
    out = {}
    for pid, pts in pth.items():
        fl = meta.get(pid, (0, 0))[1]
        if fl & 1 and len(pts) > 2:   # FollowPathBackwardsFromEndToStart: our core only loops
            pts = pts + pts[-2:0:-1]
        out[pid] = pts
    return sp, out

def loa_source():
    db = 'loa_base'
    sp = collections.defaultdict(list)
    addon = {int(g): int(p) for g, p in sq(db, 'SELECT guid,path_id FROM creature_addon WHERE path_id>0')}
    for g, e, m, x, y, z, mt, w, pm in sq(db, 'SELECT guid,id,map,position_x,position_y,position_z,movement_type,wander_distance,phaseMask FROM creature'):
        if not int(pm) & 1: continue
        g, e = int(g), int(e)
        sp[(int(m), e)].append((float(x), float(y), float(z), g, int(mt), float(w), addon.get(g, 0)))
    pth = collections.defaultdict(list)
    for pid, p, x, y, z, o, d, mf in sq(db, 'SELECT id,point,position_x,position_y,position_z,IFNULL(orientation,0),delay,move_flag FROM waypoint_data ORDER BY id,point'):
        pth[int(pid)].append((float(x), float(y), float(z), float(o), int(d), 1 if int(mf) == 1 else 0))
    return sp, dict(pth)

print('loading sources', file=sys.stderr)
SRC = {'TC 12.1': tc_source('tc1210'), 'TC 4.4.2': tc_source('tc442'), 'LoA': loa_source()}

def order(c):
    if K.PANDARIA(c['map']):
        return [] if zone(c) in VALE_ZONES else ['TC 12.1', 'LoA']
    return ['TC 4.4.2', 'LoA']

OURS = collections.defaultdict(list)
for c in C: OURS[(c['map'], c['entry'])].append(c)
def nearest(src, c, need_path=None):
    """mutual nearest same-entry pair within MATCH yd (2D), heights within 10 yd"""
    best = None
    for s in SRC[src][0].get((c['map'], c['entry']), ()):
        d = math.hypot(s[0] - c['x'], s[1] - c['y'])
        if d <= MATCH and abs(s[2] - c['z']) < 10 and (best is None or d < best[0]):
            best = (d, s)
    if not best: return None
    s = best[1]
    for o in OURS[(c['map'], c['entry'])]:
        if o is not c and math.hypot(s[0] - o['x'], s[1] - o['y']) < best[0]: return None
    if need_path and not (s[6] and s[6] in SRC[src][1]): return None
    return best

cand = []   # (c, src, pts)
wander = [] # (c, src, dist)
still = []  # (c, src): a source keeps this spawn standing
same_as_ours = 0
for c in C:
    iss = audit.get(c['guid'], set())
    broken = bool(iss & BROKEN) and c['mt'] == 2
    idle = c['mt'] == 0 and not c['scripted'] and not c['npcflag'] and not c['posed'] and c['guid'] not in K.FOLLOWERS and not c['trigger']
    if not (broken or idle or iss & STILL): continue
    for src in order(c):
        m = nearest(src, c, need_path=True)
        if m and (broken or idle):
            pts = SRC[src][1][m[1][6]]
            if len(pts) < 3: continue
            if c['path'] in wp and [tuple(round(v, 1) for v in p[1:4]) for p in wp[c['path']]] == [tuple(round(v, 1) for v in p[:3]) for p in pts]:
                same_as_ours += 1; continue
            cand.append((c, src, pts, 'broken' if broken else 'missing')); break
        if (iss & STILL or idle) and c['mt'] != 2:
            m = nearest(src, c, need_path=False)
            if m and m[1][4] == 1 and m[1][5] >= 2:
                wander.append((c, src, min(m[1][5], 10.0))); break
            if m and m[1][4] == 0 and not m[1][6]:
                still.append((c, src)); break
print('path candidates %d (same as ours %d), wander %d' % (len(cand), same_as_ours, len(wander)), file=sys.stderr)

# ---- validate on our navmesh
q = []
for i, (c, src, pts, why) in enumerate(cand):
    q += K.path_queries('k%d' % i, c['map'], [p[:3] for p in pts])
res = K.navcheck(q)
okp = []
rej = collections.Counter()
for i, (c, src, pts, why) in enumerate(cand):
    bad = K.path_problems('k%d' % i, c, [p[:3] for p in pts], res)
    if bad: rej[bad[0]] += 1; continue
    okp.append((c, src, pts, why))
print('paths passing checks %d; rejected %s' % (len(okp), dict(rej)), file=sys.stderr)
with open('pathsrc_paths.tsv', 'w') as fh:
    for c, src, pts, why in okp:
        fh.write('%d\t%s\t%s\t%s\n' % (c['guid'], src, why, ';'.join('%.3f,%.3f,%.3f,%.3f,%d,%d' % p for p in pts)))
with open('pathsrc_still.tsv', 'w') as fh:
    for c, src in still:
        fh.write('%d\t%s\n' % (c['guid'], src))
with open('pathsrc_wander.tsv', 'w') as fh:
    for c, src, d in wander:
        fh.write('%d\t%s\t%.1f\n' % (c['guid'], src, d))
cnt = collections.Counter((s, w) for c, s, p, w in okp)
print(dict(cnt), collections.Counter(s for c, s, d in wander), file=sys.stderr)
