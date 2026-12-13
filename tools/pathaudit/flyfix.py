#!/usr/bin/env python3
"""Flying paths: step 4 of the path work (tools/pathaudit).

audit.py only measures a flyer's legs (jumps over 150 yd, a long way back to point 0, far from spawn);
it never checks that a flyer clears the ground. This does, for every path a flying creature walks
(InhabitType air, or a hover/fly anim tier) that no script drives:
  - the ground under a point is the terrain height from the map files (max of the cell's corners and
    centre, so it errs high) or a walkable surface the navmesh has there (bridges, roofs, big rocks);
  - a path with a point more than 10 yd under the terrain is indoors (a cave, a city in a mountain, under
    an overhang): there only the navmesh counts;
  - every leg, the closing leg back to point 0 included, is sampled every 4 yd: it must stay 4 yd above
    the ground (less near a point that is itself low, so a flyer can still swoop down to land);
  - a point more than 1.5 yd under the ground is lifted 3 yd above it; a leg between two points near the
    ground (a flyer that walks or hovers low) only has to stay above it;
  - a leg that clips the ground gets points every ~25 yd lifted 6 yd over the highest ground near them;
  - a leg longer than 100 yd is split (same line, so the flight looks the same, and audit no longer
    reports it as a jump);
  - a spawn more than 15 yd from its own path (only spawn using it) moves to point 1.
Output: flyfix.tsv in pathfix.py's fixes.tsv format (repath / move), for mksql.py.
Usage: flyfix.py [db] [audit csv]"""
import sys, os, csv, json, math, struct, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as K

DB = sys.argv[1] if len(sys.argv) > 1 else 'world_dev'
AUDIT = sys.argv[2] if len(sys.argv) > 2 else 'path-audit.csv'
STEP, CLEAR, SPLIT, SUB, LIFT = 4.0, 4.0, 100.0, 25.0, 6.0

# ---------- terrain height from the map files
_h = {}
def _heights(m, gx, gy):
    k = (m, gx, gy)
    if k in _h: return _h[k]
    v = None
    try:
        with open('%s/maps/%04u_%02u_%02u.map' % (K.DATA, m, gx, gy), 'rb') as fh:
            hdr = fh.read(44); hoff = struct.unpack_from('<I', hdr, 20)[0]; holeoff, holesz = struct.unpack_from('<II', hdr, 36)
            holes = None
            if hoff:
                fh.seek(hoff)
                _, flags, gh, gmax = struct.unpack('<IIff', fh.read(16))
                if flags & 1: v = ('flat', gh)
                elif flags & 2:
                    mul = (gmax - gh) / 65535
                    v9 = struct.unpack('<%dH' % (129 * 129), fh.read(2 * 129 * 129)); v8 = struct.unpack('<%dH' % (128 * 128), fh.read(2 * 128 * 128))
                    v = ('grid', [a * mul + gh for a in v9], [a * mul + gh for a in v8])
                elif flags & 4:
                    mul = (gmax - gh) / 255
                    v9 = fh.read(129 * 129); v8 = fh.read(128 * 128)
                    v = ('grid', [a * mul + gh for a in v9], [a * mul + gh for a in v8])
                else:
                    v = ('grid', struct.unpack('<%df' % (129 * 129), fh.read(4 * 129 * 129)), struct.unpack('<%df' % (128 * 128), fh.read(4 * 128 * 128)))
            if v and holesz:
                fh.seek(holeoff); holes = struct.unpack('<256H', fh.read(512))
            if v: v = v + (holes,)
    except OSError:
        pass
    _h[k] = v
    return v

