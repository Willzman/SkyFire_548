-- Two scenes that TrinityCore 3.3.5 (TDB 335.26091) plays and ours did not:
-- Argent Tournament: Fjola Lightbane and Eydis Darkbane fly to the chapel and Argent Confessor Paletress meets them.
-- Rejek (29043, Sholazar Basin): shows his new helmet to two pups after Stormwatcher's Head (12758), eats after 12732.

UPDATE `creature` SET `position_x` = 8247.26, `position_y` = 1368.64, `position_z` = 747.401, `orientation` = 5.22831, `spawndist` = 0, `MovementType` = 0 WHERE `guid` = 85117 AND `id` = 36065;
UPDATE `creature` SET `position_x` = 8245.35, `position_y` = 1361.79, `position_z` = 747.173, `orientation` = 5.16712, `spawndist` = 0, `MovementType` = 0 WHERE `guid` = 85120 AND `id` = 36066;

DELETE FROM `creature` WHERE `guid` IN (9786441, 9786442);
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`) VALUES
(9786441,28139,571,1,5268.42,4522.27,-83.7945,4.95674,120),
(9786442,28139,571,1,5257.28,4501.66,-85.1603,0.296706,120);

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (28139, 29043, 29116, 36065, 36066);

DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (-9786442, -9786441, -85120, -85117, 29043, 29116);
DELETE FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` IN (2904300, 2904301);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 34102 AND `id` = 13;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-9786442,0,0,1,38,0,100,0,1,1,0,0,0,47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Data set - Set Visible'),
(-9786442,0,1,0,61,0,100,0,0,0,0,0,0,53,1,879849,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Data set - start WP'),
(-9786442,0,2,4,40,0,100,0,1,879849,0,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.98648,'Frenzyheart Pup - On Reached WP - Set Orientation'),
(-9786442,0,3,0,40,0,100,0,2,879849,0,0,0,47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Reached WP - Set Invisible'),
(-9786442,0,4,6,61,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Reached WP - Say'),
(-9786442,0,5,0,38,0,100,0,3,3,0,0,0,11,42963,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Data set - Cast Cosmetic - Combat Knockdown Self'),
(-9786442,0,6,0,61,0,100,0,0,0,0,0,0,54,22500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Reached WP - Pause WP'),
(-9786442,0,7,0,11,0,100,0,0,0,0,0,0,47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Spawn - Set Invisible'),
(-9786441,0,0,1,38,0,100,0,1,1,0,0,0,47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Data set - Set Visible'),
(-9786441,0,1,0,61,0,100,0,0,0,0,0,0,53,1,879841,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Data set - start WP'),
(-9786441,0,2,4,40,0,100,0,1,879841,0,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.58505,'Frenzyheart Pup - On Reached WP - Set Orientation'),
(-9786441,0,3,0,40,0,100,0,2,879841,0,0,0,47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Reached WP - Set Invisible'),
(-9786441,0,4,6,61,0,100,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Reached WP - Say'),
(-9786441,0,5,0,38,0,100,0,3,3,0,0,0,11,42963,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Data set - Cast Cosmetic - Combat Knockdown Self'),
(-9786441,0,6,0,61,0,100,0,0,0,0,0,0,54,22500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Reached WP - Pause WP'),
(-9786441,0,7,0,11,0,100,0,0,0,0,0,0,47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frenzyheart Pup - On Spawn - Set Invisible'),
(-85120,0,0,1,11,0,100,0,0,0,0,0,0,48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - on spawn - set active'),
(-85120,0,1,2,61,0,100,0,0,0,0,0,0,60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - on spawn - turn fly on'),
(-85120,0,2,0,61,0,100,0,0,0,0,0,0,53,1,10353529,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - on spawn - start wp'),
(-85120,0,3,0,11,0,100,0,0,0,0,0,0,145,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - on reset - set unit flags'),
(-85120,0,4,0,38,0,100,0,1,1,0,0,0,145,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - On Data Set - unit flags'),
(-85120,0,5,0,25,0,100,0,0,0,0,0,0,117,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - On Spawn - Disable Evade'),
(-85120,0,6,0,38,0,100,0,5,5,0,0,0,117,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - On Data Set - Enable Evade'),
(-85120,0,7,8,38,0,100,0,4,4,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - On Data Set - Remove Immune to NPC'),
(-85120,0,8,9,61,0,100,0,0,0,0,0,0,101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - On Data Set - Set Aggresive'),
(-85120,0,9,10,61,0,100,0,0,0,0,0,0,8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eydis Darkbane - On Data Set - Set Aggresive'),
(-85120,0,10,0,61,0,100,0,0,0,0,0,0,49,0,0,0,0,0,0,19,34102,0,0,0,0,0,0,'Eydis Darkbane - On Data Set - Set Aggresive'),
(-85120,0,11,0,9,0,100,0,0,5,4000,7000,0,11,60991,0,0,0,0,0,7,0,0,0,0,0,0,0,'Eydis Darkbane - On Data Set - Add Immune to NPC'),
(-85117,0,0,1,11,0,100,0,0,0,0,0,0,48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - on spawn - set active'),
(-85117,0,1,2,61,0,100,0,0,0,0,0,0,60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - on spawn - turn fly on'),
(-85117,0,2,0,61,0,100,0,0,0,0,0,0,53,1,10353521,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - on spawn - start wp'),
(-85117,0,3,0,40,0,100,0,12,0,0,0,0,12,34102,8,0,0,0,0,8,0,0,0,8515.54,837.929,558.3,1.60613,'Fjola Lightbane - on reached WP12 - Summon Argent Confessor Paletress'),
(-85117,0,4,0,11,0,100,0,0,0,0,0,0,145,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - on reset - set unit flags'),
(-85117,0,5,0,38,0,100,0,1,1,0,0,0,145,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - on data set - Set unit flags'),
(-85117,0,6,0,25,0,100,0,0,0,0,0,0,117,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - On Spawn - Disable Evade'),
(-85117,0,7,8,38,0,100,0,4,4,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - On Data Set - Remove Immune to NPC'),
(-85117,0,8,9,61,0,100,0,0,0,0,0,0,101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - On Data Set - Set Aggresive'),
(-85117,0,9,10,61,0,100,0,0,0,0,0,0,8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fjola Lightbane - On Data Set - Set Aggresive'),
(-85117,0,10,0,61,0,100,0,0,0,0,0,0,49,0,0,0,0,0,0,24,0,0,0,0,0,0,0,'Fjola Lightbane - On Data Set - Set Aggresive'),
(-85117,0,11,0,9,0,100,0,0,20,5000,8000,0,11,57547,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fjola Lightbane - IC - Cast Touch of the Val kyr'),
(29043,0,0,0,11,0,100,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - On Spawn - Set Phase 1'),
(29043,0,1,0,20,1,100,0,12758,0,0,0,0,80,2904300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - On Quest Reward 12758 (Phase 1) - Run Script'),
(29043,0,2,3,20,1,100,0,12732,0,0,0,0,64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Rejek - On Quest Reward 12732 (Phase 1) - Store Target'),
(29043,0,3,0,61,1,100,0,0,0,0,0,0,80,2904301,2,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - On Quest Reward 12732 (Phase 1) - Run Script 2'),
(29116,0,0,0,54,0,100,0,0,0,0,0,0,11,53170,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormwatcher Head - On Just Summoned - Cast Ride Rejek'),
(29116,0,1,0,38,0,100,0,1,1,0,0,0,28,53170,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormwatcher Head - On Data Set - Remove Aura Ride Rejek'),
(34102,0,13,0,69,2,100,0,84,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Argent Confessor Paletress - On Event End (Phase 2) - Despawn'),
(2904300,9,0,0,0,0,100,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script - Set Phase 2'),
(2904300,9,1,0,0,0,100,0,2000,2000,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script - Say Line 0'),
(2904300,9,2,0,0,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,10,9786441,28139,0,0,0,0,0,'Rejek - Script - Set Data'),
(2904300,9,3,0,0,0,100,0,0,0,0,0,0,45,1,1,0,0,0,0,10,9786442,28139,0,0,0,0,0,'Rejek - Script - Set Data'),
(2904300,9,4,0,0,0,100,0,10000,10000,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script - Say Line 1'),
(2904300,9,5,0,0,0,100,0,4000,4000,0,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.41052,'Rejek - Script - Set Orientation'),
(2904300,9,6,0,0,0,100,0,1000,1000,0,0,0,5,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script - Play emote OneShotAttackUnarmed'),
(2904300,9,7,0,0,0,100,0,0,0,0,0,0,11,53171,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script - Cast Summon Stormwatcher Head'),
(2904300,9,8,0,0,0,100,0,3000,3000,0,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.46091,'Rejek - Script - Set Orientation'),
(2904300,9,9,0,0,0,100,0,1500,1500,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script - Say Line 2'),
(2904300,9,10,0,0,0,100,0,3000,3000,0,0,0,45,3,3,0,0,0,0,10,9786441,28139,0,0,0,0,0,'Rejek - Script - Set Data'),
(2904300,9,11,0,0,0,100,0,0,0,0,0,0,45,3,3,0,0,0,0,10,9786442,28139,0,0,0,0,0,'Rejek - Script - Set Data'),
(2904300,9,12,0,0,0,100,0,0,0,0,0,0,1,2,0,0,0,0,0,19,28139,0,0,0,0,0,0,'Rejek - Script - Say Line 2 on Frenzyheart Pup'),
(2904300,9,13,0,0,0,100,0,6000,6000,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script - Say Line 3'),
(2904300,9,14,0,0,0,100,0,9000,9000,0,0,0,45,1,1,0,0,0,0,19,29116,0,0,0,0,0,0,'Rejek - Script - Say Line 3'),
(2904300,9,15,0,0,0,100,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script - Set Phase 1'),
(2904301,9,0,0,0,0,100,0,0,0,0,0,0,22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script 2 - Set Phase 2'),
(2904301,9,1,0,0,0,100,0,3000,3000,0,0,0,1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script 2 - Say Line 4'),
(2904301,9,2,0,0,0,100,0,5000,5000,0,0,0,5,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script 2 - Play Emote OneShotEat'),
(2904301,9,3,0,0,0,100,0,0,0,0,0,0,11,52968,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script 2 - Cast Heartblood Rage'),
(2904301,9,4,0,0,0,100,0,2000,2000,0,0,0,1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script 2 - Say Line 5'),
(2904301,9,5,0,0,0,100,0,4000,4000,0,0,0,5,36,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script 2 - Play Emote OneShotAttack1H'),
(2904301,9,6,0,0,0,100,0,2000,2000,0,0,0,5,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script 2 - Play Emote OneShotAttackUnarmed'),
(2904301,9,7,0,0,0,100,0,3000,3000,0,0,0,1,6,0,0,0,0,0,12,1,0,0,0,0,0,0,'Rejek - Script 2 - Say Line 6'),
(2904301,9,8,0,0,0,100,0,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rejek - Script 2 - Set Phase 1');

DELETE FROM `waypoints` WHERE `entry` IN (879841, 879849, 10353521, 10353529);
INSERT INTO `waypoints` (`entry`,`pointid`,`position_x`,`position_y`,`position_z`,`point_comment`) VALUES
(879841,1,5267.19,4506.77,-84.4748,''),
(879841,2,5267.75,4522.47,-83.8576,''),
(879849,1,5264.37,4503.33,-84.6527,''),
(879849,2,5243.81,4501.6,-84.7424,''),
(10353521,1,8247.26,1368.64,747.401,''),
(10353521,2,8248.26,1368.64,747.401,''),
(10353521,3,8273.3,1363.45,716.153,''),
(10353521,4,8308.19,1330.81,699.014,''),
(10353521,5,8356.43,1282.14,685.015,''),
(10353521,6,8428.56,1240.74,669.404,''),
(10353521,7,8474.68,1157.28,635.293,''),
(10353521,8,8511.54,1101.98,618.265,''),
(10353521,9,8519.26,993.75,596.766,''),
(10353521,10,8524.56,876.517,566.128,''),
(10353521,11,8524.56,876.517,566.128,''),
(10353521,12,8521.24,872.39,564.162,''),
(10353529,1,8245.35,1361.79,747.173,''),
(10353529,2,8246.35,1361.79,747.173,''),
(10353529,3,8271.25,1348.9,717.95,''),
(10353529,4,8305.81,1295.1,704.394,''),
(10353529,5,8341.07,1209.38,669.729,''),
(10353529,6,8379.83,1124.96,636.536,''),
(10353529,7,8452.39,1037.42,604.815,''),
(10353529,8,8507.95,991.849,610.954,''),
(10353529,9,8506.53,926.326,581.537,''),
(10353529,10,8506.56,877.193,566.649,''),
(10353529,11,8506.56,877.193,566.649,'');

DELETE FROM `creature_text` WHERE `entry` IN (28139, 29043);
INSERT INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(28139,0,0,'I wanna see!',12,0,100,396,0,0,'Frenzyheart Pup'),
(28139,1,0,'Show me too!',12,0,100,1,0,0,'Frenzyheart Pup'),
(28139,2,0,'Metalhead ate Rejek! Run!',12,0,100,1,0,0,'Frenzyheart Pup'),
(29043,0,0,'Who wants to see Rejek\'s new helmet?',12,0,100,1,0,0,'Rejek'),
(29043,1,0,'Ok, Rejek show!',12,0,100,1,0,0,'Rejek'),
(29043,2,0,'What you think?',12,0,100,1,0,0,'Rejek'),
(29043,3,0,'Rejek like! If helmet scares pups, Rejek can\'t wait to see what it does to big-tongue cowards!',12,0,100,35,0,0,'Rejek'),
(29043,4,0,'Still warm, just the way Rejek likes it.',12,0,100,1,0,0,'Rejek'),
(29043,5,0,'Rejek feel strong! Rejek crush big-tongue skulls between his hands!',12,0,100,34,0,0,'Rejek'),
(29043,6,0,'Rejek and $n will teach the enemies of the Frenzyheart to fear us!',12,0,100,53,0,0,'Rejek');
