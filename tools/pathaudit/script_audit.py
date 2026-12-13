#!/usr/bin/env python3
"""Part B step 5: script gaps in world_dev -> script-audit.csv
  boss       : dungeon/raid/scenario bosses (DungeonEncounter / Encounter Journal names, or rank 3) with no ScriptName or SmartAI
  instance   : instance maps with spawns and no instance script
  door       : closed door objects in instances that nothing (C++ source, SmartAI, GO script, event scripts) refers to
  spells     : spawned creatures with spells in spell1-8 but no AI to cast them
  quest      : event/exploration quests nothing completes, and kill/use objectives whose creature or object is never spawned or summoned
Order: Pandaria (Map.dbc expansion 4) instances, then Pandaria zone quest events, then older content."""
import os, re, sys, csv, struct, collections, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import common as K
DB = 'world_dev'
SRC = os.path.expanduser('~/skyfire/src-dev/src/server/scripts')
D = K.DATA + '/dbc/'

def dbc(name):
    return K.dbc(D + name + '.dbc')
maps, MS = dbc('Map')
mtype = {r[0]: r[2] for r in maps}           # 1 dungeon, 2 raid, 3 bg, 4 arena, 5 scenario
INST = lambda m: mtype.get(m) in (1, 2, 5)
de, DS = dbc('DungeonEncounter')
ji, JS = dbc('JournalInstance')
je, ES = dbc('JournalEncounter')
jc, CS = dbc('JournalEncounterCreature')
ji_map = {r[0]: r[1] for r in ji}
enc_map = {r[0]: ji_map.get(r[6], 0) for r in je}
enc_name = {r[0]: ES(r[9]) for r in je}
boss_names = collections.defaultdict(dict)   # map -> {name: encounter}
for r in de:
    boss_names[r[1]][DS(r[5]).lower()] = DS(r[5])
for r in je:
    m = enc_map[r[0]]
    if m: boss_names[m][ES(r[9]).lower()] = ES(r[9])
for r in jc:
    m = enc_map.get(r[1], 0)
    if m: boss_names[m][CS(r[5]).lower()] = enc_name.get(r[1], '')

# numbers mentioned anywhere in the C++ scripts (entries, GO ids, quest ids)
nums = set()
for root, _, files in os.walk(SRC):
    for f in files:
        if f.endswith(('.cpp', '.h')):
            for n in re.findall(r'\b\d{3,7}\b', open(os.path.join(root, f), errors='replace').read()):
                nums.add(int(n))
print('numbers in scripts: %d' % len(nums), file=sys.stderr)

ct = {int(r[0]): r for r in K.q(DB, "SELECT entry,REPLACE(name,'\t',' '),npc_rank,AIName,ScriptName,spell1,spell2,spell3,spell4,spell5,spell6,spell7,spell8,VehicleId,difficulty_entry_1,difficulty_entry_2,difficulty_entry_3,flags_extra,minlevel,maxlevel,type FROM creature_template")}
diff_base = {}
for e, r in ct.items():
    for d in r[14:17]:
        if int(d): diff_base[int(d)] = e
spawns = collections.defaultdict(list)
for g, e, m, x, y, z in K.q(DB, "SELECT guid,id,map,position_x,position_y,position_z FROM creature"):
    spawns[int(e)].append((int(g), int(m), float(x), float(y), float(z)))
smart_ent = set(int(r[0]) for r in K.q(DB, "SELECT DISTINCT entryorguid FROM smart_scripts WHERE source_type=0 AND entryorguid>0"))
smart_guid_ent = set(int(r[0]) for r in K.q(DB, "SELECT DISTINCT c.id FROM smart_scripts s JOIN creature c ON c.guid=-s.entryorguid WHERE s.source_type=0 AND s.entryorguid<0"))
smart_params = set()
for r in K.q(DB, "SELECT action_param1,action_param2,action_param3,target_param1,event_param1,event_param2 FROM smart_scripts"):
    for v in r:
        try: smart_params.add(int(v))
        except ValueError: pass
summon_groups = set(int(r[0]) for r in K.q(DB, "SELECT DISTINCT entry FROM creature_summon_groups")) if K.q(DB, "SHOW TABLES LIKE 'creature_summon_groups'") else set()
event_scr = set()
for t in ('event_scripts', 'spell_scripts', 'waypoint_scripts', 'quest_start_scripts', 'quest_end_scripts'):
    if K.q(DB, "SHOW TABLES LIKE '%s'" % t):
        for r in K.q(DB, "SELECT datalong,datalong2 FROM %s" % t):
            event_scr.update(int(v) for v in r)
