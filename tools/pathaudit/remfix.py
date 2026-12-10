#!/usr/bin/env python3
"""Gap list item 5: the high ground-path rows pathfix.py left (remaining.csv: points off the navmesh, points
underground, paths that walk straight back to point 0). pathfix only took a repair that passed every check, so a
path with any other fault (a jump, a blocked leg) kept its worst problem too. Here a repair is taken when it fixes
the flagged problem and adds none the path did not already have:
  - off-navmesh / underground points move to the nearest walkable point within 10 yd, or are dropped;
  - a path that ends far from its start walks back the way it came, pausing at both ends.
Paths with waypoint scripts or used by scripted creatures are left alone. Output: remfix.tsv (mksql.py format)."""
import csv, collections, hashlib, json, sys, common as K
from audit_rev import reversing as audit_rev
RETRY = len(sys.argv) > 1 and sys.argv[1] == "retry"
ROUTE = "route" in sys.argv
SNAPOFF = set(int(v) for v in open("remfix_snapoff.txt").read().split()) if RETRY else set()
C = K.load_creatures("world_dev"); byg = {c["guid"]: c for c in C}
wp = K.load_paths("world_dev")
users = collections.defaultdict(list)
for c in C:
    if c["path"]: users[c["path"]].append(c)
def H(g, lo, hi): return lo + int(hashlib.md5(str(g).encode()).hexdigest()[:8], 16) % (hi - lo + 1)
def heading(a, b):
    import math; return math.atan2(b[1] - a[1], b[0] - a[0]) % (2 * math.pi)
todo = {}; zid = {}
for x in csv.DictReader(open("remaining.csv")):
    if x["severity"] != "high": continue
    kind = "back" if x["issue"].startswith("path does not") else "snap" if x["issue"].startswith(("points off", "points underground")) else None
    if not kind: continue
    c = byg.get(int(x["guid"]))
    if not c or c["mt"] != 2 or not c["path"] or c["path"] not in wp or c["scripted"] or c["flyer"] or c["guid"] in K.FOLLOWERS: continue   # flyers: natfix.py loops them instead
    if any(p[7] for p in wp[c["path"]]) or any(u["scripted"] for u in users[c["path"]]): continue
    todo.setdefault(c["path"], [c, set()])[1].add(kind); zid[c["guid"]] = int(x["zone_id"] or 0)
orig = {pid: [[p[1], p[2], p[3], p[6], p[4], p[5]] for p in wp[pid]] for pid in todo}
res = K.navcheck([q for pid, (c, k) in todo.items() for q in K.path_queries("o%d" % pid, c["map"], [p[:3] for p in orig[pid]])])
new = {}
for pid, (c, kinds) in todo.items():
    pts = [list(p) for p in orig[pid]]; notes = []
    if RETRY and pid not in SNAPOFF: continue
    if "snap" in kinds and not c["flyer"] and pid not in SNAPOFF:
        keep = []; moved = dropped = 0
        for i, p in enumerate(pts):
            r = res.get("o%d_p%d" % (pid, i))
            if K.wet(c["map"], p[0], p[1], p[2]) or not r or r[0] == "-1": keep.append(p); continue
            if r[0] == "0": dropped += 1; continue
            dxy, dz = float(r[1]), float(r[2])
            if dxy > 3 or dz < -4 or dz > 6:
                if dxy <= 10: keep.append([float(r[4]), float(r[5]), float(r[6])] + p[3:]); moved += 1
                else: dropped += 1
                continue
            keep.append(p)
        pts = keep
        if moved: notes.append("moved %d point(s) onto the walkable surface" % moved)
        if dropped: notes.append("dropped %d point(s) with no ground near" % dropped)
    if "back" in kinds and len(pts) >= 3 and audit_rev(pts) is None:   # already out-and-back: leave it
        closing = K.dist(pts[0], pts[-1]); turn = len(pts) - 1
        back = [list(p) for p in pts[-2:0:-1]]
        for p in back: p[3] = 0; p[4] = 0
        pts += back
        for t, frm in ((turn, turn - 1), (0, 1)):
            if pts[t][4] == 0: pts[t][4] = H(c["guid"] + t, 3, 8) * 1000; pts[t][3] = heading(pts[frm], pts[t])
        notes.append("walks back the way it came instead of cutting %.0f yd straight back" % closing)
    if notes and len(pts) >= 2: new[pid] = (pts, notes)
def route(pid, pts, c):
    q = []
    n = len(pts)
    for i in range(n):
        a, b = pts[i], pts[(i + 1) % n]
        q.append((c["map"], "S\t%d_s%d\t%d\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f" % (pid, i, c["map"], a[0], a[1], a[2], b[0], b[1], b[2])))
    rs = K.navcheck(q); out = []; routed = 0
    for i in range(n):
        a, b = pts[i], pts[(i + 1) % n]; out.append(a)
        if K.wet(c["map"], a[0], a[1], a[2]) or K.wet(c["map"], b[0], b[1], b[2]): continue
        sres = rs.get("%d_s%d" % (pid, i)); d = K.dist(a, b)
        blocked = not sres or sres[0] != "1" or int(sres[3]) or float(sres[1]) > 2 * float(sres[2]) + 10
        if not blocked: continue
        if sres and sres[0] == "1" and not int(sres[3]) and float(sres[1]) <= 3 * d + 20 and len(sres) > 4 and sres[4]:
            corners = [tuple(map(float, x.split(","))) for x in sres[4].split("|")][1:-1]
            out += [[x, y, z, 0, 0, a[5]] for x, y, z in corners]; routed += 1
    return out, routed
if ROUTE:
    for pid in list(new):
        pts, notes = new[pid]
        rp, nr = route(pid, pts, todo[pid][0])
        if nr: new[pid] = (rp, notes + ["routed %d blocked leg(s) along the navmesh" % nr])
res2 = K.navcheck([q for pid, (pts, n) in new.items() for q in K.path_queries("n%d" % pid, todo[pid][0]["map"], [p[:3] for p in pts])])
retry = []; out = open("remfix3.tsv" if ROUTE else "remfix2.tsv" if RETRY else "remfix.tsv", "w"); stat = collections.Counter()
for pid, (pts, notes) in new.items():
    c, kinds = todo[pid]
    ob = set(K.path_problems("o%d" % pid, c, [p[:3] for p in orig[pid]], res, spawn_reach=1e9))
    nb = set(K.path_problems("n%d" % pid, c, [p[:3] for p in pts], res2, spawn_reach=1e9)) - {"too few points"}
    if not nb <= ob:
        stat["adds %s" % ",".join(sorted(nb - ob))] += 1
        if "back" in kinds and "snap" in kinds: retry.append(pid)
        continue
    if "snap" in kinds and (nb & {"off navmesh", "underground"}) and nb == ob and "back" not in kinds: stat["snap did not clear it"] += 1; continue
    stat["fixed " + "+".join(sorted(kinds))] += 1
    f = dict(guid=c["guid"], kind="repath", source="generated", pid=pid, pts=[tuple(p) for p in pts], note="; ".join(notes), users=[u["guid"] for u in users[pid] if u["mt"] == 2])
    out.write("%d\t%d\t%s\t%s\n" % (c["guid"], zid[c["guid"]], K.map_name.get(c["map"], str(c["map"])), json.dumps(f)))
print(len(todo), "paths;", dict(stat))
if not RETRY and not ROUTE: open("remfix_snapoff.txt", "w").write(" ".join(map(str, retry)))
