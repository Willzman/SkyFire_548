#!/usr/bin/env python3
"""Flying paths, second pass (after flyfix.py): buildings, WMOs and big doodads, from the vmaps.

losck (tools/pathaudit/losck.cpp, linked against the core's collision library) answers line-of-sight
and surface-height queries on the vmaps. For every flying path no script drives, each leg (point
to point, the way back to point 0 included, both ends 2 yd up) must have a clear line through the
vmaps and, outdoors, stay above the terrain. Blocked legs get points every ~20 yd lifted 6 yd over
the highest surface near them (vmap surface under the line, terrain outdoors), checked again, up to
6 rounds; a path that still can't clear is left as it is and listed.
Output: flyvmap.tsv (fixes, for mksql.py) and flyvmap-left.csv.
Usage: flyvmap.py [db] [audit csv]"""
import sys, os, math, json, csv, subprocess, collections
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
src = open(os.path.join(HERE, 'flyfix.py')).read()
exec(compile(src[:src.index('FIX = []')], 'flyfix.py', 'exec'))   # loaders, terrain(), paths, is_indoor()

VM = K.DATA + '/vmaps'
def losck(lines):
    pr = subprocess.run([os.path.join(HERE, 'losck'), VM], input='\n'.join(lines) + '\n', capture_output=True, text=True)
    return {l.split('\t')[1]: l.split('\t')[2] for l in pr.stdout.splitlines() if l.count('\t') >= 2}

UP, SEG, LIFT2 = 2.0, 20.0, 6.0

def legs_q(pid, m, pts, ind):
    n = len(pts); q = []
    for i in range(n):
        a, b = pts[i], pts[(i + 1) % n]
        q.append('L\t%s_%d\t%d\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f' % (pid, i, m, a[0], a[1], a[2] + UP, b[0], b[1], b[2] + UP))
    return q

def terrain_clip(m, a, b, ind):
    if ind: return False
    for s in samples(a, b)[1:-1]:
        if K.wet(m, s[0], s[1], s[2]): continue
        t = terrain(m, s[0], s[1])
        if t is not None and s[2] < t - 1.0: return True
    return False

def blocked(res, pid, m, pts, ind):
    n = len(pts)
    return [i for i in range(n) if res.get('%s_%d' % (pid, i)) == '0' or terrain_clip(m, pts[i], pts[(i + 1) % n], ind)]

def mids2(a, b):
    d = math.dist(a[:2], b[:2]); n = max(2, int(math.ceil(d / SEG)))
    return [(a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n, a[2] + (b[2] - a[2]) * i / n) for i in range(1, n)]

OFF2 = ((0, 0), (6, 0), (-6, 0), (0, 6), (0, -6))
ST = {pid: dict(pts=[P(p) for p in wp[pid]], notes=[], state=None) for pid in paths}
for pid, st in ST.items():
    st['orig'] = [p[:] for p in st['pts']]; st['indoor'] = is_indoor(paths[pid][0]['map'], st['pts'])
for rnd in range(7):
    act = [pid for pid, st in ST.items() if st['state'] is None]
    print('round', rnd, len(act), flush=True)
    res = losck([l for pid in act for l in legs_q(pid, paths[pid][0]['map'], ST[pid]['pts'], ST[pid]['indoor'])])
    work = {}
    for pid in act:
        st = ST[pid]; m = paths[pid][0]['map']
        bl = blocked(res, pid, m, st['pts'], st['indoor'])
        if not bl: st['state'] = 'ok'; continue
        if rnd == 6: st['state'] = 'fail'; continue
        work[pid] = bl
    # heights for the lift points: vmap surface under a point 60 yd over the line
    hq = []
    for pid, bl in work.items():
        st = ST[pid]; m = paths[pid][0]['map']; pts = st['pts']; n = len(pts)
        for i in bl:
            for j, (x, y, z) in enumerate(mids2(pts[i], pts[(i + 1) % n])):
                for k, (ox, oy) in enumerate(OFF2):
                    hq.append('H\t%s_%d_%d_%d\t%d\t%.2f\t%.2f\t%.2f' % (pid, i, j, k, m, x + ox, y + oy, z + 60))
    H = losck(hq)
    for pid, bl in work.items():
        st = ST[pid]; m = paths[pid][0]['map']; pts = st['pts']; n = len(pts); new = []
        for i in range(n):
            new.append(pts[i])
            if i not in bl: continue
            for j, (x, y, z) in enumerate(mids2(pts[i], pts[(i + 1) % n])):
                g = []
                for k, (ox, oy) in enumerate(OFF2):
                    h = float(H.get('%s_%d_%d_%d' % (pid, i, j, k), '-200000'))
                    if h > -100000: g.append(h)
                    if not st['indoor']:
                        t = terrain(m, x + ox, y + oy)
                        if t is not None: g.append(t)
                if g: z = max(z, max(g) + LIFT2)
                new.append([x, y, z, 0.0, 0, pts[(i + 1) % n][5]])
        st['pts'] = new
        st['notes'].append('%d leg(s) through a building, rock or the ground lifted' % len(bl))

FIX = []; stats = collections.Counter()
w = csv.writer(open('flyvmap-left.csv', 'w', newline=''))
w.writerow(['zone', 'guid', 'entry', 'name', 'map', 'x', 'y', 'z', 'path_id', 'why'])
for pid, movers in sorted(paths.items()):
    c = movers[0]; st = ST[pid]
    zid, zn = K.zone_of(c['map'], c['x'], c['y'])
    if st['state'] == 'fail':
        stats['still blocked after 6 rounds: left as is'] += 1
        w.writerow([zn, c['guid'], c['entry'], c['name'], c['map'], '%.1f' % c['x'], '%.1f' % c['y'], '%.1f' % c['z'], pid,
                    'legs still blocked by buildings or the ground after lifting 6 times'])
        continue
    if st['pts'] == st['orig']: stats['clear'] += 1; continue
    if len(st['pts']) > 250: stats['too many points: left as is'] += 1; continue
    FIX.append((c['guid'], zid, zn, dict(guid=c['guid'], kind='repath', source='generated', pid=pid, pts=[tuple(p) for p in st['pts']],
                note='flying path: ' + '; '.join(dict.fromkeys(st['notes'])) + ' (vmaps)', users=[u['guid'] for u in movers])))
    stats['paths changed'] += 1
with open('flyvmap.tsv', 'w') as fh:
    for g, zid, zn, f in FIX: fh.write('%d\t%d\t%s\t%s\n' % (g, zid, zn, json.dumps(f)))
print(dict(stats))
