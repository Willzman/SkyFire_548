-- SmartAI from TrinityCore 3.3.5 (TDB_full_world_335.26091_2026_09_09), taken after the Cata Classic import for creatures this core leaves unscripted, second pass (issue #331):
-- 1 creature scripts and 0 single-spawn scripts, 14 rows, 0 timed action lists.
-- Translated row by row; see skyfire_port_plan/tools/dbcompare/s5_tc_smart_scripts.py. TrinityCore world DB, GPL v2.
-- Safe to run twice.

-- Scripts. A script is only added while that creature, spawn or action list still has no rows.
DROP TEMPORARY TABLE IF EXISTS `tmp_s5_smart`;
CREATE TEMPORARY TABLE `tmp_s5_smart` LIKE `smart_scripts`;
INSERT INTO `tmp_s5_smart` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28039,0,0,1,19,0,100,0,12596,0,0,0,0,116,51506,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Pa\'Troll - Invoker Cast Clear Patrol Quests'),
(28039,0,1,0,61,0,100,0,0,0,0,0,0,116,51509,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Pa\'Troll - Invoker Cast Clear Patrol Quests II'),
(28039,0,2,5,19,0,100,0,12587,0,0,0,0,116,51573,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Troll Patrol - Invoker Cast On Patrol'),
(28039,0,3,5,19,0,100,0,12501,0,0,0,0,116,51573,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Troll Patrol - Invoker Cast On Patrol'),
(28039,0,4,5,19,0,100,0,12563,0,0,0,0,116,51573,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Troll Patrol - Invoker Cast On Patrol'),
(28039,0,5,6,61,0,100,0,0,0,0,0,0,116,53712,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Troll Patrol - Invoker Cast Clear DAILY Patrol SUBQuests 00'),
(28039,0,6,7,61,0,100,0,0,0,0,0,0,116,53713,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Troll Patrol - Invoker Cast Clear DAILY Patrol SUBQuests 01'),
(28039,0,7,8,61,0,100,0,0,0,0,0,0,116,53715,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Troll Patrol - Invoker Cast Clear DAILY Patrol SUBQuests 02'),
(28039,0,8,9,61,0,100,0,0,0,0,0,0,116,53716,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Troll Patrol - Invoker Cast Clear DAILY Patrol SUBQuests 03'),
(28039,0,9,0,61,0,100,0,0,0,0,0,0,116,53707,2,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Accept Troll Patrol - Invoker Cast On Patrol Heartbeat Script'),
(28039,0,10,0,20,0,100,0,12587,0,0,0,0,28,51573,0,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Reward Congratulations - Remove Aura On Patrol'),
(28039,0,11,0,20,0,100,0,12563,0,0,0,0,28,53707,0,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Reward Troll Patrol - Remove Aura On Patrol Heartbeat Script'),
(28039,0,12,0,20,0,100,0,12501,0,0,0,0,28,53707,0,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Reward Troll Patrol - Remove Aura On Patrol Heartbeat Script'),
(28039,0,13,0,20,0,100,0,12604,0,0,0,0,28,53707,0,0,0,0,0,7,0,0,0,0,0,0,0,'Commander Kunz - On Quest Reward Troll Patrol - Remove Aura On Patrol Heartbeat Script');
DELETE t FROM `tmp_s5_smart` t JOIN (SELECT DISTINCT `entryorguid`, `source_type` FROM `smart_scripts`) x ON x.`entryorguid` = t.`entryorguid` AND x.`source_type` = t.`source_type`;
INSERT INTO `smart_scripts` SELECT * FROM `tmp_s5_smart`;
DROP TEMPORARY TABLE `tmp_s5_smart`;

-- Switch the scripts on
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `AIName` = '' AND `ScriptName` = '' AND `entry` IN (28039);
