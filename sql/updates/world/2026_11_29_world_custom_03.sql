-- SmartAI from TrinityCore 3.3.5 (TDB_full_world_335.26091_2026_09_09), taken after the Cata Classic import for creatures this core leaves unscripted, third pass (issue #331):
-- 3 creature scripts and 0 single-spawn scripts, 16 rows, 1 timed action lists.
-- Translated row by row; see skyfire_port_plan/tools/dbcompare/s5_tc_smart_scripts.py. TrinityCore world DB, GPL v2.
-- Safe to run twice.

-- Scripts. A script is only added while that creature, spawn or action list still has no rows.
DROP TEMPORARY TABLE IF EXISTS `tmp_s5_smart`;
CREATE TEMPORARY TABLE `tmp_s5_smart` LIKE `smart_scripts`;
INSERT INTO `tmp_s5_smart` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(14338,0,0,0,20,0,100,1,5525,0,0,0,0,80,1433800,0,0,0,0,0,1,0,0,0,0,0,0,0,'Knot - On Free Knot! Reward - run script'),
(14338,0,1,0,20,0,100,1,7429,0,0,0,0,80,1433800,0,0,0,0,0,1,0,0,0,0,0,0,0,'Knot - On Free Knot! Reward - run script'),
(14338,0,2,0,34,0,100,0,0,1,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Knot - On Point Reached - Despawn'),
(14338,0,3,0,25,0,100,0,0,0,0,0,0,50,179511,43200,0,0,0,0,8,0,0,0,581.241,524.321,-25.4027,-2.79252,'Knot - On Reset - Spawn Ball and Chain'),
(14338,0,4,6,62,0,100,0,5667,0,0,0,0,116,22816,2,0,0,0,0,7,0,0,0,0,0,0,0,'Knot - On Gossip Select  - Cast Gordok Ogre Suit'),
(14338,0,5,6,62,0,100,0,5667,2,0,0,0,116,22814,2,0,0,0,0,7,0,0,0,0,0,0,0,'Knot - On Gossip Select  - Cast Gordok Ogre Suit'),
(14338,0,6,0,61,0,100,0,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Knot - On Gossip Select  - Close Gossip'),
(15285,0,0,1,62,0,100,0,6650,6,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Pathstalker Kariel - On Gossip Select - Close gossip'),
(15285,0,1,0,61,0,100,0,0,0,0,0,0,11,21100,0,0,0,0,0,7,0,0,0,0,0,0,0,'Pathstalker Kariel - Linked with Previous Event - Cast Conjure Elegant Letter'),
(16279,0,0,1,62,0,100,0,6650,6,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Tannaria - On Gossip Select - Close gossip'),
(16279,0,1,0,61,0,100,0,0,0,0,0,0,11,21100,0,0,0,0,0,7,0,0,0,0,0,0,0,'Tannaria - Linked with Previous Event - Cast Conjure Elegant Letter'),
(1433800,9,0,0,0,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Knot - Script - Say 0'),
(1433800,9,1,0,0,0,100,0,0,0,0,0,0,83,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Knot - Script - Remove npc flag'),
(1433800,9,2,0,0,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,20,179511,10,0,0,0,0,0,'Knot - Script - Despawn Ball and Chain'),
(1433800,9,3,0,0,0,100,0,500,500,0,0,0,50,179501,43200,0,0,0,0,8,0,0,0,583.6,523.44,-25.4,3.1848,'Knot - Script - Spawn Cache'),
(1433800,9,4,0,0,0,100,0,1500,1500,0,0,0,69,1,0,0,0,0,0,8,0,0,0,500.42,540.966,-25.3194,2.72271,'Knot - Script - Move Point');
DELETE t FROM `tmp_s5_smart` t JOIN (SELECT DISTINCT `entryorguid`, `source_type` FROM `smart_scripts`) x ON x.`entryorguid` = t.`entryorguid` AND x.`source_type` = t.`source_type`;
INSERT INTO `smart_scripts` SELECT * FROM `tmp_s5_smart`;
DROP TEMPORARY TABLE `tmp_s5_smart`;

-- Lines those scripts say: 1 rows in 1 text groups
INSERT IGNORE INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(14338,0,0,'$n, I\'ll make sure all my friends in the Cartel know that you\'ve saved my life today.  Here - I\'m going to need to be able to travel light, so please help yourself to my cache of tailoring and leatherworking supplies!  Thanks again - see ya!',12,0,0,0,0,0,'Knot');

-- Gossip options those scripts answer to and our menus lacked: 3
INSERT IGNORE INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcflag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`) VALUES
(5667,0,0,'Hey Knot - I\'m a Leatherworker. Think you could teach me how to make the ogre suit?',9403,1,1,0,0,0,0,'',0),
(5667,2,0,'Hey Knot - I\'m a Tailor. Think you could teach me how to make the ogre suit?',9404,1,1,0,0,0,0,'',0),
(6650,6,0,'May I have it, please.',8548,1,1,0,0,0,0,'',0);

-- Conditions on those options: 8
INSERT IGNORE INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,5667,0,0,0,7,0,165,275,0,0,0,0,'','Only show gossip option if player has Leatherworking with skill level 275'),
(15,5667,2,0,0,7,0,197,275,0,0,0,0,'','Only show gossip option if player has Tailoring with skill level 275'),
(15,6650,6,0,0,2,0,17126,1,0,1,0,0,'','Show gossip option if player does not have Elegant Letter'),
(15,6650,6,0,0,8,0,6681,0,0,1,0,0,'','Show gossip option if player is not rewarded for quest 6681'),
(15,6650,6,0,0,15,0,8,0,0,0,0,0,'','Show gossip option if player is a rogue'),
(15,6650,6,0,0,27,0,24,3,0,0,0,0,'','Show gossip option if player is at least level 24'),
(15,6650,6,0,0,28,0,6681,0,0,1,0,0,'','Show gossip option if player does not have quest 6681 complete'),
(15,6650,6,0,0,47,0,6681,10,0,1,0,0,'','Show gossip option if player does not have quest 6681 taken');

-- Switch the scripts on
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `AIName` = '' AND `ScriptName` = '' AND `entry` IN (14338,15285,16279);
