-- Golden Lotus dailies that had no working objective (quest gap, script work batch 1).
-- Spawns are guids 9922400-9922463. None of the sources (SkyFire, LoA, pandaria, TrinityCore 12.1,
-- Questie) has spawns for these creatures, so their positions are chosen here from nearby data:
-- Brazier Fires on the Brazier Bunnies, roof fires beside the Cornered Villagers, Fog Walkers and
-- Shao-Tien Surveyors around Whitepetal Lake (the Flare's tooltip names the lake), the four
-- Ritual Statues on the Mogu Statue Bases at the Shao-Tien camp, He Softfoot inside the Guo-Lai
-- Halls door and Zhao-Jin in the hall of Mogu Statues (Questie gives 19.6, 7 in the Vale).

DELETE FROM `creature` WHERE `guid` BETWEEN 9922400 AND 9922463;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9922400,63787,870,1,0,0,0,0,741.5,1502.4,387.6,0.00,30,0,0,1,0,0,0,0,0),
(9922401,63787,870,1,0,0,0,0,741.6,1510.4,387.4,0.00,30,0,0,1,0,0,0,0,0),
(9922402,63787,870,1,0,0,0,0,754.1,1562.9,375.8,0.00,30,0,0,1,0,0,0,0,0),
(9922403,63787,870,1,0,0,0,0,741.8,1562.8,375.8,0.00,30,0,0,1,0,0,0,0,0),
(9922404,63787,870,1,0,0,0,0,717.5,1581.2,379.2,0.00,30,0,0,1,0,0,0,0,0),
(9922405,63787,870,1,0,0,0,0,716.6,1596.8,379.1,0.00,30,0,0,1,0,0,0,0,0),
(9922406,63787,870,1,0,0,0,0,708.1,1620.0,380.3,0.00,30,0,0,1,0,0,0,0,0),
(9922407,63787,870,1,0,0,0,0,704.6,1627.2,380.3,0.00,30,0,0,1,0,0,0,0,0),
(9922408,63787,870,1,0,0,0,0,712.7,1651.8,380.6,0.00,30,0,0,1,0,0,0,0,0),
(9922409,63787,870,1,0,0,0,0,701.1,1648.7,380.7,0.00,30,0,0,1,0,0,0,0,0),
(9922410,63787,870,1,0,0,0,0,672.4,1644.5,380.3,0.00,30,0,0,1,0,0,0,0,0),
(9922411,63787,870,1,0,0,0,0,679.8,1655.8,380.3,0.00,30,0,0,1,0,0,0,0,0),
(9922412,63787,870,1,0,0,0,0,593.4,1538.2,403.4,0.00,30,0,0,1,0,0,0,0,0),
(9922413,63787,870,1,0,0,0,0,654.4,1464.5,413.0,0.00,30,0,0,1,0,0,0,0,0),
(9922414,63787,870,1,0,0,0,0,586.8,1522.5,414.8,0.00,30,0,0,1,0,0,0,0,0),
(9922415,63787,870,1,0,0,0,0,636.9,1461.9,412.8,0.00,30,0,0,1,0,0,0,0,0),
(9922416,63787,870,1,0,0,0,0,623.2,1551.8,403.3,0.00,30,0,0,1,0,0,0,0,0),
(9922417,63787,870,1,0,0,0,0,649.2,1507.2,415.1,0.00,30,0,0,1,0,0,0,0,0),
(9922418,63943,870,1,0,0,0,0,761.9,1604.9,374.2,0.00,30,0,0,1,0,0,0,0,0),
(9922419,63943,870,1,0,0,0,0,740.4,1576.5,376.5,0.00,30,0,0,1,0,0,0,0,0),
(9922420,63943,870,1,0,0,0,0,733.8,1687.2,375.8,0.00,30,0,0,1,0,0,0,0,0),
(9922421,63943,870,1,0,0,0,0,722.8,1571.0,379.2,0.00,30,0,0,1,0,0,0,0,0),
(9922422,63943,870,1,0,0,0,0,722.4,1609.5,379.3,0.00,30,0,0,1,0,0,0,0,0),
(9922423,63943,870,1,0,0,0,0,717.5,1635.5,379.7,0.00,30,0,0,1,0,0,0,0,0),
(9922424,63943,870,1,0,0,0,0,705.2,1589.3,384.5,0.00,30,0,0,1,0,0,0,0,0),
(9922425,63943,870,1,0,0,0,0,704.8,1661.7,380.6,0.00,30,0,0,1,0,0,0,0,0),
(9922426,63943,870,1,0,0,0,0,748.2,1564.7,375.2,0.00,30,0,0,1,0,0,0,0,0),
(9922427,63943,870,1,0,0,0,0,699.4,1623.3,380.9,0.00,30,0,0,1,0,0,0,0,0),
(9922428,63943,870,1,0,0,0,0,694.6,1547.4,381.2,0.00,30,0,0,1,0,0,0,0,0),
(9922429,63943,870,1,0,0,0,0,691.9,1599.1,386.4,0.00,30,0,0,1,0,0,0,0,0),
(9922430,63943,870,1,0,0,0,0,687.4,1640.6,379.8,0.00,30,0,0,1,0,0,0,0,0),
(9922431,63943,870,1,0,0,0,0,683.3,1654.1,379.7,0.00,30,0,0,1,0,0,0,0,0),
(9922432,63943,870,1,0,0,0,0,749.3,1688.2,375.5,0.00,30,0,0,1,0,0,0,0,0),
(9922433,63943,870,1,0,0,0,0,780.0,1656.4,372.4,0.00,30,0,0,1,0,0,0,0,0),
(9922434,63943,870,1,0,0,0,0,782.1,1640.0,372.4,0.00,30,0,0,1,0,0,0,0,0),
(9922435,63943,870,1,0,0,0,0,759.4,1557.6,376.1,0.00,30,0,0,1,0,0,0,0,0),
(9922436,63943,870,1,0,0,0,0,753.7,1669.8,375.0,0.00,30,0,0,1,0,0,0,0,0),
(9922437,63943,870,1,0,0,0,0,753.3,1654.6,378.3,0.00,30,0,0,1,0,0,0,0,0),
(9922438,58672,870,1,0,0,0,0,1066.0,1410.0,341.9,0.00,60,6,0,1,0,1,0,0,0),
(9922439,58672,870,1,0,0,0,0,1075.0,1434.0,339.4,0.00,60,6,0,1,0,1,0,0,0),
(9922440,58672,870,1,0,0,0,0,1082.0,1458.0,340.3,0.00,60,6,0,1,0,1,0,0,0),
(9922441,58672,870,1,0,0,0,0,1074.0,1487.0,343.0,0.00,60,6,0,1,0,1,0,0,0),
(9922442,58672,870,1,0,0,0,0,1108.0,1370.0,348.6,0.00,60,6,0,1,0,1,0,0,0),
(9922443,58672,870,1,0,0,0,0,1116.0,1508.0,346.1,0.00,60,6,0,1,0,1,0,0,0),
(9922444,58672,870,1,0,0,0,0,1150.0,1505.0,345.5,0.00,60,6,0,1,0,1,0,0,0),
(9922445,58672,870,1,0,0,0,0,1161.0,1384.0,343.6,0.00,60,6,0,1,0,1,0,0,0),
(9922446,58672,870,1,0,0,0,0,1196.0,1495.0,347.2,0.00,60,6,0,1,0,1,0,0,0),
(9922447,58672,870,1,0,0,0,0,1210.0,1470.0,343.2,0.00,60,6,0,1,0,1,0,0,0),
(9922448,59379,870,1,0,0,0,0,1053.0,1408.0,346.5,0.00,60,6,0,1,0,1,0,0,0),
(9922449,59379,870,1,0,0,0,0,1064.0,1473.0,347.0,0.00,60,6,0,1,0,1,0,0,0),
(9922450,59379,870,1,0,0,0,0,1084.0,1350.0,359.6,0.00,60,6,0,1,0,1,0,0,0),
(9922451,59379,870,1,0,0,0,0,1154.0,1320.0,351.9,0.00,60,6,0,1,0,1,0,0,0),
(9922452,59379,870,1,0,0,0,0,1181.0,1540.0,349.5,0.00,60,6,0,1,0,1,0,0,0),
(9922453,59379,870,1,0,0,0,0,1229.0,1445.0,352.4,0.00,60,6,0,1,0,1,0,0,0),
(9922454,59379,870,1,0,0,0,0,1239.0,1398.0,361.0,0.00,60,6,0,1,0,1,0,0,0),
(9922455,59379,870,1,0,0,0,0,1243.0,1526.0,350.3,0.00,60,6,0,1,0,1,0,0,0),
(9922456,59379,870,1,0,0,0,0,1252.0,1286.0,365.8,0.00,60,6,0,1,0,1,0,0,0),
(9922457,59379,870,1,0,0,0,0,1278.0,1331.0,364.7,0.00,60,6,0,1,0,1,0,0,0),
(9922458,63087,870,1,0,0,0,0,1258.5,1813.8,344.5,3.13,60,0,0,1,0,0,0,0,0),
(9922459,63088,870,1,0,0,0,0,1269.4,1855.0,344.5,1.56,60,0,0,1,0,0,0,0,0),
(9922460,63089,870,1,0,0,0,0,1280.3,1855.0,344.5,1.58,60,0,0,1,0,0,0,0,0),
(9922461,63090,870,1,0,0,0,0,1286.2,1841.9,344.5,4.71,60,0,0,1,0,0,0,0,0),
(9922462,64886,870,1,0,0,0,0,1650.0,1888.0,260.8,0.40,60,0,0,1,0,0,0,0,0),
(9922463,64663,870,1,0,0,0,0,1828.0,1866.0,246.5,3.10,60,0,0,1,0,0,0,0,0);