inst_script = {int(m): s for m, s in K.q(DB, "SELECT map,script FROM instance_template")}

def scripted(e):
    b = diff_base.get(e, e)
    return any(ct[x][3] != '' or ct[x][4] != '' or x in smart_ent or x in smart_guid_ent for x in {e, b} if x in ct)

rows = []
def add(pri, cat, m, zone, entry, guid, name, issue, detail, x='', y='', z=''):
    rows.append(dict(priority=pri, category=cat, map=m, map_name=K.map_name.get(m, str(m)) if m is not None else '', zone=zone,
                     entry=entry, guid=guid, name=name, issue=issue, detail=detail, x=x, y=y, z=z))

def pri(m, base):
    """0 Pandaria bosses/instances, 1 Pandaria doors and instance casters, 2 Pandaria quest events,
    3 Pandaria open-world casters; 4-7 the same for older content"""
    return (0 if m is not None and K.PANDARIA(m) else 4) + base

# ---- bosses
# a boss name shared by a scripted template is an intro/event copy of a working boss
scripted_names = set(r[1].lower() for e, r in ct.items() if scripted(e))
seen = set()
for e, sp in spawns.items():
    if e not in ct: continue
    r = ct[e]
    for g, m, x, y, z in sp:
        if not INST(m): continue
        nm = r[1].lower()
        is_boss = nm in boss_names.get(m, {})  # Encounter Journal / DungeonEncounter names only; rank 3 alone is mostly event NPCs
        if not is_boss or (e, m) in seen or nm in scripted_names: continue
        seen.add((e, m))
        if not scripted(e):
            enc = boss_names.get(m, {}).get(nm, '')
            add(pri(m, 0), 'boss', m, K.map_name.get(m, ''), e, g, r[1], 'boss with no ScriptName or SmartAI',
                ('encounter: %s; ' % enc if enc else 'rank 3; ') + 'spells: %s' % ','.join(v for v in r[5:13] if v != '0'), '%.1f' % x, '%.1f' % y, '%.1f' % z)
# journal bosses with a template but no spawn and no summon anywhere
tmpl_by_name = collections.defaultdict(list)
for e, r in ct.items():
    if e not in diff_base: tmpl_by_name[r[1].lower()].append(e)
for m, names in boss_names.items():
    if not INST(m) or m not in inst_script: continue
    for nm, enc in names.items():
        es = tmpl_by_name.get(nm, [])
        if not es or nm in scripted_names: continue
        if any(spawns.get(e) for e in es): continue
        if any(e in nums or e in smart_params or e in summon_groups or e in event_scr for e in es): continue
        add(pri(m, 0), 'boss', m, K.map_name.get(m, ''), es[0], '', ct[es[0]][1], 'boss never spawned or summoned',
            'encounter: %s; templates %s' % (enc, ','.join(map(str, es))))

# ---- instances
maps_with_spawns = collections.Counter(m for sp in spawns.values() for _, m, *_ in sp)
for m, n in maps_with_spawns.items():
    if INST(m) and not inst_script.get(m):
        add(pri(m, 0), 'instance', m, '', '', '', K.map_name.get(m, ''), 'instance has no instance script',
            '%d creature spawns; %s' % (n, 'no instance_template row' if m not in inst_script else 'instance_template.script empty'))
# ---- doors
# type 0 also covers crates, torches, cages and doodads; keep only things that block a way through
DOORISH = re.compile(r'door|gate|portcullis|barrier|bars|grate|wall|entrance|exit', re.I)
gos = K.q(DB, "SELECT g.guid,g.id,g.map,g.position_x,g.position_y,g.position_z,g.state,t.name,t.ScriptName,t.AIName,t.data1 FROM gameobject g JOIN gameobject_template t ON t.entry=g.id WHERE t.type=0")
gsmart = set(int(r[0]) for r in K.q(DB, "SELECT DISTINCT entryorguid FROM smart_scripts WHERE source_type=1"))
for g, e, m, x, y, z, st, name, sn, ai, lock in gos:
    g, e, m = int(g), int(e), int(m)
    if not INST(m) or int(st) != 1 or int(lock): continue   # a lock id means a key or lockpicking opens it
    if e in nums or e in smart_params or e in event_scr or sn or ai or e in gsmart: continue
    if not DOORISH.search(name) or 'teleportpad' in name.lower().replace('_', ''): continue
    add(pri(m, 1), 'door', m, K.map_name.get(m, ''), e, g, name, 'closed door nothing opens',
        'state 1; entry not in any C++ script, SmartAI, GO script or event script', x, y, z)

