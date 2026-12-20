-- B112 (#828): SmartAI GAME_EVENT_START/END (68/69) rows that still use TrinityCore 3.3.5
-- game_event ids. On SkyFire those ids are different events, so the rows fired at the
-- wrong time (25451 despawned when the Darkmoon Deathmatch ended, which also triggered the
-- world thread deadlock). The 3.3.5 events they belong to don't exist here:
--   65 Perry Gatner, 67/68/69 AT Event Triggers, 83 Warsong Hold Invasion, 84 AT ValKyr invasion.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND (
       (`entryorguid` = 19270 AND `id` = 0  AND `event_type` = 68 AND `event_param1` = 65) -- Shattrath Saul (SkyFire 65: Call to Arms: Battle for Gilneas)
    OR (`entryorguid` = 35501 AND `id` = 8  AND `event_type` = 68 AND `event_param1` = 67) -- Herald Beluus (SkyFire 67: Arena Season 9)
    OR (`entryorguid` = 35501 AND `id` = 9  AND `event_type` = 68 AND `event_param1` = 68) -- Herald Beluus (SkyFire 68: Arena Season 10)
    OR (`entryorguid` = 35501 AND `id` = 10 AND `event_type` = 68 AND `event_param1` = 69) -- Herald Beluus (SkyFire 69: Arena Season 11)
    OR (`entryorguid` = 25451 AND `id` = 11 AND `event_type` = 69 AND `event_param1` = 83) -- Nerub'ar Sky Darkener (SkyFire 83: Darkmoon Deathmatch)
    OR (`entryorguid` = 34102 AND `id` = 13 AND `event_type` = 69 AND `event_param1` = 84) -- Argent Confessor Paletress (SkyFire 84: Arena Season 15)
);
