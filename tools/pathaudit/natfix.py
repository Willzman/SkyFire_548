#!/usr/bin/env python3
"""Natural movement in the open world (tools/pathaudit, step 6).

pathfix.py makes a path that can't close on the ground walk back the way it came, pausing at both
ends; and a short path becomes an out-and-back too. That is fine for a guard or a patrol, but not:
  - for flyers: a gryphon rider hovering, then flying its route backwards (Stormwind). A flyer
    loops instead: its route out, then straight back to the start, no pauses at the turning points.
    The way back is checked on the vmaps and the terrain (losck, as flyvmap.py) and lifted over
    what's in the way; if it can't be cleared, the flyer keeps its out-and-back without the pauses.
    A 2-point flyer route of 8+ yd becomes an oval around its two points.
  - for anything shuffling back and forth over less than 8 yd, or walking a loop less than 5 yd across:
    beasts and critters wander 3 yd, everything else stands (facing as before). A path with a stop of
    10 s or more is a routine at a work spot (forge, anvil) and stays.
Only open-world maps, only paths no script drives, never a formation leader or a path with waypoint
scripts. Output: natfix.tsv (fixes, for mksql.py).
Usage: natfix.py [db] [audit csv]"""
import sys, os, math, json, collections, subprocess
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
src = open(os.path.join(HERE, 'flyfix.py')).read()
exec(compile(src[:src.index('# ---------- candidates')], 'flyfix.py', 'exec'))   # terrain(), samples()
DB = sys.argv[1] if len(sys.argv) > 1 else 'world_dev'

OPEN = {0, 1, 530, 571, 646, 860, 870, 1064, 732, 654, 648, 638}
C = K.load_creatures(DB); wp = K.load_paths(DB)
users = collections.defaultdict(list)
for c in C:
    if c['path'] and c['mt'] == 2: users[c['path']].append(c)
LEADERS = {l for m, l in K.FORMATION.items() if m != l}

