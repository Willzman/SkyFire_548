-- Quest gap script work, batch 2: Lion's Landing, Echo Isles, Darkspear Rebellion, Darnassus and the
-- Dalaran purge. Spawns are guids 9922500-9922561. None of the sources (SkyFire, LoA, pandaria, TrinityCore
-- 12.1) spawns these creatures, so the positions are chosen here: Questie's map points where it has them
-- (Soulbreaker, Overseers, Brasael, Aelon, the dragonhawks), otherwise beside existing creatures of the place
-- (so the height is right). Credits that the client gets from spells nobody casts here are given when the
-- player comes in sight of the credit creature or quest NPC (SAI out-of-combat line of sight).

DELETE FROM `creature` WHERE `guid` BETWEEN 9922500 AND 9922561;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9922500,67744,870,1,0,0,0,0,-1140.0,-1250.0,28.6,0.00,300,0,0,1,0,0,0,0,0),
(9922501,67742,870,1,0,0,0,0,-1018.0,-1052.0,1.1,0.00,300,0,0,1,0,0,0,0,0),
(9922502,67743,870,1,0,0,0,0,-1086.0,-1146.0,34.7,0.00,300,0,0,1,0,0,0,0,0),
(9922503,68342,1,1,2287,0,0,0,-1086.0,-5178.0,0.8,1.50,60,0,0,1,0,0,0,0,0),
(9922504,68041,1,1,2287,0,0,0,-1026.1,-5451.2,16.7,0.00,60,5,0,1,0,1,0,0,0),
(9922505,68041,1,1,2287,0,0,0,-999.2,-5532.2,15.0,0.00,60,5,0,1,0,1,0,0,0),
(9922506,68041,1,1,2287,0,0,0,-1027.2,-5429.8,14.9,0.00,60,5,0,1,0,1,0,0,0),
(9922507,68041,1,1,2287,0,0,0,-999.7,-5387.6,15.4,0.00,60,5,0,1,0,1,0,0,0),
(9922508,68041,1,1,2287,0,0,0,-1015.8,-5368.9,15.1,0.00,60,5,0,1,0,1,0,0,0),
(9922509,68041,1,1,2287,0,0,0,-1068.0,-5492.0,14.9,0.00,60,5,0,1,0,1,0,0,0),
(9922510,68041,1,1,2287,0,0,0,-1009.8,-5564.5,15.3,0.00,60,5,0,1,0,1,0,0,0),
(9922511,68041,1,1,2287,0,0,0,-1070.2,-5514.8,14.9,0.00,60,5,0,1,0,1,0,0,0),
(9922512,68041,1,1,2287,0,0,0,-1059.6,-5582.4,15.9,0.00,60,5,0,1,0,1,0,0,0),
(9922513,68041,1,1,2287,0,0,0,-1052.8,-5384.9,15.1,0.00,60,5,0,1,0,1,0,0,0),
(9922514,68044,1,1,2287,0,0,0,-1088.4,-5355.8,15.0,0.00,60,5,0,1,0,1,0,0,0),
(9922515,68044,1,1,2287,0,0,0,-1062.9,-5349.4,14.8,0.00,60,5,0,1,0,1,0,0,0),
(9922516,68044,1,1,2287,0,0,0,-1029.9,-5500.0,15.6,0.00,60,5,0,1,0,1,0,0,0),
(9922517,68044,1,1,2287,0,0,0,-1045.6,-5606.0,15.2,0.00,60,5,0,1,0,1,0,0,0),
(9922518,68044,1,1,2287,0,0,0,-1084.1,-5610.2,14.9,0.00,60,5,0,1,0,1,0,0,0),
(9922519,68048,1,1,2287,0,0,0,-1247.0,-5342.0,14.6,0.00,120,0,0,1,0,0,0,0,0),
(9922520,70986,1,1,2289,0,0,0,-795.3,-4889.3,23.3,0.00,60,0,0,1,0,0,0,0,0),
(9922521,70986,1,1,2289,0,0,0,-841.1,-4921.5,21.3,0.00,60,0,0,1,0,0,0,0,0),
(9922522,70986,1,1,2289,0,0,0,-757.5,-4975.7,21.6,0.00,60,0,0,1,0,0,0,0,0),
(9922523,71043,1,1,2289,0,0,0,-802.0,-4978.8,18.1,0.00,60,0,0,1,0,0,0,0,0),
(9922524,71043,1,1,2289,0,0,0,-791.7,-4991.2,18.0,0.00,60,0,0,1,0,0,0,0,0),
(9922525,71043,1,1,2289,0,0,0,-744.2,-5007.0,19.8,0.00,60,0,0,1,0,0,0,0,0),
(9922526,71043,1,1,2289,0,0,0,-864.4,-4877.0,18.8,0.00,60,0,0,1,0,0,0,0,0),
(9922527,71043,1,1,2289,0,0,0,-839.2,-4870.1,21.1,0.00,60,0,0,1,0,0,0,0,0),
(9922528,70968,1,1,2289,0,0,0,-772.8,-4887.7,20.2,0.00,60,4,0,1,0,1,0,0,0),
(9922529,70968,1,1,2289,0,0,0,-787.1,-4905.5,19.9,0.00,60,4,0,1,0,1,0,0,0),
(9922530,70968,1,1,2289,0,0,0,-775.6,-4923.4,23.3,0.00,60,4,0,1,0,1,0,0,0),
(9922531,70968,1,1,2289,0,0,0,-820.4,-4881.4,19.8,0.00,60,4,0,1,0,1,0,0,0),
(9922532,70968,1,1,2289,0,0,0,-778.2,-4945.2,22.5,0.00,60,4,0,1,0,1,0,0,0),
(9922533,70968,1,1,2289,0,0,0,-816.5,-4952.6,15.8,0.00,60,4,0,1,0,1,0,0,0),
(9922534,70968,1,1,2289,0,0,0,-829.5,-4933.4,21.3,0.00,60,4,0,1,0,1,0,0,0),
(9922535,70968,1,1,2289,0,0,0,-847.2,-4906.7,21.7,0.00,60,4,0,1,0,1,0,0,0),
(9922536,70968,1,1,2289,0,0,0,-780.0,-4992.9,18.0,0.00,60,4,0,1,0,1,0,0,0),
(9922537,70968,1,1,2289,0,0,0,-752.0,-4935.4,22.2,0.00,60,4,0,1,0,1,0,0,0),
(9922538,70968,1,1,2289,0,0,0,-738.3,-4953.9,23.2,0.00,60,4,0,1,0,1,0,0,0),
(9922539,70968,1,1,2289,0,0,0,-830.5,-4977.7,17.5,0.00,60,4,0,1,0,1,0,0,0),
(9922540,71131,1,1,2290,0,0,0,305.1,-4720.5,9.9,4.70,120,0,0,1,0,0,0,0,0),
(9922541,71293,1,1,2290,0,0,0,332.0,-4759.4,12.6,0.00,120,0,0,1,0,0,0,0,0),
(9922542,71292,1,1,2290,0,0,0,290.7,-4767.5,11.8,0.00,120,0,0,1,0,0,0,0,0),
(9922543,70968,1,1,2290,0,0,0,313.9,-4765.1,9.9,0.00,60,4,0,1,0,1,0,0,0),
(9922544,70968,1,1,2290,0,0,0,290.3,-4721.9,13.5,0.00,60,4,0,1,0,1,0,0,0),
(9922545,70968,1,1,2290,0,0,0,336.3,-4708.6,14.9,0.00,60,4,0,1,0,1,0,0,0),
(9922546,70968,1,1,2290,0,0,0,276.4,-4736.0,10.1,0.00,60,4,0,1,0,1,0,0,0),
(9922547,70968,1,1,2290,0,0,0,350.3,-4720.9,10.6,0.00,60,4,0,1,0,1,0,0,0),
(9922548,70968,1,1,2290,0,0,0,246.6,-4739.1,10.5,0.00,60,4,0,1,0,1,0,0,0),
(9922549,68076,1,1,0,0,0,0,10175.0,2570.0,1340.1,0.00,300,0,0,1,0,0,0,0,0),
(9922550,68988,1,1,0,0,0,0,10186.0,2558.0,1340.1,2.40,300,0,0,1,0,0,0,0,0),
(9922551,68751,1106,1,0,0,0,0,5973.7,610.9,650.6,3.10,120,0,0,1,0,0,0,0,0),
(9922552,68752,1106,1,0,0,0,0,5861.9,703.9,609.2,3.10,120,0,0,1,0,0,0,0,0),
(9922553,68753,1106,1,0,0,0,0,5764.2,690.2,613.2,0.00,120,0,0,1,0,0,0,0,0),
(9922554,68754,1106,1,0,0,0,0,5797.8,691.2,618.6,0.00,120,0,0,1,0,0,0,0,0),
(9922555,68755,1106,1,0,0,0,0,5821.6,721.4,618.6,0.00,120,0,0,1,0,0,0,0,0),
(9922556,68762,1106,1,0,0,0,0,5787.2,440.1,661.0,0.00,60,0,0,1,0,0,0,0,0),
(9922557,68762,1106,1,0,0,0,0,5802.5,456.0,662.0,0.00,60,0,0,1,0,0,0,0,0),
(9922558,68762,1106,1,0,0,0,0,5819.9,445.5,662.0,0.00,60,0,0,1,0,0,0,0,0),
(9922559,68762,1106,1,0,0,0,0,5825.8,465.5,662.0,0.00,60,0,0,1,0,0,0,0,0),
(9922560,68762,1106,1,0,0,0,0,5852.0,457.8,661.0,0.00,60,0,0,1,0,0,0,0,0),
(9922561,68762,1106,1,0,0,0,0,5837.0,509.7,661.0,0.00,60,0,0,1,0,0,0,0,0);

