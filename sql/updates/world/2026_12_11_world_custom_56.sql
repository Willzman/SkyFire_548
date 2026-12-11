-- Creature movement fixes: cataclysm zones
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Bomb-Throwing Monkey (34699) guid 8186074, The Lost Isles: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8186074;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8186074;
DELETE FROM `waypoint_data` WHERE `id`=81860740;

-- generated (replace if real data turns up): Bomb-Throwing Monkey (34699) guid 8186282, The Lost Isles: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8186282;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8186282;
DELETE FROM `waypoint_data` WHERE `id`=81862820;

-- generated (replace if real data turns up): Tempest's Reach Watchman (37716) guid 235016, Gilneas: pauses 5 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2350160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2350160,1,-1994.330,901.160,57.289,1.9740,8000,0,0,100,0),
(2350160,2,-1987.090,884.189,60.006,0.0000,0,0,0,100,0),
(2350160,3,-1977.620,866.330,64.442,0.0000,0,0,0,100,0),
(2350160,4,-1977.660,850.123,64.317,0.0000,0,0,0,100,0),
(2350160,5,-1993.070,835.024,66.029,0.0000,0,0,0,100,0),
(2350160,6,-2004.240,827.311,66.029,3.7459,5000,0,0,100,0),
(2350160,7,-1993.070,835.024,66.029,0.0000,0,0,0,100,0),
(2350160,8,-1977.660,850.123,64.317,0.0000,0,0,0,100,0),
(2350160,9,-1977.620,866.330,64.442,0.0000,0,0,0,100,0),
(2350160,10,-1987.090,884.189,60.006,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9565814, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95658140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658140,1,906.160,2323.710,5.820,0.0000,7000,0,0,100,0),
(95658140,2,905.200,2323.420,5.910,0.0000,4000,0,0,100,0),
(95658140,3,902.610,2322.710,6.130,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 227051, Deepholm: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=227051;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227051;
DELETE FROM `waypoint_data` WHERE `id`=2270510;

-- generated (replace if real data turns up): Jaspertip Crystal-gorger (43171) guid 9565604, Deepholm: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565604;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565604;
DELETE FROM `waypoint_data` WHERE `id`=95656040;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 228289, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2282890;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282890,1,685.143,-682.607,9.560,0.0000,3000,0,0,100,0),
(2282890,2,684.745,-683.524,9.560,0.0000,0,0,0,100,0),
(2282890,3,686.244,-684.584,9.556,0.0000,7000,0,0,100,0),
(2282890,4,687.769,-685.663,11.177,0.0000,0,0,0,100,0),
(2282890,5,688.051,-685.438,10.819,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783651, Kezan: spawn moved 39 yd onto its own path (point 7)
UPDATE `creature` SET `position_x`=-8142.900,`position_y`=1779.230,`position_z`=193.101 WHERE `guid`=9783651;

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783650, Kezan: spawn moved 44 yd onto its own path (point 17)
UPDATE `creature` SET `position_x`=-8442.080,`position_y`=1662.200,`position_z`=193.101 WHERE `guid`=9783650;

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783649, Kezan: spawn moved 39 yd onto its own path (point 15)
UPDATE `creature` SET `position_x`=-8153.800,`position_y`=1248.940,`position_z`=193.101 WHERE `guid`=9783649;

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783645, Kezan: spawn moved 36 yd onto its own path (point 10)
UPDATE `creature` SET `position_x`=-8453.660,`position_y`=1574.300,`position_z`=193.101 WHERE `guid`=9783645;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783691, The Lost Isles: spawn moved 84 yd onto its own path (point 2)
UPDATE `creature` SET `position_x`=934.880,`position_y`=2338.080,`position_z`=6.450 WHERE `guid`=9783691;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783690, The Lost Isles: spawn moved 203 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=916.690,`position_y`=2327.700,`position_z`=5.150 WHERE `guid`=9783690;

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226715, Deepholm: spawn moved 48 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=1557.330,`position_y`=-113.140,`position_z`=19.160 WHERE `guid`=226715;

-- generated (replace if real data turns up): Energized Geode (43254) guid 227595, Deepholm: spawn moved 68 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=804.190,`position_y`=320.000,`position_z`=-66.990 WHERE `guid`=227595;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5064, Tol Barad Peninsula: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (5064,5065);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(5064,5064,0,0,2,0,0),
(5064,5065,5.5,156,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=5065;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5065;
DELETE FROM `waypoint_data` WHERE `id`=50650;

-- generated (replace if real data turns up): Forgotten Ghoul (46569) guid 5470, Tol Barad Peninsula: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (5470,9565869);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(5470,5470,0,0,2,0,0),
(5470,9565869,4.0,179,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565869;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565869;
DELETE FROM `waypoint_data` WHERE `id`=95658690;

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226194, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (226194,226202);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(226194,226194,0,0,2,0,0),
(226194,226202,3.6,173,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=226202;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=226202;
DELETE FROM `waypoint_data` WHERE `id`=2262020;

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226198, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (226198,226199);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(226198,226198,0,0,2,0,0),
(226198,226199,2.4,330,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=226199;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=226199;
DELETE FROM `waypoint_data` WHERE `id`=2261990;

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226204, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (226204,226210);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(226204,226204,0,0,2,0,0),
(226204,226210,3.4,310,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=226210;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=226210;
DELETE FROM `waypoint_data` WHERE `id`=2262100;

-- generated (replace if real data turns up): Energized Geode (43254) guid 226221, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (226221,228974);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(226221,226221,0,0,2,0,0),
(226221,228974,2.0,62,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=228974;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228974;
DELETE FROM `waypoint_data` WHERE `id`=2289740;

-- generated (replace if real data turns up): Living Blood (43123) guid 226676, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (226676,231006);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(226676,226676,0,0,2,0,0),
(226676,231006,2.0,285,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=231006;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231006;
DELETE FROM `waypoint_data` WHERE `id`=2310060;

-- generated (replace if real data turns up): Living Blood (43123) guid 226678, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (226678,231007);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(226678,226678,0,0,2,0,0),
(226678,231007,2.0,45,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=231007;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231007;
DELETE FROM `waypoint_data` WHERE `id`=2310070;

-- generated (replace if real data turns up): Defaced Earthrager (44076) guid 226736, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (226736,226739);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(226736,226736,0,0,2,0,0),
(226736,226739,4.6,239,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=226739;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=226739;
DELETE FROM `waypoint_data` WHERE `id`=2267390;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 227390, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (227390,231685);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(227390,227390,0,0,2,0,0),
(227390,231685,5.2,334,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=231685;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231685;
DELETE FROM `waypoint_data` WHERE `id`=2316850;

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 227406, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (227406,227408);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(227406,227406,0,0,2,0,0),
(227406,227408,5.4,227,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=227408;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227408;
DELETE FROM `waypoint_data` WHERE `id`=2274080;

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 227423, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (227423,227438);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(227423,227423,0,0,2,0,0),
(227423,227438,5.9,95,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=227438;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227438;
DELETE FROM `waypoint_data` WHERE `id`=2274380;

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 227435, Deepholm: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (227435,9565614,232781);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(227435,227435,0,0,2,0,0),
(227435,9565614,2.4,174,2,0,0),
(227435,232781,5.9,240,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565614;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565614;
DELETE FROM `waypoint_data` WHERE `id`=95656140;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=232781;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=232781;
DELETE FROM `waypoint_data` WHERE `id`=2327810;

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 228237, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (228237,231179);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(228237,228237,0,0,2,0,0),
(228237,231179,3.0,149,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=231179;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231179;
DELETE FROM `waypoint_data` WHERE `id`=2311790;

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 228367, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (228367,231173);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(228367,228367,0,0,2,0,0),
(228367,231173,2.0,308,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=231173;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231173;
DELETE FROM `waypoint_data` WHERE `id`=2311730;

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 231704, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (231704,9565713);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(231704,231704,0,0,2,0,0),
(231704,9565713,5.6,17,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565713;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565713;
DELETE FROM `waypoint_data` WHERE `id`=95657130;

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 231805, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (231805,9565717);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(231805,231805,0,0,2,0,0),
(231805,9565717,3.3,347,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565717;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565717;
DELETE FROM `waypoint_data` WHERE `id`=95657170;

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 231843, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (231843,9565612);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(231843,231843,0,0,2,0,0),
(231843,9565612,5.5,46,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565612;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565612;
DELETE FROM `waypoint_data` WHERE `id`=95656120;

-- generated (replace if real data turns up): Jaspertip Swarmer (42521) guid 231874, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (231874,231880);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(231874,231874,0,0,2,0,0),
(231874,231880,3.8,255,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=231880;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231880;
DELETE FROM `waypoint_data` WHERE `id`=2318800;

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 232779, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (232779,9565613);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(232779,232779,0,0,2,0,0),
(232779,9565613,2.7,181,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565613;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565613;
DELETE FROM `waypoint_data` WHERE `id`=95656130;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236410, Gilneas City: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (236410,236468);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(236410,236410,0,0,2,0,0),
(236410,236468,3.7,201,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=236468;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236468;
DELETE FROM `waypoint_data` WHERE `id`=2364680;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236412, Gilneas City: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (236412,236465);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(236412,236412,0,0,2,0,0),
(236412,236465,5.3,4,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=236465;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236465;
DELETE FROM `waypoint_data` WHERE `id`=2364650;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236423, Gilneas City: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (236423,236425);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(236423,236423,0,0,2,0,0),
(236423,236425,3.2,313,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=236425;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236425;
DELETE FROM `waypoint_data` WHERE `id`=2364250;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236428, Gilneas City: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (236428,236473);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(236428,236428,0,0,2,0,0),
(236428,236473,3.7,95,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=236473;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236473;
DELETE FROM `waypoint_data` WHERE `id`=2364730;

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 9565609, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565609,9565611);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565609,9565609,0,0,2,0,0),
(9565609,9565611,2.0,140,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565611;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565611;
DELETE FROM `waypoint_data` WHERE `id`=95656110;

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565694, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565694,9565699);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565694,9565694,0,0,2,0,0),
(9565694,9565699,4.6,73,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565699;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565699;
DELETE FROM `waypoint_data` WHERE `id`=95656990;

-- generated (replace if real data turns up): Robo-Chick (49773) guid 9565817, Kezan: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565817,9565819);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565817,9565817,0,0,2,0,0),
(9565817,9565819,2.4,202,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565819;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565819;
DELETE FROM `waypoint_data` WHERE `id`=95658190;

-- generated (replace if real data turns up): Suspicious Villager (47657) guid 9565902, Tol Barad Peninsula: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565902,9565903);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565902,9565902,0,0,2,0,0),
(9565902,9565903,4.9,310,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565903;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565903;
DELETE FROM `waypoint_data` WHERE `id`=95659030;

-- generated (replace if real data turns up): Red Mist (43370) guid 9783629, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9783629,9783642);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9783629,9783629,0,0,2,0,0),
(9783629,9783642,3.9,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783642;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783642;
DELETE FROM `waypoint_data` WHERE `id`=97836420;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890179, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890179,9890191);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890179,9890179,0,0,2,0,0),
(9890179,9890191,2.0,10,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890191;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890191;
DELETE FROM `waypoint_data` WHERE `id`=98901910;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890180, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890180,9890187);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890180,9890180,0,0,2,0,0),
(9890180,9890187,4.5,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890187;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890187;
DELETE FROM `waypoint_data` WHERE `id`=98901870;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890200, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890200,9890211);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890200,9890200,0,0,2,0,0),
(9890200,9890211,2.0,307,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890211;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890211;
DELETE FROM `waypoint_data` WHERE `id`=98902110;

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920811, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9920811,9920812);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9920811,9920811,0,0,2,0,0),
(9920811,9920812,4.0,44,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9920812;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9920812;
DELETE FROM `waypoint_data` WHERE `id`=99208120;

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920824, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9920824,9920872);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9920824,9920824,0,0,2,0,0),
(9920824,9920872,3.2,359,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9920872;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9920872;
DELETE FROM `waypoint_data` WHERE `id`=99208720;
