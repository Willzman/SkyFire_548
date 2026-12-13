-- Natural movement: outland
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/natfix.py (out-and-back flyers loop, tiny shuffles stand or wander) and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Dragonmaw Pitfighter (23150) guid 52232, Shadowmoon Valley: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=52232;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=52232;
DELETE FROM `waypoint_data` WHERE `id`=522320;

-- generated (replace if real data turns up): Dragonmaw Pitfighter (23150) guid 52236, Shadowmoon Valley: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=52236;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=52236;
DELETE FROM `waypoint_data` WHERE `id`=522360;

-- generated (replace if real data turns up): Dragonmaw Pitfighter (23150) guid 52237, Shadowmoon Valley: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=52237;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=52237;
DELETE FROM `waypoint_data` WHERE `id`=522370;

-- generated (replace if real data turns up): Dragonmaw Pitfighter (23150) guid 52259, Shadowmoon Valley: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=52259;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=52259;
DELETE FROM `waypoint_data` WHERE `id`=522590;

-- generated (replace if real data turns up): Dragonmaw Pitfighter (23150) guid 52261, Shadowmoon Valley: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=52261;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=52261;
DELETE FROM `waypoint_data` WHERE `id`=522610;

-- generated (replace if real data turns up): Dragonmaw Pitfighter (23150) guid 52263, Shadowmoon Valley: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=52263;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=52263;
DELETE FROM `waypoint_data` WHERE `id`=522630;

-- generated (replace if real data turns up): Dragonmaw Pitfighter (23150) guid 52264, Shadowmoon Valley: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=52264;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=52264;
DELETE FROM `waypoint_data` WHERE `id`=522640;

-- generated (replace if real data turns up): Lieutenant Commander Thalvos (16978) guid 59381, Hellfire Peninsula: shuffled back and forth over 6 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=59381;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=59381;
DELETE FROM `waypoint_data` WHERE `id`=593810;

-- generated (replace if real data turns up): Captured Halaani Blood Knight (19151) guid 68488, Nagrand: shuffled back and forth over 7 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=68488;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=68488;
DELETE FROM `waypoint_data` WHERE `id`=684880;

-- generated (replace if real data turns up): Culuthas Scan Target Dummy (21157) guid 74222, Netherstorm: shuffled back and forth over 8 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=74222;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=74222;
DELETE FROM `waypoint_data` WHERE `id`=742220;

-- generated (replace if real data turns up): Overlord Or'barokh (21769) guid 76072, Shadowmoon Valley: shuffled back and forth over 7 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=76072;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=76072;
DELETE FROM `waypoint_data` WHERE `id`=760720;

-- generated (replace if real data turns up): Fleshfiend (20340) guid 9564921, Netherstorm: shuffled back and forth over 6 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9564921;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564921;
DELETE FROM `waypoint_data` WHERE `id`=95649210;

-- generated (replace if real data turns up): Wood Mite (22419) guid 9565021, Terokkar Forest: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565021;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565021;
DELETE FROM `waypoint_data` WHERE `id`=95650210;

-- generated (replace if real data turns up): Illidari Ravager (22857) guid 9565041, Shadowmoon Valley: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565041;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565041;
DELETE FROM `waypoint_data` WHERE `id`=95650410;

-- generated (replace if real data turns up): Shadowhoof Assassin (22858) guid 9565042, Shadowmoon Valley: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565042;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565042;
DELETE FROM `waypoint_data` WHERE `id`=95650420;

-- generated (replace if real data turns up): Slavering Slave (23246) guid 9565049, Blade's Edge Mountains: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565049;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565049;
DELETE FROM `waypoint_data` WHERE `id`=95650490;

-- generated (replace if real data turns up): Slavering Slave (23246) guid 9565054, Blade's Edge Mountains: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565054;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565054;
DELETE FROM `waypoint_data` WHERE `id`=95650540;

-- generated (replace if real data turns up): Slavering Slave (23246) guid 9565057, Blade's Edge Mountains: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565057;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565057;
DELETE FROM `waypoint_data` WHERE `id`=95650570;

-- generated (replace if real data turns up): Silvermoon City Guardian (51796) guid 9565078, Eversong Woods: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565078;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565078;
DELETE FROM `waypoint_data` WHERE `id`=95650780;

-- generated (replace if real data turns up): Magic Sucker Device Spawner (22260) guid 9723267, Hellfire Peninsula: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9723267;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9723267;
DELETE FROM `waypoint_data` WHERE `id`=97232670;

