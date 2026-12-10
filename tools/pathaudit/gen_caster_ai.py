#!/usr/bin/env python3
"""gen_caster_ai.py: SmartAI for Pandaria creatures that have spells in spell1-8 but no AI (script-audit 'spells').
Every spell is read from the client DBCs (Spell, SpellMisc, SpellEffect, SpellCastTimes, SpellCooldowns, SpellRange,
SpellDuration) and sorted by what it does; spells the generator can't place are skipped and listed.
Output: TSV plan (caster-plan.tsv) and per-zone SQL bodies in sql_casters/<zone>.sql.
With --old: every other map (older continents and instances) instead of Pandaria; output caster-plan-old.tsv and
sql_casters_old/."""
import csv, os, struct, sys, collections, common as K
OLD = '--old' in sys.argv
D = K.DATA + '/dbc/'
def fl(v): return struct.unpack('<f', struct.pack('<I', v & 0xffffffff))[0]
sp, SS = K.dbc(D + 'Spell.dbc')
name = {r[0]: SS(r[1]) for r in sp}
misc = {}
for r in K.dbc(D + 'SpellMisc.dbc')[0]:
    misc.setdefault(r[1], r)
eff = collections.defaultdict(list)
for r in K.dbc(D + 'SpellEffect.dbc')[0]:
    if r[1] == 0: eff[r[27]].append(r)
ctime = {r[0]: r[1] for r in K.dbc(D + 'SpellCastTimes.dbc')[0]}
dur = {r[0]: r[1] for r in K.dbc(D + 'SpellDuration.dbc')[0]}
rng = {r[0]: (fl(r[1]), fl(r[3])) for r in K.dbc(D + 'SpellRange.dbc')[0]}
cd = {}
for r in K.dbc(D + 'SpellCooldowns.dbc')[0]:
    if r[2] == 0: cd.setdefault(r[1], max(r[3], r[4]))

ENEMY_T = {6, 53, 16}          # target enemy, dest at enemy, ...
AREA_SELF = {22, 15, 8, 30}    # src caster / area enemy around
SELF_T = {1}
HARMFUL_EFF = {2, 9, 7, 96, 98, 31, 17, 121, 58, 10000}
HARMFUL_AURA = {3, 89, 12, 5, 27, 33, 53, 26, 7, 6, 23, 15, 113, 32}
BUFF_AURA = {4, 8, 13, 15, 22, 29, 31, 69, 79, 99, 101, 133, 138, 140, 157, 189, 192, 193, 240, 260, 290}
BAD_WORDS = ('DND', 'DNT', 'zz', 'Test', 'TEST', 'Visual', 'Cosmetic', 'Dummy', 'Credit', 'Bunny', 'Ride', 'Summon',
             'Teleport', 'Transform', 'Blink', 'Kill', 'Quest', 'Despawn', 'Feign', 'Phase', 'Achievement', 'Trigger')

# Taunts, travel forms and flavour auras: an NPC would stand around in them or taunt a player for nothing.
SKIP_NAMES = {'Growl', 'Taunt', 'Mocking Blow', 'Levitate', 'Slow Fall', 'Swift Flight Form', 'Ghost Wolf', 'Cat Form',
              'Bear Form', 'Invisibility', 'Read Scroll', 'Strangulating', 'Webs', 'Scarlet Illusion', 'Time Cloak',
              'Water Bubble Head', 'Winter Wolf', "Bambina's Vengeance", 'Back In The Game', 'Might of Lordaeron',
              'Spiritual Immunity', 'Raise Lava (Splash)', 'Worry', 'Casting Doubt', 'Losing Patience', 'Sprint', 'Dash'}
# --old: creatures whose spells belong to a scripted scene or encounter (Hyjal Ragnaros, Dragon Soul / End Time /
# Hour of Twilight helpers, Occu'thar's eyes, Alexstrasza, spirit guides, Pit of Saron captives).
SKIP_ENTRIES = {40793, 41634, 56259, 58226, 54550, 57387, 52428, 56372, 61560, 49818, 45066, 45067, 37584, 37587, 37588}

