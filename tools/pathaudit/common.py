"""Shared helpers for the path tools: world DB loaders, zones and liquid from the map files,
navcheck batch queries and the path checks audit.py uses."""
import subprocess, struct, math, os, collections
DATA = os.path.expanduser('~/skyfire/data')
HERE = os.path.dirname(os.path.abspath(__file__))

def q(db, sql):
    r = subprocess.run(['mysql', '-B', '-N', '--quick', db, '-e', sql], capture_output=True, text=True, check=True)
    return [l.split('\t') for l in r.stdout.splitlines() if l]

def dbc(path):
    b = open(path, 'rb').read()
    _, n, f, rs, ss = struct.unpack('<4s4I', b[:20])
    recs = [struct.unpack_from('<%dI' % f, b, 20 + i * rs) for i in range(n)]
    strs = b[20 + n * rs:]
    return recs, (lambda o: strs[o:strs.index(b'\0', o)].decode('utf-8', 'replace'))

_areas, _S = dbc(DATA + '/dbc/AreaTable.dbc')
area_by_bit, area_by_id = {}, {}
for r in _areas:
    e = (r[0], r[1], r[2], _S(r[13])); area_by_bit[r[3]] = e; area_by_id[r[0]] = e
_maps, _MS = dbc(DATA + '/dbc/Map.dbc')
map_name = {r[0]: _MS(r[5]) for r in _maps}
map_zone = {r[0]: r[6] for r in _maps}
map_exp = {r[0]: r[15] for r in _maps}
PANDARIA = lambda m: map_exp.get(m, 0) == 4

_grid = {}
def _gridfile(m, x, y):
    gx = 63 - int(x / 533.33333 + 32); gy = 63 - int(y / 533.33333 + 32)
    k = (m, gx, gy)
    if k not in _grid:
        area = liq = None
        try:
            with open('%s/maps/%04u_%02u_%02u.map' % (DATA, m, gx, gy), 'rb') as fh:
                h = fh.read(44); aoff = struct.unpack_from('<I', h, 12)[0]; loff = struct.unpack_from('<I', h, 28)[0]
                if aoff:
                    fh.seek(aoff); ah = fh.read(8); flags, ga = struct.unpack_from('<HH', ah, 4)
                    area = ga if flags & 1 else list(struct.unpack('<256H', fh.read(512)))
                if loff:
                    fh.seek(loff)
                    _, flags, ltype, ox, oy, w, hh, lvl = struct.unpack('<IHHBBBBf', fh.read(16))
                    ent = hm = None
                    if not flags & 1:
                        ent = struct.unpack('<256H', fh.read(512)); fh.read(256)
                    if not flags & 2:
                        hm = struct.unpack('<%df' % (w * hh), fh.read(4 * w * hh))
                    liq = (ltype, ox, oy, w, hh, lvl, ent, hm)
        except OSError:
            pass
        _grid[k] = (area, liq)
    return _grid[k]

def areabit(m, x, y):
    g = _gridfile(m, x, y)[0]
    if g is None: return 0
    if isinstance(g, int): return g
    return g[(int(16 * (32 - x / 533.33333)) & 15) * 16 + (int(16 * (32 - y / 533.33333)) & 15)]

def liquid(m, x, y):
    L = _gridfile(m, x, y)[1]
    if not L: return None
    ltype, ox, oy, w, hh, lvl, ent, hm = L
    if ent is not None:
        if not ent[(int(16 * (32 - x / 533.33333)) & 15) * 16 + (int(16 * (32 - y / 533.33333)) & 15)]: return None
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
    z = (area_by_id.get(a[2]) if a[2] else a) or a
    return z[0], z[3]

MOVE_EVENTS = (39, 40, 55, 56, 57, 58)
MOVE_ACTIONS = (29, 46, 53, 54, 55, 59, 65, 69, 97, 101, 113, 114)
def smart_movers(db):
    """(entries, guids) whose SmartAI (or its timed action lists) handles movement itself"""
    ent, gd = set(), set()
    lists = set(int(r[0]) for r in q(db, "SELECT DISTINCT entryorguid FROM smart_scripts WHERE source_type=9 AND (action_type IN %s OR event_type IN %s)" % (MOVE_ACTIONS, MOVE_EVENTS)))
    for e, st in q(db, "SELECT DISTINCT entryorguid,source_type FROM smart_scripts WHERE source_type=0 AND (action_type IN %s OR event_type IN %s)" % (MOVE_ACTIONS, MOVE_EVENTS)):
        e = int(e)
        (gd.add(-e) if e < 0 else ent.add(e))
    # timed action lists: 80 calls list param1, 88 a random one in param1..param2
    for e, a, p1, p2 in q(db, "SELECT entryorguid,action_type,action_param1,action_param2 FROM smart_scripts WHERE source_type=0 AND action_type IN (80,88)"):
        e, a, p1, p2 = int(e), int(a), int(p1), int(p2)
        ids = {p1} if a == 80 else (set(range(p1, p2 + 1)) if 0 <= p2 - p1 < 1000 else set())
        if ids & lists: (gd.add(-e) if e < 0 else ent.add(e))
    # random timed lists: params 1-6 are list ids
    for r in q(db, "SELECT entryorguid,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6 FROM smart_scripts WHERE source_type=0 AND action_type=87"):
        e = int(r[0])
        if set(int(v) for v in r[1:]) & lists: (gd.add(-e) if e < 0 else ent.add(e))
    return ent, gd