-- generated (replace if real data turns up): Trainee Sinthar (18628) guid 9781890, Silvermoon City: shuffled back and forth over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9781890;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9781890;
DELETE FROM `waypoint_data` WHERE `id`=97818900;

-- generated (replace if real data turns up): Windy Cloud (24222) guid 7202, Nagrand: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=72020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(72020,1,-972.757,7128.150,38.267,0.0000,0,0,0,100,0),
(72020,2,-884.202,7166.920,38.979,0.0000,0,0,0,100,0),
(72020,3,-795.648,7205.700,39.690,0.0000,0,0,0,100,0),
(72020,4,-884.202,7166.925,38.978,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Windy Cloud (24222) guid 52403, Nagrand: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=524030;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(524030,1,-2369.100,6513.950,45.472,1.1941,0,0,0,100,0),
(524030,2,-2383.580,6477.350,27.934,0.0000,0,0,0,100,0),
(524030,3,-2395.760,6431.190,22.485,0.0000,0,0,0,100,0),
(524030,4,-2381.160,6457.170,20.261,0.0000,0,0,0,100,0),
(524030,5,-2361.860,6463.520,20.378,0.0000,0,0,0,100,0),
(524030,6,-2342.570,6469.870,20.236,0.0000,0,0,0,100,0),
(524030,7,-2323.270,6476.230,21.267,0.0000,0,0,0,100,0),
(524030,8,-2303.980,6482.580,21.220,0.0000,0,0,0,100,0),
(524030,9,-2284.680,6488.930,16.614,0.0000,0,0,0,100,0),
(524030,10,-2197.570,6495.500,25.777,0.0000,0,0,0,100,0),
(524030,11,-2145.820,6435.280,42.102,0.0000,0,0,0,100,0),
(524030,12,-2088.905,6387.605,50.920,0.0000,0,0,0,100,0),
(524030,13,-2031.990,6339.930,59.739,0.0000,0,0,0,100,0),
(524030,14,-1950.560,6362.550,59.919,0.0000,0,0,0,100,0),
(524030,15,-1885.450,6416.220,55.204,0.0000,0,0,0,100,0),
(524030,16,-1835.140,6448.190,53.183,0.0000,0,0,0,100,0),
(524030,17,-1784.830,6480.160,51.163,0.0000,0,0,0,100,0),
(524030,18,-1839.980,6482.685,65.945,0.0000,0,0,0,100,0),
(524030,19,-1895.130,6485.210,80.728,0.0000,0,0,0,100,0),
(524030,20,-1950.280,6487.740,95.511,0.0000,0,0,0,100,0),
(524030,21,-2005.430,6490.270,110.293,0.0000,0,0,0,100,0),
(524030,22,-2024.650,6499.350,111.600,0.0000,0,0,0,100,0),
(524030,23,-2043.860,6508.440,89.904,0.0000,0,0,0,100,0),
(524030,24,-2063.070,6517.520,79.710,0.0000,0,0,0,100,0),
(524030,25,-2082.290,6526.600,69.515,0.0000,0,0,0,100,0),
(524030,26,-2159.160,6562.930,28.736,2.7001,0,0,0,100,0),
(524030,27,-2229.140,6546.603,34.315,0.0000,0,0,0,100,0),
(524030,28,-2299.120,6530.277,39.893,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Nether Drake (18877) guid 67588, Netherstorm: flew its route out and back with pauses: now loops, straight back to the start; way back lifted over what was in it
DELETE FROM `waypoint_data` WHERE `id`=675880;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(675880,1,3908.430,1375.500,-126.860,0.0000,0,0,0,100,0),
(675880,2,3898.790,1381.150,-120.396,0.0000,0,0,0,100,0),
(675880,3,3889.150,1386.790,-130.842,0.0000,0,0,0,100,0),
(675880,4,3898.790,1381.145,-122.579,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Shattered Sun Bombardier (25144) guid 85370, Isle of Quel'Danas: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=853700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(853700,1,12449.200,-7358.390,44.326,6.2011,0,0,0,100,0),
(853700,2,12370.900,-7351.950,40.227,0.0000,0,0,0,100,0),
(853700,3,12276.400,-7342.370,36.600,0.0000,0,0,0,100,0),
(853700,4,12181.900,-7332.790,32.973,0.0000,0,0,0,100,0),
(853700,5,12130.700,-7332.935,31.331,0.0000,0,0,0,100,0),
(853700,6,12079.500,-7333.080,29.689,0.0000,0,0,0,100,0),
(853700,7,12012.550,-7333.195,33.150,0.0000,0,0,0,100,0),
(853700,8,11945.600,-7333.310,36.611,0.0000,0,0,0,100,0),
(853700,9,11883.600,-7331.540,81.601,0.0000,0,0,0,100,0),
(853700,10,11821.600,-7329.770,126.591,0.0000,0,0,0,100,0),
(853700,11,11887.800,-7337.290,86.744,0.0000,0,0,0,100,0),
(853700,12,11954.000,-7344.800,46.896,0.0000,0,0,0,100,0),
(853700,13,12005.250,-7338.390,43.624,0.0000,0,0,0,100,0),
(853700,14,12056.500,-7331.980,40.353,0.0000,0,0,0,100,0),
(853700,15,12107.800,-7325.570,37.081,0.0000,0,0,0,100,0),
(853700,16,12159.100,-7319.160,33.809,0.0000,0,0,0,100,0),
(853700,17,12247.000,-7333.690,35.787,0.0000,0,0,0,100,0),
(853700,18,12335.000,-7348.210,37.765,0.0000,0,0,0,100,0),
(853700,19,12392.600,-7343.825,36.552,0.0000,0,0,0,100,0),
(853700,20,12450.200,-7339.440,35.338,0.0000,0,0,0,100,0),
(853700,21,12507.850,-7335.060,34.124,0.0000,0,0,0,100,0),
(853700,22,12565.500,-7330.680,32.911,0.0759,0,0,0,100,0),
(853700,23,12507.350,-7344.535,38.618,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Nether Drake (18877) guid 9564882, Netherstorm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95648820;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95648820,1,4010.820,1462.080,-120.714,0.0000,0,0,0,100,0),
(95648820,2,4049.850,1453.450,-122.062,0.0000,300,0,0,100,0),
(95648820,3,4051.710,1416.550,-123.597,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Nether Drake (18877) guid 9564883, Netherstorm: 2-point flight (back and forth 26 yd) becomes an oval around its points; way back lifted over what was in it
DELETE FROM `waypoint_data` WHERE `id`=95648830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95648830,1,3923.340,1495.740,-117.611,0.0000,0,0,0,100,0),
(95648830,2,3926.653,1491.254,-117.611,0.0000,0,0,0,100,0),
(95648830,3,3935.534,1488.581,-117.611,0.0000,0,0,0,100,0),
(95648830,4,3944.783,1489.288,-117.611,0.0000,0,0,0,100,0),
(95648830,5,3948.980,1492.960,-117.611,0.0000,0,0,0,100,0),
(95648830,6,3945.667,1497.446,-117.611,0.0000,0,0,0,100,0),
(95648830,7,3936.785,1500.119,-117.611,0.0000,0,0,0,100,0),
(95648830,8,3932.161,1499.766,-109.346,0.0000,0,0,0,100,0),
(95648830,9,3927.537,1499.412,-117.611,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Nether Drake (18877) guid 9564884, Netherstorm: 2-point flight (back and forth 30 yd) becomes an oval around its points
DELETE FROM `waypoint_data` WHERE `id`=95648840;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95648840,1,3974.230,1390.460,-127.100,0.0000,0,0,0,100,0),
(95648840,2,3969.819,1395.329,-127.100,0.0000,0,0,0,100,0),
(95648840,3,3959.094,1397.416,-127.100,0.0000,0,0,0,100,0),
(95648840,4,3948.337,1395.498,-127.100,0.0000,0,0,0,100,0),
(95648840,5,3943.850,1390.700,-127.100,0.0000,0,0,0,100,0),
(95648840,6,3948.261,1385.831,-127.100,0.0000,0,0,0,100,0),
(95648840,7,3958.986,1383.744,-127.100,0.0000,0,0,0,100,0),
(95648840,8,3969.743,1385.662,-127.100,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Nether Drake (18877) guid 9564886, Netherstorm: flew its route out and back with pauses: now loops, straight back to the start; way back lifted over what was in it
DELETE FROM `waypoint_data` WHERE `id`=95648860;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95648860,1,4171.250,1487.550,-120.397,0.0000,0,0,0,100,0),
(95648860,2,4184.770,1484.210,-114.915,0.0000,0,0,0,100,0),
(95648860,3,4198.300,1480.880,-127.365,0.0000,0,0,0,100,0),
(95648860,4,4184.775,1484.215,-119.670,0.0000,0,0,0,100,0);
