#!/usr/bin/env python3
"""Waypoint / movement audit for world_dev. Writes path-audit.csv.
Data: world_dev (mysql), map files (zones), mmaps via ./navcheck."""
import subprocess, struct, math, csv, os, sys, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as K
DATA = os.path.expanduser('~/skyfire/data')
DB = sys.argv[1] if len(sys.argv) > 1 else 'world_dev'
OUT = sys.argv[2] if len(sys.argv) > 2 else 'path-audit.csv'

def q(sql):
    r = subprocess.run(['mysql', '-B', '-N', '--quick', DB, '-e', sql], capture_output=True, text=True, check=True)
    return [l.split('\t') for l in r.stdout.splitlines() if l]

def dbc(path):
    b = open(path, 'rb').read()
    _, n, f, rs, ss = struct.unpack('<4s4I', b[:20])
    recs = [struct.unpack_from('<%dI' % f, b, 20 + i * rs) for i in range(n)]
    strs = b[20 + n * rs:]
    s = lambda o: strs[o:strs.index(b'\0', o)].decode('utf-8', 'replace')
    return recs, s

areas, S = dbc(DATA + '/dbc/AreaTable.dbc')
area_by_bit, area_by_id = {}, {}
for r in areas:
    e = (r[0], r[1], r[2], S(r[13]))
    area_by_bit[r[3]] = e; area_by_id[r[0]] = e
maps, MS = dbc(DATA + '/dbc/Map.dbc')
map_name = {r[0]: MS(r[5]) for r in maps}
map_zone = {r[0]: r[6] for r in maps}
map_exp = {r[0]: r[15] for r in maps}

gridcache = {}
def areabit(m, x, y):
    gx = 63 - int(x / 533.33333 + 32); gy = 63 - int(y / 533.33333 + 32)
    k = (m, gx, gy)
    if k not in gridcache:
        g = None
        try:
            with open('%s/maps/%04u_%02u_%02u.map' % (DATA, m, gx, gy), 'rb') as fh:
                h = fh.read(44); off = struct.unpack_from('<I', h, 12)[0]
                if off:
                    fh.seek(off); ah = fh.read(8); flags, ga = struct.unpack_from('<HH', ah, 4)
                    g = ga if flags & 1 else list(struct.unpack('<256H', fh.read(512)))
        except OSError:
            pass
        gridcache[k] = g
    g = gridcache[k]
    if g is None: return 0
    if isinstance(g, int): return g
    lx = int(16 * (32 - x / 533.33333)) & 15; ly = int(16 * (32 - y / 533.33333)) & 15
    return g[lx * 16 + ly]

liqcache = {}
def liquid(m, x, y):
    """liquid level at x,y from the map files, or None"""
    gx = 63 - int(x / 533.33333 + 32); gy = 63 - int(y / 533.33333 + 32)
    k = (m, gx, gy)
    if k not in liqcache:
        L = None
        try:
            with open('%s/maps/%04u_%02u_%02u.map' % (DATA, m, gx, gy), 'rb') as fh:
                h = fh.read(44); off = struct.unpack_from('<I', h, 28)[0]
                if off:
                    fh.seek(off); lh = fh.read(16)
                    _, flags, ltype, ox, oy, w, hh, lvl = struct.unpack('<IHHBBBBf', lh)
                    ent = None; hm = None
                    if not flags & 1:
                        ent = struct.unpack('<256H', fh.read(512)); fh.read(256)
                    if not flags & 2:
                        hm = struct.unpack('<%df' % (w * hh), fh.read(4 * w * hh))
                    L = (ltype, ox, oy, w, hh, lvl, ent, hm)
        except OSError:
            pass
        liqcache[k] = L
    L = liqcache[k]
    if not L: return None
    ltype, ox, oy, w, hh, lvl, ent, hm = L
    if ent is not None:
        lx = int(16 * (32 - x / 533.33333)) & 15; ly = int(16 * (32 - y / 533.33333)) & 15
        if not ent[lx * 16 + ly]: return None
    elif not ltype: return None
    if hm is None: return lvl
    cx = (int(128 * (32 - x / 533.33333)) & 127) - oy; cy = (int(128 * (32 - y / 533.33333)) & 127) - ox
    if cx < 0 or cx >= hh or cy < 0 or cy >= w: return None
    return hm[cx * w + cy]