FOLLOWERS = set()
FORMATION = {}
def load_creatures(db):
    cre = q(db, """SELECT c.guid,c.id,REPLACE(ct.name,'\t',' '),c.map,c.position_x,c.position_y,c.position_z,c.spawndist,c.MovementType,
      IFNULL(ca.path_id,0),IFNULL(cta.path_id,0),ct.InhabitType,ct.type,ct.npc_rank,ct.AIName,ct.ScriptName,ct.speed_walk,ct.speed_run,
      c.npcflag|ct.npcflag,IFNULL(ca.bytes1,IFNULL(cta.bytes1,0)),IFNULL(ca.emote,IFNULL(cta.emote,0)),ct.unit_flags|c.unit_flags,ct.flags_extra,
      ct.faction_A,c.orientation,IFNULL(ca.guid,0),c.phaseId,c.spawnMask
      FROM creature c JOIN creature_template ct ON ct.entry=c.id
      LEFT JOIN creature_addon ca ON ca.guid=c.guid LEFT JOIN creature_template_addon cta ON cta.entry=c.id""")
    for l, m in q(db, "SELECT leaderGUID,memberGUID FROM creature_formations"):
        FORMATION[int(m)] = int(l)
        if int(l) != int(m): FOLLOWERS.add(int(m))
    guidsai = set(int(r[0]) for r in q(db, "SELECT DISTINCT -entryorguid FROM smart_scripts WHERE source_type=0 AND entryorguid<0"))
    mv_ent, mv_guid = smart_movers(db)
    out = []
    for r in cre:
        d = dict(guid=int(r[0]), entry=int(r[1]), name=r[2], map=int(r[3]), x=float(r[4]), y=float(r[5]), z=float(r[6]),
                 wander=float(r[7]), mt=int(r[8]), gpath=int(r[9]), path=int(r[9]) or int(r[10]), inhabit=int(r[11]), type=int(r[12]),
                 rank=int(r[13]), ai=r[14], script=r[15], sw=float(r[16]), sr=float(r[17]), npcflag=int(r[18]),
                 bytes1=int(r[19]), emote=int(r[20]), uflags=int(r[21]), fextra=int(r[22]), faction=int(r[23]), o=float(r[24]),
                 has_addon=int(r[25]) != 0, phase=int(r[26]), spawnmask=int(r[27]))
        d['flyer'] = bool(d['inhabit'] & 4) or not (d['inhabit'] & 1) or bool((d['bytes1'] >> 24) & 0xFF)
        d['trigger'] = bool(d['fextra'] & 0x80)
        d['posed'] = bool(d['bytes1'] & 0xFF) or d['emote'] != 0
        # 'scripted': C++ script, or SmartAI that moves the creature itself (waypoint events/actions, move-to,
        # follow, jump...). SmartAI that only casts or talks leaves the path to the waypoint generator.
        d['scripted'] = d['script'] != '' or d['entry'] in mv_ent or d['guid'] in mv_guid
        d['smartai'] = d['ai'] != '' or d['guid'] in guidsai
        out.append(d)
    return out

def load_paths(db):
    wp = collections.defaultdict(list)
    for r in q(db, "SELECT id,point,position_x,position_y,position_z,delay,move_flag,orientation,action FROM waypoint_data ORDER BY id,point"):
        wp[int(r[0])].append((int(r[1]), float(r[2]), float(r[3]), float(r[4]), int(r[5]), int(r[6]), float(r[7]), int(r[8])))
    return wp

def path_queries(key, m, pts):
    out = []
    n = len(pts)
    for i, p in enumerate(pts):
        out.append((m, 'P\t%s_p%d\t%d\t%.2f\t%.2f\t%.2f' % (key, i, m, p[0], p[1], p[2])))
        if n > 1:
            nx = pts[(i + 1) % n]
            out.append((m, 'S\t%s_s%d\t%d\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f' % (key, i, m, p[0], p[1], p[2], nx[0], nx[1], nx[2])))
    return out

def navcheck(lines):
    lines = sorted(lines, key=lambda t: t[0])
    pr = subprocess.run([os.path.join(HERE, 'navcheck'), DATA + '/mmaps'], input='\n'.join(l for _, l in lines) + '\n',
                        capture_output=True, text=True)
    res = {}
    for l in pr.stdout.splitlines():
        f = l.split('\t'); res[f[1]] = f[2:]
    return res

def dist(a, b): return math.sqrt((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2)

def path_problems(key, c, pts, res, spawn_reach=15.0, lim=None):
    """Every problem audit.py would report for this path (strict): empty list = path is good."""
    bad = []
    n = len(pts)
    if lim is None: lim = 150.0 if (c['flyer'] or c['trigger']) else 50.0
    if n < 3: bad.append('too few points')
    if min(math.hypot(p[0] - c['x'], p[1] - c['y']) for p in pts) > spawn_reach: bad.append('far from spawn')
    for i in range(n):
        if dist(pts[i], pts[(i + 1) % n]) > lim: bad.append('jump'); break
    if c['flyer'] or c['trigger']: return bad
    for i in range(n):
        if wet(c['map'], pts[i][0], pts[i][1], pts[i][2]): continue
        r = res.get('%s_p%d' % (key, i))
        if not r or r[0] == '-1': bad.append('no navmesh'); break
        if r[0] == '0' or float(r[1]) > 3: bad.append('off navmesh'); break
        if float(r[2]) < -4: bad.append('underground'); break
        if float(r[2]) > 6: bad.append('floating'); break
        s = res.get('%s_s%d' % (key, i))
        if not s or s[0] != '1' or int(s[3]) or float(s[1]) > 2 * float(s[2]) + 10: bad.append('blocked segment'); break
    return bad
