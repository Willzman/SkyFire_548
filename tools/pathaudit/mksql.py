#!/usr/bin/env python3
"""Write one SQL update per zone batch from fixes.tsv (pathfix.py).
Every statement is keyed by spawn guid or path id and safe to run twice.
Usage: mksql.py <outdir>   -> <outdir>/paths_<batch>.sql and batches.tsv (counts)"""
import sys, os, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as K

OUT = sys.argv[1] if len(sys.argv) > 1 else 'sql'
os.makedirs(OUT, exist_ok=True)
C = {c['guid']: c for c in K.load_creatures('world_dev')}
wp = K.load_paths('world_dev')
users = collections.defaultdict(set)
for c in C.values():
    if c['path']: users[c['path']].add(c['guid'])

PANDARIA_ZONES = {5785: 'jade-forest', 5805: 'valley-of-the-four-winds', 6134: 'krasarang-wilds', 5841: 'kun-lai-summit',
                  5842: 'townlong-steppes', 6138: 'dread-wastes', 5840: 'vale-and-veiled-stair', 6006: 'vale-and-veiled-stair',
                  6507: 'isle-of-thunder', 6757: 'timeless-isle', 5736: 'wandering-isle'}
def batch(c, zid):
    if K.PANDARIA(c['map']):
        if c['map'] in (870, 860, 1064):
            return PANDARIA_ZONES.get(zid, 'pandaria-other')
        return 'pandaria-instances'
    return {0: 'eastern-kingdoms', 1: 'kalimdor', 530: 'outland', 571: 'northrend'}.get(c['map'],
           'cataclysm-zones' if c['map'] in (646, 648, 654, 638, 730, 732) else 'instances-and-other-maps')

def sqlstr(s): return "'" + s.replace('\\', '\\\\').replace("'", "''") + "'"

taken = set(wp)
def new_pid(c):
    """guid*10 unless another creature's path already has that id"""
    base = c['guid'] * 10
    for p in range(base, base + 10):
        if p not in taken or users.get(p, set()) <= {c['guid']}:
            taken.add(p); return p
    raise SystemExit('no path id for %d' % c['guid'])

def pts_sql(pid, pts):
    vals = ',\n'.join('(%d,%d,%.3f,%.3f,%.3f,%.4f,%d,%d,0,100,0)' % (pid, i + 1, p[0], p[1], p[2], p[3] % 6.2832, p[4], p[5]) for i, p in enumerate(pts))
    return ('DELETE FROM `waypoint_data` WHERE `id`=%d;\n' % pid +
            'INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES\n' + vals + ';\n')

def addon_path(c, pid):
    """set the spawn's path in creature_addon; a new row copies the template addon, which it overrides"""
    return ('INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT %d,%d,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=%d ON DUPLICATE KEY UPDATE `path_id`=%d;\n'
            % (c['guid'], pid, c['entry'], pid))

def drop_old(c, keep=None):
    """delete the spawn's own old path when nobody else uses it"""
    old = c['gpath']
    if old and old != keep and users.get(old, set()) <= {c['guid']} and old in wp and not any(p[7] for p in wp[old]):
        return 'DELETE FROM `waypoint_data` WHERE `id`=%d;\n' % old
    return ''

files = collections.defaultdict(list)
counts = collections.defaultdict(collections.Counter)
import itertools
for line in itertools.chain(open('fixes.tsv'), open('patrols.tsv') if os.path.exists('patrols.tsv') else []):
    g, zid, zname, js = line.rstrip('\n').split('\t', 3)
    f = json.loads(js); c = C[int(g)]
    b = batch(c, int(zid))
    gen = f['source'] == 'generated'
    tag = ('-- generated (replace if real data turns up): ' if gen else '-- from %s: ' % f['source'])
    head = '%s%s (%d) guid %d, %s: %s\n' % (tag, c['name'], c['entry'], c['guid'], zname, f['note'])
    k = f['kind']; s = ''
    if k == 'path':
        if c['gpath'] in wp and any(p[7] for p in wp[c['gpath']]):
            continue   # its path carries waypoint scripts: keep it
        pid = new_pid(c)
        s = pts_sql(pid, f['pts']) + addon_path(c, pid) + drop_old(c, pid) + 'UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=%d;\n' % c['guid']
        counts[b]['paths from sources' if not gen else 'patrols (generated)'] += 1
    elif k == 'repath':
        pid = f['pid']
        s = pts_sql(pid, f['pts'])
        counts[b]['paths repaired (generated)'] += 1
    elif k == 'stand':
        s = 'UPDATE `creature` SET `MovementType`=%d,`spawndist`=%.1f WHERE `guid`=%d;\n' % (1 if f['wander'] else 0, f['wander'], c['guid'])
        if f.get('override_template_path'):
            s += addon_path(c, 0)
        elif c['gpath']:
            s += 'UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=%d;\n' % c['guid'] + drop_old(c)
        counts[b]['broken paths or radii replaced by standing/wandering (generated)'] += 1
    elif k == 'move':
        s = 'UPDATE `creature` SET `position_x`=%.3f,`position_y`=%.3f,`position_z`=%.3f WHERE `guid`=%d;\n' % (f['x'], f['y'], f['z'], c['guid'])
        counts[b]['spawns moved onto their path (generated)'] += 1
    elif k == 'follower':
        s = 'UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=%d;\nUPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=%d;\n' % (c['guid'], c['guid']) + drop_old(c)
        counts[b]['formation followers fixed (generated)'] += 1
    elif k == 'enable':
        s = 'UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=%d;\n' % c['guid']
        counts[b]['unused paths enabled (generated)'] += 1
    elif k == 'wander':
        s = 'UPDATE `creature` SET `MovementType`=1,`spawndist`=%.1f WHERE `guid`=%d;\n' % (f['wander'], c['guid'])
        counts[b]['wander radius from sources' if not gen else 'wander radius (generated)'] += 1
    elif k == 'formation':
        mem = f['members']
        ids = [c['guid']] + [m[0] for m in mem]
        s = 'DELETE FROM `creature_formations` WHERE `memberGUID` IN (%s);\n' % ','.join(map(str, ids))
        s += 'INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES\n'
        s += ',\n'.join(['(%d,%d,0,0,2,0,0)' % (c['guid'], c['guid'])] + ['(%d,%d,%.1f,%.0f,2,0,0)' % (c['guid'], m[0], m[1], m[2]) for m in mem]) + ';\n'
        for m in mem:
            mc = C[m[0]]
            s += 'UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=%d;\nUPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=%d;\n' % (m[0], m[0]) + drop_old(mc)
        counts[b]['formations (generated)'] += 1
        counts[b]['formation followers (generated)'] += len(mem)
    files[b].append(head + s)

with open(os.path.join(OUT, 'batches.tsv'), 'w') as fh:
    for b in sorted(files):
        with open(os.path.join(OUT, 'paths_%s.sql' % b.replace('-', '_')), 'w') as out:
            out.write('-- Creature movement fixes: %s\n' % b.replace('-', ' '))
            out.write('-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1\n')
            out.write('-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by\n')
            out.write('-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.\n')
            out.write('-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.\n\n')
            out.write('\n'.join(files[b]))
        fh.write('%s\t%s\n' % (b, json.dumps(dict(counts[b]))))
        print(b, dict(counts[b]))
