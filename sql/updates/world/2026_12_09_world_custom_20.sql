-- One Last Grasp (32412, Horde, Dalaran scenario map 1106): the quest needs "Escape Dalaran Credit" (68635), which
-- nothing gave. Area trigger 8861 (AreaTrigger.dbc, map 1106) already runs SmartTrigger but had no rows.
-- Rows from Legends of Azeroth Pandaria 5.4.8 (GPL v2, world DB of 2024-07-22): on entering the trigger, kill
-- credit 68635, then teleport to Silvermoon City. Both event (46 AREATRIGGER_ONTRIGGER, 61 LINK) and both actions
-- (33 CALL_KILLEDMONSTER, 62 TELEPORT) mean the same in SkyFire's SmartAI. Safe to run twice.
DELETE FROM `areatrigger_scripts` WHERE `entry` = 8861;
INSERT INTO `areatrigger_scripts` (`entry`, `ScriptName`) VALUES (8861, 'SmartTrigger');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 8861 AND `source_type` = 2;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(8861, 2, 0, 1, 46, 0, 100, 0, 0, 0, 0, 0, 0, 33, 68635, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Escape Dalaran - On Trigger - Kill Credit Escape Dalaran Credit'),
(8861, 2, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 62, 530, 0, 0, 0, 0, 0, 7, 0, 0, 0, 9816.75, -7264.01, 26.2143, 0.700759, 'Escape Dalaran - Linked - Teleport to Silvermoon City');
