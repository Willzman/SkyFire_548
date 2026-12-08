# Quest gap fill: summary (2026-12-08)

Quests in `world_dev` with no starter, no ender or neither, filled from TrinityCore's world DB and Questie's MoP data (data only). Pull requests: #508 (Pandaria), #509 (Outland and Northrend), #510 (Kalimdor, Eastern Kingdoms and Cataclysm zones, plus these reports). Scripts: `skyfire_port_plan/tools/questgap/` in the workspace.

## Numbers

| | |
|---|---|
| Quests missing a starter, an ender or both (not unused) | 453 |
| Skipped as unused (`quest-gaps-unused.csv`) | 5,659 |
| Rows added | 196, for 187 quests |
| Quests now with both a starter and an ender | 94 |
| Quests still missing something (`quest-gaps-remaining.csv`) | 359 |
| ... of which blocked on an unspawned or missing giver | 203 |
| ... of which a source has a giver that was held back or rejected | 27 |
| ... of which no source has anything | 129 |
| Conflicts logged (`quest-gaps-conflicts.csv`) | 26 |

## Rows added, by source

| Source | Rows | Quests |
|---|---|---|
| TrinityCore TDB 12.1.0 | 137 | 133 |
| TrinityCore TDB 4.4.2 | 42 | 42 |
| Questie (MoP data, 11.38.0) | 17 | 16 |

TrinityCore TDB 3.3.5 was read too; links only it has are pre-Cataclysm and were held back as likely removed. When more than one source had the same giver, the row comment in the SQL names them all.

## By batch

| Batch | Quests | SQL |
|---|---|---|
| pandaria | 109 | `sql/pending_updates/world/quest_gap_fill_pandaria.sql` (#508) |
| outland northrend | 26 | `sql/pending_updates/world/quest_gap_fill_outland_northrend.sql` (#509) |
| kalimdor eastern kingdoms | 52 | `sql/pending_updates/world/quest_gap_fill_kalimdor_eastern_kingdoms.sql` (#510) |

## How candidates were checked

- Same quest title in the source as in our `quest_template` (IDs get reused). One mismatch: 7507 Foror's Compendium, where TrinityCore 12.1.0 has Nostro's Compendium; rejected.
- The giver exists in `creature_template` / `gameobject_template` with the same name as in the source.
- A gameobject giver is type 2 (quest giver); the core logs an error for any other type.
- The giver has at least one spawn. Givers without one are in `quest-giver-unspawned.csv` with the source's location (TrinityCore: map and coordinates; Questie: zone and map %); no spawns were invented.
- Creature givers without the quest giver flag got it (`npcflag | 2`).
- A starter whose giver only spawns during one game event would go to `game_event_*_quest` (none needed); holiday quests whose giver is spawned all year were held back. Enders are always static.
- TrinityCore: TDB 12.1.0 first for MoP quests, TDB 4.4.2 first for older ones. TrinityCore and Questie never named different givers for the same quest, so the zone/level tie-break was never needed.

## Conflicts

All 26 are quests where only Questie has a starter and TrinityCore 4.4.2 / 12.1.0 have the quest with an ender but no starter (it may have been removed there):

- 9025 Morgan's Discovery (Seasonal): held back: holiday quest, giver spawned all year
- 9027 Tracing the Source (Seasonal): held back: holiday quest, giver spawned all year
- 13240 Timear Foresees Centrifuge Constructs in your Future! (The Oculus): held back: rotating daily with no pool
- 13241 Timear Foresees Ymirjar Berserkers in your Future! (Utgarde Pinnacle): held back: rotating daily with no pool
- 13243 Timear Foresees Infinite Agents in your Future! (The Culling of Stratholme): held back: rotating daily with no pool
- 13244 Timear Foresees Titanium Vanguards in your Future! (Halls of Lightning): held back: rotating daily with no pool
- 13245 Proof of Demise: Ingvar the Plunderer (Utgarde Keep): held back: rotating daily with no pool
- 13246 Proof of Demise: Keristrasza (The Nexus): held back: rotating daily with no pool
- 13247 Proof of Demise: Ley-Guardian Eregos (The Oculus): held back: rotating daily with no pool
- 13248 Proof of Demise: King Ymiron (Utgarde Pinnacle): held back: rotating daily with no pool
- 13249 Proof of Demise: The Prophet Tharon'ja (Drak'Tharon Keep): held back: rotating daily with no pool
- 13250 Proof of Demise: Gal'darah (Gundrak): held back: rotating daily with no pool
- 13251 Proof of Demise: Mal'Ganis (The Culling of Stratholme): held back: rotating daily with no pool
- 13252 Proof of Demise: Sjonnir The Ironshaper (Halls of Stone): held back: rotating daily with no pool
- 13253 Proof of Demise: Loken (Halls of Lightning): held back: rotating daily with no pool
- 13254 Proof of Demise: Anub'arak (Azjol-Nerub): held back: rotating daily with no pool
- 13255 Proof of Demise: Herald Volazj (Ahn'kahet: The Old Kingdom): held back: rotating daily with no pool
- 13256 Proof of Demise: Cyanigosa (The Violet Hold): held back: rotating daily with no pool
- 13820 The Blastbolt Brothers (Tournament): questie (only source with a starter)
- 14199 Proof of Demise: The Black Knight (Trial of the Champion): held back: rotating daily with no pool
- 27637 Just You and Mathias (Twilight Highlands): questie (only source with a starter)
- 27639 Just You and Garona (Twilight Highlands): questie (only source with a starter)
- 31572 On The Mend (Battle Pets): questie (only source with a starter)
- 31586 On The Mend (Battle Pets): questie (only source with a starter)
- 31587 Got one! (Battle Pets): questie (only source with a starter)
- 32861 Cloak of Virtue (Legendary): questie (only source with a starter)

The 17 Wrath heroic dailies are held back: `world_dev` has no `pool_quest` rotation for them, so a static starter would offer all of them at once. Their enders were added. See `QUEST_GAP_QUESTIONS.md`.

## Still without a source

129 quests have nothing in any source. Biggest groups: The Steam Pools 19, Jewelcrafting 12, (none) 10, Warlock 9, Isle of Quel'Danas 7, Special 7, Isle of Thunder 5, Seasonal 5.