def classify(s):
    n = name.get(s)
    if not n: return None, 'not in client'
    if n in SKIP_NAMES: return None, 'skipped (%s)' % n
    if any(w in n for w in BAD_WORDS): return None, 'utility (%s)' % n
    m = misc.get(s)
    if not m: return None, 'no SpellMisc'
    if m[3] & 0x40: return None, 'passive'
    if m[3] & 0x80: return None, 'hidden'
    es = eff.get(s, [])
    if not es: return None, 'no effects'
    effs = {e[2] for e in es}
    if effs <= {0, 3, 77, 64, 140, 28, 41, 42, 44, 46, 50, 76, 86, 104, 105, 106, 113, 148}:
        return None, 'script/summon/trigger only (%s)' % sorted(effs)
    ta = {e[25] for e in es}
    auras = {e[4] for e in es if e[2] in (6, 35, 65, 128, 129)}
    harmful = bool(effs & HARMFUL_EFF) or bool(auras & HARMFUL_AURA)
    heal = 10 in effs or 136 in effs or 8 in auras
    if 96 in effs or 149 in effs: kind = 'charge'
    elif ta & ENEMY_T or (25 in ta and harmful): kind = 'enemy'
    elif ta & AREA_SELF and harmful: kind = 'aoe'
    elif ta <= {1, 0} and heal: kind = 'selfheal'
    elif ta <= {1, 0} and harmful and 2 in effs: kind = 'aoe'
    elif ta <= {1, 0} and auras and not harmful: kind = 'buff'
    else: return None, 'target %s effects %s' % (sorted(ta), sorted(effs))
    c = ctime.get(m[17], 0) if m[17] else 0
    c = 0 if c < 0 else c
    r = rng.get(m[19], (0, 0))[1]
    d = dur.get(m[18], 0) if m[18] else 0
    return dict(spell=s, name=n, kind=kind, cast=c, cd=cd.get(s, 0), range=r, dur=d), None

# Pandaria creatures from the audit
rows = [r for r in csv.reader(open('script-audit.csv')) if len(r) > 9 and r[1] == 'spells' and K.PANDARIA(int(r[2])) != OLD]
entries = {}
for r in rows:
    entries.setdefault(int(r[5]), r)
tmpl = {int(r[0]): r for r in K.q('world_dev', "SELECT entry,name,AIName,ScriptName,unit_class,spell1,spell2,spell3,spell4,spell5,spell6,spell7,spell8,faction_A,npcflag,minlevel FROM creature_template WHERE entry IN (%s)" % ','.join(map(str, entries)))}

