#!/usr/bin/env python3
"""Which closed, unscripted doors stand on the way to a boss?

For each instance map with a door flagged by script_audit.py ("closed door nothing opens"), routes on the
navmesh (which ignores game objects) from the instance entrance (areatrigger_teleport) to every boss spawn
(rank 3, or a creature with an instance_encounters credit) and from boss to boss. A door within 3 yd
(sideways) and 8 yd (height) of a route is reported as blocking that route; the others are decoration.

usage: doorpath.py <script-audit.csv> > door-routes.csv"""
import csv, math, sys
import common as K

DB = 'world_dev'
audit = [r for r in csv.DictReader(open(sys.argv[1], encoding='utf-8')) if r['category'] == 'door']
maps = sorted(set(int(r['map']) for r in audit))

doors = {}
for r in audit:
    for g, x, y, z in K.q(DB, "SELECT guid, position_x, position_y, position_z FROM gameobject WHERE id = %s AND map = %s" % (r['entry'], r['map'])):
        doors[int(g)] = (int(r['map']), int(r['entry']), r['name'], float(x), float(y), float(z))

entr = {}
for m, x, y, z in K.q(DB, "SELECT target_map, target_position_x, target_position_y, target_position_z FROM areatrigger_teleport WHERE target_map IN (%s)" % ','.join(map(str, maps))):
    entr.setdefault(int(m), []).append((float(x), float(y), float(z)))

bosses = {}
enc_ids = set(int(r[0]) for r in K.q(DB, "SELECT creditEntry FROM instance_encounters WHERE creditType = 0"))
for g, e, name, m, x, y, z, rank in K.q(DB, "SELECT c.guid, c.id, ct.name, c.map, c.position_x, c.position_y, c.position_z, ct.npc_rank FROM creature c JOIN creature_template ct ON ct.entry = c.id WHERE c.map IN (%s)" % ','.join(map(str, maps))):
    if rank == '3' or int(e) in enc_ids:
        bosses.setdefault(int(m), []).append((name, float(x), float(y), float(z)))

def seg_dist(p, a, b):
    ax, ay, bx, by = a[0], a[1], b[0], b[1]
    dx, dy = bx - ax, by - ay
    L = dx * dx + dy * dy
    t = 0 if L == 0 else max(0, min(1, ((p[0] - ax) * dx + (p[1] - ay) * dy) / L))
    cx, cy, cz = ax + t * dx, ay + t * dy, a[2] + t * (b[2] - a[2])
    return math.hypot(p[0] - cx, p[1] - cy), abs(p[2] - cz)

lines, routes = [], {}
for m in maps:
    starts = [('entrance', ) + e for e in entr.get(m, [])]
    ends = bosses.get(m, [])
    pts = starts + ends
    for i, a in enumerate(pts):
        for j, b in enumerate(ends):
            if a is b:
                continue
            key = 'r%d_%d_%d' % (m, i, j)
            routes[key] = (m, a[0], b[0])
            lines.append((m, 'S\t%s\t%d\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f' % (key, m, a[1], a[2], a[3], b[1], b[2], b[3])))
res = K.navcheck(lines)

hits = {}
for key, f in res.items():
    if key not in routes or not f or f[0] != '1' or len(f) < 5 or not f[4]:
        continue
    m, frm, to = routes[key]
    poly = [tuple(map(float, p.split(','))) for p in f[4].split('|')]
    for g, (dm, e, n, x, y, z) in doors.items():
        if dm != m:
            continue
        for a, b in zip(poly, poly[1:]):
            dxy, dz = seg_dist((x, y, z), a, b)
            if dxy <= 3 and dz <= 8:
                hits.setdefault(g, set()).add('%s -> %s' % (frm, to))
                break

w = csv.writer(sys.stdout)
w.writerow(['map', 'map_name', 'guid', 'entry', 'name', 'x', 'y', 'z', 'blocks', 'routes'])
for g, (m, e, n, x, y, z) in sorted(doors.items(), key=lambda t: (t[1][0], t[1][1])):
    rs = sorted(hits.get(g, ()))
    w.writerow([m, K.map_name.get(m, ''), g, e, n, '%.1f' % x, '%.1f' % y, '%.1f' % z, 'yes' if rs else 'no', '; '.join(rs[:6]) + (' ...' if len(rs) > 6 else '')])
print('maps %d doors %d routes %d blocking %d; maps without entrance: %s; without bosses: %s' % (
    len(maps), len(doors), len(routes), len(hits), [m for m in maps if m not in entr], [m for m in maps if m not in bosses]), file=sys.stderr)
