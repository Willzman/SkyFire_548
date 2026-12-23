# Playerbot Commands

Reference for SkyFire `mod-playerbots`. Commands fall into two groups:

1. **GM slash commands** — typed in chat as `.playerbots …` (require GM permission).
2. **Chat orders** — whisper a bot, or say them in party/raid chat so every grouped bot hears them.

Whisper replies with a short ack. Party/raid orders apply silently (no spam).

---

## GM slash commands (`.playerbots …`)

| Command | What it does |
| --- | --- |
| `.playerbots status` | Module on/off, random-bot counts, pending logins, login/init pacing. |
| `.playerbots list` | Names/GUIDs of active (socket) bots. |
| `.playerbots god <name> on\|off\|status` | One online bot takes no damage. Needs the godmode permission as well; works from the console. It isn't healed or resurrected. Ends at logout; real players and self-bots are refused. |
| `.playerbots godparty on\|off\|status` | The same for yourself and the bots in your group (other players are skipped). In game only. |
| `.playerbots bg <type id> <level> [minutes]` | For that long (30 minutes), random bots of the level's bracket fill both sides of that battleground (1 Alterac Valley, 2 Warsong Gulch, 3 Arathi Basin, 7 Eye of the Storm, 9 Strand of the Ancients, 30 Isle of Conquest, 108 Twin Peaks, 120 Battle for Gilneas, 699 Temple of Kotmogu, 708 Silvershard Mines, 754 Deepwind Gorge), so it starts without a real player. |
| `.playerbots arena <2\|3\|5> <level> [minutes]` | For that long (30 minutes), two teams of random bots of the level's bracket fight each other in the arena, over and over. |
| `.playerbots bg players` | As `bg status`, with every player's class, spec, kills, deaths, damage, healing, item level, worn gear set and healing taken. |
| `.playerbots bg status` | Every running match: level range, players and bots a side, in Alterac Valley who holds which node, in Strand of the Ancients the round, the gates and the demolishers, on the Isle of Conquest the reinforcements, the gates and the vehicles, in the Silvershard Mines the track switches, on maps with bases how many of each side are there and were sent there; and how often bots interrupted, controlled, stunned and slowed players or broke free since the start. |
| `.playerbots add <name>` | Log an offline character in as a full bot session. The login runs in the background (no server freeze): the command answers `Logging in bot '<name>'...`, then `Bot '<name>' logged in.` once the character is loaded. The bot is not invited to your group. When you log out, every bot on **your own account** logs out with you (saved), so logging into one of those characters next loads where it really is. Random-pool bots and bots from other accounts stay online. |
| `.playerbots remove <name>` | Log that bot out and free its session. |
| `.playerbots summon` | Teleport all bots in your group to you. |
| `.playerbots reload` | Reload `playerbots.conf` and the random-bot candidate pool. |
| `.playerbots create` | Run the auto-creator (accounts + characters from config; each new char is auto-inited with conf gear). |
| `.playerbots wipe confirm` | Delete all accounts matching `AccountPrefix` (and their characters). Requires the word `confirm`. |
| `.playerbots init [<name>\|all\|self] [tank\|healer\|dps\|<spec>] [rare\|epic\|…] [relevel] [tele]` | Re-apply specialization, talents, and gear. `all` (and grouped bots on bare init) run in a background queue (`Playerbots.Init.PerTick`). Level stays unless `relevel` is passed. `tele` / `teleport` scatters to a level/faction-safe anchor after init (uses post-`relevel` level). |
| `.playerbots self [on\|off]` | Attach/detach cast-only AI on **your** character. |
| `.playerbots findings [<type>] [<page>]` | List what the bots found wrong with the server, most hits first. See [Play-tester](#play-tester). |
| `.playerbots findings types` | The finding type names usable as a filter. |
| `.playerbots findings go <id>` | Teleport yourself to where the finding was first met. |
| `.playerbots findings clear <id\|all>` | Delete one finding, or all of them (e.g. after a fix; it comes back if a bot meets it again). |
| `.playerbots test quest <id> [<bot> [prep]]` | Have a bot play one quest from its starter to the turn-in and report PASS / FAIL / SKIPPED. `prep` (test bots only): first reward the chain's earlier quests, set the quest's level, refresh the phases and teleport to the starter, so a test can start partway through a phased chain (Gilneas, Kezan). |
| `.playerbots test zone [<zone id>]` | Queue every solo quest of a zone (your own zone when left out). |
| `.playerbots test status` | Queued and running tests, and the pass / fail / skipped counts since startup. |
| `.playerbots test results [fail]` | The last 20 results, or the last 20 failures, with the result id, the objective counts, the bot and the seconds. |
| `.playerbots test stop` | Drop the queue and abort the running tests. |
| `.playerbots testbot add <alliance\|horde> <level> [<race>] [<class>] [tank\|healer\|dps] [here\|<tele name>]` | Race: human, dwarf, nightelf, gnome, draenei, worgen, orc, undead, tauren, troll, goblin, bloodelf, pandaren (neutral below level 10, else the faction's); a race of the other faction is refused. Make one bot for a test, on its own `<AccountPrefix>TEST<n>` account, at that level, logged in at a `.tele` location (`here` = your position, in game only; the faction capital when left out), geared and specced there. It plays like a random bot but is outside the pool: no `MaxBots` or tester-crew slot, never picked for LFG or battleground fill or for an unnamed `test quest`, and only logs in when told. Name it in `test quest <id> <bot>`. |
| `.playerbots testbot list` | The test bots, their level, class, place and whether they are online. |
| `.playerbots testbot login <name>` | Log a test bot in again (after a restart they stay offline). |
| `.playerbots testbot remove <name>` | Log the test bot out and delete it with its account. |

### Play-tester

**Findings.** While random bots quest on their own they record the server
problems they run into. Each problem is one row in the characters table
`playerbots_findings`; meeting it again raises its hit count, so the list sorted
by hits is the list of what bots trip over most. `Playerbots.Tester.ActiveBots`
bots keep playing with no real player near them, so findings build up on an
empty realm too.

| Type | Meaning |
| --- | --- |
| `quest-no-starter` / `quest-no-ender` | No creature or object starts / ends the quest. |
| `starter-no-spawn` / `ender-no-spawn` | The quest giver exists but is not spawned anywhere a bot can go. |
| `starter-missing` / `ender-missing` | The quest giver is spawned in the database but was not at its spawn point. |
| `accept-failed` / `turnin-failed` | Every check passed but the quest log did not change, or the giver refused. |
| `objective-no-spawn` | A kill objective whose creature (and every creature that credits it) is not in the `creature` table. Creatures summoned by a script show up here too. |
| `kill-no-credit` | The bot killed the objective creature, had the tap, and the counter did not move. |
| `quest-stalled` | No objective progress for `Playerbots.Tester.QuestStallMinutes` while the bot was at the objective. |
| `questgiver-no-quests` | A creature with the questgiver flag that starts and ends no quest. |
| `path-failed` / `stuck` | No path to a destination / the bot stopped making headway on the way. One row per 50-yard cell. |
| `bad-position` | The bot stood where its map has no ground, or a spawn point it could not be teleported to. |
| `spell-never-casts` | The rotation picked a known, ready spell 8 times in a row and the cast never started. |
| `interact-no-credit` | The bot used the objective's object, or talked to its NPC, three times and the quest did not advance. |
| `solo-death` | A bot questing alone was killed by this creature. One row per creature and bot level; the note has the bot's class and item level, its health when the fight began and how many attackers it had. |

A finding is a lead, not a verdict: bots kill, loot, use objects, open chests
and talk to NPCs, so a quest that needs an item used, an area explored or an
escort is dropped without a finding, and a single hit is worth less than a
dozen from different bots.

**Directed tests.** `.playerbots test quest <id>` hands the quest to an idle
random bot (or the named bot). The bot is teleported to the starter, accepts,
kills, loots, uses objects and talks to NPCs for the objectives, travels to the ender and turns in. The
result names the step that failed, for example
`FAIL - objectives: no progress in 300s on - kill 299 'Young Wolf' 3/8 (4 kill(s) gave no credit)`.

* A random bot that already did the quest has it reset; one of the wrong level
  is set to the quest's level and re-geared. Characters that are not random bots
  are never changed.
* `SKIPPED` means the quest could not be exercised: no bot may take it (wrong
  faction, an earlier quest of the chain not done), or an objective needs
  something a bot cannot do.
* Zone runs go lowest quest first, so a chain is walked in order by the bot that
  did the previous step. Group, dungeon, raid and PvP quests are left out.
* Failures are also stored as findings. Every result is also a row in the
  characters DB table `playerbots_test_results` (id, quest, outcome, bot, step,
  objective counts, message, seconds, queued and ended times; the newest 20,000),
  so results outlive a restart and tools can wait for them (Farsight's
  `farsight bots test`).
* The result says how far the test got: `{Greymist Kill Credit Bunny 50/50}`
  after a hand-in failure is not a broken quest.
* Before a hand-in the bot makes room for the reward: grey items first, then the
  cheapest items no quest needs are destroyed.
* A named bot that is dead, in combat or in an instance is resurrected or taken
  out of it; a flight or teleport is waited for, up to
  `Playerbots.Tester.NamedBotWait` seconds (180).
* An objective only a core script or spell can credit (an invisible trigger NPC
  with no kill credit, SmartAI, summon, spell click or quest item source, such as
  14098's Evacuation Facing Marker) is `SKIPPED` at once with
  `script-only credit: ...`, instead of running into the timeout.

### Resetting the bot pool (e.g. all level 80 epic)

1. Set `Playerbots.AutoCreate.MinLevel` / `MaxLevel`, **`AccountCount`** (accounts to create; not the same as `MaxBots`), CharactersPerAccount, and gear quality in `playerbots.conf`.
2. Leave `AutoCreate.InitOnCreate = 0` for fast create (recommended for large pools); set `1` only if you need every new char geared before first login.
3. Either set `Playerbots.DeleteRandomBotAccounts = 1` and restart once, **or** run `.playerbots wipe confirm`.
4. Set `DeleteRandomBotAccounts = 0` again.
5. Run `.playerbots create` (or enable `AutoCreate.OnStartup` and restart).
6. Optional: bring bots online and `.playerbots init all` / `relevel` as needed.

### `.playerbots init`

Re-gears and re-applies spec/talents for the bot's **current level** by default.
Init also pulls class-trainer spells for that level, riding skills, and one
random mount per unlocked riding tier (level-gated: 20 / 40 / 60 / 70).

`Playerbots.AutoCreate.MinLevel` / `MaxLevel` do **not** change levels on a
normal init — they only apply when creating characters, or when you pass
`relevel`.

| Args | Effect |
| --- | --- |
| *(none)* | Initialize **yourself**, then every bot in your group. |
| `self` | Initialize only yourself. |
| `<charname>` | Initialize that active bot (or self-bot). |
| `all` | Queue every active socket bot for background init (`Init.PerTick` each world tick). |
| `… tank` / `healer` / `dps` | Switch to that role’s **default** spec, then gear. |
| `… <spec>` | Switch to an explicit specialization (needed for hybrid DPS). Names two classes share pick the bot's own: `holy` is Holy for a priest or a paladin, `frost` Frost for a mage or a death knight. |
| `… rare` / `epic` / … | Cap gear quality (default **epic**). Also: `blue`, `purple`, `quality=rare`. |
| `… relevel` | Roll a new level in conf `MinLevel`–`MaxLevel`, then init for that level. |
| `… tele` / `teleport` | After gear (and after `relevel` if used), teleport to a safe open-world anchor for the bot’s **final** level and faction. Levels **1–5** go to homebind / race spawn instead. |

First-time gear (create with `InitOnCreate`, or deferred first login when still bare)
also teleports when `Playerbots.AutoCreate.TeleportOnInit = 1` (default), but
**skips levels 1–5** so starters remain in their normal starting area. Later
manual inits do **not** auto-teleport — add `tele` explicitly.

Tokens may be in any order, e.g. `.playerbots init self fury rare` or
`.playerbots init all rare relevel tele`.

**Examples**

```
.playerbots init all fury rare              # keep levels, re-spec/re-gear
.playerbots init all rare relevel           # roll 1–25 (or whatever conf says), then gear
.playerbots init all relevel tele           # relevel, gear, then scatter by new level
.playerbots init all tele                   # keep levels, re-gear, then scatter by current level
.playerbots init Botname tank               # party bot stays level 30, becomes tank
```

To force everyone to one level: set `MinLevel = MaxLevel = 80`, then
`.playerbots init all relevel`. Or use GM `.level` / `.modify level` on individuals.

**Hybrid DPS:** `dps` alone is not enough when a class has two damage specs:

| Class | `dps` defaults to | Explicit specs |
| --- | --- | --- |
| Shaman | Elemental | `elemental` / `ele`, `enhancement` / `enh` |
| Druid | Balance (moonkin) | `moonkin` / `balance`, `feral` |
| Druid tank/heal | — | `guardian`, `resto` / `healer` |

Other useful tokens: `ret`, `shadow`, `bm`, `ww`, `aff`, `arms`, `fury`, `frost`, etc.

### Combat rotations

Bots (and `.playerbots self`) use per-spec priority lists for **all 34 MoP specs**:

| Class | Specs |
|-------|--------|
| Warrior | Arms, Fury, Protection |
| Paladin | Holy (heal + healer-dps), Protection, Retribution |
| Hunter | Beast Mastery, Marksmanship, Survival |
| Rogue | Assassination, Combat, Subtlety |
| Priest | Discipline / Holy (heal + healer-dps), Shadow |
| Death Knight | Blood, Frost, Unholy |
| Shaman | Elemental, Enhancement, Restoration (heal + healer-dps) |
| Mage | Arcane, Fire, Frost |
| Warlock | Affliction, Demonology, Destruction |
| Monk | Brewmaster, Mistweaver (heal + healer-dps), Windwalker |
| Druid | Balance, Feral, Guardian, Restoration (heal + healer-dps) |

Priorities are simplified MoP dungeon/raid lines (Hekili/SimC-inspired). Healers
use `SelectNextHeal` until nobody needs healing; with `co +healer dps` they switch
to the healer-dps damage lists above.

### Tank / healer in groups

- **Tanks** peel mobs attacking party members and taunt when they lose threat.
- **Healers** use per-spec priorities (Holy Pala, Disc/Holy Priest, Resto Sham/Druid,
  Mistweaver): HoTs/shields, urgency Flash heals, and group AoE when several allies
  are injured. They still fall back to a simple class heal if the selector finds
  nothing ready.

Init bots to the right role before queueing: `.playerbots init Botname tank` /
`healer` / `dps` (or an explicit spec).

### Shared combat utilities

In combat, bots (including healers and `.playerbots self`) will:

- **Interrupt** when their target is casting (class kick / silence).
- **Party support**: cleanse/dispel removable debuffs on allies (Pala Cleanse,
  Priest Purify, Shaman Cleanse Spirit, Mage Remove Curse, Druid Nature's Cure,
  Monk Detox); self-defensives under ~40% HP; Paladins use **Lay on Hands**
  (ally under ~25%) and **Hand of Protection** (non-tank ally under ~35%,
  respects Forbearance).
- Use **racials** (Blood Fury, Berserking, Arcane Torrent, etc.; defensive racials
  when low HP). Offensive racials and on-use **trinkets** require `co +boost`
  (default on).
- **Crowd control** when `co +cc` (default on for Mage/Hunter/Warlock): Polymorph,
  Fear/Banish, Freezing Trap, Hex, Shackle, Cyclone, Sap — prefers adds over the
  tank's current target.
- **Avoid AoE** when `co +avoid aoe` (default on): step out of damaging ground
  dynobjects (Rain of Fire–style). Tanks in tank mode stay put.

Multi-target rotation branches require `co +aoe` (default on for tank/DPS, off
for healers). Disable with `co -aoe` for single-target only.

### Formation / follow

Out of combat, bots take **unique slots** by role (tank / healer / melee DPS /
ranged DPS), GUID-sorted within the bucket so two DPS no longer stand on the
same flank. Follow destinations are height-clamped; bots `MovePoint` to the
slot when clipped or off-slot instead of parking inside walls/stairs.

Party rest (`nc +food`): bots sit only while food/drink auras are active. Full
allies stand and wait; empty sits no longer spread through the group.

### LFG / LFR party roles

MoP blocks dungeon finder join until every party member has a **party role** set
(tank / healer / dps). Bots now set that from their active specialization as soon
as they are grouped, and still auto-accept the LFG role check + ready proposal.

When a real player queues (solo or with bots) and the dungeon forms, that player
is preferred as **LFG group leader** so bots auto-follow them like a normal party.

Queue needs a workable mix (at least one tank + healer for normal dungeons). All-DPS
parties will fail the role check with wrong roles.

**LFG with bots:** set `Playerbots.RandomBotJoinLfg = 1` so ungrouped bots fill
your dungeon finder queue (console logs each join). Bot tanks are skipped when
you queue as tank; bot healers are skipped when you queue as healer. You can
still invite bots to your party — grouped bots answer the role check and ready
check. Bot-only LFG groups are ejected back to the open world.

Init also teaches level-gated armor proficiency (mail at 40 for hunter/shaman,
plate at 40 for warrior/paladin, etc.) and gears by **RequiredLevel** near the
bot’s level (so a level 90 no longer gets ~70 ilvl from the old ItemLevel cap).

Examples:

```
.playerbots init
.playerbots init self enhancement
.playerbots init self moonkin
.playerbots init self feral
.playerbots init self fury rare
.playerbots init rare self fury
.playerbots init Arix elemental
.playerbots init all dps
```

### `.playerbots self`

Attaches AI to your logged-in character **without** replacing the client session:

- You keep WASD / jump / camera until you turn walk on.
- AI picks combat targets and casts class filler / Wave-1 rotation spells when you are in range with LoS.
- `nc +walk` or `co +walk` (either one; `-walk` turns it off) lets the bot path. It takes the character to loot a nearby corpse, to its combat target (tanks peel onto the mob hitting the party), and out of bad ground (`co +avoid aoe`). While it is doing none of those, you move freely. It does not follow, wander, or run off to quests. Targeting a mob out of combat does not pull; whisper `attack` (or start the fight) when you want it to engage.
- Toggle again, or `.playerbots self off`, to detach.

Useful for testing rotations and for `.playerbots init` gearing yourself.

---

## Chat orders (whisper or party/raid)

Send these as the message text (case-insensitive).

| Order | What it does |
| --- | --- |
| `help` | Whisper back the order list. |
| `stay` | Hold position (no follow/wander). Self-bot: no-op (you move). |
| `follow` / `come` | Resume following the group leader. Self-bot: no-op. |
| `flee` | Clear combat orders and teleport to the issuer. Self-bot: no-op. Ranged bots also kite in combat when too close (config `Playerbots.Flee`). |
| `leave` | Leave the current group. Self-bot: ignored. |
| `summon` | Teleport the bot to the issuer. Self-bot: ignored. |
| `grind` | Aggressive; pick nearest attackable hostiles. A bot on its own skips elites, mobs more than 2 levels above it, mobs another player has tagged, and mobs with 2 or more hostile mobs within 10 yards. |
| `reset` | Clear stay/passive/grind/forced target, stop attack/casts. |
| `passive` | Do not assist or pull; still fight back if attacked. |
| `aggressive` / `aggro` | Resume normal assist behaviour. |
| `attack` | Attack the **issuer’s** current target. |
| `tank attack` | Tank-spec bots pull your target; other bots hold until a mob is actually hitting the party, then auto-assist (lowest-HP first). Use `passive` to stay out. |
| `pull` | Tank-spec bots: reach your target (or RTI mark), cast a ranged opener / taunt, then fight. |
| `rti` / `rti skull\|…` | Set which raid icon bots focus (default skull). Tanks auto-mark that icon on an unmarked pack mob in combat. |
| `dps attack` | Damage-role bots attack your target. |
| `maintenance` | Keep spec and gear; learn trainer/level spells and armor proficiencies, re-apply recommended talents and glyphs, riding + mounts, fill hunter Call Pet slots, put a bag (`Playerbots.Maintenance.BagEntry`, Royal Satchel by default) in every empty bag slot (one stays free for the PvP gear bag when the bot has none yet), enchant the equipped gear and fill empty sockets with the best enchants/gems for the spec (`Playerbots.Maintenance.Enchants`, `.Gems`; an enchant is only replaced by a better one, never on alts), repair. Alt bots skip parts disabled by `Playerbots.AltMaintenance.*`. Off with `Playerbots.Maintenance.Command = 0`. |
| `autogear` | Upgrade worn PvE gear for the bot's current spec: a slot changes only for a better piece by the spec's stat weights (stats, sockets as the best gem, weapon DPS for physical specs, hit/expertise/spell hit caps and haste soft caps from the bot's own ratings; `Playerbots.AutoGear.StatWeights = 0` scores by item level instead), and the old piece goes to the bags (full bags keep it). Capped by `Playerbots.AutoGear.QualityLimit` / `ItemLevelLimit`. Not in combat. |
| `autogear reset` | Destroy worn gear and regear every slot from scratch with the best weighted piece (re-rolls the PvP set too). Combines with the options below: `autogear reset green`, `autogear reset 450`, `autogear reset match`. |
| `autogear <quality>` | Cap quality: `white`/`common`, `green`/`uncommon`, `blue`/`rare`, `purple`/`epic`, `orange`/`legendary` (never above the config limit). |
| `autogear <ilvl>` | Cap item level, e.g. `autogear 450` (clamped to `ItemLevelLimit` when non-zero). Numbers 0–5 are rejected as qualities. |
| `autogear match` | Cap item level at the issuer's average equipped item level (filled slots only). |
| `equip upgrades` / `equip upgrade` | Equip every bag item that beats what the bot wears (same rule as a Need roll: usable, own armor type, 2% better by the spec's stat weights) and say what was equipped. Works on alts too. Random bots also do it on their own (`Playerbots.AutoEquip.*`). |
| `debug` / `debug on` / `debug off` | Bot says combat actions in chat (`Combat: Casting Arcane Shot`). Also `co +debug`. |
| `eat` / `drink` / `food` | Sit and use bag food/drink (or fallback regen) until nearly full. Self-bots: AI will not stand you up or interrupt clicked food/drink; regen continues past the start threshold. |
| `heal` | Healer-only shortcut: strict heal mode (same as `co +heal`). |
| `healer dps` | Healer-only shortcut: `co +healer dps`. |
| `save mana` / `save mana off` | Healer-only shortcut: `co +save mana` / `co -save mana`. |
| `go` / `go here` | Walk to you (or your selected unit) on the same map. |
| `go x y z` / `go x;y;z` | Walk to coordinates on the bot’s current map (path-checked). |
| `go <name>` | Walk to a saved position (see `position`). |
| `position save <name>` | Store the bot’s current XYZ under `<name>`. |
| `position` / `position ?` | List saved position names. |
| `position go <name>` | Same as `go <name>`. |
| `sell` / `sell junk` | Walk to a nearby vendor (or same-map vendor hub) and sell gray junk; also repairs if the NPC can. Idle bots do this opportunistically. |
| `sell all` | Same path, but also vendor-dumps unbound greens+ (soulbound/quest/usable gear kept). Alt bots (your own characters) only ever sell more than grey junk on this order. |
| `mount` / `dismount` | Force mount/dismount. Bots also **auto-mount when the master mounts**, matching ground vs flying vs swift flying, and dismount when the master does (or in combat). |
| `mount prefer <spellId>` | Remember a preferred ground or flying mount spell for this bot (`playerbots_preferred_mounts`). |
| `mount prefer clear` | Clear preferred mounts for this bot. |
| `gossip` / `gossip <n>` | List or select a gossip menu option on a nearby NPC. |
| `quests` / `accept` / `turn in` | Accept/turn-in nearby (walks in), with reward-choice AI. With `nc +quests`, also travels to same-map objectives. |
| `quests all` | Whisper the quest log (AC `ListQuestsAction`): in-progress quests as links with their objectives (`3/8 Kobold Vermin`), then completed ones, then `Total: n / 25 (incompleted: a, completed: b)`. |
| `quests incompleted` / `quests in` | Only the quests in progress, then the total. |
| `quests completed` / `quests co` | Only the quests ready to turn in, then the total. |
| `quests summary` | Only the total. (AC's bare `quests` is this; here bare `quests` stays accept / turn in.) |

Grouped bots on the `follow` pack (`-quests,-grind`) do **not** path to givers/objectives alone. When the master accepts a quest, eligible bots on the same map auto-add it to their quest log so they share progress while staying in formation. When the master turns a quest in, every bot on the same map that has the quest turns it in too, done with its own objectives or not, as on AzerothCore (reward picked like `quests`), so the next quest of a chain opens for them. Only a full bag, or a daily/weekly limit, stops it. A bot that cannot follow whispers why: `Can't take [quest]: my quest log is full / my level is too low / I haven't done the quest before it / no room in my bags for its item`, or `Can't turn in [quest]: no room in my bags for the reward / I've reached the limit for this quest`. Bots already done with a quest, or of another class or race, stay silent.

Travel is cancelled by combat, `follow`, `stay`, `flee`, `summon`, or `reset`. Arrival resumes follow when `nc +follow` is on. Same-map only (no TravelNode / portals yet).

### Combat / non-combat strategies (`co` / `nc`)

Strategies are **role-gated** from the bot's current specialization:

| Role | Combat (`co`) strategies |
| --- | --- |
| **Tank** | `tank` (peel + hold threat), `tank assist`, `dps` (tank plays as DPS / low threat) |
| **Healer** | `heal` (strict heal), `healer dps`, `save mana`, `wait for attack` (optional) |
| **DPS** | `dps`, `dps assist` (party assist; default on), `threat`, `wait for attack` (default on — delay open) |
| **All** | `passive`, `grind`, `walk` (self-bot movement; see below), `debug` (say casts in chat) |

| Non-combat (`nc`) | Effect |
| --- | --- |
| `food` | Auto sit + regen HP/mana when low (default on) |
| `follow` / `stay` | Follow leader or hold position |
| `loot` | Loot corpses |
| `quests` | Open-world accept/turn-in + same-map objective travel (default on for ungrouped random bots with `+grind`; cleared by `follow` pack). Grouped bots still mirror the master’s accepts into their logs while following. A bot on its own only takes quests it can do alone: not grey, at most 3 levels above it, not repeatable or a holiday quest, and not a group, dungeon, raid, PvP, scenario or legendary quest; with fewer than 2 free log slots it drops the ones that no longer qualify (a quest ready to hand in is kept). |
| `passive` / `grind` | Same shared flags |
| `walk` | Self-bot only. One switch on both `nc` and `co`: the bot paths to loot, to the right target, and out of ground hazards, then gives movement back while idle. Default off. |

Chat shortcuts rewrite strategy packs like AzerothCore (not just one bool):

| Shortcut | Pack (approx.) |
| --- | --- |
| `follow` | NC `+follow,-passive,-grind`; combat `-stay,-passive,-grind` |
| `stay` | NC/combat `+stay,-passive` (combat also `-follow`) |
| `flee` | both `+follow,-stay,+passive` then run to master |
| `grind` | NC `+grind,-passive,-stay` (+ combat grind) |
| `passive` / `aggressive` | `+passive` / `-passive` on both engines |
| `reset` | role-default strategy sets |

Wrong-role strategies are rejected (`!healer dps(wrong role)`) so `/p co +healer dps` only changes healers.

```
/w BotName co ?
/w Yourself co +healer dps
/p @heal co +healer dps
/p @tank co +tank
/p @dps co +threat
/p @dps co -dps assist
/p nc +food
```

Bots always whisper their `co:` and `nc:` state back.

Default on attach/init: tanks `+tank +tank assist`, healers `+heal +save mana`, DPS `+dps +dps assist +threat`, everyone `+food +follow +loot`. `walk` is off.

### Self-bot walk (`nc +walk` / `co +walk`)

Only changes a character with `.playerbots self` on. Socket bots already move.

```
/w YourName nc +walk
/w YourName co -walk
```

`+walk` on either `nc` or `co` turns it on for both; `-walk` turns it off. While it is on:

- Out of combat the bot walks to a lootable corpse within 25 yards (needs `nc +loot`, which is already the default) and loots it.
- In combat it walks into melee, or out to cast range, using the same target rules as a normal bot. Tanks peel a mob off a party member and run to it. Once it is in position and not dodging, you get the keys back, so a tank can still move the boss.
- `co +avoid aoe` (default on) steps out of damaging ground effects. Tanks still sidestep the way a normal tank bot does.
- Whisper `attack` with a mob selected to send it in. Simply selecting a mob out of combat does not.

It does not follow the leader, wander, sell, or travel to quests. Those would hold the keys the whole time. `reset` or `-walk` gives movement back immediately.


### Party role filters

Prefix an order with a filter so only matching bots react (party/raid):

| Filter | Who reacts |
| --- | --- |
| `@tank …` | Tank-spec bots |
| `@dps …` | Damage-spec bots |
| `@heal …` / `@healer …` | Healer-spec bots |
| `@ranged …` | Hunter / priest / mage / warlock / Elemental / Balance (non-tank) |

Examples:

```
/w BotName stay
/p follow
/p attack
/p @tank attack
/p @dps follow
/r grind
```

---

## `co` / `nc` strategies

AzerothCore-style combat (`co`) and non-combat (`nc`) strategy toggles are
supported (`food`, `save mana`, `healer dps`, `heal`, `follow`, `stay`, `loot`,
`grind`, `passive`, plus combat `aoe`, `boost`, `cc`, `avoid aoe`, `threat`,
`wait for attack`, role packs).

Full AC strategy engine features not yet ported (RTSC, raid strats, `ll`, etc.)
remain tracked in `PORTING.md`.

Closest equivalents for older one-shot orders:

| AC-style idea | Use instead |
| --- | --- |
| Stay put | `stay` or `nc +stay` |
| Follow master | `follow` or `nc +follow` |
| Attack target | `attack` / `tank attack` / `dps attack` |
| Attack anything nearby | `grind` or `co +grind` |
| Stop assisting | `passive` or `co +passive` |
| Resume assist | `aggressive` or `co -passive` |
| Clear bot state | `reset` |
| Re-gear | `autogear` / `autogear reset` or `.playerbots init` |
| Spells / talents refresh | `maintenance` or `.playerbots init`; random bots do the spell, talent, glyph and riding part on their own at each level-up (`Playerbots.LevelUp.Maintenance`) |
| Eat / drink | `eat` / `drink` or `nc +food` |
| Strict healer / healer DPS | `co +heal` / `co +healer dps` |
| Conserve healer mana | `co +save mana` |
| Single-target only | `co -aoe` |
| Hold burst trinkets/racials | `co -boost` |
| Enable crowd control | `co +cc` |
| Disable ground AoE dodge | `co -avoid aoe` |
| Walk to point / master | `go` / `go x y z` / `position save\|go <name>` |
| Sell junk / greens | `sell` / `sell junk` / `sell all` |
| Mount / dismount | `mount` / `dismount` / `mount prefer` |
| Gossip | `gossip` / `gossip <n>` |
| Nearby / auto quest | `quests` / `accept` / `turn in` / `nc +quests` |

---

## Quick start

1. Enable the module in `playerbots.conf` (`Playerbots.Enable = 1`).
2. `.playerbots add SomeOfflineChar` — or let random bots spawn from config.
3. Invite bots, then `/p follow` or `/p attack` with a mob selected.
4. Optional: `.playerbots self` on your own character to test casting while you move.
5. `.playerbots init` after leveling to refresh gear/spec (use `enhancement` / `feral` / `moonkin` when you need a specific hybrid DPS tree).

See `README.md` for build/config and `PORTING.md` for port status and backlog.