def wet(m, x, y, z):
    L = liquid(m, x, y)
    return L is not None and z <= L + 2.5

def zone_of(m, x, y):
    bit = areabit(m, x, y)
    a = area_by_bit.get(bit) if bit else area_by_id.get(map_zone.get(m, 0))
    if not a: return 0, map_name.get(m, str(m))
    z = area_by_id.get(a[2]) if a[2] else a
    z = z or a
    return z[0], z[3]

PANDARIA = lambda m: map_exp.get(m, 0) == 4

print('loading creatures', file=sys.stderr)
cre = q("""SELECT c.guid,c.id,REPLACE(ct.name,'\t',' '),c.map,c.position_x,c.position_y,c.position_z,c.spawndist,c.MovementType,
  IFNULL(ca.path_id,0),IFNULL(cta.path_id,0),ct.InhabitType,ct.type,ct.npc_rank,ct.AIName,ct.ScriptName,ct.speed_walk,ct.speed_run,
  c.npcflag|ct.npcflag,IFNULL(ca.bytes1,IFNULL(cta.bytes1,0)),IFNULL(ca.emote,IFNULL(cta.emote,0)),ct.unit_flags|c.unit_flags,ct.flags_extra,
  c.phaseId,c.phaseGroup,c.spawnMask
  FROM creature c JOIN creature_template ct ON ct.entry=c.id
  LEFT JOIN creature_addon ca ON ca.guid=c.guid LEFT JOIN creature_template_addon cta ON cta.entry=c.id""")
form = {}
for l, m in q("SELECT leaderGUID,memberGUID FROM creature_formations"):
    form[int(m)] = int(l)
guidsai = set(int(r[0]) for r in q("SELECT DISTINCT -entryorguid FROM smart_scripts WHERE source_type=0 AND entryorguid<0"))
wp = collections.defaultdict(list)
for r in q("SELECT id,point,position_x,position_y,position_z,delay,move_flag FROM waypoint_data ORDER BY id,point"):
    wp[int(r[0])].append((int(r[1]), float(r[2]), float(r[3]), float(r[4]), int(r[5]), int(r[6])))
print('creatures %d paths %d' % (len(cre), len(wp)), file=sys.stderr)

MV = K.smart_movers(DB)
C = []
for r in cre:
    d = dict(guid=int(r[0]), entry=int(r[1]), name=r[2], map=int(r[3]), x=float(r[4]), y=float(r[5]), z=float(r[6]),
             wander=float(r[7]), mt=int(r[8]), path=int(r[9]) or int(r[10]), inhabit=int(r[11]), type=int(r[12]),
             rank=int(r[13]), ai=r[14], script=r[15], sw=float(r[16]), sr=float(r[17]), npcflag=int(r[18]),
             bytes1=int(r[19]), emote=int(r[20]), uflags=int(r[21]), fextra=int(r[22]))
    d['flyer'] = bool(d['inhabit'] & 4) or not (d['inhabit'] & 1) or bool((d['bytes1'] >> 24) & 0xFF)
    d['trigger'] = bool(d['fextra'] & 0x80)
    d['scripted'] = d['script'] != '' or d['entry'] in MV[0] or d['guid'] in MV[1]
    C.append(d)

# ---- navmesh queries
lines = []
used_paths = {}
for c in C:
    if c['mt'] == 2 and c['path'] in wp and c['path'] not in used_paths:
        used_paths[c['path']] = c
