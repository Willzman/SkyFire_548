#!/usr/bin/env python3
"""Generate patrols for friendly guard posts that have none (Pandaria: 26 of 40,535 spawns patrol, and LoA
has only 35 there, so no source exists). Per camp (same-faction guards within 60 yd), about one guard in
four walks a loop from its post past the camp's other NPCs of its faction (15-50 yd away, spread around
it), stopping 3 yd short of each with a pause facing them, routed along the navmesh, then returns to its
post and faces the way it stood. Every point and leg must pass common.path_problems.
Writes patrols.tsv (same format as fixes.tsv)."""
import sys, os, math, re, json, collections, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as K
MAPS = {870}
GUARD = re.compile(r'Guard|Sentinel|Warden|Watch|Protector|Defender|Sentry|Scout|Soldier|Grunt|Marine|Footman|Peacekeeper|Lookout|Patrol|Vanguard|Militia', re.I)
NOT = re.compile(r'Injured|Wounded|Dead|Fallen|Exhausted|Despondent|Fear-Stricken|Captive|Prisoner|Corpse|Sha-Touched|Furious|Shipwrecked', re.I)

C = K.load_creatures('world_dev')
done = set()
for fn in ('fixes.tsv',):
    for l in open(fn):
        f = json.loads(l.split('\t', 3)[3]); done.add(f['guid'])
        for m in f.get('members', []): done.add(m[0])
# "civilized" factions: ones a quest giver, vendor or trainer uses on these maps
civil = set(c['faction'] for c in C if c['map'] in MAPS and c['npcflag'] & (0x2 | 0x80 | 0x10 | 0x1))
def H(g, lo, hi): return lo + int(hashlib.md5(str(g).encode()).hexdigest()[:8], 16) % (hi - lo + 1)

guards = [c for c in C if c['map'] in MAPS and c['type'] == 7 and c['mt'] == 0 and not c['npcflag'] and not c['posed']
          and not c['scripted'] and not c['trigger'] and c['guid'] not in K.FORMATION and c['guid'] not in done
          and c['faction'] in civil and c['rank'] == 0 and GUARD.search(c['name']) and not NOT.search(c['name']) and not c['flyer']
          and c['phase'] == 0]
same = collections.defaultdict(list)
for c in C:
    if c['map'] in MAPS and not c['trigger'] and c['type'] == 7: same[(c['map'], c['faction'])].append(c)
patrolling = set((c['map'], c['faction'], int(c['x'] // 60), int(c['y'] // 60)) for c in C if c['mt'] == 2)
# camps: guards of one faction chained within 60 yd
seen = set(); camps = []
for g in guards:
    if g['guid'] in seen: continue
    camp = [g]; seen.add(g['guid']); i = 0
    while i < len(camp):
        a = camp[i]; i += 1
        for o in guards:
            if o['guid'] not in seen and o['faction'] == a['faction'] and math.hypot(o['x'] - a['x'], o['y'] - a['y']) < 60 and abs(o['z'] - a['z']) < 15:
                seen.add(o['guid']); camp.append(o)
    camps.append(camp)
plans = []
for camp in camps:
    if len(camp) < 3: continue
    want = max(1, len(camp) // 4)
    for g in sorted(camp, key=lambda c: H(c['guid'], 0, 10 ** 6))[:want * 2]:   # spares if some fail the checks
        if (g['map'], g['faction'], int(g['x'] // 60), int(g['y'] // 60)) in patrolling: break
        near = [o for o in same[(g['map'], g['faction'])] if o is not g and 15 <= math.hypot(o['x'] - g['x'], o['y'] - g['y']) <= 50 and abs(o['z'] - g['z']) < 8]
        if len(near) < 2: continue
        # spread the stops around the guard: one per 90-degree sector, nearest first
        sect = {}
        for o in sorted(near, key=lambda o: math.hypot(o['x'] - g['x'], o['y'] - g['y'])):
            s = int((math.degrees(math.atan2(o['y'] - g['y'], o['x'] - g['x'])) % 360) // 90)
            sect.setdefault(s, o)
        stops = [sect[s] for s in sorted(sect)][:4]
        if len(stops) < 2: continue
        pts = [[g['x'], g['y'], g['z'], g['o'], H(g['guid'], 6, 10) * 1000, 0]]
        for o in stops:
            d = math.hypot(o['x'] - g['x'], o['y'] - g['y'])
            x = o['x'] + (g['x'] - o['x']) * 3 / d; y = o['y'] + (g['y'] - o['y']) * 3 / d
            pts.append([x, y, o['z'], math.atan2(o['y'] - y, o['x'] - x) % (2 * math.pi), H(o['guid'] + g['guid'], 4, 8) * 1000, 0])
        plans.append((g, pts, len(camp), [s['name'] for s in stops]))
print('camps %d (3+ guards: %d), plans %d' % (len(camps), sum(1 for c in camps if len(c) >= 3), len(plans)), file=sys.stderr)

# snap stops, route legs
q = []
for i, (g, pts, n, names) in enumerate(plans):
    q += K.path_queries('g%d' % i, g['map'], [p[:3] for p in pts])
res = K.navcheck(q)
cand = []
for i, (g, pts, n, names) in enumerate(plans):
    ok = True; out = []
    for j, p in enumerate(pts):
        r = res.get('g%d_p%d' % (i, j))
        if not r or r[0] != '1' or float(r[1]) > 3 or abs(float(r[2])) > 4: ok = False; break
        p[2] = float(r[6]) if j else p[2]
    if not ok: continue
    for j in range(len(pts)):
        out.append(pts[j])
        s = res.get('g%d_s%d' % (i, j))
        if not s or s[0] != '1' or int(s[3]): ok = False; break
        if float(s[1]) > 1.6 * float(s[2]) + 10 or float(s[1]) > 70: ok = False; break
        corners = [tuple(map(float, x.split(','))) for x in s[4].split('|')] if len(s) > 4 and s[4] else []
        for cp in corners[1:-1]:
            out.append([cp[0], cp[1], cp[2], 0, 0, 0])
    if ok: cand.append((g, out, n, names))
q = []
for i, (g, pts, n, names) in enumerate(cand):
    q += K.path_queries('v%d' % i, g['map'], [p[:3] for p in pts])
res = K.navcheck(q)
used = set(); out = []
for i, (g, pts, n, names) in enumerate(cand):
    if K.path_problems('v%d' % i, g, [p[:3] for p in pts], res):
        continue
    key = (g['map'], g['faction'], int(g['x'] // 60), int(g['y'] // 60))
    if key in used: continue
    used.add(key)
    out.append((g, pts, n, names))
with open('patrols.tsv', 'w') as fh:
    for g, pts, n, names in out:
        zid, zname = K.zone_of(g['map'], g['x'], g['y'])
        f = dict(guid=g['guid'], kind='path', source='generated', why='patrol',
                 pts=[(p[0], p[1], p[2], p[3], int(p[4]), 0) for p in pts],
                 note='patrols its camp (%d guards, none walking): stops by %s, then back to its post' % (n, ', '.join(names)))
        fh.write('%d\t%d\t%s\t%s\n' % (g['guid'], zid, zname, json.dumps(f)))
print('patrols generated %d' % len(out), collections.Counter(K.zone_of(g['map'], g['x'], g['y'])[1] for g, *_ in out), file=sys.stderr)
