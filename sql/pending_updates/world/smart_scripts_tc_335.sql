-- Roanauk Icemist (26654) and Under-King Anub'et'kan (26608), the cage scene at Icemist Village: our three rows for
-- Roanauk only had his idle casts, and Anub'et'kan never came down. TrinityCore's whole chain replaces them.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 26654 AND `source_type` = 0;
DELETE FROM `creature_text` WHERE `entry` = 26654;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 188463 AND `source_type` = 1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188463,1,0,1,70,0,100,0,2,0,0,0,0,45,1,1,0,0,0,0,19,26654,0,0,0,0,0,0,'Anub''ar Mechanism - On State Changed - Set Data on Roanauk Icemist'),
(188463,1,1,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Anub''ar Mechanism - On State Changed - Despawn');
UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI' WHERE `entry` = 188463 AND `ScriptName` = '';

-- SmartAI from TrinityCore 3.3.5 (TDB_full_world_335.26091_2026_09_09), taken after the Cata Classic import for creatures this core leaves unscripted (S5):
-- 3 creature scripts and 1 single-spawn scripts, 68 rows, 6 timed action lists.
-- Translated row by row; see skyfire_port_plan/tools/dbcompare/s5_tc_smart_scripts.py. TrinityCore world DB, GPL v2.
-- Safe to run twice.

-- Scripts. A script is only added while that creature, spawn or action list still has no rows.
DROP TEMPORARY TABLE IF EXISTS `tmp_s5_smart`;
CREATE TEMPORARY TABLE `tmp_s5_smart` LIKE `smart_scripts`;
INSERT INTO `tmp_s5_smart` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-8317002,0,0,0,38,0,100,0,2,2,0,0,0,47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - On Data Set - Set Visible'),
(-8317002,0,1,0,38,0,100,0,1,1,0,0,0,53,1,14521601,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - On Data Set - Start WP'),
(-8317002,0,2,3,34,0,100,0,0,1,0,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.37561,'Baby Murloc - On Reached WP1 - Set Orientation'),
(-8317002,0,3,0,61,0,100,0,0,0,0,0,0,80,1815200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - On Respawn - Run Script'),
(-8317002,0,4,5,11,0,100,0,0,0,0,0,0,47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - On Respawn - Set Visible'),
(-8317002,0,5,0,61,0,100,0,0,0,0,0,0,17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - On Respawn - Set Emote State'),
(19656,0,1,0,11,0,100,0,0,0,0,0,0,80,1965602,2,0,0,0,0,1,0,0,0,0,0,0,0,'Invisible Location Trigger - On Just Summoned - Run Script'),
(26608,0,0,0,11,0,100,0,0,0,0,0,0,144,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Spawn - Set ImmunePC'),
(26608,0,1,0,11,0,100,0,0,0,0,0,0,145,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Spawn - Set ImmuneNPC'),
(26608,0,2,0,1,0,100,0,0,0,25000,45000,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - OOC - Say Line 0'),
(26608,0,3,4,38,0,100,0,1,1,0,0,0,97,15,10,0,0,0,0,1,0,0,0,4088.68,2219.45,150.305,0,'Under-King Anub\'et\'kan - On Data Set - Jump to Position'),
(26608,0,4,5,61,0,100,0,0,0,0,0,0,80,2660800,2,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Data Set - Run Script'),
(26608,0,5,6,61,0,100,0,0,0,0,0,0,8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Data Set - Set Agressive'),
(26608,0,6,7,61,0,100,0,0,0,0,0,0,144,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Data Set - Remove ImmunePC'),
(26608,0,7,0,61,0,100,0,0,0,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Data Set - Remove ImmuneNPC'),
(26608,0,8,9,6,0,100,0,0,0,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Death  - Say Line 3'),
(26608,0,9,10,61,0,100,0,0,0,0,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Death  - Say Line 4'),
(26608,0,10,11,61,0,100,0,0,0,0,0,0,11,47400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Death  - Cast Summon Husk'),
(26608,0,11,12,61,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,9,26772,0,200,0,0,0,0,'Under-King Anub\'et\'kan - On Death  - Set Data on Icemist'),
(26608,0,12,13,61,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,19,26654,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Death  - Set Data on Roanauk Icemist'),
(26608,0,13,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - On Death - Despawn'),
(26654,0,0,0,38,0,100,1,1,1,0,0,0,80,2665400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - On Data Set 1 1 - Run Script'),
(26654,0,1,2,11,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,9,26656,0,200,0,0,0,0,'Roanauk Icemist - On Spawn - Set Data 1 1 on Anub\'ar Prison'),
(26654,0,2,3,61,0,100,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - On Spawn - Set Phase 1'),
(26654,0,3,4,61,0,100,0,0,0,0,0,0,11,47273,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - On Spawn - Cast Icemist\'s Prison'),
(26654,0,4,0,61,0,100,0,0,0,0,0,0,8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - On Spawn - Set Passive'),
(26654,0,5,0,1,1,100,0,5000,30000,120000,150000,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - OOC (Phase 1) - Say Line 0'),
(26654,0,6,0,40,0,100,0,1,213233,0,0,0,80,2665401,2,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - On Reached WP1 - Run Script'),
(26654,0,7,0,1,0,100,0,0,0,15000,35000,0,5,15,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - OOC - Play emote OneShotRoar'),
(26654,0,8,0,38,0,100,0,2,2,0,0,0,80,2665402,2,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - On Data Set - Despawn'),
(26654,0,9,0,4,0,100,0,0,0,0,0,0,11,47379,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - On Agro - Cast Icemist\'s Blessing'),
(26654,0,10,0,11,0,100,0,0,0,0,0,0,78,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - On Respawn - Reset Scripts'),
(1815200,9,0,0,0,0,100,0,0,0,0,0,0,11,32040,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - Script - Cast Scare Daggerfen'),
(1815200,9,1,0,0,0,100,0,0,0,0,0,0,17,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - Script - Set Emote State'),
(1815200,9,2,0,0,0,100,0,0,0,0,0,0,41,18000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - Script - Despawn'),
(1965602,9,0,0,0,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,10,8317002,18152,0,0,0,0,0,'Invisible Location Trigger Script - Respawn Baby Murloc #1'),
(1965602,9,1,0,0,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,10,8317002,18152,0,0,0,0,0,'Invisible Location Trigger Script - Respawn Baby Murloc #2'),
(1965602,9,2,0,0,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,10,8317002,18152,0,0,0,0,0,'Invisible Location Trigger Script - Respawn Baby Murloc #3'),
(1965602,9,3,0,0,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,10,8317002,18152,0,0,0,0,0,'Invisible Location Trigger Script - Respawn Baby Murloc #4'),
(1965602,9,4,0,0,0,100,0,3000,3000,0,0,0,45,1,1,0,0,0,0,10,8317002,18152,0,0,0,0,0,'Invisible Location Trigger Script - Respawn Baby Murloc #1'),
(1965602,9,5,0,0,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,10,8317002,18152,0,0,0,0,0,'Invisible Location Trigger Script - Respawn Baby Murloc #2'),
(1965602,9,6,0,0,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,10,8317002,18152,0,0,0,0,0,'Invisible Location Trigger Script - Respawn Baby Murloc #3'),
(1965602,9,7,0,0,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,10,8317002,18152,0,0,0,0,0,'Invisible Location Trigger Script - Respawn Baby Murloc #4'),
(2660800,9,0,0,0,0,100,0,6000,6000,0,0,0,101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Under-King Anub\'et\'kan - Script - Set Home Position'),
(2665400,9,0,0,0,0,100,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script - Say Line 1'),
(2665400,9,1,0,0,0,100,0,0,0,0,0,0,28,47273,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script - Remove Aura Icemist\'s Prison'),
(2665400,9,2,0,0,0,100,0,0,0,0,0,0,45,2,2,0,0,0,0,9,26656,0,200,0,0,0,0,'Roanauk Icemist - Script - Set Data 2 2 on Anub\'ar Prison'),
(2665400,9,3,0,0,0,100,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script - Set Phase 2'),
(2665400,9,4,0,0,0,100,0,0,0,0,0,0,53,0,213233,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script - Start WP'),
(2665401,9,0,0,0,0,100,0,2000,2000,0,0,0,101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 2'),
(2665401,9,1,0,0,0,100,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 2'),
(2665401,9,2,0,0,0,100,0,5000,5000,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 3'),
(2665401,9,3,0,0,0,100,0,4000,4000,0,0,0,1,1,0,0,0,0,0,19,26608,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 1 on Under-King Anub\'et\'kan'),
(2665401,9,4,0,0,0,100,0,4000,4000,0,0,0,11,47378,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Cast Glory of the Ancestors'),
(2665401,9,5,0,0,0,100,0,0,0,0,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 4'),
(2665401,9,6,0,0,0,100,0,7000,7000,0,0,0,11,47379,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Cast Icemist\'s Blessing'),
(2665401,9,7,0,0,0,100,0,0,0,0,0,0,1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 5'),
(2665401,9,8,0,0,0,100,0,5000,5000,0,0,0,1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 6'),
(2665401,9,9,0,0,0,100,0,4000,4000,0,0,0,1,2,0,0,0,0,0,19,26608,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 2 on Under-King Anub\'et\'kan'),
(2665401,9,10,0,0,0,100,0,5000,5000,0,0,0,1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 7'),
(2665401,9,11,0,0,0,100,0,2000,2000,0,0,0,45,1,1,0,0,0,0,19,26608,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Say Line 7'),
(2665401,9,12,0,0,0,100,0,5000,5000,0,0,0,144,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Remove ImmunePC'),
(2665401,9,13,0,0,0,100,0,0,0,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Remove ImmuneNPC'),
(2665401,9,14,0,0,0,100,0,0,0,0,0,0,101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Set Home Position'),
(2665401,9,15,0,0,0,100,0,0,0,0,0,0,8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Set Agressive'),
(2665401,9,16,0,0,0,100,0,0,0,0,0,0,49,0,0,0,0,0,0,19,26608,0,0,0,0,0,0,'Roanauk Icemist - Script 2 - Attack'),
(2665402,9,0,0,0,0,100,0,5000,5000,0,0,0,47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 3 - Set Invisible'),
(2665402,9,1,0,0,0,100,0,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Roanauk Icemist - Script 3 - Die');
DELETE t FROM `tmp_s5_smart` t JOIN (SELECT DISTINCT `entryorguid`, `source_type` FROM `smart_scripts`) x ON x.`entryorguid` = t.`entryorguid` AND x.`source_type` = t.`source_type`;
INSERT INTO `smart_scripts` SELECT * FROM `tmp_s5_smart`;
DROP TEMPORARY TABLE `tmp_s5_smart`;

-- Paths those scripts walk: 2 points on 2 paths (only added where the path id is still free)
INSERT IGNORE INTO `waypoints` (`entry`,`pointid`,`position_x`,`position_y`,`position_z`,`point_comment`) VALUES
(213233,1,4067.68,2214.18,151.956,''),
(14521601,1,1169.53,8146.21,19.4132,'');

-- Lines those scripts say: 16 rows in 13 text groups
INSERT IGNORE INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(26608,0,0,'Give in, Taunka! Your will cannot hold out against the Scourge!',14,0,100,15,0,0,'Under-King Anub\'et\'kan'),
(26608,0,1,'Leave no survivors!',14,0,100,15,0,0,'Under-King Anub\'et\'kan'),
(26608,0,2,'Tear this pitiful village apart!',14,0,100,15,0,0,'Under-King Anub\'et\'kan'),
(26608,1,0,'Your freedom will be short lived, Icemist!',14,0,100,15,0,0,'Under-King Anub\'et\'kan'),
(26608,2,0,'Insolent mortal! You will be consumed!',14,0,100,15,0,0,'Under-King Anub\'et\'kan'),
(26608,3,0,'ARRGGH!! It cannot be! How...',14,0,100,15,0,0,'Under-King Anub\'et\'kan'),
(26608,4,0,'Anub\'et\'kan is defeated! Take a fragment of his husk as proof of your victory!',41,0,100,0,0,0,'Under-King Anub\'et\'kan'),
(26654,0,0,'Release me, fiends!',12,0,100,15,0,0,'Roanauk Icemist'),
(26654,0,1,'Pray to whatever gods you believe in that I am never freed!',12,0,100,15,0,0,'Roanauk Icemist'),
(26654,1,0,'I... am... FREE!',14,0,100,22,0,0,'Roanauk Icemist'),
(26654,2,0,'What have they done to my people...',12,0,100,6,0,0,'Roanauk Icemist'),
(26654,3,0,'You will face the full fury of the ancestors for what you have done, monster!',14,0,100,22,0,0,'Roanauk Icemist'),
(26654,4,0,'Rebirth comes, my brothers... Rise... Rise and fight once more.',12,0,100,0,0,0,'Roanauk Icemist'),
(26654,5,0,'FOR ICEMIST! FOR THE TAUNKA!',14,0,100,0,0,0,'Roanauk Icemist'),
(26654,6,0,'Come down and face me, insect!',14,0,100,15,0,0,'Roanauk Icemist'),
(26654,7,0,'Then I will force you down! Wind grant me flight!',14,0,100,15,0,0,'Roanauk Icemist');

-- Conditions on those script rows: 1
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceEntry` IN (19656);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,2,19656,0,0,23,1,3640,0,0,0,0,0,'','');

-- Switch the scripts on
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `AIName` = '' AND `ScriptName` = '' AND `entry` IN (18152,19656,26608,26654);