HOLE_H = (0x1111, 0x2222, 0x4444, 0x8888); HOLE_V = (0x000F, 0x00F0, 0x0F00, 0xF000)
def terrain(m, x, y):
    gx = 63 - int(x / 533.33333 + 32); gy = 63 - int(y / 533.33333 + 32)
    v = _heights(m, gx, gy)
    if v is None: return None
    if v[0] == 'flat': return v[1]
    fx = 128 * (32 - x / 533.33333); fy = 128 * (32 - y / 533.33333)
    xi = int(fx) & 127; yi = int(fy) & 127
    V9, V8, holes = v[1], v[2], v[3]
    if holes and (holes[(xi // 8) * 16 + yi // 8] & HOLE_H[(yi % 8) // 2] & HOLE_V[(xi % 8) // 2]):
        return None   # a hole in the terrain: a building or a cave mouth takes its place; the navmesh knows
    return max(V9[xi * 129 + yi], V9[(xi + 1) * 129 + yi], V9[xi * 129 + yi + 1], V9[(xi + 1) * 129 + yi + 1], V8[xi * 128 + yi])

# ---------- candidates
C = K.load_creatures(DB)
CG = {c['guid']: c for c in C}
wp = K.load_paths(DB)
users = collections.defaultdict(list)
for c in C:
    if c['path']: users[c['path']].append(c)
audit = collections.defaultdict(set)
for r in csv.DictReader(open(AUDIT)):
    audit[int(r['guid'])].add(r['issue'])

paths = {}
skipped = collections.Counter()
for pid, us in users.items():
    movers = [u for u in us if u['mt'] == 2]
    if not movers or not all(u['flyer'] and not u['trigger'] for u in movers): continue
    if pid not in wp or len(wp[pid]) < 2: skipped['too few points'] += 1; continue
    if any(u['scripted'] for u in us): skipped['scripted'] += 1; continue
    if any(p[7] for p in wp[pid]): skipped['waypoint scripts'] += 1; continue
    paths[pid] = movers
print('flying paths: %d, skipped %s' % (len(paths), dict(skipped)))

def P(p): return [float(p[1]), float(p[2]), float(p[3]), float(p[6]), int(p[4]), int(p[5])]   # x y z o delay run

# ---------- ground = max(terrain, navmesh surface near the sample); navmesh answers cached, asked in batches
GC = {}
def key(m, x, y, z): return (m, round(x, 1), round(y, 1), round(z, 1))
def prefetch(qs):
    miss = list(dict.fromkeys(k for k in (key(*q) for q in qs) if k not in GC))
    if not miss: return
    res = K.navcheck([(k[0], 'P	q%d	%d	%.2f	%.2f	%.2f' % (i, k[0], k[1], k[2], k[3])) for i, k in enumerate(miss)])
    for i, k in enumerate(miss):
        r = res.get('q%d' % i)
        GC[k] = float(r[6]) if (r and r[0] == '1' and float(r[1]) <= 2.0) else None
INDOOR = set()   # maps/paths whose points sit well under the terrain: caves, cities in a mountain, overhangs
def ground(m, x, y, z, low=False, high=False, indoor=False):
    # the navmesh surface is exact (and right in caves and under roofs, where the terrain is the rock or
    # roof above); the terrain (max of the cell's corners) only where the navmesh has nothing near
    # low: a flyer walking along the ground passes under canopies and arches: only what is under it counts.
    # high: lifting a leg: the higher of the two, so the lifted leg clears both.
    nz = GC.get(key(m, x, y, z)); t = None if indoor else terrain(m, x, y)
    if low:
        if nz is not None and nz <= z + 2: return nz
        return t if t is not None and t <= z + 2 else None
    if high:
        v = [h for h in (nz, t) if h is not None]
        return max(v) if v else None
    if nz is not None and nz <= z + 30: return nz
    return t

def samples(a, b):
    d = math.dist(a[:3], b[:3]); n = max(1, int(d / STEP))
    return [(a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n, a[2] + (b[2] - a[2]) * i / n, i / n, d) for i in range(n + 1)]

def check_q(m, pts):
    n = len(pts); out = [(m, p[0], p[1], p[2]) for p in pts]
    for i in range(n):
        for s in samples(pts[i], pts[(i + 1) % n])[1:-1]: out.append((m, s[0], s[1], s[2]))
    return out

def is_indoor(m, pts):
    return any((lambda t: t is not None and t - p[2] > 10)(terrain(m, p[0], p[1])) for p in pts)

def check(m, pts):
    n = len(pts); ind = is_indoor(m, pts)
    gp = [ground(m, *p[:3], indoor=ind) for p in pts]
    under = [i for i in range(n) if gp[i] is not None and pts[i][2] < gp[i] - 1.5 and not K.wet(m, *pts[i][:3])]
    clip = []
    for i in range(n):
        a, b = pts[i], pts[(i + 1) % n]; ga, gb = gp[i], gp[(i + 1) % n]
        ca = CLEAR if ga is None else max(0.5, min(CLEAR, a[2] - ga)); cb = CLEAR if gb is None else max(0.5, min(CLEAR, b[2] - gb))
        low = ga is not None and gb is not None and a[2] - ga < 3 and b[2] - gb < 3   # walks/hovers along the ground
        worst = 0.0
        for s in samples(a, b)[1:-1]:
            if K.wet(m, s[0], s[1], s[2]): continue   # swimming: the navmesh's water surface is no floor
            gs = ground(m, s[0], s[1], s[2], low=low, indoor=ind)
            if gs is None: continue
            t, d = s[3], s[4]
            need = -1.0 if low else min(CLEAR, ca + t * d * 0.3, cb + (1 - t) * d * 0.3)
            worst = max(worst, gs + need - s[2])
        if worst > 1.0: clip.append((i, worst))
    return clip, under, gp

def mids(a, b):
    d = math.dist(a[:2], b[:2]); n = max(2, int(math.ceil(d / SUB)))
    return [(a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n, a[2] + (b[2] - a[2]) * i / n) for i in range(1, n)]
OFF = ((0, 0), (8, 0), (-8, 0), (0, 8), (0, -8))
def lift_q(m, a, b): return [(m, x + ox, y + oy, z + 20) for x, y, z in mids(a, b) for ox, oy in OFF]
def lift_leg(m, a, b, ind=False):
    out = []
    for x, y, z in mids(a, b):
        gs = [g for g in (ground(m, x + ox, y + oy, z + 20, high=True, indoor=ind) for ox, oy in OFF) if g is not None]
        if gs: z = max(z, max(gs) + LIFT)
        out.append([x, y, z, 0.0, 0, b[5]])
    return out

def split_leg(a, b):
    d = math.dist(a[:3], b[:3]); n = int(math.ceil(d / SPLIT))
    return [[a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n, a[2] + (b[2] - a[2]) * i / n, 0.0, 0, a[5]] for i in range(1, n)]

FIX = []
stats = collections.Counter()
ST = {pid: dict(pts=[P(p) for p in wp[pid]], notes=[], done=False) for pid in paths}
for pid, st in ST.items(): st['orig'] = [p[:] for p in st['pts']]; st['indoor'] = is_indoor(paths[pid][0]['map'], st['pts'])
for rnd in range(7):
    act = [pid for pid, st in ST.items() if not st['done']]
    print('round', rnd, len(act), flush=True)
    prefetch([q for pid in act for q in check_q(paths[pid][0]['map'], ST[pid]['pts'])])
    lifts = []
    for pid in act:
        st = ST[pid]; m = paths[pid][0]['map']
        clip, under, gp = check(m, st['pts'])
        if not clip and not under: st['done'] = True; continue
        if rnd == 6: st['done'] = 'fail'; continue
        for i in under: st['pts'][i][2] = gp[i] + 3.0
        if under: st['notes'].append('%d point(s) under the ground lifted' % len(under))
        st['clip'] = dict(clip)
        if clip: lifts.append(pid); st['notes'].append('%d leg(s) that clipped the ground lifted' % len(clip))
    prefetch([q for pid in lifts for i in ST[pid]['clip'] for q in lift_q(paths[pid][0]['map'], ST[pid]['pts'][i], ST[pid]['pts'][(i + 1) % len(ST[pid]['pts'])])])
    for pid in lifts:
        st = ST[pid]; m = paths[pid][0]['map']; pts = st['pts']; n = len(pts); new = []
        for i in range(n):
            new.append(pts[i])
            if i in st['clip']: new += lift_leg(m, pts[i], pts[(i + 1) % n], st['indoor'])
        st['pts'] = new
for pid, movers in sorted(paths.items()):
    c = movers[0]; m = c['map']; st = ST[pid]
    if st['done'] == 'fail':
        stats['still clips after 6 rounds: left as is'] += 1; continue
    pts, orig, notes = st['pts'], st['orig'], st['notes']
    # long legs
    n = len(pts); new = []; nsplit = 0
    for i in range(n):
        new.append(pts[i])
        b = pts[(i + 1) % n]
        if math.dist(pts[i][:3], b[:3]) > SPLIT * 1.5:
            new += split_leg(pts[i], b); nsplit += 1
    if nsplit: notes.append('%d long leg(s) split' % nsplit)
    pts = new
    if len(pts) > 250:
        stats['too many points: left as is'] += 1; continue
    zone_id, zone = K.zone_of(m, c['x'], c['y'])
    if pts != orig:
        FIX.append((c['guid'], zone_id, zone, dict(guid=c['guid'], kind='repath', source='generated', pid=pid, pts=[tuple(p) for p in pts],
                    note='flying path: ' + '; '.join(dict.fromkeys(notes)), users=[u['guid'] for u in movers])))
        stats['paths changed'] += 1
        for k in dict.fromkeys(n.split(' ', 1)[1] if n[0].isdigit() else n for n in notes): stats[k] += 1
    else:
        stats['path fine'] += 1
    # spawn far from its own path
    for u in movers:
        if len(users[pid]) == 1 and u['gpath'] == pid and 'path far from spawn' in audit.get(u['guid'], ()):
            best = min(range(len(pts)), key=lambda i: math.hypot(pts[i][0] - u['x'], pts[i][1] - u['y']))
            p = pts[best] if pts == orig else pts[0]
            uz, un = K.zone_of(m, u['x'], u['y'])
            FIX.append((u['guid'], uz, un, dict(guid=u['guid'], kind='move', source='generated', x=pts[0][0], y=pts[0][1], z=pts[0][2],
                        note='flying spawn moved %.0f yd onto its own path (point 1)' % math.hypot(pts[0][0] - u['x'], pts[0][1] - u['y']))))
            stats['spawns moved onto their path'] += 1

with open('flyfix.tsv', 'w') as fh:
    for g, zid, zn, f in FIX:
        fh.write('%d\t%d\t%s\t%s\n' % (g, zid, zn, json.dumps(f)))
print(dict(stats))
print('fixes', len(FIX))
