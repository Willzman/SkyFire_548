#!/usr/bin/env python3
"""Steps 2 and 3 of the path work: turn path-audit.csv findings into fixes.

Order per spawn: a path or wander radius from a source (pathsrc.py output: TrinityCore TDB 4.4.2,
TDB 12.1 for Pandaria outside the Vale, LoA) if one passed the checks; otherwise a generated fix:
  - points off the navmesh / under / above it are moved to the nearest walkable point (or dropped),
  - blocked legs and jumps are routed along the navmesh (its straight-path corners), long legs split,
  - a path that ends far from its start walks back the way it came (or loops along the navmesh when the
    way back is short), with pauses at both ends,
  - out-and-back and 2-point paths get pauses (and a facing) at the turning points,
  - 1-point paths, waypoint movers without a path and path-less formation followers stand or wander,
  - critters, idle animals and broken wander radii get a radius checked against drops on the navmesh,
  - patrollers that spawn together on the same route become a formation.
Every changed path is checked again (common.path_problems) and dropped if it still fails.
Writes fixes.tsv (one action per line) for mksql.py."""
import sys, os, csv, math, collections, json, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as K

C = K.load_creatures('world_dev')
byg = {c['guid']: c for c in C}
wp = K.load_paths('world_dev')
veh = set(int(r[0]) for r in K.q('world_dev', 'SELECT entry FROM creature_template WHERE VehicleId>0'))
path_users = collections.defaultdict(list)
for c in C:
    if c['path']: path_users[c['path']].append(c)
audit = collections.defaultdict(set)
for r in csv.DictReader(open('path-audit.csv')):
    audit[int(r['guid'])].add(r['issue'])

def H(guid, lo, hi):
    """deterministic pseudo-random int per spawn"""
    return lo + int(hashlib.md5(str(guid).encode()).hexdigest()[:8], 16) % (hi - lo + 1)

FIX = []   # dicts: guid, kind, source, ...
def fix(c, kind, source, **kw):
    d = dict(guid=c['guid'], kind=kind, source=source); d.update(kw); FIX.append(d)

done = set()
# ---------- step 2: sourced paths and wander radii
for l in open('pathsrc_paths.tsv'):
    g, src, why, pts = l.rstrip('\n').split('\t')
    c = byg[int(g)]
    if c['entry'] in veh: continue
    pts = [tuple(float(v) for v in p.split(',')) for p in pts.split(';')]
    fix(c, 'path', src, why=why, pts=[(p[0], p[1], p[2], p[3], int(p[4]), int(p[5])) for p in pts],
        note='%s path from %s at the same spot' % ('replaces a broken' if why == 'broken' else 'adds the', src))
    done.add(c['guid'])
src_still = {}
for l in open('pathsrc_still.tsv'):
    g, src = l.rstrip('\n').split('\t'); src_still[int(g)] = src
src_wander = {}
for l in open('pathsrc_wander.tsv'):
    g, src, d = l.rstrip('\n').split('\t')
    src_wander[int(g)] = (src, float(d))

# ---------- path repair (step 3)
BROKEN_PTS = {'points off the navmesh (inside walls/objects or unreachable)', 'points underground', 'points floating above the ground'}
ROUTE = {'big jump between points', 'no walkable straight line between points (wall/obstacle or detour)'}
NORETURN = 'path does not return to its start (walks straight back to point 0)'
REVERSE = 'path reverses at the end instead of looping'
TWO = '2-point path (paces back and forth)'
SHORT = 'very short path'

def is_reversing(pts):
    n = len(pts)
    for t in range(1, n - 1):
        pairs = min(t, n - 1 - t)
        if pairs and all(K.dist(pts[t - j], pts[t + j]) < 2.5 for j in range(1, pairs + 1)) and pairs * 2 + 2 >= n:
            return t
    return None

def heading(a, b):
    return math.atan2(b[1] - a[1], b[0] - a[0]) % (2 * math.pi)

# collect paths to repair, keyed by path id (fix once, shared paths included)
todo = {}
for c in C:
    if c['guid'] in done or c['mt'] != 2 or not c['path'] or c['path'] not in wp: continue
    if c['scripted'] or c['entry'] in veh or c['guid'] in K.FOLLOWERS: continue
    iss = audit.get(c['guid'], set())
    if not iss & (BROKEN_PTS | ROUTE | {NORETURN, REVERSE, TWO, SHORT}): continue
    if c['path'] in todo: continue
    if any(u['scripted'] for u in path_users[c['path']]): continue
    if any(p[7] for p in wp[c['path']]): continue   # keep waypoint scripts (emotes, casts) where they are
    todo[c['path']] = c