out = collections.defaultdict(list)
plan = []
for e in sorted(entries):
    t = tmpl[e]
    if t[2] or t[3] or e in (5925, 61029, 59738, 61245, 64618, 55659, 54984) or e in SKIP_ENTRIES: continue  # player summons, scenes
    zone = entries[e][4] or entries[e][3]
    spells = [int(v) for v in t[5:13] if v != '0']
    acts, skipped = [], []
    for s in dict.fromkeys(spells):
        c, why = classify(s)
        (acts.append(c) if c else skipped.append('%d %s' % (s, why)))
    plan.append((e, t[1], zone, ';'.join('%s:%s %s' % (a['kind'], a['spell'], a['name']) for a in acts), ' | '.join(skipped)))
    if not acts: continue
    i = 0
    lines = []
    def add(ev, p, act, ap, tgt, tp, comment, flags=0):
        global i
    sid = 0
    for a in acts:
        k, s, n = a['kind'], a['spell'], a['name'].replace("'", "''")
        cdms = a['cd']
        if k == 'enemy':
            if a['cast'] > 0 and cdms < 4000:
                ev = (0, 2000, 5000, 3000 + a['cast'], 6000 + a['cast']); txt = 'In Combat'
            elif cdms:
                ev = (0, 4000, 9000, max(cdms, 6000), max(cdms, 6000) * 13 // 10); txt = 'In Combat'
            else:
                ev = (0, 3000, 7000, 8000, 12000); txt = 'In Combat'
            lines.append((sid, ev, 11, s, 2, "%s - %s - Cast '%s'" % (t[1].replace("'", "''"), txt, n))); sid += 1
        elif k == 'aoe':
            rep = max(cdms, 10000)
            lines.append((sid, (9, 0, 8, rep, rep * 3 // 2), 11, s, 1, "%s - Within 0-8 Range - Cast '%s'" % (t[1].replace("'", "''"), n))); sid += 1
        elif k == 'charge':
            rep = max(cdms, 15000)
            lines.append((sid, (9, 8, 25, rep, rep * 4 // 3), 11, s, 2, "%s - Within 8-25 Range - Cast '%s'" % (t[1].replace("'", "''"), n))); sid += 1
        elif k == 'selfheal':
            rep = max(cdms, 15000)
            lines.append((sid, (2, 0, 40, rep, rep * 4 // 3), 11, s, 1, "%s - Between 0-40%% Health - Cast '%s'" % (t[1].replace("'", "''"), n))); sid += 1
        elif k == 'buff' and (a['name'].startswith('Stealth') or a['dur'] == 0 or a['dur'] >= 120000):
            if a['name'].startswith('Stealth') and any(x['name'].startswith('Stealth') and x['spell'] != s for x in acts[:acts.index(a)]):
                continue
            rep = 30000 if a['name'].startswith('Stealth') else max(min(a['dur'], 600000), 30000)
            lines.append((sid, (1, 1000, 3000, rep, rep), 11, s, 1, "%s - Out of Combat - Cast '%s'" % (t[1].replace("'", "''"), n))); sid += 1
        elif k == 'buff':
            if True:
                lines.append((sid, (0, 1000, 3000, max(a['dur'], cdms, 15000), max(a['dur'], cdms, 15000) * 4 // 3), 11, s, 1, "%s - In Combat - Cast '%s'" % (t[1].replace("'", "''"), n))); sid += 1
            else:
                lines.append((sid, (4, 0, 0, 0, 0), 11, s, 1, "%s - On Aggro - Cast '%s'" % (t[1].replace("'", "''"), n))); sid += 1
    sql = []
    for (sid, ev, act, s, tgt, comment) in lines:
        et, p1, p2, p3, p4 = ev
        sql.append("(%d, 0, %d, 0, %d, 0, 100, 0, %d, %d, %d, %d, 0, %d, %d, 0, 0, 0, 0, 0, %d, 0, 0, 0, 0, 0, 0, 0, '%s')" % (e, sid, et, p1, p2, p3, p4, act, s, tgt, comment.replace("''", "'").replace("'", "''")))
    out[zone].append((e, t[1], sql))

OUTDIR = 'sql_casters_old' if OLD else 'sql_casters'
os.makedirs(OUTDIR, exist_ok=True)
for z, items in out.items():
    with open(OUTDIR + '/%s.sql' % z.replace(' ', '_').replace("'", ''), 'w') as f:
        for e, n, sql in items:
            f.write('-- %d %s\n' % (e, n))
            f.write("UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = %d AND `AIName` = '' AND `ScriptName` = '';\n" % e)
            f.write("DELETE FROM `smart_scripts` WHERE `entryorguid` = %d AND `source_type` = 0;\n" % e)
            f.write('INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES\n')
            f.write(',\n'.join(sql) + ';\n\n')
w = csv.writer(open('caster-plan-old.tsv' if OLD else 'caster-plan.tsv', 'w'), delimiter='\t')
w.writerow(['entry', 'name', 'zone', 'actions', 'skipped'])
for p in plan: w.writerow(p)
print(len(plan), 'creatures;', sum(1 for p in plan if p[3]), 'get AI;', sum(len(v) for v in out.values()), 'written')
for z, items in sorted(out.items()): print(z, len(items))