# ---- creatures with spells but no AI
for e, sp in spawns.items():
    if e not in ct: continue
    r = ct[e]
    spells = [v for v in r[5:13] if v != '0']
    if not spells or scripted(e) or int(r[13]): continue
    m = collections.Counter(s[1] for s in sp).most_common(1)[0][0]
    g, _, x, y, z = sp[0]
    zid, zname = K.zone_of(m, x, y)
    add(pri(m, 1 if INST(m) else 3), 'spells', m, zname, e, g, r[1], 'has spells but no AI to cast them',
        '%d spawns; spells %s' % (len(sp), ','.join(spells)), '%.1f' % x, '%.1f' % y, '%.1f' % z)

# ---- quest events
qt = {int(r[0]): r for r in K.q(DB, "SELECT Id,REPLACE(Title,'\t',' '),SpecialFlags,ZoneOrSort,Level,Flags FROM quest_template")}
started = set(int(r[0]) for r in K.q(DB, "SELECT quest FROM creature_queststarter UNION SELECT quest FROM gameobject_queststarter"))
at_quest = set(int(r[0]) for r in K.q(DB, "SELECT quest FROM areatrigger_involvedrelation"))
cond_q = set()
for r in K.q(DB, "SELECT ConditionValue1 FROM conditions WHERE ConditionTypeOrReference IN (8,9,14,28,47)"):
    cond_q.add(int(r[0]))
killcredit = set()
for r in K.q(DB, "SELECT KillCredit1,KillCredit2 FROM creature_template"):
    killcredit.update(int(v) for v in r)
# spells that give kill credit (SpellEffect: [2] effect 90 KILL_CREDIT / 134 KILL_CREDIT2, [13] MiscValueA = creature)
se, _ = dbc('SpellEffect')
killcredit.update(r[13] for r in se if r[2] in (90, 134))
qobj = collections.defaultdict(list)
for qid, typ, oid, amt in K.q(DB, "SELECT questId,type,objectId,amount FROM quest_objective"):
    qobj[int(qid)].append((int(typ), int(oid), int(amt)))
def qloc(qid):
    for t, oid, a in qobj.get(qid, []):
        if t == 0 and spawns.get(oid):
            _, m, x, y, z = spawns[oid][0]; return m, x, y
    for r in K.q(DB, "SELECT c.map,c.position_x,c.position_y FROM creature_queststarter s JOIN creature c ON c.id=s.id WHERE s.quest=%d LIMIT 1" % qid):
        return int(r[0]), float(r[1]), float(r[2])
    return None
for qid, r in qt.items():
    if qid not in started: continue
    title, special = r[1], int(r[2])
    if re.search(r'\b(test|old|deprecated|unused|zzold|nyi)\b', title, re.I) or title.startswith('<'): continue
    issues = []
    if special & 2 and qid not in at_quest and qid not in nums and qid not in smart_params and qid not in event_scr and qid not in cond_q:
        issues.append(('event or exploration quest nothing completes', 'SpecialFlags 2, no areatrigger, script, SmartAI or condition names quest %d' % qid))
    for t, oid, a in qobj.get(qid, []):
        if t == 0 and oid > 0 and not spawns.get(oid) and oid not in killcredit and oid not in nums and oid not in smart_params \
                and oid not in summon_groups and oid not in event_scr:
            issues.append(('kill/credit target never spawned or summoned', 'creature %d (%s)' % (oid, ct[oid][1] if oid in ct else 'no template')))
    if not issues: continue
    loc = qloc(qid)
    m = loc[0] if loc else None
    zname = K.zone_of(*loc)[1] if loc else ''
    for iss, det in issues:
        add(pri(m, 2), 'quest', m, zname, qid, '', title, iss, det)

rows.sort(key=lambda r: (r['priority'], r['category'], r['map_name'], r['zone'], str(r['name'])))
with open('script-audit.csv', 'w', newline='') as fh:
    w = csv.DictWriter(fh, fieldnames=['priority', 'category', 'map', 'map_name', 'zone', 'entry', 'guid', 'name', 'issue', 'detail', 'x', 'y', 'z'])
    w.writeheader(); w.writerows(rows)
c = collections.Counter((r['category'], 'pandaria' if r['priority'] < 4 else 'older') for r in rows)
for k, v in sorted(c.items()): print(v, k, file=sys.stderr)