def turn(pts):
    """index of the far turning point when the path is an out-and-back, else None"""
    n = len(pts)
    if n == 2: return 1
    if n < 4: return None
    for off in (0, 1):
        ok = True
        for i in range(1, n // 2 + 1):
            j = (n - i - off) % n
            if j <= i: break
            if math.dist(pts[i][:3], pts[j][:3]) > 3: ok = False; break
        if ok: return (n - off) // 2
    return None

def samples(a, b):
    d = math.dist(a[:3], b[:3]); n = max(1, int(d / 4.0))
    return [(a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n, a[2] + (b[2] - a[2]) * i / n) for i in range(n + 1)]

def losck(lines):
    pr = subprocess.run([os.path.join(HERE, 'losck'), K.DATA + '/vmaps'], input='\n'.join(lines) + '\n', capture_output=True, text=True)
    return {l.split('\t')[1]: l.split('\t')[2] for l in pr.stdout.splitlines() if l.count('\t') >= 2}

def clear(m, a, b, ind, res, key):
    if res.get(key) == '0': return False
    if ind: return True
    for s in samples(a, b)[1:-1]:
        if K.wet(m, s[0], s[1], s[2]): continue
        t = terrain(m, s[0], s[1])
        if t is not None and s[2] < t - 1.0: return False
    return True

def P(p): return [float(p[1]), float(p[2]), float(p[3]), float(p[6]), int(p[4]), int(p[5])]

FIX = []; st = collections.Counter(); flyq = {}
for pid, us in sorted(users.items()):
    c = us[0]
    if c['map'] not in OPEN or pid not in wp: continue
    if any(u['scripted'] for u in us) or any(p[7] for p in wp[pid]) or any(u['guid'] in LEADERS for u in us): continue
    pts = [P(p) for p in wp[pid]]
    t = turn(pts)
    ext = max(math.dist(a[:3], b[:3]) for a in pts for b in pts) if len(pts) < 300 else 999
    if t is None and ext >= 5: continue
    if any(p[4] >= 10000 for p in pts) and ext < 8: continue   # long stops: a routine at a work spot, keep it
    zid, zn = K.zone_of(c['map'], c['x'], c['y'])
    if ext < (8 if t is not None else 5):
        for u in us:
            wander = 3.0 if (u['type'] in (1, 8) and not u['flyer']) else 0.0
            FIX.append((u['guid'], zid, zn, dict(guid=u['guid'], kind='stand', source='generated', wander=wander, override_template_path=not u['gpath'],
                        note='%s over %.0f yd: %s' % ('shuffled back and forth' if t is not None else 'walked a tiny loop', ext, 'wanders 3 yd' if wander else 'stands'))))
            st['short shuffle -> ' + ('wander' if wander else 'stand')] += 1
        continue
    if not all(u['flyer'] and not u['trigger'] for u in us): continue
    if len(pts) == 2:
        a, b = pts
        mx, my = (a[0] + b[0]) / 2, (a[1] + b[1]) / 2
        dx, dy = (b[0] - a[0]) / 2, (b[1] - a[1]) / 2
        z = max(a[2], b[2]); w = 0.45
        out = []
        for k in range(8):
            ang = 2 * math.pi * k / 8
            out.append([mx + dx * math.cos(ang) - dy * w * math.sin(ang), my + dy * math.cos(ang) + dx * w * math.sin(ang), z, 0.0, 0, a[5]])
        legs = list(range(len(out)))
        note = '2-point flight (back and forth %.0f yd) becomes an oval around its points' % ext
    else:
        out = [p[:] for p in pts[:t + 1]]
        out[0][4] = 0; out[-1][4] = 0
        legs = [len(out) - 1]   # only the new way back needs checking: the rest is the old route
        note = 'flew its route out and back with pauses: now loops, straight back to the start'
    flyq[pid] = (c, us, out, legs, note, zid, zn, pts, t)

# the new legs of the flyers, checked on the vmaps and the terrain, lifted once if blocked
def lq(items):
    q = []
    for pid, (c, us, out, legs, *_ ) in items:
        n = len(out)
        for i in legs:
            a, b = out[i], out[(i + 1) % n]
            q.append('L\t%d_%d\t%d\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f' % (pid, i, c['map'], a[0], a[1], a[2] + 2, b[0], b[1], b[2] + 2))
    return losck(q)
for rnd in range(3):
    res = lq(flyq.items())
    todo = {}
    for pid, (c, us, out, legs, note, zid, zn, pts, t) in flyq.items():
        if pid in todo or flyq[pid][4] is None: continue
        ind = any((lambda h: h is not None and h - p[2] > 10)(terrain(c['map'], p[0], p[1])) for p in out)
        bad = [i for i in legs if not clear(c['map'], out[i], out[(i + 1) % len(out)], ind, res, '%d_%d' % (pid, i))]
        if bad: todo[pid] = (bad, ind)
    if not todo: break
    if rnd == 2:
        for pid in todo: flyq[pid] = flyq[pid][:4] + (None,) + flyq[pid][5:]
        break
    hq = []
    for pid, (bad, ind) in todo.items():
        c, us, out = flyq[pid][:3]
        for i in bad:
            a, b = out[i], out[(i + 1) % len(out)]
            n = max(2, int(math.ceil(math.dist(a[:2], b[:2]) / 20)))
            for j in range(1, n):
                x, y = a[0] + (b[0] - a[0]) * j / n, a[1] + (b[1] - a[1]) * j / n
                hq.append('H\t%d_%d_%d\t%d\t%.2f\t%.2f\t%.2f' % (pid, i, j, c['map'], x, y, max(a[2], b[2]) + 60))
    H = losck(hq)
    for pid, (bad, ind) in todo.items():
        c, us, out, legs, note, zid, zn, pts, t = flyq[pid]
        new = []; newlegs = []
        for i in range(len(out)):
            new.append(out[i])
            if i in bad:
                a, b = out[i], out[(i + 1) % len(out)]
                n = max(2, int(math.ceil(math.dist(a[:2], b[:2]) / 20)))
                for j in range(1, n):
                    x, y, z = a[0] + (b[0] - a[0]) * j / n, a[1] + (b[1] - a[1]) * j / n, a[2] + (b[2] - a[2]) * j / n
                    g = [h for h in (float(H.get('%d_%d_%d' % (pid, i, j), '-200000')),) if h > -100000]
                    if not ind:
                        tt = terrain(c['map'], x, y)
                        if tt is not None: g.append(tt)
                    if g: z = max(z, max(g) + 6)
                    new.append([x, y, z, 0.0, 0, b[5]])
        # every leg from the first lifted point on is new: check them all next round
        first = min(bad)
        newlegs = list(range(first, len(new)))
        flyq[pid] = (c, us, new, newlegs, note + '; way back lifted over what was in it', zid, zn, pts, t)

for pid, (c, us, out, legs, note, zid, zn, pts, t) in flyq.items():
    if note is None:
        # can't clear a way back: keep the out-and-back, without the hovering at the turning points
        out = [p[:] for p in pts]
        for i in (0, t): out[i][4] = 0
        if out == pts: continue
        note = 'flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends'
        st['flyer: pauses dropped (way back blocked)'] += 1
    else:
        st['flyer: loops'] += 1
        new = []
        for i in range(len(out)):   # a long way back (checked clear) split into legs under 100 yd
            new.append(out[i]); a, b = out[i], out[(i + 1) % len(out)]
            k = int(math.ceil(math.dist(a[:3], b[:3]) / 100.0))
            if k > 1: new += [[a[0] + (b[0] - a[0]) * j / k, a[1] + (b[1] - a[1]) * j / k, a[2] + (b[2] - a[2]) * j / k, 0.0, 0, b[5]] for j in range(1, k)]
        out = new
    FIX.append((c['guid'], zid, zn, dict(guid=c['guid'], kind='repath', source='generated', pid=pid, pts=[tuple(p) for p in out],
                note=note, users=[u['guid'] for u in us])))

with open('natfix.tsv', 'w') as fh:
    for g, zid, zn, f in FIX: fh.write('%d\t%d\t%s\t%s\n' % (g, zid, zn, json.dumps(f)))
print(dict(st)); print('fixes', len(FIX))
