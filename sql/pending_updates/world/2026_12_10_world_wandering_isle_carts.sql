-- The Wandering Isle: yak-drawn delivery cart rides (The Singing Pools -> Dai-Lo Farmstead,
-- Dai-Lo Farmstead -> Temple of Five Dawns, Wreck of the Skyseeker -> Temple of Five Dawns).
-- The parked carts (57710, 57741, 59497) carried "Ride Vehicle Hardcoded" (46598) but are not
-- vehicles, so a click did nothing. Their click spells, as in LoA-Pandaria-Playerbots' world data:
-- 107784 / 108933 / 114453 summon a cart vehicle (57208 / 57740 / 59496, summon category vehicle:
-- the clicker is seated) and trigger the summon of the yak that pulls it (57207 / 57742 / 59498,
-- npc_nourished_yak, escort). The cart follows its yak (57740 already did, via SAI) and the yak
-- despawns the cart, dropping the rider, at the end of its route.
-- The yak routes for 57742 and 59498 exist in no source we can use: generated on our navmesh
-- (tools/pathaudit navcheck straight path, points closer than 4 yd merged). Replace if real data turns up.
-- Safe to run twice.

DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` IN (57710,57741,59497);
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`) VALUES
(57710,107784,3,0),
(57741,108933,3,0),
(59497,114453,3,0);

-- carts 57208 and 59496 follow their yak like 57740 does
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (57208,59496);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (57208,59496) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (5720800,5949600) AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(57208,0,0,0,54,0,100,0,0,0,0,0,0,80,5720800,0,0,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Just Summoned - Run Script'),
(5720800,9,0,0,0,0,100,0,1,1,0,0,0,29,1,0,0,0,0,0,19,57207,10,0,0,0,0,0,'Delivery Cart - Follow Nourished Yak'),
(59496,0,0,0,54,0,100,0,0,0,0,0,0,80,5949600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Delivery Cart - On Just Summoned - Run Script'),
(5949600,9,0,0,0,0,100,0,1,1,0,0,0,29,1,0,0,0,0,0,19,59498,10,0,0,0,0,0,'Delivery Cart - Follow Nourished Yak');

-- generated (replace if real data turns up): yak routes to the Temple of Five Dawns
-- 59498: 25 points, last index 24
DELETE FROM `script_waypoint` WHERE `entry`=59498;
INSERT INTO `script_waypoint` (`entry`,`pointid`,`location_x`,`location_y`,`location_z`,`waittime`,`point_comment`) VALUES
(59498,0,587.60,3161.90,89.05,0,'generated on the navmesh'),
(59498,1,597.33,3178.67,88.68,0,''),
(59498,2,618.67,3200.00,85.21,0,''),
(59498,3,631.73,3247.47,69.74,0,''),
(59498,4,640.00,3264.00,63.61,0,''),
(59498,5,653.60,3388.00,99.87,0,''),
(59498,6,662.13,3404.53,101.21,0,''),
(59498,7,688.00,3432.53,111.07,0,''),
(59498,8,691.20,3445.60,114.01,0,''),
(59498,9,704.00,3456.00,121.21,0,''),
(59498,10,721.33,3466.93,123.61,0,''),
(59498,11,740.80,3500.27,135.87,0,''),
(59498,12,741.33,3505.87,137.74,0,''),
(59498,13,745.33,3577.07,140.67,0,''),
(59498,14,747.47,3587.20,140.67,0,''),
(59498,15,751.20,3592.53,140.67,0,''),
(59498,16,762.13,3599.73,140.67,0,''),
(59498,17,830.93,3605.33,175.34,0,''),
(59498,18,841.60,3604.53,175.34,0,''),
(59498,19,885.07,3595.47,192.41,0,''),
(59498,20,891.20,3587.73,192.94,0,''),
(59498,21,896.00,3584.00,192.94,0,''),
(59498,22,902.67,3567.20,192.94,0,''),
(59498,23,924.00,3545.87,192.94,0,''),
(59498,24,933.90,3512.70,189.24,0,'');
-- 57742: 27 points, last index 26
DELETE FROM `script_waypoint` WHERE `entry`=57742;
INSERT INTO `script_waypoint` (`entry`,`pointid`,`location_x`,`location_y`,`location_z`,`waittime`,`point_comment`) VALUES
(57742,0,268.40,3872.40,74.87,0,'generated on the navmesh'),
(57742,1,362.67,3861.33,78.51,0,''),
(57742,2,402.13,3845.33,78.51,0,''),
(57742,3,462.40,3834.67,80.37,0,''),
(57742,4,469.33,3818.67,85.71,0,''),
(57742,5,470.40,3810.40,81.17,0,''),
(57742,6,512.00,3797.33,81.17,0,''),
(57742,7,533.33,3776.00,77.74,0,''),
(57742,8,554.67,3754.67,79.07,0,''),
(57742,9,555.73,3739.73,81.21,0,''),
(57742,10,560.00,3663.73,85.74,0,''),
(57742,11,560.53,3605.33,94.27,0,''),
(57742,12,564.80,3589.87,94.27,0,''),
(57742,13,574.67,3587.20,94.81,0,''),
(57742,14,579.47,3587.20,95.34,0,''),
(57742,15,620.53,3621.60,129.47,0,''),
(57742,16,629.33,3621.33,134.81,0,''),
(57742,17,666.93,3603.73,147.34,0,''),
(57742,18,699.73,3603.73,142.81,0,''),
(57742,19,830.93,3605.33,175.34,0,''),
(57742,20,841.60,3604.53,175.34,0,''),
(57742,21,885.07,3595.47,192.41,0,''),
(57742,22,891.20,3587.73,192.94,0,''),
(57742,23,896.00,3584.00,192.94,0,''),
(57742,24,902.67,3567.20,192.94,0,''),
(57742,25,924.00,3545.87,192.94,0,''),
(57742,26,933.90,3512.70,189.24,0,'');