for pid, c in used_paths.items():
    pts = wp[pid]
    for i, p in enumerate(pts):
        lines.append((c['map'], 'P\tw%d_%d\t%d\t%.2f\t%.2f\t%.2f' % (pid, i, c['map'], p[1], p[2], p[3])))
        n = pts[(i + 1) % len(pts)]
        if len(pts) > 1:
            lines.append((c['map'], 'S\ts%d_%d\t%d\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f' % (pid, i, c['map'], p[1], p[2], p[3], n[1], n[2], n[3])))
for c in C:
    if c['mt'] == 1 and c['wander'] >= 5 and not c['flyer']:
        for k in range(8):
            a = k * math.pi / 4
            lines.append((c['map'], 'P\tr%d_%d\t%d\t%.2f\t%.2f\t%.2f' % (c['guid'], k, c['map'], c['x'] + c['wander'] * math.cos(a), c['y'] + c['wander'] * math.sin(a), c['z'])))
    if c['mt'] == 1 or c['mt'] == 0:
        lines.append((c['map'], 'P\tc%d\t%d\t%.2f\t%.2f\t%.2f' % (c['guid'], c['map'], c['x'], c['y'], c['z'])))
lines.sort(key=lambda t: t[0])
print('navcheck queries %d' % len(lines), file=sys.stderr)
res = {}
pr = subprocess.run(['./navcheck', DATA + '/mmaps'], input='\n'.join(l for _, l in lines) + '\n', capture_output=True, text=True)
for l in pr.stdout.splitlines():
    f = l.split('\t'); res[f[1]] = f[2:]

