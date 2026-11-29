-- Storm Peaks, Thrusting Hodir's Spear (13003): the Wild Wyrm fight (30275), from TrinityCore 3.3.5.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_wild_wyrm' WHERE `entry` = 30275;

DELETE FROM `spell_script_names` WHERE `spell_id` IN (56672, 56689, 56690, 56705, 60533, 60586, 60587, 60596, 60776, 60864);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(56672, 'spell_player_mount_wyrm'),
(56689, 'spell_grip'),
(56690, 'spell_wyrm_loosen_grip'),
(60586, 'spell_wyrm_loosen_grip'),
(56705, 'spell_claw_swipe_check'),
(60533, 'spell_grab_on'),
(60587, 'spell_fatal_strike'),
(60596, 'spell_low_health_trigger'),
(60776, 'spell_jaws_of_death_claw_swipe_pct_damage'),
(60864, 'spell_jaws_of_death_claw_swipe_pct_damage');

DELETE FROM `creature_text` WHERE `entry` = 30275;
INSERT INTO `creature_text` (`entry`, `groupid`, `id`, `text`, `type`, `language`, `probability`, `emote`, `duration`, `sound`, `comment`) VALUES
(30275, 0, 0, '%s swipes at you with his claws!', 42, 0, 100, 0, 0, 0, 'Wild Wyrm - SAY_SWIPE'),
(30275, 1, 0, 'DODGED!', 42, 0, 100, 0, 0, 0, 'Wild Wyrm - SAY_DODGED'),
(30275, 2, 0, '%s shrieks in pain and twists around, grabbing you with his mouth!', 42, 0, 100, 0, 0, 0, 'Wild Wyrm - SAY_PHASE_2'),
(30275, 3, 0, 'Your Grip is Failing!', 42, 0, 100, 0, 0, 0, 'Wild Wyrm - SAY_GRIP_WARN'),
(30275, 4, 0, 'FATAL STRIKE MISSED! KEEP PRYING!', 42, 0, 100, 0, 0, 0, 'Wild Wyrm - SAY_STRIKE_MISS');

-- The path the wyrm flies with the player hanging on
DELETE FROM `waypoint_data` WHERE `id` = 2422000;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `delay`, `move_flag`, `action`, `action_chance`, `wpguid`) VALUES
(2422000, 1, 7323.32, -2434.55, 785.073, 0, 0, 1, 0, 100, 0),
(2422000, 2, 7323.31, -2434.54, 785.056, 0, 0, 1, 0, 100, 0),
(2422000, 3, 7323.3, -2434.53, 785.038, 0, 0, 1, 0, 100, 0),
(2422000, 4, 7335.6, -2376.98, 812.438, 0, 0, 1, 0, 100, 0),
(2422000, 5, 7325.24, -2359.83, 825.416, 0, 0, 1, 0, 100, 0),
(2422000, 6, 7325.25, -2359.81, 825.404, 0, 0, 1, 0, 100, 0),
(2422000, 7, 7238.4, -2307.87, 926.405, 0, 0, 1, 0, 100, 0),
(2422000, 8, 7441.65, -1691.34, 1315.96, 0, 0, 1, 0, 100, 0),
(2422000, 9, 7441.65, -1691.34, 1315.96, 0, 0, 1, 0, 100, 0),
(2422000, 10, 7441.65, -1691.34, 1315.96, 0, 0, 1, 0, 100, 0);

-- Spear of Hodir and Fight Wyrm only work on a Wild Wyrm
DELETE FROM `conditions` WHERE (`SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 56673) OR (`SourceTypeOrReferenceId` = 17 AND `SourceEntry` = 56671);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 56673, 0, 0, 31, 0, 3, 30275, 0, 0, 0, 0, '', 'Fight Wyrm hits the Wild Wyrm'),
(17, 0, 56671, 0, 0, 31, 1, 3, 30275, 0, 0, 0, 0, '', 'Spear of Hodir needs a Wild Wyrm as its target');