-- 32133 Sentry Wards (Horde, Krasarang): the three ward spots in Lion's Landing give their credit in passing.
-- 32327 The Darnassus Mission: the Cenarion Enclave and the Divine Bell beside it.
UPDATE `creature_template` SET `faction_A`=35, `faction_H`=35, `unit_flags`=33554434, `AIName`='SmartAI', `ScriptName`=''
  WHERE `entry` IN (67742,67743,67744,68076);
UPDATE `creature_template` SET `faction_A`=35, `faction_H`=35, `unit_flags`=2, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=68988;

-- 32808 A Little Field Work: Gleep Chatterswitch (passage) and Amber Kearnen near Skull Rock.
-- 32871 Vol'jin of the Darkspear: Zen'tabra's credit when the player reaches Vol'jin at Razor Hill.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (71027,71336,70978) AND `ScriptName`='';

-- 32416 Jaina's Resolution: Jaina in Darnassus opens the way to Dalaran for players on the quest.
UPDATE `creature_template` SET `npcflag`=`npcflag`|1, `gossip_menu_id`=62100, `AIName`='SmartAI' WHERE `entry`=68651 AND `ScriptName`='';
DELETE FROM `gossip_menu` WHERE `MenuID`=62100;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (62100,1,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=62100;
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcflag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`VerifiedBuild`)
VALUES (62100,0,2,'Take me to Dalaran.',0,1,1,0,0,0,0,'',0,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=62100;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,62100,0,0,0,9,0,32416,0,0,0,0,0,'','Jaina - Take me to Dalaran - Jaina''s Resolution taken');