-- 30192 My Town, It's on Fire: put out Brazier Fires (63787) with the bucket (124528, an area
-- dummy around the player) or by clicking them (Stamp Out Brazier Fire 124511).
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=63787;
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=63787;
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES (63787,124511,1,0);
DELETE FROM `creature_template_addon` WHERE `entry` IN (63787,63943);
INSERT INTO `creature_template_addon` (`entry`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES
(63787,0,0,0,1,0,'124510'),
(63943,0,0,0,1,0,'124908');

-- 30288 My Town, It's On Fire Again: Mistfall Village Fire Bunnies (63943), doused with 124907.
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='', `unit_flags`=33554432 WHERE `entry`=63943;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry` IN (124528,124907);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,124528,0,0,31,0,3,63787,0,0,0,0,'','Douse Brazier Fires hits only Brazier Fire'),
(13,1,124907,0,0,31,0,3,63943,0,0,0,0,'','Douse Roof Fire hits only Mistfall Village Fire Bunny');

-- 30289 Freeing Mind and Body: each Shao-Tien Mindbender killed frees one guard (credit 64206).
-- Their template had the flags of a feigned-dead, stunned, unattackable unit, so players could not kill them.
UPDATE `creature_template` SET `AIName`='SmartAI', `unit_flags`=32768, `unit_flags2`=2048 WHERE `entry`=63065 AND `ScriptName`='';

-- 30639 The Secrets of Guo-Lai: reach He Softfoot inside the halls (credit 64647), then the
-- hall of statues where Zhao-Jin stands (credit 64663).
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (64886,64663);
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|2 WHERE `entry`=64663;

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (63787,63943,63065,64886,64663);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(63787,0,0,1,8,0,100,0,124528,0,0,0,0,33,63787,0,0,0,0,0,7,0,0,0,0,0,0,0,'Brazier Fire - On Spellhit Douse Brazier Fires - Kill Credit'),
(63787,0,1,0,61,0,100,0,0,0,0,0,0,41,500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Brazier Fire - Linked - Despawn'),
(63787,0,2,3,8,0,100,0,124511,0,0,0,0,33,63787,0,0,0,0,0,7,0,0,0,0,0,0,0,'Brazier Fire - On Spellhit Stamp Out Brazier Fire - Kill Credit'),
(63787,0,3,0,61,0,100,0,0,0,0,0,0,41,500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Brazier Fire - Linked - Despawn'),
(63943,0,0,1,8,0,100,0,124907,0,0,0,0,33,63943,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mistfall Village Fire Bunny - On Spellhit Douse Roof Fire - Kill Credit'),
(63943,0,1,0,61,0,100,0,0,0,0,0,0,41,500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mistfall Village Fire Bunny - Linked - Despawn'),
(63065,0,0,0,0,0,100,0,3000,6000,12000,16000,0,11,126918,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shao-Tien Mindbender - In Combat - Cast Dominate Mind'),
(63065,0,1,0,6,0,100,0,0,0,0,0,0,33,64206,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shao-Tien Mindbender - On Death - Dominated Pandaren Defender Credit'),
(64886,0,0,0,10,0,100,0,1,25,5000,5000,1,33,64647,0,0,0,0,0,7,0,0,0,0,0,0,0,'He Softfoot - OOC LOS - Catch up with He Softfoot credit'),
(64663,0,0,0,10,0,100,0,1,30,5000,5000,1,33,64663,0,0,0,0,0,7,0,0,0,0,0,0,0,'Zhao-Jin the Bloodletter - OOC LOS - Mogu plan uncovered credit');

-- 30305 He Knows What He's Doing: the trap catches enemies a player leads over it (C++ AI).
-- With no radius the core no longer paralyzes the players who step on it.
UPDATE `gameobject_template` SET `data2`=0, `AIName`='', `ScriptName`='go_he_poison_trap' WHERE `entry`=213303;

-- 30283 A Smashing Impression: the Shao-Tien Ritual Statues can be smashed; breaking the last
-- one standing gives Mogu Ritual Destroyed Credit (63123) (C++).
UPDATE `creature_template` SET `faction_A`=7, `faction_H`=7, `minlevel`=90, `maxlevel`=90, `Health_mod`=2,
  `unit_flags`=0, `AIName`='', `ScriptName`='npc_shao_tien_ritual_statue' WHERE `entry` BETWEEN 63087 AND 63090;

-- 30341 Under Watchful Eyes: the Surveyors are stealthed; the Flare (123193) lets the player see them.
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 9922400 AND 9922463;
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`)
SELECT `guid`,0,0,0,1,0,'30831' FROM `creature` WHERE `guid` BETWEEN 9922400 AND 9922463 AND `id`=59379;
