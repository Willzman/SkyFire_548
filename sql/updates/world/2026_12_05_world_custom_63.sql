-- The Mission (29548): Sky Admiral Rogers' gossip on the Skyfire gives the
-- credit (issue #434). The script made the player cast 131057 (The Mission
-- Scene - JF, kill credit 66292), but spell_area allows 131057 only in
-- Garrosh'ar Point (area 5853, where it autocasts the phase aura), so the cast
-- failed on the Skyfire with SPELL_FAILED_INCORRECT_AREA. The script now gives
-- the credit itself, then teleports the player to the Jade Forest as before.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66292 AND `source_type` = 0 AND `id` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66292, 0, 1, 2, 61, 0, 100, 0, 0, 0, 0, 0, 0, 33, 66292, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Sky Admiral Rogers - On linked - Quest credit (The Mission)');