-- 32421 Nowhere to Run: Enchanted Sleeping Dust (135388) on a Sunreaver Dragonhawk counts it.
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=68762;

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (67742,67743,67744,68076,68988,71027,71336,70978,68651,68762);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(67744,0,0,0,10,0,100,0,1,8,5000,5000,1,33,67744,0,0,0,0,0,7,0,0,0,0,0,0,0,'Town Hall Sentry Ward Location - OOC LOS - Credit'),
(67742,0,0,0,10,0,100,0,1,8,5000,5000,1,33,67742,0,0,0,0,0,7,0,0,0,0,0,0,0,'Docks Sentry Ward Location - OOC LOS - Credit'),
(67743,0,0,0,10,0,100,0,1,8,5000,5000,1,33,67743,0,0,0,0,0,7,0,0,0,0,0,0,0,'Barracks Sentry Ward Location - OOC LOS - Credit'),
(68076,0,0,0,10,0,100,0,1,25,5000,5000,1,33,68076,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cenarion Enclave Credit - OOC LOS - Credit'),
(68988,0,0,0,10,0,100,0,1,10,5000,5000,1,33,68988,0,0,0,0,0,7,0,0,0,0,0,0,0,'Divine Bell Kill Credit - OOC LOS - Credit'),
(71027,0,0,0,10,0,100,0,1,20,5000,5000,1,33,71026,0,0,0,0,0,7,0,0,0,0,0,0,0,'Amber Kearnen - OOC LOS - A Little Field Work credit'),
(71336,0,0,0,10,0,100,0,1,8,5000,5000,1,33,71403,0,0,0,0,0,7,0,0,0,0,0,0,0,'Gleep Chatterswitch - OOC LOS - Passage Secured to Kalimdor credit'),
(70978,0,0,0,10,0,100,0,1,15,5000,5000,1,33,71322,0,0,0,0,0,7,0,0,0,0,0,0,0,'Voljin - OOC LOS - Listen to Zentabra credit'),
(68651,0,0,1,62,0,100,0,62100,0,0,0,0,33,68677,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lady Jaina Proudmoore - Gossip Select - Portal credit'),
(68651,0,1,2,61,0,100,0,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lady Jaina Proudmoore - Linked - Close Gossip'),
(68651,0,2,0,61,0,100,0,0,0,0,0,0,62,1106,0,0,0,0,0,7,0,0,0,5790.0,796.0,662.0,0.0,'Lady Jaina Proudmoore - Linked - Teleport to Dalaran (Vereesa)'),
(68762,0,0,1,8,0,100,0,135388,0,0,0,0,33,68762,0,0,0,0,0,7,0,0,0,0,0,0,0,'Sunreaver Dragonhawk - On Spellhit Enchanted Sleeping Dust - Credit'),
(68762,0,1,0,61,0,100,0,0,0,0,0,0,41,2000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunreaver Dragonhawk - Linked - Despawn');

-- 32813 Battle of Sen'jin Village: the Kor'kron Mortars stand still and can be destroyed.
UPDATE `creature_template` SET `faction_A`=16, `faction_H`=16, `unit_flags`=4 WHERE `entry`=71043;

-- Phases. 32320: Thrall and the Soulbreaker on the Echo Isles while The Horde Is Family is in the log
-- (phase 2287 gets a third alternative). 32813: phase 2289 in Sen'jin Village while Battle of Sen'jin Village
-- is in the log. 32814: phase 2290 in Razor Hill while Battle of Razor Hill is in the log.
DELETE FROM `phase_area` WHERE (`AreaId`=367 AND `PhaseId`=2289) OR (`AreaId` IN (362,6750) AND `PhaseId`=2290) OR (`AreaId`=362 AND `PhaseId`=169);
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(367,2289,'Sen''jin Village - Kor''kron assault while Battle of Sen''jin Village (32813) is in the log'),
(362,169,'Razor Hill - default phase'),
(362,2290,'Razor Hill - Kor''kron leaders while Battle of Razor Hill (32814) is in the log'),
(6750,2290,'Razor Hill watchtower - Kor''kron leaders while Battle of Razor Hill (32814) is in the log');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND ((`SourceGroup`=2287 AND `SourceEntry`=6453 AND `ElseGroup`=2)
  OR (`SourceGroup`=2289 AND `SourceEntry`=367) OR (`SourceGroup`=2290 AND `SourceEntry` IN (362,6750)) OR (`SourceGroup`=169 AND `SourceEntry`=362));
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(26,2287,6453,0,2,9,0,32320,0,0,0,0,0,'','Thrall (Echo Isles 1) - or The Horde Is Family in the log'),
(26,2289,367,0,0,9,0,32813,0,0,0,0,0,'','Sen''jin Village assault - Battle of Sen''jin Village in the log'),
(26,169,362,0,0,9,0,25444,0,0,1,0,0,'','Razor Hill default phase - not on Da Perfect Spies'),
(26,2290,362,0,0,9,0,32814,0,0,0,0,0,'','Razor Hill leaders - Battle of Razor Hill in the log'),
(26,2290,6750,0,0,9,0,32814,0,0,0,0,0,'','Razor Hill watchtower leaders - Battle of Razor Hill in the log');
