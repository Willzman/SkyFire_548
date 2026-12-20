# mod-farsight

Read-only live world feed for [Farsight](https://github.com/Willzman/Farsight): a snapshot of every
online player and bot (and creatures near them) about once a second, plus an event feed, served as
JSON over HTTP and WebSocket on a loopback address. The Farsight backend on the same machine is its
only client.

- **Read-only.** It never writes to a database or changes a game object.
- **Loopback only.** It refuses to listen on anything but a loopback address.
- **Token.** Every request needs `Authorization: Bearer <Farsight.Token>`; with no token set the
  module stays off.
- **Performance budget.** Every hook and snapshot is timed. If the average cost goes over
  `Farsight.BudgetMsPerTick`, it slows down twice, then switches itself off and logs why
  (`.reload config` turns it back on).

## Setup

Copy `farsight.conf.dist` to `farsight.conf` next to `worldserver.conf`, set `Farsight.Enable = 1`,
a long random `Farsight.Token` and the port (8095 on Development, 8096 on Stable), then restart the
worldserver. Check it:

```sh
curl -s -H "Authorization: Bearer $TOKEN" http://127.0.0.1:8095/v1/health
```

## Endpoints (GET only)

| Path | Returns |
|---|---|
| `/v1/health` | on/off, throttle level, cost metrics, last snapshot age, event sequence range, client count |
| `/v1/snapshot` | the latest snapshot (503 until the first one) |
| `/v1/events?since=<seq>&limit=<n>` | events with `seq > since` (default limit 1000, max 5000); `gap: true` if some were already dropped |
| `/v1/stream` | WebSocket: the latest snapshot on connect, then every snapshot and event as it happens |
| `/v1/path?guid=<character low guid>&x=&y=&z=[&sx=&sy=&sz=]` | a navmesh path for an online character, from where it stands (or from `sx,sy,sz`) to `x,y,z`: `{ok, map, type, type_names, points: [[x,y,z],...], length}`. Computed by the server's `PathGenerator` on the world thread while maps are idle (the HTTP thread waits up to 1.5 s; at most 8 queries waiting). At most 74 points, about 300 yards. Read-only: nothing moves |
| `/v1/units?guid=<character low guid>[&entry=][&radius=50]` | live creatures around an online character, nearest first (at most 100, radius up to 200 yards; `entry` filters): `{map, instance, units: [{guid, entry, spawn, name, pos, dist, alive, hp_pct, in_combat, boss}]}`. `guid` is the creature's in-map guid, which inside instances differs from its `creature` table guid (`spawn`), so a client can select a dungeon boss. Same world-thread queue as `/v1/path`. Read-only |
| `/v1/player?guid=<character low guid>[&quests=<id>,<id>,...]` | one online character's live state, as the server uses it right now: `{guid, name, level, class, spec, map, in_combat, stats: {strength, agility, stamina, intellect, spirit, max_hp, armor, attack_power, ranged_attack_power, spell_power: {holy..arcane} (SpellBaseDamageBonusDone), spell_healing, damage_done_pct: {physical..arcane}, healing_done_pct, crit_pct, ranged_crit_pct, spell_crit_pct, mastery, mod_casting_speed, mod_spell_haste, mod_haste, mod_ranged_haste, sp_from_ap_pct, ap_from_sp_pct}, equipment: [{bag, slot, item, guid, count, durability}], bags: [...] (bag 255 = backpack slots 23-38, bags 19-22 = the equipped bags' slots, as item packets address them), quests: [{id, status, rewarded}]}` (up to 50 quests; `rewarded` is the live reward state, not the last save). Same world-thread queue as `/v1/path`. Read-only |
| `/v1/combat/start?guids=<low guid>,...[&max_seconds=900]` | start capturing the combat log of up to 20 characters (and their pets, totems and guardians); clears the last capture. Only with `Farsight.CombatLog.Enable = 1` (else 403); stops by itself after `max_seconds` (at most 3600) |
| `/v1/combat` / `/v1/combat/stop` | the capture so far / stop it and return it: `{running, started, stopped, tracked, actors: [{guid, first, last}], rows: [{guid, dir: done\|taken, kind: damage\|heal\|miss, spell (0 = auto attack, with attack: 0 main hand, 1 off hand, 2 ranged), miss (SpellMissInfo), pet, school, count, hits, crits, periodic, amount, over (overkill/overheal), absorb, resist, block, max}], targets: [{guid, entry, player, first, last, damage, killed, killed_by, by_pet}], dropped}` (`killed`: ms of the killing blow, a line with overkill, so pet and totem kills count too). Built from what the combat log tells clients (`UnitScript::OnCombatLog`); a self-heal counts as done only |

Bots' players in the snapshot carry an `ai` object (mod-playerbots' `PlayerbotAI::GetStatusView()`, when mod-playerbots is in the build): `step`, `role`, `ticks`, `still_s`, enabled `co`/`nc` strategies, `quests`/`grind`/`stay`/`resting`/`follow`, `travel` (`[map, x, y, z]` or null).

Every message has `"v": 1` and `"kind"` (`snapshot`, `event`, `health`). Events have a global
`seq`, `t` (ms since the epoch), `realm` and `type`:

| `type` | When | Extra fields |
|---|---|---|
| `login` / `logout` | character enters / leaves the world | `guid`, `name` (+ `account`, `bot`, `tester_bot`, `first_login`, `level`, `map`, `zone`) |
| `level` | level changed | `old_level`, `level` |
| `kill` | a player kills a creature | `creature`, `spawn`, `entry`, `map`, `instance` |
| `pvp_kill` | a player kills a player | `victim`, `victim_name`, `map` |
| `killed_by_creature` | a creature kills a player | `creature`, `spawn`, `entry`, `map` |
| `death` | a player went from alive to dead, any cause (from snapshots) | `map`, `zone`, `pos` |
| `quest_accept` / `quest_status` / `quest_reward` | quest added / status changed (0 none, 1 complete, 3 incomplete, 5 failed, 6 rewarded) / turned in | `quest` (+ `old_status`, `status`, `giver_entry`) |
| `loot` / `quest_reward_item` | item looted / item from a quest reward | `item`, `count` (+ `quest`) |
| `zone` / `map` | zone or area changed / entered a map | `map`, `zone`, `area` / `instance`, `map_kind`, `difficulty` |
| `instance_bind` | bound to an instance | `map`, `difficulty`, `permanent` |
| `encounter` | boss encounter state changed (0 not started, 1 in progress, 2 fail, 3 done, 4 special) | `map`, `instance`, `difficulty`, `boss`, `old_state`, `state` |
| `spell_cast` | player spell cast (only with `Farsight.SpellCastEvents = 1`) | `spell` |
| `shutdown_initiated` / `shutdown_cancelled` / `server_stop` | server restart or shutdown | `restart`, `exit_code`, `mask`, `seconds` |
| `farsight_throttled` / `farsight_disabled` | the module slowed down / switched off for performance | `level`, `interval_ms`, `radius`, `avg_ms_per_tick` / `reason` |

Player events carry `guid` (low GUID = `characters.guid`) and `name`. 64-bit GUIDs (targets) are
hex strings.

## Core change

Two hooks were added to the core for this module: `WorldScript::OnEncounterStateChange`, called from
`InstanceScript::SetBossState` after a boss's state really changes (not while saved state loads), and
`UnitScript::OnCombatLog(source, target, CombatLogEntry)`, called by the combat log senders in
`Unit.cpp` (`SendSpellNonMeleeDamageLog`, `SendPeriodicAuraLog` for periodic damage and heals,
`SendAttackStateUpdate`, `SendSpellMiss`, and `HealBySpell` right after `SendHealSpellLog`), once per
line a client sees.

## Threading

Snapshots are taken in `WorldScript::OnUpdate`, which runs on the world thread after
`MapManager::Update` has waited for every map update to finish, so no map is being updated while
the module reads players and the grid around them. Only plain values are copied out. Hooks can run on
the world thread or a map thread and only push small JSON strings into a mutex-guarded buffer. The
HTTP server (Boost.Beast) has its own thread and only reads the module's copies; snapshots are
turned into JSON there, not on the world thread.