def dist(a, b): return math.sqrt((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2)
def d2(a, b): return math.hypot(a[0] - b[0], a[1] - b[1])

def reversing(pts):
    """turning index of an out-and-back path (A B C B), else None"""
    n = len(pts)
    if n < 3: return None
    best = 0
    for t in range(1, n - 1):
        pairs = min(t, n - 1 - t)
        if pairs < 1: continue
        ok = sum(1 for j in range(1, pairs + 1) if dist(pts[t - j], pts[t + j]) < 2.5)
        if ok == pairs and pairs * 2 + 2 >= n and pairs > best: best = pairs; turn = t
    return turn if best else None

issues = []  # (sev, c, issue, detail)
def add(sev, c, issue, detail=''):
    issues.append((sev, c, issue, detail))

for c in C:
    pid = c['path']
    if c['mt'] == 2:
        if not pid:
            add(1 if not c['scripted'] else 3, c, 'waypoint movement with no path', 'MovementType 2, no path_id' + (' (scripted: may set its own path)' if c['scripted'] else ''))
            continue
        if pid not in wp:
            add(1, c, 'path id has no points', 'path_id %d' % pid); continue
        if c['guid'] in form and form[c['guid']] != c['guid']:
            add(3, c, 'formation follower has its own path', 'leader %d' % form[c['guid']])
        pts = [(p[1], p[2], p[3]) for p in wp[pid]]
        n = len(pts)
        loop = sum(dist(pts[i], pts[(i + 1) % n]) for i in range(n)) if n > 1 else 0
        if n == 1: add(2, c, '1-point path', 'path %d' % pid)
        elif n == 2 and wp[pid][0][4] and wp[pid][1][4]: pass   # pauses at both ends
        elif n == 2: add(2, c, '2-point path (paces back and forth)', 'path %d, %.0f yd apart' % (pid, dist(pts[0], pts[1])))
        elif loop < 12 and any(p[4] for p in wp[pid]): pass   # short, but pauses on the way
        elif loop < 12: add(3, c, 'very short path', 'path %d, %d points, %.0f yd round trip' % (pid, n, loop))
        t = reversing(pts) if n >= 4 else None
        if t is not None and not (wp[pid][t][4] and wp[pid][0][4]):
            add(2, c, 'path reverses at the end instead of looping', 'path %d, %d points, no pause at the turning points' % (pid, n))
        md = min(d2(p, (c['x'], c['y'])) for p in pts); mx = max(d2(p, (c['x'], c['y'])) for p in pts)
        if md > 30: add(1, c, 'path far from spawn', 'nearest point %.0f yd from spawn (path %d)' % (md, pid))
        elif mx > 250 and not c['flyer']: add(3, c, 'path roams far from spawn', 'farthest point %.0f yd' % mx)
        if pid in used_paths and used_paths[pid] is not c: continue  # point checks reported once per path
        lim = 150 if c['flyer'] else 50
        big = [(i, dist(pts[i], pts[i + 1])) for i in range(n - 1)]
        big = [(i, d) for i, d in big if d > lim]
        if big: add(1 if not c['scripted'] else 2, c, 'big jump between points', '; '.join('%d->%d %.0f yd' % (i, i + 1, d) for i, d in big[:5]) + (' (scripted)' if c['scripted'] else ''))
        if n > 2:   # an out-and-back path (A B C B) walks its first leg back to A: not a shortcut
            cl = dist(pts[-1], pts[0])
            if cl > lim and reversing(pts) is None: add(1 if not c['scripted'] else 3, c, 'path does not return to its start (walks straight back to point 0)', 'last->0 %.0f yd' % cl + (' (scripted: may be a one-way script path)' if c['scripted'] else ''))
        if c['flyer'] or c['trigger']: continue
        off, under, flo, wall, water = [], [], [], [], []
        for i in range(n):
            r = res.get('w%d_%d' % (pid, i))
            if not r or r[0] == '-1': continue
            if wet(c['map'], pts[i][0], pts[i][1], pts[i][2]): continue
            if r[0] == '0': off.append(i); continue
            dxy, dz, area = float(r[1]), float(r[2]), int(r[3])
            if dxy > 3: off.append(i)
            elif dz < -4: under.append(i)
            elif dz > 6: flo.append(i)
            if area & 8 and not (c['inhabit'] & 2): water.append(i)
            s = res.get('s%d_%d' % (pid, i))
            if s and s[0] == '1':
                plen, st, part = float(s[1]), float(s[2]), int(s[3])
                if part or (plen > 2 * st + 10): wall.append(i)
            elif s and s[0] == '0' and n > 1: wall.append(i)
        if off: add(1, c, 'points off the navmesh (inside walls/objects or unreachable)', 'points %s' % ','.join(map(str, off[:12])))
        if under: add(1, c, 'points underground', 'points %s' % ','.join(map(str, under[:12])))
        if flo: add(1, c, 'points floating above the ground', 'points %s' % ','.join(map(str, flo[:12])))
        if wall: add(2, c, 'no walkable straight line between points (wall/obstacle or detour)', 'segments from points %s' % ','.join(map(str, wall[:12])))
        runs = sum(1 for p in wp[pid] if p[5] == 1)
        if runs == n and c['type'] == 7 and c['rank'] == 0 and loop < 200 and not c['scripted']:
            add(3, c, 'humanoid runs its whole patrol (probably should walk)', 'path %d, %.0f yd loop' % (pid, loop))
        if runs == 0 and c['type'] in (1, 8) and False:
            pass
    else:
        if pid and c['mt'] != 2:
            add(2 if not c['scripted'] else 3, c, 'path set but not used', 'path_id %d, MovementType %d' % (pid, c['mt']) + (' (scripted)' if c['scripted'] else ''))
    if c['mt'] == 1:
        w = c['wander']
        if w <= 0: add(2, c, 'random movement with wander distance 0 (stands still)', '')
        elif w < 2: add(3, c, 'tiny wander radius (twitching)', '%.1f yd' % w)
        elif w > 40 and c['rank'] == 0: add(2, c, 'wander radius very large (leaves its area)', '%.0f yd' % w)
        if w >= 5 and not c['flyer'] and not c['trigger'] and not wet(c['map'], c['x'], c['y'], c['z']):
            cs = res.get('c%d' % c['guid']); drops = 0; offn = 0
            base = c['z'] - float(cs[2]) if cs and cs[0] == '1' else c['z']
            for k in range(8):
                r = res.get('r%d_%d' % (c['guid'], k))
                if not r or r[0] == '-1': continue
                if r[0] == '0' or float(r[1]) > 3: offn += 1
                elif float(r[2]) > 8: drops += 1
            if drops >= 2: add(2, c, 'wander area includes a big drop (can walk off a ledge)', '%d of 8 edge points >8 yd below spawn, radius %.0f' % (drops, w))
            elif offn >= 5: add(3, c, 'wander area mostly off the navmesh', '%d of 8 edge points, radius %.0f' % (offn, w))
    if c['mt'] == 0 and c['type'] == 8 and not c['scripted'] and c['wander'] == 0 and c['bytes1'] == 0 and c['emote'] == 0 \
       and c['guid'] not in form and not (c['uflags'] & 0x2000000) and not c['npcflag'] and not c['flyer']:
        add(2, c, 'critter standing still', '')
    if c['mt'] == 0 and c['type'] == 1 and c['rank'] == 0 and not c['scripted'] and c['bytes1'] == 0 and c['emote'] == 0 \
       and c['guid'] not in form and not c['npcflag'] and not c['flyer'] and not c['path']:
        add(3, c, 'animal standing still', 'idle beast; check the area before making it wander')
    if c['mt'] in (0, 1):
        cs = res.get('c%d' % c['guid'])
        if cs and cs[0] == '1' and not c['flyer'] and not c['trigger'] and not wet(c['map'], c['x'], c['y'], c['z']):
            if float(cs[2]) < -4: add(3, c, 'spawn underground', 'nearest navmesh %.1f yd above the spawn (or a navmesh gap)' % -float(cs[2]))
            elif float(cs[2]) > 8 and c['mt'] == 1: add(3, c, 'wandering spawn floating', 'navmesh %.1f yd below the spawn (may stand on an object the navmesh lacks)' % float(cs[2]))
    if c['sw'] > 3 or (0 < c['sw'] < 0.4) or c['sr'] > 3.5:
        if c['mt'] in (1, 2): add(3, c, 'unusual movement speed for a moving creature', 'speed_walk %.2f speed_run %.2f' % (c['sw'], c['sr']))

SEVN = {1: 'high', 2: 'medium', 3: 'low'}
rows = []
for sev, c, issue, detail in issues:
    zid, zname = zone_of(c['map'], c['x'], c['y'])
    rows.append((0 if PANDARIA(c['map']) else 1, zname, sev, c, zid, issue, detail))
rows.sort(key=lambda t: (t[0], t[1], t[2], t[3]['guid']))
# worst issues first: all high-severity rows (Pandaria first), then by zone
rows.sort(key=lambda t: (t[2] != 1, t[0], t[1], t[2], t[3]['guid']))
with open(OUT, 'w', newline='') as fh:
    w = csv.writer(fh)
    w.writerow(['severity', 'pandaria', 'zone_id', 'zone', 'guid', 'entry', 'name', 'map', 'x', 'y', 'z', 'movement_type', 'wander_dist', 'path_id', 'issue', 'detail'])
    for pand, zname, sev, c, zid, issue, detail in rows:
        w.writerow([SEVN[sev], 'yes' if pand == 0 else 'no', zid, zname, c['guid'], c['entry'], c['name'], c['map'], '%.2f' % c['x'], '%.2f' % c['y'], '%.2f' % c['z'], c['mt'], c['wander'], c['path'], issue, detail])
cnt = collections.Counter((SEVN[s], i) for s, c, i, d in issues)
for k, v in sorted(cnt.items(), key=lambda t: -t[1]): print('%6d %s %s' % (v, k[0], k[1]), file=sys.stderr)