# ---- iterative repair: each round asks navcheck about every point and leg of every path still changing
def pts_of(pid): return [list(p[1:4]) + [p[6], p[4], p[5]] for p in wp[pid]]   # x y z o delay run
def free(c): return c['flyer'] or c['trigger']
def wetp(c, p): return K.wet(c['map'], p[0], p[1], p[2])

state = {}   # pid -> dict(pts, mode, notes)
for pid, c in todo.items():
    pts = pts_of(pid)
    iss = audit.get(c['guid'], set())
    n = len(pts)
    rev = is_reversing([p[:3] for p in pts]) if n >= 4 else None
    mode = 'turn' if (n == 2 or rev is not None) else ('open' if (K.dist(pts[0], pts[-1]) > 50 or NORETURN in iss) else 'loop')
    if free(c) and mode == 'open': mode = 'loop'   # a flyer flies straight back to its start, never back along its route (natfix.py)
    state[pid] = dict(pts=pts, mode=mode, notes=[], orig=[p[:3] for p in pts])

def legs(st):
    n = len(st['pts'])
    return range(n if st['mode'] == 'loop' and n > 2 else n - 1)

rejected = collections.Counter()
for rnd in range(8):
    active = {pid: st for pid, st in state.items() if not st.get('final')}
    if not active: break
    q = []
    for pid, st in active.items():
        c = todo[pid]
        for i, p in enumerate(st['pts']):
            q.append((c['map'], 'P\t%d_p%d\t%d\t%.2f\t%.2f\t%.2f' % (pid, i, c['map'], p[0], p[1], p[2])))
        for i in legs(st):
            a, b = st['pts'][i], st['pts'][(i + 1) % len(st['pts'])]
            q.append((c['map'], 'S\t%d_s%d\t%d\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f' % (pid, i, c['map'], a[0], a[1], a[2], b[0], b[1], b[2])))
    res = K.navcheck(q)
    for pid, st in active.items():
        c = todo[pid]; pts = st['pts']; changed = False
        # 1. points: snap onto the surface, drop what has none near
        keep = []
        for i, p in enumerate(pts):
            r = res.get('%d_p%d' % (pid, i))
            if free(c) or wetp(c, p) or not r or r[0] == '-1': keep.append(p); continue
            if r[0] == '0':
                changed = True; st['snapped'] = True; continue
            dxy, dz = float(r[1]), float(r[2])
            if dxy > 3 or dz < -4 or dz > 6:
                changed = True; st['snapped'] = True
                if dxy <= 10: keep.append([float(r[4]), float(r[5]), float(r[6])] + p[3:6])
                continue
            if len(p) > 6:   # inserted point: take the surface height
                p = [p[0], p[1], float(r[6])] + p[3:6]
            keep.append(p)
        if changed:
            st['pts'] = keep
            if len(keep) < 2: st['final'] = 'too few points'
            continue
        # 2. legs: route blocked or long ones along the navmesh; drop a point whose leg cannot be routed
        out = []; drop = None
        for i in range(len(pts)):
            out.append(pts[i])
            if i not in legs(st): continue
            a, b = pts[i], pts[(i + 1) % len(pts)]
            d = K.dist(a, b)
            s = res.get('%d_s%d' % (pid, i))
            if free(c) or wetp(c, a) or wetp(c, b):
                lim = 150 if free(c) else 40
                if d > lim:
                    n = int(d // lim)
                    out += [[a[0] + (b[0] - a[0]) * k / (n + 1), a[1] + (b[1] - a[1]) * k / (n + 1), a[2] + (b[2] - a[2]) * k / (n + 1), 0, 0, a[5]] for k in range(1, n + 1)]
                    changed = True
                continue
            blocked = not s or s[0] != '1' or int(s[3]) or float(s[1]) > 2 * float(s[2]) + 10
            if not blocked and d <= 40: continue
            if s and s[0] == '1' and not int(s[3]) and float(s[1]) <= 3 * d + 20:
                corners = [tuple(map(float, x.split(','))) for x in s[4].split('|')] if len(s) > 4 and s[4] else []
                prev = a
                for cp in corners[1:] if corners else [tuple(b[:3])]:
                    seg = K.dist(prev, cp); n = int(seg // 40)
                    out += [[prev[0] + (cp[0] - prev[0]) * k / (n + 1), prev[1] + (cp[1] - prev[1]) * k / (n + 1), prev[2] + (cp[2] - prev[2]) * k / (n + 1), 0, 0, a[5], 1] for k in range(1, n + 1)]
                    if K.dist(cp, b) > 0.5: out.append([cp[0], cp[1], cp[2], 0, 0, a[5], 1])
                    prev = cp
                if blocked: st['routed'] = True
                changed = True
            elif st.get('closing') and i == len(pts) - 1:
                st['mode'] = 'back'; st['closing'] = False; drop = -1; break   # no way back along the ground: walk back
            else:
                drop = (i + 1) % len(pts)
                if drop == 0: drop = i     # never drop the first point; drop the last instead
                break
        if drop == -1:
            continue
        if drop is not None:
            st['pts'] = pts[:drop] + pts[drop + 1:]; st['dropped'] = st.get('dropped', 0) + 1
            if len(st['pts']) < 2: st['final'] = 'too few points'
            continue
        if changed:
            st['pts'] = out; continue
        # 3. clean: decide how the path ends
        if st['mode'] == 'open':
            st['mode'] = 'loopcheck' if K.dist(pts[0], pts[-1]) <= 120 else 'back'
            if st['mode'] == 'loopcheck': st['mode'] = 'loop'; st['closing'] = True; continue
        st['final'] = 'ok'

cand = {}
for pid, st in state.items():
    c = todo[pid]
    if st.get('final') == 'too few points':
        cand[pid] = ('stand', 'no walkable route left in its path: ' + ('wanders' if c['type'] in (1, 8) else 'stands'))
        rejected['too few points -> stands'] += 1; continue
    if st.get('final') != 'ok':
        rejected[st.get('final') or 'did not settle'] += 1; continue
    pts = [p[:6] for p in st['pts']]
    notes = []
    if st.get('snapped'): notes.append('moved points onto the walkable surface')
    if st.get('dropped'): notes.append('dropped %d unreachable point(s)' % st['dropped'])
    if st.get('routed'): notes.append('routed blocked legs along the navmesh')
    if len(pts) < 3 and not (len(pts) == 2):
        rejected['too few points'] += 1; continue
    mode = st['mode']
    turn = None
    if mode in ('open', 'back'):
        turn = len(pts) - 1
        back = [list(p) for p in pts[-2:0:-1]]
        for p in back: p[3] = 0; p[4] = 0
        closing = K.dist(pts[0], pts[-1])
        pts += back
        notes.append('walks back the way it came instead of cutting %.0f yd straight back' % closing)
        mode = 'turn'
    elif mode == 'loop' and st.get('closing'):
        notes.append('closes the loop along the navmesh')
    if mode == 'turn':
        if turn is None:
            turn = 1 if len(pts) == 2 else (is_reversing([p[:3] for p in pts]) or (len(pts) // 2))
        for t, frm in ((turn, turn - 1), (0, 1)):
            if pts[t][4] == 0:
                pts[t][4] = H(c['guid'] + t, 3, 8) * 1000
                pts[t][3] = heading(pts[frm], pts[t])
        notes.append('pauses %d s / %d s at the turning points' % (pts[turn][4] // 1000, pts[0][4] // 1000))
        if len(pts) == 2 and K.dist(pts[0], pts[1]) < 3:
            cand[pid] = ('stand', 'points %.1f yd apart: stands instead of shuffling' % K.dist(pts[0], pts[1])); continue
    if SHORT in audit.get(c['guid'], set()) and all(p[4] == 0 for p in pts):
        for t in (0, len(pts) // 2):
            pts[t][4] = H(c['guid'] + t, 3, 7) * 1000
        notes.append('pauses on a short loop')
    if not notes: continue
    cand[pid] = ('path', pts, notes)

q = []
for pid, v in cand.items():
    if v[0] == 'path': q += K.path_queries('v%d' % pid, todo[pid]['map'], [p[:3] for p in v[1]])
resv = K.navcheck(q)
for pid, v in cand.items():
    c = todo[pid]
    users = [u for u in path_users[pid] if u['mt'] == 2]
    if v[0] == 'stand':
        for u in users:
            fix(u, 'stand', 'generated', note=v[1], wander=3.0 if u['type'] in (1, 8) else 0.0)
            done.add(u['guid'])
        continue
    newp = v[1]
    bad = K.path_problems('v%d' % pid, c, [p[:3] for p in newp], resv, spawn_reach=1e9)
    bad = [b for b in bad if b != 'too few points' or len(newp) < 2]
    if bad:
        rejected[bad[0]] += 1; continue
    fix(c, 'repath', 'generated', pid=pid, pts=[tuple(p) for p in newp], note='; '.join(v[2]), users=[u['guid'] for u in users])
    for u in users: done.add(u['guid'])
print('path repairs: %d paths, %d stand, rejected %s' % (sum(1 for f in FIX if f['kind'] == 'repath'),
      sum(1 for f in FIX if f['kind'] == 'stand'), dict(rejected)), file=sys.stderr)

# ---------- spawn-level fixes
for c in C:
    if c['guid'] in done or c['scripted'] or c['entry'] in veh: continue
    iss = audit.get(c['guid'], set())
    if c['mt'] == 2 and ('waypoint movement with no path' in iss or 'path id has no points' in iss or '1-point path' in iss):
        fix(c, 'stand', 'generated', note='no usable path: ' + ('wanders' if c['type'] in (1, 8) else 'stands'), wander=3.0 if c['type'] in (1, 8) else 0.0)
        done.add(c['guid'])
    elif c['mt'] == 2 and 'path far from spawn' in iss and c['gpath'] and len(path_users[c['path']]) == 1:
        pts = wp[c['path']]
        p = min(pts, key=lambda p: math.hypot(p[1] - c['x'], p[2] - c['y']))
        fix(c, 'move', 'generated', x=p[1], y=p[2], z=p[3], note='spawn moved %.0f yd onto its own path (point %d)' % (math.hypot(p[1] - c['x'], p[2] - c['y']), p[0]))
        done.add(c['guid'])
    elif c['mt'] == 2 and 'path far from spawn' in iss and not c['gpath']:
        fix(c, 'stand', 'generated', note='the creature template\'s path is %s; this spawn wanders/stands instead' % 'far from it',
            wander=3.0 if c['type'] in (1, 8) else 0.0, override_template_path=True)
        done.add(c['guid'])
    elif 'formation follower has its own path' in iss and byg.get(K.FORMATION.get(c['guid']), {}).get('mt') == 2:
        fix(c, 'follower', 'generated', note='follows its formation leader instead of walking its own path')
        done.add(c['guid'])
    elif c['mt'] != 2 and c['gpath'] and c['gpath'] in wp and ('path set but not used' in iss) and not c['npcflag'] and not c['posed']:
        fix(c, 'enable', 'generated', note='uses the path already set for it', pid=c['gpath'])
        done.add(c['guid'])

# ---------- wander radii (critters, idle animals, broken radii)
W = []
for c in C:
    if c['guid'] in done or c['scripted'] or c['entry'] in veh or c['guid'] in K.FOLLOWERS or c['trigger']: continue
    if c['npcflag'] or c['posed'] or c['mt'] == 2: continue
    iss = audit.get(c['guid'], set())
    want = None; src = 'generated'; why = ''
    if c['guid'] in src_wander:
        src, want = src_wander[c['guid']]; why = 'wanders as in %s' % src
    elif 'critter standing still' in iss:
        want = 5.0; why = 'critter wanders'
    elif 'animal standing still' in iss:
        if c['guid'] in src_still: continue   # LoA / TrinityCore keep it standing here
        want = 3.0; why = 'animal wanders a little'
    elif 'random movement with wander distance 0 (stands still)' in iss:
        want = 3.0 if c['type'] in (1, 8) else None; why = 'wander distance was 0'
        if want is None:
            fix(c, 'stand', 'generated', note='random movement with no radius: stands', wander=0.0); continue
    elif 'tiny wander radius (twitching)' in iss:
        want = 3.0; why = 'wander radius %.1f yd was too small' % c['wander']
    elif 'wander radius very large (leaves its area)' in iss:
        want = 15.0; why = 'wander radius %.0f yd was too large' % c['wander']
    elif 'wander area includes a big drop (can walk off a ledge)' in iss:
        want = c['wander'] * 0.6; why = 'wander radius %.0f yd reached a drop' % c['wander']
    if want is None: continue
    W.append((c, want, src, why))
# check each radius (and smaller ones) against drops on the navmesh
q = []
for c, want, src, why in W:
    if c['flyer'] or K.wet(c['map'], c['x'], c['y'], c['z']): continue
    q.append((c['map'], 'P\tc%d\t%d\t%.2f\t%.2f\t%.2f' % (c['guid'], c['map'], c['x'], c['y'], c['z'])))
    for r in (want, want * 0.6, want * 0.36):
        for k in range(8):
            a = k * math.pi / 4
            q.append((c['map'], 'P\tr%d_%.1f_%d\t%d\t%.2f\t%.2f\t%.2f' % (c['guid'], r, k, c['map'], c['x'] + r * math.cos(a), c['y'] + r * math.sin(a), c['z'])))
res = K.navcheck(q)
wn = collections.Counter()
for c, want, src, why in W:
    chosen = want
    if not (c['flyer'] or K.wet(c['map'], c['x'], c['y'], c['z'])):
        cs = res.get('c%d' % c['guid'])
        if not cs or cs[0] != '1' or float(cs[1]) > 3: wn['spawn off navmesh'] += 1; continue
        chosen = None
        for r in (want, want * 0.6, want * 0.36):
            if r < 2: break
            drops = offn = 0
            for k in range(8):
                p = res.get('r%d_%.1f_%d' % (c['guid'], r, k))
                if not p or p[0] != '1' or float(p[1]) > 3: offn += 1
                elif float(p[2]) > 5: drops += 1   # surface more than 5 yd below the spawn
            if drops == 0 and offn <= 2: chosen = r; break
        if chosen is None:
            # already wandering: keep it moving on a small radius (the core refuses targets steeper than 45 degrees)
            if c['mt'] == 1 and c['wander'] > 2:
                fix(c, 'wander', 'generated', wander=2.0, note=why + ' (radius cut to 2 yd: drop or wall nearby)')
                wn['cut to 2 yd'] += 1
            else:
                wn['no safe radius: left as is'] += 1
            continue
    fix(c, 'wander', src, wander=round(chosen, 1), note=why + ('' if chosen == want else ' (radius cut to %.1f yd: drop or wall nearby)' % chosen))
    wn[src] += 1
print('wander: %s' % dict(wn), file=sys.stderr)

# ---------- formations: patrollers spawned together on the same route
pat = [c for c in C if c['mt'] == 2 and c['path'] in wp and not c['scripted'] and c['guid'] not in K.FORMATION and c['guid'] not in done
       and c['gpath']]
grid = collections.defaultdict(list)
for c in pat: grid[(c['map'], int(c['x'] // 10), int(c['y'] // 10))].append(c)
def similar(a, b):
    pa = [p[1:4] for p in wp[a['path']]]; pb = [p[1:4] for p in wp[b['path']]]
    if a['path'] == b['path']: return True
    hits = sum(1 for p in pb if min(K.dist(p, o) for o in pa) < 8)
    return hits >= 0.8 * len(pb) and abs(len(pa) - len(pb)) <= max(2, len(pa) // 3)
seen = set(); groups = []
for c in sorted(pat, key=lambda c: c['guid']):
    if c['guid'] in seen: continue
    grp = [c]
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            for o in grid[(c['map'], int(c['x'] // 10) + dx, int(c['y'] // 10) + dy)]:
                if o['guid'] <= c['guid'] or o['guid'] in seen or o['entry'] in veh: continue
                if math.hypot(o['x'] - c['x'], o['y'] - c['y']) <= 6 and abs(o['z'] - c['z']) < 4 and similar(c, o):
                    grp.append(o)
    if len(grp) > 1:
        for g in grp: seen.add(g['guid'])
        groups.append(grp)
for grp in groups:
    lead = grp[0]
    pts = wp[lead['path']]
    p0 = min(pts, key=lambda p: math.hypot(p[1] - lead['x'], p[2] - lead['y']))
    nxt = pts[(pts.index(p0) + 1) % len(pts)]
    travel = math.atan2(nxt[2] - p0[2], nxt[1] - p0[1])
    back = travel + math.pi   # core measures follow angles from the leader's backward direction
    mem = []
    for m in grp[1:]:
        d = math.hypot(m['x'] - lead['x'], m['y'] - lead['y'])
        ang = math.degrees(math.atan2(m['y'] - lead['y'], m['x'] - lead['x']) - back) % 360
        mem.append((m['guid'], round(max(d, 2.0), 1), round(ang, 0)))
    fix(lead, 'formation', 'generated', members=mem, note='%d patrollers that spawn together on the same route walk as a group' % len(grp))
print('formations: %d groups, %d followers' % (len(groups), sum(len(g) - 1 for g in groups)), file=sys.stderr)

with open('fixes.tsv', 'w') as fh:
    for f in FIX:
        c = byg[f['guid']]
        zid, zname = K.zone_of(c['map'], c['x'], c['y'])
        fh.write('%d\t%d\t%s\t%s\n' % (f['guid'], zid, zname, json.dumps(f)))
cnt = collections.Counter((f['kind'], 'source' if f['source'] != 'generated' else 'generated') for f in FIX)
print(dict(cnt), file=sys.stderr)
