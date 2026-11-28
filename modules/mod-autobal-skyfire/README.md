# mod-autobal-skyfire

Auto-balance module for the [SkyFire 5.4.8 fork](https://github.com/Willzman/SkyFire_548).
It scales the **health** of hostile creatures in dungeons, raids and scenarios
to the number of players inside the instance. Nothing else changes: damage,
mana, loot and XP stay as they are.

```
multiplier = players in the instance / instance size
```

clamped between a floor (per kind of instance) and 1. Two players in a
5-player dungeon give creatures 40% of their health; a full group gets 100%.

## Install

The fork discovers modules in `modules/` automatically. Clone this repository
there under its own name (the folder name sets the loader function):

```sh
cd SkyFire_548/modules
git clone https://github.com/Willzman/mod-autobal-skyfire.git mod-autobal-skyfire
```

Re-run CMake, build and install. `autobalance.conf.dist` is installed next to
`worldserver.conf`; copy it to `autobalance.conf` to change settings.

## How it works

- Every player in a scaled instance checks the creatures within
  `AutoBalance.ScanRadius` yards once per `AutoBalance.ScanInterval` ms and
  gives each one the multiplier the instance's player count calls for.
  This runs on the map's own update thread (`PlayerScript::OnUpdate`).
- A creature hit before any scan reached it is scaled before the damage lands
  (`UnitScript::OnDamage`).
- The multiplier is a `TOTAL_PCT` health modifier, so it survives stat
  updates, evade resets and respawns and stacks with health auras. The
  creature's health percentage is kept when the multiplier changes.
- When a player joins or leaves, creatures out of combat are rescaled at
  once. Creatures already in a fight keep their health pool until it ends,
  unless `AutoBalance.RescaleInCombat = 1`.
- Not scaled: pets, totems, triggers, anything a player owns, charms or
  summoned, and creatures friendly to the player (escorts, quest NPCs).
  A creature that turns hostile later is scaled from then on.
- Players are told in chat: on entering, `AutoBalance enabled: enemy health
  is 40% (2 of 5 players).`; when someone joins or leaves, everyone inside
  gets `AutoBalance: A player joined; enemy health is now 60% (3 of 5
  players).` (plus a note, when they are fighting, that their current
  enemies keep their health until the fight ends).
- GMs with `.gm on` don't count; a GM alone counts as one player.
  Playerbots count like players.

## Config (`autobalance.conf`)

| Option | Default | Meaning |
|---|---|---|
| `AutoBalance.Enable` | 1 | Module on/off |
| `AutoBalance.Dungeons` / `Raids` / `Scenarios` | 1 / 1 / 1 | Which kinds of instance are scaled |
| `AutoBalance.Dungeon.MinHealthMultiplier` | 0.2 | Floor for dungeons |
| `AutoBalance.Raid.MinHealthMultiplier` | 0.1 | Floor for raids |
| `AutoBalance.Scenario.MinHealthMultiplier` | 0.34 | Floor for scenarios |
| `AutoBalance.RescaleInCombat` | 0 | Rescale creatures mid-fight when the player count changes |
| `AutoBalance.Announce` | 1 | Chat message on entering a scaled instance, and to everyone inside when a player joins or leaves |
| `AutoBalance.ScanInterval` | 1000 | Milliseconds between each player's checks (min 250) |
| `AutoBalance.ScanRadius` | 150 | Yards checked around each player (30–500) |

## GM commands

- `.autobalance info`: the instance's player count, size and multiplier, and
  for a selected creature its applied multiplier and health.
- `.autobalance reload`: re-read `autobalance.conf`.

## License

GPL v3, like SkyFire. Written for this fork; no code taken from other
auto-balance modules.
