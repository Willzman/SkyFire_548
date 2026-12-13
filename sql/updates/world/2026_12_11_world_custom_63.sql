-- Creature movement fixes: northrend
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Winterhoof Wind Rider (24132) guid 9565320, Howling Fjord: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565320;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565320;
DELETE FROM `waypoint_data` WHERE `id`=95653200;

-- generated (replace if real data turns up): Skadir Longboatsman (25521) guid 56327, Borean Tundra: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=56327;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=56327;
DELETE FROM `waypoint_data` WHERE `id`=563270;

-- generated (replace if real data turns up): Skadir Raider (25522) guid 56752, Borean Tundra: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=56752;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=56752;
DELETE FROM `waypoint_data` WHERE `id`=567520;

-- generated (replace if real data turns up): Coldarra Spellbinder (25719) guid 122683, Borean Tundra: pauses 3 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=1226830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1226830,1,3817.920,6550.510,171.412,3.9741,6000,0,0,100,0),
(1226830,2,3839.150,6573.840,167.716,0.0000,0,0,0,100,0),
(1226830,3,3856.670,6592.440,165.859,0.0000,0,0,0,100,0),
(1226830,4,3878.960,6602.820,165.817,0.4358,3000,0,0,100,0),
(1226830,5,3856.670,6592.440,165.859,0.0000,0,0,0,100,0),
(1226830,6,3839.150,6573.840,167.716,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Balargarde Elite (31030) guid 9565454, Icecrown: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565454;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565454;
DELETE FROM `waypoint_data` WHERE `id`=95654540;

-- generated (replace if real data turns up): Balargarde Elite (31030) guid 9565455, Icecrown: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565455;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565455;
DELETE FROM `waypoint_data` WHERE `id`=95654550;

-- generated (replace if real data turns up): Balargarde Elite (31030) guid 9565457, Icecrown: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565457;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565457;
DELETE FROM `waypoint_data` WHERE `id`=95654570;

-- generated (replace if real data turns up): Balargarde Elite (31030) guid 9565458, Icecrown: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565458;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565458;
DELETE FROM `waypoint_data` WHERE `id`=95654580;

-- generated (replace if real data turns up): Balargarde Elite (31030) guid 9565459, Icecrown: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565459;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565459;
DELETE FROM `waypoint_data` WHERE `id`=95654590;

-- generated (replace if real data turns up): Winterhoof Wind Rider (24132) guid 9565311, Howling Fjord: spawn moved 79 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=1970.740,`position_y`=-4039.250,`position_z`=245.620 WHERE `guid`=9565311;

-- generated (replace if real data turns up): Winterhoof Wind Rider (24132) guid 9565318, Howling Fjord: spawn moved 84 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=1970.740,`position_y`=-4039.250,`position_z`=245.620 WHERE `guid`=9565318;

-- generated (replace if real data turns up): Reanimated Frost Wyrm (26841) guid 40497, Dragonblight: spawn moved 37 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=4716.780,`position_y`=833.621,`position_z`=169.001 WHERE `guid`=40497;

-- generated (replace if real data turns up): Azure Drake (27682) guid 99083, Dragonblight: spawn moved 38 yd onto its own path (point 33)
UPDATE `creature` SET `position_x`=3610.070,`position_y`=345.174,`position_z`=204.708 WHERE `guid`=99083;

-- generated (replace if real data turns up): Azure Drake (27682) guid 99084, Dragonblight: spawn moved 30 yd onto its own path (point 9)
UPDATE `creature` SET `position_x`=3406.760,`position_y`=247.066,`position_z`=151.946 WHERE `guid`=99084;

-- generated (replace if real data turns up): Azure Drake (27682) guid 99085, Dragonblight: spawn moved 39 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=3469.750,`position_y`=211.101,`position_z`=252.106 WHERE `guid`=99085;

-- generated (replace if real data turns up): Azure Drake (27682) guid 99086, Dragonblight: spawn moved 46 yd onto its own path (point 6)
UPDATE `creature` SET `position_x`=3379.040,`position_y`=241.637,`position_z`=154.763 WHERE `guid`=99086;

-- generated (replace if real data turns up): Algar the Chosen (29872) guid 8326701, Zul'Drak: spawn moved 117 yd onto its own path (point 8)
UPDATE `creature` SET `position_x`=6122.670,`position_y`=-2069.330,`position_z`=234.460 WHERE `guid`=8326701;

-- generated (replace if real data turns up): Viscous Oil (30325) guid 203051, The Storm Peaks: spawn moved 50 yd onto its own path (point 7)
UPDATE `creature` SET `position_x`=7246.490,`position_y`=-2122.930,`position_z`=778.221 WHERE `guid`=203051;

-- generated (replace if real data turns up): Vyragosa (32630) guid 202447, The Storm Peaks: spawn moved 280 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=6614.790,`position_y`=-875.755,`position_z`=812.765 WHERE `guid`=202447;

-- generated (replace if real data turns up): Rune Reaver (26268) guid 110571, Grizzly Hills: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (110571,110572);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(110571,110571,0,0,2,0,0),
(110571,110572,5.5,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=110572;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=110572;
DELETE FROM `waypoint_data` WHERE `id`=1105720;

-- generated (replace if real data turns up): Wrathstrike Gargoyle (31040) guid 121754, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (121754,134808);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(121754,121754,0,0,2,0,0),
(121754,134808,2.0,290,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=134808;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=134808;
DELETE FROM `waypoint_data` WHERE `id`=1348080;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 121879, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (121879,9732528);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(121879,121879,0,0,2,0,0),
(121879,9732528,4.4,170,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9732528;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9732528;
DELETE FROM `waypoint_data` WHERE `id`=97325280;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 121883, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (121883,121898);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(121883,121883,0,0,2,0,0),
(121883,121898,5.9,212,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=121898;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=121898;
DELETE FROM `waypoint_data` WHERE `id`=1218980;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 121888, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (121888,121890);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(121888,121888,0,0,2,0,0),
(121888,121890,4.9,338,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=121890;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=121890;
DELETE FROM `waypoint_data` WHERE `id`=1218900;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 121901, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (121901,121902);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(121901,121901,0,0,2,0,0),
(121901,121902,2.0,240,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=121902;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=121902;
DELETE FROM `waypoint_data` WHERE `id`=1219020;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 121930, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (121930,121931);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(121930,121930,0,0,2,0,0),
(121930,121931,2.5,313,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=121931;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=121931;
DELETE FROM `waypoint_data` WHERE `id`=1219310;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 122039, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (122039,122040);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(122039,122039,0,0,2,0,0),
(122039,122040,5.8,2,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=122040;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=122040;
DELETE FROM `waypoint_data` WHERE `id`=1220400;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 122046, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (122046,122074);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(122046,122046,0,0,2,0,0),
(122046,122074,2.6,112,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=122074;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=122074;
DELETE FROM `waypoint_data` WHERE `id`=1220740;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 122078, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (122078,122080);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(122078,122078,0,0,2,0,0),
(122078,122080,2.0,205,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=122080;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=122080;
DELETE FROM `waypoint_data` WHERE `id`=1220800;

-- generated (replace if real data turns up): Decomposed Ghoul (31812) guid 122117, Icecrown: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (122117,122119);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(122117,122117,0,0,2,0,0),
(122117,122119,5.5,154,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=122119;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=122119;
DELETE FROM `waypoint_data` WHERE `id`=1221190;

-- generated (replace if real data turns up): Let Them Not Rise! Rat (27276) guid 9565344, Dragonblight: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565344,9565346);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565344,9565344,0,0,2,0,0),
(9565344,9565346,5.6,195,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565346;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565346;
DELETE FROM `waypoint_data` WHERE `id`=95653460;

-- generated (replace if real data turns up): Let Them Not Rise! Rat (27276) guid 9565347, Dragonblight: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565347,9565349);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565347,9565347,0,0,2,0,0),
(9565347,9565349,3.8,8,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565349;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565349;
DELETE FROM `waypoint_data` WHERE `id`=95653490;

-- generated (replace if real data turns up): Let Them Not Rise! Rat (27276) guid 9565383, Dragonblight: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565383,9565385);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565383,9565383,0,0,2,0,0),
(9565383,9565385,3.9,221,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565385;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565385;
DELETE FROM `waypoint_data` WHERE `id`=95653850;

-- generated (replace if real data turns up): Let Them Not Rise! Rat (27276) guid 9565388, Dragonblight: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565388,9565393);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565388,9565388,0,0,2,0,0),
(9565388,9565393,4.6,134,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565393;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565393;
DELETE FROM `waypoint_data` WHERE `id`=95653930;

-- generated (replace if real data turns up): Infinite Assailant (27896) guid 9565418, Dragonblight: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565418,9565424);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565418,9565418,0,0,2,0,0),
(9565418,9565424,5.6,243,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565424;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565424;
DELETE FROM `waypoint_data` WHERE `id`=95654240;

-- generated (replace if real data turns up): Infinite Assailant (27896) guid 9565419, Dragonblight: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565419,9565420);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565419,9565419,0,0,2,0,0),
(9565419,9565420,5.7,168,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565420;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565420;
DELETE FROM `waypoint_data` WHERE `id`=95654200;

-- generated (replace if real data turns up): Infinite Chrono-Magus (27898) guid 9565421, Dragonblight: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565421,9565423,9785064);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565421,9565421,0,0,2,0,0),
(9565421,9565423,3.1,236,2,0,0),
(9565421,9785064,3.6,189,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565423;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565423;
DELETE FROM `waypoint_data` WHERE `id`=95654230;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9785064;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9785064;
DELETE FROM `waypoint_data` WHERE `id`=97850640;
