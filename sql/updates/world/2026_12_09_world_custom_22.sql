-- Creature movement fixes: cataclysm zones
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- from TC 4.4.2: Duskhaven Villager (36453) guid 236820, Gilneas: adds the path from TC 4.4.2 at the same spot
DELETE FROM `waypoint_data` WHERE `id`=2368200;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2368200,1,-1873.370,2279.370,42.273,0.0000,0,0,0,100,0),
(2368200,2,-1860.160,2292.930,42.378,0.0000,0,0,0,100,0),
(2368200,3,-1842.650,2312.360,39.955,0.0000,0,0,0,100,0),
(2368200,4,-1855.880,2297.680,42.344,0.0000,0,0,0,100,0),
(2368200,5,-1860.160,2292.930,42.378,0.0000,0,0,0,100,0),
(2368200,6,-1873.370,2279.370,42.273,0.0000,0,0,0,100,0),
(2368200,7,-1887.170,2264.310,42.448,0.0000,0,0,0,100,0),
(2368200,8,-1894.900,2256.850,42.448,0.0000,0,0,0,100,0),
(2368200,9,-1903.940,2248.110,42.436,0.0000,0,0,0,100,0),
(2368200,10,-1894.900,2256.850,42.448,0.0000,0,0,0,100,0),
(2368200,11,-1887.170,2264.310,42.448,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 236820,2368200,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=36453 ON DUPLICATE KEY UPDATE `path_id`=2368200;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=236820;

-- from TC 4.4.2: Tempest's Reach Watchman (37716) guid 234978, Gilneas: adds the path from TC 4.4.2 at the same spot
DELETE FROM `waypoint_data` WHERE `id`=2349780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2349780,1,-1920.990,915.005,80.652,0.0000,0,0,0,100,0),
(2349780,2,-1940.850,919.736,77.102,0.0000,0,0,0,100,0),
(2349780,3,-1920.990,915.005,80.652,0.0000,0,0,0,100,0),
(2349780,4,-1904.310,919.311,81.128,0.0000,0,0,0,100,0),
(2349780,5,-1877.560,940.715,78.463,0.0000,0,0,0,100,0),
(2349780,6,-1883.270,971.464,76.760,0.0000,0,0,0,100,0),
(2349780,7,-1886.760,988.542,75.086,0.0000,0,0,0,100,0),
(2349780,8,-1880.540,1013.760,69.192,0.0000,0,0,0,100,0),
(2349780,9,-1879.960,1030.520,65.194,0.0000,147,0,0,100,0),
(2349780,10,-1880.540,1013.760,69.192,0.0000,0,0,0,100,0),
(2349780,11,-1886.760,988.542,75.086,0.0000,0,0,0,100,0),
(2349780,12,-1883.270,971.464,76.760,0.0000,0,0,0,100,0),
(2349780,13,-1877.560,940.715,78.463,0.0000,0,0,0,100,0),
(2349780,14,-1904.310,919.311,81.128,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 234978,2349780,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=37716 ON DUPLICATE KEY UPDATE `path_id`=2349780;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=234978;

-- from TC 4.4.2: Tempest's Reach Watchman (37716) guid 235016, Gilneas: adds the path from TC 4.4.2 at the same spot
DELETE FROM `waypoint_data` WHERE `id`=2350160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2350160,1,-1994.330,901.160,57.289,0.0000,0,0,0,100,0),
(2350160,2,-1987.090,884.189,60.006,0.0000,0,0,0,100,0),
(2350160,3,-1977.620,866.330,64.442,0.0000,0,0,0,100,0),
(2350160,4,-1977.660,850.123,64.317,0.0000,0,0,0,100,0),
(2350160,5,-1993.070,835.024,66.029,0.0000,0,0,0,100,0),
(2350160,6,-2004.240,827.311,66.029,0.0000,0,0,0,100,0),
(2350160,7,-1993.070,835.024,66.029,0.0000,0,0,0,100,0),
(2350160,8,-1977.660,850.123,64.317,0.0000,0,0,0,100,0),
(2350160,9,-1977.620,866.330,64.442,0.0000,0,0,0,100,0),
(2350160,10,-1987.090,884.189,60.006,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 235016,2350160,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=37716 ON DUPLICATE KEY UPDATE `path_id`=2350160;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=235016;

-- from TC 4.4.2: Tempest's Reach Watchman (37716) guid 235019, Gilneas: adds the path from TC 4.4.2 at the same spot
DELETE FROM `waypoint_data` WHERE `id`=2350190;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2350190,1,-2067.860,969.212,68.709,0.0000,0,0,0,100,0),
(2350190,2,-2078.330,985.266,65.650,0.0000,0,0,0,100,0),
(2350190,3,-2088.240,996.825,63.325,0.0000,0,0,0,100,0),
(2350190,4,-2078.330,985.266,65.650,0.0000,0,0,0,100,0),
(2350190,5,-2067.860,969.212,68.709,0.0000,0,0,0,100,0),
(2350190,6,-2056.200,951.641,70.049,0.0000,0,0,0,100,0),
(2350190,7,-2038.590,942.616,69.044,0.0000,0,0,0,100,0),
(2350190,8,-2019.120,939.774,64.905,0.0000,0,0,0,100,0),
(2350190,9,-2009.150,933.618,62.094,0.0000,0,0,0,100,0),
(2350190,10,-2019.120,939.774,64.905,0.0000,0,0,0,100,0),
(2350190,11,-2038.590,942.616,69.044,0.0000,0,0,0,100,0),
(2350190,12,-2056.200,951.641,70.049,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 235019,2350190,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=37716 ON DUPLICATE KEY UPDATE `path_id`=2350190;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=235019;

-- from TC 4.4.2: Lord Walden (37733) guid 234938, Gilneas: adds the path from TC 4.4.2 at the same spot
DELETE FROM `waypoint_data` WHERE `id`=2349380;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2349380,1,-1903.320,956.846,76.665,0.0000,0,0,0,100,0),
(2349380,2,-1893.910,945.547,77.560,0.0000,0,0,0,100,0),
(2349380,3,-1903.320,956.846,76.665,0.0000,0,0,0,100,0),
(2349380,4,-1908.820,970.604,76.378,0.0000,0,0,0,100,0),
(2349380,5,-1919.600,983.722,77.739,0.0000,0,0,0,100,0),
(2349380,6,-1924.320,979.880,77.738,0.0000,0,0,0,100,0),
(2349380,7,-1929.390,984.134,77.738,0.0000,0,0,0,100,0),
(2349380,8,-1921.170,992.602,86.895,0.0000,0,0,0,100,0),
(2349380,9,-1917.140,988.318,86.896,0.0000,0,0,0,100,0),
(2349380,10,-1921.250,982.896,86.892,0.0000,0,0,0,100,0),
(2349380,11,-1917.140,988.318,86.896,0.0000,0,0,0,100,0),
(2349380,12,-1921.170,992.602,86.895,0.0000,0,0,0,100,0),
(2349380,13,-1929.390,984.134,77.738,0.0000,0,0,0,100,0),
(2349380,14,-1924.320,979.880,77.738,0.0000,0,0,0,100,0),
(2349380,15,-1919.600,983.722,77.739,0.0000,0,0,0,100,0),
(2349380,16,-1908.820,970.604,76.378,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 234938,2349380,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=37733 ON DUPLICATE KEY UPDATE `path_id`=2349380;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=234938;

-- generated (replace if real data turns up): Deer (883) guid 234768, Gilneas: pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2347680;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2347680,1,-1460.610,1120.450,28.245,1.8671,5000,0,0,100,0),
(2347680,2,-1460.320,1119.500,28.245,5.0087,7000,0,0,100,0),
(2347680,3,-1461.240,1121.670,28.370,0.0000,0,0,0,100,0),
(2347680,4,-1461.240,1121.670,28.370,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Squirrel (1412) guid 5194, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=51940;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51940,1,-171.320,1603.890,22.755,0.0000,6000,0,0,100,0),
(51940,2,-172.273,1604.190,22.755,0.0000,0,0,0,100,0),
(51940,3,-168.445,1604.380,22.255,0.0000,7000,0,0,100,0),
(51940,4,-168.445,1604.380,22.255,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Black Rat (2110) guid 222765, Kezan: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2227650;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2227650,1,-8486.200,1212.760,42.002,0.0000,7000,0,0,100,0),
(2227650,2,-8485.500,1213.460,42.002,0.0000,0,0,0,100,0),
(2227650,3,-8488.440,1211.400,42.002,0.0000,4000,0,0,100,0),
(2227650,4,-8488.440,1211.400,42.002,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Snake (2914) guid 235293, Gilneas: pauses 3 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2352930;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2352930,1,-1976.660,1831.600,4.061,5.2976,3000,0,0,100,0),
(2352930,2,-1977.210,1832.430,4.061,2.1560,3000,0,0,100,0),
(2352930,3,-1976.330,1829.800,4.061,0.0000,0,0,0,100,0),
(2352930,4,-1976.330,1829.800,4.061,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Snake (2914) guid 8427131, Tol Barad: pauses 5 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=84271310;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(84271310,1,-1228.220,1045.340,119.775,5.1448,7000,0,0,100,0),
(84271310,2,-1228.640,1046.250,119.775,2.0032,5000,0,0,100,0),
(84271310,3,-1227.260,1043.800,119.775,0.0000,0,0,0,100,0),
(84271310,4,-1227.260,1043.800,119.775,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Rat (4075) guid 9565725, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657250,1,786.121,2786.210,111.834,0.0000,5000,0,0,100,0),
(95657250,2,787.121,2786.210,111.834,0.0000,0,0,0,100,0),
(95657250,3,782.447,2786.040,111.834,0.0000,3000,0,0,100,0),
(95657250,4,782.447,2786.040,111.834,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Roach (4076) guid 9565726, Kezan: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657260;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657260,1,-8358.210,1120.510,32.004,0.0000,3000,0,0,100,0),
(95657260,2,-8358.800,1119.710,32.004,0.0000,0,0,0,100,0),
(95657260,3,-8357.680,1121.180,31.968,0.0000,6000,0,0,100,0),
(95657260,4,-8355.230,1124.430,32.191,0.0000,0,0,0,100,0),
(95657260,5,-8355.230,1124.430,32.191,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bomb-Throwing Monkey (34699) guid 8186074, The Lost Isles: moved points onto the walkable surface; dropped 2 unreachable point(s); closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=81860740;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81860740,1,800.270,3137.870,15.220,0.0000,0,0,0,100,0),
(81860740,2,800.270,3137.870,15.220,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bomb-Throwing Monkey (34699) guid 8186282, The Lost Isles: moved points onto the walkable surface; dropped 2 unreachable point(s); closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=81862820;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81862820,1,443.200,2886.930,20.320,0.0000,0,0,0,100,0),
(81862820,2,443.200,2886.930,20.320,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bomb-Throwing Monkey (34699) guid 9565728, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657280;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657280,1,717.805,3029.380,15.110,0.0000,6000,0,0,100,0),
(95657280,2,718.607,3028.780,15.110,0.0000,0,0,0,100,0),
(95657280,3,716.205,3030.570,14.485,0.0000,3000,0,0,100,0),
(95657280,4,713.922,3032.280,14.110,0.0000,0,0,0,100,0),
(95657280,5,713.922,3032.280,14.110,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bomb-Throwing Monkey (34699) guid 9565729, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657290;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657290,1,553.411,3044.810,8.019,0.0000,3000,0,0,100,0),
(95657290,2,554.254,3045.350,8.019,0.0000,0,0,0,100,0),
(95657290,3,549.335,3043.120,8.394,0.0000,7000,0,0,100,0),
(95657290,4,549.335,3043.120,8.394,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Panicked Citizen (34851) guid 237114, Gilneas City: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2371140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2371140,1,-1528.820,1334.270,35.557,0.3570,0,1,0,100,0),
(2371140,2,-1505.820,1341.250,35.557,0.3060,0,1,0,100,0),
(2371140,3,-1502.350,1347.330,35.557,1.0520,0,1,0,100,0),
(2371140,4,-1503.000,1385.085,35.733,0.0000,0,1,0,100,0),
(2371140,5,-1503.650,1422.840,35.910,0.0000,0,1,0,100,0),
(2371140,6,-1504.180,1423.110,35.557,1.5670,0,1,0,100,0),
(2371140,7,-1510.720,1427.180,35.557,2.5840,0,1,0,100,0),
(2371140,8,-1549.440,1427.190,35.557,3.1420,0,1,0,100,0),
(2371140,9,-1553.560,1420.960,35.557,4.1270,0,1,0,100,0),
(2371140,10,-1554.420,1393.650,35.576,4.6810,0,1,0,100,0),
(2371140,11,-1560.490,1390.590,35.758,3.6090,0,1,0,100,0),
(2371140,12,-1568.860,1391.210,36.199,3.0670,0,1,0,100,0),
(2371140,13,-1569.410,1385.650,36.578,4.6420,4000,1,0,100,0),
(2371140,14,-1568.800,1386.670,36.440,0.0000,0,1,0,100,0),
(2371140,15,-1567.470,1386.670,36.440,0.0000,0,1,0,100,0),
(2371140,16,-1564.800,1386.400,36.180,0.0000,0,1,0,100,0),
(2371140,17,-1561.070,1385.870,36.180,0.0000,0,1,0,100,0),
(2371140,18,-1544.945,1360.070,35.980,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222827, Kezan: pauses 4 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2228270;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2228270,1,-8364.500,1150.200,34.403,0.5129,3000,0,0,100,0),
(2228270,2,-8365.370,1149.710,34.403,3.6545,4000,0,0,100,0),
(2228270,3,-8363.360,1150.790,34.593,0.0000,0,0,0,100,0),
(2228270,4,-8363.360,1150.790,34.593,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222830, Kezan: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2228300;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2228300,1,-8352.370,1118.150,32.106,3.1616,3000,0,0,100,0),
(2228300,2,-8351.370,1118.170,32.106,0.0000,0,0,0,100,0),
(2228300,3,-8350.060,1119.210,32.130,0.6710,6000,0,0,100,0),
(2228300,4,-8350.060,1119.210,32.130,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222831, Kezan: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2228310;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2228310,1,-8360.390,1136.080,34.161,0.0000,6000,0,0,100,0),
(2228310,2,-8359.400,1136.210,34.161,0.0000,0,0,0,100,0),
(2228310,3,-8358.330,1135.920,34.169,0.0000,3000,0,0,100,0),
(2228310,4,-8357.800,1135.770,34.194,0.0000,0,0,0,100,0),
(2228310,5,-8357.800,1135.770,34.194,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kezan Citizen (35063) guid 222970, Kezan: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2229700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2229700,1,-8305.580,1490.280,44.753,0.0000,5000,0,0,100,0),
(2229700,2,-8305.800,1489.310,44.753,0.0000,0,0,0,100,0),
(2229700,3,-8306.250,1493.750,45.253,0.0000,3000,0,0,100,0),
(2229700,4,-8306.250,1493.750,45.253,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kezan Citizen (35063) guid 223096, Kezan: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2230960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2230960,1,-8226.350,1597.360,33.635,3.7351,3000,0,0,100,0),
(2230960,2,-8225.520,1597.920,33.635,0.5935,6000,0,0,100,0),
(2230960,3,-8228.010,1596.980,33.635,0.0000,0,0,0,100,0),
(2230960,4,-8228.010,1596.980,33.635,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kezan Citizen (35063) guid 9565734, Kezan: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95657340;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657340,1,-8229.680,1465.430,39.964,0.0000,0,0,0,100,0),
(95657340,2,-8230.210,1464.580,39.964,0.0000,0,0,0,100,0),
(95657340,3,-8230.730,1466.670,40.089,0.0000,0,0,0,100,0),
(95657340,4,-8231.560,1467.410,40.265,0.0000,0,0,0,100,0),
(95657340,5,-8234.820,1476.640,40.810,0.0000,0,0,0,100,0),
(95657340,6,-8237.140,1484.760,41.004,0.0000,0,0,0,100,0),
(95657340,7,-8239.040,1493.340,41.060,0.0000,0,0,0,100,0),
(95657340,8,-8242.510,1501.640,41.474,0.0000,0,0,0,100,0),
(95657340,9,-8246.370,1510.850,41.626,0.0000,0,0,0,100,0),
(95657340,10,-8246.970,1512.290,41.783,0.0000,0,0,0,100,0),
(95657340,11,-8249.480,1518.230,41.799,0.0000,0,0,0,100,0),
(95657340,12,-8249.480,1518.230,41.799,0.0000,0,0,0,100,0),
(95657340,13,-8240.530,1495.470,41.190,0.0000,0,0,0,100,0),
(95657340,14,-8237.870,1485.870,41.190,0.0000,0,0,0,100,0),
(95657340,15,-8234.670,1472.000,40.920,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kezan Citizen (35075) guid 9565744, Kezan: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657440;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657440,1,-8014.070,1740.570,1.836,0.0000,7000,0,0,100,0),
(95657440,2,-8013.690,1739.650,1.836,0.0000,0,0,0,100,0),
(95657440,3,-8012.210,1736.030,1.961,0.0000,5000,0,0,100,0),
(95657440,4,-8012.210,1736.030,1.961,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Stalker (35229) guid 235780, Gilneas City: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2357800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2357800,1,-1476.220,1656.020,20.610,0.0000,7000,0,0,100,0),
(2357800,2,-1475.220,1656.020,20.610,0.0000,0,0,0,100,0),
(2357800,3,-1480.760,1654.760,20.610,0.0000,4000,0,0,100,0),
(2357800,4,-1480.760,1654.760,20.610,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236332, Gilneas City: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2363320;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2363320,1,-1708.420,1307.320,19.885,0.0000,3000,0,0,100,0),
(2363320,2,-1707.420,1307.360,19.885,0.0000,0,0,0,100,0),
(2363320,3,-1710.550,1310.890,19.885,0.0000,6000,0,0,100,0),
(2363320,4,-1710.550,1310.890,19.885,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236398, Gilneas City: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2363980;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2363980,1,-1720.790,1371.970,19.907,0.0000,4000,0,0,100,0),
(2363980,2,-1719.790,1371.880,19.907,0.0000,0,0,0,100,0),
(2363980,3,-1719.230,1368.260,19.907,0.0000,3000,0,0,100,0),
(2363980,4,-1719.230,1368.260,19.907,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236401, Gilneas City: pauses 6 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364010,1,-1730.210,1360.220,19.885,4.8330,4000,0,0,100,0),
(2364010,2,-1730.330,1361.210,19.885,1.6914,6000,0,0,100,0),
(2364010,3,-1730.400,1358.330,19.885,0.0000,0,0,0,100,0),
(2364010,4,-1730.400,1358.330,19.885,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236410, Gilneas City: pauses 6 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364100,1,-1731.300,1379.940,19.907,1.7623,8000,0,0,100,0),
(2364100,2,-1731.110,1378.960,19.907,4.9039,6000,0,0,100,0),
(2364100,3,-1730.580,1377.770,19.907,0.0000,0,0,0,100,0),
(2364100,4,-1730.580,1377.770,19.907,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236423, Gilneas City: pauses 3 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364230;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364230,1,-1723.830,1314.980,19.885,2.7275,8000,0,0,100,0),
(2364230,2,-1722.920,1314.580,19.885,5.8690,3000,0,0,100,0),
(2364230,3,-1726.070,1315.860,19.885,0.0000,0,0,0,100,0),
(2364230,4,-1726.070,1315.860,19.885,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236425, Gilneas City: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2364250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364250,1,-1727.230,1319.590,19.885,0.0000,7000,0,0,100,0),
(2364250,2,-1726.300,1319.240,19.885,0.0000,0,0,0,100,0),
(2364250,3,-1730.220,1318.710,19.885,0.0000,5000,0,0,100,0),
(2364250,4,-1730.220,1318.710,19.885,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236427, Gilneas City: pauses 6 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364270;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364270,1,-1763.560,1346.670,20.040,2.2643,5000,0,0,100,0),
(2364270,2,-1762.920,1345.900,20.040,5.4058,6000,0,0,100,0),
(2364270,3,-1764.260,1345.560,20.040,0.0000,0,0,0,100,0),
(2364270,4,-1764.260,1345.560,20.040,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236428, Gilneas City: pauses 7 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364280;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364280,1,-1739.180,1361.960,19.915,2.3562,6000,0,0,100,0),
(2364280,2,-1738.470,1361.250,19.915,5.4978,7000,0,0,100,0),
(2364280,3,-1738.940,1362.940,19.915,0.0000,0,0,0,100,0),
(2364280,4,-1738.940,1362.940,19.915,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236445, Gilneas City: pauses 8 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364450,1,-1741.430,1319.530,19.840,5.7751,7000,0,0,100,0),
(2364450,2,-1742.310,1320.020,19.840,2.6335,8000,0,0,100,0),
(2364450,3,-1739.780,1318.500,19.840,0.0000,0,0,0,100,0),
(2364450,4,-1739.780,1318.500,19.840,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236452, Gilneas City: pauses 6 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364520;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364520,1,-1780.440,1363.970,19.840,3.0110,6000,0,0,100,0),
(2364520,2,-1779.450,1363.840,19.840,6.1526,6000,0,0,100,0),
(2364520,3,-1778.330,1363.700,19.840,0.0000,0,0,0,100,0),
(2364520,4,-1778.330,1363.700,19.840,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236456, Gilneas City: pauses 4 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364560,1,-1747.010,1319.550,20.285,6.0309,4000,0,0,100,0),
(2364560,2,-1747.980,1319.800,20.285,2.8894,4000,0,0,100,0),
(2364560,3,-1744.770,1318.800,20.285,0.0000,0,0,0,100,0),
(2364560,4,-1744.770,1318.800,20.285,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236465, Gilneas City: pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364650;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364650,1,-1736.210,1325.100,20.295,5.7926,8000,0,0,100,0),
(2364650,2,-1737.090,1325.570,20.295,0.0000,0,0,0,100,0),
(2364650,3,-1735.390,1325.370,20.295,6.1661,8000,0,0,100,0),
(2364650,4,-1734.990,1325.570,20.295,0.0000,0,0,0,100,0),
(2364650,5,-1734.990,1325.570,20.295,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236466, Gilneas City: pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364660;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364660,1,-1704.980,1352.870,19.896,1.3500,8000,0,0,100,0),
(2364660,2,-1705.200,1351.890,19.896,4.4916,8000,0,0,100,0),
(2364660,3,-1705.760,1353.320,19.896,0.0000,0,0,0,100,0),
(2364660,4,-1705.760,1353.320,19.896,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236468, Gilneas City: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2364680;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364680,1,-1726.800,1377.320,19.907,0.0000,5000,0,0,100,0),
(2364680,2,-1727.290,1376.440,19.907,0.0000,0,0,0,100,0),
(2364680,3,-1726.610,1380.720,19.907,0.0000,3000,0,0,100,0),
(2364680,4,-1726.610,1380.720,19.907,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236472, Gilneas City: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2364720;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364720,1,-1684.720,1339.260,15.260,0.0000,5000,0,0,100,0),
(2364720,2,-1685.520,1338.660,15.260,0.0000,0,0,0,100,0),
(2364720,3,-1689.160,1338.990,15.260,0.0000,7000,0,0,100,0),
(2364720,4,-1689.160,1338.990,15.260,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236473, Gilneas City: pauses 5 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364730;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364730,1,-1737.600,1360.590,19.915,0.6716,6000,0,0,100,0),
(2364730,2,-1738.380,1359.970,19.915,3.8132,5000,0,0,100,0),
(2364730,3,-1738.300,1361.530,19.915,0.0000,0,0,0,100,0),
(2364730,4,-1738.300,1361.530,19.915,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236483, Gilneas City: pauses 7 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364830,1,-1740.310,1372.950,19.951,2.4341,8000,0,0,100,0),
(2364830,2,-1739.550,1372.300,19.951,5.5756,7000,0,0,100,0),
(2364830,3,-1739.710,1373.030,19.951,0.0000,0,0,0,100,0),
(2364830,4,-1739.710,1373.030,19.951,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236485, Gilneas City: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2364850;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364850,1,-1721.920,1360.480,19.760,0.0000,3000,0,0,100,0),
(2364850,2,-1722.920,1360.420,19.760,0.0000,0,0,0,100,0),
(2364850,3,-1719.070,1358.300,19.760,0.0000,7000,0,0,100,0),
(2364850,4,-1719.070,1358.300,19.760,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236490, Gilneas City: pauses 8 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364900;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364900,1,-1745.340,1372.130,20.076,0.8557,5000,0,0,100,0),
(2364900,2,-1746.000,1371.370,20.076,3.9973,8000,0,0,100,0),
(2364900,3,-1745.930,1374.400,20.076,0.0000,0,0,0,100,0),
(2364900,4,-1745.930,1374.400,20.076,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236491, Gilneas City: pauses 7 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364910;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364910,1,-1732.350,1347.500,19.760,2.3916,8000,0,0,100,0),
(2364910,2,-1731.620,1346.820,19.760,0.0000,0,0,0,100,0),
(2364910,3,-1729.130,1346.940,19.635,0.0482,7000,0,0,100,0),
(2364910,4,-1729.130,1346.940,19.635,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236493, Gilneas City: pauses 6 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2364930;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2364930,1,-1710.180,1346.860,19.760,5.1041,7000,0,0,100,0),
(2364930,2,-1710.560,1347.780,19.760,0.0000,0,0,0,100,0),
(2364930,3,-1708.710,1349.130,19.885,0.6304,6000,0,0,100,0),
(2364930,4,-1708.710,1349.130,19.885,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Villa Mook (35609) guid 9565747, Kezan: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657470;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657470,1,-8023.240,1876.710,52.729,0.0000,4000,0,0,100,0),
(95657470,2,-8024.240,1876.780,52.729,0.0000,0,0,0,100,0),
(95657470,3,-8028.410,1877.140,52.604,0.0000,6000,0,0,100,0),
(95657470,4,-8028.410,1877.140,52.604,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920884, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208840;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208840,1,831.381,2969.880,100.708,0.0000,3000,0,0,100,0),
(99208840,2,830.471,2970.290,100.708,0.0000,0,0,0,100,0),
(99208840,3,827.737,2971.530,99.958,0.0000,7000,0,0,100,0),
(99208840,4,826.688,2972.000,99.708,0.0000,0,0,0,100,0),
(99208840,5,826.688,2972.000,99.708,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920872, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208720;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208720,1,916.993,2946.850,106.281,0.0000,5000,0,0,100,0),
(99208720,2,916.464,2946.000,106.281,0.0000,0,0,0,100,0),
(99208720,3,914.888,2943.450,105.531,0.0000,7000,0,0,100,0),
(99208720,4,914.294,2942.490,105.281,0.0000,0,0,0,100,0),
(99208720,5,914.294,2942.490,105.281,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920871, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208710;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208710,1,918.658,3049.960,120.094,0.0000,7000,0,0,100,0),
(99208710,2,918.407,3049.000,120.094,0.0000,0,0,0,100,0),
(99208710,3,917.654,3046.090,119.344,0.0000,4000,0,0,100,0),
(99208710,4,917.475,3045.400,119.094,0.0000,0,0,0,100,0),
(99208710,5,917.475,3045.400,119.094,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920870, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208700,1,966.894,2867.900,114.865,0.0000,3000,0,0,100,0),
(99208700,2,966.654,2866.930,114.865,0.0000,0,0,0,100,0),
(99208700,3,965.846,2864.040,115.574,0.0000,5000,0,0,100,0),
(99208700,4,965.551,2862.980,115.949,0.0000,0,0,0,100,0),
(99208700,5,965.551,2862.980,115.949,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920856, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208560,1,1097.830,2948.460,113.457,0.0000,3000,0,0,100,0),
(99208560,2,1097.520,2947.510,113.457,0.0000,0,0,0,100,0),
(99208560,3,1096.150,2943.580,113.207,0.0000,5000,0,0,100,0),
(99208560,4,1096.150,2943.580,113.207,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920850, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208500,1,848.952,2935.360,99.271,0.0000,5000,0,0,100,0),
(99208500,2,848.938,2934.360,99.271,0.0000,0,0,0,100,0),
(99208500,3,848.877,2930.190,99.396,0.0000,5000,0,0,100,0),
(99208500,4,848.877,2930.190,99.396,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920824, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208240;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208240,1,916.410,2945.930,106.531,0.0000,6000,0,0,100,0),
(99208240,2,916.934,2946.780,106.531,0.0000,0,0,0,100,0),
(99208240,3,918.902,2950.260,107.281,0.0000,4000,0,0,100,0),
(99208240,4,919.295,2950.960,107.281,0.0000,0,0,0,100,0),
(99208240,5,919.295,2950.960,107.281,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920818, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208180;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208180,1,943.898,3025.450,111.573,0.0000,4000,0,0,100,0),
(99208180,2,944.581,3026.180,111.573,0.0000,0,0,0,100,0),
(99208180,3,946.190,3028.720,112.198,0.0000,5000,0,0,100,0),
(99208180,4,946.686,3029.500,112.323,0.0000,0,0,0,100,0),
(99208180,5,946.686,3029.500,112.323,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920812, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208120;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208120,1,969.196,2892.390,111.003,0.0000,6000,0,0,100,0),
(99208120,2,968.788,2891.480,111.003,0.0000,0,0,0,100,0),
(99208120,3,967.079,2887.660,111.253,0.0000,4000,0,0,100,0),
(99208120,4,967.079,2887.660,111.253,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920806, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99208060;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99208060,1,1104.650,2995.030,116.897,0.0000,4000,0,0,100,0),
(99208060,2,1104.320,2994.090,116.897,0.0000,0,0,0,100,0),
(99208060,3,1103.600,2990.160,116.522,0.0000,3000,0,0,100,0),
(99208060,4,1103.600,2990.160,116.522,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Horrid Abomination (36231) guid 235698, Gilneas: pauses 8 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2356980;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2356980,1,-2002.590,2361.350,24.783,0.7151,6000,0,0,100,0),
(2356980,2,-2003.350,2360.690,24.783,3.8567,8000,0,0,100,0),
(2356980,3,-2001.610,2362.350,25.033,0.0000,0,0,0,100,0),
(2356980,4,-2001.610,2362.350,25.033,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Duskhaven Watchman (36602) guid 236925, Gilneas: pauses 3 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2369250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2369250,1,-1934.460,2199.650,29.016,4.7729,3000,0,0,100,0),
(2369250,2,-1935.220,2212.200,32.569,0.0000,0,0,0,100,0),
(2369250,3,-1931.170,2222.350,35.479,0.0000,0,0,0,100,0),
(2369250,4,-1920.160,2233.920,39.220,0.0000,0,0,0,100,0),
(2369250,5,-1911.750,2242.190,41.965,0.7770,3000,0,0,100,0),
(2369250,6,-1920.160,2233.920,39.220,0.0000,0,0,0,100,0),
(2369250,7,-1931.170,2222.350,35.479,0.0000,0,0,0,100,0),
(2369250,8,-1935.220,2212.200,32.569,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pterrordax Scavenger (36719) guid 8188047, The Lost Isles: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=81880470;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81880470,1,1536.080,1023.990,449.374,0.0000,0,0,0,100,0),
(81880470,2,1560.810,1021.500,449.374,0.0000,0,0,0,100,0),
(81880470,3,1609.500,1036.300,449.374,0.0000,0,0,0,100,0),
(81880470,4,1655.790,1053.180,449.374,0.0000,0,0,0,100,0),
(81880470,5,1647.860,1149.680,449.374,0.0000,0,0,0,100,0),
(81880470,6,1573.910,1169.905,449.374,0.0000,0,0,0,100,0),
(81880470,7,1499.960,1190.130,449.374,0.0000,0,0,0,100,0),
(81880470,8,1478.330,1111.500,449.374,0.0000,0,0,0,100,0),
(81880470,9,1448.420,1060.080,449.374,0.0000,0,0,0,100,0),
(81880470,10,1500.500,1032.680,449.374,0.0000,0,0,0,100,0),
(81880470,11,1536.080,1023.990,449.374,0.0000,0,0,0,100,0),
(81880470,12,1560.810,1021.500,449.374,0.0000,0,0,0,100,0),
(81880470,13,1609.500,1036.300,449.374,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pterrordax Scavenger (36719) guid 9565753, The Lost Isles: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95657530;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657530,1,607.140,3198.510,-4.010,0.0000,0,0,0,100,0),
(95657530,2,584.010,3194.050,-4.955,0.0000,0,0,0,100,0),
(95657530,3,560.880,3189.590,-5.900,0.0000,0,0,0,100,0),
(95657530,4,536.030,3202.850,2.230,0.0000,0,0,0,100,0),
(95657530,5,569.063,3219.330,-0.697,0.0000,0,0,0,100,0),
(95657530,6,602.097,3235.810,-3.623,0.0000,0,0,0,100,0),
(95657530,7,635.130,3252.290,-6.550,0.0000,0,0,0,100,0),
(95657530,8,621.135,3225.400,-5.280,0.0000,0,0,0,100,0),
(95657530,9,607.140,3198.510,-4.010,0.0000,0,0,0,100,0),
(95657530,10,584.010,3194.050,-4.955,0.0000,0,0,0,100,0),
(95657530,11,560.880,3189.590,-5.900,0.0000,0,0,0,100,0),
(95657530,12,536.030,3202.850,2.230,0.0000,0,0,0,100,0),
(95657530,13,571.585,3200.680,-0.890,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pterrordax Scavenger (36719) guid 9565754, The Lost Isles: moved points onto the walkable surface
DELETE FROM `waypoint_data` WHERE `id`=95657540;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657540,1,653.660,3135.270,1.940,0.0000,0,0,0,100,0),
(95657540,2,676.380,3142.870,3.060,0.0000,0,0,0,100,0),
(95657540,3,704.000,3128.640,5.740,0.0000,0,0,0,100,0),
(95657540,4,700.655,3100.320,8.105,0.0000,0,0,0,100,0),
(95657540,5,697.310,3072.000,10.470,0.0000,0,0,0,100,0),
(95657540,6,677.075,3069.435,9.275,0.0000,0,0,0,100,0),
(95657540,7,656.840,3066.870,8.080,0.0000,0,0,0,100,0),
(95657540,8,644.665,3083.205,6.745,0.0000,0,0,0,100,0),
(95657540,9,632.490,3099.540,5.410,0.0000,0,0,0,100,0),
(95657540,10,640.000,3114.670,3.480,0.0000,0,0,0,100,0),
(95657540,11,653.660,3135.270,1.940,0.0000,0,0,0,100,0),
(95657540,12,676.380,3142.870,3.060,0.0000,0,0,0,100,0),
(95657540,13,704.000,3128.640,5.740,0.0000,0,0,0,100,0),
(95657540,14,678.830,3131.955,3.840,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Swamp Crocolisk (36882) guid 235288, Gilneas: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2352880;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2352880,1,-1922.500,1752.100,10.320,0.0000,5000,0,0,100,0),
(2352880,2,-1922.580,1753.100,10.320,0.0000,0,0,0,100,0),
(2352880,3,-1921.670,1751.310,10.945,0.0000,0,0,0,100,0),
(2352880,4,-1920.760,1749.530,11.695,0.0000,3000,0,0,100,0),
(2352880,5,-1920.210,1748.440,11.695,0.0000,0,0,0,100,0),
(2352880,6,-1920.210,1748.440,11.695,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Howling Banshee (37757) guid 235112, Gilneas: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2351120;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2351120,1,-2144.260,1579.470,-48.726,0.0000,6000,0,0,100,0),
(2351120,2,-2145.110,1579.980,-48.726,0.0000,0,0,0,100,0),
(2351120,3,-2143.750,1576.940,-48.851,0.0000,5000,0,0,100,0),
(2351120,4,-2143.750,1576.940,-48.851,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Horse (37785) guid 234931, Gilneas: pauses 5 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2349310;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2349310,1,-1740.190,1105.440,28.067,3.6052,7000,0,0,100,0),
(2349310,2,-1739.290,1105.890,28.067,0.4636,5000,0,0,100,0),
(2349310,3,-1741.020,1104.380,28.442,0.0000,0,0,0,100,0),
(2349310,4,-1741.020,1104.380,28.442,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Horse (37785) guid 234932, Gilneas: pauses 6 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2349320;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2349320,1,-1780.100,1088.930,44.483,0.8064,5000,0,0,100,0),
(2349320,2,-1780.800,1088.200,44.483,3.9480,6000,0,0,100,0),
(2349320,3,-1779.270,1087.370,44.608,0.0000,0,0,0,100,0),
(2349320,4,-1779.270,1087.370,44.608,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Horse (37785) guid 234939, Gilneas: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2349390;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2349390,1,-1812.320,1081.700,44.237,0.0000,4000,0,0,100,0),
(2349390,2,-1813.230,1081.290,44.237,0.0000,0,0,0,100,0),
(2349390,3,-1809.650,1081.230,44.237,0.0000,5000,0,0,100,0),
(2349390,4,-1809.650,1081.230,44.237,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Horse (37785) guid 234944, Gilneas: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2349440;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2349440,1,-1787.740,1025.020,57.992,0.0000,3000,0,0,100,0),
(2349440,2,-1786.900,1025.550,57.992,0.0000,0,0,0,100,0),
(2349440,3,-1788.890,1023.310,58.617,0.0000,4000,0,0,100,0),
(2349440,4,-1789.310,1022.830,58.867,0.0000,0,0,0,100,0),
(2349440,5,-1789.310,1022.830,58.867,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9565769, Kezan: walks back the way it came instead of cutting 290 yd straight back; pauses 7 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95657690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657690,1,-7991.730,1531.610,193.101,4.6724,4000,0,0,100,0),
(95657690,2,-7991.690,1532.610,193.101,0.0000,0,0,0,100,0),
(95657690,3,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(95657690,4,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(95657690,5,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(95657690,6,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(95657690,7,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(95657690,8,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(95657690,9,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(95657690,10,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(95657690,11,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(95657690,12,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(95657690,13,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(95657690,14,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(95657690,15,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(95657690,16,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(95657690,17,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(95657690,18,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(95657690,19,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(95657690,20,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(95657690,21,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(95657690,22,-8142.900,1779.230,193.101,2.2017,7000,0,0,100,0),
(95657690,23,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(95657690,24,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(95657690,25,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(95657690,26,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(95657690,27,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(95657690,28,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(95657690,29,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(95657690,30,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(95657690,31,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(95657690,32,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(95657690,33,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(95657690,34,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(95657690,35,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(95657690,36,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(95657690,37,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(95657690,38,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(95657690,39,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(95657690,40,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(95657690,41,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(95657690,42,-7991.690,1532.610,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783654, Kezan: walks back the way it came instead of cutting 350 yd straight back; pauses 5 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836540;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836540,1,-8459.680,1418.590,193.101,2.0730,4000,0,0,100,0),
(97836540,2,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836540,3,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836540,4,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836540,5,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836540,6,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836540,7,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836540,8,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836540,9,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836540,10,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836540,11,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836540,12,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836540,13,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836540,14,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836540,15,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836540,16,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836540,17,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836540,18,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836540,19,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836540,20,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836540,21,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836540,22,-8153.800,1248.940,193.101,6.2254,5000,0,0,100,0),
(97836540,23,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836540,24,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836540,25,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836540,26,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836540,27,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836540,28,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836540,29,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836540,30,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836540,31,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836540,32,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836540,33,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836540,34,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836540,35,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836540,36,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836540,37,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836540,38,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836540,39,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836540,40,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836540,41,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836540,42,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783651, Kezan: walks back the way it came instead of cutting 365 yd straight back; pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836510,1,-8153.800,1248.940,193.101,3.9501,3000,0,0,100,0),
(97836510,2,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836510,3,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836510,4,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836510,5,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836510,6,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836510,7,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836510,8,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836510,9,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836510,10,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836510,11,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836510,12,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836510,13,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836510,14,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836510,15,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836510,16,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836510,17,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836510,18,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836510,19,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836510,20,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836510,21,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836510,22,-7995.400,1577.300,193.101,1.3458,6000,0,0,100,0),
(97836510,23,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836510,24,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836510,25,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836510,26,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836510,27,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836510,28,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836510,29,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836510,30,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836510,31,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836510,32,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836510,33,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836510,34,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836510,35,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836510,36,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836510,37,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836510,38,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836510,39,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836510,40,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836510,41,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836510,42,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783650, Kezan: walks back the way it came instead of cutting 207 yd straight back; pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836500,1,-8464.280,1447.990,193.101,1.6414,7000,0,0,100,0),
(97836500,2,-8464.210,1447.000,193.101,0.0000,0,0,0,100,0),
(97836500,3,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836500,4,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836500,5,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836500,6,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836500,7,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836500,8,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836500,9,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836500,10,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836500,11,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836500,12,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836500,13,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836500,14,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836500,15,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836500,16,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836500,17,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836500,18,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836500,19,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836500,20,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836500,21,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836500,22,-8373.490,1261.650,193.101,5.2146,4000,0,0,100,0),
(97836500,23,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836500,24,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836500,25,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836500,26,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836500,27,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836500,28,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836500,29,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836500,30,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836500,31,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836500,32,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836500,33,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836500,34,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836500,35,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836500,36,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836500,37,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836500,38,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836500,39,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836500,40,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836500,41,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836500,42,-8464.210,1447.000,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783649, Kezan: walks back the way it came instead of cutting 320 yd straight back; pauses 4 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836490;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836490,1,-8037.580,1666.440,193.101,5.3004,4000,0,0,100,0),
(97836490,2,-8038.140,1667.280,193.101,0.0000,0,0,0,100,0),
(97836490,3,-8090.520,1723.255,193.101,0.0000,0,0,0,100,0),
(97836490,4,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836490,5,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836490,6,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836490,7,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836490,8,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836490,9,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836490,10,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836490,11,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836490,12,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836490,13,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836490,14,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836490,15,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836490,16,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836490,17,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836490,18,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836490,19,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836490,20,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836490,21,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836490,22,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836490,23,-8329.300,1799.120,193.101,3.0353,4000,0,0,100,0),
(97836490,24,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836490,25,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836490,26,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836490,27,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836490,28,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836490,29,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836490,30,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836490,31,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836490,32,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836490,33,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836490,34,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836490,35,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836490,36,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836490,37,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836490,38,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836490,39,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836490,40,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836490,41,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836490,42,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836490,43,-8090.520,1723.255,193.101,0.0000,0,0,0,100,0),
(97836490,44,-8038.140,1667.280,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783646, Kezan: walks back the way it came instead of cutting 345 yd straight back; pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836460,1,-8373.490,1261.650,193.101,3.0838,7000,0,0,100,0),
(97836460,2,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836460,3,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836460,4,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836460,5,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836460,6,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836460,7,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836460,8,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836460,9,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836460,10,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836460,11,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836460,12,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836460,13,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836460,14,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836460,15,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836460,16,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836460,17,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836460,18,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836460,19,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836460,20,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836460,21,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836460,22,-8044.310,1363.610,193.101,0.8085,4000,0,0,100,0),
(97836460,23,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836460,24,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836460,25,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836460,26,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836460,27,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836460,28,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836460,29,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836460,30,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836460,31,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836460,32,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836460,33,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836460,34,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836460,35,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836460,36,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836460,37,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836460,38,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836460,39,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836460,40,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836460,41,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836460,42,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783645, Kezan: walks back the way it came instead of cutting 342 yd straight back; pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836450,1,-8003.180,1467.140,193.101,4.4382,8000,0,0,100,0),
(97836450,2,-8002.910,1468.100,193.101,0.0000,0,0,0,100,0),
(97836450,3,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836450,4,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836450,5,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836450,6,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836450,7,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836450,8,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836450,9,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836450,10,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836450,11,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836450,12,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836450,13,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836450,14,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836450,15,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836450,16,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836450,17,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836450,18,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836450,19,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836450,20,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836450,21,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836450,22,-8142.900,1779.230,193.101,2.2017,4000,0,0,100,0),
(97836450,23,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836450,24,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836450,25,-8019.855,1470.455,193.101,0.0000,0,0,0,100,0),
(97836450,26,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836450,27,-8099.055,1306.275,193.101,0.0000,0,0,0,100,0),
(97836450,28,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836450,29,-8263.645,1255.295,193.101,0.0000,0,0,0,100,0),
(97836450,30,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836450,31,-8416.585,1340.120,193.101,0.0000,0,0,0,100,0),
(97836450,32,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836450,33,-8456.670,1496.445,193.101,0.0000,0,0,0,100,0),
(97836450,34,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836450,35,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836450,36,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836450,37,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836450,38,-8236.100,1789.175,193.101,0.0000,0,0,0,100,0),
(97836450,39,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836450,40,-8069.150,1678.265,193.101,0.0000,0,0,0,100,0),
(97836450,41,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836450,42,-8002.910,1468.100,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890179, Gilneas: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98901790;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98901790,1,-1296.220,2422.310,61.439,0.0000,0,0,0,100,0),
(98901790,2,-1297.180,2422.040,61.439,0.0000,0,0,0,100,0),
(98901790,3,-1293.580,2423.770,60.814,0.0000,0,0,0,100,0),
(98901790,4,-1289.980,2425.510,60.064,0.0000,0,0,0,100,0),
(98901790,5,-1287.280,2426.810,59.189,0.0000,0,0,0,100,0),
(98901790,6,-1267.470,2436.350,58.221,0.0000,0,0,0,100,0),
(98901790,7,-1260.260,2439.810,58.166,0.0000,0,0,0,100,0),
(98901790,8,-1255.760,2441.980,58.916,0.0000,0,0,0,100,0),
(98901790,9,-1251.260,2444.150,59.666,0.0000,0,0,0,100,0),
(98901790,10,-1248.590,2445.440,60.129,0.0000,0,0,0,100,0),
(98901790,11,-1248.590,2445.440,60.129,0.0000,0,0,0,100,0),
(98901790,12,-1272.405,2433.875,60.750,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890180, Gilneas: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98901800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98901800,1,-1309.330,2416.510,61.898,0.0000,0,0,0,100,0),
(98901800,2,-1310.290,2416.240,61.898,0.0000,0,0,0,100,0),
(98901800,3,-1308.020,2414.280,61.273,0.0000,0,0,0,100,0),
(98901800,4,-1304.230,2411.010,60.523,0.0000,0,0,0,100,0),
(98901800,5,-1301.950,2409.050,59.898,0.0000,0,0,0,100,0),
(98901800,6,-1299.680,2407.090,59.189,0.0000,0,0,0,100,0),
(98901800,7,-1297.410,2405.130,58.564,0.0000,0,0,0,100,0),
(98901800,8,-1294.380,2402.520,57.689,0.0000,0,0,0,100,0),
(98901800,9,-1292.100,2400.560,56.814,0.0000,0,0,0,100,0),
(98901800,10,-1289.830,2398.600,55.954,0.0000,0,0,0,100,0),
(98901800,11,-1287.560,2396.640,55.329,0.0000,0,0,0,100,0),
(98901800,12,-1283.770,2393.370,54.579,0.0000,0,0,0,100,0),
(98901800,13,-1281.490,2391.410,53.954,0.0000,0,0,0,100,0),
(98901800,14,-1279.220,2389.450,53.329,0.0000,0,0,0,100,0),
(98901800,15,-1276.940,2387.490,52.454,0.0000,0,0,0,100,0),
(98901800,16,-1273.910,2384.880,51.704,0.0000,0,0,0,100,0),
(98901800,17,-1271.640,2382.920,51.079,0.0000,0,0,0,100,0),
(98901800,18,-1267.850,2379.650,50.454,0.0000,0,0,0,100,0),
(98901800,19,-1265.450,2377.580,50.001,0.0000,0,0,0,100,0),
(98901800,20,-1265.450,2377.580,50.001,0.0000,0,0,0,100,0),
(98901800,21,-1283.470,2395.470,55.250,0.0000,0,0,0,100,0),
(98901800,22,-1290.130,2401.330,57.120,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890187, Gilneas: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98901870;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98901870,1,-1309.330,2416.510,61.898,0.0000,0,0,0,100,0),
(98901870,2,-1310.290,2416.240,61.898,0.0000,0,0,0,100,0),
(98901870,3,-1308.020,2414.280,61.273,0.0000,0,0,0,100,0),
(98901870,4,-1304.230,2411.010,60.523,0.0000,0,0,0,100,0),
(98901870,5,-1301.950,2409.050,59.898,0.0000,0,0,0,100,0),
(98901870,6,-1299.680,2407.090,59.189,0.0000,0,0,0,100,0),
(98901870,7,-1297.410,2405.130,58.564,0.0000,0,0,0,100,0),
(98901870,8,-1294.380,2402.520,57.689,0.0000,0,0,0,100,0),
(98901870,9,-1292.100,2400.560,56.814,0.0000,0,0,0,100,0),
(98901870,10,-1289.830,2398.600,55.954,0.0000,0,0,0,100,0),
(98901870,11,-1287.560,2396.640,55.329,0.0000,0,0,0,100,0),
(98901870,12,-1283.770,2393.370,54.579,0.0000,0,0,0,100,0),
(98901870,13,-1281.490,2391.410,53.954,0.0000,0,0,0,100,0),
(98901870,14,-1279.220,2389.450,53.329,0.0000,0,0,0,100,0),
(98901870,15,-1276.940,2387.490,52.454,0.0000,0,0,0,100,0),
(98901870,16,-1273.910,2384.880,51.704,0.0000,0,0,0,100,0),
(98901870,17,-1271.640,2382.920,51.079,0.0000,0,0,0,100,0),
(98901870,18,-1267.850,2379.650,50.454,0.0000,0,0,0,100,0),
(98901870,19,-1265.450,2377.580,50.001,0.0000,0,0,0,100,0),
(98901870,20,-1265.450,2377.580,50.001,0.0000,0,0,0,100,0),
(98901870,21,-1283.470,2395.470,55.250,0.0000,0,0,0,100,0),
(98901870,22,-1290.130,2401.330,57.120,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890191, Gilneas: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98901910;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98901910,1,-1296.220,2422.310,61.439,0.0000,0,0,0,100,0),
(98901910,2,-1297.180,2422.040,61.439,0.0000,0,0,0,100,0),
(98901910,3,-1293.580,2423.770,60.814,0.0000,0,0,0,100,0),
(98901910,4,-1289.980,2425.510,60.064,0.0000,0,0,0,100,0),
(98901910,5,-1287.280,2426.810,59.189,0.0000,0,0,0,100,0),
(98901910,6,-1267.470,2436.350,58.221,0.0000,0,0,0,100,0),
(98901910,7,-1260.260,2439.810,58.166,0.0000,0,0,0,100,0),
(98901910,8,-1255.760,2441.980,58.916,0.0000,0,0,0,100,0),
(98901910,9,-1251.260,2444.150,59.666,0.0000,0,0,0,100,0),
(98901910,10,-1248.590,2445.440,60.129,0.0000,0,0,0,100,0),
(98901910,11,-1248.590,2445.440,60.129,0.0000,0,0,0,100,0),
(98901910,12,-1272.405,2433.875,60.750,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890200, Gilneas: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98902000;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98902000,1,-1398.020,2515.540,87.814,0.0000,0,0,0,100,0),
(98902000,2,-1398.980,2515.270,87.814,0.0000,0,0,0,100,0),
(98902000,3,-1396.580,2513.470,87.189,0.0000,0,0,0,100,0),
(98902000,4,-1393.380,2511.070,86.439,0.0000,0,0,0,100,0),
(98902000,5,-1390.170,2508.670,85.689,0.0000,0,0,0,100,0),
(98902000,6,-1387.770,2506.880,85.064,0.0000,0,0,0,100,0),
(98902000,7,-1385.370,2505.080,84.314,0.0000,0,0,0,100,0),
(98902000,8,-1382.160,2502.680,83.689,0.0000,0,0,0,100,0),
(98902000,9,-1378.960,2500.280,83.064,0.0000,0,0,0,100,0),
(98902000,10,-1376.560,2498.480,82.436,0.0000,0,0,0,100,0),
(98902000,11,-1374.160,2496.680,81.686,0.0000,0,0,0,100,0),
(98902000,12,-1371.750,2494.880,81.061,0.0000,0,0,0,100,0),
(98902000,13,-1370.150,2493.680,80.436,0.0000,0,0,0,100,0),
(98902000,14,-1366.950,2491.280,79.686,0.0000,0,0,0,100,0),
(98902000,15,-1365.350,2490.090,79.114,0.0000,0,0,0,100,0),
(98902000,16,-1362.150,2487.690,78.489,0.0000,0,0,0,100,0),
(98902000,17,-1358.140,2484.690,77.864,0.0000,0,0,0,100,0),
(98902000,18,-1354.940,2482.290,77.239,0.0000,0,0,0,100,0),
(98902000,19,-1353.030,2480.860,76.868,0.0000,0,0,0,100,0),
(98902000,20,-1353.030,2480.860,76.868,0.0000,0,0,0,100,0),
(98902000,21,-1375.525,2498.200,82.329,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890211, Gilneas: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98902110;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98902110,1,-1398.020,2515.540,87.814,0.0000,0,0,0,100,0),
(98902110,2,-1398.980,2515.270,87.814,0.0000,0,0,0,100,0),
(98902110,3,-1396.580,2513.470,87.189,0.0000,0,0,0,100,0),
(98902110,4,-1393.380,2511.070,86.439,0.0000,0,0,0,100,0),
(98902110,5,-1390.170,2508.670,85.689,0.0000,0,0,0,100,0),
(98902110,6,-1387.770,2506.880,85.064,0.0000,0,0,0,100,0),
(98902110,7,-1385.370,2505.080,84.314,0.0000,0,0,0,100,0),
(98902110,8,-1382.160,2502.680,83.689,0.0000,0,0,0,100,0),
(98902110,9,-1378.960,2500.280,83.064,0.0000,0,0,0,100,0),
(98902110,10,-1376.560,2498.480,82.436,0.0000,0,0,0,100,0),
(98902110,11,-1374.160,2496.680,81.686,0.0000,0,0,0,100,0),
(98902110,12,-1371.750,2494.880,81.061,0.0000,0,0,0,100,0),
(98902110,13,-1370.150,2493.680,80.436,0.0000,0,0,0,100,0),
(98902110,14,-1366.950,2491.280,79.686,0.0000,0,0,0,100,0),
(98902110,15,-1365.350,2490.090,79.114,0.0000,0,0,0,100,0),
(98902110,16,-1362.150,2487.690,78.489,0.0000,0,0,0,100,0),
(98902110,17,-1358.140,2484.690,77.864,0.0000,0,0,0,100,0),
(98902110,18,-1354.940,2482.290,77.239,0.0000,0,0,0,100,0),
(98902110,19,-1353.030,2480.860,76.868,0.0000,0,0,0,100,0),
(98902110,20,-1353.030,2480.860,76.868,0.0000,0,0,0,100,0),
(98902110,21,-1375.525,2498.200,82.329,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Clucker (38111) guid 9920958, The Lost Isles: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=99209580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99209580,1,982.265,2280.860,11.256,0.0000,0,0,0,100,0),
(99209580,2,982.753,2281.740,11.256,0.0000,0,0,0,100,0),
(99209580,3,973.600,2299.200,9.650,0.0000,0,0,0,100,0),
(99209580,4,972.800,2300.000,10.190,0.0000,0,0,0,100,0),
(99209580,5,953.600,2320.000,8.320,0.0000,0,0,0,100,0),
(99209580,6,934.400,2340.000,6.450,0.0000,0,0,0,100,0),
(99209580,7,917.330,2346.670,5.120,0.0000,0,0,0,100,0),
(99209580,8,912.520,2347.570,5.500,0.0000,0,0,0,100,0),
(99209580,9,887.480,2334.230,6.520,0.0000,0,0,0,100,0),
(99209580,10,905.550,2322.000,6.150,0.0000,0,0,0,100,0),
(99209580,11,917.330,2330.100,5.120,0.0000,0,0,0,100,0),
(99209580,12,913.500,2343.210,5.270,0.0000,0,0,0,100,0),
(99209580,13,878.890,2339.400,7.000,0.0000,0,0,0,100,0),
(99209580,14,891.980,2316.310,8.340,0.0000,0,0,0,100,0),
(99209580,15,918.250,2320.300,6.190,0.0000,0,0,0,100,0),
(99209580,16,930.020,2352.040,6.510,0.0000,0,0,0,100,0),
(99209580,17,908.311,2374.230,10.980,0.0000,0,0,0,100,0),
(99209580,18,893.930,2360.800,5.360,0.0000,0,0,0,100,0),
(99209580,19,903.490,2323.130,6.030,0.0000,0,0,0,100,0),
(99209580,20,942.160,2320.130,5.450,0.0000,0,0,0,100,0),
(99209580,21,937.750,2333.930,6.000,0.0000,0,0,0,100,0),
(99209580,22,904.273,2334.250,5.778,0.0000,0,0,0,100,0),
(99209580,23,904.273,2334.250,5.778,0.0000,0,0,0,100,0),
(99209580,24,917.330,2325.330,5.120,0.0000,0,0,0,100,0),
(99209580,25,949.795,2303.095,8.165,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Clucker (38111) guid 9920947, The Lost Isles: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=99209470;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99209470,1,1014.670,2295.390,8.731,0.0000,0,0,0,100,0),
(99209470,2,1015.640,2295.150,8.731,0.0000,0,0,0,100,0),
(99209470,3,1002.670,2304.000,8.050,0.0000,0,0,0,100,0),
(99209470,4,974.400,2326.400,5.920,0.0000,0,0,0,100,0),
(99209470,5,943.170,2333.015,5.620,0.0000,0,0,0,100,0),
(99209470,6,911.940,2339.630,5.320,0.0000,0,0,0,100,0),
(99209470,7,938.010,2331.890,5.790,0.0000,0,0,0,100,0),
(99209470,8,931.150,2313.120,7.700,0.0000,0,0,0,100,0),
(99209470,9,931.030,2337.870,7.035,0.0000,0,0,0,100,0),
(99209470,10,930.910,2362.620,6.370,0.0000,0,0,0,100,0),
(99209470,11,913.130,2340.300,5.280,0.0000,0,0,0,100,0),
(99209470,12,920.970,2313.240,7.690,0.0000,0,0,0,100,0),
(99209470,13,937.960,2327.720,5.370,0.0000,0,0,0,100,0),
(99209470,14,932.700,2327.210,5.120,0.0000,0,0,0,100,0),
(99209470,15,904.120,2334.340,5.924,0.0000,0,0,0,100,0),
(99209470,16,904.120,2334.340,5.924,0.0000,0,0,0,100,0),
(99209470,17,939.260,2330.370,5.922,0.0000,0,0,0,100,0),
(99209470,18,974.400,2326.400,5.920,0.0000,0,0,0,100,0),
(99209470,19,1002.670,2304.000,8.050,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Clucker (38111) guid 9920946, The Lost Isles: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=99209460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99209460,1,992.190,2275.070,11.131,0.0000,0,0,0,100,0),
(99209460,2,991.209,2274.880,11.131,0.0000,0,0,0,100,0),
(99209460,3,981.330,2282.670,11.250,0.0000,0,0,0,100,0),
(99209460,4,956.130,2294.135,10.050,0.0000,0,0,0,100,0),
(99209460,5,930.930,2305.600,8.850,0.0000,0,0,0,100,0),
(99209460,6,928.800,2306.670,8.850,0.0000,0,0,0,100,0),
(99209460,7,903.970,2322.290,6.150,0.0000,0,0,0,100,0),
(99209460,8,870.160,2334.160,8.330,0.0000,0,0,0,100,0),
(99209460,9,898.510,2349.870,6.450,0.0000,0,0,0,100,0),
(99209460,10,913.520,2347.380,5.420,0.0000,0,0,0,100,0),
(99209460,11,936.280,2333.350,5.970,0.0000,0,0,0,100,0),
(99209460,12,918.530,2315.380,7.240,0.0000,0,0,0,100,0),
(99209460,13,934.080,2299.940,8.890,0.0000,0,0,0,100,0),
(99209460,14,945.400,2304.000,7.620,0.0000,0,0,0,100,0),
(99209460,15,941.560,2334.970,6.230,0.0000,0,0,0,100,0),
(99209460,16,916.310,2356.110,5.620,0.0000,0,0,0,100,0),
(99209460,17,896.000,2346.670,6.450,0.0000,0,0,0,100,0),
(99209460,18,885.540,2330.010,6.700,0.0000,0,0,0,100,0),
(99209460,19,888.635,2309.060,9.630,0.0000,0,0,0,100,0),
(99209460,20,891.730,2288.110,12.560,0.0000,0,0,0,100,0),
(99209460,21,911.370,2282.885,13.100,0.0000,0,0,0,100,0),
(99209460,22,931.010,2277.660,13.640,0.0000,0,0,0,100,0),
(99209460,23,951.350,2292.130,9.420,0.0000,0,0,0,100,0),
(99209460,24,941.050,2321.100,5.390,0.0000,0,0,0,100,0),
(99209460,25,903.972,2334.510,5.636,0.0000,0,0,0,100,0),
(99209460,26,903.972,2334.510,5.636,0.0000,0,0,0,100,0),
(99209460,27,929.758,2317.230,7.507,0.0000,0,0,0,100,0),
(99209460,28,955.544,2299.950,9.379,0.0000,0,0,0,100,0),
(99209460,29,981.330,2282.670,11.250,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Clucker (38111) guid 9920938, The Lost Isles: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=99209380;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99209380,1,992.528,2266.420,12.028,0.0000,0,0,0,100,0),
(99209380,2,992.578,2265.420,12.028,0.0000,0,0,0,100,0),
(99209380,3,967.415,2286.973,9.729,0.0000,0,0,0,100,0),
(99209380,4,942.253,2308.527,7.429,0.0000,0,0,0,100,0),
(99209380,5,917.090,2330.080,5.130,0.0000,0,0,0,100,0),
(99209380,6,889.935,2348.000,5.180,0.0000,0,0,0,100,0),
(99209380,7,862.780,2365.920,5.230,0.0000,0,0,0,100,0),
(99209380,8,862.651,2338.940,14.565,0.0000,0,0,0,100,0),
(99209380,9,881.460,2344.405,10.508,0.0000,0,0,0,100,0),
(99209380,10,900.270,2349.870,6.450,0.0000,0,0,0,100,0),
(99209380,11,913.270,2359.010,5.850,0.0000,0,0,0,100,0),
(99209380,12,915.800,2335.550,5.180,0.0000,0,0,0,100,0),
(99209380,13,895.235,2334.065,6.610,0.0000,0,0,0,100,0),
(99209380,14,874.670,2332.580,8.040,0.0000,0,0,0,100,0),
(99209380,15,898.440,2349.870,6.450,0.0000,0,0,0,100,0),
(99209380,16,915.315,2338.855,5.785,0.0000,0,0,0,100,0),
(99209380,17,932.190,2327.840,5.120,0.0000,0,0,0,100,0),
(99209380,18,899.610,2331.565,6.945,0.0000,0,0,0,100,0),
(99209380,19,867.030,2335.290,8.770,0.0000,0,0,0,100,0),
(99209380,20,896.840,2336.840,6.945,0.0000,0,0,0,100,0),
(99209380,21,926.650,2338.390,5.120,0.0000,0,0,0,100,0),
(99209380,22,904.052,2334.080,6.037,0.0000,0,0,0,100,0),
(99209380,23,904.052,2334.080,6.037,0.0000,0,0,0,100,0),
(99209380,24,928.800,2306.670,8.850,0.0000,0,0,0,100,0),
(99209380,25,960.665,2286.545,10.305,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wild Clucker (38111) guid 9920931, The Lost Isles: moved points onto the walkable surface; walks back the way it came instead of cutting 147 yd straight back; pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99209310;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99209310,1,1015.720,2237.900,12.505,1.0714,8000,0,0,100,0),
(99209310,2,1015.240,2237.020,12.505,0.0000,0,0,0,100,0),
(99209310,3,989.560,2264.658,10.754,0.0000,0,0,0,100,0),
(99209310,4,963.880,2292.295,9.002,0.0000,0,0,0,100,0),
(99209310,5,938.200,2319.932,7.251,0.0000,0,0,0,100,0),
(99209310,6,912.520,2347.570,5.500,0.0000,0,0,0,100,0),
(99209310,7,887.480,2334.230,6.520,0.0000,0,0,0,100,0),
(99209310,8,905.550,2322.000,6.150,0.0000,0,0,0,100,0),
(99209310,9,917.330,2330.100,5.120,0.0000,0,0,0,100,0),
(99209310,10,913.500,2343.210,5.270,0.0000,0,0,0,100,0),
(99209310,11,878.890,2339.400,7.000,0.0000,0,0,0,100,0),
(99209310,12,891.980,2316.310,8.340,0.0000,0,0,0,100,0),
(99209310,13,918.250,2320.300,6.190,0.0000,0,0,0,100,0),
(99209310,14,930.020,2352.040,6.510,0.0000,0,0,0,100,0),
(99209310,15,908.311,2374.230,10.980,0.0000,0,0,0,100,0),
(99209310,16,893.930,2360.800,5.360,0.0000,0,0,0,100,0),
(99209310,17,903.490,2323.130,6.030,0.0000,0,0,0,100,0),
(99209310,18,942.160,2320.130,5.450,0.0000,0,0,0,100,0),
(99209310,19,937.750,2333.930,6.000,0.0000,0,0,0,100,0),
(99209310,20,904.273,2334.250,5.778,0.0000,0,0,0,100,0),
(99209310,21,904.273,2334.250,5.778,0.0000,8000,0,0,100,0),
(99209310,22,904.273,2334.250,5.778,0.0000,0,0,0,100,0),
(99209310,23,937.750,2333.930,6.000,0.0000,0,0,0,100,0),
(99209310,24,942.160,2320.130,5.450,0.0000,0,0,0,100,0),
(99209310,25,903.490,2323.130,6.030,0.0000,0,0,0,100,0),
(99209310,26,893.930,2360.800,5.360,0.0000,0,0,0,100,0),
(99209310,27,908.311,2374.230,10.980,0.0000,0,0,0,100,0),
(99209310,28,930.020,2352.040,6.510,0.0000,0,0,0,100,0),
(99209310,29,918.250,2320.300,6.190,0.0000,0,0,0,100,0),
(99209310,30,891.980,2316.310,8.340,0.0000,0,0,0,100,0),
(99209310,31,878.890,2339.400,7.000,0.0000,0,0,0,100,0),
(99209310,32,913.500,2343.210,5.270,0.0000,0,0,0,100,0),
(99209310,33,917.330,2330.100,5.120,0.0000,0,0,0,100,0),
(99209310,34,905.550,2322.000,6.150,0.0000,0,0,0,100,0),
(99209310,35,887.480,2334.230,6.520,0.0000,0,0,0,100,0),
(99209310,36,912.520,2347.570,5.500,0.0000,0,0,0,100,0),
(99209310,37,938.200,2319.932,7.251,0.0000,0,0,0,100,0),
(99209310,38,963.880,2292.295,9.002,0.0000,0,0,0,100,0),
(99209310,39,989.560,2264.658,10.754,0.0000,0,0,0,100,0),
(99209310,40,1015.240,2237.020,12.505,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8185825, The Lost Isles: walks back the way it came instead of cutting 389 yd straight back; pauses 6 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81858250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81858250,1,787.940,1981.350,99.374,4.4867,6000,0,0,100,0),
(81858250,2,788.165,1982.330,99.374,0.0000,0,0,0,100,0),
(81858250,3,793.290,1996.430,98.115,0.0000,0,0,0,100,0),
(81858250,4,796.344,2008.680,97.623,0.0000,0,0,0,100,0),
(81858250,5,807.990,2024.790,96.921,0.0000,0,0,0,100,0),
(81858250,6,822.125,2045.090,96.140,0.0000,0,0,0,100,0),
(81858250,7,843.026,2066.740,93.682,0.0000,0,0,0,100,0),
(81858250,8,843.750,2084.850,91.274,0.0000,0,0,0,100,0),
(81858250,9,856.884,2108.290,85.134,0.0000,0,0,0,100,0),
(81858250,10,869.719,2127.490,78.912,0.0000,0,0,0,100,0),
(81858250,11,878.958,2142.660,73.258,0.0000,0,0,0,100,0),
(81858250,12,892.207,2152.060,69.324,0.0000,0,0,0,100,0),
(81858250,13,905.592,2170.000,62.128,0.0000,0,0,0,100,0),
(81858250,14,907.899,2192.350,49.817,0.0000,0,0,0,100,0),
(81858250,15,910.854,2213.155,37.793,0.0000,0,0,0,100,0),
(81858250,16,913.810,2233.960,25.770,0.0000,0,0,0,100,0),
(81858250,17,913.811,2233.960,25.135,0.0000,0,0,0,100,0),
(81858250,18,911.792,2254.970,18.091,0.0000,0,0,0,100,0),
(81858250,19,917.071,2274.330,14.289,0.0000,0,0,0,100,0),
(81858250,20,913.215,2286.620,12.602,0.0000,0,0,0,100,0),
(81858250,21,917.587,2295.540,10.943,0.0000,0,0,0,100,0),
(81858250,22,914.750,2312.920,7.980,0.0000,0,0,0,100,0),
(81858250,23,914.189,2325.730,5.109,0.0000,0,0,0,100,0),
(81858250,24,918.281,2335.400,5.033,0.0000,0,0,0,100,0),
(81858250,25,918.281,2335.400,5.033,0.0000,6000,0,0,100,0),
(81858250,26,918.281,2335.400,5.033,0.0000,0,0,0,100,0),
(81858250,27,914.189,2325.730,5.109,0.0000,0,0,0,100,0),
(81858250,28,914.750,2312.920,7.980,0.0000,0,0,0,100,0),
(81858250,29,917.587,2295.540,10.943,0.0000,0,0,0,100,0),
(81858250,30,913.215,2286.620,12.602,0.0000,0,0,0,100,0),
(81858250,31,917.071,2274.330,14.289,0.0000,0,0,0,100,0),
(81858250,32,911.792,2254.970,18.091,0.0000,0,0,0,100,0),
(81858250,33,913.811,2233.960,25.135,0.0000,0,0,0,100,0),
(81858250,34,913.810,2233.960,25.770,0.0000,0,0,0,100,0),
(81858250,35,910.854,2213.155,37.793,0.0000,0,0,0,100,0),
(81858250,36,907.899,2192.350,49.817,0.0000,0,0,0,100,0),
(81858250,37,905.592,2170.000,62.128,0.0000,0,0,0,100,0),
(81858250,38,892.207,2152.060,69.324,0.0000,0,0,0,100,0),
(81858250,39,878.958,2142.660,73.258,0.0000,0,0,0,100,0),
(81858250,40,869.719,2127.490,78.912,0.0000,0,0,0,100,0),
(81858250,41,856.884,2108.290,85.134,0.0000,0,0,0,100,0),
(81858250,42,843.750,2084.850,91.274,0.0000,0,0,0,100,0),
(81858250,43,843.026,2066.740,93.682,0.0000,0,0,0,100,0),
(81858250,44,822.125,2045.090,96.140,0.0000,0,0,0,100,0),
(81858250,45,807.990,2024.790,96.921,0.0000,0,0,0,100,0),
(81858250,46,796.344,2008.680,97.623,0.0000,0,0,0,100,0),
(81858250,47,793.290,1996.430,98.115,0.0000,0,0,0,100,0),
(81858250,48,788.165,1982.330,99.374,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187176, The Lost Isles: walks back the way it came instead of cutting 389 yd straight back; pauses 3 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81871760;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81871760,1,787.940,1981.350,99.374,4.4867,5000,0,0,100,0),
(81871760,2,788.165,1982.330,99.374,0.0000,0,0,0,100,0),
(81871760,3,793.290,1996.430,98.115,0.0000,0,0,0,100,0),
(81871760,4,796.344,2008.680,97.623,0.0000,0,0,0,100,0),
(81871760,5,807.990,2024.790,96.921,0.0000,0,0,0,100,0),
(81871760,6,822.125,2045.090,96.140,0.0000,0,0,0,100,0),
(81871760,7,843.026,2066.740,93.682,0.0000,0,0,0,100,0),
(81871760,8,843.750,2084.850,91.274,0.0000,0,0,0,100,0),
(81871760,9,856.884,2108.290,85.134,0.0000,0,0,0,100,0),
(81871760,10,869.719,2127.490,78.912,0.0000,0,0,0,100,0),
(81871760,11,878.958,2142.660,73.258,0.0000,0,0,0,100,0),
(81871760,12,892.207,2152.060,69.324,0.0000,0,0,0,100,0),
(81871760,13,905.592,2170.000,62.128,0.0000,0,0,0,100,0),
(81871760,14,907.899,2192.350,49.817,0.0000,0,0,0,100,0),
(81871760,15,910.854,2213.155,37.793,0.0000,0,0,0,100,0),
(81871760,16,913.810,2233.960,25.770,0.0000,0,0,0,100,0),
(81871760,17,913.811,2233.960,25.135,0.0000,0,0,0,100,0),
(81871760,18,911.792,2254.970,18.091,0.0000,0,0,0,100,0),
(81871760,19,917.071,2274.330,14.289,0.0000,0,0,0,100,0),
(81871760,20,913.215,2286.620,12.602,0.0000,0,0,0,100,0),
(81871760,21,917.587,2295.540,10.943,0.0000,0,0,0,100,0),
(81871760,22,914.750,2312.920,7.980,0.0000,0,0,0,100,0),
(81871760,23,914.189,2325.730,5.109,0.0000,0,0,0,100,0),
(81871760,24,918.281,2335.400,5.033,0.0000,0,0,0,100,0),
(81871760,25,918.281,2335.400,5.033,0.0000,3000,0,0,100,0),
(81871760,26,918.281,2335.400,5.033,0.0000,0,0,0,100,0),
(81871760,27,914.189,2325.730,5.109,0.0000,0,0,0,100,0),
(81871760,28,914.750,2312.920,7.980,0.0000,0,0,0,100,0),
(81871760,29,917.587,2295.540,10.943,0.0000,0,0,0,100,0),
(81871760,30,913.215,2286.620,12.602,0.0000,0,0,0,100,0),
(81871760,31,917.071,2274.330,14.289,0.0000,0,0,0,100,0),
(81871760,32,911.792,2254.970,18.091,0.0000,0,0,0,100,0),
(81871760,33,913.811,2233.960,25.135,0.0000,0,0,0,100,0),
(81871760,34,913.810,2233.960,25.770,0.0000,0,0,0,100,0),
(81871760,35,910.854,2213.155,37.793,0.0000,0,0,0,100,0),
(81871760,36,907.899,2192.350,49.817,0.0000,0,0,0,100,0),
(81871760,37,905.592,2170.000,62.128,0.0000,0,0,0,100,0),
(81871760,38,892.207,2152.060,69.324,0.0000,0,0,0,100,0),
(81871760,39,878.958,2142.660,73.258,0.0000,0,0,0,100,0),
(81871760,40,869.719,2127.490,78.912,0.0000,0,0,0,100,0),
(81871760,41,856.884,2108.290,85.134,0.0000,0,0,0,100,0),
(81871760,42,843.750,2084.850,91.274,0.0000,0,0,0,100,0),
(81871760,43,843.026,2066.740,93.682,0.0000,0,0,0,100,0),
(81871760,44,822.125,2045.090,96.140,0.0000,0,0,0,100,0),
(81871760,45,807.990,2024.790,96.921,0.0000,0,0,0,100,0),
(81871760,46,796.344,2008.680,97.623,0.0000,0,0,0,100,0),
(81871760,47,793.290,1996.430,98.115,0.0000,0,0,0,100,0),
(81871760,48,788.165,1982.330,99.374,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187182, The Lost Isles: walks back the way it came instead of cutting 428 yd straight back; pauses 7 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81871820;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81871820,1,778.120,1927.210,105.250,4.7643,4000,0,0,100,0),
(81871820,2,778.068,1928.210,105.250,0.0000,0,0,0,100,0),
(81871820,3,785.096,1955.240,101.812,0.0000,0,0,0,100,0),
(81871820,4,790.149,1989.360,98.561,0.0000,0,0,0,100,0),
(81871820,5,803.304,2014.810,97.672,0.0000,0,0,0,100,0),
(81871820,6,814.777,2031.190,97.176,0.0000,0,0,0,100,0),
(81871820,7,826.250,2047.570,96.680,0.0000,0,0,0,100,0),
(81871820,8,826.245,2047.570,96.060,0.0000,0,0,0,100,0),
(81871820,9,845.863,2072.390,92.708,0.0000,0,0,0,100,0),
(81871820,10,855.736,2107.760,85.445,0.0000,0,0,0,100,0),
(81871820,11,868.253,2127.390,79.045,0.0000,0,0,0,100,0),
(81871820,12,887.726,2148.600,70.976,0.0000,0,0,0,100,0),
(81871820,13,898.641,2157.770,67.203,0.0000,0,0,0,100,0),
(81871820,14,902.240,2169.150,62.833,0.0000,0,0,0,100,0),
(81871820,15,907.778,2193.110,49.352,0.0000,0,0,0,100,0),
(81871820,16,912.169,2210.470,38.946,0.0000,0,0,0,100,0),
(81871820,17,916.560,2227.830,28.540,0.0000,0,0,0,100,0),
(81871820,18,916.563,2227.830,27.853,0.0000,0,0,0,100,0),
(81871820,19,913.811,2241.530,21.970,0.0000,0,0,0,100,0),
(81871820,20,915.425,2255.730,17.940,0.0000,0,0,0,100,0),
(81871820,21,912.870,2273.370,14.201,0.0000,0,0,0,100,0),
(81871820,22,903.979,2288.540,12.249,0.0000,0,0,0,100,0),
(81871820,23,910.297,2301.070,10.204,0.0000,0,0,0,100,0),
(81871820,24,915.641,2325.180,5.062,0.0000,0,0,0,100,0),
(81871820,25,914.012,2332.090,5.042,0.0000,0,0,0,100,0),
(81871820,26,904.964,2323.550,5.188,0.0000,0,0,0,100,0),
(81871820,27,904.964,2323.550,5.188,0.0000,7000,0,0,100,0),
(81871820,28,904.964,2323.550,5.188,0.0000,0,0,0,100,0),
(81871820,29,914.012,2332.090,5.042,0.0000,0,0,0,100,0),
(81871820,30,915.641,2325.180,5.062,0.0000,0,0,0,100,0),
(81871820,31,910.297,2301.070,10.204,0.0000,0,0,0,100,0),
(81871820,32,903.979,2288.540,12.249,0.0000,0,0,0,100,0),
(81871820,33,912.870,2273.370,14.201,0.0000,0,0,0,100,0),
(81871820,34,915.425,2255.730,17.940,0.0000,0,0,0,100,0),
(81871820,35,913.811,2241.530,21.970,0.0000,0,0,0,100,0),
(81871820,36,916.563,2227.830,27.853,0.0000,0,0,0,100,0),
(81871820,37,916.560,2227.830,28.540,0.0000,0,0,0,100,0),
(81871820,38,912.169,2210.470,38.946,0.0000,0,0,0,100,0),
(81871820,39,907.778,2193.110,49.352,0.0000,0,0,0,100,0),
(81871820,40,902.240,2169.150,62.833,0.0000,0,0,0,100,0),
(81871820,41,898.641,2157.770,67.203,0.0000,0,0,0,100,0),
(81871820,42,887.726,2148.600,70.976,0.0000,0,0,0,100,0),
(81871820,43,868.253,2127.390,79.045,0.0000,0,0,0,100,0),
(81871820,44,855.736,2107.760,85.445,0.0000,0,0,0,100,0),
(81871820,45,845.863,2072.390,92.708,0.0000,0,0,0,100,0),
(81871820,46,826.245,2047.570,96.060,0.0000,0,0,0,100,0),
(81871820,47,826.250,2047.570,96.680,0.0000,0,0,0,100,0),
(81871820,48,814.777,2031.190,97.176,0.0000,0,0,0,100,0),
(81871820,49,803.304,2014.810,97.672,0.0000,0,0,0,100,0),
(81871820,50,790.149,1989.360,98.561,0.0000,0,0,0,100,0),
(81871820,51,785.096,1955.240,101.812,0.0000,0,0,0,100,0),
(81871820,52,778.068,1928.210,105.250,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187201, The Lost Isles: walks back the way it came instead of cutting 434 yd straight back; pauses 7 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81872010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81872010,1,774.173,1932.440,104.467,4.3449,7000,0,0,100,0),
(81872010,2,774.531,1933.370,104.467,0.0000,0,0,0,100,0),
(81872010,3,779.222,1942.420,103.045,0.0000,0,0,0,100,0),
(81872010,4,786.639,1961.730,101.146,0.0000,0,0,0,100,0),
(81872010,5,790.019,1983.150,99.307,0.0000,0,0,0,100,0),
(81872010,6,795.021,2006.750,97.668,0.0000,0,0,0,100,0),
(81872010,7,812.028,2027.390,97.259,0.0000,0,0,0,100,0),
(81872010,8,834.745,2058.530,94.990,0.0000,0,0,0,100,0),
(81872010,9,845.368,2082.060,91.131,0.0000,0,0,0,100,0),
(81872010,10,857.820,2112.960,84.039,0.0000,0,0,0,100,0),
(81872010,11,869.326,2127.880,78.821,0.0000,0,0,0,100,0),
(81872010,12,893.627,2152.700,68.995,0.0000,0,0,0,100,0),
(81872010,13,907.759,2173.300,60.634,0.0000,0,0,0,100,0),
(81872010,14,911.262,2195.480,47.585,0.0000,0,0,0,100,0),
(81872010,15,908.642,2219.210,33.562,0.0000,0,0,0,100,0),
(81872010,16,916.085,2240.110,22.402,0.0000,0,0,0,100,0),
(81872010,17,915.490,2271.010,14.958,0.0000,0,0,0,100,0),
(81872010,18,920.701,2294.190,11.166,0.0000,0,0,0,100,0),
(81872010,19,913.182,2308.840,8.617,0.0000,0,0,0,100,0),
(81872010,20,902.404,2309.320,8.329,0.0000,0,0,0,100,0),
(81872010,21,891.790,2318.290,7.649,0.0000,0,0,0,100,0),
(81872010,22,890.082,2329.290,6.842,0.0000,0,0,0,100,0),
(81872010,23,899.684,2336.060,5.166,0.0000,0,0,0,100,0),
(81872010,24,899.684,2336.060,5.166,0.0000,7000,0,0,100,0),
(81872010,25,899.684,2336.060,5.166,0.0000,0,0,0,100,0),
(81872010,26,890.082,2329.290,6.842,0.0000,0,0,0,100,0),
(81872010,27,891.790,2318.290,7.649,0.0000,0,0,0,100,0),
(81872010,28,902.404,2309.320,8.329,0.0000,0,0,0,100,0),
(81872010,29,913.182,2308.840,8.617,0.0000,0,0,0,100,0),
(81872010,30,920.701,2294.190,11.166,0.0000,0,0,0,100,0),
(81872010,31,915.490,2271.010,14.958,0.0000,0,0,0,100,0),
(81872010,32,916.085,2240.110,22.402,0.0000,0,0,0,100,0),
(81872010,33,908.642,2219.210,33.562,0.0000,0,0,0,100,0),
(81872010,34,911.262,2195.480,47.585,0.0000,0,0,0,100,0),
(81872010,35,907.759,2173.300,60.634,0.0000,0,0,0,100,0),
(81872010,36,893.627,2152.700,68.995,0.0000,0,0,0,100,0),
(81872010,37,869.326,2127.880,78.821,0.0000,0,0,0,100,0),
(81872010,38,857.820,2112.960,84.039,0.0000,0,0,0,100,0),
(81872010,39,845.368,2082.060,91.131,0.0000,0,0,0,100,0),
(81872010,40,834.745,2058.530,94.990,0.0000,0,0,0,100,0),
(81872010,41,812.028,2027.390,97.259,0.0000,0,0,0,100,0),
(81872010,42,795.021,2006.750,97.668,0.0000,0,0,0,100,0),
(81872010,43,790.019,1983.150,99.307,0.0000,0,0,0,100,0),
(81872010,44,786.639,1961.730,101.146,0.0000,0,0,0,100,0),
(81872010,45,779.222,1942.420,103.045,0.0000,0,0,0,100,0),
(81872010,46,774.531,1933.370,104.467,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187207, The Lost Isles: walks back the way it came instead of cutting 401 yd straight back; pauses 7 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81872070;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81872070,1,789.516,1978.760,99.692,4.5032,3000,0,0,100,0),
(81872070,2,789.724,1979.740,99.692,0.0000,0,0,0,100,0),
(81872070,3,790.354,1995.750,98.070,0.0000,0,0,0,100,0),
(81872070,4,799.701,2011.610,97.447,0.0000,0,0,0,100,0),
(81872070,5,812.825,2028.680,97.332,0.0000,0,0,0,100,0),
(81872070,6,830.710,2053.340,95.773,0.0000,0,0,0,100,0),
(81872070,7,843.950,2069.750,93.314,0.0000,0,0,0,100,0),
(81872070,8,849.934,2092.880,88.794,0.0000,0,0,0,100,0),
(81872070,9,860.460,2114.340,83.316,0.0000,0,0,0,100,0),
(81872070,10,867.486,2135.690,76.276,0.0000,0,0,0,100,0),
(81872070,11,881.401,2146.510,72.309,0.0000,0,0,0,100,0),
(81872070,12,895.448,2153.990,68.486,0.0000,0,0,0,100,0),
(81872070,13,907.189,2172.070,61.202,0.0000,0,0,0,100,0),
(81872070,14,906.724,2189.820,51.560,0.0000,0,0,0,100,0),
(81872070,15,913.049,2221.070,31.778,0.0000,0,0,0,100,0),
(81872070,16,912.099,2242.330,21.756,0.0000,0,0,0,100,0),
(81872070,17,915.262,2267.070,15.817,0.0000,0,0,0,100,0),
(81872070,18,910.408,2281.480,13.029,0.0000,0,0,0,100,0),
(81872070,19,918.179,2296.360,10.808,0.0000,0,0,0,100,0),
(81872070,20,914.373,2309.750,8.510,0.0000,0,0,0,100,0),
(81872070,21,914.184,2325.810,5.107,0.0000,0,0,0,100,0),
(81872070,22,919.262,2333.910,5.028,0.0000,0,0,0,100,0),
(81872070,23,921.604,2345.160,5.212,0.0000,0,0,0,100,0),
(81872070,24,921.604,2345.160,5.212,0.0000,7000,0,0,100,0),
(81872070,25,921.604,2345.160,5.212,0.0000,0,0,0,100,0),
(81872070,26,919.262,2333.910,5.028,0.0000,0,0,0,100,0),
(81872070,27,914.184,2325.810,5.107,0.0000,0,0,0,100,0),
(81872070,28,914.373,2309.750,8.510,0.0000,0,0,0,100,0),
(81872070,29,918.179,2296.360,10.808,0.0000,0,0,0,100,0),
(81872070,30,910.408,2281.480,13.029,0.0000,0,0,0,100,0),
(81872070,31,915.262,2267.070,15.817,0.0000,0,0,0,100,0),
(81872070,32,912.099,2242.330,21.756,0.0000,0,0,0,100,0),
(81872070,33,913.049,2221.070,31.778,0.0000,0,0,0,100,0),
(81872070,34,906.724,2189.820,51.560,0.0000,0,0,0,100,0),
(81872070,35,907.189,2172.070,61.202,0.0000,0,0,0,100,0),
(81872070,36,895.448,2153.990,68.486,0.0000,0,0,0,100,0),
(81872070,37,881.401,2146.510,72.309,0.0000,0,0,0,100,0),
(81872070,38,867.486,2135.690,76.276,0.0000,0,0,0,100,0),
(81872070,39,860.460,2114.340,83.316,0.0000,0,0,0,100,0),
(81872070,40,849.934,2092.880,88.794,0.0000,0,0,0,100,0),
(81872070,41,843.950,2069.750,93.314,0.0000,0,0,0,100,0),
(81872070,42,830.710,2053.340,95.773,0.0000,0,0,0,100,0),
(81872070,43,812.825,2028.680,97.332,0.0000,0,0,0,100,0),
(81872070,44,799.701,2011.610,97.447,0.0000,0,0,0,100,0),
(81872070,45,790.354,1995.750,98.070,0.0000,0,0,0,100,0),
(81872070,46,789.724,1979.740,99.692,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187211, The Lost Isles: walks back the way it came instead of cutting 383 yd straight back; pauses 8 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81872110;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81872110,1,791.300,1996.490,97.955,4.2739,4000,0,0,100,0),
(81872110,2,791.722,1997.390,97.955,0.0000,0,0,0,100,0),
(81872110,3,796.793,2009.250,97.590,0.0000,0,0,0,100,0),
(81872110,4,809.142,2023.410,97.143,0.0000,0,0,0,100,0),
(81872110,5,820.715,2044.300,96.192,0.0000,0,0,0,100,0),
(81872110,6,839.325,2063.710,94.327,0.0000,0,0,0,100,0),
(81872110,7,845.865,2086.940,90.597,0.0000,0,0,0,100,0),
(81872110,8,854.623,2105.780,86.036,0.0000,0,0,0,100,0),
(81872110,9,870.071,2129.780,78.164,0.0000,0,0,0,100,0),
(81872110,10,891.184,2150.990,69.767,0.0000,0,0,0,100,0),
(81872110,11,903.413,2167.890,63.160,0.0000,0,0,0,100,0),
(81872110,12,908.335,2189.780,51.402,0.0000,0,0,0,100,0),
(81872110,13,912.510,2222.300,31.183,0.0000,0,0,0,100,0),
(81872110,14,911.109,2255.940,17.869,0.0000,0,0,0,100,0),
(81872110,15,916.701,2275.160,14.093,0.0000,0,0,0,100,0),
(81872110,16,913.733,2293.600,11.379,0.0000,0,0,0,100,0),
(81872110,17,919.575,2306.940,9.081,0.0000,0,0,0,100,0),
(81872110,18,917.727,2316.180,7.428,0.0000,0,0,0,100,0),
(81872110,19,930.561,2326.880,5.060,0.0000,0,0,0,100,0),
(81872110,20,927.760,2335.940,5.022,0.0000,0,0,0,100,0),
(81872110,21,917.695,2345.530,5.096,0.0000,0,0,0,100,0),
(81872110,22,917.695,2345.530,5.096,0.0000,8000,0,0,100,0),
(81872110,23,917.695,2345.530,5.096,0.0000,0,0,0,100,0),
(81872110,24,927.760,2335.940,5.022,0.0000,0,0,0,100,0),
(81872110,25,930.561,2326.880,5.060,0.0000,0,0,0,100,0),
(81872110,26,917.727,2316.180,7.428,0.0000,0,0,0,100,0),
(81872110,27,919.575,2306.940,9.081,0.0000,0,0,0,100,0),
(81872110,28,913.733,2293.600,11.379,0.0000,0,0,0,100,0),
(81872110,29,916.701,2275.160,14.093,0.0000,0,0,0,100,0),
(81872110,30,911.109,2255.940,17.869,0.0000,0,0,0,100,0),
(81872110,31,912.510,2222.300,31.183,0.0000,0,0,0,100,0),
(81872110,32,908.335,2189.780,51.402,0.0000,0,0,0,100,0),
(81872110,33,903.413,2167.890,63.160,0.0000,0,0,0,100,0),
(81872110,34,891.184,2150.990,69.767,0.0000,0,0,0,100,0),
(81872110,35,870.071,2129.780,78.164,0.0000,0,0,0,100,0),
(81872110,36,854.623,2105.780,86.036,0.0000,0,0,0,100,0),
(81872110,37,845.865,2086.940,90.597,0.0000,0,0,0,100,0),
(81872110,38,839.325,2063.710,94.327,0.0000,0,0,0,100,0),
(81872110,39,820.715,2044.300,96.192,0.0000,0,0,0,100,0),
(81872110,40,809.142,2023.410,97.143,0.0000,0,0,0,100,0),
(81872110,41,796.793,2009.250,97.590,0.0000,0,0,0,100,0),
(81872110,42,791.722,1997.390,97.955,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187215, The Lost Isles: walks back the way it came instead of cutting 427 yd straight back; pauses 3 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81872150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81872150,1,777.745,1934.410,104.271,4.4524,3000,0,0,100,0),
(81872150,2,778.003,1935.380,104.271,0.0000,0,0,0,100,0),
(81872150,3,786.076,1958.080,101.512,0.0000,0,0,0,100,0),
(81872150,4,789.330,1984.000,99.380,0.0000,0,0,0,100,0),
(81872150,5,791.870,1997.790,98.600,0.0000,0,0,0,100,0),
(81872150,6,791.873,1997.790,97.956,0.0000,0,0,0,100,0),
(81872150,7,806.661,2017.090,98.001,0.0000,0,0,0,100,0),
(81872150,8,823.620,2046.590,96.060,0.0000,0,0,0,100,0),
(81872150,9,844.667,2068.080,93.370,0.0000,0,0,0,100,0),
(81872150,10,846.941,2089.620,90.027,0.0000,0,0,0,100,0),
(81872150,11,864.127,2118.950,81.717,0.0000,0,0,0,100,0),
(81872150,12,878.929,2142.400,73.307,0.0000,0,0,0,100,0),
(81872150,13,897.901,2157.990,67.146,0.0000,0,0,0,100,0),
(81872150,14,908.427,2174.790,59.957,0.0000,0,0,0,100,0),
(81872150,15,908.691,2200.750,44.479,0.0000,0,0,0,100,0),
(81872150,16,912.545,2217.880,34.809,0.0000,0,0,0,100,0),
(81872150,17,916.400,2235.010,25.140,0.0000,0,0,0,100,0),
(81872150,18,916.403,2235.010,24.481,0.0000,0,0,0,100,0),
(81872150,19,912.658,2255.830,17.917,0.0000,0,0,0,100,0),
(81872150,20,919.238,2277.850,13.884,0.0000,0,0,0,100,0),
(81872150,21,911.830,2289.970,12.012,0.0000,0,0,0,100,0),
(81872150,22,918.830,2305.000,9.404,0.0000,0,0,0,100,0),
(81872150,23,913.142,2328.430,5.067,0.0000,0,0,0,100,0),
(81872150,24,906.781,2329.690,5.062,0.0000,0,0,0,100,0),
(81872150,25,906.781,2329.690,5.062,0.0000,3000,0,0,100,0),
(81872150,26,906.781,2329.690,5.062,0.0000,0,0,0,100,0),
(81872150,27,913.142,2328.430,5.067,0.0000,0,0,0,100,0),
(81872150,28,918.830,2305.000,9.404,0.0000,0,0,0,100,0),
(81872150,29,911.830,2289.970,12.012,0.0000,0,0,0,100,0),
(81872150,30,919.238,2277.850,13.884,0.0000,0,0,0,100,0),
(81872150,31,912.658,2255.830,17.917,0.0000,0,0,0,100,0),
(81872150,32,916.403,2235.010,24.481,0.0000,0,0,0,100,0),
(81872150,33,916.400,2235.010,25.140,0.0000,0,0,0,100,0),
(81872150,34,912.545,2217.880,34.809,0.0000,0,0,0,100,0),
(81872150,35,908.691,2200.750,44.479,0.0000,0,0,0,100,0),
(81872150,36,908.427,2174.790,59.957,0.0000,0,0,0,100,0),
(81872150,37,897.901,2157.990,67.146,0.0000,0,0,0,100,0),
(81872150,38,878.929,2142.400,73.307,0.0000,0,0,0,100,0),
(81872150,39,864.127,2118.950,81.717,0.0000,0,0,0,100,0),
(81872150,40,846.941,2089.620,90.027,0.0000,0,0,0,100,0),
(81872150,41,844.667,2068.080,93.370,0.0000,0,0,0,100,0),
(81872150,42,823.620,2046.590,96.060,0.0000,0,0,0,100,0),
(81872150,43,806.661,2017.090,98.001,0.0000,0,0,0,100,0),
(81872150,44,791.873,1997.790,97.956,0.0000,0,0,0,100,0),
(81872150,45,791.870,1997.790,98.600,0.0000,0,0,0,100,0),
(81872150,46,789.330,1984.000,99.380,0.0000,0,0,0,100,0),
(81872150,47,786.076,1958.080,101.512,0.0000,0,0,0,100,0),
(81872150,48,778.003,1935.380,104.271,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187256, The Lost Isles: walks back the way it came instead of cutting 428 yd straight back; pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81872560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81872560,1,775.927,1940.240,103.141,4.3291,3000,0,0,100,0),
(81872560,2,776.302,1941.170,103.141,0.0000,0,0,0,100,0),
(81872560,3,785.995,1959.310,101.373,0.0000,0,0,0,100,0),
(81872560,4,789.800,1986.390,98.881,0.0000,0,0,0,100,0),
(81872560,5,795.837,2006.920,97.697,0.0000,0,0,0,100,0),
(81872560,6,815.385,2027.190,97.791,0.0000,0,0,0,100,0),
(81872560,7,826.679,2050.500,96.050,0.0000,0,0,0,100,0),
(81872560,8,832.000,2069.330,95.380,0.0000,0,0,0,100,0),
(81872560,9,849.708,2092.740,88.838,0.0000,0,0,0,100,0),
(81872560,10,867.930,2123.460,80.130,0.0000,0,0,0,100,0),
(81872560,11,884.040,2142.750,72.675,0.0000,0,0,0,100,0),
(81872560,12,893.651,2157.610,67.688,0.0000,0,0,0,100,0),
(81872560,13,909.104,2177.760,58.492,0.0000,0,0,0,100,0),
(81872560,14,911.229,2203.250,42.683,0.0000,0,0,0,100,0),
(81872560,15,910.045,2224.000,30.537,0.0000,0,0,0,100,0),
(81872560,16,915.389,2249.320,19.498,0.0000,0,0,0,100,0),
(81872560,17,923.184,2280.480,13.518,0.0000,0,0,0,100,0),
(81872560,18,935.255,2301.410,8.258,0.0000,0,0,0,100,0),
(81872560,19,939.913,2318.990,5.160,0.0000,0,0,0,100,0),
(81872560,20,933.981,2327.950,5.024,0.0000,0,0,0,100,0),
(81872560,21,926.328,2329.170,5.022,0.0000,0,0,0,100,0),
(81872560,22,926.328,2329.170,5.022,0.0000,6000,0,0,100,0),
(81872560,23,926.328,2329.170,5.022,0.0000,0,0,0,100,0),
(81872560,24,933.981,2327.950,5.024,0.0000,0,0,0,100,0),
(81872560,25,939.913,2318.990,5.160,0.0000,0,0,0,100,0),
(81872560,26,935.255,2301.410,8.258,0.0000,0,0,0,100,0),
(81872560,27,923.184,2280.480,13.518,0.0000,0,0,0,100,0),
(81872560,28,915.389,2249.320,19.498,0.0000,0,0,0,100,0),
(81872560,29,910.045,2224.000,30.537,0.0000,0,0,0,100,0),
(81872560,30,911.229,2203.250,42.683,0.0000,0,0,0,100,0),
(81872560,31,909.104,2177.760,58.492,0.0000,0,0,0,100,0),
(81872560,32,893.651,2157.610,67.688,0.0000,0,0,0,100,0),
(81872560,33,884.040,2142.750,72.675,0.0000,0,0,0,100,0),
(81872560,34,867.930,2123.460,80.130,0.0000,0,0,0,100,0),
(81872560,35,849.708,2092.740,88.838,0.0000,0,0,0,100,0),
(81872560,36,832.000,2069.330,95.380,0.0000,0,0,0,100,0),
(81872560,37,826.679,2050.500,96.050,0.0000,0,0,0,100,0),
(81872560,38,815.385,2027.190,97.791,0.0000,0,0,0,100,0),
(81872560,39,795.837,2006.920,97.697,0.0000,0,0,0,100,0),
(81872560,40,789.800,1986.390,98.881,0.0000,0,0,0,100,0),
(81872560,41,785.995,1959.310,101.373,0.0000,0,0,0,100,0),
(81872560,42,776.302,1941.170,103.141,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187266, The Lost Isles: walks back the way it came instead of cutting 425 yd straight back; pauses 3 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81872660;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81872660,1,779.820,1941.410,103.085,4.3989,3000,0,0,100,0),
(81872660,2,780.128,1942.360,103.085,0.0000,0,0,0,100,0),
(81872660,3,785.311,1957.120,101.560,0.0000,0,0,0,100,0),
(81872660,4,789.714,1972.370,100.701,0.0000,0,0,0,100,0),
(81872660,5,793.330,1998.170,98.028,0.0000,0,0,0,100,0),
(81872660,6,805.050,2017.590,97.760,0.0000,0,0,0,100,0),
(81872660,7,824.760,2045.440,96.063,0.0000,0,0,0,100,0),
(81872660,8,846.233,2071.370,92.866,0.0000,0,0,0,100,0),
(81872660,9,848.752,2089.660,89.709,0.0000,0,0,0,100,0),
(81872660,10,857.066,2108.430,85.074,0.0000,0,0,0,100,0),
(81872660,11,867.792,2125.250,79.726,0.0000,0,0,0,100,0),
(81872660,12,891.200,2150.610,69.855,0.0000,0,0,0,100,0),
(81872660,13,905.264,2170.810,61.805,0.0000,0,0,0,100,0),
(81872660,14,911.710,2195.940,47.267,0.0000,0,0,0,100,0),
(81872660,15,913.855,2214.455,36.699,0.0000,0,0,0,100,0),
(81872660,16,916.000,2232.970,26.130,0.0000,0,0,0,100,0),
(81872660,17,915.997,2232.970,25.418,0.0000,0,0,0,100,0),
(81872660,18,910.615,2252.920,18.568,0.0000,0,0,0,100,0),
(81872660,19,915.945,2272.460,14.651,0.0000,0,0,0,100,0),
(81872660,20,914.003,2291.480,11.663,0.0000,0,0,0,100,0),
(81872660,21,908.083,2307.140,8.732,0.0000,0,0,0,100,0),
(81872660,22,898.203,2312.230,7.692,0.0000,0,0,0,100,0),
(81872660,23,890.724,2324.530,6.947,0.0000,0,0,0,100,0),
(81872660,24,893.497,2333.500,6.240,0.0000,0,0,0,100,0),
(81872660,25,900.036,2337.320,5.135,0.0000,0,0,0,100,0),
(81872660,26,900.036,2337.320,5.135,0.0000,3000,0,0,100,0),
(81872660,27,900.036,2337.320,5.135,0.0000,0,0,0,100,0),
(81872660,28,893.497,2333.500,6.240,0.0000,0,0,0,100,0),
(81872660,29,890.724,2324.530,6.947,0.0000,0,0,0,100,0),
(81872660,30,898.203,2312.230,7.692,0.0000,0,0,0,100,0),
(81872660,31,908.083,2307.140,8.732,0.0000,0,0,0,100,0),
(81872660,32,914.003,2291.480,11.663,0.0000,0,0,0,100,0),
(81872660,33,915.945,2272.460,14.651,0.0000,0,0,0,100,0),
(81872660,34,910.615,2252.920,18.568,0.0000,0,0,0,100,0),
(81872660,35,915.997,2232.970,25.418,0.0000,0,0,0,100,0),
(81872660,36,916.000,2232.970,26.130,0.0000,0,0,0,100,0),
(81872660,37,913.855,2214.455,36.699,0.0000,0,0,0,100,0),
(81872660,38,911.710,2195.940,47.267,0.0000,0,0,0,100,0),
(81872660,39,905.264,2170.810,61.805,0.0000,0,0,0,100,0),
(81872660,40,891.200,2150.610,69.855,0.0000,0,0,0,100,0),
(81872660,41,867.792,2125.250,79.726,0.0000,0,0,0,100,0),
(81872660,42,857.066,2108.430,85.074,0.0000,0,0,0,100,0),
(81872660,43,848.752,2089.660,89.709,0.0000,0,0,0,100,0),
(81872660,44,846.233,2071.370,92.866,0.0000,0,0,0,100,0),
(81872660,45,824.760,2045.440,96.063,0.0000,0,0,0,100,0),
(81872660,46,805.050,2017.590,97.760,0.0000,0,0,0,100,0),
(81872660,47,793.330,1998.170,98.028,0.0000,0,0,0,100,0),
(81872660,48,789.714,1972.370,100.701,0.0000,0,0,0,100,0),
(81872660,49,785.311,1957.120,101.560,0.0000,0,0,0,100,0),
(81872660,50,780.128,1942.360,103.085,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187281, The Lost Isles: walks back the way it came instead of cutting 437 yd straight back; pauses 3 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81872810;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81872810,1,778.642,1937.460,103.809,4.5729,3000,0,0,100,0),
(81872810,2,778.781,1938.450,103.809,0.0000,0,0,0,100,0),
(81872810,3,782.240,1950.260,102.283,0.0000,0,0,0,100,0),
(81872810,4,788.229,1966.510,101.004,0.0000,0,0,0,100,0),
(81872810,5,790.722,1989.610,98.534,0.0000,0,0,0,100,0),
(81872810,6,795.708,2008.140,97.632,0.0000,0,0,0,100,0),
(81872810,7,809.111,2023.790,97.100,0.0000,0,0,0,100,0),
(81872810,8,823.790,2049.030,96.072,0.0000,0,0,0,100,0),
(81872810,9,843.311,2065.780,93.698,0.0000,0,0,0,100,0),
(81872810,10,845.613,2085.860,90.749,0.0000,0,0,0,100,0),
(81872810,11,857.767,2111.640,84.333,0.0000,0,0,0,100,0),
(81872810,12,866.863,2121.610,80.702,0.0000,0,0,0,100,0),
(81872810,13,881.760,2143.000,72.850,0.0000,0,0,0,100,0),
(81872810,14,900.012,2156.140,67.888,0.0000,0,0,0,100,0),
(81872810,15,907.785,2168.710,62.658,0.0000,0,0,0,100,0),
(81872810,16,910.665,2186.420,53.432,0.0000,0,0,0,100,0),
(81872810,17,908.601,2209.070,39.391,0.0000,0,0,0,100,0),
(81872810,18,915.698,2234.260,24.857,0.0000,0,0,0,100,0),
(81872810,19,916.043,2254.040,18.338,0.0000,0,0,0,100,0),
(81872810,20,920.649,2269.770,15.387,0.0000,0,0,0,100,0),
(81872810,21,916.753,2286.740,12.590,0.0000,0,0,0,100,0),
(81872810,22,918.205,2304.970,9.404,0.0000,0,0,0,100,0),
(81872810,23,924.156,2322.800,6.067,0.0000,0,0,0,100,0),
(81872810,24,930.672,2327.900,5.023,0.0000,0,0,0,100,0),
(81872810,25,931.943,2334.390,5.022,0.0000,0,0,0,100,0),
(81872810,26,931.943,2334.390,5.022,0.0000,3000,0,0,100,0),
(81872810,27,931.943,2334.390,5.022,0.0000,0,0,0,100,0),
(81872810,28,930.672,2327.900,5.023,0.0000,0,0,0,100,0),
(81872810,29,924.156,2322.800,6.067,0.0000,0,0,0,100,0),
(81872810,30,918.205,2304.970,9.404,0.0000,0,0,0,100,0),
(81872810,31,916.753,2286.740,12.590,0.0000,0,0,0,100,0),
(81872810,32,920.649,2269.770,15.387,0.0000,0,0,0,100,0),
(81872810,33,916.043,2254.040,18.338,0.0000,0,0,0,100,0),
(81872810,34,915.698,2234.260,24.857,0.0000,0,0,0,100,0),
(81872810,35,908.601,2209.070,39.391,0.0000,0,0,0,100,0),
(81872810,36,910.665,2186.420,53.432,0.0000,0,0,0,100,0),
(81872810,37,907.785,2168.710,62.658,0.0000,0,0,0,100,0),
(81872810,38,900.012,2156.140,67.888,0.0000,0,0,0,100,0),
(81872810,39,881.760,2143.000,72.850,0.0000,0,0,0,100,0),
(81872810,40,866.863,2121.610,80.702,0.0000,0,0,0,100,0),
(81872810,41,857.767,2111.640,84.333,0.0000,0,0,0,100,0),
(81872810,42,845.613,2085.860,90.749,0.0000,0,0,0,100,0),
(81872810,43,843.311,2065.780,93.698,0.0000,0,0,0,100,0),
(81872810,44,823.790,2049.030,96.072,0.0000,0,0,0,100,0),
(81872810,45,809.111,2023.790,97.100,0.0000,0,0,0,100,0),
(81872810,46,795.708,2008.140,97.632,0.0000,0,0,0,100,0),
(81872810,47,790.722,1989.610,98.534,0.0000,0,0,0,100,0),
(81872810,48,788.229,1966.510,101.004,0.0000,0,0,0,100,0),
(81872810,49,782.240,1950.260,102.283,0.0000,0,0,0,100,0),
(81872810,50,778.781,1938.450,103.809,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187310, The Lost Isles: walks back the way it came instead of cutting 415 yd straight back; pauses 3 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873100,1,784.118,1962.450,101.248,4.3253,6000,0,0,100,0),
(81873100,2,784.493,1963.370,101.248,0.0000,0,0,0,100,0),
(81873100,3,788.443,1980.650,99.575,0.0000,0,0,0,100,0),
(81873100,4,791.205,1997.970,97.962,0.0000,0,0,0,100,0),
(81873100,5,798.014,2008.690,97.719,0.0000,0,0,0,100,0),
(81873100,6,808.104,2022.670,97.135,0.0000,0,0,0,100,0),
(81873100,7,823.252,2045.630,96.076,0.0000,0,0,0,100,0),
(81873100,8,840.465,2062.380,94.224,0.0000,0,0,0,100,0),
(81873100,9,848.038,2084.900,90.691,0.0000,0,0,0,100,0),
(81873100,10,855.630,2106.980,85.609,0.0000,0,0,0,100,0),
(81873100,11,866.703,2122.570,80.482,0.0000,0,0,0,100,0),
(81873100,12,869.517,2140.780,74.642,0.0000,0,0,0,100,0),
(81873100,13,881.253,2145.060,72.535,0.0000,0,0,0,100,0),
(81873100,14,897.425,2155.310,68.062,0.0000,0,0,0,100,0),
(81873100,15,907.799,2173.470,60.557,0.0000,0,0,0,100,0),
(81873100,16,909.351,2204.540,42.083,0.0000,0,0,0,100,0),
(81873100,17,914.788,2228.840,27.509,0.0000,0,0,0,100,0),
(81873100,18,918.339,2249.680,19.696,0.0000,0,0,0,100,0),
(81873100,19,917.328,2278.010,13.856,0.0000,0,0,0,100,0),
(81873100,20,916.351,2301.460,9.978,0.0000,0,0,0,100,0),
(81873100,21,918.615,2312.430,8.082,0.0000,0,0,0,100,0),
(81873100,22,929.320,2324.840,5.216,0.0000,0,0,0,100,0),
(81873100,23,928.804,2339.180,5.022,0.0000,0,0,0,100,0),
(81873100,24,928.804,2339.180,5.022,0.0000,3000,0,0,100,0),
(81873100,25,928.804,2339.180,5.022,0.0000,0,0,0,100,0),
(81873100,26,929.320,2324.840,5.216,0.0000,0,0,0,100,0),
(81873100,27,918.615,2312.430,8.082,0.0000,0,0,0,100,0),
(81873100,28,916.351,2301.460,9.978,0.0000,0,0,0,100,0),
(81873100,29,917.328,2278.010,13.856,0.0000,0,0,0,100,0),
(81873100,30,918.339,2249.680,19.696,0.0000,0,0,0,100,0),
(81873100,31,914.788,2228.840,27.509,0.0000,0,0,0,100,0),
(81873100,32,909.351,2204.540,42.083,0.0000,0,0,0,100,0),
(81873100,33,907.799,2173.470,60.557,0.0000,0,0,0,100,0),
(81873100,34,897.425,2155.310,68.062,0.0000,0,0,0,100,0),
(81873100,35,881.253,2145.060,72.535,0.0000,0,0,0,100,0),
(81873100,36,869.517,2140.780,74.642,0.0000,0,0,0,100,0),
(81873100,37,866.703,2122.570,80.482,0.0000,0,0,0,100,0),
(81873100,38,855.630,2106.980,85.609,0.0000,0,0,0,100,0),
(81873100,39,848.038,2084.900,90.691,0.0000,0,0,0,100,0),
(81873100,40,840.465,2062.380,94.224,0.0000,0,0,0,100,0),
(81873100,41,823.252,2045.630,96.076,0.0000,0,0,0,100,0),
(81873100,42,808.104,2022.670,97.135,0.0000,0,0,0,100,0),
(81873100,43,798.014,2008.690,97.719,0.0000,0,0,0,100,0),
(81873100,44,791.205,1997.970,97.962,0.0000,0,0,0,100,0),
(81873100,45,788.443,1980.650,99.575,0.0000,0,0,0,100,0),
(81873100,46,784.493,1963.370,101.248,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187327, The Lost Isles: walks back the way it came instead of cutting 401 yd straight back; pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873270;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873270,1,791.019,1982.570,99.267,4.6425,3000,0,0,100,0),
(81873270,2,791.089,1983.570,99.267,0.0000,0,0,0,100,0),
(81873270,3,792.609,1997.950,97.993,0.0000,0,0,0,100,0),
(81873270,4,802.486,2014.370,97.564,0.0000,0,0,0,100,0),
(81873270,5,817.557,2037.070,96.783,0.0000,0,0,0,100,0),
(81873270,6,836.972,2058.620,94.907,0.0000,0,0,0,100,0),
(81873270,7,846.913,2086.660,90.554,0.0000,0,0,0,100,0),
(81873270,8,857.955,2109.780,84.651,0.0000,0,0,0,100,0),
(81873270,9,869.535,2133.920,76.732,0.0000,0,0,0,100,0),
(81873270,10,889.559,2149.280,70.494,0.0000,0,0,0,100,0),
(81873270,11,905.639,2170.130,62.074,0.0000,0,0,0,100,0),
(81873270,12,908.087,2194.250,48.604,0.0000,0,0,0,100,0),
(81873270,13,911.339,2211.580,38.367,0.0000,0,0,0,100,0),
(81873270,14,914.590,2228.910,28.130,0.0000,0,0,0,100,0),
(81873270,15,914.585,2228.910,27.497,0.0000,0,0,0,100,0),
(81873270,16,911.736,2254.470,18.199,0.0000,0,0,0,100,0),
(81873270,17,916.943,2280.810,13.563,0.0000,0,0,0,100,0),
(81873270,18,911.731,2298.310,10.795,0.0000,0,0,0,100,0),
(81873270,19,914.887,2310.200,8.452,0.0000,0,0,0,100,0),
(81873270,20,914.281,2325.780,5.104,0.0000,0,0,0,100,0),
(81873270,21,913.477,2339.970,5.072,0.0000,0,0,0,100,0),
(81873270,22,913.439,2352.970,5.507,0.0000,0,0,0,100,0),
(81873270,23,913.439,2352.970,5.507,0.0000,6000,0,0,100,0),
(81873270,24,913.439,2352.970,5.507,0.0000,0,0,0,100,0),
(81873270,25,913.477,2339.970,5.072,0.0000,0,0,0,100,0),
(81873270,26,914.281,2325.780,5.104,0.0000,0,0,0,100,0),
(81873270,27,914.887,2310.200,8.452,0.0000,0,0,0,100,0),
(81873270,28,911.731,2298.310,10.795,0.0000,0,0,0,100,0),
(81873270,29,916.943,2280.810,13.563,0.0000,0,0,0,100,0),
(81873270,30,911.736,2254.470,18.199,0.0000,0,0,0,100,0),
(81873270,31,914.585,2228.910,27.497,0.0000,0,0,0,100,0),
(81873270,32,914.590,2228.910,28.130,0.0000,0,0,0,100,0),
(81873270,33,911.339,2211.580,38.367,0.0000,0,0,0,100,0),
(81873270,34,908.087,2194.250,48.604,0.0000,0,0,0,100,0),
(81873270,35,905.639,2170.130,62.074,0.0000,0,0,0,100,0),
(81873270,36,889.559,2149.280,70.494,0.0000,0,0,0,100,0),
(81873270,37,869.535,2133.920,76.732,0.0000,0,0,0,100,0),
(81873270,38,857.955,2109.780,84.651,0.0000,0,0,0,100,0),
(81873270,39,846.913,2086.660,90.554,0.0000,0,0,0,100,0),
(81873270,40,836.972,2058.620,94.907,0.0000,0,0,0,100,0),
(81873270,41,817.557,2037.070,96.783,0.0000,0,0,0,100,0),
(81873270,42,802.486,2014.370,97.564,0.0000,0,0,0,100,0),
(81873270,43,792.609,1997.950,97.993,0.0000,0,0,0,100,0),
(81873270,44,791.089,1983.570,99.267,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187328, The Lost Isles: walks back the way it came instead of cutting 385 yd straight back; pauses 4 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873280;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873280,1,788.494,1993.200,98.222,4.4171,6000,0,0,100,0),
(81873280,2,788.786,1994.160,98.222,0.0000,0,0,0,100,0),
(81873280,3,792.260,2004.180,97.704,0.0000,0,0,0,100,0),
(81873280,4,804.616,2017.630,97.730,0.0000,0,0,0,100,0),
(81873280,5,817.993,2040.050,96.474,0.0000,0,0,0,100,0),
(81873280,6,836.161,2058.720,94.933,0.0000,0,0,0,100,0),
(81873280,7,847.283,2076.650,91.809,0.0000,0,0,0,100,0),
(81873280,8,850.043,2096.350,88.334,0.0000,0,0,0,100,0),
(81873280,9,860.837,2114.540,83.214,0.0000,0,0,0,100,0),
(81873280,10,868.675,2134.730,76.511,0.0000,0,0,0,100,0),
(81873280,11,888.818,2150.950,70.254,0.0000,0,0,0,100,0),
(81873280,12,903.033,2164.580,64.645,0.0000,0,0,0,100,0),
(81873280,13,906.802,2180.560,57.055,0.0000,0,0,0,100,0),
(81873280,14,910.335,2214.360,35.993,0.0000,0,0,0,100,0),
(81873280,15,915.596,2233.290,25.295,0.0000,0,0,0,100,0),
(81873280,16,911.924,2252.970,18.571,0.0000,0,0,0,100,0),
(81873280,17,916.615,2269.110,15.466,0.0000,0,0,0,100,0),
(81873280,18,912.792,2287.850,12.358,0.0000,0,0,0,100,0),
(81873280,19,916.540,2301.420,9.981,0.0000,0,0,0,100,0),
(81873280,20,914.542,2310.950,8.314,0.0000,0,0,0,100,0),
(81873280,21,914.788,2325.590,5.087,0.0000,0,0,0,100,0),
(81873280,22,927.851,2339.480,5.022,0.0000,0,0,0,100,0),
(81873280,23,927.851,2339.480,5.022,0.0000,4000,0,0,100,0),
(81873280,24,927.851,2339.480,5.022,0.0000,0,0,0,100,0),
(81873280,25,914.788,2325.590,5.087,0.0000,0,0,0,100,0),
(81873280,26,914.542,2310.950,8.314,0.0000,0,0,0,100,0),
(81873280,27,916.540,2301.420,9.981,0.0000,0,0,0,100,0),
(81873280,28,912.792,2287.850,12.358,0.0000,0,0,0,100,0),
(81873280,29,916.615,2269.110,15.466,0.0000,0,0,0,100,0),
(81873280,30,911.924,2252.970,18.571,0.0000,0,0,0,100,0),
(81873280,31,915.596,2233.290,25.295,0.0000,0,0,0,100,0),
(81873280,32,910.335,2214.360,35.993,0.0000,0,0,0,100,0),
(81873280,33,906.802,2180.560,57.055,0.0000,0,0,0,100,0),
(81873280,34,903.033,2164.580,64.645,0.0000,0,0,0,100,0),
(81873280,35,888.818,2150.950,70.254,0.0000,0,0,0,100,0),
(81873280,36,868.675,2134.730,76.511,0.0000,0,0,0,100,0),
(81873280,37,860.837,2114.540,83.214,0.0000,0,0,0,100,0),
(81873280,38,850.043,2096.350,88.334,0.0000,0,0,0,100,0),
(81873280,39,847.283,2076.650,91.809,0.0000,0,0,0,100,0),
(81873280,40,836.161,2058.720,94.933,0.0000,0,0,0,100,0),
(81873280,41,817.993,2040.050,96.474,0.0000,0,0,0,100,0),
(81873280,42,804.616,2017.630,97.730,0.0000,0,0,0,100,0),
(81873280,43,792.260,2004.180,97.704,0.0000,0,0,0,100,0),
(81873280,44,788.786,1994.160,98.222,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187329, The Lost Isles: walks back the way it came instead of cutting 405 yd straight back; pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873290;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873290,1,788.281,1974.200,100.501,4.5898,5000,0,0,100,0),
(81873290,2,788.403,1975.190,100.501,0.0000,0,0,0,100,0),
(81873290,3,789.733,1990.040,98.496,0.0000,0,0,0,100,0),
(81873290,4,795.144,2006.610,97.680,0.0000,0,0,0,100,0),
(81873290,5,806.064,2018.850,97.706,0.0000,0,0,0,100,0),
(81873290,6,817.438,2035.400,97.087,0.0000,0,0,0,100,0),
(81873290,7,825.134,2050.000,96.023,0.0000,0,0,0,100,0),
(81873290,8,844.311,2068.190,93.394,0.0000,0,0,0,100,0),
(81873290,9,847.868,2090.850,89.609,0.0000,0,0,0,100,0),
(81873290,10,857.771,2106.710,85.293,0.0000,0,0,0,100,0),
(81873290,11,868.266,2124.420,79.895,0.0000,0,0,0,100,0),
(81873290,12,885.061,2144.030,72.322,0.0000,0,0,0,100,0),
(81873290,13,899.632,2158.160,67.045,0.0000,0,0,0,100,0),
(81873290,14,907.490,2171.790,61.323,0.0000,0,0,0,100,0),
(81873290,15,911.257,2200.140,44.660,0.0000,0,0,0,100,0),
(81873290,16,913.924,2233.150,25.488,0.0000,0,0,0,100,0),
(81873290,17,916.948,2251.890,18.920,0.0000,0,0,0,100,0),
(81873290,18,913.847,2270.720,14.857,0.0000,0,0,0,100,0),
(81873290,19,916.260,2290.410,11.812,0.0000,0,0,0,100,0),
(81873290,20,911.759,2297.230,10.995,0.0000,0,0,0,100,0),
(81873290,21,916.635,2307.940,8.900,0.0000,0,0,0,100,0),
(81873290,22,922.769,2319.680,6.677,0.0000,0,0,0,100,0),
(81873290,23,929.057,2328.200,5.058,0.0000,0,0,0,100,0),
(81873290,24,916.654,2346.240,5.074,0.0000,0,0,0,100,0),
(81873290,25,916.654,2346.240,5.074,0.0000,7000,0,0,100,0),
(81873290,26,916.654,2346.240,5.074,0.0000,0,0,0,100,0),
(81873290,27,929.057,2328.200,5.058,0.0000,0,0,0,100,0),
(81873290,28,922.769,2319.680,6.677,0.0000,0,0,0,100,0),
(81873290,29,916.635,2307.940,8.900,0.0000,0,0,0,100,0),
(81873290,30,911.759,2297.230,10.995,0.0000,0,0,0,100,0),
(81873290,31,916.260,2290.410,11.812,0.0000,0,0,0,100,0),
(81873290,32,913.847,2270.720,14.857,0.0000,0,0,0,100,0),
(81873290,33,916.948,2251.890,18.920,0.0000,0,0,0,100,0),
(81873290,34,913.924,2233.150,25.488,0.0000,0,0,0,100,0),
(81873290,35,911.257,2200.140,44.660,0.0000,0,0,0,100,0),
(81873290,36,907.490,2171.790,61.323,0.0000,0,0,0,100,0),
(81873290,37,899.632,2158.160,67.045,0.0000,0,0,0,100,0),
(81873290,38,885.061,2144.030,72.322,0.0000,0,0,0,100,0),
(81873290,39,868.266,2124.420,79.895,0.0000,0,0,0,100,0),
(81873290,40,857.771,2106.710,85.293,0.0000,0,0,0,100,0),
(81873290,41,847.868,2090.850,89.609,0.0000,0,0,0,100,0),
(81873290,42,844.311,2068.190,93.394,0.0000,0,0,0,100,0),
(81873290,43,825.134,2050.000,96.023,0.0000,0,0,0,100,0),
(81873290,44,817.438,2035.400,97.087,0.0000,0,0,0,100,0),
(81873290,45,806.064,2018.850,97.706,0.0000,0,0,0,100,0),
(81873290,46,795.144,2006.610,97.680,0.0000,0,0,0,100,0),
(81873290,47,789.733,1990.040,98.496,0.0000,0,0,0,100,0),
(81873290,48,788.403,1975.190,100.501,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187330, The Lost Isles: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=81873300;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873300,1,904.633,2175.570,59.282,0.0000,0,0,0,100,0),
(81873300,2,904.858,2176.550,59.282,0.0000,0,0,0,100,0),
(81873300,3,905.285,2178.500,58.134,0.0000,0,0,0,100,0),
(81873300,4,905.713,2180.460,57.134,0.0000,0,0,0,100,0),
(81873300,5,906.354,2183.390,55.259,0.0000,0,0,0,100,0),
(81873300,6,906.782,2185.340,54.634,0.0000,0,0,0,100,0),
(81873300,7,906.967,2186.180,54.009,0.0000,0,0,0,100,0),
(81873300,8,907.160,2187.160,53.384,0.0000,0,0,0,100,0),
(81873300,9,907.354,2188.140,52.634,0.0000,0,0,0,100,0),
(81873300,10,907.547,2189.130,52.009,0.0000,0,0,0,100,0),
(81873300,11,907.740,2190.110,51.259,0.0000,0,0,0,100,0),
(81873300,12,907.934,2191.090,50.634,0.0000,0,0,0,100,0),
(81873300,13,908.127,2192.070,50.009,0.0000,0,0,0,100,0),
(81873300,14,908.320,2193.050,49.384,0.0000,0,0,0,100,0),
(81873300,15,908.514,2194.030,48.634,0.0000,0,0,0,100,0),
(81873300,16,908.707,2195.010,47.884,0.0000,0,0,0,100,0),
(81873300,17,908.900,2196.000,47.259,0.0000,0,0,0,100,0),
(81873300,18,909.094,2196.980,46.634,0.0000,0,0,0,100,0),
(81873300,19,909.287,2197.960,46.009,0.0000,0,0,0,100,0),
(81873300,20,909.674,2199.920,45.259,0.0000,0,0,0,100,0),
(81873300,21,909.867,2200.900,44.550,0.0000,0,0,0,100,0),
(81873300,22,910.060,2201.880,43.925,0.0000,0,0,0,100,0),
(81873300,23,910.254,2202.860,43.300,0.0000,0,0,0,100,0),
(81873300,24,910.447,2203.850,42.550,0.0000,0,0,0,100,0),
(81873300,25,910.641,2204.830,41.925,0.0000,0,0,0,100,0),
(81873300,26,910.834,2205.810,41.175,0.0000,0,0,0,100,0),
(81873300,27,911.027,2206.790,40.550,0.0000,0,0,0,100,0),
(81873300,28,911.221,2207.770,39.925,0.0000,0,0,0,100,0),
(81873300,29,911.414,2208.750,39.300,0.0000,0,0,0,100,0),
(81873300,30,911.607,2209.740,38.550,0.0000,0,0,0,100,0),
(81873300,31,911.801,2210.720,37.925,0.0000,0,0,0,100,0),
(81873300,32,911.994,2211.700,37.175,0.0000,0,0,0,100,0),
(81873300,33,912.188,2212.680,36.550,0.0000,0,0,0,100,0),
(81873300,34,912.574,2214.640,35.175,0.0000,0,0,0,100,0),
(81873300,35,913.154,2217.590,34.050,0.0000,0,0,0,100,0),
(81873300,36,913.348,2218.570,33.425,0.0000,0,0,0,100,0),
(81873300,37,913.541,2219.550,32.800,0.0000,0,0,0,100,0),
(81873300,38,913.734,2220.530,32.175,0.0000,0,0,0,100,0),
(81873300,39,913.928,2221.510,31.550,0.0000,0,0,0,100,0),
(81873300,40,914.241,2223.100,30.425,0.0000,0,0,0,100,0),
(81873300,41,914.241,2223.100,30.425,0.0000,0,0,0,100,0),
(81873300,42,909.436,2199.335,45.332,0.0000,0,0,0,100,0),
(81873300,43,904.630,2175.570,60.240,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187333, The Lost Isles: walks back the way it came instead of cutting 414 yd straight back; pauses 5 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873330;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873330,1,780.308,1948.380,102.450,4.3818,3000,0,0,100,0),
(81873330,2,780.634,1949.330,102.450,0.0000,0,0,0,100,0),
(81873330,3,790.696,1969.040,100.866,0.0000,0,0,0,100,0),
(81873330,4,790.531,1992.900,98.231,0.0000,0,0,0,100,0),
(81873330,5,802.781,2014.580,97.603,0.0000,0,0,0,100,0),
(81873330,6,822.599,2045.600,96.094,0.0000,0,0,0,100,0),
(81873330,7,844.243,2068.010,93.420,0.0000,0,0,0,100,0),
(81873330,8,851.533,2095.690,88.257,0.0000,0,0,0,100,0),
(81873330,9,866.279,2121.390,80.828,0.0000,0,0,0,100,0),
(81873330,10,868.977,2137.940,75.407,0.0000,0,0,0,100,0),
(81873330,11,884.856,2147.110,71.698,0.0000,0,0,0,100,0),
(81873330,12,901.396,2162.400,65.749,0.0000,0,0,0,100,0),
(81873330,13,908.094,2180.070,57.258,0.0000,0,0,0,100,0),
(81873330,14,907.286,2202.450,43.592,0.0000,0,0,0,100,0),
(81873330,15,916.278,2227.620,27.986,0.0000,0,0,0,100,0),
(81873330,16,911.320,2247.060,20.186,0.0000,0,0,0,100,0),
(81873330,17,918.839,2273.000,14.701,0.0000,0,0,0,100,0),
(81873330,18,912.774,2285.160,12.827,0.0000,0,0,0,100,0),
(81873330,19,920.109,2298.900,10.391,0.0000,0,0,0,100,0),
(81873330,20,905.139,2310.080,8.280,0.0000,0,0,0,100,0),
(81873330,21,893.906,2315.610,7.613,0.0000,0,0,0,100,0),
(81873330,22,888.714,2325.790,7.254,0.0000,0,0,0,100,0),
(81873330,23,896.552,2333.220,5.750,0.0000,0,0,0,100,0),
(81873330,24,905.002,2332.980,5.043,0.0000,0,0,0,100,0),
(81873330,25,906.738,2330.610,5.056,0.0000,0,0,0,100,0),
(81873330,26,906.738,2330.610,5.056,0.0000,5000,0,0,100,0),
(81873330,27,906.738,2330.610,5.056,0.0000,0,0,0,100,0),
(81873330,28,905.002,2332.980,5.043,0.0000,0,0,0,100,0),
(81873330,29,896.552,2333.220,5.750,0.0000,0,0,0,100,0),
(81873330,30,888.714,2325.790,7.254,0.0000,0,0,0,100,0),
(81873330,31,893.906,2315.610,7.613,0.0000,0,0,0,100,0),
(81873330,32,905.139,2310.080,8.280,0.0000,0,0,0,100,0),
(81873330,33,920.109,2298.900,10.391,0.0000,0,0,0,100,0),
(81873330,34,912.774,2285.160,12.827,0.0000,0,0,0,100,0),
(81873330,35,918.839,2273.000,14.701,0.0000,0,0,0,100,0),
(81873330,36,911.320,2247.060,20.186,0.0000,0,0,0,100,0),
(81873330,37,916.278,2227.620,27.986,0.0000,0,0,0,100,0),
(81873330,38,907.286,2202.450,43.592,0.0000,0,0,0,100,0),
(81873330,39,908.094,2180.070,57.258,0.0000,0,0,0,100,0),
(81873330,40,901.396,2162.400,65.749,0.0000,0,0,0,100,0),
(81873330,41,884.856,2147.110,71.698,0.0000,0,0,0,100,0),
(81873330,42,868.977,2137.940,75.407,0.0000,0,0,0,100,0),
(81873330,43,866.279,2121.390,80.828,0.0000,0,0,0,100,0),
(81873330,44,851.533,2095.690,88.257,0.0000,0,0,0,100,0),
(81873330,45,844.243,2068.010,93.420,0.0000,0,0,0,100,0),
(81873330,46,822.599,2045.600,96.094,0.0000,0,0,0,100,0),
(81873330,47,802.781,2014.580,97.603,0.0000,0,0,0,100,0),
(81873330,48,790.531,1992.900,98.231,0.0000,0,0,0,100,0),
(81873330,49,790.696,1969.040,100.866,0.0000,0,0,0,100,0),
(81873330,50,780.634,1949.330,102.450,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187337, The Lost Isles: walks back the way it came instead of cutting 448 yd straight back; pauses 7 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873370;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873370,1,775.015,1927.120,105.094,4.4845,4000,0,0,100,0),
(81873370,2,775.240,1928.090,105.094,0.0000,0,0,0,100,0),
(81873370,3,783.884,1950.790,102.230,0.0000,0,0,0,100,0),
(81873370,4,789.434,1971.230,100.879,0.0000,0,0,0,100,0),
(81873370,5,791.446,1994.310,98.108,0.0000,0,0,0,100,0),
(81873370,6,806.332,2018.960,97.690,0.0000,0,0,0,100,0),
(81873370,7,826.507,2050.030,96.052,0.0000,0,0,0,100,0),
(81873370,8,844.637,2068.370,93.342,0.0000,0,0,0,100,0),
(81873370,9,851.543,2095.740,88.248,0.0000,0,0,0,100,0),
(81873370,10,868.026,2124.540,79.885,0.0000,0,0,0,100,0),
(81873370,11,888.366,2147.780,71.071,0.0000,0,0,0,100,0),
(81873370,12,904.101,2168.120,62.955,0.0000,0,0,0,100,0),
(81873370,13,908.870,2188.120,52.429,0.0000,0,0,0,100,0),
(81873370,14,910.721,2216.010,34.979,0.0000,0,0,0,100,0),
(81873370,15,915.776,2236.310,23.960,0.0000,0,0,0,100,0),
(81873370,16,911.498,2255.890,17.887,0.0000,0,0,0,100,0),
(81873370,17,918.279,2275.860,14.106,0.0000,0,0,0,100,0),
(81873370,18,918.055,2300.810,10.086,0.0000,0,0,0,100,0),
(81873370,19,926.226,2314.760,7.695,0.0000,0,0,0,100,0),
(81873370,20,935.481,2326.910,5.022,0.0000,0,0,0,100,0),
(81873370,21,926.993,2338.960,5.022,0.0000,0,0,0,100,0),
(81873370,22,918.189,2340.400,5.056,0.0000,0,0,0,100,0),
(81873370,23,908.675,2343.260,5.216,0.0000,0,0,0,100,0),
(81873370,24,908.675,2343.260,5.216,0.0000,7000,0,0,100,0),
(81873370,25,908.675,2343.260,5.216,0.0000,0,0,0,100,0),
(81873370,26,918.189,2340.400,5.056,0.0000,0,0,0,100,0),
(81873370,27,926.993,2338.960,5.022,0.0000,0,0,0,100,0),
(81873370,28,935.481,2326.910,5.022,0.0000,0,0,0,100,0),
(81873370,29,926.226,2314.760,7.695,0.0000,0,0,0,100,0),
(81873370,30,918.055,2300.810,10.086,0.0000,0,0,0,100,0),
(81873370,31,918.279,2275.860,14.106,0.0000,0,0,0,100,0),
(81873370,32,911.498,2255.890,17.887,0.0000,0,0,0,100,0),
(81873370,33,915.776,2236.310,23.960,0.0000,0,0,0,100,0),
(81873370,34,910.721,2216.010,34.979,0.0000,0,0,0,100,0),
(81873370,35,908.870,2188.120,52.429,0.0000,0,0,0,100,0),
(81873370,36,904.101,2168.120,62.955,0.0000,0,0,0,100,0),
(81873370,37,888.366,2147.780,71.071,0.0000,0,0,0,100,0),
(81873370,38,868.026,2124.540,79.885,0.0000,0,0,0,100,0),
(81873370,39,851.543,2095.740,88.248,0.0000,0,0,0,100,0),
(81873370,40,844.637,2068.370,93.342,0.0000,0,0,0,100,0),
(81873370,41,826.507,2050.030,96.052,0.0000,0,0,0,100,0),
(81873370,42,806.332,2018.960,97.690,0.0000,0,0,0,100,0),
(81873370,43,791.446,1994.310,98.108,0.0000,0,0,0,100,0),
(81873370,44,789.434,1971.230,100.879,0.0000,0,0,0,100,0),
(81873370,45,783.884,1950.790,102.230,0.0000,0,0,0,100,0),
(81873370,46,775.240,1928.090,105.094,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187340, The Lost Isles: walks back the way it came instead of cutting 400 yd straight back; pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873400;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873400,1,789.986,1963.230,101.192,4.6425,8000,0,0,100,0),
(81873400,2,790.056,1964.230,101.192,0.0000,0,0,0,100,0),
(81873400,3,794.010,1983.720,99.499,0.0000,0,0,0,100,0),
(81873400,4,798.623,2000.740,98.583,0.0000,0,0,0,100,0),
(81873400,5,805.441,2013.780,98.031,0.0000,0,0,0,100,0),
(81873400,6,813.319,2034.150,97.306,0.0000,0,0,0,100,0),
(81873400,7,827.366,2053.350,96.007,0.0000,0,0,0,100,0),
(81873400,8,845.219,2074.870,92.440,0.0000,0,0,0,100,0),
(81873400,9,848.859,2085.370,90.572,0.0000,0,0,0,100,0),
(81873400,10,858.766,2104.130,85.748,0.0000,0,0,0,100,0),
(81873400,11,872.415,2120.510,81.173,0.0000,0,0,0,100,0),
(81873400,12,883.587,2139.000,73.699,0.0000,0,0,0,100,0),
(81873400,13,897.679,2154.720,68.314,0.0000,0,0,0,100,0),
(81873400,14,903.104,2171.570,61.633,0.0000,0,0,0,100,0),
(81873400,15,910.405,2194.330,48.364,0.0000,0,0,0,100,0),
(81873400,16,913.778,2212.790,36.410,0.0000,0,0,0,100,0),
(81873400,17,911.005,2230.270,27.111,0.0000,0,0,0,100,0),
(81873400,18,913.936,2253.250,18.493,0.0000,0,0,0,100,0),
(81873400,19,917.352,2277.540,13.899,0.0000,0,0,0,100,0),
(81873400,20,913.870,2288.800,12.159,0.0000,0,0,0,100,0),
(81873400,21,931.389,2301.040,8.967,0.0000,0,0,0,100,0),
(81873400,22,937.408,2311.230,6.936,0.0000,0,0,0,100,0),
(81873400,23,938.240,2325.100,5.022,0.0000,0,0,0,100,0),
(81873400,24,932.807,2331.720,5.022,0.0000,0,0,0,100,0),
(81873400,25,927.674,2326.120,5.159,0.0000,0,0,0,100,0),
(81873400,26,927.674,2326.120,5.159,0.0000,8000,0,0,100,0),
(81873400,27,927.674,2326.120,5.159,0.0000,0,0,0,100,0),
(81873400,28,932.807,2331.720,5.022,0.0000,0,0,0,100,0),
(81873400,29,938.240,2325.100,5.022,0.0000,0,0,0,100,0),
(81873400,30,937.408,2311.230,6.936,0.0000,0,0,0,100,0),
(81873400,31,931.389,2301.040,8.967,0.0000,0,0,0,100,0),
(81873400,32,913.870,2288.800,12.159,0.0000,0,0,0,100,0),
(81873400,33,917.352,2277.540,13.899,0.0000,0,0,0,100,0),
(81873400,34,913.936,2253.250,18.493,0.0000,0,0,0,100,0),
(81873400,35,911.005,2230.270,27.111,0.0000,0,0,0,100,0),
(81873400,36,913.778,2212.790,36.410,0.0000,0,0,0,100,0),
(81873400,37,910.405,2194.330,48.364,0.0000,0,0,0,100,0),
(81873400,38,903.104,2171.570,61.633,0.0000,0,0,0,100,0),
(81873400,39,897.679,2154.720,68.314,0.0000,0,0,0,100,0),
(81873400,40,883.587,2139.000,73.699,0.0000,0,0,0,100,0),
(81873400,41,872.415,2120.510,81.173,0.0000,0,0,0,100,0),
(81873400,42,858.766,2104.130,85.748,0.0000,0,0,0,100,0),
(81873400,43,848.859,2085.370,90.572,0.0000,0,0,0,100,0),
(81873400,44,845.219,2074.870,92.440,0.0000,0,0,0,100,0),
(81873400,45,827.366,2053.350,96.007,0.0000,0,0,0,100,0),
(81873400,46,813.319,2034.150,97.306,0.0000,0,0,0,100,0),
(81873400,47,805.441,2013.780,98.031,0.0000,0,0,0,100,0),
(81873400,48,798.623,2000.740,98.583,0.0000,0,0,0,100,0),
(81873400,49,794.010,1983.720,99.499,0.0000,0,0,0,100,0),
(81873400,50,790.056,1964.230,101.192,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187341, The Lost Isles: walks back the way it came instead of cutting 450 yd straight back; pauses 4 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873410;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873410,1,776.984,1920.320,106.127,4.6774,3000,0,0,100,0),
(81873410,2,777.019,1921.320,106.127,0.0000,0,0,0,100,0),
(81873410,3,776.712,1937.130,103.834,0.0000,0,0,0,100,0),
(81873410,4,784.552,1956.140,101.634,0.0000,0,0,0,100,0),
(81873410,5,790.823,1969.700,100.806,0.0000,0,0,0,100,0),
(81873410,6,790.080,1988.420,98.663,0.0000,0,0,0,100,0),
(81873410,7,797.991,2008.570,97.731,0.0000,0,0,0,100,0),
(81873410,8,814.816,2030.410,97.531,0.0000,0,0,0,100,0),
(81873410,9,826.613,2047.000,96.176,0.0000,0,0,0,100,0),
(81873410,10,838.410,2063.590,94.462,0.0000,0,0,0,100,0),
(81873410,11,847.472,2087.160,90.428,0.0000,0,0,0,100,0),
(81873410,12,857.628,2110.670,84.546,0.0000,0,0,0,100,0),
(81873410,13,868.786,2126.990,79.125,0.0000,0,0,0,100,0),
(81873410,14,888.479,2148.620,70.864,0.0000,0,0,0,100,0),
(81873410,15,901.820,2165.670,64.498,0.0000,0,0,0,100,0),
(81873410,16,907.821,2186.290,53.648,0.0000,0,0,0,100,0),
(81873410,17,909.916,2205.550,42.099,0.0000,0,0,0,100,0),
(81873410,18,912.010,2224.810,30.550,0.0000,0,0,0,100,0),
(81873410,19,912.012,2224.810,29.872,0.0000,0,0,0,100,0),
(81873410,20,914.583,2254.770,18.153,0.0000,0,0,0,100,0),
(81873410,21,922.269,2278.610,13.799,0.0000,0,0,0,100,0),
(81873410,22,915.675,2284.380,13.073,0.0000,0,0,0,100,0),
(81873410,23,922.686,2295.020,10.938,0.0000,0,0,0,100,0),
(81873410,24,915.627,2300.380,10.189,0.0000,0,0,0,100,0),
(81873410,25,914.769,2328.140,5.047,0.0000,0,0,0,100,0),
(81873410,26,908.668,2338.500,5.094,0.0000,0,0,0,100,0),
(81873410,27,908.668,2338.500,5.094,0.0000,4000,0,0,100,0),
(81873410,28,908.668,2338.500,5.094,0.0000,0,0,0,100,0),
(81873410,29,914.769,2328.140,5.047,0.0000,0,0,0,100,0),
(81873410,30,915.627,2300.380,10.189,0.0000,0,0,0,100,0),
(81873410,31,922.686,2295.020,10.938,0.0000,0,0,0,100,0),
(81873410,32,915.675,2284.380,13.073,0.0000,0,0,0,100,0),
(81873410,33,922.269,2278.610,13.799,0.0000,0,0,0,100,0),
(81873410,34,914.583,2254.770,18.153,0.0000,0,0,0,100,0),
(81873410,35,912.012,2224.810,29.872,0.0000,0,0,0,100,0),
(81873410,36,912.010,2224.810,30.550,0.0000,0,0,0,100,0),
(81873410,37,909.916,2205.550,42.099,0.0000,0,0,0,100,0),
(81873410,38,907.821,2186.290,53.648,0.0000,0,0,0,100,0),
(81873410,39,901.820,2165.670,64.498,0.0000,0,0,0,100,0),
(81873410,40,888.479,2148.620,70.864,0.0000,0,0,0,100,0),
(81873410,41,868.786,2126.990,79.125,0.0000,0,0,0,100,0),
(81873410,42,857.628,2110.670,84.546,0.0000,0,0,0,100,0),
(81873410,43,847.472,2087.160,90.428,0.0000,0,0,0,100,0),
(81873410,44,838.410,2063.590,94.462,0.0000,0,0,0,100,0),
(81873410,45,826.613,2047.000,96.176,0.0000,0,0,0,100,0),
(81873410,46,814.816,2030.410,97.531,0.0000,0,0,0,100,0),
(81873410,47,797.991,2008.570,97.731,0.0000,0,0,0,100,0),
(81873410,48,790.080,1988.420,98.663,0.0000,0,0,0,100,0),
(81873410,49,790.823,1969.700,100.806,0.0000,0,0,0,100,0),
(81873410,50,784.552,1956.140,101.634,0.0000,0,0,0,100,0),
(81873410,51,776.712,1937.130,103.834,0.0000,0,0,0,100,0),
(81873410,52,777.019,1921.320,106.127,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187342, The Lost Isles: walks back the way it came instead of cutting 401 yd straight back; pauses 6 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873420;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873420,1,786.873,1969.980,101.164,4.4142,7000,0,0,100,0),
(81873420,2,787.165,1970.930,101.164,0.0000,0,0,0,100,0),
(81873420,3,791.842,1989.260,98.591,0.0000,0,0,0,100,0),
(81873420,4,794.396,2005.690,97.690,0.0000,0,0,0,100,0),
(81873420,5,804.674,2016.950,97.806,0.0000,0,0,0,100,0),
(81873420,6,813.724,2028.660,97.454,0.0000,0,0,0,100,0),
(81873420,7,823.700,2046.600,96.058,0.0000,0,0,0,100,0),
(81873420,8,843.283,2067.350,93.589,0.0000,0,0,0,100,0),
(81873420,9,845.830,2084.420,90.836,0.0000,0,0,0,100,0),
(81873420,10,855.184,2104.010,86.291,0.0000,0,0,0,100,0),
(81873420,11,867.207,2124.730,79.901,0.0000,0,0,0,100,0),
(81873420,12,868.691,2138.530,75.263,0.0000,0,0,0,100,0),
(81873420,13,882.089,2146.310,72.238,0.0000,0,0,0,100,0),
(81873420,14,902.285,2162.830,65.497,0.0000,0,0,0,100,0),
(81873420,15,907.820,2180.390,57.091,0.0000,0,0,0,100,0),
(81873420,16,910.113,2210.540,38.302,0.0000,0,0,0,100,0),
(81873420,17,914.356,2232.950,25.551,0.0000,0,0,0,100,0),
(81873420,18,913.295,2265.800,15.998,0.0000,0,0,0,100,0),
(81873420,19,917.151,2287.820,12.372,0.0000,0,0,0,100,0),
(81873420,20,909.778,2297.590,11.052,0.0000,0,0,0,100,0),
(81873420,21,918.752,2313.140,7.947,0.0000,0,0,0,100,0),
(81873420,22,926.351,2323.540,5.913,0.0000,0,0,0,100,0),
(81873420,23,929.012,2330.150,5.022,0.0000,0,0,0,100,0),
(81873420,24,919.700,2335.910,5.032,0.0000,0,0,0,100,0),
(81873420,25,919.700,2335.910,5.032,0.0000,6000,0,0,100,0),
(81873420,26,919.700,2335.910,5.032,0.0000,0,0,0,100,0),
(81873420,27,929.012,2330.150,5.022,0.0000,0,0,0,100,0),
(81873420,28,926.351,2323.540,5.913,0.0000,0,0,0,100,0),
(81873420,29,918.752,2313.140,7.947,0.0000,0,0,0,100,0),
(81873420,30,909.778,2297.590,11.052,0.0000,0,0,0,100,0),
(81873420,31,917.151,2287.820,12.372,0.0000,0,0,0,100,0),
(81873420,32,913.295,2265.800,15.998,0.0000,0,0,0,100,0),
(81873420,33,914.356,2232.950,25.551,0.0000,0,0,0,100,0),
(81873420,34,910.113,2210.540,38.302,0.0000,0,0,0,100,0),
(81873420,35,907.820,2180.390,57.091,0.0000,0,0,0,100,0),
(81873420,36,902.285,2162.830,65.497,0.0000,0,0,0,100,0),
(81873420,37,882.089,2146.310,72.238,0.0000,0,0,0,100,0),
(81873420,38,868.691,2138.530,75.263,0.0000,0,0,0,100,0),
(81873420,39,867.207,2124.730,79.901,0.0000,0,0,0,100,0),
(81873420,40,855.184,2104.010,86.291,0.0000,0,0,0,100,0),
(81873420,41,845.830,2084.420,90.836,0.0000,0,0,0,100,0),
(81873420,42,843.283,2067.350,93.589,0.0000,0,0,0,100,0),
(81873420,43,823.700,2046.600,96.058,0.0000,0,0,0,100,0),
(81873420,44,813.724,2028.660,97.454,0.0000,0,0,0,100,0),
(81873420,45,804.674,2016.950,97.806,0.0000,0,0,0,100,0),
(81873420,46,794.396,2005.690,97.690,0.0000,0,0,0,100,0),
(81873420,47,791.842,1989.260,98.591,0.0000,0,0,0,100,0),
(81873420,48,787.165,1970.930,101.164,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187347, The Lost Isles: walks back the way it came instead of cutting 383 yd straight back; pauses 6 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873470;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873470,1,791.300,1996.490,97.955,4.2739,7000,0,0,100,0),
(81873470,2,791.722,1997.390,97.955,0.0000,0,0,0,100,0),
(81873470,3,796.793,2009.250,97.590,0.0000,0,0,0,100,0),
(81873470,4,809.142,2023.410,97.143,0.0000,0,0,0,100,0),
(81873470,5,820.715,2044.300,96.192,0.0000,0,0,0,100,0),
(81873470,6,839.325,2063.710,94.327,0.0000,0,0,0,100,0),
(81873470,7,845.865,2086.940,90.597,0.0000,0,0,0,100,0),
(81873470,8,854.623,2105.780,86.036,0.0000,0,0,0,100,0),
(81873470,9,870.071,2129.780,78.164,0.0000,0,0,0,100,0),
(81873470,10,891.184,2150.990,69.767,0.0000,0,0,0,100,0),
(81873470,11,903.413,2167.890,63.160,0.0000,0,0,0,100,0),
(81873470,12,908.335,2189.780,51.402,0.0000,0,0,0,100,0),
(81873470,13,912.510,2222.300,31.183,0.0000,0,0,0,100,0),
(81873470,14,911.109,2255.940,17.869,0.0000,0,0,0,100,0),
(81873470,15,916.701,2275.160,14.093,0.0000,0,0,0,100,0),
(81873470,16,913.733,2293.600,11.379,0.0000,0,0,0,100,0),
(81873470,17,919.575,2306.940,9.081,0.0000,0,0,0,100,0),
(81873470,18,917.727,2316.180,7.428,0.0000,0,0,0,100,0),
(81873470,19,930.561,2326.880,5.060,0.0000,0,0,0,100,0),
(81873470,20,927.760,2335.940,5.022,0.0000,0,0,0,100,0),
(81873470,21,917.695,2345.530,5.096,0.0000,0,0,0,100,0),
(81873470,22,917.695,2345.530,5.096,0.0000,6000,0,0,100,0),
(81873470,23,917.695,2345.530,5.096,0.0000,0,0,0,100,0),
(81873470,24,927.760,2335.940,5.022,0.0000,0,0,0,100,0),
(81873470,25,930.561,2326.880,5.060,0.0000,0,0,0,100,0),
(81873470,26,917.727,2316.180,7.428,0.0000,0,0,0,100,0),
(81873470,27,919.575,2306.940,9.081,0.0000,0,0,0,100,0),
(81873470,28,913.733,2293.600,11.379,0.0000,0,0,0,100,0),
(81873470,29,916.701,2275.160,14.093,0.0000,0,0,0,100,0),
(81873470,30,911.109,2255.940,17.869,0.0000,0,0,0,100,0),
(81873470,31,912.510,2222.300,31.183,0.0000,0,0,0,100,0),
(81873470,32,908.335,2189.780,51.402,0.0000,0,0,0,100,0),
(81873470,33,903.413,2167.890,63.160,0.0000,0,0,0,100,0),
(81873470,34,891.184,2150.990,69.767,0.0000,0,0,0,100,0),
(81873470,35,870.071,2129.780,78.164,0.0000,0,0,0,100,0),
(81873470,36,854.623,2105.780,86.036,0.0000,0,0,0,100,0),
(81873470,37,845.865,2086.940,90.597,0.0000,0,0,0,100,0),
(81873470,38,839.325,2063.710,94.327,0.0000,0,0,0,100,0),
(81873470,39,820.715,2044.300,96.192,0.0000,0,0,0,100,0),
(81873470,40,809.142,2023.410,97.143,0.0000,0,0,0,100,0),
(81873470,41,796.793,2009.250,97.590,0.0000,0,0,0,100,0),
(81873470,42,791.722,1997.390,97.955,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187351, The Lost Isles: walks back the way it came instead of cutting 389 yd straight back; pauses 7 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873510,1,787.940,1981.350,99.374,4.4867,8000,0,0,100,0),
(81873510,2,788.165,1982.330,99.374,0.0000,0,0,0,100,0),
(81873510,3,793.290,1996.430,98.115,0.0000,0,0,0,100,0),
(81873510,4,796.344,2008.680,97.623,0.0000,0,0,0,100,0),
(81873510,5,807.990,2024.790,96.921,0.0000,0,0,0,100,0),
(81873510,6,822.125,2045.090,96.140,0.0000,0,0,0,100,0),
(81873510,7,843.026,2066.740,93.682,0.0000,0,0,0,100,0),
(81873510,8,843.750,2084.850,91.274,0.0000,0,0,0,100,0),
(81873510,9,856.884,2108.290,85.134,0.0000,0,0,0,100,0),
(81873510,10,869.719,2127.490,78.912,0.0000,0,0,0,100,0),
(81873510,11,878.958,2142.660,73.258,0.0000,0,0,0,100,0),
(81873510,12,892.207,2152.060,69.324,0.0000,0,0,0,100,0),
(81873510,13,905.592,2170.000,62.128,0.0000,0,0,0,100,0),
(81873510,14,907.899,2192.350,49.817,0.0000,0,0,0,100,0),
(81873510,15,910.854,2213.155,37.793,0.0000,0,0,0,100,0),
(81873510,16,913.810,2233.960,25.770,0.0000,0,0,0,100,0),
(81873510,17,913.811,2233.960,25.135,0.0000,0,0,0,100,0),
(81873510,18,911.792,2254.970,18.091,0.0000,0,0,0,100,0),
(81873510,19,917.071,2274.330,14.289,0.0000,0,0,0,100,0),
(81873510,20,913.215,2286.620,12.602,0.0000,0,0,0,100,0),
(81873510,21,917.587,2295.540,10.943,0.0000,0,0,0,100,0),
(81873510,22,914.750,2312.920,7.980,0.0000,0,0,0,100,0),
(81873510,23,914.189,2325.730,5.109,0.0000,0,0,0,100,0),
(81873510,24,918.281,2335.400,5.033,0.0000,0,0,0,100,0),
(81873510,25,918.281,2335.400,5.033,0.0000,7000,0,0,100,0),
(81873510,26,918.281,2335.400,5.033,0.0000,0,0,0,100,0),
(81873510,27,914.189,2325.730,5.109,0.0000,0,0,0,100,0),
(81873510,28,914.750,2312.920,7.980,0.0000,0,0,0,100,0),
(81873510,29,917.587,2295.540,10.943,0.0000,0,0,0,100,0),
(81873510,30,913.215,2286.620,12.602,0.0000,0,0,0,100,0),
(81873510,31,917.071,2274.330,14.289,0.0000,0,0,0,100,0),
(81873510,32,911.792,2254.970,18.091,0.0000,0,0,0,100,0),
(81873510,33,913.811,2233.960,25.135,0.0000,0,0,0,100,0),
(81873510,34,913.810,2233.960,25.770,0.0000,0,0,0,100,0),
(81873510,35,910.854,2213.155,37.793,0.0000,0,0,0,100,0),
(81873510,36,907.899,2192.350,49.817,0.0000,0,0,0,100,0),
(81873510,37,905.592,2170.000,62.128,0.0000,0,0,0,100,0),
(81873510,38,892.207,2152.060,69.324,0.0000,0,0,0,100,0),
(81873510,39,878.958,2142.660,73.258,0.0000,0,0,0,100,0),
(81873510,40,869.719,2127.490,78.912,0.0000,0,0,0,100,0),
(81873510,41,856.884,2108.290,85.134,0.0000,0,0,0,100,0),
(81873510,42,843.750,2084.850,91.274,0.0000,0,0,0,100,0),
(81873510,43,843.026,2066.740,93.682,0.0000,0,0,0,100,0),
(81873510,44,822.125,2045.090,96.140,0.0000,0,0,0,100,0),
(81873510,45,807.990,2024.790,96.921,0.0000,0,0,0,100,0),
(81873510,46,796.344,2008.680,97.623,0.0000,0,0,0,100,0),
(81873510,47,793.290,1996.430,98.115,0.0000,0,0,0,100,0),
(81873510,48,788.165,1982.330,99.374,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187358, The Lost Isles: walks back the way it came instead of cutting 401 yd straight back; pauses 5 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873580,1,786.873,1969.980,101.164,4.4142,5000,0,0,100,0),
(81873580,2,787.165,1970.930,101.164,0.0000,0,0,0,100,0),
(81873580,3,791.842,1989.260,98.591,0.0000,0,0,0,100,0),
(81873580,4,794.396,2005.690,97.690,0.0000,0,0,0,100,0),
(81873580,5,804.674,2016.950,97.806,0.0000,0,0,0,100,0),
(81873580,6,813.724,2028.660,97.454,0.0000,0,0,0,100,0),
(81873580,7,823.700,2046.600,96.058,0.0000,0,0,0,100,0),
(81873580,8,843.283,2067.350,93.589,0.0000,0,0,0,100,0),
(81873580,9,845.830,2084.420,90.836,0.0000,0,0,0,100,0),
(81873580,10,855.184,2104.010,86.291,0.0000,0,0,0,100,0),
(81873580,11,867.207,2124.730,79.901,0.0000,0,0,0,100,0),
(81873580,12,868.691,2138.530,75.263,0.0000,0,0,0,100,0),
(81873580,13,882.089,2146.310,72.238,0.0000,0,0,0,100,0),
(81873580,14,902.285,2162.830,65.497,0.0000,0,0,0,100,0),
(81873580,15,907.820,2180.390,57.091,0.0000,0,0,0,100,0),
(81873580,16,910.113,2210.540,38.302,0.0000,0,0,0,100,0),
(81873580,17,914.356,2232.950,25.551,0.0000,0,0,0,100,0),
(81873580,18,913.295,2265.800,15.998,0.0000,0,0,0,100,0),
(81873580,19,917.151,2287.820,12.372,0.0000,0,0,0,100,0),
(81873580,20,909.778,2297.590,11.052,0.0000,0,0,0,100,0),
(81873580,21,918.752,2313.140,7.947,0.0000,0,0,0,100,0),
(81873580,22,926.351,2323.540,5.913,0.0000,0,0,0,100,0),
(81873580,23,929.012,2330.150,5.022,0.0000,0,0,0,100,0),
(81873580,24,919.700,2335.910,5.032,0.0000,0,0,0,100,0),
(81873580,25,919.700,2335.910,5.032,0.0000,5000,0,0,100,0),
(81873580,26,919.700,2335.910,5.032,0.0000,0,0,0,100,0),
(81873580,27,929.012,2330.150,5.022,0.0000,0,0,0,100,0),
(81873580,28,926.351,2323.540,5.913,0.0000,0,0,0,100,0),
(81873580,29,918.752,2313.140,7.947,0.0000,0,0,0,100,0),
(81873580,30,909.778,2297.590,11.052,0.0000,0,0,0,100,0),
(81873580,31,917.151,2287.820,12.372,0.0000,0,0,0,100,0),
(81873580,32,913.295,2265.800,15.998,0.0000,0,0,0,100,0),
(81873580,33,914.356,2232.950,25.551,0.0000,0,0,0,100,0),
(81873580,34,910.113,2210.540,38.302,0.0000,0,0,0,100,0),
(81873580,35,907.820,2180.390,57.091,0.0000,0,0,0,100,0),
(81873580,36,902.285,2162.830,65.497,0.0000,0,0,0,100,0),
(81873580,37,882.089,2146.310,72.238,0.0000,0,0,0,100,0),
(81873580,38,868.691,2138.530,75.263,0.0000,0,0,0,100,0),
(81873580,39,867.207,2124.730,79.901,0.0000,0,0,0,100,0),
(81873580,40,855.184,2104.010,86.291,0.0000,0,0,0,100,0),
(81873580,41,845.830,2084.420,90.836,0.0000,0,0,0,100,0),
(81873580,42,843.283,2067.350,93.589,0.0000,0,0,0,100,0),
(81873580,43,823.700,2046.600,96.058,0.0000,0,0,0,100,0),
(81873580,44,813.724,2028.660,97.454,0.0000,0,0,0,100,0),
(81873580,45,804.674,2016.950,97.806,0.0000,0,0,0,100,0),
(81873580,46,794.396,2005.690,97.690,0.0000,0,0,0,100,0),
(81873580,47,791.842,1989.260,98.591,0.0000,0,0,0,100,0),
(81873580,48,787.165,1970.930,101.164,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187373, The Lost Isles: walks back the way it came instead of cutting 415 yd straight back; pauses 4 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873730;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873730,1,784.118,1962.450,101.248,4.3253,5000,0,0,100,0),
(81873730,2,784.493,1963.370,101.248,0.0000,0,0,0,100,0),
(81873730,3,788.443,1980.650,99.575,0.0000,0,0,0,100,0),
(81873730,4,791.205,1997.970,97.962,0.0000,0,0,0,100,0),
(81873730,5,798.014,2008.690,97.719,0.0000,0,0,0,100,0),
(81873730,6,808.104,2022.670,97.135,0.0000,0,0,0,100,0),
(81873730,7,823.252,2045.630,96.076,0.0000,0,0,0,100,0),
(81873730,8,840.465,2062.380,94.224,0.0000,0,0,0,100,0),
(81873730,9,848.038,2084.900,90.691,0.0000,0,0,0,100,0),
(81873730,10,855.630,2106.980,85.609,0.0000,0,0,0,100,0),
(81873730,11,866.703,2122.570,80.482,0.0000,0,0,0,100,0),
(81873730,12,869.517,2140.780,74.642,0.0000,0,0,0,100,0),
(81873730,13,881.253,2145.060,72.535,0.0000,0,0,0,100,0),
(81873730,14,897.425,2155.310,68.062,0.0000,0,0,0,100,0),
(81873730,15,907.799,2173.470,60.557,0.0000,0,0,0,100,0),
(81873730,16,909.351,2204.540,42.083,0.0000,0,0,0,100,0),
(81873730,17,914.788,2228.840,27.509,0.0000,0,0,0,100,0),
(81873730,18,918.339,2249.680,19.696,0.0000,0,0,0,100,0),
(81873730,19,917.328,2278.010,13.856,0.0000,0,0,0,100,0),
(81873730,20,916.351,2301.460,9.978,0.0000,0,0,0,100,0),
(81873730,21,918.615,2312.430,8.082,0.0000,0,0,0,100,0),
(81873730,22,929.320,2324.840,5.216,0.0000,0,0,0,100,0),
(81873730,23,928.804,2339.180,5.022,0.0000,0,0,0,100,0),
(81873730,24,928.804,2339.180,5.022,0.0000,4000,0,0,100,0),
(81873730,25,928.804,2339.180,5.022,0.0000,0,0,0,100,0),
(81873730,26,929.320,2324.840,5.216,0.0000,0,0,0,100,0),
(81873730,27,918.615,2312.430,8.082,0.0000,0,0,0,100,0),
(81873730,28,916.351,2301.460,9.978,0.0000,0,0,0,100,0),
(81873730,29,917.328,2278.010,13.856,0.0000,0,0,0,100,0),
(81873730,30,918.339,2249.680,19.696,0.0000,0,0,0,100,0),
(81873730,31,914.788,2228.840,27.509,0.0000,0,0,0,100,0),
(81873730,32,909.351,2204.540,42.083,0.0000,0,0,0,100,0),
(81873730,33,907.799,2173.470,60.557,0.0000,0,0,0,100,0),
(81873730,34,897.425,2155.310,68.062,0.0000,0,0,0,100,0),
(81873730,35,881.253,2145.060,72.535,0.0000,0,0,0,100,0),
(81873730,36,869.517,2140.780,74.642,0.0000,0,0,0,100,0),
(81873730,37,866.703,2122.570,80.482,0.0000,0,0,0,100,0),
(81873730,38,855.630,2106.980,85.609,0.0000,0,0,0,100,0),
(81873730,39,848.038,2084.900,90.691,0.0000,0,0,0,100,0),
(81873730,40,840.465,2062.380,94.224,0.0000,0,0,0,100,0),
(81873730,41,823.252,2045.630,96.076,0.0000,0,0,0,100,0),
(81873730,42,808.104,2022.670,97.135,0.0000,0,0,0,100,0),
(81873730,43,798.014,2008.690,97.719,0.0000,0,0,0,100,0),
(81873730,44,791.205,1997.970,97.962,0.0000,0,0,0,100,0),
(81873730,45,788.443,1980.650,99.575,0.0000,0,0,0,100,0),
(81873730,46,784.493,1963.370,101.248,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187380, The Lost Isles: walks back the way it came instead of cutting 405 yd straight back; pauses 4 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873800,1,788.281,1974.200,100.501,4.5898,6000,0,0,100,0),
(81873800,2,788.403,1975.190,100.501,0.0000,0,0,0,100,0),
(81873800,3,789.733,1990.040,98.496,0.0000,0,0,0,100,0),
(81873800,4,795.144,2006.610,97.680,0.0000,0,0,0,100,0),
(81873800,5,806.064,2018.850,97.706,0.0000,0,0,0,100,0),
(81873800,6,817.438,2035.400,97.087,0.0000,0,0,0,100,0),
(81873800,7,825.134,2050.000,96.023,0.0000,0,0,0,100,0),
(81873800,8,844.311,2068.190,93.394,0.0000,0,0,0,100,0),
(81873800,9,847.868,2090.850,89.609,0.0000,0,0,0,100,0),
(81873800,10,857.771,2106.710,85.293,0.0000,0,0,0,100,0),
(81873800,11,868.266,2124.420,79.895,0.0000,0,0,0,100,0),
(81873800,12,885.061,2144.030,72.322,0.0000,0,0,0,100,0),
(81873800,13,899.632,2158.160,67.045,0.0000,0,0,0,100,0),
(81873800,14,907.490,2171.790,61.323,0.0000,0,0,0,100,0),
(81873800,15,911.257,2200.140,44.660,0.0000,0,0,0,100,0),
(81873800,16,913.924,2233.150,25.488,0.0000,0,0,0,100,0),
(81873800,17,916.948,2251.890,18.920,0.0000,0,0,0,100,0),
(81873800,18,913.847,2270.720,14.857,0.0000,0,0,0,100,0),
(81873800,19,916.260,2290.410,11.812,0.0000,0,0,0,100,0),
(81873800,20,911.759,2297.230,10.995,0.0000,0,0,0,100,0),
(81873800,21,916.635,2307.940,8.900,0.0000,0,0,0,100,0),
(81873800,22,922.769,2319.680,6.677,0.0000,0,0,0,100,0),
(81873800,23,929.057,2328.200,5.058,0.0000,0,0,0,100,0),
(81873800,24,916.654,2346.240,5.074,0.0000,0,0,0,100,0),
(81873800,25,916.654,2346.240,5.074,0.0000,4000,0,0,100,0),
(81873800,26,916.654,2346.240,5.074,0.0000,0,0,0,100,0),
(81873800,27,929.057,2328.200,5.058,0.0000,0,0,0,100,0),
(81873800,28,922.769,2319.680,6.677,0.0000,0,0,0,100,0),
(81873800,29,916.635,2307.940,8.900,0.0000,0,0,0,100,0),
(81873800,30,911.759,2297.230,10.995,0.0000,0,0,0,100,0),
(81873800,31,916.260,2290.410,11.812,0.0000,0,0,0,100,0),
(81873800,32,913.847,2270.720,14.857,0.0000,0,0,0,100,0),
(81873800,33,916.948,2251.890,18.920,0.0000,0,0,0,100,0),
(81873800,34,913.924,2233.150,25.488,0.0000,0,0,0,100,0),
(81873800,35,911.257,2200.140,44.660,0.0000,0,0,0,100,0),
(81873800,36,907.490,2171.790,61.323,0.0000,0,0,0,100,0),
(81873800,37,899.632,2158.160,67.045,0.0000,0,0,0,100,0),
(81873800,38,885.061,2144.030,72.322,0.0000,0,0,0,100,0),
(81873800,39,868.266,2124.420,79.895,0.0000,0,0,0,100,0),
(81873800,40,857.771,2106.710,85.293,0.0000,0,0,0,100,0),
(81873800,41,847.868,2090.850,89.609,0.0000,0,0,0,100,0),
(81873800,42,844.311,2068.190,93.394,0.0000,0,0,0,100,0),
(81873800,43,825.134,2050.000,96.023,0.0000,0,0,0,100,0),
(81873800,44,817.438,2035.400,97.087,0.0000,0,0,0,100,0),
(81873800,45,806.064,2018.850,97.706,0.0000,0,0,0,100,0),
(81873800,46,795.144,2006.610,97.680,0.0000,0,0,0,100,0),
(81873800,47,789.733,1990.040,98.496,0.0000,0,0,0,100,0),
(81873800,48,788.403,1975.190,100.501,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187383, The Lost Isles: walks back the way it came instead of cutting 427 yd straight back; pauses 6 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873830,1,777.745,1934.410,104.271,4.4524,4000,0,0,100,0),
(81873830,2,778.003,1935.380,104.271,0.0000,0,0,0,100,0),
(81873830,3,786.076,1958.080,101.512,0.0000,0,0,0,100,0),
(81873830,4,789.330,1984.000,99.380,0.0000,0,0,0,100,0),
(81873830,5,791.870,1997.790,98.600,0.0000,0,0,0,100,0),
(81873830,6,791.873,1997.790,97.956,0.0000,0,0,0,100,0),
(81873830,7,806.661,2017.090,98.001,0.0000,0,0,0,100,0),
(81873830,8,823.620,2046.590,96.060,0.0000,0,0,0,100,0),
(81873830,9,844.667,2068.080,93.370,0.0000,0,0,0,100,0),
(81873830,10,846.941,2089.620,90.027,0.0000,0,0,0,100,0),
(81873830,11,864.127,2118.950,81.717,0.0000,0,0,0,100,0),
(81873830,12,878.929,2142.400,73.307,0.0000,0,0,0,100,0),
(81873830,13,897.901,2157.990,67.146,0.0000,0,0,0,100,0),
(81873830,14,908.427,2174.790,59.957,0.0000,0,0,0,100,0),
(81873830,15,908.691,2200.750,44.479,0.0000,0,0,0,100,0),
(81873830,16,912.545,2217.880,34.809,0.0000,0,0,0,100,0),
(81873830,17,916.400,2235.010,25.140,0.0000,0,0,0,100,0),
(81873830,18,916.403,2235.010,24.481,0.0000,0,0,0,100,0),
(81873830,19,912.658,2255.830,17.917,0.0000,0,0,0,100,0),
(81873830,20,919.238,2277.850,13.884,0.0000,0,0,0,100,0),
(81873830,21,911.830,2289.970,12.012,0.0000,0,0,0,100,0),
(81873830,22,918.830,2305.000,9.404,0.0000,0,0,0,100,0),
(81873830,23,913.142,2328.430,5.067,0.0000,0,0,0,100,0),
(81873830,24,906.781,2329.690,5.062,0.0000,0,0,0,100,0),
(81873830,25,906.781,2329.690,5.062,0.0000,6000,0,0,100,0),
(81873830,26,906.781,2329.690,5.062,0.0000,0,0,0,100,0),
(81873830,27,913.142,2328.430,5.067,0.0000,0,0,0,100,0),
(81873830,28,918.830,2305.000,9.404,0.0000,0,0,0,100,0),
(81873830,29,911.830,2289.970,12.012,0.0000,0,0,0,100,0),
(81873830,30,919.238,2277.850,13.884,0.0000,0,0,0,100,0),
(81873830,31,912.658,2255.830,17.917,0.0000,0,0,0,100,0),
(81873830,32,916.403,2235.010,24.481,0.0000,0,0,0,100,0),
(81873830,33,916.400,2235.010,25.140,0.0000,0,0,0,100,0),
(81873830,34,912.545,2217.880,34.809,0.0000,0,0,0,100,0),
(81873830,35,908.691,2200.750,44.479,0.0000,0,0,0,100,0),
(81873830,36,908.427,2174.790,59.957,0.0000,0,0,0,100,0),
(81873830,37,897.901,2157.990,67.146,0.0000,0,0,0,100,0),
(81873830,38,878.929,2142.400,73.307,0.0000,0,0,0,100,0),
(81873830,39,864.127,2118.950,81.717,0.0000,0,0,0,100,0),
(81873830,40,846.941,2089.620,90.027,0.0000,0,0,0,100,0),
(81873830,41,844.667,2068.080,93.370,0.0000,0,0,0,100,0),
(81873830,42,823.620,2046.590,96.060,0.0000,0,0,0,100,0),
(81873830,43,806.661,2017.090,98.001,0.0000,0,0,0,100,0),
(81873830,44,791.873,1997.790,97.956,0.0000,0,0,0,100,0),
(81873830,45,791.870,1997.790,98.600,0.0000,0,0,0,100,0),
(81873830,46,789.330,1984.000,99.380,0.0000,0,0,0,100,0),
(81873830,47,786.076,1958.080,101.512,0.0000,0,0,0,100,0),
(81873830,48,778.003,1935.380,104.271,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187384, The Lost Isles: walks back the way it came instead of cutting 450 yd straight back; pauses 7 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873840;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873840,1,776.984,1920.320,106.127,4.6774,6000,0,0,100,0),
(81873840,2,777.019,1921.320,106.127,0.0000,0,0,0,100,0),
(81873840,3,776.712,1937.130,103.834,0.0000,0,0,0,100,0),
(81873840,4,784.552,1956.140,101.634,0.0000,0,0,0,100,0),
(81873840,5,790.823,1969.700,100.806,0.0000,0,0,0,100,0),
(81873840,6,790.080,1988.420,98.663,0.0000,0,0,0,100,0),
(81873840,7,797.991,2008.570,97.731,0.0000,0,0,0,100,0),
(81873840,8,814.816,2030.410,97.531,0.0000,0,0,0,100,0),
(81873840,9,826.613,2047.000,96.176,0.0000,0,0,0,100,0),
(81873840,10,838.410,2063.590,94.462,0.0000,0,0,0,100,0),
(81873840,11,847.472,2087.160,90.428,0.0000,0,0,0,100,0),
(81873840,12,857.628,2110.670,84.546,0.0000,0,0,0,100,0),
(81873840,13,868.786,2126.990,79.125,0.0000,0,0,0,100,0),
(81873840,14,888.479,2148.620,70.864,0.0000,0,0,0,100,0),
(81873840,15,901.820,2165.670,64.498,0.0000,0,0,0,100,0),
(81873840,16,907.821,2186.290,53.648,0.0000,0,0,0,100,0),
(81873840,17,909.916,2205.550,42.099,0.0000,0,0,0,100,0),
(81873840,18,912.010,2224.810,30.550,0.0000,0,0,0,100,0),
(81873840,19,912.012,2224.810,29.872,0.0000,0,0,0,100,0),
(81873840,20,914.583,2254.770,18.153,0.0000,0,0,0,100,0),
(81873840,21,922.269,2278.610,13.799,0.0000,0,0,0,100,0),
(81873840,22,915.675,2284.380,13.073,0.0000,0,0,0,100,0),
(81873840,23,922.686,2295.020,10.938,0.0000,0,0,0,100,0),
(81873840,24,915.627,2300.380,10.189,0.0000,0,0,0,100,0),
(81873840,25,914.769,2328.140,5.047,0.0000,0,0,0,100,0),
(81873840,26,908.668,2338.500,5.094,0.0000,0,0,0,100,0),
(81873840,27,908.668,2338.500,5.094,0.0000,7000,0,0,100,0),
(81873840,28,908.668,2338.500,5.094,0.0000,0,0,0,100,0),
(81873840,29,914.769,2328.140,5.047,0.0000,0,0,0,100,0),
(81873840,30,915.627,2300.380,10.189,0.0000,0,0,0,100,0),
(81873840,31,922.686,2295.020,10.938,0.0000,0,0,0,100,0),
(81873840,32,915.675,2284.380,13.073,0.0000,0,0,0,100,0),
(81873840,33,922.269,2278.610,13.799,0.0000,0,0,0,100,0),
(81873840,34,914.583,2254.770,18.153,0.0000,0,0,0,100,0),
(81873840,35,912.012,2224.810,29.872,0.0000,0,0,0,100,0),
(81873840,36,912.010,2224.810,30.550,0.0000,0,0,0,100,0),
(81873840,37,909.916,2205.550,42.099,0.0000,0,0,0,100,0),
(81873840,38,907.821,2186.290,53.648,0.0000,0,0,0,100,0),
(81873840,39,901.820,2165.670,64.498,0.0000,0,0,0,100,0),
(81873840,40,888.479,2148.620,70.864,0.0000,0,0,0,100,0),
(81873840,41,868.786,2126.990,79.125,0.0000,0,0,0,100,0),
(81873840,42,857.628,2110.670,84.546,0.0000,0,0,0,100,0),
(81873840,43,847.472,2087.160,90.428,0.0000,0,0,0,100,0),
(81873840,44,838.410,2063.590,94.462,0.0000,0,0,0,100,0),
(81873840,45,826.613,2047.000,96.176,0.0000,0,0,0,100,0),
(81873840,46,814.816,2030.410,97.531,0.0000,0,0,0,100,0),
(81873840,47,797.991,2008.570,97.731,0.0000,0,0,0,100,0),
(81873840,48,790.080,1988.420,98.663,0.0000,0,0,0,100,0),
(81873840,49,790.823,1969.700,100.806,0.0000,0,0,0,100,0),
(81873840,50,784.552,1956.140,101.634,0.0000,0,0,0,100,0),
(81873840,51,776.712,1937.130,103.834,0.0000,0,0,0,100,0),
(81873840,52,777.019,1921.320,106.127,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187394, The Lost Isles: walks back the way it came instead of cutting 382 yd straight back; pauses 4 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873940;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873940,1,793.430,1979.300,99.822,4.6774,6000,0,0,100,0),
(81873940,2,793.465,1980.300,99.822,0.0000,0,0,0,100,0),
(81873940,3,793.139,2002.120,97.807,0.0000,0,0,0,100,0),
(81873940,4,809.474,2025.660,97.016,0.0000,0,0,0,100,0),
(81873940,5,830.856,2054.270,95.646,0.0000,0,0,0,100,0),
(81873940,6,846.175,2074.390,92.380,0.0000,0,0,0,100,0),
(81873940,7,851.902,2094.500,88.180,0.0000,0,0,0,100,0),
(81873940,8,857.628,2114.610,83.706,0.0000,0,0,0,100,0),
(81873940,9,882.646,2143.630,72.633,0.0000,0,0,0,100,0),
(81873940,10,901.755,2160.590,66.270,0.0000,0,0,0,100,0),
(81873940,11,906.281,2181.260,56.695,0.0000,0,0,0,100,0),
(81873940,12,909.939,2212.110,37.378,0.0000,0,0,0,100,0),
(81873940,13,915.403,2227.970,27.898,0.0000,0,0,0,100,0),
(81873940,14,905.535,2245.440,21.139,0.0000,0,0,0,100,0),
(81873940,15,901.901,2273.810,13.942,0.0000,0,0,0,100,0),
(81873940,16,913.821,2283.300,13.180,0.0000,0,0,0,100,0),
(81873940,17,924.057,2297.610,10.445,0.0000,0,0,0,100,0),
(81873940,18,915.503,2306.540,9.104,0.0000,0,0,0,100,0),
(81873940,19,928.688,2325.790,5.143,0.0000,0,0,0,100,0),
(81873940,20,928.045,2331.480,5.022,0.0000,0,0,0,100,0),
(81873940,21,920.663,2327.200,5.022,0.0000,0,0,0,100,0),
(81873940,22,920.663,2327.200,5.022,0.0000,4000,0,0,100,0),
(81873940,23,920.663,2327.200,5.022,0.0000,0,0,0,100,0),
(81873940,24,928.045,2331.480,5.022,0.0000,0,0,0,100,0),
(81873940,25,928.688,2325.790,5.143,0.0000,0,0,0,100,0),
(81873940,26,915.503,2306.540,9.104,0.0000,0,0,0,100,0),
(81873940,27,924.057,2297.610,10.445,0.0000,0,0,0,100,0),
(81873940,28,913.821,2283.300,13.180,0.0000,0,0,0,100,0),
(81873940,29,901.901,2273.810,13.942,0.0000,0,0,0,100,0),
(81873940,30,905.535,2245.440,21.139,0.0000,0,0,0,100,0),
(81873940,31,915.403,2227.970,27.898,0.0000,0,0,0,100,0),
(81873940,32,909.939,2212.110,37.378,0.0000,0,0,0,100,0),
(81873940,33,906.281,2181.260,56.695,0.0000,0,0,0,100,0),
(81873940,34,901.755,2160.590,66.270,0.0000,0,0,0,100,0),
(81873940,35,882.646,2143.630,72.633,0.0000,0,0,0,100,0),
(81873940,36,857.628,2114.610,83.706,0.0000,0,0,0,100,0),
(81873940,37,851.902,2094.500,88.180,0.0000,0,0,0,100,0),
(81873940,38,846.175,2074.390,92.380,0.0000,0,0,0,100,0),
(81873940,39,830.856,2054.270,95.646,0.0000,0,0,0,100,0),
(81873940,40,809.474,2025.660,97.016,0.0000,0,0,0,100,0),
(81873940,41,793.139,2002.120,97.807,0.0000,0,0,0,100,0),
(81873940,42,793.465,1980.300,99.822,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187397, The Lost Isles: walks back the way it came instead of cutting 399 yd straight back; pauses 7 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873970;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873970,1,789.948,1963.030,101.213,4.6435,8000,0,0,100,0),
(81873970,2,790.017,1964.030,101.213,0.0000,0,0,0,100,0),
(81873970,3,789.802,1990.160,98.484,0.0000,0,0,0,100,0),
(81873970,4,801.778,2014.310,97.489,0.0000,0,0,0,100,0),
(81873970,5,822.365,2044.830,96.153,0.0000,0,0,0,100,0),
(81873970,6,845.248,2071.000,93.035,0.0000,0,0,0,100,0),
(81873970,7,854.972,2105.320,86.057,0.0000,0,0,0,100,0),
(81873970,8,875.602,2137.100,75.057,0.0000,0,0,0,100,0),
(81873970,9,896.208,2156.660,67.611,0.0000,0,0,0,100,0),
(81873970,10,907.335,2174.370,60.157,0.0000,0,0,0,100,0),
(81873970,11,909.175,2203.410,42.812,0.0000,0,0,0,100,0),
(81873970,12,910.151,2221.480,32.027,0.0000,0,0,0,100,0),
(81873970,13,916.712,2235.950,24.050,0.0000,0,0,0,100,0),
(81873970,14,910.825,2254.520,18.176,0.0000,0,0,0,100,0),
(81873970,15,921.549,2273.150,14.733,0.0000,0,0,0,100,0),
(81873970,16,923.012,2293.740,11.166,0.0000,0,0,0,100,0),
(81873970,17,915.198,2310.060,8.485,0.0000,0,0,0,100,0),
(81873970,18,914.071,2325.170,5.132,0.0000,0,0,0,100,0),
(81873970,19,916.267,2329.270,5.031,0.0000,0,0,0,100,0),
(81873970,20,919.028,2327.730,5.023,0.0000,0,0,0,100,0),
(81873970,21,919.028,2327.730,5.023,0.0000,7000,0,0,100,0),
(81873970,22,919.028,2327.730,5.023,0.0000,0,0,0,100,0),
(81873970,23,916.267,2329.270,5.031,0.0000,0,0,0,100,0),
(81873970,24,914.071,2325.170,5.132,0.0000,0,0,0,100,0),
(81873970,25,915.198,2310.060,8.485,0.0000,0,0,0,100,0),
(81873970,26,923.012,2293.740,11.166,0.0000,0,0,0,100,0),
(81873970,27,921.549,2273.150,14.733,0.0000,0,0,0,100,0),
(81873970,28,910.825,2254.520,18.176,0.0000,0,0,0,100,0),
(81873970,29,916.712,2235.950,24.050,0.0000,0,0,0,100,0),
(81873970,30,910.151,2221.480,32.027,0.0000,0,0,0,100,0),
(81873970,31,909.175,2203.410,42.812,0.0000,0,0,0,100,0),
(81873970,32,907.335,2174.370,60.157,0.0000,0,0,0,100,0),
(81873970,33,896.208,2156.660,67.611,0.0000,0,0,0,100,0),
(81873970,34,875.602,2137.100,75.057,0.0000,0,0,0,100,0),
(81873970,35,854.972,2105.320,86.057,0.0000,0,0,0,100,0),
(81873970,36,845.248,2071.000,93.035,0.0000,0,0,0,100,0),
(81873970,37,822.365,2044.830,96.153,0.0000,0,0,0,100,0),
(81873970,38,801.778,2014.310,97.489,0.0000,0,0,0,100,0),
(81873970,39,789.802,1990.160,98.484,0.0000,0,0,0,100,0),
(81873970,40,790.017,1964.030,101.213,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187398, The Lost Isles: walks back the way it came instead of cutting 407 yd straight back; pauses 6 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81873980;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81873980,1,787.042,1961.390,101.101,4.3634,8000,0,0,100,0),
(81873980,2,787.384,1962.330,101.101,0.0000,0,0,0,100,0),
(81873980,3,789.450,1986.580,98.860,0.0000,0,0,0,100,0),
(81873980,4,796.927,2007.540,97.764,0.0000,0,0,0,100,0),
(81873980,5,813.464,2027.910,97.453,0.0000,0,0,0,100,0),
(81873980,6,825.047,2044.395,96.312,0.0000,0,0,0,100,0),
(81873980,7,836.627,2060.880,94.789,0.0000,0,0,0,100,0),
(81873980,8,845.750,2086.750,90.635,0.0000,0,0,0,100,0),
(81873980,9,861.387,2114.230,83.209,0.0000,0,0,0,100,0),
(81873980,10,868.375,2133.010,77.146,0.0000,0,0,0,100,0),
(81873980,11,884.148,2143.830,72.448,0.0000,0,0,0,100,0),
(81873980,12,897.495,2155.570,67.967,0.0000,0,0,0,100,0),
(81873980,13,905.634,2175.860,59.505,0.0000,0,0,0,100,0),
(81873980,14,910.734,2202.900,42.959,0.0000,0,0,0,100,0),
(81873980,15,911.668,2224.720,29.960,0.0000,0,0,0,100,0),
(81873980,16,916.755,2239.070,22.763,0.0000,0,0,0,100,0),
(81873980,17,914.686,2255.180,18.056,0.0000,0,0,0,100,0),
(81873980,18,911.377,2263.420,16.395,0.0000,0,0,0,100,0),
(81873980,19,915.517,2284.900,12.964,0.0000,0,0,0,100,0),
(81873980,20,911.870,2304.330,9.377,0.0000,0,0,0,100,0),
(81873980,21,899.755,2313.520,7.062,0.0000,0,0,0,100,0),
(81873980,22,892.483,2322.710,6.846,0.0000,0,0,0,100,0),
(81873980,23,893.684,2332.080,6.231,0.0000,0,0,0,100,0),
(81873980,24,906.476,2331.640,5.047,0.0000,0,0,0,100,0),
(81873980,25,907.346,2338.520,5.104,0.0000,0,0,0,100,0),
(81873980,26,907.346,2338.520,5.104,0.0000,6000,0,0,100,0),
(81873980,27,907.346,2338.520,5.104,0.0000,0,0,0,100,0),
(81873980,28,906.476,2331.640,5.047,0.0000,0,0,0,100,0),
(81873980,29,893.684,2332.080,6.231,0.0000,0,0,0,100,0),
(81873980,30,892.483,2322.710,6.846,0.0000,0,0,0,100,0),
(81873980,31,899.755,2313.520,7.062,0.0000,0,0,0,100,0),
(81873980,32,911.870,2304.330,9.377,0.0000,0,0,0,100,0),
(81873980,33,915.517,2284.900,12.964,0.0000,0,0,0,100,0),
(81873980,34,911.377,2263.420,16.395,0.0000,0,0,0,100,0),
(81873980,35,914.686,2255.180,18.056,0.0000,0,0,0,100,0),
(81873980,36,916.755,2239.070,22.763,0.0000,0,0,0,100,0),
(81873980,37,911.668,2224.720,29.960,0.0000,0,0,0,100,0),
(81873980,38,910.734,2202.900,42.959,0.0000,0,0,0,100,0),
(81873980,39,905.634,2175.860,59.505,0.0000,0,0,0,100,0),
(81873980,40,897.495,2155.570,67.967,0.0000,0,0,0,100,0),
(81873980,41,884.148,2143.830,72.448,0.0000,0,0,0,100,0),
(81873980,42,868.375,2133.010,77.146,0.0000,0,0,0,100,0),
(81873980,43,861.387,2114.230,83.209,0.0000,0,0,0,100,0),
(81873980,44,845.750,2086.750,90.635,0.0000,0,0,0,100,0),
(81873980,45,836.627,2060.880,94.789,0.0000,0,0,0,100,0),
(81873980,46,825.047,2044.395,96.312,0.0000,0,0,0,100,0),
(81873980,47,813.464,2027.910,97.453,0.0000,0,0,0,100,0),
(81873980,48,796.927,2007.540,97.764,0.0000,0,0,0,100,0),
(81873980,49,789.450,1986.580,98.860,0.0000,0,0,0,100,0),
(81873980,50,787.384,1962.330,101.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921054, The Lost Isles: walks back the way it came instead of cutting 427 yd straight back; pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210540;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210540,1,777.745,1934.410,104.271,4.4524,7000,0,0,100,0),
(99210540,2,778.003,1935.380,104.271,0.0000,0,0,0,100,0),
(99210540,3,786.076,1958.080,101.512,0.0000,0,0,0,100,0),
(99210540,4,789.330,1984.000,99.380,0.0000,0,0,0,100,0),
(99210540,5,791.870,1997.790,98.600,0.0000,0,0,0,100,0),
(99210540,6,791.873,1997.790,97.956,0.0000,0,0,0,100,0),
(99210540,7,806.661,2017.090,98.001,0.0000,0,0,0,100,0),
(99210540,8,823.620,2046.590,96.060,0.0000,0,0,0,100,0),
(99210540,9,844.667,2068.080,93.370,0.0000,0,0,0,100,0),
(99210540,10,846.941,2089.620,90.027,0.0000,0,0,0,100,0),
(99210540,11,864.127,2118.950,81.717,0.0000,0,0,0,100,0),
(99210540,12,878.929,2142.400,73.307,0.0000,0,0,0,100,0),
(99210540,13,897.901,2157.990,67.146,0.0000,0,0,0,100,0),
(99210540,14,908.427,2174.790,59.957,0.0000,0,0,0,100,0),
(99210540,15,908.691,2200.750,44.479,0.0000,0,0,0,100,0),
(99210540,16,912.545,2217.880,34.809,0.0000,0,0,0,100,0),
(99210540,17,916.400,2235.010,25.140,0.0000,0,0,0,100,0),
(99210540,18,916.403,2235.010,24.481,0.0000,0,0,0,100,0),
(99210540,19,912.658,2255.830,17.917,0.0000,0,0,0,100,0),
(99210540,20,919.238,2277.850,13.884,0.0000,0,0,0,100,0),
(99210540,21,911.830,2289.970,12.012,0.0000,0,0,0,100,0),
(99210540,22,918.830,2305.000,9.404,0.0000,0,0,0,100,0),
(99210540,23,913.142,2328.430,5.067,0.0000,0,0,0,100,0),
(99210540,24,906.781,2329.690,5.062,0.0000,0,0,0,100,0),
(99210540,25,906.781,2329.690,5.062,0.0000,4000,0,0,100,0),
(99210540,26,906.781,2329.690,5.062,0.0000,0,0,0,100,0),
(99210540,27,913.142,2328.430,5.067,0.0000,0,0,0,100,0),
(99210540,28,918.830,2305.000,9.404,0.0000,0,0,0,100,0),
(99210540,29,911.830,2289.970,12.012,0.0000,0,0,0,100,0),
(99210540,30,919.238,2277.850,13.884,0.0000,0,0,0,100,0),
(99210540,31,912.658,2255.830,17.917,0.0000,0,0,0,100,0),
(99210540,32,916.403,2235.010,24.481,0.0000,0,0,0,100,0),
(99210540,33,916.400,2235.010,25.140,0.0000,0,0,0,100,0),
(99210540,34,912.545,2217.880,34.809,0.0000,0,0,0,100,0),
(99210540,35,908.691,2200.750,44.479,0.0000,0,0,0,100,0),
(99210540,36,908.427,2174.790,59.957,0.0000,0,0,0,100,0),
(99210540,37,897.901,2157.990,67.146,0.0000,0,0,0,100,0),
(99210540,38,878.929,2142.400,73.307,0.0000,0,0,0,100,0),
(99210540,39,864.127,2118.950,81.717,0.0000,0,0,0,100,0),
(99210540,40,846.941,2089.620,90.027,0.0000,0,0,0,100,0),
(99210540,41,844.667,2068.080,93.370,0.0000,0,0,0,100,0),
(99210540,42,823.620,2046.590,96.060,0.0000,0,0,0,100,0),
(99210540,43,806.661,2017.090,98.001,0.0000,0,0,0,100,0),
(99210540,44,791.873,1997.790,97.956,0.0000,0,0,0,100,0),
(99210540,45,791.870,1997.790,98.600,0.0000,0,0,0,100,0),
(99210540,46,789.330,1984.000,99.380,0.0000,0,0,0,100,0),
(99210540,47,786.076,1958.080,101.512,0.0000,0,0,0,100,0),
(99210540,48,778.003,1935.380,104.271,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921032, The Lost Isles: walks back the way it came instead of cutting 428 yd straight back; pauses 7 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210320;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210320,1,775.927,1940.240,103.141,4.3291,6000,0,0,100,0),
(99210320,2,776.302,1941.170,103.141,0.0000,0,0,0,100,0),
(99210320,3,785.995,1959.310,101.373,0.0000,0,0,0,100,0),
(99210320,4,789.800,1986.390,98.881,0.0000,0,0,0,100,0),
(99210320,5,795.837,2006.920,97.697,0.0000,0,0,0,100,0),
(99210320,6,815.385,2027.190,97.791,0.0000,0,0,0,100,0),
(99210320,7,826.679,2050.500,96.050,0.0000,0,0,0,100,0),
(99210320,8,832.000,2069.330,95.380,0.0000,0,0,0,100,0),
(99210320,9,849.708,2092.740,88.838,0.0000,0,0,0,100,0),
(99210320,10,867.930,2123.460,80.130,0.0000,0,0,0,100,0),
(99210320,11,884.040,2142.750,72.675,0.0000,0,0,0,100,0),
(99210320,12,893.651,2157.610,67.688,0.0000,0,0,0,100,0),
(99210320,13,909.104,2177.760,58.492,0.0000,0,0,0,100,0),
(99210320,14,911.229,2203.250,42.683,0.0000,0,0,0,100,0),
(99210320,15,910.045,2224.000,30.537,0.0000,0,0,0,100,0),
(99210320,16,915.389,2249.320,19.498,0.0000,0,0,0,100,0),
(99210320,17,923.184,2280.480,13.518,0.0000,0,0,0,100,0),
(99210320,18,935.255,2301.410,8.258,0.0000,0,0,0,100,0),
(99210320,19,939.913,2318.990,5.160,0.0000,0,0,0,100,0),
(99210320,20,933.981,2327.950,5.024,0.0000,0,0,0,100,0),
(99210320,21,926.328,2329.170,5.022,0.0000,0,0,0,100,0),
(99210320,22,926.328,2329.170,5.022,0.0000,7000,0,0,100,0),
(99210320,23,926.328,2329.170,5.022,0.0000,0,0,0,100,0),
(99210320,24,933.981,2327.950,5.024,0.0000,0,0,0,100,0),
(99210320,25,939.913,2318.990,5.160,0.0000,0,0,0,100,0),
(99210320,26,935.255,2301.410,8.258,0.0000,0,0,0,100,0),
(99210320,27,923.184,2280.480,13.518,0.0000,0,0,0,100,0),
(99210320,28,915.389,2249.320,19.498,0.0000,0,0,0,100,0),
(99210320,29,910.045,2224.000,30.537,0.0000,0,0,0,100,0),
(99210320,30,911.229,2203.250,42.683,0.0000,0,0,0,100,0),
(99210320,31,909.104,2177.760,58.492,0.0000,0,0,0,100,0),
(99210320,32,893.651,2157.610,67.688,0.0000,0,0,0,100,0),
(99210320,33,884.040,2142.750,72.675,0.0000,0,0,0,100,0),
(99210320,34,867.930,2123.460,80.130,0.0000,0,0,0,100,0),
(99210320,35,849.708,2092.740,88.838,0.0000,0,0,0,100,0),
(99210320,36,832.000,2069.330,95.380,0.0000,0,0,0,100,0),
(99210320,37,826.679,2050.500,96.050,0.0000,0,0,0,100,0),
(99210320,38,815.385,2027.190,97.791,0.0000,0,0,0,100,0),
(99210320,39,795.837,2006.920,97.697,0.0000,0,0,0,100,0),
(99210320,40,789.800,1986.390,98.881,0.0000,0,0,0,100,0),
(99210320,41,785.995,1959.310,101.373,0.0000,0,0,0,100,0),
(99210320,42,776.302,1941.170,103.141,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921029, The Lost Isles: walks back the way it came instead of cutting 406 yd straight back; pauses 5 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210290;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210290,1,786.170,1953.260,102.234,4.5898,7000,0,0,100,0),
(99210290,2,786.292,1954.250,102.234,0.0000,0,0,0,100,0),
(99210290,3,792.016,1974.350,100.369,0.0000,0,0,0,100,0),
(99210290,4,792.330,1992.780,98.259,0.0000,0,0,0,100,0),
(99210290,5,803.349,2016.550,97.717,0.0000,0,0,0,100,0),
(99210290,6,822.007,2042.710,96.268,0.0000,0,0,0,100,0),
(99210290,7,842.630,2066.950,93.699,0.0000,0,0,0,100,0),
(99210290,8,849.441,2091.020,89.217,0.0000,0,0,0,100,0),
(99210290,9,858.656,2110.550,84.389,0.0000,0,0,0,100,0),
(99210290,10,874.825,2138.920,74.628,0.0000,0,0,0,100,0),
(99210290,11,889.453,2151.490,70.026,0.0000,0,0,0,100,0),
(99210290,12,901.981,2160.530,66.275,0.0000,0,0,0,100,0),
(99210290,13,908.208,2177.900,58.391,0.0000,0,0,0,100,0),
(99210290,14,909.524,2195.155,48.075,0.0000,0,0,0,100,0),
(99210290,15,910.840,2212.410,37.760,0.0000,0,0,0,100,0),
(99210290,16,910.842,2212.410,37.066,0.0000,0,0,0,100,0),
(99210290,17,917.309,2244.740,20.864,0.0000,0,0,0,100,0),
(99210290,18,913.309,2257.460,17.558,0.0000,0,0,0,100,0),
(99210290,19,918.427,2264.510,16.227,0.0000,0,0,0,100,0),
(99210290,20,914.250,2276.660,13.794,0.0000,0,0,0,100,0),
(99210290,21,919.132,2289.650,12.025,0.0000,0,0,0,100,0),
(99210290,22,913.356,2308.780,8.634,0.0000,0,0,0,100,0),
(99210290,23,914.233,2326.200,5.093,0.0000,0,0,0,100,0),
(99210290,24,914.233,2326.200,5.093,0.0000,5000,0,0,100,0),
(99210290,25,914.233,2326.200,5.093,0.0000,0,0,0,100,0),
(99210290,26,913.356,2308.780,8.634,0.0000,0,0,0,100,0),
(99210290,27,919.132,2289.650,12.025,0.0000,0,0,0,100,0),
(99210290,28,914.250,2276.660,13.794,0.0000,0,0,0,100,0),
(99210290,29,918.427,2264.510,16.227,0.0000,0,0,0,100,0),
(99210290,30,913.309,2257.460,17.558,0.0000,0,0,0,100,0),
(99210290,31,917.309,2244.740,20.864,0.0000,0,0,0,100,0),
(99210290,32,910.842,2212.410,37.066,0.0000,0,0,0,100,0),
(99210290,33,910.840,2212.410,37.760,0.0000,0,0,0,100,0),
(99210290,34,909.524,2195.155,48.075,0.0000,0,0,0,100,0),
(99210290,35,908.208,2177.900,58.391,0.0000,0,0,0,100,0),
(99210290,36,901.981,2160.530,66.275,0.0000,0,0,0,100,0),
(99210290,37,889.453,2151.490,70.026,0.0000,0,0,0,100,0),
(99210290,38,874.825,2138.920,74.628,0.0000,0,0,0,100,0),
(99210290,39,858.656,2110.550,84.389,0.0000,0,0,0,100,0),
(99210290,40,849.441,2091.020,89.217,0.0000,0,0,0,100,0),
(99210290,41,842.630,2066.950,93.699,0.0000,0,0,0,100,0),
(99210290,42,822.007,2042.710,96.268,0.0000,0,0,0,100,0),
(99210290,43,803.349,2016.550,97.717,0.0000,0,0,0,100,0),
(99210290,44,792.330,1992.780,98.259,0.0000,0,0,0,100,0),
(99210290,45,792.016,1974.350,100.369,0.0000,0,0,0,100,0),
(99210290,46,786.292,1954.250,102.234,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921028, The Lost Isles: walks back the way it came instead of cutting 428 yd straight back; pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210280;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210280,1,775.927,1940.240,103.141,4.3291,7000,0,0,100,0),
(99210280,2,776.302,1941.170,103.141,0.0000,0,0,0,100,0),
(99210280,3,785.995,1959.310,101.373,0.0000,0,0,0,100,0),
(99210280,4,789.800,1986.390,98.881,0.0000,0,0,0,100,0),
(99210280,5,795.837,2006.920,97.697,0.0000,0,0,0,100,0),
(99210280,6,815.385,2027.190,97.791,0.0000,0,0,0,100,0),
(99210280,7,826.679,2050.500,96.050,0.0000,0,0,0,100,0),
(99210280,8,832.000,2069.330,95.380,0.0000,0,0,0,100,0),
(99210280,9,849.708,2092.740,88.838,0.0000,0,0,0,100,0),
(99210280,10,867.930,2123.460,80.130,0.0000,0,0,0,100,0),
(99210280,11,884.040,2142.750,72.675,0.0000,0,0,0,100,0),
(99210280,12,893.651,2157.610,67.688,0.0000,0,0,0,100,0),
(99210280,13,909.104,2177.760,58.492,0.0000,0,0,0,100,0),
(99210280,14,911.229,2203.250,42.683,0.0000,0,0,0,100,0),
(99210280,15,910.045,2224.000,30.537,0.0000,0,0,0,100,0),
(99210280,16,915.389,2249.320,19.498,0.0000,0,0,0,100,0),
(99210280,17,923.184,2280.480,13.518,0.0000,0,0,0,100,0),
(99210280,18,935.255,2301.410,8.258,0.0000,0,0,0,100,0),
(99210280,19,939.913,2318.990,5.160,0.0000,0,0,0,100,0),
(99210280,20,933.981,2327.950,5.024,0.0000,0,0,0,100,0),
(99210280,21,926.328,2329.170,5.022,0.0000,0,0,0,100,0),
(99210280,22,926.328,2329.170,5.022,0.0000,4000,0,0,100,0),
(99210280,23,926.328,2329.170,5.022,0.0000,0,0,0,100,0),
(99210280,24,933.981,2327.950,5.024,0.0000,0,0,0,100,0),
(99210280,25,939.913,2318.990,5.160,0.0000,0,0,0,100,0),
(99210280,26,935.255,2301.410,8.258,0.0000,0,0,0,100,0),
(99210280,27,923.184,2280.480,13.518,0.0000,0,0,0,100,0),
(99210280,28,915.389,2249.320,19.498,0.0000,0,0,0,100,0),
(99210280,29,910.045,2224.000,30.537,0.0000,0,0,0,100,0),
(99210280,30,911.229,2203.250,42.683,0.0000,0,0,0,100,0),
(99210280,31,909.104,2177.760,58.492,0.0000,0,0,0,100,0),
(99210280,32,893.651,2157.610,67.688,0.0000,0,0,0,100,0),
(99210280,33,884.040,2142.750,72.675,0.0000,0,0,0,100,0),
(99210280,34,867.930,2123.460,80.130,0.0000,0,0,0,100,0),
(99210280,35,849.708,2092.740,88.838,0.0000,0,0,0,100,0),
(99210280,36,832.000,2069.330,95.380,0.0000,0,0,0,100,0),
(99210280,37,826.679,2050.500,96.050,0.0000,0,0,0,100,0),
(99210280,38,815.385,2027.190,97.791,0.0000,0,0,0,100,0),
(99210280,39,795.837,2006.920,97.697,0.0000,0,0,0,100,0),
(99210280,40,789.800,1986.390,98.881,0.0000,0,0,0,100,0),
(99210280,41,785.995,1959.310,101.373,0.0000,0,0,0,100,0),
(99210280,42,776.302,1941.170,103.141,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921027, The Lost Isles: walks back the way it came instead of cutting 414 yd straight back; pauses 5 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210270;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210270,1,780.308,1948.380,102.450,4.3818,5000,0,0,100,0),
(99210270,2,780.634,1949.330,102.450,0.0000,0,0,0,100,0),
(99210270,3,790.696,1969.040,100.866,0.0000,0,0,0,100,0),
(99210270,4,790.531,1992.900,98.231,0.0000,0,0,0,100,0),
(99210270,5,802.781,2014.580,97.603,0.0000,0,0,0,100,0),
(99210270,6,822.599,2045.600,96.094,0.0000,0,0,0,100,0),
(99210270,7,844.243,2068.010,93.420,0.0000,0,0,0,100,0),
(99210270,8,851.533,2095.690,88.257,0.0000,0,0,0,100,0),
(99210270,9,866.279,2121.390,80.828,0.0000,0,0,0,100,0),
(99210270,10,868.977,2137.940,75.407,0.0000,0,0,0,100,0),
(99210270,11,884.856,2147.110,71.698,0.0000,0,0,0,100,0),
(99210270,12,901.396,2162.400,65.749,0.0000,0,0,0,100,0),
(99210270,13,908.094,2180.070,57.258,0.0000,0,0,0,100,0),
(99210270,14,907.286,2202.450,43.592,0.0000,0,0,0,100,0),
(99210270,15,916.278,2227.620,27.986,0.0000,0,0,0,100,0),
(99210270,16,911.320,2247.060,20.186,0.0000,0,0,0,100,0),
(99210270,17,918.839,2273.000,14.701,0.0000,0,0,0,100,0),
(99210270,18,912.774,2285.160,12.827,0.0000,0,0,0,100,0),
(99210270,19,920.109,2298.900,10.391,0.0000,0,0,0,100,0),
(99210270,20,905.139,2310.080,8.280,0.0000,0,0,0,100,0),
(99210270,21,893.906,2315.610,7.613,0.0000,0,0,0,100,0),
(99210270,22,888.714,2325.790,7.254,0.0000,0,0,0,100,0),
(99210270,23,896.552,2333.220,5.750,0.0000,0,0,0,100,0),
(99210270,24,905.002,2332.980,5.043,0.0000,0,0,0,100,0),
(99210270,25,906.738,2330.610,5.056,0.0000,0,0,0,100,0),
(99210270,26,906.738,2330.610,5.056,0.0000,5000,0,0,100,0),
(99210270,27,906.738,2330.610,5.056,0.0000,0,0,0,100,0),
(99210270,28,905.002,2332.980,5.043,0.0000,0,0,0,100,0),
(99210270,29,896.552,2333.220,5.750,0.0000,0,0,0,100,0),
(99210270,30,888.714,2325.790,7.254,0.0000,0,0,0,100,0),
(99210270,31,893.906,2315.610,7.613,0.0000,0,0,0,100,0),
(99210270,32,905.139,2310.080,8.280,0.0000,0,0,0,100,0),
(99210270,33,920.109,2298.900,10.391,0.0000,0,0,0,100,0),
(99210270,34,912.774,2285.160,12.827,0.0000,0,0,0,100,0),
(99210270,35,918.839,2273.000,14.701,0.0000,0,0,0,100,0),
(99210270,36,911.320,2247.060,20.186,0.0000,0,0,0,100,0),
(99210270,37,916.278,2227.620,27.986,0.0000,0,0,0,100,0),
(99210270,38,907.286,2202.450,43.592,0.0000,0,0,0,100,0),
(99210270,39,908.094,2180.070,57.258,0.0000,0,0,0,100,0),
(99210270,40,901.396,2162.400,65.749,0.0000,0,0,0,100,0),
(99210270,41,884.856,2147.110,71.698,0.0000,0,0,0,100,0),
(99210270,42,868.977,2137.940,75.407,0.0000,0,0,0,100,0),
(99210270,43,866.279,2121.390,80.828,0.0000,0,0,0,100,0),
(99210270,44,851.533,2095.690,88.257,0.0000,0,0,0,100,0),
(99210270,45,844.243,2068.010,93.420,0.0000,0,0,0,100,0),
(99210270,46,822.599,2045.600,96.094,0.0000,0,0,0,100,0),
(99210270,47,802.781,2014.580,97.603,0.0000,0,0,0,100,0),
(99210270,48,790.531,1992.900,98.231,0.0000,0,0,0,100,0),
(99210270,49,790.696,1969.040,100.866,0.0000,0,0,0,100,0),
(99210270,50,780.634,1949.330,102.450,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921026, The Lost Isles: walks back the way it came instead of cutting 414 yd straight back; pauses 5 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210260;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210260,1,780.308,1948.380,102.450,4.3818,5000,0,0,100,0),
(99210260,2,780.634,1949.330,102.450,0.0000,0,0,0,100,0),
(99210260,3,790.696,1969.040,100.866,0.0000,0,0,0,100,0),
(99210260,4,790.531,1992.900,98.231,0.0000,0,0,0,100,0),
(99210260,5,802.781,2014.580,97.603,0.0000,0,0,0,100,0),
(99210260,6,822.599,2045.600,96.094,0.0000,0,0,0,100,0),
(99210260,7,844.243,2068.010,93.420,0.0000,0,0,0,100,0),
(99210260,8,851.533,2095.690,88.257,0.0000,0,0,0,100,0),
(99210260,9,866.279,2121.390,80.828,0.0000,0,0,0,100,0),
(99210260,10,868.977,2137.940,75.407,0.0000,0,0,0,100,0),
(99210260,11,884.856,2147.110,71.698,0.0000,0,0,0,100,0),
(99210260,12,901.396,2162.400,65.749,0.0000,0,0,0,100,0),
(99210260,13,908.094,2180.070,57.258,0.0000,0,0,0,100,0),
(99210260,14,907.286,2202.450,43.592,0.0000,0,0,0,100,0),
(99210260,15,916.278,2227.620,27.986,0.0000,0,0,0,100,0),
(99210260,16,911.320,2247.060,20.186,0.0000,0,0,0,100,0),
(99210260,17,918.839,2273.000,14.701,0.0000,0,0,0,100,0),
(99210260,18,912.774,2285.160,12.827,0.0000,0,0,0,100,0),
(99210260,19,920.109,2298.900,10.391,0.0000,0,0,0,100,0),
(99210260,20,905.139,2310.080,8.280,0.0000,0,0,0,100,0),
(99210260,21,893.906,2315.610,7.613,0.0000,0,0,0,100,0),
(99210260,22,888.714,2325.790,7.254,0.0000,0,0,0,100,0),
(99210260,23,896.552,2333.220,5.750,0.0000,0,0,0,100,0),
(99210260,24,905.002,2332.980,5.043,0.0000,0,0,0,100,0),
(99210260,25,906.738,2330.610,5.056,0.0000,0,0,0,100,0),
(99210260,26,906.738,2330.610,5.056,0.0000,5000,0,0,100,0),
(99210260,27,906.738,2330.610,5.056,0.0000,0,0,0,100,0),
(99210260,28,905.002,2332.980,5.043,0.0000,0,0,0,100,0),
(99210260,29,896.552,2333.220,5.750,0.0000,0,0,0,100,0),
(99210260,30,888.714,2325.790,7.254,0.0000,0,0,0,100,0),
(99210260,31,893.906,2315.610,7.613,0.0000,0,0,0,100,0),
(99210260,32,905.139,2310.080,8.280,0.0000,0,0,0,100,0),
(99210260,33,920.109,2298.900,10.391,0.0000,0,0,0,100,0),
(99210260,34,912.774,2285.160,12.827,0.0000,0,0,0,100,0),
(99210260,35,918.839,2273.000,14.701,0.0000,0,0,0,100,0),
(99210260,36,911.320,2247.060,20.186,0.0000,0,0,0,100,0),
(99210260,37,916.278,2227.620,27.986,0.0000,0,0,0,100,0),
(99210260,38,907.286,2202.450,43.592,0.0000,0,0,0,100,0),
(99210260,39,908.094,2180.070,57.258,0.0000,0,0,0,100,0),
(99210260,40,901.396,2162.400,65.749,0.0000,0,0,0,100,0),
(99210260,41,884.856,2147.110,71.698,0.0000,0,0,0,100,0),
(99210260,42,868.977,2137.940,75.407,0.0000,0,0,0,100,0),
(99210260,43,866.279,2121.390,80.828,0.0000,0,0,0,100,0),
(99210260,44,851.533,2095.690,88.257,0.0000,0,0,0,100,0),
(99210260,45,844.243,2068.010,93.420,0.0000,0,0,0,100,0),
(99210260,46,822.599,2045.600,96.094,0.0000,0,0,0,100,0),
(99210260,47,802.781,2014.580,97.603,0.0000,0,0,0,100,0),
(99210260,48,790.531,1992.900,98.231,0.0000,0,0,0,100,0),
(99210260,49,790.696,1969.040,100.866,0.0000,0,0,0,100,0),
(99210260,50,780.634,1949.330,102.450,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921025, The Lost Isles: walks back the way it came instead of cutting 428 yd straight back; pauses 7 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210250,1,775.927,1940.240,103.141,4.3291,3000,0,0,100,0),
(99210250,2,776.302,1941.170,103.141,0.0000,0,0,0,100,0),
(99210250,3,785.995,1959.310,101.373,0.0000,0,0,0,100,0),
(99210250,4,789.800,1986.390,98.881,0.0000,0,0,0,100,0),
(99210250,5,795.837,2006.920,97.697,0.0000,0,0,0,100,0),
(99210250,6,815.385,2027.190,97.791,0.0000,0,0,0,100,0),
(99210250,7,826.679,2050.500,96.050,0.0000,0,0,0,100,0),
(99210250,8,832.000,2069.330,95.380,0.0000,0,0,0,100,0),
(99210250,9,849.708,2092.740,88.838,0.0000,0,0,0,100,0),
(99210250,10,867.930,2123.460,80.130,0.0000,0,0,0,100,0),
(99210250,11,884.040,2142.750,72.675,0.0000,0,0,0,100,0),
(99210250,12,893.651,2157.610,67.688,0.0000,0,0,0,100,0),
(99210250,13,909.104,2177.760,58.492,0.0000,0,0,0,100,0),
(99210250,14,911.229,2203.250,42.683,0.0000,0,0,0,100,0),
(99210250,15,910.045,2224.000,30.537,0.0000,0,0,0,100,0),
(99210250,16,915.389,2249.320,19.498,0.0000,0,0,0,100,0),
(99210250,17,923.184,2280.480,13.518,0.0000,0,0,0,100,0),
(99210250,18,935.255,2301.410,8.258,0.0000,0,0,0,100,0),
(99210250,19,939.913,2318.990,5.160,0.0000,0,0,0,100,0),
(99210250,20,933.981,2327.950,5.024,0.0000,0,0,0,100,0),
(99210250,21,926.328,2329.170,5.022,0.0000,0,0,0,100,0),
(99210250,22,926.328,2329.170,5.022,0.0000,7000,0,0,100,0),
(99210250,23,926.328,2329.170,5.022,0.0000,0,0,0,100,0),
(99210250,24,933.981,2327.950,5.024,0.0000,0,0,0,100,0),
(99210250,25,939.913,2318.990,5.160,0.0000,0,0,0,100,0),
(99210250,26,935.255,2301.410,8.258,0.0000,0,0,0,100,0),
(99210250,27,923.184,2280.480,13.518,0.0000,0,0,0,100,0),
(99210250,28,915.389,2249.320,19.498,0.0000,0,0,0,100,0),
(99210250,29,910.045,2224.000,30.537,0.0000,0,0,0,100,0),
(99210250,30,911.229,2203.250,42.683,0.0000,0,0,0,100,0),
(99210250,31,909.104,2177.760,58.492,0.0000,0,0,0,100,0),
(99210250,32,893.651,2157.610,67.688,0.0000,0,0,0,100,0),
(99210250,33,884.040,2142.750,72.675,0.0000,0,0,0,100,0),
(99210250,34,867.930,2123.460,80.130,0.0000,0,0,0,100,0),
(99210250,35,849.708,2092.740,88.838,0.0000,0,0,0,100,0),
(99210250,36,832.000,2069.330,95.380,0.0000,0,0,0,100,0),
(99210250,37,826.679,2050.500,96.050,0.0000,0,0,0,100,0),
(99210250,38,815.385,2027.190,97.791,0.0000,0,0,0,100,0),
(99210250,39,795.837,2006.920,97.697,0.0000,0,0,0,100,0),
(99210250,40,789.800,1986.390,98.881,0.0000,0,0,0,100,0),
(99210250,41,785.995,1959.310,101.373,0.0000,0,0,0,100,0),
(99210250,42,776.302,1941.170,103.141,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921024, The Lost Isles: walks back the way it came instead of cutting 408 yd straight back; pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210240;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210240,1,790.356,1969.610,100.816,4.5561,8000,0,0,100,0),
(99210240,2,790.512,1970.600,100.816,0.0000,0,0,0,100,0),
(99210240,3,792.080,1994.380,98.121,0.0000,0,0,0,100,0),
(99210240,4,797.903,2007.920,97.787,0.0000,0,0,0,100,0),
(99210240,5,819.663,2041.340,96.350,0.0000,0,0,0,100,0),
(99210240,6,841.158,2064.210,94.037,0.0000,0,0,0,100,0),
(99210240,7,851.368,2095.770,88.262,0.0000,0,0,0,100,0),
(99210240,8,864.491,2117.640,81.992,0.0000,0,0,0,100,0),
(99210240,9,868.990,2137.050,75.683,0.0000,0,0,0,100,0),
(99210240,10,883.594,2147.420,71.858,0.0000,0,0,0,100,0),
(99210240,11,897.309,2156.250,67.732,0.0000,0,0,0,100,0),
(99210240,12,907.229,2174.560,60.079,0.0000,0,0,0,100,0),
(99210240,13,909.479,2204.940,41.820,0.0000,0,0,0,100,0),
(99210240,14,915.564,2229.520,27.106,0.0000,0,0,0,100,0),
(99210240,15,911.599,2252.100,18.787,0.0000,0,0,0,100,0),
(99210240,16,920.342,2270.910,15.168,0.0000,0,0,0,100,0),
(99210240,17,912.906,2286.930,12.541,0.0000,0,0,0,100,0),
(99210240,18,920.010,2299.280,10.331,0.0000,0,0,0,100,0),
(99210240,19,921.476,2311.400,8.283,0.0000,0,0,0,100,0),
(99210240,20,930.465,2320.300,8.617,0.0000,0,0,0,100,0),
(99210240,21,932.543,2331.150,5.022,0.0000,0,0,0,100,0),
(99210240,22,923.524,2337.300,5.027,0.0000,0,0,0,100,0),
(99210240,23,915.293,2339.950,5.061,0.0000,0,0,0,100,0),
(99210240,24,909.378,2348.110,5.397,0.0000,0,0,0,100,0),
(99210240,25,909.378,2348.110,5.397,0.0000,4000,0,0,100,0),
(99210240,26,909.378,2348.110,5.397,0.0000,0,0,0,100,0),
(99210240,27,915.293,2339.950,5.061,0.0000,0,0,0,100,0),
(99210240,28,923.524,2337.300,5.027,0.0000,0,0,0,100,0),
(99210240,29,932.543,2331.150,5.022,0.0000,0,0,0,100,0),
(99210240,30,930.465,2320.300,8.617,0.0000,0,0,0,100,0),
(99210240,31,921.476,2311.400,8.283,0.0000,0,0,0,100,0),
(99210240,32,920.010,2299.280,10.331,0.0000,0,0,0,100,0),
(99210240,33,912.906,2286.930,12.541,0.0000,0,0,0,100,0),
(99210240,34,920.342,2270.910,15.168,0.0000,0,0,0,100,0),
(99210240,35,911.599,2252.100,18.787,0.0000,0,0,0,100,0),
(99210240,36,915.564,2229.520,27.106,0.0000,0,0,0,100,0),
(99210240,37,909.479,2204.940,41.820,0.0000,0,0,0,100,0),
(99210240,38,907.229,2174.560,60.079,0.0000,0,0,0,100,0),
(99210240,39,897.309,2156.250,67.732,0.0000,0,0,0,100,0),
(99210240,40,883.594,2147.420,71.858,0.0000,0,0,0,100,0),
(99210240,41,868.990,2137.050,75.683,0.0000,0,0,0,100,0),
(99210240,42,864.491,2117.640,81.992,0.0000,0,0,0,100,0),
(99210240,43,851.368,2095.770,88.262,0.0000,0,0,0,100,0),
(99210240,44,841.158,2064.210,94.037,0.0000,0,0,0,100,0),
(99210240,45,819.663,2041.340,96.350,0.0000,0,0,0,100,0),
(99210240,46,797.903,2007.920,97.787,0.0000,0,0,0,100,0),
(99210240,47,792.080,1994.380,98.121,0.0000,0,0,0,100,0),
(99210240,48,790.512,1970.600,100.816,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921023, The Lost Isles: walks back the way it came instead of cutting 401 yd straight back; pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210230;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210230,1,791.019,1982.570,99.267,4.6425,3000,0,0,100,0),
(99210230,2,791.089,1983.570,99.267,0.0000,0,0,0,100,0),
(99210230,3,792.609,1997.950,97.993,0.0000,0,0,0,100,0),
(99210230,4,802.486,2014.370,97.564,0.0000,0,0,0,100,0),
(99210230,5,817.557,2037.070,96.783,0.0000,0,0,0,100,0),
(99210230,6,836.972,2058.620,94.907,0.0000,0,0,0,100,0),
(99210230,7,846.913,2086.660,90.554,0.0000,0,0,0,100,0),
(99210230,8,857.955,2109.780,84.651,0.0000,0,0,0,100,0),
(99210230,9,869.535,2133.920,76.732,0.0000,0,0,0,100,0),
(99210230,10,889.559,2149.280,70.494,0.0000,0,0,0,100,0),
(99210230,11,905.639,2170.130,62.074,0.0000,0,0,0,100,0),
(99210230,12,908.087,2194.250,48.604,0.0000,0,0,0,100,0),
(99210230,13,911.339,2211.580,38.367,0.0000,0,0,0,100,0),
(99210230,14,914.590,2228.910,28.130,0.0000,0,0,0,100,0),
(99210230,15,914.585,2228.910,27.497,0.0000,0,0,0,100,0),
(99210230,16,911.736,2254.470,18.199,0.0000,0,0,0,100,0),
(99210230,17,916.943,2280.810,13.563,0.0000,0,0,0,100,0),
(99210230,18,911.731,2298.310,10.795,0.0000,0,0,0,100,0),
(99210230,19,914.887,2310.200,8.452,0.0000,0,0,0,100,0),
(99210230,20,914.281,2325.780,5.104,0.0000,0,0,0,100,0),
(99210230,21,913.477,2339.970,5.072,0.0000,0,0,0,100,0),
(99210230,22,913.439,2352.970,5.507,0.0000,0,0,0,100,0),
(99210230,23,913.439,2352.970,5.507,0.0000,8000,0,0,100,0),
(99210230,24,913.439,2352.970,5.507,0.0000,0,0,0,100,0),
(99210230,25,913.477,2339.970,5.072,0.0000,0,0,0,100,0),
(99210230,26,914.281,2325.780,5.104,0.0000,0,0,0,100,0),
(99210230,27,914.887,2310.200,8.452,0.0000,0,0,0,100,0),
(99210230,28,911.731,2298.310,10.795,0.0000,0,0,0,100,0),
(99210230,29,916.943,2280.810,13.563,0.0000,0,0,0,100,0),
(99210230,30,911.736,2254.470,18.199,0.0000,0,0,0,100,0),
(99210230,31,914.585,2228.910,27.497,0.0000,0,0,0,100,0),
(99210230,32,914.590,2228.910,28.130,0.0000,0,0,0,100,0),
(99210230,33,911.339,2211.580,38.367,0.0000,0,0,0,100,0),
(99210230,34,908.087,2194.250,48.604,0.0000,0,0,0,100,0),
(99210230,35,905.639,2170.130,62.074,0.0000,0,0,0,100,0),
(99210230,36,889.559,2149.280,70.494,0.0000,0,0,0,100,0),
(99210230,37,869.535,2133.920,76.732,0.0000,0,0,0,100,0),
(99210230,38,857.955,2109.780,84.651,0.0000,0,0,0,100,0),
(99210230,39,846.913,2086.660,90.554,0.0000,0,0,0,100,0),
(99210230,40,836.972,2058.620,94.907,0.0000,0,0,0,100,0),
(99210230,41,817.557,2037.070,96.783,0.0000,0,0,0,100,0),
(99210230,42,802.486,2014.370,97.564,0.0000,0,0,0,100,0),
(99210230,43,792.609,1997.950,97.993,0.0000,0,0,0,100,0),
(99210230,44,791.089,1983.570,99.267,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 9921022, The Lost Isles: walks back the way it came instead of cutting 394 yd straight back; pauses 7 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210220;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210220,1,788.709,1986.960,98.717,4.4162,8000,0,0,100,0),
(99210220,2,789.002,1987.920,98.717,0.0000,0,0,0,100,0),
(99210220,3,793.559,2006.470,97.623,0.0000,0,0,0,100,0),
(99210220,4,812.705,2024.570,97.473,0.0000,0,0,0,100,0),
(99210220,5,823.003,2047.150,96.079,0.0000,0,0,0,100,0),
(99210220,6,843.247,2068.130,93.508,0.0000,0,0,0,100,0),
(99210220,7,848.828,2088.260,89.689,0.0000,0,0,0,100,0),
(99210220,8,854.415,2108.390,85.577,0.0000,0,0,0,100,0),
(99210220,9,866.055,2123.100,80.434,0.0000,0,0,0,100,0),
(99210220,10,870.635,2140.780,74.591,0.0000,0,0,0,100,0),
(99210220,11,887.748,2146.670,71.410,0.0000,0,0,0,100,0),
(99210220,12,902.901,2165.980,64.108,0.0000,0,0,0,100,0),
(99210220,13,909.012,2187.750,52.665,0.0000,0,0,0,100,0),
(99210220,14,909.811,2219.550,33.143,0.0000,0,0,0,100,0),
(99210220,15,916.094,2239.590,22.602,0.0000,0,0,0,100,0),
(99210220,16,912.590,2255.680,17.950,0.0000,0,0,0,100,0),
(99210220,17,919.932,2274.370,14.476,0.0000,0,0,0,100,0),
(99210220,18,917.320,2292.110,11.480,0.0000,0,0,0,100,0),
(99210220,19,910.665,2304.160,9.339,0.0000,0,0,0,100,0),
(99210220,20,920.314,2310.930,8.358,0.0000,0,0,0,100,0),
(99210220,21,930.924,2328.620,5.022,0.0000,0,0,0,100,0),
(99210220,22,929.450,2333.390,5.505,0.0000,0,0,0,100,0),
(99210220,23,923.979,2339.400,5.041,0.0000,0,0,0,100,0),
(99210220,24,921.561,2345.580,5.250,0.0000,0,0,0,100,0),
(99210220,25,921.561,2345.580,5.250,0.0000,7000,0,0,100,0),
(99210220,26,921.561,2345.580,5.250,0.0000,0,0,0,100,0),
(99210220,27,923.979,2339.400,5.041,0.0000,0,0,0,100,0),
(99210220,28,929.450,2333.390,5.505,0.0000,0,0,0,100,0),
(99210220,29,930.924,2328.620,5.022,0.0000,0,0,0,100,0),
(99210220,30,920.314,2310.930,8.358,0.0000,0,0,0,100,0),
(99210220,31,910.665,2304.160,9.339,0.0000,0,0,0,100,0),
(99210220,32,917.320,2292.110,11.480,0.0000,0,0,0,100,0),
(99210220,33,919.932,2274.370,14.476,0.0000,0,0,0,100,0),
(99210220,34,912.590,2255.680,17.950,0.0000,0,0,0,100,0),
(99210220,35,916.094,2239.590,22.602,0.0000,0,0,0,100,0),
(99210220,36,909.811,2219.550,33.143,0.0000,0,0,0,100,0),
(99210220,37,909.012,2187.750,52.665,0.0000,0,0,0,100,0),
(99210220,38,902.901,2165.980,64.108,0.0000,0,0,0,100,0),
(99210220,39,887.748,2146.670,71.410,0.0000,0,0,0,100,0),
(99210220,40,870.635,2140.780,74.591,0.0000,0,0,0,100,0),
(99210220,41,866.055,2123.100,80.434,0.0000,0,0,0,100,0),
(99210220,42,854.415,2108.390,85.577,0.0000,0,0,0,100,0),
(99210220,43,848.828,2088.260,89.689,0.0000,0,0,0,100,0),
(99210220,44,843.247,2068.130,93.508,0.0000,0,0,0,100,0),
(99210220,45,823.003,2047.150,96.079,0.0000,0,0,0,100,0),
(99210220,46,812.705,2024.570,97.473,0.0000,0,0,0,100,0),
(99210220,47,793.559,2006.470,97.623,0.0000,0,0,0,100,0),
(99210220,48,789.002,1987.920,98.717,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Goblin Captive (38643) guid 9920948, The Lost Isles: walks back the way it came instead of cutting 135 yd straight back; pauses 3 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99209480;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99209480,1,778.413,1658.720,127.313,1.1977,8000,0,0,100,0),
(99209480,2,778.049,1657.790,127.313,0.0000,0,0,0,100,0),
(99209480,3,776.041,1658.330,127.063,0.0000,0,0,0,100,0),
(99209480,4,775.000,1659.380,126.938,0.0000,0,0,0,100,0),
(99209480,5,771.354,1662.500,126.563,0.0000,0,0,0,100,0),
(99209480,6,771.354,1663.540,126.563,0.0000,0,0,0,100,0),
(99209480,7,771.354,1664.580,126.563,0.0000,0,0,0,100,0),
(99209480,8,771.354,1665.630,126.563,0.0000,0,0,0,100,0),
(99209480,9,771.354,1666.670,126.438,0.0000,0,0,0,100,0),
(99209480,10,766.667,1668.750,125.920,0.0000,0,0,0,100,0),
(99209480,11,761.459,1675.000,125.545,0.0000,0,0,0,100,0),
(99209480,12,760.938,1677.080,125.670,0.0000,0,0,0,100,0),
(99209480,13,760.938,1678.130,125.670,0.0000,0,0,0,100,0),
(99209480,14,759.896,1679.170,125.670,0.0000,0,0,0,100,0),
(99209480,15,759.375,1681.250,125.545,0.0000,0,0,0,100,0),
(99209480,16,759.896,1683.330,125.545,0.0000,0,0,0,100,0),
(99209480,17,759.896,1684.380,125.420,0.0000,0,0,0,100,0),
(99209480,18,759.896,1685.420,125.295,0.0000,0,0,0,100,0),
(99209480,19,758.333,1686.460,125.045,0.0000,0,0,0,100,0),
(99209480,20,757.291,1687.500,125.045,0.0000,0,0,0,100,0),
(99209480,21,755.949,1690.180,124.045,0.0000,0,0,0,100,0),
(99209480,22,755.502,1691.080,123.420,0.0000,0,0,0,100,0),
(99209480,23,755.209,1691.670,123.420,0.0000,0,0,0,100,0),
(99209480,24,755.209,1693.670,122.670,0.0000,0,0,0,100,0),
(99209480,25,755.209,1695.750,121.920,0.0000,0,0,0,100,0),
(99209480,26,755.209,1696.830,121.295,0.0000,0,0,0,100,0),
(99209480,27,755.209,1697.920,120.545,0.0000,0,0,0,100,0),
(99209480,28,755.209,1699.920,119.170,0.0000,0,0,0,100,0),
(99209480,29,754.893,1700.950,118.033,0.0000,0,0,0,100,0),
(99209480,30,754.167,1703.130,117.658,0.0000,0,0,0,100,0),
(99209480,31,753.125,1704.170,117.408,0.0000,0,0,0,100,0),
(99209480,32,751.004,1706.290,116.783,0.0000,0,0,0,100,0),
(99209480,33,750.000,1707.290,116.658,0.0000,0,0,0,100,0),
(99209480,34,748.959,1708.330,116.658,0.0000,0,0,0,100,0),
(99209480,35,747.916,1716.670,116.158,0.0000,0,0,0,100,0),
(99209480,36,746.875,1720.830,115.783,0.0000,0,0,0,100,0),
(99209480,37,746.875,1722.920,116.158,0.0000,0,0,0,100,0),
(99209480,38,746.875,1725.000,116.283,0.0000,0,0,0,100,0),
(99209480,39,746.503,1727.980,115.408,0.0000,0,0,0,100,0),
(99209480,40,746.131,1730.950,114.658,0.0000,0,0,0,100,0),
(99209480,41,745.834,1733.330,114.283,0.0000,0,0,0,100,0),
(99209480,42,733.333,1745.310,113.732,0.0000,0,0,0,100,0),
(99209480,43,732.291,1747.920,113.732,0.0000,0,0,0,100,0),
(99209480,44,731.250,1749.480,113.607,0.0000,0,0,0,100,0),
(99209480,45,730.208,1749.480,113.482,0.0000,0,0,0,100,0),
(99209480,46,729.167,1749.480,113.357,0.0000,0,0,0,100,0),
(99209480,47,726.041,1754.170,112.732,0.0000,0,0,0,100,0),
(99209480,48,725.000,1755.210,112.357,0.0000,0,0,0,100,0),
(99209480,49,723.438,1756.250,112.232,0.0000,0,0,0,100,0),
(99209480,50,723.438,1757.290,112.107,0.0000,0,0,0,100,0),
(99209480,51,723.438,1758.330,111.982,0.0000,0,0,0,100,0),
(99209480,52,723.438,1759.380,111.982,0.0000,0,0,0,100,0),
(99209480,53,723.438,1760.420,111.857,0.0000,0,0,0,100,0),
(99209480,54,723.959,1762.500,111.857,0.0000,0,0,0,100,0),
(99209480,55,722.916,1766.670,111.232,0.0000,0,0,0,100,0),
(99209480,56,721.117,1769.070,110.657,0.0000,0,0,0,100,0),
(99209480,57,718.719,1772.270,109.907,0.0000,0,0,0,100,0),
(99209480,58,716.667,1775.000,109.532,0.0000,0,0,0,100,0),
(99209480,59,715.595,1777.390,109.282,0.0000,0,0,0,100,0),
(99209480,60,715.595,1777.390,109.282,0.0000,3000,0,0,100,0),
(99209480,61,715.595,1777.390,109.282,0.0000,0,0,0,100,0),
(99209480,62,716.667,1775.000,109.532,0.0000,0,0,0,100,0),
(99209480,63,718.719,1772.270,109.907,0.0000,0,0,0,100,0),
(99209480,64,721.117,1769.070,110.657,0.0000,0,0,0,100,0),
(99209480,65,722.916,1766.670,111.232,0.0000,0,0,0,100,0),
(99209480,66,723.959,1762.500,111.857,0.0000,0,0,0,100,0),
(99209480,67,723.438,1760.420,111.857,0.0000,0,0,0,100,0),
(99209480,68,723.438,1759.380,111.982,0.0000,0,0,0,100,0),
(99209480,69,723.438,1758.330,111.982,0.0000,0,0,0,100,0),
(99209480,70,723.438,1757.290,112.107,0.0000,0,0,0,100,0),
(99209480,71,723.438,1756.250,112.232,0.0000,0,0,0,100,0),
(99209480,72,725.000,1755.210,112.357,0.0000,0,0,0,100,0),
(99209480,73,726.041,1754.170,112.732,0.0000,0,0,0,100,0),
(99209480,74,729.167,1749.480,113.357,0.0000,0,0,0,100,0),
(99209480,75,730.208,1749.480,113.482,0.0000,0,0,0,100,0),
(99209480,76,731.250,1749.480,113.607,0.0000,0,0,0,100,0),
(99209480,77,732.291,1747.920,113.732,0.0000,0,0,0,100,0),
(99209480,78,733.333,1745.310,113.732,0.0000,0,0,0,100,0),
(99209480,79,745.834,1733.330,114.283,0.0000,0,0,0,100,0),
(99209480,80,746.131,1730.950,114.658,0.0000,0,0,0,100,0),
(99209480,81,746.503,1727.980,115.408,0.0000,0,0,0,100,0),
(99209480,82,746.875,1725.000,116.283,0.0000,0,0,0,100,0),
(99209480,83,746.875,1722.920,116.158,0.0000,0,0,0,100,0),
(99209480,84,746.875,1720.830,115.783,0.0000,0,0,0,100,0),
(99209480,85,747.916,1716.670,116.158,0.0000,0,0,0,100,0),
(99209480,86,748.959,1708.330,116.658,0.0000,0,0,0,100,0),
(99209480,87,750.000,1707.290,116.658,0.0000,0,0,0,100,0),
(99209480,88,751.004,1706.290,116.783,0.0000,0,0,0,100,0),
(99209480,89,753.125,1704.170,117.408,0.0000,0,0,0,100,0),
(99209480,90,754.167,1703.130,117.658,0.0000,0,0,0,100,0),
(99209480,91,754.893,1700.950,118.033,0.0000,0,0,0,100,0),
(99209480,92,755.209,1699.920,119.170,0.0000,0,0,0,100,0),
(99209480,93,755.209,1697.920,120.545,0.0000,0,0,0,100,0),
(99209480,94,755.209,1696.830,121.295,0.0000,0,0,0,100,0),
(99209480,95,755.209,1695.750,121.920,0.0000,0,0,0,100,0),
(99209480,96,755.209,1693.670,122.670,0.0000,0,0,0,100,0),
(99209480,97,755.209,1691.670,123.420,0.0000,0,0,0,100,0),
(99209480,98,755.502,1691.080,123.420,0.0000,0,0,0,100,0),
(99209480,99,755.949,1690.180,124.045,0.0000,0,0,0,100,0),
(99209480,100,757.291,1687.500,125.045,0.0000,0,0,0,100,0),
(99209480,101,758.333,1686.460,125.045,0.0000,0,0,0,100,0),
(99209480,102,759.896,1685.420,125.295,0.0000,0,0,0,100,0),
(99209480,103,759.896,1684.380,125.420,0.0000,0,0,0,100,0),
(99209480,104,759.896,1683.330,125.545,0.0000,0,0,0,100,0),
(99209480,105,759.375,1681.250,125.545,0.0000,0,0,0,100,0),
(99209480,106,759.896,1679.170,125.670,0.0000,0,0,0,100,0),
(99209480,107,760.938,1678.130,125.670,0.0000,0,0,0,100,0),
(99209480,108,760.938,1677.080,125.670,0.0000,0,0,0,100,0),
(99209480,109,761.459,1675.000,125.545,0.0000,0,0,0,100,0),
(99209480,110,766.667,1668.750,125.920,0.0000,0,0,0,100,0),
(99209480,111,771.354,1666.670,126.438,0.0000,0,0,0,100,0),
(99209480,112,771.354,1665.630,126.563,0.0000,0,0,0,100,0),
(99209480,113,771.354,1664.580,126.563,0.0000,0,0,0,100,0),
(99209480,114,771.354,1663.540,126.563,0.0000,0,0,0,100,0),
(99209480,115,771.354,1662.500,126.563,0.0000,0,0,0,100,0),
(99209480,116,775.000,1659.380,126.938,0.0000,0,0,0,100,0),
(99209480,117,776.041,1658.330,127.063,0.0000,0,0,0,100,0),
(99209480,118,778.049,1657.790,127.313,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Oomlot Shaman (38644) guid 9921052, The Lost Isles: pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99210520;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210520,1,811.767,1633.680,151.154,4.3818,5000,0,0,100,0),
(99210520,2,812.093,1634.630,151.154,1.2402,7000,0,0,100,0),
(99210520,3,811.767,1633.680,151.184,0.0000,0,0,0,100,0),
(99210520,4,811.767,1633.680,151.184,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Yngwie (38696) guid 9920996, The Lost Isles: pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99209960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99209960,1,786.912,1565.480,153.240,5.7135,7000,0,0,100,0),
(99209960,2,786.069,1566.020,153.240,0.0000,0,0,0,100,0),
(99209960,3,787.500,1566.150,153.240,0.0906,4000,0,0,100,0),
(99209960,4,787.805,1567.470,153.261,0.0000,0,0,0,100,0),
(99209960,5,787.805,1567.470,153.261,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 8187767, The Lost Isles: dropped 1 unreachable point(s); routed blocked legs along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=81877670;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81877670,1,1478.440,1772.700,287.139,0.0000,0,0,0,100,0),
(81877670,2,1479.410,1772.470,287.139,0.0000,0,0,0,100,0),
(81877670,3,1477.420,1772.670,287.889,0.0000,0,0,0,100,0),
(81877670,4,1475.000,1772.920,288.639,0.0000,0,0,0,100,0),
(81877670,5,1470.830,1771.880,288.639,0.0000,0,0,0,100,0),
(81877670,6,1467.790,1770.470,289.487,0.0000,0,0,0,100,0),
(81877670,7,1466.930,1773.870,288.050,0.0000,0,0,0,100,0),
(81877670,8,1460.800,1772.270,287.520,0.0000,0,0,0,100,0),
(81877670,9,1459.730,1770.670,287.520,0.0000,0,0,0,100,0),
(81877670,10,1459.200,1768.270,287.250,0.0000,0,0,0,100,0),
(81877670,11,1461.330,1765.870,287.250,0.0000,0,0,0,100,0),
(81877670,12,1464.800,1767.200,287.520,0.0000,0,0,0,100,0),
(81877670,13,1465.190,1770.800,287.780,0.0000,0,0,0,100,0),
(81877670,14,1466.130,1771.740,289.399,0.0000,0,0,0,100,0),
(81877670,15,1466.130,1771.740,289.399,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 8187875, The Lost Isles: pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81878750;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81878750,1,1412.960,1828.840,311.823,2.8167,3000,0,0,100,0),
(81878750,2,1413.910,1828.520,311.823,5.9583,8000,0,0,100,0),
(81878750,3,1414.030,1830.440,311.448,0.0000,0,0,0,100,0),
(81878750,4,1414.030,1830.440,311.448,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 8187966, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=81879660;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81879660,1,1543.130,1707.640,278.650,0.0000,3000,0,0,100,0),
(81879660,2,1543.970,1707.090,278.650,0.0000,0,0,0,100,0),
(81879660,3,1542.500,1708.450,278.025,0.0000,3000,0,0,100,0),
(81879660,4,1541.350,1709.510,277.651,0.0000,0,0,0,100,0),
(81879660,5,1541.350,1709.510,277.651,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921341, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99213410;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99213410,1,1512.650,1658.970,280.174,0.0000,4000,0,0,100,0),
(99213410,2,1513.020,1659.900,280.174,0.0000,0,0,0,100,0),
(99213410,3,1512.870,1655.150,279.549,0.0000,5000,0,0,100,0),
(99213410,4,1512.870,1655.150,279.549,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921288, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99212880;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99212880,1,1371.330,1729.380,308.107,0.0000,7000,0,0,100,0),
(99212880,2,1372.310,1729.590,308.107,0.0000,0,0,0,100,0),
(99212880,3,1376.700,1730.520,308.107,0.0000,7000,0,0,100,0),
(99212880,4,1376.700,1730.520,308.107,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921099, The Lost Isles: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=99210990;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99210990,1,1430.010,1800.850,298.198,0.0000,6000,0,0,100,0),
(99210990,2,1430.780,1801.480,298.198,0.0000,0,0,0,100,0),
(99210990,3,1428.800,1801.730,299.948,0.0000,7000,0,0,100,0),
(99210990,4,1427.120,1801.940,300.698,0.0000,0,0,0,100,0),
(99210990,5,1427.120,1801.940,300.698,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921413, The Lost Isles: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=99214130;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99214130,1,1482.060,1947.200,240.189,0.0000,0,0,0,100,0),
(99214130,2,1482.270,1946.220,240.189,0.0000,0,0,0,100,0),
(99214130,3,1483.740,1939.380,240.814,0.0000,0,0,0,100,0),
(99214130,4,1485.000,1933.510,241.439,0.0000,0,0,0,100,0),
(99214130,5,1486.050,1928.620,242.065,0.0000,0,0,0,100,0),
(99214130,6,1486.890,1924.710,242.815,0.0000,0,0,0,100,0),
(99214130,7,1487.520,1921.780,243.565,0.0000,0,0,0,100,0),
(99214130,8,1488.150,1918.850,244.190,0.0000,0,0,0,100,0),
(99214130,9,1488.780,1915.920,244.940,0.0000,0,0,0,100,0),
(99214130,10,1489.200,1913.960,245.565,0.0000,0,0,0,100,0),
(99214130,11,1489.830,1911.030,246.315,0.0000,0,0,0,100,0),
(99214130,12,1490.460,1908.090,247.065,0.0000,0,0,0,100,0),
(99214130,13,1491.090,1905.160,247.815,0.0000,0,0,0,100,0),
(99214130,14,1491.930,1901.250,248.565,0.0000,0,0,0,100,0),
(99214130,15,1492.350,1899.300,249.199,0.0000,0,0,0,100,0),
(99214130,16,1492.980,1896.360,249.949,0.0000,0,0,0,100,0),
(99214130,17,1493.400,1894.410,250.699,0.0000,0,0,0,100,0),
(99214130,18,1493.810,1892.450,251.324,0.0000,0,0,0,100,0),
(99214130,19,1494.230,1890.500,252.074,0.0000,0,0,0,100,0),
(99214130,20,1495.290,1885.610,252.699,0.0000,0,0,0,100,0),
(99214130,21,1496.330,1880.720,253.449,0.0000,0,0,0,100,0),
(99214130,22,1496.960,1877.790,254.199,0.0000,0,0,0,100,0),
(99214130,23,1497.390,1875.840,254.949,0.0000,0,0,0,100,0),
(99214130,24,1498.020,1872.900,255.574,0.0000,0,0,0,100,0),
(99214130,25,1498.850,1868.990,256.449,0.0000,0,0,0,100,0),
(99214130,26,1499.480,1866.060,257.262,0.0000,0,0,0,100,0),
(99214130,27,1499.900,1864.100,257.887,0.0000,0,0,0,100,0),
(99214130,28,1500.740,1860.190,258.614,0.0000,0,0,0,100,0),
(99214130,29,1501.760,1855.480,259.239,0.0000,0,0,0,100,0),
(99214130,30,1501.760,1855.480,259.239,0.0000,0,0,0,100,0),
(99214130,31,1497.545,1877.075,254.309,0.0000,0,0,0,100,0),
(99214130,32,1493.330,1898.670,249.380,0.0000,0,0,0,100,0),
(99214130,33,1487.695,1922.935,244.825,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9565812, The Lost Isles: moved points onto the walkable surface; walks back the way it came instead of cutting 143 yd straight back; pauses 3 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95658120;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658120,1,531.140,3130.270,0.450,3.0518,6000,0,0,100,0),
(95658120,2,532.140,3130.180,0.420,0.0000,0,0,0,100,0),
(95658120,3,555.875,3131.495,0.440,0.0000,0,0,0,100,0),
(95658120,4,579.610,3132.810,0.070,0.0000,0,0,0,100,0),
(95658120,5,608.457,3148.097,0.307,0.0000,0,0,0,100,0),
(95658120,6,637.303,3163.383,0.543,0.0000,0,0,0,100,0),
(95658120,7,666.150,3178.670,0.780,0.0000,0,0,0,100,0),
(95658120,8,683.733,3206.183,1.760,0.0000,0,0,0,100,0),
(95658120,9,701.317,3233.697,2.740,0.0000,0,0,0,100,0),
(95658120,10,718.900,3261.210,3.720,0.0000,0,0,0,100,0),
(95658120,11,722.115,3295.005,1.960,0.0000,0,0,0,100,0),
(95658120,12,725.330,3328.800,2.490,0.0000,0,0,0,100,0),
(95658120,13,725.330,3333.070,2.490,0.0000,0,0,0,100,0),
(95658120,14,724.530,3337.600,4.350,0.0000,0,0,0,100,0),
(95658120,15,723.890,3349.330,13.190,0.0000,0,0,0,100,0),
(95658120,16,693.770,3323.499,11.240,0.0000,0,0,0,100,0),
(95658120,17,678.710,3310.584,1.155,0.0000,0,0,0,100,0),
(95658120,18,663.650,3297.670,-8.930,0.0000,0,0,0,100,0),
(95658120,19,633.530,3271.840,-11.500,0.0000,0,0,0,100,0),
(95658120,20,618.470,3257.255,-11.385,0.0000,0,0,0,100,0),
(95658120,21,603.410,3242.670,-11.270,0.0000,0,0,0,100,0),
(95658120,22,575.760,3219.780,-11.990,0.0000,0,0,0,100,0),
(95658120,23,559.465,3207.061,-5.250,0.0000,0,0,0,100,0),
(95658120,24,543.170,3194.342,1.490,0.0000,0,0,0,100,0),
(95658120,25,513.050,3168.511,-0.460,0.0000,0,0,0,100,0),
(95658120,26,482.930,3142.680,-2.410,0.0000,0,0,0,100,0),
(95658120,27,515.157,3139.390,-1.583,0.0000,0,0,0,100,0),
(95658120,28,547.383,3136.100,-0.757,0.0000,0,0,0,100,0),
(95658120,29,579.610,3132.810,0.070,0.0000,0,0,0,100,0),
(95658120,30,608.457,3148.097,0.307,0.0000,0,0,0,100,0),
(95658120,31,637.303,3163.383,0.543,0.0000,0,0,0,100,0),
(95658120,32,666.150,3178.670,0.780,0.4873,3000,0,0,100,0),
(95658120,33,637.303,3163.383,0.543,0.0000,0,0,0,100,0),
(95658120,34,608.457,3148.097,0.307,0.0000,0,0,0,100,0),
(95658120,35,579.610,3132.810,0.070,0.0000,0,0,0,100,0),
(95658120,36,547.383,3136.100,-0.757,0.0000,0,0,0,100,0),
(95658120,37,515.157,3139.390,-1.583,0.0000,0,0,0,100,0),
(95658120,38,482.930,3142.680,-2.410,0.0000,0,0,0,100,0),
(95658120,39,513.050,3168.511,-0.460,0.0000,0,0,0,100,0),
(95658120,40,543.170,3194.342,1.490,0.0000,0,0,0,100,0),
(95658120,41,559.465,3207.061,-5.250,0.0000,0,0,0,100,0),
(95658120,42,575.760,3219.780,-11.990,0.0000,0,0,0,100,0),
(95658120,43,603.410,3242.670,-11.270,0.0000,0,0,0,100,0),
(95658120,44,618.470,3257.255,-11.385,0.0000,0,0,0,100,0),
(95658120,45,633.530,3271.840,-11.500,0.0000,0,0,0,100,0),
(95658120,46,663.650,3297.670,-8.930,0.0000,0,0,0,100,0),
(95658120,47,678.710,3310.584,1.155,0.0000,0,0,0,100,0),
(95658120,48,693.770,3323.499,11.240,0.0000,0,0,0,100,0),
(95658120,49,723.890,3349.330,13.190,0.0000,0,0,0,100,0),
(95658120,50,724.530,3337.600,4.350,0.0000,0,0,0,100,0),
(95658120,51,725.330,3333.070,2.490,0.0000,0,0,0,100,0),
(95658120,52,725.330,3328.800,2.490,0.0000,0,0,0,100,0),
(95658120,53,722.115,3295.005,1.960,0.0000,0,0,0,100,0),
(95658120,54,718.900,3261.210,3.720,0.0000,0,0,0,100,0),
(95658120,55,701.317,3233.697,2.740,0.0000,0,0,0,100,0),
(95658120,56,683.733,3206.183,1.760,0.0000,0,0,0,100,0),
(95658120,57,666.150,3178.670,0.780,0.0000,0,0,0,100,0),
(95658120,58,637.303,3163.383,0.543,0.0000,0,0,0,100,0),
(95658120,59,608.457,3148.097,0.307,0.0000,0,0,0,100,0),
(95658120,60,579.610,3132.810,0.070,0.0000,0,0,0,100,0),
(95658120,61,555.875,3131.495,0.440,0.0000,0,0,0,100,0),
(95658120,62,532.140,3130.180,0.420,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9565813, The Lost Isles: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565813;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565813;
DELETE FROM `waypoint_data` WHERE `id`=95658130;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9565814, The Lost Isles: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95658140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658140,1,906.160,2323.710,5.820,0.0000,0,0,0,100,0),
(95658140,2,905.200,2323.420,5.910,0.0000,0,0,0,100,0),
(95658140,3,902.610,2322.710,6.130,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783694, The Lost Isles: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783694;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783694;
DELETE FROM `waypoint_data` WHERE `id`=97836940;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783693, The Lost Isles: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783693;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783693;
DELETE FROM `waypoint_data` WHERE `id`=97836930;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783692, The Lost Isles: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783692;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783692;
DELETE FROM `waypoint_data` WHERE `id`=97836920;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783691, The Lost Isles: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=97836910;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836910,1,934.930,2337.870,6.450,0.0000,0,0,0,100,0),
(97836910,2,934.880,2338.080,6.450,0.0000,0,0,0,100,0),
(97836910,3,902.610,2322.710,6.130,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783690, The Lost Isles: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=97836900;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836900,1,916.690,2327.700,5.150,0.0000,0,0,0,100,0),
(97836900,2,915.770,2327.300,5.180,0.0000,0,0,0,100,0),
(97836900,3,902.610,2322.710,6.130,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783689, The Lost Isles: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783689;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783689;
DELETE FROM `waypoint_data` WHERE `id`=97836890;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783688, The Lost Isles: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783688;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783688;
DELETE FROM `waypoint_data` WHERE `id`=97836880;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9783682, The Lost Isles: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783682;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783682;
DELETE FROM `waypoint_data` WHERE `id`=97836820;

-- generated (replace if real data turns up): Servant of Therazane (42479) guid 231478, Deepholm: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2314780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2314780,1,1540.240,569.507,-52.660,0.0000,0,0,0,100,0),
(2314780,2,1539.390,568.975,-52.660,0.0000,0,0,0,100,0),
(2314780,3,1537.940,568.059,-52.564,0.0000,0,0,0,100,0),
(2314780,4,1533.940,567.965,-53.210,0.0000,0,0,0,100,0),
(2314780,5,1529.940,567.871,-53.958,0.0000,0,0,0,100,0),
(2314780,6,1524.940,567.754,-54.583,0.0000,0,0,0,100,0),
(2314780,7,1519.940,567.637,-55.208,0.0000,0,0,0,100,0),
(2314780,8,1514.940,567.519,-55.833,0.0000,0,0,0,100,0),
(2314780,9,1509.940,567.402,-56.458,0.0000,0,0,0,100,0),
(2314780,10,1504.940,567.285,-57.083,0.0000,0,0,0,100,0),
(2314780,11,1499.940,567.168,-57.827,0.0000,0,0,0,100,0),
(2314780,12,1494.940,567.051,-58.452,0.0000,0,0,0,100,0),
(2314780,13,1489.940,566.934,-59.077,0.0000,0,0,0,100,0),
(2314780,14,1489.310,566.910,-59.206,0.0000,0,0,0,100,0),
(2314780,15,1489.310,566.910,-59.206,0.0000,0,0,0,100,0),
(2314780,16,1514.775,568.210,-55.823,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Servant of Therazane (42479) guid 9565557, Deepholm: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655570,1,1239.010,787.445,-72.288,0.0000,0,0,0,100,0),
(95655570,2,1239.330,786.500,-72.288,0.0000,0,0,0,100,0),
(95655570,3,1244.860,784.180,-73.913,0.0000,0,0,0,100,0),
(95655570,4,1246.710,783.406,-74.663,0.0000,0,0,0,100,0),
(95655570,5,1247.920,782.291,-73.663,0.0000,0,0,0,100,0),
(95655570,6,1248.960,781.250,-72.413,0.0000,0,0,0,100,0),
(95655570,7,1248.960,779.250,-71.538,0.0000,0,0,0,100,0),
(95655570,8,1248.960,777.083,-70.913,0.0000,0,0,0,100,0),
(95655570,9,1249.480,775.000,-70.913,0.0000,0,0,0,100,0),
(95655570,10,1249.480,773.958,-70.913,0.0000,0,0,0,100,0),
(95655570,11,1249.480,772.917,-70.913,0.0000,0,0,0,100,0),
(95655570,12,1249.480,771.875,-70.913,0.0000,0,0,0,100,0),
(95655570,13,1249.480,770.833,-70.913,0.0000,0,0,0,100,0),
(95655570,14,1248.960,768.750,-70.913,0.0000,0,0,0,100,0),
(95655570,15,1248.960,766.667,-70.868,0.0000,0,0,0,100,0),
(95655570,16,1250.000,765.625,-70.868,0.0000,0,0,0,100,0),
(95655570,17,1255.180,755.914,-71.493,0.0000,0,0,0,100,0),
(95655570,18,1258.330,750.000,-71.368,0.0000,0,0,0,100,0),
(95655570,19,1258.330,746.000,-72.118,0.0000,0,0,0,100,0),
(95655570,20,1258.330,741.000,-72.868,0.0000,0,0,0,100,0),
(95655570,21,1258.330,733.333,-72.703,0.0000,0,0,0,100,0),
(95655570,22,1257.850,731.394,-71.953,0.0000,0,0,0,100,0),
(95655570,23,1257.360,729.454,-70.078,0.0000,0,0,0,100,0),
(95655570,24,1254.170,716.667,-70.203,0.0000,0,0,0,100,0),
(95655570,25,1256.250,708.333,-70.078,0.0000,0,0,0,100,0),
(95655570,26,1256.250,705.333,-69.453,0.0000,0,0,0,100,0),
(95655570,27,1256.250,704.167,-68.328,0.0000,0,0,0,100,0),
(95655570,28,1256.250,702.093,-67.939,0.0000,0,0,0,100,0),
(95655570,29,1256.250,702.093,-67.939,0.0000,0,0,0,100,0),
(95655570,30,1252.925,737.582,-69.424,0.0000,0,0,0,100,0),
(95655570,31,1249.600,773.070,-70.910,0.0000,0,0,0,100,0),
(95655570,32,1249.330,774.400,-70.910,0.0000,0,0,0,100,0),
(95655570,33,1246.130,780.000,-72.770,0.0000,0,0,0,100,0),
(95655570,34,1244.800,781.870,-73.840,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Servant of Therazane (42479) guid 9565558, Deepholm: routed blocked legs along the navmesh; walks back the way it came instead of cutting 160 yd straight back; pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95655580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655580,1,1263.170,830.847,-67.504,1.5408,5000,0,0,100,0),
(95655580,2,1263.140,829.847,-67.504,0.0000,0,0,0,100,0),
(95655580,3,1262.340,824.911,-68.499,0.0000,0,0,0,100,0),
(95655580,4,1262.180,823.924,-69.374,0.0000,0,0,0,100,0),
(95655580,5,1261.860,821.949,-70.374,0.0000,0,0,0,100,0),
(95655580,6,1261.700,820.962,-71.249,0.0000,0,0,0,100,0),
(95655580,7,1261.550,819.975,-71.999,0.0000,0,0,0,100,0),
(95655580,8,1261.390,818.987,-72.624,0.0000,0,0,0,100,0),
(95655580,9,1260.910,816.025,-71.874,0.0000,0,0,0,100,0),
(95655580,10,1260.590,814.051,-71.124,0.0000,0,0,0,100,0),
(95655580,11,1260.110,811.089,-70.374,0.0000,0,0,0,100,0),
(95655580,12,1259.790,809.114,-71.124,0.0000,0,0,0,100,0),
(95655580,13,1259.480,807.140,-72.249,0.0000,0,0,0,100,0),
(95655580,14,1259.320,806.152,-73.124,0.0000,0,0,0,100,0),
(95655580,15,1258.840,803.190,-74.124,0.0000,0,0,0,100,0),
(95655580,16,1258.360,800.229,-74.999,0.0000,0,0,0,100,0),
(95655580,17,1258.330,794.000,-74.913,0.0000,0,0,0,100,0),
(95655580,18,1258.330,792.000,-73.788,0.0000,0,0,0,100,0),
(95655580,19,1258.330,790.000,-72.413,0.0000,0,0,0,100,0),
(95655580,20,1258.330,788.000,-71.163,0.0000,0,0,0,100,0),
(95655580,21,1258.330,783.333,-71.163,0.0000,0,0,0,100,0),
(95655580,22,1258.330,766.667,-70.493,0.0000,0,0,0,100,0),
(95655580,23,1258.330,762.667,-71.118,0.0000,0,0,0,100,0),
(95655580,24,1258.330,755.667,-71.743,0.0000,0,0,0,100,0),
(95655580,25,1258.330,750.000,-71.368,0.0000,0,0,0,100,0),
(95655580,26,1258.330,746.000,-72.118,0.0000,0,0,0,100,0),
(95655580,27,1258.330,741.000,-72.868,0.0000,0,0,0,100,0),
(95655580,28,1258.330,733.333,-72.703,0.0000,0,0,0,100,0),
(95655580,29,1257.850,731.394,-71.953,0.0000,0,0,0,100,0),
(95655580,30,1257.360,729.454,-70.078,0.0000,0,0,0,100,0),
(95655580,31,1254.170,716.667,-70.203,0.0000,0,0,0,100,0),
(95655580,32,1256.250,708.333,-70.078,0.0000,0,0,0,100,0),
(95655580,33,1256.250,705.333,-69.453,0.0000,0,0,0,100,0),
(95655580,34,1256.250,704.167,-68.328,0.0000,0,0,0,100,0),
(95655580,35,1256.250,700.167,-67.578,0.0000,0,0,0,100,0),
(95655580,36,1256.250,691.667,-67.974,0.0000,0,0,0,100,0),
(95655580,37,1256.250,687.500,-66.849,0.0000,0,0,0,100,0),
(95655580,38,1255.520,684.591,-66.224,0.0000,0,0,0,100,0),
(95655580,39,1255.210,683.333,-65.974,0.0000,0,0,0,100,0),
(95655580,40,1255.210,681.250,-64.224,0.0000,0,0,0,100,0),
(95655580,41,1250.670,687.470,-64.510,0.0000,0,0,0,100,0),
(95655580,42,1249.870,687.470,-63.710,0.0000,0,0,0,100,0),
(95655580,43,1249.600,683.200,-60.240,0.0000,0,0,0,100,0),
(95655580,44,1250.130,682.670,-60.240,0.0000,0,0,0,100,0),
(95655580,45,1254.500,678.510,-61.070,0.0000,0,0,0,100,0),
(95655580,46,1255.210,679.250,-62.724,0.0000,0,0,0,100,0),
(95655580,47,1256.260,676.359,-63.349,0.0000,0,0,0,100,0),
(95655580,48,1253.870,675.470,-59.440,0.0000,0,0,0,100,0),
(95655580,49,1253.870,671.200,-62.110,0.0000,0,0,0,100,0),
(95655580,50,1254.930,670.930,-63.440,0.0000,0,0,0,100,0),
(95655580,51,1257.600,673.870,-65.570,0.0000,0,0,0,100,0),
(95655580,52,1256.770,675.000,-64.349,0.0000,0,0,0,100,0),
(95655580,53,1256.770,673.959,-64.349,0.0000,0,0,0,100,0),
(95655580,54,1256.770,672.916,-65.224,0.0000,0,0,0,100,0),
(95655580,55,1257.480,672.209,-66.474,0.0000,0,0,0,100,0),
(95655580,56,1258.330,671.354,-66.724,0.0000,0,0,0,100,0),
(95655580,57,1258.330,671.354,-66.724,0.0000,7000,0,0,100,0),
(95655580,58,1258.330,671.354,-66.724,0.0000,0,0,0,100,0),
(95655580,59,1257.480,672.209,-66.474,0.0000,0,0,0,100,0),
(95655580,60,1256.770,672.916,-65.224,0.0000,0,0,0,100,0),
(95655580,61,1256.770,673.959,-64.349,0.0000,0,0,0,100,0),
(95655580,62,1256.770,675.000,-64.349,0.0000,0,0,0,100,0),
(95655580,63,1257.600,673.870,-65.570,0.0000,0,0,0,100,0),
(95655580,64,1254.930,670.930,-63.440,0.0000,0,0,0,100,0),
(95655580,65,1253.870,671.200,-62.110,0.0000,0,0,0,100,0),
(95655580,66,1253.870,675.470,-59.440,0.0000,0,0,0,100,0),
(95655580,67,1256.260,676.359,-63.349,0.0000,0,0,0,100,0),
(95655580,68,1255.210,679.250,-62.724,0.0000,0,0,0,100,0),
(95655580,69,1254.500,678.510,-61.070,0.0000,0,0,0,100,0),
(95655580,70,1250.130,682.670,-60.240,0.0000,0,0,0,100,0),
(95655580,71,1249.600,683.200,-60.240,0.0000,0,0,0,100,0),
(95655580,72,1249.870,687.470,-63.710,0.0000,0,0,0,100,0),
(95655580,73,1250.670,687.470,-64.510,0.0000,0,0,0,100,0),
(95655580,74,1255.210,681.250,-64.224,0.0000,0,0,0,100,0),
(95655580,75,1255.210,683.333,-65.974,0.0000,0,0,0,100,0),
(95655580,76,1255.520,684.591,-66.224,0.0000,0,0,0,100,0),
(95655580,77,1256.250,687.500,-66.849,0.0000,0,0,0,100,0),
(95655580,78,1256.250,691.667,-67.974,0.0000,0,0,0,100,0),
(95655580,79,1256.250,700.167,-67.578,0.0000,0,0,0,100,0),
(95655580,80,1256.250,704.167,-68.328,0.0000,0,0,0,100,0),
(95655580,81,1256.250,705.333,-69.453,0.0000,0,0,0,100,0),
(95655580,82,1256.250,708.333,-70.078,0.0000,0,0,0,100,0),
(95655580,83,1254.170,716.667,-70.203,0.0000,0,0,0,100,0),
(95655580,84,1257.360,729.454,-70.078,0.0000,0,0,0,100,0),
(95655580,85,1257.850,731.394,-71.953,0.0000,0,0,0,100,0),
(95655580,86,1258.330,733.333,-72.703,0.0000,0,0,0,100,0),
(95655580,87,1258.330,741.000,-72.868,0.0000,0,0,0,100,0),
(95655580,88,1258.330,746.000,-72.118,0.0000,0,0,0,100,0),
(95655580,89,1258.330,750.000,-71.368,0.0000,0,0,0,100,0),
(95655580,90,1258.330,755.667,-71.743,0.0000,0,0,0,100,0),
(95655580,91,1258.330,762.667,-71.118,0.0000,0,0,0,100,0),
(95655580,92,1258.330,766.667,-70.493,0.0000,0,0,0,100,0),
(95655580,93,1258.330,783.333,-71.163,0.0000,0,0,0,100,0),
(95655580,94,1258.330,788.000,-71.163,0.0000,0,0,0,100,0),
(95655580,95,1258.330,790.000,-72.413,0.0000,0,0,0,100,0),
(95655580,96,1258.330,792.000,-73.788,0.0000,0,0,0,100,0),
(95655580,97,1258.330,794.000,-74.913,0.0000,0,0,0,100,0),
(95655580,98,1258.360,800.229,-74.999,0.0000,0,0,0,100,0),
(95655580,99,1258.840,803.190,-74.124,0.0000,0,0,0,100,0),
(95655580,100,1259.320,806.152,-73.124,0.0000,0,0,0,100,0),
(95655580,101,1259.480,807.140,-72.249,0.0000,0,0,0,100,0),
(95655580,102,1259.790,809.114,-71.124,0.0000,0,0,0,100,0),
(95655580,103,1260.110,811.089,-70.374,0.0000,0,0,0,100,0),
(95655580,104,1260.590,814.051,-71.124,0.0000,0,0,0,100,0),
(95655580,105,1260.910,816.025,-71.874,0.0000,0,0,0,100,0),
(95655580,106,1261.390,818.987,-72.624,0.0000,0,0,0,100,0),
(95655580,107,1261.550,819.975,-71.999,0.0000,0,0,0,100,0),
(95655580,108,1261.700,820.962,-71.249,0.0000,0,0,0,100,0),
(95655580,109,1261.860,821.949,-70.374,0.0000,0,0,0,100,0),
(95655580,110,1262.180,823.924,-69.374,0.0000,0,0,0,100,0),
(95655580,111,1262.340,824.911,-68.499,0.0000,0,0,0,100,0),
(95655580,112,1263.140,829.847,-67.504,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Jaspertip Swarmer (42521) guid 231874, Deepholm: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2318740;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2318740,1,1557.700,1139.210,35.201,0.0000,0,0,0,100,0),
(2318740,2,1558.370,1139.960,35.201,0.0000,0,0,0,100,0),
(2318740,3,1560.900,1143.060,34.576,0.0000,0,0,0,100,0),
(2318740,4,1562.800,1145.390,33.951,0.0000,0,0,0,100,0),
(2318740,5,1565.320,1148.490,33.326,0.0000,0,0,0,100,0),
(2318740,6,1567.850,1151.590,32.636,0.0000,0,0,0,100,0),
(2318740,7,1572.270,1157.020,32.011,0.0000,0,0,0,100,0),
(2318740,8,1576.060,1161.670,31.386,0.0000,0,0,0,100,0),
(2318740,9,1578.590,1164.770,30.761,0.0000,0,0,0,100,0),
(2318740,10,1580.490,1167.100,30.213,0.0000,0,0,0,100,0),
(2318740,11,1583.650,1170.970,29.463,0.0000,0,0,0,100,0),
(2318740,12,1591.230,1180.280,28.838,0.0000,0,0,0,100,0),
(2318740,13,1596.280,1186.480,28.213,0.0000,0,0,0,100,0),
(2318740,14,1600.070,1191.140,27.689,0.0000,0,0,0,100,0),
(2318740,15,1612.120,1205.880,27.800,0.0000,0,0,0,100,0),
(2318740,16,1612.120,1205.880,27.800,0.0000,0,0,0,100,0),
(2318740,17,1593.980,1183.657,30.540,0.0000,0,0,0,100,0),
(2318740,18,1575.840,1161.433,33.280,0.0000,0,0,0,100,0),
(2318740,19,1557.700,1139.210,36.020,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Jaspertip Swarmer (42521) guid 231880, Deepholm: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2318800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2318800,1,1551.730,1139.250,36.326,0.0000,0,0,0,100,0),
(2318800,2,1552.520,1139.860,36.326,0.0000,0,0,0,100,0),
(2318800,3,1554.520,1142.100,35.701,0.0000,0,0,0,100,0),
(2318800,4,1557.190,1145.080,35.076,0.0000,0,0,0,100,0),
(2318800,5,1559.860,1148.060,34.326,0.0000,0,0,0,100,0),
(2318800,6,1561.860,1150.300,33.701,0.0000,0,0,0,100,0),
(2318800,7,1563.860,1152.530,33.076,0.0000,0,0,0,100,0),
(2318800,8,1567.190,1156.260,32.386,0.0000,0,0,0,100,0),
(2318800,9,1571.200,1160.730,31.761,0.0000,0,0,0,100,0),
(2318800,10,1575.200,1165.200,31.136,0.0000,0,0,0,100,0),
(2318800,11,1577.200,1167.440,30.588,0.0000,0,0,0,100,0),
(2318800,12,1580.530,1171.160,29.838,0.0000,0,0,0,100,0),
(2318800,13,1589.200,1180.850,29.213,0.0000,0,0,0,100,0),
(2318800,14,1593.210,1185.320,28.588,0.0000,0,0,0,100,0),
(2318800,15,1597.210,1189.790,27.963,0.0000,0,0,0,100,0),
(2318800,16,1611.870,1206.100,27.870,0.0000,0,0,0,100,0),
(2318800,17,1611.870,1206.100,27.870,0.0000,0,0,0,100,0),
(2318800,18,1591.823,1183.817,31.010,0.0000,0,0,0,100,0),
(2318800,19,1571.777,1161.533,34.150,0.0000,0,0,0,100,0),
(2318800,20,1551.730,1139.250,37.290,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565559, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655590;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655590,1,923.950,1453.420,49.390,0.0000,0,0,0,100,0),
(95655590,2,935.660,1481.700,47.020,0.0000,0,0,0,100,0),
(95655590,3,923.950,1509.980,44.630,0.0000,0,0,0,100,0),
(95655590,4,895.660,1521.700,46.930,0.0000,0,0,0,100,0),
(95655590,5,866.710,1512.760,49.310,0.0000,0,0,0,100,0),
(95655590,6,853.840,1481.620,47.320,0.0000,0,0,0,100,0),
(95655590,7,867.780,1453.820,44.090,0.0000,0,0,0,100,0),
(95655590,8,899.630,1443.800,44.510,0.0000,0,0,0,100,0),
(95655590,9,923.950,1453.420,49.390,0.0000,0,0,0,100,0),
(95655590,10,935.660,1481.700,47.020,0.0000,0,0,0,100,0),
(95655590,11,923.950,1509.980,44.630,0.0000,0,0,0,100,0),
(95655590,12,923.950,1481.700,47.010,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565560, Deepholm: moved points onto the walkable surface; dropped 2 unreachable point(s); closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655600;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655600,1,842.610,1415.650,30.870,0.0000,0,0,0,100,0),
(95655600,2,832.000,1386.670,32.560,0.0000,0,0,0,100,0),
(95655600,3,823.165,1367.020,32.475,0.0000,0,0,0,100,0),
(95655600,4,814.330,1347.370,32.390,0.0000,0,0,0,100,0),
(95655600,5,786.040,1359.090,30.990,0.0000,0,0,0,100,0),
(95655600,6,774.330,1386.670,26.810,0.0000,0,0,0,100,0),
(95655600,7,786.040,1415.650,24.090,0.0000,0,0,0,100,0),
(95655600,8,814.330,1427.370,27.420,0.0000,0,0,0,100,0),
(95655600,9,842.610,1415.650,30.870,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565561, Deepholm: moved points onto the walkable surface; dropped 2 unreachable point(s); closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655610;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655610,1,984.750,1334.090,40.290,0.0000,0,0,0,100,0),
(95655610,2,993.020,1309.260,39.990,0.0000,0,0,0,100,0),
(95655610,3,957.175,1309.260,37.245,0.0000,0,0,0,100,0),
(95655610,4,921.330,1309.260,34.500,0.0000,0,0,0,100,0),
(95655610,5,950.130,1312.000,40.290,0.0000,0,0,0,100,0),
(95655610,6,979.470,1328.800,40.830,0.0000,0,0,0,100,0),
(95655610,7,984.750,1334.090,40.290,0.0000,0,0,0,100,0),
(95655610,8,993.020,1309.260,39.990,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565577, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655770;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655770,1,848.980,1249.610,36.830,0.0000,0,0,0,100,0),
(95655770,2,820.810,1242.980,36.110,0.0000,0,0,0,100,0),
(95655770,3,792.520,1254.700,34.470,0.0000,0,0,0,100,0),
(95655770,4,780.810,1282.980,33.160,0.0000,0,0,0,100,0),
(95655770,5,792.520,1311.260,32.640,0.0000,0,0,0,100,0),
(95655770,6,820.810,1322.670,25.800,0.0000,0,0,0,100,0),
(95655770,7,810.670,1301.330,32.560,0.0000,0,0,0,100,0),
(95655770,8,807.730,1291.730,32.560,0.0000,0,0,0,100,0),
(95655770,9,807.730,1287.470,32.830,0.0000,0,0,0,100,0),
(95655770,10,832.000,1258.670,36.030,0.0000,0,0,0,100,0),
(95655770,11,837.600,1249.870,36.830,0.0000,0,0,0,100,0),
(95655770,12,848.980,1249.610,36.830,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565578, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655780,1,1466.480,1185.660,40.590,0.0000,0,0,0,100,0),
(95655780,2,1478.200,1213.940,36.260,0.0000,0,0,0,100,0),
(95655780,3,1466.480,1242.220,33.810,0.0000,0,0,0,100,0),
(95655780,4,1458.670,1220.530,35.760,0.0000,0,0,0,100,0),
(95655780,5,1443.735,1201.730,39.625,0.0000,0,0,0,100,0),
(95655780,6,1428.800,1182.930,43.490,0.0000,0,0,0,100,0),
(95655780,7,1417.070,1182.930,42.690,0.0000,0,0,0,100,0),
(95655780,8,1438.200,1173.330,43.900,0.0000,0,0,0,100,0),
(95655780,9,1466.480,1185.660,40.590,0.0000,0,0,0,100,0),
(95655780,10,1478.200,1213.940,36.260,0.0000,0,0,0,100,0),
(95655780,11,1466.480,1242.220,33.810,0.0000,0,0,0,100,0),
(95655780,12,1466.480,1213.940,37.200,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565586, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655860;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655860,1,1054.480,1449.070,31.080,0.0000,0,0,0,100,0),
(95655860,2,1066.670,1477.350,32.500,0.0000,0,0,0,100,0),
(95655860,3,1054.480,1505.630,40.410,0.0000,0,0,0,100,0),
(95655860,4,1026.200,1517.350,32.640,0.0000,0,0,0,100,0),
(95655860,5,997.920,1505.630,28.080,0.0000,0,0,0,100,0),
(95655860,6,986.200,1477.350,27.740,0.0000,0,0,0,100,0),
(95655860,7,997.920,1449.070,28.590,0.0000,0,0,0,100,0),
(95655860,8,1026.200,1437.350,30.130,0.0000,0,0,0,100,0),
(95655860,9,1054.480,1449.070,31.080,0.0000,0,0,0,100,0),
(95655860,10,1066.670,1477.350,32.500,0.0000,0,0,0,100,0),
(95655860,11,1054.480,1505.630,40.410,0.0000,0,0,0,100,0),
(95655860,12,1054.480,1477.350,35.745,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565587, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655870;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655870,1,923.950,1453.420,49.390,0.0000,0,0,0,100,0),
(95655870,2,935.660,1481.700,47.020,0.0000,0,0,0,100,0),
(95655870,3,923.950,1509.980,44.630,0.0000,0,0,0,100,0),
(95655870,4,895.660,1521.700,46.930,0.0000,0,0,0,100,0),
(95655870,5,866.710,1512.760,49.310,0.0000,0,0,0,100,0),
(95655870,6,853.840,1481.620,47.320,0.0000,0,0,0,100,0),
(95655870,7,867.780,1453.820,44.090,0.0000,0,0,0,100,0),
(95655870,8,899.630,1443.800,44.510,0.0000,0,0,0,100,0),
(95655870,9,923.950,1453.420,49.390,0.0000,0,0,0,100,0),
(95655870,10,935.660,1481.700,47.020,0.0000,0,0,0,100,0),
(95655870,11,923.950,1509.980,44.630,0.0000,0,0,0,100,0),
(95655870,12,923.950,1481.700,47.010,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565588, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655880;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655880,1,1371.830,1500.380,29.650,0.0000,0,0,0,100,0),
(95655880,2,1383.550,1472.100,26.170,0.0000,0,0,0,100,0),
(95655880,3,1371.830,1443.820,25.570,0.0000,0,0,0,100,0),
(95655880,4,1343.550,1432.100,25.780,0.0000,0,0,0,100,0),
(95655880,5,1315.270,1443.820,25.490,0.0000,0,0,0,100,0),
(95655880,6,1303.550,1472.100,25.920,0.0000,0,0,0,100,0),
(95655880,7,1315.270,1500.380,25.970,0.0000,0,0,0,100,0),
(95655880,8,1344.000,1512.100,25.990,0.0000,0,0,0,100,0),
(95655880,9,1371.830,1500.380,29.650,0.0000,0,0,0,100,0),
(95655880,10,1383.550,1472.100,26.170,0.0000,0,0,0,100,0),
(95655880,11,1371.830,1443.820,25.570,0.0000,0,0,0,100,0),
(95655880,12,1371.830,1472.100,27.610,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565596, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655960,1,2033.790,596.560,67.700,0.0000,0,0,0,100,0),
(95655960,2,2040.910,609.490,67.620,0.0000,0,0,0,100,0),
(95655960,3,2026.670,640.000,66.690,0.0000,0,0,0,100,0),
(95655960,4,2019.050,656.050,66.480,0.0000,0,0,0,100,0),
(95655960,5,1997.355,664.395,67.220,0.0000,0,0,0,100,0),
(95655960,6,1975.660,672.740,67.960,0.0000,0,0,0,100,0),
(95655960,7,1949.320,668.333,71.453,0.0000,0,0,0,100,0),
(95655960,8,1922.980,663.927,74.947,0.0000,0,0,0,100,0),
(95655960,9,1896.640,659.520,78.440,0.0000,0,0,0,100,0),
(95655960,10,1886.985,635.630,79.325,0.0000,0,0,0,100,0),
(95655960,11,1877.330,611.740,80.210,0.0000,0,0,0,100,0),
(95655960,12,1900.455,591.490,77.105,0.0000,0,0,0,100,0),
(95655960,13,1923.580,571.240,74.000,0.0000,0,0,0,100,0),
(95655960,14,1941.330,576.000,73.630,0.0000,0,0,0,100,0),
(95655960,15,1960.570,592.740,73.920,0.0000,0,0,0,100,0),
(95655960,16,1966.670,604.000,72.560,0.0000,0,0,0,100,0),
(95655960,17,1999.470,616.800,67.490,0.0000,0,0,0,100,0),
(95655960,18,2000.530,616.800,67.490,0.0000,0,0,0,100,0),
(95655960,19,2033.790,596.560,67.700,0.0000,0,0,0,100,0),
(95655960,20,2040.910,609.490,67.620,0.0000,0,0,0,100,0),
(95655960,21,2026.670,640.000,66.690,0.0000,0,0,0,100,0),
(95655960,22,2019.050,656.050,66.480,0.0000,0,0,0,100,0),
(95655960,23,2026.670,618.670,67.760,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565597, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95655970;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95655970,1,1975.760,672.430,67.950,0.0000,0,0,0,100,0),
(95655970,2,1984.000,700.710,68.810,0.0000,0,0,0,100,0),
(95655970,3,1975.760,729.000,68.540,0.0000,0,0,0,100,0),
(95655970,4,1945.190,739.480,72.780,0.0000,0,0,0,100,0),
(95655970,5,1919.200,729.000,75.710,0.0000,0,0,0,100,0),
(95655970,6,1907.480,700.710,77.380,0.0000,0,0,0,100,0),
(95655970,7,1919.200,672.430,75.060,0.0000,0,0,0,100,0),
(95655970,8,1947.480,660.710,70.830,0.0000,0,0,0,100,0),
(95655970,9,1975.760,672.430,67.950,0.0000,0,0,0,100,0),
(95655970,10,1984.000,700.710,68.810,0.0000,0,0,0,100,0),
(95655970,11,1975.760,729.000,68.540,0.0000,0,0,0,100,0),
(95655970,12,1975.760,700.715,68.245,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Basilisk Rider (42711) guid 9565603, Deepholm: pauses 4 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656030;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656030,1,2058.370,-354.491,179.557,0.8491,4000,0,0,100,0),
(95656030,2,2057.710,-355.241,179.557,3.9907,4000,0,0,100,0),
(95656030,3,2057.710,-355.241,177.794,0.0000,0,0,0,100,0),
(95656030,4,2057.710,-355.241,177.794,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226637, Deepholm: walks back the way it came instead of cutting 654 yd straight back; pauses 5 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2266370;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2266370,1,1775.670,-216.305,125.295,0.4019,6000,0,0,100,0),
(2266370,2,1774.750,-216.696,125.295,0.0000,0,0,0,100,0),
(2266370,3,1705.690,-233.080,78.720,0.0000,0,0,0,100,0),
(2266370,4,1658.440,-241.936,45.943,0.0000,0,0,0,100,0),
(2266370,5,1631.590,-247.800,35.998,0.0000,0,0,0,100,0),
(2266370,6,1596.550,-254.538,36.609,0.0000,0,0,0,100,0),
(2266370,7,1527.300,-258.396,49.915,0.0000,0,0,0,100,0),
(2266370,8,1437.970,-260.559,49.915,0.0000,0,0,0,100,0),
(2266370,9,1342.590,-254.458,49.915,0.0000,0,0,0,100,0),
(2266370,10,1242.890,-178.248,64.387,0.0000,0,0,0,100,0),
(2266370,11,1194.075,-116.234,64.387,0.0000,0,0,0,100,0),
(2266370,12,1145.260,-54.221,64.387,0.0000,0,0,0,100,0),
(2266370,13,1145.260,-54.221,64.387,0.0000,5000,0,0,100,0),
(2266370,14,1145.260,-54.221,64.387,0.0000,0,0,0,100,0),
(2266370,15,1194.075,-116.234,64.387,0.0000,0,0,0,100,0),
(2266370,16,1242.890,-178.248,64.387,0.0000,0,0,0,100,0),
(2266370,17,1342.590,-254.458,49.915,0.0000,0,0,0,100,0),
(2266370,18,1437.970,-260.559,49.915,0.0000,0,0,0,100,0),
(2266370,19,1527.300,-258.396,49.915,0.0000,0,0,0,100,0),
(2266370,20,1596.550,-254.538,36.609,0.0000,0,0,0,100,0),
(2266370,21,1631.590,-247.800,35.998,0.0000,0,0,0,100,0),
(2266370,22,1658.440,-241.936,45.943,0.0000,0,0,0,100,0),
(2266370,23,1705.690,-233.080,78.720,0.0000,0,0,0,100,0),
(2266370,24,1774.750,-216.696,125.295,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226639, Deepholm: walks back the way it came instead of cutting 399 yd straight back; pauses 6 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2266390;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2266390,1,1806.920,-248.606,137.274,5.1014,8000,0,0,100,0),
(2266390,2,1806.540,-247.679,137.274,0.0000,0,0,0,100,0),
(2266390,3,1796.820,-219.424,103.669,0.0000,0,0,0,100,0),
(2266390,4,1775.370,-169.146,62.947,0.0000,0,0,0,100,0),
(2266390,5,1762.750,-136.533,45.114,0.0000,0,0,0,100,0),
(2266390,6,1752.130,-95.609,45.114,0.0000,0,0,0,100,0),
(2266390,7,1741.450,-45.139,50.085,0.0000,0,0,0,100,0),
(2266390,8,1740.600,59.965,79.739,0.0000,0,0,0,100,0),
(2266390,9,1748.080,144.865,106.521,0.0000,0,0,0,100,0),
(2266390,10,1748.080,144.865,106.521,0.0000,6000,0,0,100,0),
(2266390,11,1748.080,144.865,106.521,0.0000,0,0,0,100,0),
(2266390,12,1740.600,59.965,79.739,0.0000,0,0,0,100,0),
(2266390,13,1741.450,-45.139,50.085,0.0000,0,0,0,100,0),
(2266390,14,1752.130,-95.609,45.114,0.0000,0,0,0,100,0),
(2266390,15,1762.750,-136.533,45.114,0.0000,0,0,0,100,0),
(2266390,16,1775.370,-169.146,62.947,0.0000,0,0,0,100,0),
(2266390,17,1796.820,-219.424,103.669,0.0000,0,0,0,100,0),
(2266390,18,1806.540,-247.679,137.274,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226658, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2266580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2266580,1,1432.480,-229.790,43.620,0.0000,0,0,0,100,0),
(2266580,2,1444.540,-229.060,47.930,0.0000,0,0,0,100,0),
(2266580,3,1444.540,-229.060,47.930,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226704, Deepholm: walks back the way it came instead of cutting 386 yd straight back; pauses 7 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2267040;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267040,1,1502.710,-253.987,86.728,4.1183,4000,0,0,100,0),
(2267040,2,1503.270,-253.158,86.728,0.0000,0,0,0,100,0),
(2267040,3,1506.050,-249.286,86.548,0.0000,0,0,0,100,0),
(2267040,4,1518.810,-228.069,63.048,0.0000,0,0,0,100,0),
(2267040,5,1525.910,-217.311,58.104,0.0000,0,0,0,100,0),
(2267040,6,1543.220,-191.194,55.965,0.0000,0,0,0,100,0),
(2267040,7,1565.390,-154.481,60.687,0.0000,0,0,0,100,0),
(2267040,8,1581.650,-93.875,68.187,0.0000,0,0,0,100,0),
(2267040,9,1537.610,20.602,68.187,0.0000,0,0,0,100,0),
(2267040,10,1458.290,129.075,68.187,0.0000,0,0,0,100,0),
(2267040,11,1458.290,129.075,68.187,0.0000,7000,0,0,100,0),
(2267040,12,1458.290,129.075,68.187,0.0000,0,0,0,100,0),
(2267040,13,1537.610,20.602,68.187,0.0000,0,0,0,100,0),
(2267040,14,1581.650,-93.875,68.187,0.0000,0,0,0,100,0),
(2267040,15,1565.390,-154.481,60.687,0.0000,0,0,0,100,0),
(2267040,16,1543.220,-191.194,55.965,0.0000,0,0,0,100,0),
(2267040,17,1525.910,-217.311,58.104,0.0000,0,0,0,100,0),
(2267040,18,1518.810,-228.069,63.048,0.0000,0,0,0,100,0),
(2267040,19,1506.050,-249.286,86.548,0.0000,0,0,0,100,0),
(2267040,20,1503.270,-253.158,86.728,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226705, Deepholm: walks back the way it came instead of cutting 320 yd straight back; pauses 7 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2267050;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267050,1,1484.430,-109.738,91.536,2.5137,6000,0,0,100,0),
(2267050,2,1485.240,-110.326,91.536,0.0000,0,0,0,100,0),
(2267050,3,1492.670,-115.031,88.697,0.0000,0,0,0,100,0),
(2267050,4,1510.070,-126.288,72.447,0.0000,0,0,0,100,0),
(2267050,5,1529.290,-140.163,67.253,0.0000,0,0,0,100,0),
(2267050,6,1559.210,-163.762,63.808,0.0000,0,0,0,100,0),
(2267050,7,1594.620,-190.293,77.364,0.0000,0,0,0,100,0),
(2267050,8,1649.560,-236.649,117.086,0.0000,0,0,0,100,0),
(2267050,9,1702.810,-316.858,200.058,0.0000,0,0,0,100,0),
(2267050,10,1702.810,-316.858,200.058,0.0000,7000,0,0,100,0),
(2267050,11,1702.810,-316.858,200.058,0.0000,0,0,0,100,0),
(2267050,12,1649.560,-236.649,117.086,0.0000,0,0,0,100,0),
(2267050,13,1594.620,-190.293,77.364,0.0000,0,0,0,100,0),
(2267050,14,1559.210,-163.762,63.808,0.0000,0,0,0,100,0),
(2267050,15,1529.290,-140.163,67.253,0.0000,0,0,0,100,0),
(2267050,16,1510.070,-126.288,72.447,0.0000,0,0,0,100,0),
(2267050,17,1492.670,-115.031,88.697,0.0000,0,0,0,100,0),
(2267050,18,1485.240,-110.326,91.536,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226715, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2267150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267150,1,1557.330,-113.140,19.160,0.0000,0,0,0,100,0),
(2267150,2,1578.670,-129.120,13.740,0.0000,0,0,0,100,0),
(2267150,3,1578.670,-129.120,13.740,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226743, Deepholm: walks back the way it came instead of cutting 447 yd straight back; pauses 6 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2267430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267430,1,1699.460,-315.067,110.640,5.2360,4000,0,0,100,0),
(2267430,2,1698.960,-314.201,110.640,0.0000,0,0,0,100,0),
(2267430,3,1694.930,-289.345,99.230,0.0000,0,0,0,100,0),
(2267430,4,1682.280,-250.819,62.035,0.0000,0,0,0,100,0),
(2267430,5,1669.570,-199.385,40.758,0.0000,0,0,0,100,0),
(2267430,6,1658.320,-145.240,40.758,0.0000,0,0,0,100,0),
(2267430,7,1636.320,-50.111,57.952,0.0000,0,0,0,100,0),
(2267430,8,1584.640,-2.628,72.202,0.0000,0,0,0,100,0),
(2267430,9,1500.400,-4.269,89.924,0.0000,0,0,0,100,0),
(2267430,10,1361.510,-22.146,112.341,0.0000,0,0,0,100,0),
(2267430,11,1361.510,-22.146,112.341,0.0000,6000,0,0,100,0),
(2267430,12,1361.510,-22.146,112.341,0.0000,0,0,0,100,0),
(2267430,13,1500.400,-4.269,89.924,0.0000,0,0,0,100,0),
(2267430,14,1584.640,-2.628,72.202,0.0000,0,0,0,100,0),
(2267430,15,1636.320,-50.111,57.952,0.0000,0,0,0,100,0),
(2267430,16,1658.320,-145.240,40.758,0.0000,0,0,0,100,0),
(2267430,17,1669.570,-199.385,40.758,0.0000,0,0,0,100,0),
(2267430,18,1682.280,-250.819,62.035,0.0000,0,0,0,100,0),
(2267430,19,1694.930,-289.345,99.230,0.0000,0,0,0,100,0),
(2267430,20,1698.960,-314.201,110.640,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226763, Deepholm: walks back the way it came instead of cutting 201 yd straight back; pauses 4 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2267630;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267630,1,1733.990,-276.426,108.076,3.5945,6000,0,0,100,0),
(2267630,2,1734.890,-275.988,108.076,0.0000,0,0,0,100,0),
(2267630,3,1743.560,-271.144,102.702,0.0000,0,0,0,100,0),
(2267630,4,1792.770,-246.502,64.563,0.0000,0,0,0,100,0),
(2267630,5,1832.530,-224.193,40.785,0.0000,0,0,0,100,0),
(2267630,6,1857.660,-205.563,36.507,0.0000,0,0,0,100,0),
(2267630,7,1879.690,-185.620,37.757,0.0000,0,0,0,100,0),
(2267630,8,1896.160,-150.490,61.591,0.0000,0,0,0,100,0),
(2267630,9,1871.850,-126.253,95.352,0.0000,0,0,0,100,0),
(2267630,10,1825.820,-99.766,136.602,0.0000,0,0,0,100,0),
(2267630,11,1825.820,-99.766,136.602,0.0000,4000,0,0,100,0),
(2267630,12,1825.820,-99.766,136.602,0.0000,0,0,0,100,0),
(2267630,13,1871.850,-126.253,95.352,0.0000,0,0,0,100,0),
(2267630,14,1896.160,-150.490,61.591,0.0000,0,0,0,100,0),
(2267630,15,1879.690,-185.620,37.757,0.0000,0,0,0,100,0),
(2267630,16,1857.660,-205.563,36.507,0.0000,0,0,0,100,0),
(2267630,17,1832.530,-224.193,40.785,0.0000,0,0,0,100,0),
(2267630,18,1792.770,-246.502,64.563,0.0000,0,0,0,100,0),
(2267630,19,1743.560,-271.144,102.702,0.0000,0,0,0,100,0),
(2267630,20,1734.890,-275.988,108.076,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226782, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2267820;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267820,1,1557.330,-113.140,19.160,0.0000,0,0,0,100,0),
(2267820,2,1578.670,-129.120,13.740,0.0000,0,0,0,100,0),
(2267820,3,1578.670,-129.120,13.740,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 227051, Deepholm: moved points onto the walkable surface; dropped 5 unreachable point(s); closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2270510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2270510,1,1713.600,153.870,85.890,0.0000,0,0,0,100,0),
(2270510,2,1713.600,153.870,85.890,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 9784675, Deepholm: walks back the way it came instead of cutting 447 yd straight back; pauses 8 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97846750;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97846750,1,1699.460,-315.067,110.640,5.2360,4000,0,0,100,0),
(97846750,2,1698.960,-314.201,110.640,0.0000,0,0,0,100,0),
(97846750,3,1694.930,-289.345,99.230,0.0000,0,0,0,100,0),
(97846750,4,1682.280,-250.819,62.035,0.0000,0,0,0,100,0),
(97846750,5,1669.570,-199.385,40.758,0.0000,0,0,0,100,0),
(97846750,6,1658.320,-145.240,40.758,0.0000,0,0,0,100,0),
(97846750,7,1636.320,-50.111,57.952,0.0000,0,0,0,100,0),
(97846750,8,1584.640,-2.628,72.202,0.0000,0,0,0,100,0),
(97846750,9,1500.400,-4.269,89.924,0.0000,0,0,0,100,0),
(97846750,10,1361.510,-22.146,112.341,0.0000,0,0,0,100,0),
(97846750,11,1361.510,-22.146,112.341,0.0000,8000,0,0,100,0),
(97846750,12,1361.510,-22.146,112.341,0.0000,0,0,0,100,0),
(97846750,13,1500.400,-4.269,89.924,0.0000,0,0,0,100,0),
(97846750,14,1584.640,-2.628,72.202,0.0000,0,0,0,100,0),
(97846750,15,1636.320,-50.111,57.952,0.0000,0,0,0,100,0),
(97846750,16,1658.320,-145.240,40.758,0.0000,0,0,0,100,0),
(97846750,17,1669.570,-199.385,40.758,0.0000,0,0,0,100,0),
(97846750,18,1682.280,-250.819,62.035,0.0000,0,0,0,100,0),
(97846750,19,1694.930,-289.345,99.230,0.0000,0,0,0,100,0),
(97846750,20,1698.960,-314.201,110.640,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Living Blood (43123) guid 226676, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2266760;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2266760,1,805.794,362.477,-72.896,0.0000,3000,0,0,100,0),
(2266760,2,806.256,363.363,-72.896,0.0000,0,0,0,100,0),
(2266760,3,804.869,360.336,-71.396,0.0000,7000,0,0,100,0),
(2266760,4,804.869,360.336,-71.396,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Living Blood (43123) guid 226678, Deepholm: pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2266780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2266780,1,804.831,341.211,-73.896,6.1699,5000,0,0,100,0),
(2266780,2,803.838,341.324,-73.896,3.0283,7000,0,0,100,0),
(2266780,3,803.373,339.472,-73.646,0.0000,0,0,0,100,0),
(2266780,4,803.373,339.472,-73.646,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Living Blood (43123) guid 228115, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2281150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2281150,1,840.935,-14.214,-68.496,0.0000,7000,0,0,100,0),
(2281150,2,839.937,-14.154,-68.496,0.0000,0,0,0,100,0),
(2281150,3,842.869,-14.787,-67.621,0.0000,3000,0,0,100,0),
(2281150,4,843.472,-14.919,-67.621,0.0000,0,0,0,100,0),
(2281150,5,843.472,-14.919,-67.621,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Living Blood (43123) guid 231006, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2310060;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2310060,1,805.794,362.477,-72.896,0.0000,6000,0,0,100,0),
(2310060,2,806.256,363.363,-72.896,0.0000,0,0,0,100,0),
(2310060,3,804.869,360.336,-71.396,0.0000,6000,0,0,100,0),
(2310060,4,804.869,360.336,-71.396,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Living Blood (43123) guid 231007, Deepholm: pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2310070;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2310070,1,804.831,341.211,-73.896,6.1699,7000,0,0,100,0),
(2310070,2,803.838,341.324,-73.896,3.0283,4000,0,0,100,0),
(2310070,3,803.373,339.472,-73.646,0.0000,0,0,0,100,0),
(2310070,4,803.373,339.472,-73.646,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 228237, Deepholm: pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2282370;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282370,1,544.722,-636.997,154.606,3.7285,8000,0,0,100,0),
(2282370,2,545.555,-636.443,154.606,0.5869,8000,0,0,100,0),
(2282370,3,545.978,-638.725,154.731,0.0000,0,0,0,100,0),
(2282370,4,545.978,-638.725,154.731,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 228267, Deepholm: pauses 5 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2282670;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282670,1,631.064,-699.425,149.135,4.0661,4000,0,0,100,0),
(2282670,2,631.666,-698.627,149.135,0.9245,5000,0,0,100,0),
(2282670,3,630.833,-701.567,149.045,0.0000,0,0,0,100,0),
(2282670,4,630.833,-701.567,149.045,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 228284, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2282840;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282840,1,726.535,-724.009,146.428,0.0000,3000,0,0,100,0),
(2282840,2,726.131,-724.924,146.428,0.0000,0,0,0,100,0),
(2282840,3,728.451,-727.043,145.928,0.0000,7000,0,0,100,0),
(2282840,4,728.451,-727.043,145.928,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 228367, Deepholm: pauses 4 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2283670;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2283670,1,577.832,-572.162,155.918,0.0100,3000,0,0,100,0),
(2283670,2,576.832,-572.172,155.918,3.1516,4000,0,0,100,0),
(2283670,3,578.100,-572.227,155.918,0.0000,0,0,0,100,0),
(2283670,4,578.100,-572.227,155.918,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 231173, Deepholm: pauses 3 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2311730;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2311730,1,577.832,-572.162,155.918,0.0100,7000,0,0,100,0),
(2311730,2,576.832,-572.172,155.918,3.1516,3000,0,0,100,0),
(2311730,3,578.100,-572.227,155.918,0.0000,0,0,0,100,0),
(2311730,4,578.100,-572.227,155.918,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 231179, Deepholm: pauses 7 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2311790;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2311790,1,544.722,-636.997,154.606,3.7285,6000,0,0,100,0),
(2311790,2,545.555,-636.443,154.606,0.5869,7000,0,0,100,0),
(2311790,3,545.978,-638.725,154.731,0.0000,0,0,0,100,0),
(2311790,4,545.978,-638.725,154.731,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 231181, Deepholm: pauses 3 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2311810;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2311810,1,544.851,-584.443,158.010,2.0796,3000,0,0,100,0),
(2311810,2,545.338,-585.316,158.010,5.2212,3000,0,0,100,0),
(2311810,3,546.830,-583.191,158.260,0.0000,0,0,0,100,0),
(2311810,4,546.830,-583.191,158.260,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Jaspertip Crystal-gorger (43171) guid 9565604, Deepholm: dropped 2 unreachable point(s)
DELETE FROM `waypoint_data` WHERE `id`=95656040;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656040,1,1191.470,1480.710,40.209,0.0000,0,0,0,100,0),
(95656040,2,1190.480,1480.820,40.209,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Energized Geode (43254) guid 226221, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2262210;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2262210,1,780.653,547.810,-69.969,0.0000,7000,0,0,100,0),
(2262210,2,780.225,546.906,-69.969,0.0000,0,0,0,100,0),
(2262210,3,777.299,545.806,-69.969,0.0000,3000,0,0,100,0),
(2262210,4,777.299,545.806,-69.969,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Energized Geode (43254) guid 227062, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2270620;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2270620,1,781.656,485.767,-66.380,0.0000,3000,0,0,100,0),
(2270620,2,782.247,486.574,-66.380,0.0000,0,0,0,100,0),
(2270620,3,784.536,484.152,-67.005,0.0000,4000,0,0,100,0),
(2270620,4,784.536,484.152,-67.005,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Energized Geode (43254) guid 227595, Deepholm: moved points onto the walkable surface; dropped 1 unreachable point(s); closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2275950;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2275950,1,804.190,320.000,-66.990,0.0000,0,0,0,100,0),
(2275950,2,796.760,298.665,-65.615,0.0000,0,0,0,100,0),
(2275950,3,789.330,277.330,-64.240,0.0000,0,0,0,100,0),
(2275950,4,788.300,272.490,-62.870,0.0000,0,0,0,100,0),
(2275950,5,779.200,241.600,-56.770,0.0000,0,0,0,100,0),
(2275950,6,784.450,218.090,-54.290,0.0000,0,0,0,100,0),
(2275950,7,768.000,212.000,-55.710,0.0000,0,0,0,100,0),
(2275950,8,742.400,204.800,-56.770,0.0000,0,0,0,100,0),
(2275950,9,731.470,194.400,-54.910,0.0000,0,0,0,100,0),
(2275950,10,710.930,173.600,-47.170,0.0000,0,0,0,100,0),
(2275950,11,708.800,170.670,-46.640,0.0000,0,0,0,100,0),
(2275950,12,703.200,162.400,-43.970,0.0000,0,0,0,100,0),
(2275950,13,703.200,158.400,-43.170,0.0000,0,0,0,100,0),
(2275950,14,709.070,134.930,-40.770,0.0000,0,0,0,100,0),
(2275950,15,710.130,134.930,-39.970,0.0000,0,0,0,100,0),
(2275950,16,729.620,135.030,-25.280,0.0000,0,0,0,100,0),
(2275950,17,710.130,134.930,-39.970,0.0000,0,0,0,100,0),
(2275950,18,709.070,134.930,-40.770,0.0000,0,0,0,100,0),
(2275950,19,703.200,158.400,-43.170,0.0000,0,0,0,100,0),
(2275950,20,703.200,162.400,-43.970,0.0000,0,0,0,100,0),
(2275950,21,708.800,170.670,-46.640,0.0000,0,0,0,100,0),
(2275950,22,710.930,173.600,-47.170,0.0000,0,0,0,100,0),
(2275950,23,724.110,188.070,-52.570,0.0000,0,0,0,100,0),
(2275950,24,736.455,209.770,-53.605,0.0000,0,0,0,100,0),
(2275950,25,748.800,231.470,-54.640,0.0000,0,0,0,100,0),
(2275950,26,768.000,262.730,-60.650,0.0000,0,0,0,100,0),
(2275950,27,786.095,291.365,-64.100,0.0000,0,0,0,100,0),
(2275950,28,804.190,320.000,-67.550,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Energized Geode (43254) guid 228974, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2289740;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2289740,1,780.653,547.810,-69.969,0.0000,5000,0,0,100,0),
(2289740,2,780.225,546.906,-69.969,0.0000,0,0,0,100,0),
(2289740,3,777.299,545.806,-69.969,0.0000,5000,0,0,100,0),
(2289740,4,777.299,545.806,-69.969,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Energized Geode (43254) guid 231860, Deepholm: pauses 5 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2318600;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2318600,1,1437.570,901.764,-43.426,1.9598,8000,0,0,100,0),
(2318600,2,1437.950,900.837,-43.426,5.1014,5000,0,0,100,0),
(2318600,3,1435.700,902.018,-43.551,0.0000,0,0,0,100,0),
(2318600,4,1435.700,902.018,-43.551,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 9565611, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656110;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656110,1,1962.950,-437.804,245.080,0.0000,7000,0,0,100,0),
(95656110,2,1961.950,-437.743,245.080,0.0000,0,0,0,100,0),
(95656110,3,1967.140,-437.668,245.100,0.0000,6000,0,0,100,0),
(95656110,4,1967.140,-437.668,245.100,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 227425, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274250,1,1927.530,-437.841,244.832,0.0000,4000,0,0,100,0),
(2274250,2,1927.900,-436.911,244.832,0.0000,0,0,0,100,0),
(2274250,3,1926.690,-432.633,244.750,0.0000,3000,0,0,100,0),
(2274250,4,1926.690,-432.633,244.750,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 227435, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274350;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274350,1,1964.820,-441.021,245.148,0.0000,3000,0,0,100,0),
(2274350,2,1965.130,-440.069,245.148,0.0000,0,0,0,100,0),
(2274350,3,1960.450,-439.612,245.117,0.0000,7000,0,0,100,0),
(2274350,4,1960.450,-439.612,245.117,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 231843, Deepholm: pauses 6 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2318430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2318430,1,1967.300,-433.579,244.990,4.2456,5000,0,0,100,0),
(2318430,2,1967.750,-432.686,244.990,1.1040,6000,0,0,100,0),
(2318430,3,1968.640,-431.742,244.976,0.0000,0,0,0,100,0),
(2318430,4,1968.640,-431.742,244.976,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 232729, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2327290;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2327290,1,1956.300,-541.500,244.775,0.0000,5000,0,0,100,0),
(2327290,2,1956.020,-540.540,244.775,0.0000,0,0,0,100,0),
(2327290,3,1954.720,-544.452,244.878,0.0000,6000,0,0,100,0),
(2327290,4,1954.720,-544.452,244.878,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 232748, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2327480;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2327480,1,1959.910,-480.484,245.904,0.0000,5000,0,0,100,0),
(2327480,2,1960.070,-479.497,245.904,0.0000,0,0,0,100,0),
(2327480,3,1963.070,-481.277,245.786,0.0000,5000,0,0,100,0),
(2327480,4,1963.830,-481.726,245.709,0.0000,0,0,0,100,0),
(2327480,5,1963.830,-481.726,245.709,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 232781, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2327810;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2327810,1,1965.120,-439.426,245.131,0.0000,5000,0,0,100,0),
(2327810,2,1966.100,-439.203,245.131,0.0000,0,0,0,100,0),
(2327810,3,1964.210,-439.796,245.139,0.0000,6000,0,0,100,0),
(2327810,4,1961.200,-440.736,245.146,0.0000,0,0,0,100,0),
(2327810,5,1961.200,-440.736,245.146,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 9565609, Deepholm: pauses 3 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656090;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656090,1,1967.480,-437.284,245.083,6.0187,7000,0,0,100,0),
(95656090,2,1966.520,-437.024,245.083,2.8771,3000,0,0,100,0),
(95656090,3,1968.690,-437.701,245.106,0.0000,0,0,0,100,0),
(95656090,4,1968.690,-437.701,245.106,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 227406, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274060;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274060,1,1927.150,-423.712,244.595,0.0000,5000,0,0,100,0),
(2274060,2,1927.110,-424.711,244.595,0.0000,0,0,0,100,0),
(2274060,3,1924.670,-426.508,244.624,0.0000,4000,0,0,100,0),
(2274060,4,1924.670,-426.508,244.624,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 227408, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274080;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274080,1,1927.320,-426.747,244.649,0.0000,4000,0,0,100,0),
(2274080,2,1928.150,-427.300,244.649,0.0000,0,0,0,100,0),
(2274080,3,1926.750,-422.460,244.550,0.0000,5000,0,0,100,0),
(2274080,4,1926.750,-422.460,244.550,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 227412, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274120;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274120,1,1923.870,-436.553,244.812,0.0000,5000,0,0,100,0),
(2274120,2,1924.790,-436.945,244.812,0.0000,0,0,0,100,0),
(2274120,3,1927.600,-433.652,244.774,0.0000,5000,0,0,100,0),
(2274120,4,1927.600,-433.652,244.774,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 227423, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274230;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274230,1,1956.210,-461.407,245.420,0.0000,7000,0,0,100,0),
(2274230,2,1957.210,-461.377,245.420,0.0000,0,0,0,100,0),
(2274230,3,1957.740,-459.962,245.546,0.0000,4000,0,0,100,0),
(2274230,4,1958.530,-457.871,245.656,0.0000,0,0,0,100,0),
(2274230,5,1958.530,-457.871,245.656,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 227438, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274380;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274380,1,1961.100,-466.454,245.788,0.0000,7000,0,0,100,0),
(2274380,2,1962.050,-466.757,245.788,0.0000,0,0,0,100,0),
(2274380,3,1963.310,-464.983,245.712,0.0000,4000,0,0,100,0),
(2274380,4,1963.510,-464.698,245.671,0.0000,0,0,0,100,0),
(2274380,5,1963.510,-464.698,245.671,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 232750, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2327500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2327500,1,1958.700,-467.177,245.922,0.0000,5000,0,0,100,0),
(2327500,2,1958.490,-468.155,245.922,0.0000,0,0,0,100,0),
(2327500,3,1961.550,-466.751,245.794,0.0000,7000,0,0,100,0),
(2327500,4,1961.550,-466.751,245.794,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 232756, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2327560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2327560,1,1969.190,-489.258,245.459,0.0000,5000,0,0,100,0),
(2327560,2,1968.210,-489.054,245.459,0.0000,0,0,0,100,0),
(2327560,3,1966.550,-489.467,245.601,0.0000,5000,0,0,100,0),
(2327560,4,1963.420,-490.246,245.513,0.0000,0,0,0,100,0),
(2327560,5,1963.420,-490.246,245.513,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 232762, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2327620;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2327620,1,1972.710,-501.217,245.317,0.0000,3000,0,0,100,0),
(2327620,2,1972.360,-500.281,245.317,0.0000,0,0,0,100,0),
(2327620,3,1972.960,-501.729,245.360,0.0000,6000,0,0,100,0),
(2327620,4,1974.070,-504.438,245.263,0.0000,0,0,0,100,0),
(2327620,5,1974.070,-504.438,245.263,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 9565613, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656130;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656130,1,1950.740,-460.941,245.776,0.0000,6000,0,0,100,0),
(95656130,2,1949.760,-460.753,245.776,0.0000,0,0,0,100,0),
(95656130,3,1946.010,-458.359,245.863,0.0000,6000,0,0,100,0),
(95656130,4,1946.010,-458.359,245.863,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 9565614, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656140,1,1967.280,-440.933,245.176,0.0000,3000,0,0,100,0),
(95656140,2,1968.250,-441.149,245.176,0.0000,0,0,0,100,0),
(95656140,3,1969.630,-443.859,245.249,0.0000,7000,0,0,100,0),
(95656140,4,1970.490,-445.561,245.296,0.0000,0,0,0,100,0),
(95656140,5,1970.490,-445.561,245.296,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Red Mist (43370) guid 9783642, Deepholm: walks back the way it came instead of cutting 141 yd straight back; pauses 5 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836420;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836420,1,1409.310,-741.757,280.019,1.9498,3000,0,0,100,0),
(97836420,2,1409.680,-742.686,280.019,0.0000,0,0,0,100,0),
(97836420,3,1406.290,-734.149,280.289,0.0000,0,0,0,100,0),
(97836420,4,1400.540,-722.545,280.007,0.0000,0,0,0,100,0),
(97836420,5,1407.650,-719.352,280.353,0.0000,0,0,0,100,0),
(97836420,6,1407.280,-707.582,280.023,0.0000,0,0,0,100,0),
(97836420,7,1401.650,-698.396,279.432,0.0000,0,0,0,100,0),
(97836420,8,1392.170,-692.858,279.203,0.0000,0,0,0,100,0),
(97836420,9,1385.280,-680.200,279.099,0.0000,0,0,0,100,0),
(97836420,10,1380.480,-665.894,279.089,0.0000,0,0,0,100,0),
(97836420,11,1378.730,-649.047,279.884,0.0000,0,0,0,100,0),
(97836420,12,1377.920,-631.156,280.573,0.0000,0,0,0,100,0),
(97836420,13,1372.920,-616.313,280.693,0.0000,0,0,0,100,0),
(97836420,14,1371.650,-606.128,282.796,0.0000,0,0,0,100,0),
(97836420,15,1371.650,-606.128,282.796,0.0000,5000,0,0,100,0),
(97836420,16,1371.650,-606.128,282.796,0.0000,0,0,0,100,0),
(97836420,17,1372.920,-616.313,280.693,0.0000,0,0,0,100,0),
(97836420,18,1377.920,-631.156,280.573,0.0000,0,0,0,100,0),
(97836420,19,1378.730,-649.047,279.884,0.0000,0,0,0,100,0),
(97836420,20,1380.480,-665.894,279.089,0.0000,0,0,0,100,0),
(97836420,21,1385.280,-680.200,279.099,0.0000,0,0,0,100,0),
(97836420,22,1392.170,-692.858,279.203,0.0000,0,0,0,100,0),
(97836420,23,1401.650,-698.396,279.432,0.0000,0,0,0,100,0),
(97836420,24,1407.280,-707.582,280.023,0.0000,0,0,0,100,0),
(97836420,25,1407.650,-719.352,280.353,0.0000,0,0,0,100,0),
(97836420,26,1400.540,-722.545,280.007,0.0000,0,0,0,100,0),
(97836420,27,1406.290,-734.149,280.289,0.0000,0,0,0,100,0),
(97836420,28,1409.680,-742.686,280.019,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Red Mist (43370) guid 9783641, Deepholm: walks back the way it came instead of cutting 164 yd straight back; pauses 7 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836410;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836410,1,1369.840,-778.151,279.205,4.6223,3000,0,0,100,0),
(97836410,2,1369.930,-777.155,279.205,0.0000,0,0,0,100,0),
(97836410,3,1369.040,-787.101,278.191,0.0000,0,0,0,100,0),
(97836410,4,1373.780,-796.816,278.378,0.0000,0,0,0,100,0),
(97836410,5,1373.630,-806.509,278.599,0.0000,0,0,0,100,0),
(97836410,6,1370.220,-817.267,278.821,0.0000,0,0,0,100,0),
(97836410,7,1360.590,-813.248,278.763,0.0000,0,0,0,100,0),
(97836410,8,1350.450,-814.835,279.696,0.0000,0,0,0,100,0),
(97836410,9,1340.440,-829.372,278.773,0.0000,0,0,0,100,0),
(97836410,10,1344.640,-839.134,278.240,0.0000,0,0,0,100,0),
(97836410,11,1345.810,-854.965,278.682,0.0000,0,0,0,100,0),
(97836410,12,1337.750,-869.503,279.309,0.0000,0,0,0,100,0),
(97836410,13,1337.880,-889.071,278.505,0.0000,0,0,0,100,0),
(97836410,14,1345.430,-894.502,277.634,0.0000,0,0,0,100,0),
(97836410,15,1336.550,-900.535,279.889,0.0000,0,0,0,100,0),
(97836410,16,1327.170,-911.115,278.549,0.0000,0,0,0,100,0),
(97836410,17,1315.290,-925.300,278.542,0.0000,0,0,0,100,0),
(97836410,18,1300.020,-925.241,280.064,0.0000,0,0,0,100,0),
(97836410,19,1280.950,-912.964,283.808,0.0000,0,0,0,100,0),
(97836410,20,1263.770,-903.149,281.987,0.0000,0,0,0,100,0),
(97836410,21,1263.770,-903.149,281.987,0.0000,7000,0,0,100,0),
(97836410,22,1263.770,-903.149,281.987,0.0000,0,0,0,100,0),
(97836410,23,1280.950,-912.964,283.808,0.0000,0,0,0,100,0),
(97836410,24,1300.020,-925.241,280.064,0.0000,0,0,0,100,0),
(97836410,25,1315.290,-925.300,278.542,0.0000,0,0,0,100,0),
(97836410,26,1327.170,-911.115,278.549,0.0000,0,0,0,100,0),
(97836410,27,1336.550,-900.535,279.889,0.0000,0,0,0,100,0),
(97836410,28,1345.430,-894.502,277.634,0.0000,0,0,0,100,0),
(97836410,29,1337.880,-889.071,278.505,0.0000,0,0,0,100,0),
(97836410,30,1337.750,-869.503,279.309,0.0000,0,0,0,100,0),
(97836410,31,1345.810,-854.965,278.682,0.0000,0,0,0,100,0),
(97836410,32,1344.640,-839.134,278.240,0.0000,0,0,0,100,0),
(97836410,33,1340.440,-829.372,278.773,0.0000,0,0,0,100,0),
(97836410,34,1350.450,-814.835,279.696,0.0000,0,0,0,100,0),
(97836410,35,1360.590,-813.248,278.763,0.0000,0,0,0,100,0),
(97836410,36,1370.220,-817.267,278.821,0.0000,0,0,0,100,0),
(97836410,37,1373.630,-806.509,278.599,0.0000,0,0,0,100,0),
(97836410,38,1373.780,-796.816,278.378,0.0000,0,0,0,100,0),
(97836410,39,1369.040,-787.101,278.191,0.0000,0,0,0,100,0),
(97836410,40,1369.930,-777.155,279.205,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Red Mist (43370) guid 9783630, Deepholm: moved points onto the walkable surface; closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=97836300;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836300,1,1738.610,-784.540,279.760,0.0000,0,0,0,100,0),
(97836300,2,1737.980,-785.314,279.760,0.0000,0,0,0,100,0),
(97836300,3,1746.550,-774.826,279.353,0.0000,0,0,0,100,0),
(97836300,4,1750.400,-759.887,278.309,0.0000,0,0,0,100,0),
(97836300,5,1738.940,-748.415,278.947,0.0000,0,0,0,100,0),
(97836300,6,1731.730,-729.278,276.333,0.0000,0,0,0,100,0),
(97836300,7,1724.610,-717.976,277.389,0.0000,0,0,0,100,0),
(97836300,8,1714.590,-716.903,277.512,0.0000,0,0,0,100,0),
(97836300,9,1701.600,-724.854,278.523,0.0000,0,0,0,100,0),
(97836300,10,1689.810,-738.151,277.997,0.0000,0,0,0,100,0),
(97836300,11,1682.700,-756.109,278.494,0.0000,0,0,0,100,0),
(97836300,12,1682.700,-756.109,278.494,0.0000,0,0,0,100,0),
(97836300,13,1710.650,-770.320,271.400,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Red Mist (43370) guid 9783629, Deepholm: walks back the way it came instead of cutting 141 yd straight back; pauses 4 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836290;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836290,1,1409.310,-741.757,280.019,1.9498,6000,0,0,100,0),
(97836290,2,1409.680,-742.686,280.019,0.0000,0,0,0,100,0),
(97836290,3,1406.290,-734.149,280.289,0.0000,0,0,0,100,0),
(97836290,4,1400.540,-722.545,280.007,0.0000,0,0,0,100,0),
(97836290,5,1407.650,-719.352,280.353,0.0000,0,0,0,100,0),
(97836290,6,1407.280,-707.582,280.023,0.0000,0,0,0,100,0),
(97836290,7,1401.650,-698.396,279.432,0.0000,0,0,0,100,0),
(97836290,8,1392.170,-692.858,279.203,0.0000,0,0,0,100,0),
(97836290,9,1385.280,-680.200,279.099,0.0000,0,0,0,100,0),
(97836290,10,1380.480,-665.894,279.089,0.0000,0,0,0,100,0),
(97836290,11,1378.730,-649.047,279.884,0.0000,0,0,0,100,0),
(97836290,12,1377.920,-631.156,280.573,0.0000,0,0,0,100,0),
(97836290,13,1372.920,-616.313,280.693,0.0000,0,0,0,100,0),
(97836290,14,1371.650,-606.128,282.796,0.0000,0,0,0,100,0),
(97836290,15,1371.650,-606.128,282.796,0.0000,4000,0,0,100,0),
(97836290,16,1371.650,-606.128,282.796,0.0000,0,0,0,100,0),
(97836290,17,1372.920,-616.313,280.693,0.0000,0,0,0,100,0),
(97836290,18,1377.920,-631.156,280.573,0.0000,0,0,0,100,0),
(97836290,19,1378.730,-649.047,279.884,0.0000,0,0,0,100,0),
(97836290,20,1380.480,-665.894,279.089,0.0000,0,0,0,100,0),
(97836290,21,1385.280,-680.200,279.099,0.0000,0,0,0,100,0),
(97836290,22,1392.170,-692.858,279.203,0.0000,0,0,0,100,0),
(97836290,23,1401.650,-698.396,279.432,0.0000,0,0,0,100,0),
(97836290,24,1407.280,-707.582,280.023,0.0000,0,0,0,100,0),
(97836290,25,1407.650,-719.352,280.353,0.0000,0,0,0,100,0),
(97836290,26,1400.540,-722.545,280.007,0.0000,0,0,0,100,0),
(97836290,27,1406.290,-734.149,280.289,0.0000,0,0,0,100,0),
(97836290,28,1409.680,-742.686,280.019,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Red Mist (43370) guid 9783627, Deepholm: walks back the way it came instead of cutting 147 yd straight back; pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97836270;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836270,1,1672.210,-748.781,278.504,3.3576,3000,0,0,100,0),
(97836270,2,1673.190,-748.566,278.504,0.0000,0,0,0,100,0),
(97836270,3,1659.580,-751.566,278.782,0.0000,0,0,0,100,0),
(97836270,4,1650.900,-759.840,278.824,0.0000,0,0,0,100,0),
(97836270,5,1640.260,-768.267,278.418,0.0000,0,0,0,100,0),
(97836270,6,1624.230,-773.655,277.587,0.0000,0,0,0,100,0),
(97836270,7,1611.710,-784.712,278.046,0.0000,0,0,0,100,0),
(97836270,8,1613.010,-797.309,280.226,0.0000,0,0,0,100,0),
(97836270,9,1619.330,-804.469,281.819,0.0000,0,0,0,100,0),
(97836270,10,1611.650,-812.903,280.122,0.0000,0,0,0,100,0),
(97836270,11,1591.230,-818.753,278.704,0.0000,0,0,0,100,0),
(97836270,12,1566.360,-818.849,278.020,0.0000,0,0,0,100,0),
(97836270,13,1551.930,-832.380,282.202,0.0000,0,0,0,100,0),
(97836270,14,1551.930,-832.380,282.202,0.0000,6000,0,0,100,0),
(97836270,15,1551.930,-832.380,282.202,0.0000,0,0,0,100,0),
(97836270,16,1566.360,-818.849,278.020,0.0000,0,0,0,100,0),
(97836270,17,1591.230,-818.753,278.704,0.0000,0,0,0,100,0),
(97836270,18,1611.650,-812.903,280.122,0.0000,0,0,0,100,0),
(97836270,19,1619.330,-804.469,281.819,0.0000,0,0,0,100,0),
(97836270,20,1613.010,-797.309,280.226,0.0000,0,0,0,100,0),
(97836270,21,1611.710,-784.712,278.046,0.0000,0,0,0,100,0),
(97836270,22,1624.230,-773.655,277.587,0.0000,0,0,0,100,0),
(97836270,23,1640.260,-768.267,278.418,0.0000,0,0,0,100,0),
(97836270,24,1650.900,-759.840,278.824,0.0000,0,0,0,100,0),
(97836270,25,1659.580,-751.566,278.782,0.0000,0,0,0,100,0),
(97836270,26,1673.190,-748.566,278.504,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 229751, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2297510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2297510,1,1034.100,1831.730,305.544,0.0000,6000,0,0,100,0),
(2297510,2,1034.680,1832.540,305.544,0.0000,0,0,0,100,0),
(2297510,3,1036.460,1835.070,305.661,0.0000,3000,0,0,100,0),
(2297510,4,1036.460,1835.070,305.661,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230736, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2307360;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2307360,1,1041.100,1944.430,305.217,0.0000,3000,0,0,100,0),
(2307360,2,1041.290,1943.450,305.217,0.0000,0,0,0,100,0),
(2307360,3,1042.330,1939.470,305.150,0.0000,7000,0,0,100,0),
(2307360,4,1042.330,1939.470,305.150,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stonescale Drake (43971) guid 231126, Deepholm: walks back the way it came instead of cutting 156 yd straight back; pauses 6 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2311260;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2311260,1,-66.004,108.469,170.195,5.1204,7000,0,0,100,0),
(2311260,2,-104.576,197.694,172.389,0.0000,0,0,0,100,0),
(2311260,3,-113.531,255.615,191.167,0.0000,0,0,0,100,0),
(2311260,4,-97.944,297.372,205.723,0.0000,0,0,0,100,0),
(2311260,5,-87.925,248.043,235.417,0.0000,0,0,0,100,0),
(2311260,6,-97.875,155.398,260.778,0.0000,0,0,0,100,0),
(2311260,7,-69.445,77.628,260.778,0.0000,0,0,0,100,0),
(2311260,8,-41.016,-0.142,260.778,0.0000,0,0,0,100,0),
(2311260,9,-60.892,-35.257,260.778,0.0000,0,0,0,100,0),
(2311260,10,-35.717,-98.389,265.620,0.0000,0,0,0,100,0),
(2311260,11,-2.502,-119.573,273.592,0.0000,0,0,0,100,0),
(2311260,12,50.590,-90.983,268.981,0.0000,0,0,0,100,0),
(2311260,13,24.238,-53.568,252.481,0.0000,0,0,0,100,0),
(2311260,14,15.134,-36.882,257.445,0.0000,0,0,0,100,0),
(2311260,15,-24.181,-3.892,218.639,0.0000,0,0,0,100,0),
(2311260,16,-31.960,30.257,187.306,0.0000,0,0,0,100,0),
(2311260,17,-66.004,108.469,170.195,0.0000,0,0,0,100,0),
(2311260,18,-104.576,197.694,172.389,0.0000,0,0,0,100,0),
(2311260,19,-113.531,255.615,191.167,1.7242,6000,0,0,100,0),
(2311260,20,-104.576,197.694,172.389,0.0000,0,0,0,100,0),
(2311260,21,-66.004,108.469,170.195,0.0000,0,0,0,100,0),
(2311260,22,-31.960,30.257,187.306,0.0000,0,0,0,100,0),
(2311260,23,-24.181,-3.892,218.639,0.0000,0,0,0,100,0),
(2311260,24,15.134,-36.882,257.445,0.0000,0,0,0,100,0),
(2311260,25,24.238,-53.568,252.481,0.0000,0,0,0,100,0),
(2311260,26,50.590,-90.983,268.981,0.0000,0,0,0,100,0),
(2311260,27,-2.502,-119.573,273.592,0.0000,0,0,0,100,0),
(2311260,28,-35.717,-98.389,265.620,0.0000,0,0,0,100,0),
(2311260,29,-60.892,-35.257,260.778,0.0000,0,0,0,100,0),
(2311260,30,-41.016,-0.142,260.778,0.0000,0,0,0,100,0),
(2311260,31,-69.445,77.628,260.778,0.0000,0,0,0,100,0),
(2311260,32,-97.875,155.398,260.778,0.0000,0,0,0,100,0),
(2311260,33,-87.925,248.043,235.417,0.0000,0,0,0,100,0),
(2311260,34,-97.944,297.372,205.723,0.0000,0,0,0,100,0),
(2311260,35,-113.531,255.615,191.167,0.0000,0,0,0,100,0),
(2311260,36,-104.576,197.694,172.389,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Jadecrest Basilisk (43981) guid 228469, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2284690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2284690,1,37.369,423.216,167.858,0.0000,7000,0,0,100,0),
(2284690,2,36.716,422.457,167.858,0.0000,0,0,0,100,0),
(2284690,3,38.713,422.586,168.608,0.0000,4000,0,0,100,0),
(2284690,4,40.226,422.686,168.983,0.0000,0,0,0,100,0),
(2284690,5,40.226,422.686,168.983,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Defaced Earthrager (44076) guid 226736, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2267360;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267360,1,1685.630,-114.410,27.909,0.0000,7000,0,0,100,0),
(2267360,2,1685.140,-113.535,27.909,0.0000,0,0,0,100,0),
(2267360,3,1681.660,-112.493,27.909,0.0000,5000,0,0,100,0),
(2267360,4,1681.660,-112.493,27.909,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Drake (44077) guid 9565616, Deepholm: walks back the way it came instead of cutting 945 yd straight back; pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656160,1,2201.940,-212.943,169.576,0.3306,8000,0,0,100,0),
(95656160,2,2200.990,-213.269,169.576,0.0000,0,0,0,100,0),
(95656160,3,2199.010,-212.472,156.465,0.0000,0,0,0,100,0),
(95656160,4,2183.570,-210.238,105.409,0.0000,0,0,0,100,0),
(95656160,5,2155.380,-201.370,72.604,0.0000,0,0,0,100,0),
(95656160,6,2096.360,-176.644,71.909,0.0000,0,0,0,100,0),
(95656160,7,2011.930,-172.977,71.909,0.0000,0,0,0,100,0),
(95656160,8,1890.170,-169.948,71.909,0.0000,0,0,0,100,0),
(95656160,9,1791.930,-139.599,71.909,0.0000,0,0,0,100,0),
(95656160,10,1729.120,-107.038,71.909,0.0000,0,0,0,100,0),
(95656160,11,1623.090,-74.490,71.909,0.0000,0,0,0,100,0),
(95656160,12,1561.170,-56.557,50.937,0.0000,0,0,0,100,0),
(95656160,13,1494.240,-33.527,25.951,0.0000,0,0,0,100,0),
(95656160,14,1427.310,-10.496,0.965,0.0000,0,0,0,100,0),
(95656160,15,1312.750,49.549,-11.952,0.0000,0,0,0,100,0),
(95656160,16,1312.750,49.549,-11.952,0.0000,4000,0,0,100,0),
(95656160,17,1312.750,49.549,-11.952,0.0000,0,0,0,100,0),
(95656160,18,1427.310,-10.496,0.965,0.0000,0,0,0,100,0),
(95656160,19,1494.240,-33.527,25.951,0.0000,0,0,0,100,0),
(95656160,20,1561.170,-56.557,50.937,0.0000,0,0,0,100,0),
(95656160,21,1623.090,-74.490,71.909,0.0000,0,0,0,100,0),
(95656160,22,1729.120,-107.038,71.909,0.0000,0,0,0,100,0),
(95656160,23,1791.930,-139.599,71.909,0.0000,0,0,0,100,0),
(95656160,24,1890.170,-169.948,71.909,0.0000,0,0,0,100,0),
(95656160,25,2011.930,-172.977,71.909,0.0000,0,0,0,100,0),
(95656160,26,2096.360,-176.644,71.909,0.0000,0,0,0,100,0),
(95656160,27,2155.380,-201.370,72.604,0.0000,0,0,0,100,0),
(95656160,28,2183.570,-210.238,105.409,0.0000,0,0,0,100,0),
(95656160,29,2199.010,-212.472,156.465,0.0000,0,0,0,100,0),
(95656160,30,2200.990,-213.269,169.576,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Earthbound Rumbler (44078) guid 9565617, Deepholm: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95656170;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656170,1,1895.680,-259.591,21.908,0.0000,0,0,0,100,0),
(95656170,2,1896.020,-260.534,21.908,0.0000,0,0,0,100,0),
(95656170,3,1892.710,-258.334,21.389,0.0000,0,0,0,100,0),
(95656170,4,1892.710,-256.250,21.389,0.0000,0,0,0,100,0),
(95656170,5,1892.710,-254.250,23.389,0.0000,0,0,0,100,0),
(95656170,6,1892.710,-253.166,24.139,0.0000,0,0,0,100,0),
(95656170,7,1892.710,-252.084,23.764,0.0000,0,0,0,100,0),
(95656170,8,1892.710,-250.084,24.389,0.0000,0,0,0,100,0),
(95656170,9,1892.710,-249.000,23.764,0.0000,0,0,0,100,0),
(95656170,10,1892.710,-248.000,22.139,0.0000,0,0,0,100,0),
(95656170,11,1892.710,-245.834,22.139,0.0000,0,0,0,100,0),
(95656170,12,1893.680,-241.951,22.764,0.0000,0,0,0,100,0),
(95656170,13,1894.230,-239.725,23.389,0.0000,0,0,0,100,0),
(95656170,14,1895.830,-233.334,23.889,0.0000,0,0,0,100,0),
(95656170,15,1887.350,-219.771,23.355,0.0000,0,0,0,100,0),
(95656170,16,1875.000,-200.000,23.230,0.0000,0,0,0,100,0),
(95656170,17,1871.850,-187.381,23.792,0.0000,0,0,0,100,0),
(95656170,18,1870.830,-183.334,23.917,0.0000,0,0,0,100,0),
(95656170,19,1870.830,-175.000,24.292,0.0000,0,0,0,100,0),
(95656170,20,1870.830,-166.666,24.542,0.0000,0,0,0,100,0),
(95656170,21,1871.160,-155.894,24.473,0.0000,0,0,0,100,0),
(95656170,22,1871.160,-155.894,24.473,0.0000,0,0,0,100,0),
(95656170,23,1874.245,-184.612,23.851,0.0000,0,0,0,100,0),
(95656170,24,1877.330,-213.330,23.230,0.0000,0,0,0,100,0),
(95656170,25,1884.530,-233.730,23.095,0.0000,0,0,0,100,0),
(95656170,26,1891.730,-254.130,22.960,0.0000,0,0,0,100,0),
(95656170,27,1892.800,-256.000,21.890,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Earthbound Rumbler (44078) guid 9565618, Deepholm: routed blocked legs along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95656180;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656180,1,1620.990,-52.197,28.583,0.0000,0,0,0,100,0),
(95656180,2,1621.230,-53.168,28.583,0.0000,0,0,0,100,0),
(95656180,3,1621.230,-52.136,28.795,0.0000,0,0,0,100,0),
(95656180,4,1621.220,-50.588,29.296,0.0000,0,0,0,100,0),
(95656180,5,1621.210,-48.262,29.543,0.0000,0,0,0,100,0),
(95656180,6,1621.330,-49.600,29.630,0.0000,0,0,0,100,0),
(95656180,7,1622.930,-51.730,29.090,0.0000,0,0,0,100,0),
(95656180,8,1625.070,-51.470,28.030,0.0000,0,0,0,100,0),
(95656180,9,1625.870,-49.600,28.030,0.0000,0,0,0,100,0),
(95656180,10,1625.600,-47.470,28.030,0.0000,0,0,0,100,0),
(95656180,11,1621.350,-46.353,28.189,0.0000,0,0,0,100,0),
(95656180,12,1622.400,-45.834,28.064,0.0000,0,0,0,100,0),
(95656180,13,1625.170,-40.514,28.814,0.0000,0,0,0,100,0),
(95656180,14,1633.920,-23.712,29.379,0.0000,0,0,0,100,0),
(95656180,15,1633.920,-23.712,29.379,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gorged Gyreworm (44259) guid 227396, Deepholm: walks back the way it came instead of cutting 202 yd straight back; pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2273960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2273960,1,1989.760,-93.678,-180.266,4.4285,8000,0,0,100,0),
(2273960,2,1990.040,-92.719,-180.266,0.0000,0,0,0,100,0),
(2273960,3,1984.360,-112.769,-177.842,0.0000,0,0,0,100,0),
(2273960,4,1981.340,-130.240,-174.230,0.0000,0,0,0,100,0),
(2273960,5,1984.540,-144.245,-172.727,0.0000,0,0,0,100,0),
(2273960,6,1990.640,-159.849,-175.440,0.0000,0,0,0,100,0),
(2273960,7,2003.290,-177.642,-177.045,0.0000,0,0,0,100,0),
(2273960,8,2022.970,-185.658,-177.045,0.0000,0,0,0,100,0),
(2273960,9,2039.510,-197.514,-176.231,0.0000,0,0,0,100,0),
(2273960,10,2048.720,-215.953,-174.127,0.0000,0,0,0,100,0),
(2273960,11,2055.890,-233.210,-170.725,0.0000,0,0,0,100,0),
(2273960,12,2067.820,-250.260,-170.497,0.0000,0,0,0,100,0),
(2273960,13,2086.450,-258.592,-170.115,0.0000,0,0,0,100,0),
(2273960,14,2099.210,-257.842,-168.058,0.0000,0,0,0,100,0),
(2273960,15,2113.200,-253.078,-165.664,0.0000,0,0,0,100,0),
(2273960,16,2113.200,-253.078,-165.664,0.0000,8000,0,0,100,0),
(2273960,17,2113.200,-253.078,-165.664,0.0000,0,0,0,100,0),
(2273960,18,2099.210,-257.842,-168.058,0.0000,0,0,0,100,0),
(2273960,19,2086.450,-258.592,-170.115,0.0000,0,0,0,100,0),
(2273960,20,2067.820,-250.260,-170.497,0.0000,0,0,0,100,0),
(2273960,21,2055.890,-233.210,-170.725,0.0000,0,0,0,100,0),
(2273960,22,2048.720,-215.953,-174.127,0.0000,0,0,0,100,0),
(2273960,23,2039.510,-197.514,-176.231,0.0000,0,0,0,100,0),
(2273960,24,2022.970,-185.658,-177.045,0.0000,0,0,0,100,0),
(2273960,25,2003.290,-177.642,-177.045,0.0000,0,0,0,100,0),
(2273960,26,1990.640,-159.849,-175.440,0.0000,0,0,0,100,0),
(2273960,27,1984.540,-144.245,-172.727,0.0000,0,0,0,100,0),
(2273960,28,1981.340,-130.240,-174.230,0.0000,0,0,0,100,0),
(2273960,29,1984.360,-112.769,-177.842,0.0000,0,0,0,100,0),
(2273960,30,1990.040,-92.719,-180.266,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gorged Gyreworm (44259) guid 227841, Deepholm: walks back the way it came instead of cutting 128 yd straight back; pauses 5 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2278410;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2278410,1,1875.040,276.679,-109.769,4.2891,3000,0,0,100,0),
(2278410,2,1875.450,277.589,-109.769,0.0000,0,0,0,100,0),
(2278410,3,1871.990,269.486,-109.239,0.0000,0,0,0,100,0),
(2278410,4,1862.160,251.082,-107.012,0.0000,0,0,0,100,0),
(2278410,5,1852.360,233.981,-101.961,0.0000,0,0,0,100,0),
(2278410,6,1843.580,218.340,-96.243,0.0000,0,0,0,100,0),
(2278410,7,1839.760,210.141,-93.296,0.0000,0,0,0,100,0),
(2278410,8,1833.000,195.337,-85.889,0.0000,0,0,0,100,0),
(2278410,9,1827.240,181.630,-75.616,0.0000,0,0,0,100,0),
(2278410,10,1818.440,171.488,-62.731,0.0000,0,0,0,100,0),
(2278410,11,1818.440,171.488,-62.731,0.0000,5000,0,0,100,0),
(2278410,12,1818.440,171.488,-62.731,0.0000,0,0,0,100,0),
(2278410,13,1827.240,181.630,-75.616,0.0000,0,0,0,100,0),
(2278410,14,1833.000,195.337,-85.889,0.0000,0,0,0,100,0),
(2278410,15,1839.760,210.141,-93.296,0.0000,0,0,0,100,0),
(2278410,16,1843.580,218.340,-96.243,0.0000,0,0,0,100,0),
(2278410,17,1852.360,233.981,-101.961,0.0000,0,0,0,100,0),
(2278410,18,1862.160,251.082,-107.012,0.0000,0,0,0,100,0),
(2278410,19,1871.990,269.486,-109.239,0.0000,0,0,0,100,0),
(2278410,20,1875.450,277.589,-109.769,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gorged Gyreworm (44259) guid 227843, Deepholm: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2278430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2278430,1,1898.950,345.122,-98.913,0.0000,0,0,0,100,0),
(2278430,2,1898.150,345.727,-98.913,0.0000,0,0,0,100,0),
(2278430,3,1912.110,333.693,-97.739,0.0000,0,0,0,100,0),
(2278430,4,1924.120,323.523,-96.582,0.0000,0,0,0,100,0),
(2278430,5,1937.880,310.545,-94.533,0.0000,0,0,0,100,0),
(2278430,6,1951.260,300.672,-92.093,0.0000,0,0,0,100,0),
(2278430,7,1964.690,298.686,-87.522,0.0000,0,0,0,100,0),
(2278430,8,1980.410,299.797,-84.126,0.0000,0,0,0,100,0),
(2278430,9,1980.410,299.797,-84.126,0.0000,0,0,0,100,0),
(2278430,10,1960.870,309.899,-87.383,0.0000,0,0,0,100,0),
(2278430,11,1941.330,320.000,-90.640,0.0000,0,0,0,100,0),
(2278430,12,1920.140,332.560,-94.520,0.0000,0,0,0,100,0),
(2278430,13,1898.950,345.120,-98.400,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gorged Gyreworm (44259) guid 227844, Deepholm: walks back the way it came instead of cutting 121 yd straight back; pauses 7 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2278440;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2278440,1,1954.910,354.312,-83.995,2.2809,6000,0,0,100,0),
(2278440,2,1955.560,353.556,-83.995,0.0000,0,0,0,100,0),
(2278440,3,1945.850,364.163,-85.321,0.0000,0,0,0,100,0),
(2278440,4,1930.470,381.115,-84.941,0.0000,0,0,0,100,0),
(2278440,5,1914.490,398.998,-84.361,0.0000,0,0,0,100,0),
(2278440,6,1899.280,415.847,-83.397,0.0000,0,0,0,100,0),
(2278440,7,1887.900,430.108,-82.508,0.0000,0,0,0,100,0),
(2278440,8,1875.830,445.717,-82.897,0.0000,0,0,0,100,0),
(2278440,9,1875.830,445.717,-82.897,0.0000,7000,0,0,100,0),
(2278440,10,1875.830,445.717,-82.897,0.0000,0,0,0,100,0),
(2278440,11,1887.900,430.108,-82.508,0.0000,0,0,0,100,0),
(2278440,12,1899.280,415.847,-83.397,0.0000,0,0,0,100,0),
(2278440,13,1914.490,398.998,-84.361,0.0000,0,0,0,100,0),
(2278440,14,1930.470,381.115,-84.941,0.0000,0,0,0,100,0),
(2278440,15,1945.850,364.163,-85.321,0.0000,0,0,0,100,0),
(2278440,16,1955.560,353.556,-83.995,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gorged Gyreworm (44259) guid 231545, Deepholm: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=2315450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2315450,1,1907.810,46.221,-165.818,0.0000,0,0,0,100,0),
(2315450,2,1908.350,47.064,-165.818,0.0000,0,0,0,100,0),
(2315450,3,1903.560,39.630,-166.839,0.0000,0,0,0,100,0),
(2315450,4,1894.890,24.663,-168.891,0.0000,0,0,0,100,0),
(2315450,5,1893.590,8.028,-169.589,0.0000,0,0,0,100,0),
(2315450,6,1902.560,-11.297,-170.883,0.0000,0,0,0,100,0),
(2315450,7,1905.870,-32.254,-173.237,0.0000,0,0,0,100,0),
(2315450,8,1896.180,-55.391,-176.322,0.0000,0,0,0,100,0),
(2315450,9,1898.290,-49.840,-174.605,0.0000,0,0,0,100,0),
(2315450,10,1898.290,-49.840,-174.605,0.0000,0,0,0,100,0),
(2315450,11,1898.480,-14.255,-171.157,0.0000,0,0,0,100,0),
(2315450,12,1898.670,21.330,-167.710,0.0000,0,0,0,100,0),
(2315450,13,1907.810,46.220,-164.880,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gorged Gyreworm (44259) guid 231643, Deepholm: walks back the way it came instead of cutting 202 yd straight back; pauses 6 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2316430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2316430,1,1989.760,-93.678,-180.266,4.4285,8000,0,0,100,0),
(2316430,2,1990.040,-92.719,-180.266,0.0000,0,0,0,100,0),
(2316430,3,1984.360,-112.769,-177.842,0.0000,0,0,0,100,0),
(2316430,4,1981.340,-130.240,-174.230,0.0000,0,0,0,100,0),
(2316430,5,1984.540,-144.245,-172.727,0.0000,0,0,0,100,0),
(2316430,6,1990.640,-159.849,-175.440,0.0000,0,0,0,100,0),
(2316430,7,2003.290,-177.642,-177.045,0.0000,0,0,0,100,0),
(2316430,8,2022.970,-185.658,-177.045,0.0000,0,0,0,100,0),
(2316430,9,2039.510,-197.514,-176.231,0.0000,0,0,0,100,0),
(2316430,10,2048.720,-215.953,-174.127,0.0000,0,0,0,100,0),
(2316430,11,2055.890,-233.210,-170.725,0.0000,0,0,0,100,0),
(2316430,12,2067.820,-250.260,-170.497,0.0000,0,0,0,100,0),
(2316430,13,2086.450,-258.592,-170.115,0.0000,0,0,0,100,0),
(2316430,14,2099.210,-257.842,-168.058,0.0000,0,0,0,100,0),
(2316430,15,2113.200,-253.078,-165.664,0.0000,0,0,0,100,0),
(2316430,16,2113.200,-253.078,-165.664,0.0000,6000,0,0,100,0),
(2316430,17,2113.200,-253.078,-165.664,0.0000,0,0,0,100,0),
(2316430,18,2099.210,-257.842,-168.058,0.0000,0,0,0,100,0),
(2316430,19,2086.450,-258.592,-170.115,0.0000,0,0,0,100,0),
(2316430,20,2067.820,-250.260,-170.497,0.0000,0,0,0,100,0),
(2316430,21,2055.890,-233.210,-170.725,0.0000,0,0,0,100,0),
(2316430,22,2048.720,-215.953,-174.127,0.0000,0,0,0,100,0),
(2316430,23,2039.510,-197.514,-176.231,0.0000,0,0,0,100,0),
(2316430,24,2022.970,-185.658,-177.045,0.0000,0,0,0,100,0),
(2316430,25,2003.290,-177.642,-177.045,0.0000,0,0,0,100,0),
(2316430,26,1990.640,-159.849,-175.440,0.0000,0,0,0,100,0),
(2316430,27,1984.540,-144.245,-172.727,0.0000,0,0,0,100,0),
(2316430,28,1981.340,-130.240,-174.230,0.0000,0,0,0,100,0),
(2316430,29,1984.360,-112.769,-177.842,0.0000,0,0,0,100,0),
(2316430,30,1990.040,-92.719,-180.266,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Greater Air Elemental (44363) guid 9565628, Deepholm: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95656280;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656280,1,835.103,497.118,-67.494,0.0000,0,0,0,100,0),
(95656280,2,834.262,497.659,-67.494,0.0000,0,0,0,100,0),
(95656280,3,832.179,499.000,-68.933,0.0000,0,0,0,100,0),
(95656280,4,829.656,500.623,-69.742,0.0000,0,0,0,100,0),
(95656280,5,824.578,503.877,-69.644,0.0000,0,0,0,100,0),
(95656280,6,819.990,511.611,-70.242,0.0000,0,0,0,100,0),
(95656280,7,806.227,534.815,-70.867,0.0000,0,0,0,100,0),
(95656280,8,804.071,538.484,-70.742,0.0000,0,0,0,100,0),
(95656280,9,804.071,538.484,-70.742,0.0000,0,0,0,100,0),
(95656280,10,819.586,517.802,-68.656,0.0000,0,0,0,100,0),
(95656280,11,835.100,497.120,-66.570,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Spider (44425) guid 232572, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2325720;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2325720,1,1463.580,-427.243,265.891,0.0000,7000,0,0,100,0),
(2325720,2,1464.170,-426.435,265.891,0.0000,0,0,0,100,0),
(2325720,3,1462.310,-427.178,265.266,0.0000,7000,0,0,100,0),
(2325720,4,1461.480,-427.513,265.266,0.0000,0,0,0,100,0),
(2325720,5,1461.480,-427.513,265.266,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Spider (44425) guid 232642, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2326420;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2326420,1,1698.850,-420.671,265.202,0.0000,4000,0,0,100,0),
(2326420,2,1697.850,-420.676,265.202,0.0000,0,0,0,100,0),
(2326420,3,1700.730,-421.531,264.565,0.0000,6000,0,0,100,0),
(2326420,4,1703.500,-422.353,264.565,0.0000,0,0,0,100,0),
(2326420,5,1703.500,-422.353,264.565,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226193, Deepholm: pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2261930;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2261930,1,2297.460,250.020,173.586,5.0174,8000,0,0,100,0),
(2261930,2,2297.160,250.973,173.586,1.8758,4000,0,0,100,0),
(2261930,3,2297.930,252.132,173.715,0.0000,0,0,0,100,0),
(2261930,4,2297.930,252.132,173.715,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226194, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2261940;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2261940,1,2309.880,227.354,176.332,0.0000,4000,0,0,100,0),
(2261940,2,2310.250,226.424,176.332,0.0000,0,0,0,100,0),
(2261940,3,2310.400,222.740,176.790,0.0000,5000,0,0,100,0),
(2261940,4,2310.400,222.740,176.790,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226198, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2261980;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2261980,1,2299.690,226.261,176.150,0.0000,4000,0,0,100,0),
(2261980,2,2298.880,225.676,176.150,0.0000,0,0,0,100,0),
(2261980,3,2299.330,230.188,176.277,0.0000,5000,0,0,100,0),
(2261980,4,2299.330,230.188,176.277,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226199, Deepholm: pauses 5 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2261990;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2261990,1,2305.740,223.551,176.433,2.3894,5000,0,0,100,0),
(2261990,2,2306.470,222.868,176.433,0.0000,0,0,0,100,0),
(2261990,3,2305.210,220.834,176.457,4.1578,5000,0,0,100,0),
(2261990,4,2305.210,220.834,176.457,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226204, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2262040;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2262040,1,2294.330,251.949,172.711,0.0000,6000,0,0,100,0),
(2262040,2,2293.330,251.857,172.711,0.0000,0,0,0,100,0),
(2262040,3,2290.600,250.122,172.396,0.0000,5000,0,0,100,0),
(2262040,4,2290.600,250.122,172.396,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226210, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2262100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2262100,1,2288.750,252.035,172.211,0.0000,3000,0,0,100,0),
(2262100,2,2288.900,251.045,172.211,0.0000,0,0,0,100,0),
(2262100,3,2285.420,252.084,172.461,0.0000,5000,0,0,100,0),
(2262100,4,2285.420,252.084,172.461,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Greater Quicksilver Ooze (44988) guid 228270, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2282700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282700,1,658.005,-717.217,5.813,0.0000,7000,0,0,100,0),
(2282700,2,657.024,-717.413,5.813,0.0000,0,0,0,100,0),
(2282700,3,656.378,-718.316,5.831,0.0000,5000,0,0,100,0),
(2282700,4,655.121,-720.073,5.824,0.0000,0,0,0,100,0),
(2282700,5,655.121,-720.073,5.824,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Greater Quicksilver Ooze (44988) guid 228297, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2282970;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282970,1,743.498,-668.824,34.602,0.0000,4000,0,0,100,0),
(2282970,2,743.123,-667.896,34.602,0.0000,0,0,0,100,0),
(2282970,3,741.278,-666.985,34.369,0.0000,7000,0,0,100,0),
(2282970,4,739.245,-665.980,34.191,0.0000,0,0,0,100,0),
(2282970,5,739.245,-665.980,34.191,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Broodmother (46507) guid 5058, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=50580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50580,1,-209.524,1393.760,20.689,0.0000,3000,0,0,100,0),
(50580,2,-209.498,1394.760,20.689,0.0000,0,0,0,100,0),
(50580,3,-211.049,1393.500,19.814,0.0000,3000,0,0,100,0),
(50580,4,-211.471,1393.160,19.564,0.0000,0,0,0,100,0),
(50580,5,-211.471,1393.160,19.564,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Broodmother (46507) guid 5105, Tol Barad Peninsula: pauses 6 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=51050;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51050,1,-330.801,1368.610,18.018,0.3683,6000,0,0,100,0),
(51050,2,-331.734,1368.250,18.018,0.0000,0,0,0,100,0),
(51050,3,-331.281,1370.200,18.768,1.3425,6000,0,0,100,0),
(51050,4,-331.201,1370.550,18.518,0.0000,0,0,0,100,0),
(51050,5,-331.201,1370.550,18.518,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Broodmother (46507) guid 5110, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=51100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51100,1,-306.564,1325.240,20.953,0.0000,6000,0,0,100,0),
(51100,2,-307.266,1324.520,20.953,0.0000,0,0,0,100,0),
(51100,3,-306.379,1326.320,20.328,0.0000,4000,0,0,100,0),
(51100,4,-305.931,1327.220,19.828,0.0000,0,0,0,100,0),
(51100,5,-305.931,1327.220,19.828,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Broodmother (46507) guid 5121, Tol Barad Peninsula: pauses 4 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=51210;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51210,1,-303.912,1290.470,21.134,5.4385,3000,0,0,100,0),
(51210,2,-304.578,1291.220,21.134,2.2969,4000,0,0,100,0),
(51210,3,-302.849,1290.110,19.884,0.0000,0,0,0,100,0),
(51210,4,-302.849,1290.110,19.884,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Lurker (46508) guid 9565867, Tol Barad Peninsula: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95658670;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658670,1,-318.569,1456.680,24.909,0.0000,0,0,0,100,0),
(95658670,2,-317.709,1457.190,24.909,0.0000,0,0,0,100,0),
(95658670,3,-301.270,1466.710,24.233,0.0000,0,0,0,100,0),
(95658670,4,-298.674,1468.210,23.709,0.0000,0,0,0,100,0),
(95658670,5,-294.348,1470.720,23.084,0.0000,0,0,0,100,0),
(95658670,6,-287.426,1474.730,22.459,0.0000,0,0,0,100,0),
(95658670,7,-258.575,1491.460,22.414,0.0000,0,0,0,100,0),
(95658670,8,-258.575,1491.460,22.414,0.0000,0,0,0,100,0),
(95658670,9,-288.572,1474.070,23.702,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5051, Tol Barad Peninsula: pauses 5 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=50510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50510,1,-219.867,1380.070,23.564,3.7351,4000,0,0,100,0),
(50510,2,-219.037,1380.630,23.564,0.5935,5000,0,0,100,0),
(50510,3,-221.280,1380.460,23.314,0.0000,0,0,0,100,0),
(50510,4,-221.280,1380.460,23.314,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5052, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=50520;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50520,1,-218.602,1404.170,22.560,0.0000,7000,0,0,100,0),
(50520,2,-219.268,1404.910,22.560,0.0000,0,0,0,100,0),
(50520,3,-222.136,1404.760,22.810,0.0000,3000,0,0,100,0),
(50520,4,-222.136,1404.760,22.810,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5062, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=50620;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50620,1,-224.532,1457.670,24.185,0.0000,7000,0,0,100,0),
(50620,2,-225.521,1457.810,24.185,0.0000,0,0,0,100,0),
(50620,3,-221.810,1455.800,24.310,0.0000,3000,0,0,100,0),
(50620,4,-221.810,1455.800,24.310,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5063, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=50630;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50630,1,-210.745,1471.020,25.425,0.0000,7000,0,0,100,0),
(50630,2,-210.189,1471.850,25.425,0.0000,0,0,0,100,0),
(50630,3,-213.173,1469.000,25.050,0.0000,6000,0,0,100,0),
(50630,4,-213.173,1469.000,25.050,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5064, Tol Barad Peninsula: pauses 7 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=50640;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50640,1,-238.123,1443.470,24.446,2.3654,4000,0,0,100,0),
(50640,2,-237.410,1442.770,24.446,5.5070,7000,0,0,100,0),
(50640,3,-237.988,1441.260,24.321,0.0000,0,0,0,100,0),
(50640,4,-237.988,1441.260,24.321,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5065, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=50650;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50650,1,-238.980,1439.520,24.321,0.0000,6000,0,0,100,0),
(50650,2,-237.992,1439.670,24.321,0.0000,0,0,0,100,0),
(50650,3,-239.896,1437.350,23.446,0.0000,4000,0,0,100,0),
(50650,4,-240.924,1436.100,22.946,0.0000,0,0,0,100,0),
(50650,5,-240.924,1436.100,22.946,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5069, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=50690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50690,1,-245.090,1455.160,25.071,0.0000,5000,0,0,100,0),
(50690,2,-244.307,1454.540,25.071,0.0000,0,0,0,100,0),
(50690,3,-246.955,1453.120,24.446,0.0000,5000,0,0,100,0),
(50690,4,-246.955,1453.120,24.446,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5082, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=50820;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50820,1,-256.147,1458.920,25.696,0.0000,6000,0,0,100,0),
(50820,2,-257.022,1459.400,25.696,0.0000,0,0,0,100,0),
(50820,3,-254.087,1455.900,26.196,0.0000,4000,0,0,100,0),
(50820,4,-254.087,1455.900,26.196,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5094, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=50940;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50940,1,-310.483,1422.780,21.737,0.0000,5000,0,0,100,0),
(50940,2,-309.984,1423.650,21.737,0.0000,0,0,0,100,0),
(50940,3,-309.947,1419.980,22.237,0.0000,5000,0,0,100,0),
(50940,4,-309.947,1419.980,22.237,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5095, Tol Barad Peninsula: pauses 3 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=50950;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50950,1,-309.284,1445.230,24.784,3.7113,8000,0,0,100,0),
(50950,2,-308.441,1445.770,24.784,0.5697,3000,0,0,100,0),
(50950,3,-310.202,1444.090,25.159,0.0000,0,0,0,100,0),
(50950,4,-310.202,1444.090,25.159,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5098, Tol Barad Peninsula: pauses 3 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=50980;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(50980,1,-319.195,1421.260,20.487,4.7184,4000,0,0,100,0),
(50980,2,-319.201,1422.260,20.487,1.5768,3000,0,0,100,0),
(50980,3,-318.940,1419.520,20.987,0.0000,0,0,0,100,0),
(50980,4,-318.940,1419.520,20.987,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5100, Tol Barad Peninsula: pauses 3 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=51000;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51000,1,-327.390,1427.130,22.737,2.1543,6000,0,0,100,0),
(51000,2,-326.842,1426.300,22.737,5.2959,3000,0,0,100,0),
(51000,3,-328.588,1428.920,23.237,0.0000,0,0,0,100,0),
(51000,4,-328.588,1428.920,23.237,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5101, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=51010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51010,1,-304.573,1338.460,21.143,0.0000,7000,0,0,100,0),
(51010,2,-305.566,1338.340,21.143,0.0000,0,0,0,100,0),
(51010,3,-302.590,1338.700,20.518,0.0000,5000,0,0,100,0),
(51010,4,-301.629,1338.820,20.268,0.0000,0,0,0,100,0),
(51010,5,-301.629,1338.820,20.268,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5106, Tol Barad Peninsula: pauses 6 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=51060;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51060,1,-309.799,1339.550,22.018,3.1416,4000,0,0,100,0),
(51060,2,-308.799,1339.550,22.018,0.0000,6000,0,0,100,0),
(51060,3,-308.588,1341.680,22.393,0.0000,0,0,0,100,0),
(51060,4,-308.588,1341.680,22.393,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5112, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=51120;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51120,1,-293.104,1304.650,21.953,0.0000,4000,0,0,100,0),
(51120,2,-292.809,1305.610,21.953,0.0000,0,0,0,100,0),
(51120,3,-293.893,1302.810,21.328,0.0000,7000,0,0,100,0),
(51120,4,-294.206,1302.020,21.078,0.0000,0,0,0,100,0),
(51120,5,-294.206,1302.020,21.078,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5114, Tol Barad Peninsula: pauses 5 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=51140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51140,1,-322.459,1325.080,24.828,0.5211,4000,0,0,100,0),
(51140,2,-323.330,1324.580,24.828,3.6627,5000,0,0,100,0),
(51140,3,-321.100,1326.370,25.078,0.0000,0,0,0,100,0),
(51140,4,-321.100,1326.370,25.078,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5115, Tol Barad Peninsula: pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=51150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51150,1,-306.251,1306.030,22.953,4.7134,5000,0,0,100,0),
(51150,2,-306.252,1307.030,22.953,1.5718,7000,0,0,100,0),
(51150,3,-308.075,1304.950,22.703,0.0000,0,0,0,100,0),
(51150,4,-308.075,1304.950,22.703,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5132, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=51320;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(51320,1,-357.858,1307.390,21.850,0.0000,5000,0,0,100,0),
(51320,2,-356.992,1307.890,21.850,0.0000,0,0,0,100,0),
(51320,3,-356.406,1310.830,21.225,0.0000,4000,0,0,100,0),
(51320,4,-356.195,1311.900,21.100,0.0000,0,0,0,100,0),
(51320,5,-356.195,1311.900,21.100,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Forgotten Ghoul (46569) guid 5470, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=54700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(54700,1,-573.588,1906.430,49.202,0.0000,6000,0,0,100,0),
(54700,2,-572.600,1906.580,49.202,0.0000,0,0,0,100,0),
(54700,3,-575.477,1909.700,49.077,0.0000,6000,0,0,100,0),
(54700,4,-575.477,1909.700,49.077,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Forgotten Ghoul (46569) guid 5485, Tol Barad Peninsula: pauses 3 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=54850;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(54850,1,-442.967,1844.440,46.969,4.3393,6000,0,0,100,0),
(54850,2,-442.603,1845.370,46.969,1.1977,3000,0,0,100,0),
(54850,3,-445.075,1845.560,46.844,0.0000,0,0,0,100,0),
(54850,4,-445.075,1845.560,46.844,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Forgotten Ghoul (46569) guid 5494, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=54940;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(54940,1,-535.300,1740.040,55.293,0.0000,6000,0,0,100,0),
(54940,2,-534.514,1740.660,55.293,0.0000,0,0,0,100,0),
(54940,3,-535.477,1743.620,55.293,0.0000,3000,0,0,100,0),
(54940,4,-535.477,1743.620,55.293,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Forgotten Ghoul (46569) guid 9565868, Tol Barad Peninsula: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=95658680;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658680,1,-424.631,1956.950,49.990,0.0000,0,0,0,100,0),
(95658680,2,-424.318,1957.900,49.990,0.0000,0,0,0,100,0),
(95658680,3,-422.916,1954.170,50.115,0.0000,0,0,0,100,0),
(95658680,4,-422.916,1950.000,50.365,0.0000,0,0,0,100,0),
(95658680,5,-430.270,1936.930,50.990,0.0000,0,0,0,100,0),
(95658680,6,-432.291,1933.330,50.927,0.0000,0,0,0,100,0),
(95658680,7,-433.334,1932.290,50.932,0.0000,0,0,0,100,0),
(95658680,8,-435.912,1922.630,50.307,0.0000,0,0,0,100,0),
(95658680,9,-437.459,1916.840,49.557,0.0000,0,0,0,100,0),
(95658680,10,-437.500,1908.670,48.932,0.0000,0,0,0,100,0),
(95658680,11,-437.500,1908.330,48.807,0.0000,0,0,0,100,0),
(95658680,12,-437.500,1904.330,48.182,0.0000,0,0,0,100,0),
(95658680,13,-437.500,1900.330,47.432,0.0000,0,0,0,100,0),
(95658680,14,-435.875,1887.100,46.683,0.0000,0,0,0,100,0),
(95658680,15,-435.416,1883.330,46.683,0.0000,0,0,0,100,0),
(95658680,16,-435.416,1879.170,46.558,0.0000,0,0,0,100,0),
(95658680,17,-435.416,1875.000,46.558,0.0000,0,0,0,100,0),
(95658680,18,-437.500,1873.440,46.558,0.0000,0,0,0,100,0),
(95658680,19,-439.584,1871.880,46.933,0.0000,0,0,0,100,0),
(95658680,20,-441.666,1871.350,47.058,0.0000,0,0,0,100,0),
(95658680,21,-443.750,1866.670,47.469,0.0000,0,0,0,100,0),
(95658680,22,-443.750,1862.500,47.344,0.0000,0,0,0,100,0),
(95658680,23,-443.750,1858.330,47.094,0.0000,0,0,0,100,0),
(95658680,24,-445.834,1850.000,46.969,0.0000,0,0,0,100,0),
(95658680,25,-443.395,1845.020,46.969,0.0000,0,0,0,100,0),
(95658680,26,-443.395,1845.020,46.969,0.0000,0,0,0,100,0),
(95658680,27,-438.130,1873.870,46.810,0.0000,0,0,0,100,0),
(95658680,28,-432.400,1907.600,48.810,0.0000,0,0,0,100,0),
(95658680,29,-426.670,1941.330,50.810,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Forgotten Ghoul (46569) guid 9565869, Tol Barad Peninsula: pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95658690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658690,1,-575.007,1908.030,49.202,0.0500,7000,0,0,100,0),
(95658690,2,-576.006,1907.980,49.202,3.1916,4000,0,0,100,0),
(95658690,3,-575.046,1910.100,49.077,0.0000,0,0,0,100,0),
(95658690,4,-575.046,1910.100,49.077,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Putrid Worg (46570) guid 9565870, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95658700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658700,1,-426.293,1835.170,46.553,0.0000,3000,0,0,100,0),
(95658700,2,-426.135,1836.150,46.553,0.0000,0,0,0,100,0),
(95658700,3,-426.042,1840.120,46.553,0.0000,3000,0,0,100,0),
(95658700,4,-426.042,1840.120,46.553,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Putrid Worg (46570) guid 9565871, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95658710;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658710,1,-423.006,1832.720,46.504,0.0000,7000,0,0,100,0),
(95658710,2,-423.449,1831.820,46.504,0.0000,0,0,0,100,0),
(95658710,3,-425.793,1828.360,46.504,0.0000,5000,0,0,100,0),
(95658710,4,-425.793,1828.360,46.504,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Putrid Worg (46570) guid 9565872, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95658720;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658720,1,-659.010,1735.610,49.944,0.0000,3000,0,0,100,0),
(95658720,2,-659.182,1736.590,49.944,0.0000,0,0,0,100,0),
(95658720,3,-659.963,1741.340,49.944,0.0000,6000,0,0,100,0),
(95658720,4,-659.963,1741.340,49.944,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Spiny Tidecrawler (46606) guid 5260, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=52600;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(52600,1,92.790,1494.750,-5.558,0.0000,5000,0,0,100,0),
(52600,2,93.732,1494.410,-5.558,0.0000,0,0,0,100,0),
(52600,3,94.101,1489.590,-5.682,0.0000,3000,0,0,100,0),
(52600,4,94.101,1489.590,-5.682,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Spiny Tidecrawler (46606) guid 5264, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=52640;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(52640,1,104.764,1562.420,-4.409,0.0000,6000,0,0,100,0),
(52640,2,104.574,1561.440,-4.409,0.0000,0,0,0,100,0),
(52640,3,105.539,1561.700,-5.159,0.0000,0,0,0,100,0),
(52640,4,107.469,1562.240,-5.784,0.0000,3000,0,0,100,0),
(52640,5,108.434,1562.510,-6.784,0.0000,0,0,0,100,0),
(52640,6,108.434,1562.510,-6.784,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Spiny Tidecrawler (46606) guid 5270, Tol Barad Peninsula: pauses 5 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=52700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(52700,1,134.434,1641.810,-1.776,4.7344,6000,0,0,100,0),
(52700,2,134.412,1642.810,-1.776,1.5928,5000,0,0,100,0),
(52700,3,134.573,1640.730,-1.651,0.0000,0,0,0,100,0),
(52700,4,134.573,1640.730,-1.651,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Ghastly Dockhand (46641) guid 5306, Tol Barad Peninsula: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=53060;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(53060,1,-97.150,1870.660,13.461,0.0000,0,0,0,100,0),
(53060,2,-96.844,1869.710,13.461,0.0000,0,0,0,100,0),
(53060,3,-95.932,1876.250,13.461,0.0000,0,0,0,100,0),
(53060,4,-88.660,1884.940,13.461,0.0000,0,0,0,100,0),
(53060,5,-73.484,1896.580,13.461,0.0000,0,0,0,100,0),
(53060,6,-64.689,1915.780,13.461,0.0000,0,0,0,100,0),
(53060,7,-64.689,1915.780,13.461,0.0000,0,0,0,100,0),
(53060,8,-67.200,1901.870,13.740,0.0000,0,0,0,100,0),
(53060,9,-67.470,1900.800,13.740,0.0000,0,0,0,100,0),
(53060,10,-84.530,1879.200,14.540,0.0000,0,0,0,100,0),
(53060,11,-85.330,1877.330,14.810,0.0000,0,0,0,100,0),
(53060,12,-97.150,1870.660,14.010,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Restless Soldier (46825) guid 5339, Tol Barad Peninsula: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=53390;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(53390,1,-275.611,1635.060,22.174,0.0000,0,0,0,100,0),
(53390,2,-274.643,1634.800,22.174,0.0000,0,0,0,100,0),
(53390,3,-283.334,1637.500,22.174,0.0000,0,0,0,100,0),
(53390,4,-297.916,1650.000,22.174,0.0000,0,0,0,100,0),
(53390,5,-300.000,1652.080,22.055,0.0000,0,0,0,100,0),
(53390,6,-308.334,1666.670,22.055,0.0000,0,0,0,100,0),
(53390,7,-329.803,1677.400,21.305,0.0000,0,0,0,100,0),
(53390,8,-331.592,1678.300,20.555,0.0000,0,0,0,100,0),
(53390,9,-333.334,1679.170,19.712,0.0000,0,0,0,100,0),
(53390,10,-337.500,1683.330,19.587,0.0000,0,0,0,100,0),
(53390,11,-338.227,1686.240,20.337,0.0000,0,0,0,100,0),
(53390,12,-341.617,1699.820,20.962,0.0000,0,0,0,100,0),
(53390,13,-340.945,1700.690,21.237,0.0000,0,0,0,100,0),
(53390,14,-338.783,1702.770,22.737,0.0000,0,0,0,100,0),
(53390,15,-336.970,1704.510,23.770,0.0000,0,0,0,100,0),
(53390,16,-336.970,1704.510,23.770,0.0000,0,0,0,100,0),
(53390,17,-320.000,1685.330,22.280,0.0000,0,0,0,100,0),
(53390,18,-296.800,1661.070,21.740,0.0000,0,0,0,100,0),
(53390,19,-294.930,1657.870,22.010,0.0000,0,0,0,100,0),
(53390,20,-293.870,1655.730,22.280,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Restless Soldier (46825) guid 9770162, Tol Barad Peninsula: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=97701620;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97701620,1,-275.611,1635.060,22.174,0.0000,0,0,0,100,0),
(97701620,2,-274.643,1634.800,22.174,0.0000,0,0,0,100,0),
(97701620,3,-283.334,1637.500,22.174,0.0000,0,0,0,100,0),
(97701620,4,-297.916,1650.000,22.174,0.0000,0,0,0,100,0),
(97701620,5,-300.000,1652.080,22.055,0.0000,0,0,0,100,0),
(97701620,6,-308.334,1666.670,22.055,0.0000,0,0,0,100,0),
(97701620,7,-329.803,1677.400,21.305,0.0000,0,0,0,100,0),
(97701620,8,-331.592,1678.300,20.555,0.0000,0,0,0,100,0),
(97701620,9,-333.334,1679.170,19.712,0.0000,0,0,0,100,0),
(97701620,10,-337.500,1683.330,19.587,0.0000,0,0,0,100,0),
(97701620,11,-338.227,1686.240,20.337,0.0000,0,0,0,100,0),
(97701620,12,-341.617,1699.820,20.962,0.0000,0,0,0,100,0),
(97701620,13,-340.945,1700.690,21.237,0.0000,0,0,0,100,0),
(97701620,14,-338.783,1702.770,22.737,0.0000,0,0,0,100,0),
(97701620,15,-336.970,1704.510,23.770,0.0000,0,0,0,100,0),
(97701620,16,-336.970,1704.510,23.770,0.0000,0,0,0,100,0),
(97701620,17,-320.000,1685.330,22.280,0.0000,0,0,0,100,0),
(97701620,18,-296.800,1661.070,21.740,0.0000,0,0,0,100,0),
(97701620,19,-294.930,1657.870,22.010,0.0000,0,0,0,100,0),
(97701620,20,-293.870,1655.730,22.280,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crazed Soldier (46989) guid 5245, Tol Barad Peninsula: pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=52450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(52450,1,20.883,1764.640,58.520,2.0621,8000,0,0,100,0),
(52450,2,21.353,1763.760,58.520,5.2036,4000,0,0,100,0),
(52450,3,21.996,1764.660,58.520,0.0000,0,0,0,100,0),
(52450,4,21.996,1764.660,58.520,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crazed Soldier (46989) guid 5254, Tol Barad Peninsula: pauses 3 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=52540;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(52540,1,56.684,1727.150,58.519,4.9024,3000,0,0,100,0),
(52540,2,56.496,1728.130,58.519,1.7608,3000,0,0,100,0),
(52540,3,57.578,1726.220,58.518,0.0000,0,0,0,100,0),
(52540,4,57.578,1726.220,58.518,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Deep Spider (47071) guid 231679, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2316790;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2316790,1,2049.440,-110.093,-152.014,0.0000,5000,0,0,100,0),
(2316790,2,2049.130,-109.143,-152.014,0.0000,0,0,0,100,0),
(2316790,3,2048.100,-111.848,-152.271,0.0000,6000,0,0,100,0),
(2316790,4,2047.200,-114.243,-152.302,0.0000,0,0,0,100,0),
(2316790,5,2047.200,-114.243,-152.302,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Imprisoned Imp (47549) guid 8427041, Tol Barad: pauses 4 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=84270410;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(84270410,1,-1071.740,1172.510,121.072,0.5438,6000,0,0,100,0),
(84270410,2,-1072.600,1171.990,121.072,3.6854,4000,0,0,100,0),
(84270410,3,-1069.790,1173.960,121.072,0.0000,0,0,0,100,0),
(84270410,4,-1069.790,1173.960,121.072,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Imprisoned Imp (47549) guid 8427048, Tol Barad: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=84270480;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(84270480,1,-953.919,1181.720,84.584,0.0000,7000,0,0,100,0),
(84270480,2,-952.921,1181.790,84.584,0.0000,0,0,0,100,0),
(84270480,3,-956.844,1183.530,84.582,0.0000,5000,0,0,100,0),
(84270480,4,-956.844,1183.530,84.582,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Alliance Warrior Infantry (47599) guid 8427070, Tol Barad: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=84270700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(84270700,1,-1036.910,1021.760,123.426,0.0000,0,0,0,100,0),
(84270700,2,-1037.150,1022.730,123.426,0.0000,0,0,0,100,0),
(84270700,3,-1041.240,1055.365,123.618,0.0000,0,0,0,100,0),
(84270700,4,-1045.330,1088.000,123.810,0.0000,0,0,0,100,0),
(84270700,5,-1047.440,1093.250,123.353,0.0000,0,0,0,100,0),
(84270700,6,-1047.440,1093.250,123.353,0.0000,0,0,0,100,0),
(84270700,7,-1046.385,1069.290,123.411,0.0000,0,0,0,100,0),
(84270700,8,-1045.330,1045.330,123.470,0.0000,0,0,0,100,0),
(84270700,9,-1036.910,1021.760,124.680,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Alliance Warrior Infantry (47599) guid 8427072, Tol Barad: routed blocked legs along the navmesh; walks back the way it came instead of cutting 123 yd straight back; pauses 6 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=84270720;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(84270720,1,-953.457,1132.220,127.016,5.6624,7000,0,0,100,0),
(84270720,2,-954.268,1132.800,127.016,0.0000,0,0,0,100,0),
(84270720,3,-953.459,1131.580,127.360,0.0000,0,0,0,100,0),
(84270720,4,-951.041,1129.170,127.860,0.0000,0,0,0,100,0),
(84270720,5,-951.041,1127.170,128.735,0.0000,0,0,0,100,0),
(84270720,6,-950.334,1126.380,128.610,0.0000,0,0,0,100,0),
(84270720,7,-950.000,1126.040,129.485,0.0000,0,0,0,100,0),
(84270720,8,-949.293,1125.330,127.860,0.0000,0,0,0,100,0),
(84270720,9,-948.959,1125.000,128.485,0.0000,0,0,0,100,0),
(84270720,10,-950.400,1128.800,127.010,0.0000,0,0,0,100,0),
(84270720,11,-949.330,1129.070,125.680,0.0000,0,0,0,100,0),
(84270720,12,-945.600,1125.330,122.750,0.0000,0,0,0,100,0),
(84270720,13,-945.600,1124.530,123.010,0.0000,0,0,0,100,0),
(84270720,14,-947.200,1123.200,124.880,0.0000,0,0,0,100,0),
(84270720,15,-948.512,1124.100,126.735,0.0000,0,0,0,100,0),
(84270720,16,-947.617,1122.320,124.860,0.0000,0,0,0,100,0),
(84270720,17,-946.875,1120.830,124.485,0.0000,0,0,0,100,0),
(84270720,18,-946.168,1120.130,122.860,0.0000,0,0,0,100,0),
(84270720,19,-945.834,1119.790,122.860,0.0000,0,0,0,100,0),
(84270720,20,-945.313,1118.750,122.860,0.0000,0,0,0,100,0),
(84270720,21,-945.313,1117.710,122.860,0.0000,0,0,0,100,0),
(84270720,22,-945.313,1116.670,122.860,0.0000,0,0,0,100,0),
(84270720,23,-945.313,1115.630,122.985,0.0000,0,0,0,100,0),
(84270720,24,-945.313,1114.580,123.110,0.0000,0,0,0,100,0),
(84270720,25,-944.791,1112.500,123.110,0.0000,0,0,0,100,0),
(84270720,26,-943.750,1108.330,123.235,0.0000,0,0,0,100,0),
(84270720,27,-941.666,1105.210,122.985,0.0000,0,0,0,100,0),
(84270720,28,-940.625,1104.170,122.735,0.0000,0,0,0,100,0),
(84270720,29,-939.584,1100.000,122.754,0.0000,0,0,0,100,0),
(84270720,30,-933.760,1096.120,123.379,0.0000,0,0,0,100,0),
(84270720,31,-933.334,1095.830,123.379,0.0000,0,0,0,100,0),
(84270720,32,-920.607,1083.110,122.769,0.0000,0,0,0,100,0),
(84270720,33,-914.951,1077.450,122.019,0.0000,0,0,0,100,0),
(84270720,34,-912.123,1074.620,121.394,0.0000,0,0,0,100,0),
(84270720,35,-907.174,1069.670,122.019,0.0000,0,0,0,100,0),
(84270720,36,-905.053,1067.550,122.644,0.0000,0,0,0,100,0),
(84270720,37,-904.166,1066.670,122.803,0.0000,0,0,0,100,0),
(84270720,38,-900.000,1062.500,122.553,0.0000,0,0,0,100,0),
(84270720,39,-896.469,1060.620,121.957,0.0000,0,0,0,100,0),
(84270720,40,-892.188,1058.330,121.457,0.0000,0,0,0,100,0),
(84270720,41,-890.625,1057.810,121.457,0.0000,0,0,0,100,0),
(84270720,42,-890.104,1056.250,121.332,0.0000,0,0,0,100,0),
(84270720,43,-890.104,1055.210,121.332,0.0000,0,0,0,100,0),
(84270720,44,-890.104,1054.170,121.332,0.0000,0,0,0,100,0),
(84270720,45,-888.541,1050.000,121.332,0.0000,0,0,0,100,0),
(84270720,46,-887.500,1048.960,121.332,0.0000,0,0,0,100,0),
(84270720,47,-883.334,1047.920,121.332,0.0000,0,0,0,100,0),
(84270720,48,-879.166,1041.670,121.457,0.0000,0,0,0,100,0),
(84270720,49,-879.166,1033.330,121.550,0.0000,0,0,0,100,0),
(84270720,50,-881.283,1033.250,121.524,0.0000,0,0,0,100,0),
(84270720,51,-881.283,1033.250,121.524,0.0000,6000,0,0,100,0),
(84270720,52,-881.283,1033.250,121.524,0.0000,0,0,0,100,0),
(84270720,53,-879.166,1033.330,121.550,0.0000,0,0,0,100,0),
(84270720,54,-879.166,1041.670,121.457,0.0000,0,0,0,100,0),
(84270720,55,-883.334,1047.920,121.332,0.0000,0,0,0,100,0),
(84270720,56,-887.500,1048.960,121.332,0.0000,0,0,0,100,0),
(84270720,57,-888.541,1050.000,121.332,0.0000,0,0,0,100,0),
(84270720,58,-890.104,1054.170,121.332,0.0000,0,0,0,100,0),
(84270720,59,-890.104,1055.210,121.332,0.0000,0,0,0,100,0),
(84270720,60,-890.104,1056.250,121.332,0.0000,0,0,0,100,0),
(84270720,61,-890.625,1057.810,121.457,0.0000,0,0,0,100,0),
(84270720,62,-892.188,1058.330,121.457,0.0000,0,0,0,100,0),
(84270720,63,-896.469,1060.620,121.957,0.0000,0,0,0,100,0),
(84270720,64,-900.000,1062.500,122.553,0.0000,0,0,0,100,0),
(84270720,65,-904.166,1066.670,122.803,0.0000,0,0,0,100,0),
(84270720,66,-905.053,1067.550,122.644,0.0000,0,0,0,100,0),
(84270720,67,-907.174,1069.670,122.019,0.0000,0,0,0,100,0),
(84270720,68,-912.123,1074.620,121.394,0.0000,0,0,0,100,0),
(84270720,69,-914.951,1077.450,122.019,0.0000,0,0,0,100,0),
(84270720,70,-920.607,1083.110,122.769,0.0000,0,0,0,100,0),
(84270720,71,-933.334,1095.830,123.379,0.0000,0,0,0,100,0),
(84270720,72,-933.760,1096.120,123.379,0.0000,0,0,0,100,0),
(84270720,73,-939.584,1100.000,122.754,0.0000,0,0,0,100,0),
(84270720,74,-940.625,1104.170,122.735,0.0000,0,0,0,100,0),
(84270720,75,-941.666,1105.210,122.985,0.0000,0,0,0,100,0),
(84270720,76,-943.750,1108.330,123.235,0.0000,0,0,0,100,0),
(84270720,77,-944.791,1112.500,123.110,0.0000,0,0,0,100,0),
(84270720,78,-945.313,1114.580,123.110,0.0000,0,0,0,100,0),
(84270720,79,-945.313,1115.630,122.985,0.0000,0,0,0,100,0),
(84270720,80,-945.313,1116.670,122.860,0.0000,0,0,0,100,0),
(84270720,81,-945.313,1117.710,122.860,0.0000,0,0,0,100,0),
(84270720,82,-945.313,1118.750,122.860,0.0000,0,0,0,100,0),
(84270720,83,-945.834,1119.790,122.860,0.0000,0,0,0,100,0),
(84270720,84,-946.168,1120.130,122.860,0.0000,0,0,0,100,0),
(84270720,85,-946.875,1120.830,124.485,0.0000,0,0,0,100,0),
(84270720,86,-947.617,1122.320,124.860,0.0000,0,0,0,100,0),
(84270720,87,-948.512,1124.100,126.735,0.0000,0,0,0,100,0),
(84270720,88,-947.200,1123.200,124.880,0.0000,0,0,0,100,0),
(84270720,89,-945.600,1124.530,123.010,0.0000,0,0,0,100,0),
(84270720,90,-945.600,1125.330,122.750,0.0000,0,0,0,100,0),
(84270720,91,-949.330,1129.070,125.680,0.0000,0,0,0,100,0),
(84270720,92,-950.400,1128.800,127.010,0.0000,0,0,0,100,0),
(84270720,93,-948.959,1125.000,128.485,0.0000,0,0,0,100,0),
(84270720,94,-949.293,1125.330,127.860,0.0000,0,0,0,100,0),
(84270720,95,-950.000,1126.040,129.485,0.0000,0,0,0,100,0),
(84270720,96,-950.334,1126.380,128.610,0.0000,0,0,0,100,0),
(84270720,97,-951.041,1127.170,128.735,0.0000,0,0,0,100,0),
(84270720,98,-951.041,1129.170,127.860,0.0000,0,0,0,100,0),
(84270720,99,-953.459,1131.580,127.360,0.0000,0,0,0,100,0),
(84270720,100,-954.268,1132.800,127.016,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Alliance Paladin Infantry (47600) guid 8427124, Tol Barad: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=84271240;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(84271240,1,-882.283,1033.250,121.550,0.0000,7000,0,0,100,0),
(84271240,2,-881.283,1033.250,121.550,0.0000,0,0,0,100,0),
(84271240,3,-878.330,1030.420,121.550,0.0000,4000,0,0,100,0),
(84271240,4,-878.330,1030.420,121.550,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Rustberg Bandit (47627) guid 9565901, Tol Barad Peninsula: pauses 5 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95659010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95659010,1,-69.328,1163.790,15.188,2.5355,8000,0,0,100,0),
(95659010,2,-68.506,1163.220,15.188,5.6771,5000,0,0,100,0),
(95659010,3,-67.492,1162.520,15.188,0.0000,0,0,0,100,0),
(95659010,4,-67.492,1162.520,15.188,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Rustberg Bandit (47627) guid 9770201, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=97702010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97702010,1,-5.979,1152.940,15.302,0.0000,5000,0,0,100,0),
(97702010,2,-6.848,1152.440,15.302,0.0000,0,0,0,100,0),
(97702010,3,-4.384,1148.260,15.735,0.0000,3000,0,0,100,0),
(97702010,4,-4.384,1148.260,15.735,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Suspicious Villager (47657) guid 4988, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=49880;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(49880,1,-43.633,1230.500,15.808,0.0000,6000,0,0,100,0),
(49880,2,-42.633,1230.500,15.808,0.0000,0,0,0,100,0),
(49880,3,-41.647,1226.070,15.933,0.0000,5000,0,0,100,0),
(49880,4,-41.647,1226.070,15.933,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Suspicious Villager (47657) guid 9565902, Tol Barad Peninsula: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95659020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95659020,1,8.701,1324.570,22.718,0.0000,4000,0,0,100,0),
(95659020,2,9.574,1324.090,22.718,0.0000,0,0,0,100,0),
(95659020,3,5.975,1327.320,22.593,0.0000,5000,0,0,100,0),
(95659020,4,5.975,1327.320,22.593,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Accursed Supplyman (48285) guid 9565910, Tol Barad Peninsula: moved points onto the walkable surface
DELETE FROM `waypoint_data` WHERE `id`=95659100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95659100,1,-42.670,2112.000,-23.060,0.0000,0,0,0,100,0),
(95659100,2,-42.670,2112.000,-23.060,0.0000,0,0,0,100,0),
(95659100,3,-45.871,2110.950,-0.809,0.0000,0,0,0,100,0),
(95659100,4,-45.871,2110.950,-0.809,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Accursed Supplyman (48285) guid 9565911, Tol Barad Peninsula: moved points onto the walkable surface
DELETE FROM `waypoint_data` WHERE `id`=95659110;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95659110,1,-31.120,2090.900,-24.720,0.0000,0,0,0,100,0),
(95659110,2,-31.640,2090.670,-27.580,0.0000,0,0,0,100,0),
(95659110,3,-31.639,2090.050,-1.065,0.0000,0,0,0,100,0),
(95659110,4,-31.639,2090.050,-1.065,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Accursed Supplyman (48285) guid 9565912, Tol Barad Peninsula: moved points onto the walkable surface
DELETE FROM `waypoint_data` WHERE `id`=95659120;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95659120,1,-49.920,2089.360,-24.610,0.0000,0,0,0,100,0),
(95659120,2,-50.440,2088.500,-24.900,0.0000,0,0,0,100,0),
(95659120,3,-50.439,2088.500,-0.809,0.0000,0,0,0,100,0),
(95659120,4,-50.439,2088.500,-0.809,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Hobart Grapplehammer (48494) guid 222719, Kezan: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2227190;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2227190,1,-8408.870,1359.110,104.704,0.0000,3000,0,0,100,0),
(2227190,2,-8408.270,1358.310,104.704,0.0000,0,0,0,100,0),
(2227190,3,-8405.380,1358.280,104.711,0.0000,4000,0,0,100,0),
(2227190,4,-8405.380,1358.280,104.711,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Robo-Chick (49773) guid 9565819, Kezan: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95658190;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95658190,1,-8234.740,1519.330,40.799,0.0000,5000,0,0,100,0),
(95658190,2,-8234.800,1518.330,40.799,0.0000,0,0,0,100,0),
(95658190,3,-8238.640,1520.990,41.174,0.0000,3000,0,0,100,0),
(95658190,4,-8238.640,1520.990,41.174,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Deep Spider (49816) guid 9565667, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656670;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656670,1,2068.940,-414.174,-143.110,0.0000,5000,0,0,100,0),
(95656670,2,2069.820,-413.698,-143.110,0.0000,0,0,0,100,0),
(95656670,3,2072.140,-414.946,-143.976,0.0000,3000,0,0,100,0),
(95656670,4,2072.740,-415.270,-144.069,0.0000,0,0,0,100,0),
(95656670,5,2072.740,-415.270,-144.069,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Fungal Moth (49847) guid 228223, Deepholm: pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2282230;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282230,1,380.657,-518.622,45.117,1.9669,3000,0,0,100,0),
(2282230,2,381.043,-519.545,45.117,5.1085,8000,0,0,100,0),
(2282230,3,381.984,-517.693,45.117,0.0000,0,0,0,100,0),
(2282230,4,381.984,-517.693,45.117,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Fungal Moth (49847) guid 230279, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2302790;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2302790,1,1237.680,1910.900,309.585,0.0000,4000,0,0,100,0),
(2302790,2,1238.460,1911.530,309.585,0.0000,0,0,0,100,0),
(2302790,3,1235.730,1910.290,310.210,0.0000,5000,0,0,100,0),
(2302790,4,1234.090,1909.540,310.460,0.0000,0,0,0,100,0),
(2302790,5,1234.090,1909.540,310.460,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 227500, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2275000;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2275000,1,978.603,496.962,-49.286,0.0000,4000,0,0,100,0),
(2275000,2,979.594,497.093,-49.286,0.0000,0,0,0,100,0),
(2275000,3,978.255,499.616,-49.302,0.0000,4000,0,0,100,0),
(2275000,4,978.255,499.616,-49.302,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 228625, Deepholm: pauses 8 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2286250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2286250,1,-211.200,719.639,115.420,3.5301,6000,0,0,100,0),
(2286250,2,-210.274,720.018,115.420,0.3885,8000,0,0,100,0),
(2286250,3,-213.043,718.884,115.420,0.0000,0,0,0,100,0),
(2286250,4,-213.043,718.884,115.420,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 229251, Deepholm: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2292510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2292510,1,-307.222,703.041,139.324,5.6935,3000,0,0,100,0),
(2292510,2,-308.053,703.597,139.324,2.5519,6000,0,0,100,0),
(2292510,3,-305.558,702.932,139.317,0.0000,0,0,0,100,0),
(2292510,4,-305.558,702.932,139.317,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 231657, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2316570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2316570,1,1985.900,-214.126,-175.837,0.0000,7000,0,0,100,0),
(2316570,2,1986.210,-215.076,-175.837,0.0000,0,0,0,100,0),
(2316570,3,1984.830,-213.538,-176.016,0.0000,0,0,0,100,0),
(2316570,4,1984.370,-213.021,-176.095,0.0000,6000,0,0,100,0),
(2316570,5,1981.930,-212.676,-176.222,0.0000,0,0,0,100,0),
(2316570,6,1981.930,-212.676,-176.222,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 231658, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2316580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2316580,1,1969.520,-219.664,-175.590,0.0000,5000,0,0,100,0),
(2316580,2,1969.010,-218.806,-175.590,0.0000,0,0,0,100,0),
(2316580,3,1965.720,-217.001,-175.905,0.0000,6000,0,0,100,0),
(2316580,4,1965.400,-216.826,-175.892,0.0000,0,0,0,100,0),
(2316580,5,1965.400,-216.826,-175.892,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 231666, Deepholm: pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2316660;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2316660,1,2012.660,-146.251,-174.642,0.8390,8000,0,0,100,0),
(2316660,2,2011.990,-146.997,-174.642,3.9806,4000,0,0,100,0),
(2316660,3,2011.920,-147.445,-174.673,0.0000,0,0,0,100,0),
(2316660,4,2011.920,-147.445,-174.673,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 231685, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2316850;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2316850,1,2052.670,-158.314,-176.294,0.0000,6000,0,0,100,0),
(2316850,2,2053.670,-158.314,-176.294,0.0000,0,0,0,100,0),
(2316850,3,2055.010,-159.849,-176.259,0.0000,6000,0,0,100,0),
(2316850,4,2055.990,-160.962,-176.256,0.0000,0,0,0,100,0),
(2316850,5,2055.990,-160.962,-176.256,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565679, Deepholm: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656790;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656790,1,-225.814,982.094,222.990,3.0123,3000,0,0,100,0),
(95656790,2,-224.822,981.965,222.990,6.1539,6000,0,0,100,0),
(95656790,3,-227.684,982.337,223.865,0.0000,0,0,0,100,0),
(95656790,4,-227.684,982.337,223.865,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565680, Deepholm: pauses 4 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656800,1,-57.972,801.729,226.191,3.2689,6000,0,0,100,0),
(95656800,2,-56.980,801.856,226.191,0.1273,4000,0,0,100,0),
(95656800,3,-59.868,801.486,225.566,0.0000,0,0,0,100,0),
(95656800,4,-59.868,801.486,225.566,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565681, Deepholm: pauses 3 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656810;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656810,1,67.257,710.495,248.917,5.5421,4000,0,0,100,0),
(95656810,2,66.519,711.170,248.917,2.4005,3000,0,0,100,0),
(95656810,3,68.712,709.165,248.591,0.0000,0,0,0,100,0),
(95656810,4,68.712,709.165,248.591,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565683, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656830,1,1144.960,-35.734,-76.488,0.0000,5000,0,0,100,0),
(95656830,2,1145.960,-35.734,-76.488,0.0000,0,0,0,100,0),
(95656830,3,1144.220,-40.196,-76.987,0.0000,7000,0,0,100,0),
(95656830,4,1144.220,-40.196,-76.987,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565684, Deepholm: pauses 8 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656840;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656840,1,1214.140,-59.742,-85.957,2.9596,7000,0,0,100,0),
(95656840,2,1215.130,-59.924,-85.957,6.1012,8000,0,0,100,0),
(95656840,3,1213.340,-58.781,-85.457,0.0000,0,0,0,100,0),
(95656840,4,1213.340,-58.781,-85.457,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565685, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656850;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656850,1,1268.600,-68.182,-88.649,0.0000,7000,0,0,100,0),
(95656850,2,1269.600,-68.182,-88.649,0.0000,0,0,0,100,0),
(95656850,3,1273.440,-66.147,-89.001,0.0000,3000,0,0,100,0),
(95656850,4,1273.440,-66.147,-89.001,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565689, Deepholm: pauses 7 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656890;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656890,1,133.793,1360.700,225.224,2.9197,7000,0,0,100,0),
(95656890,2,134.768,1360.480,225.224,6.0613,7000,0,0,100,0),
(95656890,3,131.892,1361.140,225.191,0.0000,0,0,0,100,0),
(95656890,4,131.892,1361.140,225.191,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 228244, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2282440;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282440,1,553.271,-728.615,151.743,0.0000,7000,0,0,100,0),
(2282440,2,554.268,-728.691,151.743,0.0000,0,0,0,100,0),
(2282440,3,549.011,-728.079,151.993,0.0000,6000,0,0,100,0),
(2282440,4,549.011,-728.079,151.993,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 228314, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2283140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2283140,1,718.709,-619.148,10.120,0.0000,5000,0,0,100,0),
(2283140,2,717.942,-618.507,10.120,0.0000,0,0,0,100,0),
(2283140,3,719.539,-618.451,10.120,0.0000,7000,0,0,100,0),
(2283140,4,722.407,-618.351,10.120,0.0000,0,0,0,100,0),
(2283140,5,722.407,-618.351,10.120,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 228571, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2285710;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2285710,1,-217.681,594.062,137.944,0.0000,5000,0,0,100,0),
(2285710,2,-216.834,594.594,137.944,0.0000,0,0,0,100,0),
(2285710,3,-218.439,593.178,138.327,0.0000,4000,0,0,100,0),
(2285710,4,-220.353,591.488,138.908,0.0000,0,0,0,100,0),
(2285710,5,-220.353,591.488,138.908,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 231716, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2317160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2317160,1,2131.210,-226.049,-166.141,0.0000,6000,0,0,100,0),
(2317160,2,2131.920,-225.339,-166.141,0.0000,0,0,0,100,0),
(2317160,3,2128.330,-228.726,-165.049,0.0000,3000,0,0,100,0),
(2317160,4,2128.330,-228.726,-165.049,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 231725, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2317250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2317250,1,2176.950,-252.895,-166.156,0.0000,5000,0,0,100,0),
(2317250,2,2176.880,-253.893,-166.156,0.0000,0,0,0,100,0),
(2317250,3,2177.130,-248.839,-166.205,0.0000,3000,0,0,100,0),
(2317250,4,2177.130,-248.839,-166.205,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 231737, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2317370;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2317370,1,2178.170,-215.407,-163.990,0.0000,6000,0,0,100,0),
(2317370,2,2179.110,-215.074,-163.990,0.0000,0,0,0,100,0),
(2317370,3,2177.900,-213.484,-164.066,0.0000,6000,0,0,100,0),
(2317370,4,2177.200,-212.560,-163.813,0.0000,0,0,0,100,0),
(2317370,5,2177.200,-212.560,-163.813,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 232425, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2324250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2324250,1,2339.960,111.182,176.591,0.0000,4000,0,0,100,0),
(2324250,2,2340.930,111.424,176.591,0.0000,0,0,0,100,0),
(2324250,3,2343.840,112.150,177.341,0.0000,5000,0,0,100,0),
(2324250,4,2345.570,112.582,178.091,0.0000,0,0,0,100,0),
(2324250,5,2345.570,112.582,178.091,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565690, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656900;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656900,1,633.666,-742.321,9.857,0.0000,5000,0,0,100,0),
(95656900,2,632.771,-742.765,9.857,0.0000,0,0,0,100,0),
(95656900,3,630.032,-745.533,10.093,0.0000,4000,0,0,100,0),
(95656900,4,630.032,-745.533,10.093,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565691, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656910;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656910,1,563.005,-705.909,150.743,0.0000,5000,0,0,100,0),
(95656910,2,562.500,-706.771,150.743,0.0000,0,0,0,100,0),
(95656910,3,564.988,-701.457,150.868,0.0000,7000,0,0,100,0),
(95656910,4,564.988,-701.457,150.868,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565694, Deepholm: pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95656940;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656940,1,780.686,-687.350,34.107,3.7393,5000,0,0,100,0),
(95656940,2,781.513,-686.787,34.107,0.0000,0,0,0,100,0),
(95656940,3,780.030,-686.550,34.207,2.9831,7000,0,0,100,0),
(95656940,4,779.657,-686.491,35.031,0.0000,0,0,0,100,0),
(95656940,5,779.657,-686.491,35.031,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565695, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656950;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656950,1,774.120,-684.747,34.454,0.0000,6000,0,0,100,0),
(95656950,2,773.148,-684.984,34.454,0.0000,0,0,0,100,0),
(95656950,3,777.510,-685.884,34.334,0.0000,6000,0,0,100,0),
(95656950,4,778.480,-686.084,35.577,0.0000,0,0,0,100,0),
(95656950,5,778.480,-686.084,35.577,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565699, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95656990;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656990,1,784.252,-684.285,35.696,0.0000,5000,0,0,100,0),
(95656990,2,784.950,-685.002,35.696,0.0000,0,0,0,100,0),
(95656990,3,783.341,-683.308,34.044,0.0000,5000,0,0,100,0),
(95656990,4,781.912,-681.804,34.136,0.0000,0,0,0,100,0),
(95656990,5,781.912,-681.804,34.136,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565702, Deepholm: pauses 8 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95657020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657020,1,1514.170,-429.529,146.431,6.1695,4000,0,0,100,0),
(95657020,2,1513.180,-429.416,146.431,0.0000,0,0,0,100,0),
(95657020,3,1512.430,-431.692,146.243,4.3941,8000,0,0,100,0),
(95657020,4,1512.430,-431.692,146.243,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227447, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274470;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274470,1,988.632,596.999,-37.235,0.0000,5000,0,0,100,0),
(2274470,2,988.467,597.985,-37.235,0.0000,0,0,0,100,0),
(2274470,3,987.450,596.529,-37.078,0.0000,3000,0,0,100,0),
(2274470,4,987.018,595.911,-36.379,0.0000,0,0,0,100,0),
(2274470,5,987.018,595.911,-36.379,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227456, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2274560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2274560,1,994.773,610.559,-38.484,0.0000,6000,0,0,100,0),
(2274560,2,994.732,609.560,-38.484,0.0000,0,0,0,100,0),
(2274560,3,996.080,606.387,-38.417,0.0000,6000,0,0,100,0),
(2274560,4,996.080,606.387,-38.417,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227501, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2275010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2275010,1,992.230,635.686,-40.740,0.0000,6000,0,0,100,0),
(2275010,2,991.357,635.197,-40.740,0.0000,0,0,0,100,0),
(2275010,3,991.601,632.615,-40.293,0.0000,6000,0,0,100,0),
(2275010,4,991.661,631.981,-40.183,0.0000,0,0,0,100,0),
(2275010,5,991.661,631.981,-40.183,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227502, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2275020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2275020,1,982.368,628.450,-39.084,0.0000,4000,0,0,100,0),
(2275020,2,983.368,628.450,-39.084,0.0000,0,0,0,100,0),
(2275020,3,985.169,628.820,-39.238,0.0000,0,0,0,100,0),
(2275020,4,987.396,629.279,-39.427,0.0000,5000,0,0,100,0),
(2275020,5,987.795,629.361,-39.454,0.0000,0,0,0,100,0),
(2275020,6,987.795,629.361,-39.454,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 228289, Deepholm: dropped 3 unreachable point(s)
DELETE FROM `waypoint_data` WHERE `id`=2282890;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2282890,1,685.143,-682.607,9.560,0.0000,0,0,0,100,0),
(2282890,2,684.745,-683.524,9.560,0.0000,0,0,0,100,0),
(2282890,3,686.244,-684.584,9.556,0.0000,0,0,0,100,0),
(2282890,4,687.769,-685.663,11.177,0.0000,0,0,0,100,0),
(2282890,5,688.051,-685.438,10.819,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 232596, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2325960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2325960,1,1538.190,-421.289,168.974,0.0000,6000,0,0,100,0),
(2325960,2,1538.460,-422.253,168.974,0.0000,0,0,0,100,0),
(2325960,3,1539.800,-419.029,168.792,0.0000,4000,0,0,100,0),
(2325960,4,1539.800,-419.029,168.792,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 231630, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2316300;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2316300,1,1919.400,-188.539,-169.729,0.0000,3000,0,0,100,0),
(2316300,2,1920.310,-188.945,-169.729,0.0000,0,0,0,100,0),
(2316300,3,1918.250,-188.028,-169.449,0.0000,6000,0,0,100,0),
(2316300,4,1915.090,-186.623,-169.485,0.0000,0,0,0,100,0),
(2316300,5,1915.090,-186.623,-169.485,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 231717, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2317170;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2317170,1,2098.500,-268.384,-167.175,0.0000,4000,0,0,100,0),
(2317170,2,2097.590,-268.782,-167.175,0.0000,0,0,0,100,0),
(2317170,3,2097.840,-265.879,-167.879,0.0000,4000,0,0,100,0),
(2317170,4,2097.840,-265.879,-167.879,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 231805, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2318050;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2318050,1,2072.060,-321.060,-159.064,0.0000,5000,0,0,100,0),
(2318050,2,2072.240,-320.076,-159.064,0.0000,0,0,0,100,0),
(2318050,3,2071.280,-321.268,-159.139,0.0000,7000,0,0,100,0),
(2318050,4,2069.530,-323.458,-159.236,0.0000,0,0,0,100,0),
(2318050,5,2069.530,-323.458,-159.236,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 232609, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=2326090;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2326090,1,1511.170,-541.472,298.143,0.0000,3000,0,0,100,0),
(2326090,2,1511.270,-542.467,298.143,0.0000,0,0,0,100,0),
(2326090,3,1511.940,-539.543,296.518,0.0000,7000,0,0,100,0),
(2326090,4,1512.430,-537.435,295.518,0.0000,0,0,0,100,0),
(2326090,5,1512.430,-537.435,295.518,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 9565713, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657130;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657130,1,2013.560,-253.359,23.787,0.0000,7000,0,0,100,0),
(95657130,2,2014.320,-252.707,23.787,0.0000,0,0,0,100,0),
(95657130,3,2010.640,-252.581,23.787,0.0000,5000,0,0,100,0),
(95657130,4,2010.640,-252.581,23.787,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 9565715, Deepholm: pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95657150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657150,1,2175.810,-295.917,-162.893,3.1416,7000,0,0,100,0),
(95657150,2,2176.810,-295.917,-162.893,0.0000,4000,0,0,100,0),
(95657150,3,2176.620,-294.103,-163.088,0.0000,0,0,0,100,0),
(95657150,4,2176.620,-294.103,-163.088,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 9565716, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657160,1,1839.860,-306.423,-168.061,0.0000,6000,0,0,100,0),
(95657160,2,1838.860,-306.313,-168.061,0.0000,0,0,0,100,0),
(95657160,3,1838.790,-308.974,-168.415,0.0000,3000,0,0,100,0),
(95657160,4,1838.750,-310.326,-168.565,0.0000,0,0,0,100,0),
(95657160,5,1838.750,-310.326,-168.565,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 9565717, Deepholm: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95657170;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657170,1,2067.550,-322.258,-158.946,0.0000,5000,0,0,100,0),
(95657170,2,2066.550,-322.255,-158.946,0.0000,0,0,0,100,0),
(95657170,3,2067.580,-322.711,-159.050,0.0000,7000,0,0,100,0),
(95657170,4,2069.860,-323.724,-159.280,0.0000,0,0,0,100,0),
(95657170,5,2069.860,-323.724,-159.280,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Aeonaxx (50062) guid 9785114, Deepholm: no walkable route left in its path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9785114;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9785114;
DELETE FROM `waypoint_data` WHERE `id`=97851140;

-- generated (replace if real data turns up): Bloodfang Stalker (51277) guid 9890094, Gilneas City: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98900940;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98900940,1,-1495.650,1598.360,20.610,0.0000,0,0,0,100,0),
(98900940,2,-1494.650,1598.250,20.610,0.0000,0,0,0,100,0),
(98900940,3,-1472.000,1600.000,20.710,0.0000,0,0,0,100,0),
(98900940,4,-1443.670,1625.790,20.610,0.0000,0,0,0,100,0),
(98900940,5,-1443.670,1625.790,20.610,0.0000,0,0,0,100,0),
(98900940,6,-1450.670,1621.330,20.710,0.0000,0,0,0,100,0),
(98900940,7,-1473.160,1609.845,20.720,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Stalker (51277) guid 9890102, Gilneas City: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98901020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98901020,1,-1440.840,1550.210,20.610,0.0000,0,0,0,100,0),
(98901020,2,-1441.520,1550.950,20.610,0.0000,0,0,0,100,0),
(98901020,3,-1472.000,1557.330,20.710,0.0000,0,0,0,100,0),
(98901020,4,-1498.000,1563.840,20.610,0.0000,0,0,0,100,0),
(98901020,5,-1498.000,1563.840,20.610,0.0000,0,0,0,100,0),
(98901020,6,-1469.420,1557.025,20.660,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bloodfang Stalker (51277) guid 9890103, Gilneas City: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=98901030;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98901030,1,-1457.240,1515.630,20.726,0.0000,0,0,0,100,0),
(98901030,2,-1457.910,1516.370,20.726,0.0000,0,0,0,100,0),
(98901030,3,-1478.515,1539.150,20.803,0.0000,0,0,0,100,0),
(98901030,4,-1499.120,1561.930,20.610,0.0000,0,0,0,100,0),
(98901030,5,-1499.120,1561.930,20.610,0.0000,0,0,0,100,0),
(98901030,6,-1478.180,1538.780,20.745,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Jumping Monkey (36383) guid 9565749, The Lost Isles: spawn moved 38 yd onto its own path (point 3)
UPDATE `creature` SET `position_x`=680.111,`position_y`=2922.440,`position_z`=117.665 WHERE `guid`=9565749;

-- generated (replace if real data turns up): Jumping Monkey (36383) guid 9565752, The Lost Isles: spawn moved 34 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=768.399,`position_y`=2917.100,`position_z`=163.279 WHERE `guid`=9565752;

-- generated (replace if real data turns up): Jumping Monkey (36383) guid 9783666, The Lost Isles: spawn moved 38 yd onto its own path (point 3)
UPDATE `creature` SET `position_x`=917.200,`position_y`=2836.470,`position_z`=191.421 WHERE `guid`=9783666;

-- generated (replace if real data turns up): Horse (385) guid 233117, Gilneas: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=233117;

-- generated (replace if real data turns up): Horse (385) guid 236898, Gilneas: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=236898;

-- generated (replace if real data turns up): Horse (385) guid 236900, Gilneas: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=236900;

-- generated (replace if real data turns up): Daggertooth Shark (34763) guid 8185849, The Lost Isles: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185849;

-- from TC 4.4.2: Daggertooth Shark (34763) guid 8185850, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185850;

-- from TC 4.4.2: Daggertooth Shark (34763) guid 8185852, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185852;

-- from TC 4.4.2: Daggertooth Shark (34763) guid 8185854, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185854;

-- generated (replace if real data turns up): Daggertooth Shark (34763) guid 8185864, The Lost Isles: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185864;

-- generated (replace if real data turns up): Daggertooth Shark (34763) guid 8185865, The Lost Isles: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185865;

-- generated (replace if real data turns up): Daggertooth Shark (34763) guid 8185866, The Lost Isles: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185866;

-- generated (replace if real data turns up): Daggertooth Shark (34763) guid 8185867, The Lost Isles: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185867;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222800, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222800;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222801, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222801;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222808, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222808;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222814, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222814;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222815, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222815;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222817, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222817;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222818, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222818;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222820, Kezan: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=222820;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222822, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222822;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222832, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222832;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222837, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222837;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222840, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222840;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222841, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222841;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222842, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222842;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222843, Kezan: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=222843;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222846, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222846;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222847, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222847;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222851, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222851;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222853, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222853;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222854, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222854;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222855, Kezan: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=222855;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222856, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222856;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222858, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222858;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222859, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222859;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222861, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222861;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222862, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222862;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222863, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222863;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222864, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222864;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222866, Kezan: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222866;

-- from TC 4.4.2: Tunneling Worm (34865) guid 222885, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222885;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222687, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222687;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222881, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222881;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222929, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222929;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222931, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222931;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222935, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222935;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222946, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222946;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222963, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222963;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222975, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222975;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222981, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222981;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222989, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222989;

-- from TC 4.4.2: Kezan Citizen (35063) guid 222994, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222994;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223043, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223043;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223072, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223072;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223083, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223083;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223092, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223092;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223110, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223110;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223112, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223112;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223132, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223132;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223134, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223134;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223138, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223138;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223141, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223141;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223143, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223143;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223191, Kezan: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=223191;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223195, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223195;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223200, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223200;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223208, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223208;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223220, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223220;

-- from TC 4.4.2: Kezan Citizen (35063) guid 223239, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223239;

-- from TC 4.4.2: Kezan Citizen (35075) guid 222682, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222682;

-- from TC 4.4.2: Kezan Citizen (35075) guid 222695, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222695;

-- from TC 4.4.2: Kezan Citizen (35075) guid 222893, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222893;

-- from TC 4.4.2: Kezan Citizen (35075) guid 222913, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222913;

-- from TC 4.4.2: Kezan Citizen (35075) guid 222922, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222922;

-- from TC 4.4.2: Kezan Citizen (35075) guid 222974, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=222974;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223001, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223001;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223017, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223017;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223035, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223035;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223063, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223063;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223070, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223070;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223074, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223074;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223088, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223088;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223095, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223095;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223116, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223116;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223136, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223136;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223142, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223142;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223180, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223180;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223189, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223189;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223190, Kezan: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=223190;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223193, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223193;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223213, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223213;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223215, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223215;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223226, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223226;

-- from TC 4.4.2: Kezan Citizen (35075) guid 223249, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=223249;

-- from TC 4.4.2: Kezan Partygoer (35175) guid 8334010, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8334010;

-- from TC 4.4.2: Kezan Partygoer (35175) guid 8334012, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8334012;

-- from TC 4.4.2: Kezan Partygoer (35175) guid 8334013, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8334013;

-- from TC 4.4.2: Kezan Partygoer (35175) guid 8334026, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8334026;

-- from TC 4.4.2: Kezan Partygoer (35175) guid 8334030, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8334030;

-- from TC 4.4.2: Kezan Partygoer (35175) guid 8334044, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8334044;

-- from TC 4.4.2: Kezan Partygoer (35186) guid 8334048, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8334048;

-- from TC 4.4.2: Kezan Partygoer (35186) guid 8334074, Kezan: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8334074;

-- from TC 4.4.2: Orc Survivor (35882) guid 8186317, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8186317;

-- from TC 4.4.2: Orc Survivor (35882) guid 8186331, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8186331;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184938, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8184938;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184968, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8184968;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184969, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8184969;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184970, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8184970;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184972, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8184972;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184981, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8184981;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184982, The Lost Isles: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=8184982;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184995, The Lost Isles: wanders as in TC 4.4.2 (radius cut to 3.6 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.6 WHERE `guid`=8184995;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184996, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8184996;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8184999, The Lost Isles: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=8184999;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8185002, The Lost Isles: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=8185002;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8185005, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185005;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8185006, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185006;

-- from TC 4.4.2: Alliance Sailor (36176) guid 8185011, The Lost Isles: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=8185011;

-- from LoA: Jumping Monkey (36383) guid 8185137, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185137;

-- from LoA: Jumping Monkey (36383) guid 8185140, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185140;

-- from TC 4.4.2: Jumping Monkey (36383) guid 8185144, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185144;

-- from LoA: Jumping Monkey (36383) guid 8185145, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185145;

-- from TC 4.4.2: Jumping Monkey (36383) guid 8185148, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185148;

-- from TC 4.4.2: Jumping Monkey (36383) guid 8185163, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185163;

-- from TC 4.4.2: Jumping Monkey (36383) guid 8185176, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185176;

-- from TC 4.4.2: Jumping Monkey (36383) guid 8185177, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185177;

-- from LoA: Jumping Monkey (36383) guid 8185178, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185178;

-- from LoA: Jumping Monkey (36383) guid 8185181, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185181;

-- from LoA: Jumping Monkey (36383) guid 8185208, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8185208;

-- from LoA: Jumping Monkey (36383) guid 8186294, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8186294;

-- from TC 4.4.2: Jumping Monkey (36383) guid 8186904, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8186904;

-- from LoA: Jumping Monkey (36383) guid 8187002, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8187002;

-- from LoA: Jumping Monkey (36383) guid 8187017, The Lost Isles: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8187017;

-- from TC 4.4.2: The Hammer (36682) guid 8185180, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185180;

-- from TC 4.4.2: Teraptor Matriarch (36735) guid 8185131, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8185131;

-- from TC 4.4.2: Teraptor Matriarch (36735) guid 8186548, The Lost Isles: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=8186548;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402237, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402237;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402236, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402236;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402235, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402235;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402234, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402234;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402233, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402233;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402232, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402232;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402231, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402231;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402230, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402230;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402229, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402229;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402228, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402228;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402227, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402227;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402226, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402226;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402225, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402225;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402224, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402224;

-- generated (replace if real data turns up): Swamp Crocolisk (37078) guid 8402223, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8402223;

-- generated (replace if real data turns up): Freed Emberstone Villager (38425) guid 234503, Gilneas: wander radius 10 yd reached a drop (radius cut to 3.6 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.6 WHERE `guid`=234503;

-- from TC 4.4.2: Oomlot Warrior (38531) guid 8187230, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8187230;

-- from TC 4.4.2: Oomlot Warrior (38531) guid 8187287, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8187287;

-- from TC 4.4.2: Oomlot Warrior (38531) guid 8187359, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8187359;

-- from TC 4.4.2: Oomlot Warrior (38531) guid 8187367, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8187367;

-- from TC 4.4.2: Oomlot Warrior (38531) guid 8187389, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8187389;

-- from TC 4.4.2: Alliance Paratrooper (39069) guid 8188362, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8188362;

-- from TC 4.4.2: Alliance Paratrooper (39069) guid 8188364, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8188364;

-- generated (replace if real data turns up): Bastia (39147) guid 8189004, The Lost Isles: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8189004;

-- generated (replace if real data turns up): Bastia (39147) guid 9921673, The Lost Isles: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9921673;

-- from TC 4.4.2: Brute Overseer (39193) guid 9921739, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=9921739;

-- from TC 4.4.2: Brute Overseer (39193) guid 9921727, The Lost Isles: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=9921727;

-- from TC 4.4.2: Brute Overseer (39193) guid 9921717, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=9921717;

-- from TC 4.4.2: Blastshadow the Brutemaster (39194) guid 8188599, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8188599;

-- from TC 4.4.2: Delicia Whipsnaps (39195) guid 8188598, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8188598;

-- from TC 4.4.2: Steamwheedle Shark (39354) guid 8188679, The Lost Isles: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=8188679;

-- from TC 4.4.2: Steamwheedle Shark (39354) guid 9921835, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=9921835;

-- from TC 4.4.2: Southsea Mercenary (39449) guid 8188912, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8188912;

-- from TC 4.4.2: Southsea Mercenary (39449) guid 8188920, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8188920;

-- from TC 4.4.2: Southsea Mercenary (39449) guid 8188940, The Lost Isles: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8188940;

-- generated (replace if real data turns up): Jungle Panther (40064) guid 8188820, The Lost Isles: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8188820;

-- generated (replace if real data turns up): Funafuti (40073) guid 222680, Kezan: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=222680;

-- generated (replace if real data turns up): Atiu (40074) guid 222677, Kezan: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=222677;

-- generated (replace if real data turns up): Avarua (40075) guid 222678, Kezan: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=222678;

-- generated (replace if real data turns up): Rima (40076) guid 222675, Kezan: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=222675;

-- generated (replace if real data turns up): Mata (40077) guid 222679, Kezan: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=222679;

-- generated (replace if real data turns up): Twilight Priestess (42823) guid 226993, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=226993;

-- generated (replace if real data turns up): Twilight Priestess (42823) guid 231105, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=231105;

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226745, Deepholm: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=226745;

-- from LoA: Stone Trogg Geomancer (43234) guid 229774, Deepholm: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=229774;

-- generated (replace if real data turns up): Stagecoach Horse (43338) guid 9890362, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9890362;

-- generated (replace if real data turns up): Stagecoach Horse (43338) guid 9890361, Gilneas: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9890361;

-- from LoA: Verlok Pillartumbler (43513) guid 227112, Deepholm: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=227112;

-- from LoA: Verlok Pillartumbler (43513) guid 227160, Deepholm: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=227160;

-- from TC 4.4.2: Stone Trogg Reinforcement (43960) guid 230093, Deepholm: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=230093;

-- from TC 4.4.2: Stone Trogg Reinforcement (43960) guid 230112, Deepholm: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=230112;

-- from TC 4.4.2: Stone Trogg Reinforcement (43960) guid 230118, Deepholm: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=230118;

-- from TC 4.4.2: Frightened Chicken (44426) guid 236748, Gilneas City: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.0 WHERE `guid`=236748;

-- from TC 4.4.2: Frightened Chicken (44426) guid 236750, Gilneas City: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.0 WHERE `guid`=236750;

-- generated (replace if real data turns up): Frightened Chicken (44426) guid 236754, Gilneas City: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=236754;

-- generated (replace if real data turns up): Frightened Chicken (44426) guid 236755, Gilneas City: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=236755;

-- from TC 4.4.2: Frightened Chicken (44426) guid 236757, Gilneas City: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.0 WHERE `guid`=236757;

-- generated (replace if real data turns up): Frightened Chicken (44426) guid 236758, Gilneas City: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=236758;

-- from TC 4.4.2: Frightened Chicken (44426) guid 236762, Gilneas City: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.0 WHERE `guid`=236762;

-- generated (replace if real data turns up): Frightened Chicken (44426) guid 237028, Gilneas City: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=237028;

-- generated (replace if real data turns up): Frightened Chicken (44426) guid 237032, Gilneas City: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=237032;

-- generated (replace if real data turns up): Frightened Chicken (44426) guid 237059, Gilneas City: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=237059;

-- generated (replace if real data turns up): Frightened Chicken (44426) guid 237072, Gilneas City: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=237072;

-- generated (replace if real data turns up): Frightened Chicken (44426) guid 237083, Gilneas City: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=237083;

-- from TC 4.4.2: Twilight Defiler (44680) guid 226384, Deepholm: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=226384;

-- from TC 4.4.2: Twilight Defiler (44680) guid 226435, Deepholm: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=226435;

-- generated (replace if real data turns up): Twilight Heretic (44681) guid 226367, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=226367;

-- from TC 4.4.2: Twilight Heretic (44681) guid 226394, Deepholm: wanders as in TC 4.4.2 (radius cut to 6.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=226394;

-- generated (replace if real data turns up): Twilight Heretic (44681) guid 226549, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=226549;

-- from TC 4.4.2: Exiled Mage (47552) guid 8427225, Tol Barad: wanders as in TC 4.4.2
UPDATE `creature` SET `MovementType`=1,`spawndist`=10.0 WHERE `guid`=8427225;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 227446, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=227446;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 227450, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=227450;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 227537, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=227537;

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 228617, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=228617;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227449, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=227449;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227454, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=227454;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227458, Deepholm: wander radius 10 yd reached a drop (radius cut to 2.2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.2 WHERE `guid`=227458;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227463, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=227463;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227464, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=227464;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 232576, Deepholm: wander radius 10 yd reached a drop (radius cut to 3.6 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.6 WHERE `guid`=232576;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 232619, Deepholm: wander radius 10 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=232619;

-- generated (replace if real data turns up): Suspicious Villager (47657) guid 4978, Tol Barad Peninsula: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (4978,9770234);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(4978,4978,0,0,2,0,0),
(4978,9770234,4.2,330,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9770234;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9770234;
DELETE FROM `waypoint_data` WHERE `id`=97702340;

-- generated (replace if real data turns up): Squirrel (1412) guid 5434, Tol Barad Peninsula: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (5434,9770002);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(5434,5434,0,0,2,0,0),
(5434,9770002,5.3,175,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9770002;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9770002;
DELETE FROM `waypoint_data` WHERE `id`=97700020;

-- generated (replace if real data turns up): Kezan Citizen (35075) guid 222921, Kezan: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (222921,222924);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(222921,222921,0,0,2,0,0),
(222921,222924,2.8,276,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=222924;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=222924;
DELETE FROM `waypoint_data` WHERE `id`=2229240;

-- generated (replace if real data turns up): Kezan Citizen (35063) guid 223192, Kezan: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (223192,223199);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(223192,223192,0,0,2,0,0),
(223192,223199,2.0,174,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=223199;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=223199;
DELETE FROM `waypoint_data` WHERE `id`=2231990;

-- generated (replace if real data turns up): Twilight Defiler (44680) guid 226391, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (226391,226585);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(226391,226391,0,0,2,0,0),
(226391,226585,5.7,108,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=226585;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=226585;
DELETE FROM `waypoint_data` WHERE `id`=2265850;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 229958, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (229958,230298);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(229958,229958,0,0,2,0,0),
(229958,230298,3.0,92,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230298;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230298;
DELETE FROM `waypoint_data` WHERE `id`=2302980;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 229975, Deepholm: 11 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (229975,230178,229999,230073,230115,230146,230158,230242,230308,230539,230936);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(229975,229975,0,0,2,0,0),
(229975,230178,4.9,263,2,0,0),
(229975,229999,4.8,0,2,0,0),
(229975,230073,4.0,310,2,0,0),
(229975,230115,5.7,228,2,0,0),
(229975,230146,5.6,308,2,0,0),
(229975,230158,4.8,259,2,0,0),
(229975,230242,5.6,308,2,0,0),
(229975,230308,5.0,266,2,0,0),
(229975,230539,2.6,178,2,0,0),
(229975,230936,4.8,259,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230178;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230178;
DELETE FROM `waypoint_data` WHERE `id`=2301780;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=229999;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=229999;
DELETE FROM `waypoint_data` WHERE `id`=2299990;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230073;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230073;
DELETE FROM `waypoint_data` WHERE `id`=2300730;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230115;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230115;
DELETE FROM `waypoint_data` WHERE `id`=2301150;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230146;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230146;
DELETE FROM `waypoint_data` WHERE `id`=2301460;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230158;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230158;
DELETE FROM `waypoint_data` WHERE `id`=2301580;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230242;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230242;
DELETE FROM `waypoint_data` WHERE `id`=2302420;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230308;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230308;
DELETE FROM `waypoint_data` WHERE `id`=2303080;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230539;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230539;
DELETE FROM `waypoint_data` WHERE `id`=2305390;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230936;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230936;
DELETE FROM `waypoint_data` WHERE `id`=2309360;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 229977, Deepholm: 12 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (229977,230090,230508,230084,230091,230105,230320,230944,230149,230507,230101,230141);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(229977,229977,0,0,2,0,0),
(229977,230090,5.7,112,2,0,0),
(229977,230508,3.5,304,2,0,0),
(229977,230084,5.9,329,2,0,0),
(229977,230091,5.3,279,2,0,0),
(229977,230105,5.3,279,2,0,0),
(229977,230320,4.5,245,2,0,0),
(229977,230944,3.6,305,2,0,0),
(229977,230149,6.0,53,2,0,0),
(229977,230507,5.9,53,2,0,0),
(229977,230101,4.5,20,2,0,0),
(229977,230141,2.4,56,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230090;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230090;
DELETE FROM `waypoint_data` WHERE `id`=2300900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230508;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230508;
DELETE FROM `waypoint_data` WHERE `id`=2305080;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230084;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230084;
DELETE FROM `waypoint_data` WHERE `id`=2300840;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230091;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230091;
DELETE FROM `waypoint_data` WHERE `id`=2300910;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230105;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230105;
DELETE FROM `waypoint_data` WHERE `id`=2301050;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230320;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230320;
DELETE FROM `waypoint_data` WHERE `id`=2303200;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230944;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230944;
DELETE FROM `waypoint_data` WHERE `id`=2309440;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230149;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230149;
DELETE FROM `waypoint_data` WHERE `id`=2301490;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230507;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230507;
DELETE FROM `waypoint_data` WHERE `id`=2305070;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230101;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230101;
DELETE FROM `waypoint_data` WHERE `id`=2301010;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230141;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230141;
DELETE FROM `waypoint_data` WHERE `id`=2301410;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 229982, Deepholm: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (229982,230098,230126,230077,230083);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(229982,229982,0,0,2,0,0),
(229982,230098,2.6,225,2,0,0),
(229982,230126,2.0,2,2,0,0),
(229982,230077,3.0,357,2,0,0),
(229982,230083,2.9,157,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230098;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230098;
DELETE FROM `waypoint_data` WHERE `id`=2300980;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230126;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230126;
DELETE FROM `waypoint_data` WHERE `id`=2301260;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230077;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230077;
DELETE FROM `waypoint_data` WHERE `id`=2300770;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230083;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230083;
DELETE FROM `waypoint_data` WHERE `id`=2300830;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 229983, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (229983,230180);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(229983,229983,0,0,2,0,0),
(229983,230180,3.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230180;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230180;
DELETE FROM `waypoint_data` WHERE `id`=2301800;

-- generated (replace if real data turns up): Fungal Terror (43954) guid 229994, Deepholm: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (229994,230081,230089,230505);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(229994,229994,0,0,2,0,0),
(229994,230081,4.7,98,2,0,0),
(229994,230089,2.0,339,2,0,0),
(229994,230505,2.0,339,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230081;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230081;
DELETE FROM `waypoint_data` WHERE `id`=2300810;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230089;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230089;
DELETE FROM `waypoint_data` WHERE `id`=2300890;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230505;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230505;
DELETE FROM `waypoint_data` WHERE `id`=2305050;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 229998, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (229998,230160);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(229998,229998,0,0,2,0,0),
(229998,230160,5.8,267,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230160;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230160;
DELETE FROM `waypoint_data` WHERE `id`=2301600;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230003, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230003,230082);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230003,230003,0,0,2,0,0),
(230003,230082,3.5,79,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230082;
DELETE FROM `waypoint_data` WHERE `id`=2300820;

-- generated (replace if real data turns up): Fungal Terror (43954) guid 230057, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230057,230060);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230057,230057,0,0,2,0,0),
(230057,230060,3.3,122,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230060;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230060;
DELETE FROM `waypoint_data` WHERE `id`=2300600;

-- generated (replace if real data turns up): Fungal Terror (43954) guid 230067, Deepholm: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230067,230127,230337,230535,230542);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230067,230067,0,0,2,0,0),
(230067,230127,2.0,4,2,0,0),
(230067,230337,2.0,4,2,0,0),
(230067,230535,2.0,4,2,0,0),
(230067,230542,4.8,323,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230127;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230127;
DELETE FROM `waypoint_data` WHERE `id`=2301270;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230337;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230337;
DELETE FROM `waypoint_data` WHERE `id`=2303370;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230535;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230535;
DELETE FROM `waypoint_data` WHERE `id`=2305350;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230542;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230542;
DELETE FROM `waypoint_data` WHERE `id`=2305420;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230071, Deepholm: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230071,230194,230152,230099);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230071,230071,0,0,2,0,0),
(230071,230194,2.0,10,2,0,0),
(230071,230152,3.0,180,2,0,0),
(230071,230099,4.0,112,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230194;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230194;
DELETE FROM `waypoint_data` WHERE `id`=2301940;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230152;
DELETE FROM `waypoint_data` WHERE `id`=2301520;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230099;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230099;
DELETE FROM `waypoint_data` WHERE `id`=2300990;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230072, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230072,230319);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230072,230072,0,0,2,0,0),
(230072,230319,3.0,164,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230319;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230319;
DELETE FROM `waypoint_data` WHERE `id`=2303190;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230074, Deepholm: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230074,230143,230942,230097,230243,230100);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230074,230074,0,0,2,0,0),
(230074,230143,3.4,253,2,0,0),
(230074,230942,4.5,241,2,0,0),
(230074,230097,4.5,241,2,0,0),
(230074,230243,5.0,217,2,0,0),
(230074,230100,3.8,301,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230143;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230143;
DELETE FROM `waypoint_data` WHERE `id`=2301430;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230942;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230942;
DELETE FROM `waypoint_data` WHERE `id`=2309420;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230097;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230097;
DELETE FROM `waypoint_data` WHERE `id`=2300970;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230243;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230243;
DELETE FROM `waypoint_data` WHERE `id`=2302430;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230100;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230100;
DELETE FROM `waypoint_data` WHERE `id`=2301000;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230078, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230078,230193);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230078,230078,0,0,2,0,0),
(230078,230193,3.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230193;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230193;
DELETE FROM `waypoint_data` WHERE `id`=2301930;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230080, Deepholm: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230080,230190,230197,230767,230142,230520);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230080,230080,0,0,2,0,0),
(230080,230190,5.4,262,2,0,0),
(230080,230197,3.6,233,2,0,0),
(230080,230767,5.6,214,2,0,0),
(230080,230142,2.0,181,2,0,0),
(230080,230520,2.0,181,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230190;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230190;
DELETE FROM `waypoint_data` WHERE `id`=2301900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230197;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230197;
DELETE FROM `waypoint_data` WHERE `id`=2301970;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230767;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230767;
DELETE FROM `waypoint_data` WHERE `id`=2307670;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230142;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230142;
DELETE FROM `waypoint_data` WHERE `id`=2301420;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230520;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230520;
DELETE FROM `waypoint_data` WHERE `id`=2305200;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230086, Deepholm: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230086,230541,230328);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230086,230086,0,0,2,0,0),
(230086,230541,2.8,180,2,0,0),
(230086,230328,2.8,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230541;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230541;
DELETE FROM `waypoint_data` WHERE `id`=2305410;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230328;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230328;
DELETE FROM `waypoint_data` WHERE `id`=2303280;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230087, Deepholm: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230087,230244,230102,230150,230935);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230087,230087,0,0,2,0,0),
(230087,230244,2.0,359,2,0,0),
(230087,230102,5.3,39,2,0,0),
(230087,230150,2.5,58,2,0,0),
(230087,230935,2.6,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230244;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230244;
DELETE FROM `waypoint_data` WHERE `id`=2302440;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230102;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230102;
DELETE FROM `waypoint_data` WHERE `id`=2301020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230150;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230150;
DELETE FROM `waypoint_data` WHERE `id`=2301500;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230935;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230935;
DELETE FROM `waypoint_data` WHERE `id`=2309350;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230088, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230088,230523);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230088,230088,0,0,2,0,0),
(230088,230523,2.0,330,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230523;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230523;
DELETE FROM `waypoint_data` WHERE `id`=2305230;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 230108, Deepholm: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (230108,230536,230151,230540);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(230108,230108,0,0,2,0,0),
(230108,230536,3.0,180,2,0,0),
(230108,230151,2.2,106,2,0,0),
(230108,230540,2.2,107,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230536;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230536;
DELETE FROM `waypoint_data` WHERE `id`=2305360;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230151;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230151;
DELETE FROM `waypoint_data` WHERE `id`=2301510;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=230540;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230540;
DELETE FROM `waypoint_data` WHERE `id`=2305400;

-- generated (replace if real data turns up): Orc Raider (37916) guid 233042, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (233042,9890174);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(233042,233042,0,0,2,0,0),
(233042,9890174,5.7,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890174;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890174;
DELETE FROM `waypoint_data` WHERE `id`=98901740;

-- generated (replace if real data turns up): Freed Emberstone Villager (38425) guid 234494, Gilneas: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (234494,234497,234498,234499,234508);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(234494,234494,0,0,2,0,0),
(234494,234497,4.5,227,2,0,0),
(234494,234498,4.0,271,2,0,0),
(234494,234499,2.7,150,2,0,0),
(234494,234508,3.9,134,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=234497;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234497;
DELETE FROM `waypoint_data` WHERE `id`=2344970;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=234498;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234498;
DELETE FROM `waypoint_data` WHERE `id`=2344980;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=234499;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234499;
DELETE FROM `waypoint_data` WHERE `id`=2344990;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=234508;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234508;
DELETE FROM `waypoint_data` WHERE `id`=2345080;

-- generated (replace if real data turns up): Freed Emberstone Villager (38425) guid 234505, Gilneas: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (234505,234507,234509,234510);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(234505,234505,0,0,2,0,0),
(234505,234507,2.9,12,2,0,0),
(234505,234509,2.0,316,2,0,0),
(234505,234510,2.7,323,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=234507;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234507;
DELETE FROM `waypoint_data` WHERE `id`=2345070;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=234509;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234509;
DELETE FROM `waypoint_data` WHERE `id`=2345090;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=234510;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234510;
DELETE FROM `waypoint_data` WHERE `id`=2345100;

-- generated (replace if real data turns up): Bloodfang Stalker (35229) guid 235787, Gilneas City: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (235787,235791);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(235787,235787,0,0,2,0,0),
(235787,235791,3.7,325,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=235791;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=235791;
DELETE FROM `waypoint_data` WHERE `id`=2357910;

-- generated (replace if real data turns up): Bloodfang Stalker (35229) guid 235801, Gilneas City: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (235801,235878);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(235801,235801,0,0,2,0,0),
(235801,235878,2.5,35,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=235878;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=235878;
DELETE FROM `waypoint_data` WHERE `id`=2358780;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8185826, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8185826,8187308,8187387);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8185826,8185826,0,0,2,0,0),
(8185826,8187308,2.0,0,2,0,0),
(8185826,8187387,5.6,317,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187308;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187308;
DELETE FROM `waypoint_data` WHERE `id`=81873080;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187387;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187387;
DELETE FROM `waypoint_data` WHERE `id`=81873870;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8185841, The Lost Isles: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8185841,8187277,8187303,8187228);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8185841,8185841,0,0,2,0,0),
(8185841,8187277,2.0,360,2,0,0),
(8185841,8187303,2.0,360,2,0,0),
(8185841,8187228,2.9,59,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187277;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187277;
DELETE FROM `waypoint_data` WHERE `id`=81872770;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187303;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187303;
DELETE FROM `waypoint_data` WHERE `id`=81873030;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187228;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187228;
DELETE FROM `waypoint_data` WHERE `id`=81872280;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187216, The Lost Isles: 10 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187216,8187255,8187268,8187289,8187296,8187297,8187321,8187217,8187231,8187354);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187216,8187216,0,0,2,0,0),
(8187216,8187255,2.1,222,2,0,0),
(8187216,8187268,5.1,163,2,0,0),
(8187216,8187289,3.7,148,2,0,0),
(8187216,8187296,2.0,180,2,0,0),
(8187216,8187297,5.5,200,2,0,0),
(8187216,8187321,4.2,155,2,0,0),
(8187216,8187217,5.8,146,2,0,0),
(8187216,8187231,5.3,86,2,0,0),
(8187216,8187354,5.6,101,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187255;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187255;
DELETE FROM `waypoint_data` WHERE `id`=81872550;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187268;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187268;
DELETE FROM `waypoint_data` WHERE `id`=81872680;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187289;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187289;
DELETE FROM `waypoint_data` WHERE `id`=81872890;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187296;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187296;
DELETE FROM `waypoint_data` WHERE `id`=81872960;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187297;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187297;
DELETE FROM `waypoint_data` WHERE `id`=81872970;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187321;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187321;
DELETE FROM `waypoint_data` WHERE `id`=81873210;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187217;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187217;
DELETE FROM `waypoint_data` WHERE `id`=81872170;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187231;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187231;
DELETE FROM `waypoint_data` WHERE `id`=81872310;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187354;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187354;
DELETE FROM `waypoint_data` WHERE `id`=81873540;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187229, The Lost Isles: 12 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187229,8187245,8187265,8187282,8187284,8187312,8187286,8187313,8187318,8187252,8187292,8187323);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187229,8187229,0,0,2,0,0),
(8187229,8187245,3.3,309,2,0,0),
(8187229,8187265,2.7,289,2,0,0),
(8187229,8187282,5.0,300,2,0,0),
(8187229,8187284,3.9,321,2,0,0),
(8187229,8187312,4.5,294,2,0,0),
(8187229,8187286,4.4,249,2,0,0),
(8187229,8187313,4.5,241,2,0,0),
(8187229,8187318,2.5,259,2,0,0),
(8187229,8187252,3.6,11,2,0,0),
(8187229,8187292,4.6,9,2,0,0),
(8187229,8187323,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187245;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187245;
DELETE FROM `waypoint_data` WHERE `id`=81872450;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187265;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187265;
DELETE FROM `waypoint_data` WHERE `id`=81872650;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187282;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187282;
DELETE FROM `waypoint_data` WHERE `id`=81872820;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187284;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187284;
DELETE FROM `waypoint_data` WHERE `id`=81872840;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187312;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187312;
DELETE FROM `waypoint_data` WHERE `id`=81873120;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187286;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187286;
DELETE FROM `waypoint_data` WHERE `id`=81872860;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187313;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187313;
DELETE FROM `waypoint_data` WHERE `id`=81873130;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187318;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187318;
DELETE FROM `waypoint_data` WHERE `id`=81873180;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187252;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187252;
DELETE FROM `waypoint_data` WHERE `id`=81872520;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187292;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187292;
DELETE FROM `waypoint_data` WHERE `id`=81872920;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187323;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187323;
DELETE FROM `waypoint_data` WHERE `id`=81873230;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187253, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187253,8187276,8187322);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187253,8187253,0,0,2,0,0),
(8187253,8187276,2.0,180,2,0,0),
(8187253,8187322,5.2,70,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187276;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187276;
DELETE FROM `waypoint_data` WHERE `id`=81872760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187322;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187322;
DELETE FROM `waypoint_data` WHERE `id`=81873220;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187254, The Lost Isles: 10 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187254,8187262,8187291,8187311,8187336,8187366,8187267,8187271,8187319,8187324);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187254,8187254,0,0,2,0,0),
(8187254,8187262,2.1,346,2,0,0),
(8187254,8187291,2.1,302,2,0,0),
(8187254,8187311,5.4,359,2,0,0),
(8187254,8187336,5.4,324,2,0,0),
(8187254,8187366,2.2,304,2,0,0),
(8187254,8187267,2.0,238,2,0,0),
(8187254,8187271,2.0,180,2,0,0),
(8187254,8187319,2.0,0,2,0,0),
(8187254,8187324,2.0,184,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187262;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187262;
DELETE FROM `waypoint_data` WHERE `id`=81872620;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187291;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187291;
DELETE FROM `waypoint_data` WHERE `id`=81872910;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187311;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187311;
DELETE FROM `waypoint_data` WHERE `id`=81873110;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187336;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187336;
DELETE FROM `waypoint_data` WHERE `id`=81873360;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187366;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187366;
DELETE FROM `waypoint_data` WHERE `id`=81873660;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187267;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187267;
DELETE FROM `waypoint_data` WHERE `id`=81872670;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187271;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187271;
DELETE FROM `waypoint_data` WHERE `id`=81872710;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187319;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187319;
DELETE FROM `waypoint_data` WHERE `id`=81873190;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187324;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187324;
DELETE FROM `waypoint_data` WHERE `id`=81873240;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187259, The Lost Isles: 7 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187259,8187260,8187279,8187280,8187301,8187309,8187369);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187259,8187259,0,0,2,0,0),
(8187259,8187260,4.7,235,2,0,0),
(8187259,8187279,4.7,255,2,0,0),
(8187259,8187280,2.0,0,2,0,0),
(8187259,8187301,3.8,332,2,0,0),
(8187259,8187309,2.0,0,2,0,0),
(8187259,8187369,4.6,252,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187260;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187260;
DELETE FROM `waypoint_data` WHERE `id`=81872600;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187279;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187279;
DELETE FROM `waypoint_data` WHERE `id`=81872790;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187280;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187280;
DELETE FROM `waypoint_data` WHERE `id`=81872800;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187301;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187301;
DELETE FROM `waypoint_data` WHERE `id`=81873010;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187309;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187309;
DELETE FROM `waypoint_data` WHERE `id`=81873090;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187369;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187369;
DELETE FROM `waypoint_data` WHERE `id`=81873690;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187261, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187261,8187331);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187261,8187261,0,0,2,0,0),
(8187261,8187331,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187331;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187331;
DELETE FROM `waypoint_data` WHERE `id`=81873310;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187272, The Lost Isles: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187272,8187300,8187334,8187332,8187335);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187272,8187272,0,0,2,0,0),
(8187272,8187300,2.0,360,2,0,0),
(8187272,8187334,2.0,15,2,0,0),
(8187272,8187332,2.0,91,2,0,0),
(8187272,8187335,3.4,197,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187300;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187300;
DELETE FROM `waypoint_data` WHERE `id`=81873000;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187334;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187334;
DELETE FROM `waypoint_data` WHERE `id`=81873340;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187332;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187332;
DELETE FROM `waypoint_data` WHERE `id`=81873320;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187335;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187335;
DELETE FROM `waypoint_data` WHERE `id`=81873350;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187273, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187273,8187298);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187273,8187273,0,0,2,0,0),
(8187273,8187298,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187298;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187298;
DELETE FROM `waypoint_data` WHERE `id`=81872980;

-- generated (replace if real data turns up): Oomlot Warrior (38531) guid 8187274, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8187274,8187299);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8187274,8187274,0,0,2,0,0),
(8187274,8187299,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8187299;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187299;
DELETE FROM `waypoint_data` WHERE `id`=81872990;

-- generated (replace if real data turns up): Pterrordax Scavenger (36719) guid 8188636, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8188636,8188651);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8188636,8188636,0,0,2,0,0),
(8188636,8188651,3.2,316,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8188651;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8188651;
DELETE FROM `waypoint_data` WHERE `id`=81886510;

-- generated (replace if real data turns up): Alliance Mage Infantry (47598) guid 8427112, Tol Barad: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8427112,8427126);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8427112,8427112,0,0,2,0,0),
(8427112,8427126,3.0,144,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8427126;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8427126;
DELETE FROM `waypoint_data` WHERE `id`=84271260;

-- generated (replace if real data turns up): Fungal Behemoth (42475) guid 9565550, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565550,9565554);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565550,9565550,0,0,2,0,0),
(9565550,9565554,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565554;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565554;
DELETE FROM `waypoint_data` WHERE `id`=95655540;

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565562, Deepholm: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565562,9565564,9565565,9565567,9565568,9565563);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565562,9565562,0,0,2,0,0),
(9565562,9565564,2.0,243,2,0,0),
(9565562,9565565,2.0,51,2,0,0),
(9565562,9565567,2.0,97,2,0,0),
(9565562,9565568,2.0,189,2,0,0),
(9565562,9565563,2.0,240,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565564;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565564;
DELETE FROM `waypoint_data` WHERE `id`=95655640;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565565;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565565;
DELETE FROM `waypoint_data` WHERE `id`=95655650;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565567;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565567;
DELETE FROM `waypoint_data` WHERE `id`=95655670;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565568;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565568;
DELETE FROM `waypoint_data` WHERE `id`=95655680;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565563;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565563;
DELETE FROM `waypoint_data` WHERE `id`=95655630;

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565570, Deepholm: 7 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565570,9565575,9565571,9565572,9565573,9565574,9565576);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565570,9565570,0,0,2,0,0),
(9565570,9565575,3.4,274,2,0,0),
(9565570,9565571,2.9,288,2,0,0),
(9565570,9565572,4.6,317,2,0,0),
(9565570,9565573,3.5,317,2,0,0),
(9565570,9565574,2.0,274,2,0,0),
(9565570,9565576,4.2,288,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565575;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565575;
DELETE FROM `waypoint_data` WHERE `id`=95655750;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565571;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565571;
DELETE FROM `waypoint_data` WHERE `id`=95655710;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565572;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565572;
DELETE FROM `waypoint_data` WHERE `id`=95655720;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565573;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565573;
DELETE FROM `waypoint_data` WHERE `id`=95655730;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565574;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565574;
DELETE FROM `waypoint_data` WHERE `id`=95655740;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565576;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565576;
DELETE FROM `waypoint_data` WHERE `id`=95655760;

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565579, Deepholm: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565579,9565582,9565581,9565580,9565583);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565579,9565579,0,0,2,0,0),
(9565579,9565582,4.6,62,2,0,0),
(9565579,9565581,3.8,101,2,0,0),
(9565579,9565580,4.4,96,2,0,0),
(9565579,9565583,4.3,114,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565582;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565582;
DELETE FROM `waypoint_data` WHERE `id`=95655820;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565581;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565581;
DELETE FROM `waypoint_data` WHERE `id`=95655810;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565580;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565580;
DELETE FROM `waypoint_data` WHERE `id`=95655800;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565583;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565583;
DELETE FROM `waypoint_data` WHERE `id`=95655830;

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565584, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565584,9565585);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565584,9565584,0,0,2,0,0),
(9565584,9565585,2.0,221,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565585;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565585;
DELETE FROM `waypoint_data` WHERE `id`=95655850;

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565589, Deepholm: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565589,9565590,9565594,9565591,9565592,9565593);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565589,9565589,0,0,2,0,0),
(9565589,9565590,2.0,310,2,0,0),
(9565589,9565594,2.8,243,2,0,0),
(9565589,9565591,4.0,155,2,0,0),
(9565589,9565592,2.5,199,2,0,0),
(9565589,9565593,2.7,142,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565590;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565590;
DELETE FROM `waypoint_data` WHERE `id`=95655900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565594;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565594;
DELETE FROM `waypoint_data` WHERE `id`=95655940;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565591;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565591;
DELETE FROM `waypoint_data` WHERE `id`=95655910;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565592;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565592;
DELETE FROM `waypoint_data` WHERE `id`=95655920;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565593;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565593;
DELETE FROM `waypoint_data` WHERE `id`=95655930;

-- generated (replace if real data turns up): Stone Bat (42523) guid 9565598, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565598,9565599);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565598,9565598,0,0,2,0,0),
(9565598,9565599,2.5,271,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565599;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565599;
DELETE FROM `waypoint_data` WHERE `id`=95655990;

-- generated (replace if real data turns up): Jaspertip Crystal-gorger (43171) guid 9565605, Deepholm: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565605,9565608);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565605,9565605,0,0,2,0,0),
(9565605,9565608,4.7,63,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565608;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565608;
DELETE FROM `waypoint_data` WHERE `id`=95656080;

-- generated (replace if real data turns up): Kezan Citizen (35063) guid 9565730, Kezan: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565730,9565731);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565730,9565730,0,0,2,0,0),
(9565730,9565731,2.0,92,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565731;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565731;
DELETE FROM `waypoint_data` WHERE `id`=95657310;

-- generated (replace if real data turns up): Kezan Citizen (35075) guid 9565737, Kezan: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565737,9565742);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565737,9565737,0,0,2,0,0),
(9565737,9565742,5.7,17,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565742;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565742;
DELETE FROM `waypoint_data` WHERE `id`=95657420;

-- generated (replace if real data turns up): Island Turtle (36721) guid 9565756, The Lost Isles: 9 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565756,9565763,9565759,9565765,9565761,9565764,9565758,9565760,9565762);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565756,9565756,0,0,2,0,0),
(9565756,9565763,2.0,272,2,0,0),
(9565756,9565759,4.5,217,2,0,0),
(9565756,9565765,5.2,230,2,0,0),
(9565756,9565761,3.5,117,2,0,0),
(9565756,9565764,2.0,148,2,0,0),
(9565756,9565758,3.8,168,2,0,0),
(9565756,9565760,5.3,168,2,0,0),
(9565756,9565762,5.4,185,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565763;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565763;
DELETE FROM `waypoint_data` WHERE `id`=95657630;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565759;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565759;
DELETE FROM `waypoint_data` WHERE `id`=95657590;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565765;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565765;
DELETE FROM `waypoint_data` WHERE `id`=95657650;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565761;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565761;
DELETE FROM `waypoint_data` WHERE `id`=95657610;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565764;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565764;
DELETE FROM `waypoint_data` WHERE `id`=95657640;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565758;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565758;
DELETE FROM `waypoint_data` WHERE `id`=95657580;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565760;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565760;
DELETE FROM `waypoint_data` WHERE `id`=95657600;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565762;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565762;
DELETE FROM `waypoint_data` WHERE `id`=95657620;

-- generated (replace if real data turns up): Goblin Zombie (38815) guid 9565770, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565770,9921189,9921178);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565770,9565770,0,0,2,0,0),
(9565770,9921189,3.5,142,2,0,0),
(9565770,9921178,2.8,141,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921189;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921189;
DELETE FROM `waypoint_data` WHERE `id`=99211890;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921178;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921178;
DELETE FROM `waypoint_data` WHERE `id`=99211780;

-- generated (replace if real data turns up): Goblin Zombie (38815) guid 9565771, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565771,9921040);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565771,9565771,0,0,2,0,0),
(9565771,9921040,5.8,152,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921040;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921040;
DELETE FROM `waypoint_data` WHERE `id`=99210400;

-- generated (replace if real data turns up): Goblin Zombie (38815) guid 9565772, The Lost Isles: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565772,9565775,9565773,9565780,9565783,9565784);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565772,9565772,0,0,2,0,0),
(9565772,9565775,5.6,360,2,0,0),
(9565772,9565773,5.8,360,2,0,0),
(9565772,9565780,4.5,0,2,0,0),
(9565772,9565783,2.0,360,2,0,0),
(9565772,9565784,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565775;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565775;
DELETE FROM `waypoint_data` WHERE `id`=95657750;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565773;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565773;
DELETE FROM `waypoint_data` WHERE `id`=95657730;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565780;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565780;
DELETE FROM `waypoint_data` WHERE `id`=95657800;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565783;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565783;
DELETE FROM `waypoint_data` WHERE `id`=95657830;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565784;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565784;
DELETE FROM `waypoint_data` WHERE `id`=95657840;

-- generated (replace if real data turns up): Goblin Zombie (38815) guid 9565774, The Lost Isles: 12 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565774,9565795,9565810,9565789,9565791,9565793,9565777,9565781,9565776,9565778,9565779,9565787);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565774,9565774,0,0,2,0,0),
(9565774,9565795,5.6,360,2,0,0),
(9565774,9565810,5.5,360,2,0,0),
(9565774,9565789,4.9,360,2,0,0),
(9565774,9565791,5.8,360,2,0,0),
(9565774,9565793,5.3,360,2,0,0),
(9565774,9565777,2.0,180,2,0,0),
(9565774,9565781,2.0,181,2,0,0),
(9565774,9565776,2.0,180,2,0,0),
(9565774,9565778,2.0,0,2,0,0),
(9565774,9565779,2.0,180,2,0,0),
(9565774,9565787,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565795;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565795;
DELETE FROM `waypoint_data` WHERE `id`=95657950;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565810;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565810;
DELETE FROM `waypoint_data` WHERE `id`=95658100;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565789;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565789;
DELETE FROM `waypoint_data` WHERE `id`=95657890;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565791;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565791;
DELETE FROM `waypoint_data` WHERE `id`=95657910;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565793;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565793;
DELETE FROM `waypoint_data` WHERE `id`=95657930;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565777;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565777;
DELETE FROM `waypoint_data` WHERE `id`=95657770;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565781;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565781;
DELETE FROM `waypoint_data` WHERE `id`=95657810;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565776;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565776;
DELETE FROM `waypoint_data` WHERE `id`=95657760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565778;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565778;
DELETE FROM `waypoint_data` WHERE `id`=95657780;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565779;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565779;
DELETE FROM `waypoint_data` WHERE `id`=95657790;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565787;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565787;
DELETE FROM `waypoint_data` WHERE `id`=95657870;

-- generated (replace if real data turns up): Goblin Zombie (38815) guid 9565786, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565786,9921186,9921067);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565786,9565786,0,0,2,0,0),
(9565786,9921186,5.3,94,2,0,0),
(9565786,9921067,5.0,87,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921186;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921186;
DELETE FROM `waypoint_data` WHERE `id`=99211860;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921067;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921067;
DELETE FROM `waypoint_data` WHERE `id`=99210670;

-- generated (replace if real data turns up): Goblin Zombie (38815) guid 9565788, The Lost Isles: 19 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565788,9565792,9565800,9565802,9565803,9565804,9565805,9565809,9565811,9565790,9565794,9565796,9565797,9565798,9565799,9565801,9565806,9565807,9565808);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565788,9565788,0,0,2,0,0),
(9565788,9565792,5.1,180,2,0,0),
(9565788,9565800,3.7,180,2,0,0),
(9565788,9565802,2.3,180,2,0,0),
(9565788,9565803,3.3,180,2,0,0),
(9565788,9565804,2.9,180,2,0,0),
(9565788,9565805,4.5,180,2,0,0),
(9565788,9565809,2.0,180,2,0,0),
(9565788,9565811,2.0,180,2,0,0),
(9565788,9565790,2.8,180,2,0,0),
(9565788,9565794,4.3,180,2,0,0),
(9565788,9565796,3.2,180,2,0,0),
(9565788,9565797,2.0,180,2,0,0),
(9565788,9565798,4.8,180,2,0,0),
(9565788,9565799,3.5,180,2,0,0),
(9565788,9565801,2.1,180,2,0,0),
(9565788,9565806,4.0,180,2,0,0),
(9565788,9565807,2.0,180,2,0,0),
(9565788,9565808,2.4,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565792;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565792;
DELETE FROM `waypoint_data` WHERE `id`=95657920;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565800;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565800;
DELETE FROM `waypoint_data` WHERE `id`=95658000;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565802;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565802;
DELETE FROM `waypoint_data` WHERE `id`=95658020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565803;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565803;
DELETE FROM `waypoint_data` WHERE `id`=95658030;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565804;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565804;
DELETE FROM `waypoint_data` WHERE `id`=95658040;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565805;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565805;
DELETE FROM `waypoint_data` WHERE `id`=95658050;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565809;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565809;
DELETE FROM `waypoint_data` WHERE `id`=95658090;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565811;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565811;
DELETE FROM `waypoint_data` WHERE `id`=95658110;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565790;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565790;
DELETE FROM `waypoint_data` WHERE `id`=95657900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565794;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565794;
DELETE FROM `waypoint_data` WHERE `id`=95657940;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565796;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565796;
DELETE FROM `waypoint_data` WHERE `id`=95657960;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565797;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565797;
DELETE FROM `waypoint_data` WHERE `id`=95657970;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565798;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565798;
DELETE FROM `waypoint_data` WHERE `id`=95657980;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565799;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565799;
DELETE FROM `waypoint_data` WHERE `id`=95657990;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565801;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565801;
DELETE FROM `waypoint_data` WHERE `id`=95658010;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565806;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565806;
DELETE FROM `waypoint_data` WHERE `id`=95658060;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565807;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565807;
DELETE FROM `waypoint_data` WHERE `id`=95658070;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565808;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565808;
DELETE FROM `waypoint_data` WHERE `id`=95658080;

-- generated (replace if real data turns up): Squirrel (1412) guid 9565865, Tol Barad Peninsula: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565865,9565866);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565865,9565865,0,0,2,0,0),
(9565865,9565866,3.3,319,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565866;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565866;
DELETE FROM `waypoint_data` WHERE `id`=95658660;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890170, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890170,9890171);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890170,9890170,0,0,2,0,0),
(9890170,9890171,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890171;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890171;
DELETE FROM `waypoint_data` WHERE `id`=98901710;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890181, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890181,9890207);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890181,9890181,0,0,2,0,0),
(9890181,9890207,2.0,181,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890207;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890207;
DELETE FROM `waypoint_data` WHERE `id`=98902070;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890182, Gilneas: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890182,9890189,9890202);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890182,9890182,0,0,2,0,0),
(9890182,9890189,2.0,180,2,0,0),
(9890182,9890202,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890189;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890189;
DELETE FROM `waypoint_data` WHERE `id`=98901890;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890202;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890202;
DELETE FROM `waypoint_data` WHERE `id`=98902020;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890194, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890194,9890197);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890194,9890194,0,0,2,0,0),
(9890194,9890197,2.0,71,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890197;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890197;
DELETE FROM `waypoint_data` WHERE `id`=98901970;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890196, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890196,9890209);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890196,9890196,0,0,2,0,0),
(9890196,9890209,2.0,1,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890209;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890209;
DELETE FROM `waypoint_data` WHERE `id`=98902090;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890201, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890201,9890203);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890201,9890201,0,0,2,0,0),
(9890201,9890203,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890203;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890203;
DELETE FROM `waypoint_data` WHERE `id`=98902030;

-- generated (replace if real data turns up): Orc Raider (37916) guid 9890205, Gilneas: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9890205,9890206);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9890205,9890205,0,0,2,0,0),
(9890205,9890206,2.0,1,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9890206;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9890206;
DELETE FROM `waypoint_data` WHERE `id`=98902060;

-- generated (replace if real data turns up): SI:7 Infiltrator (35891) guid 9920851, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9920851,9920852);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9920851,9920851,0,0,2,0,0),
(9920851,9920852,4.2,290,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9920852;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9920852;
DELETE FROM `waypoint_data` WHERE `id`=99208520;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921038, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921038,9921169);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921038,9921038,0,0,2,0,0),
(9921038,9921169,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921169;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921169;
DELETE FROM `waypoint_data` WHERE `id`=99211690;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921041, The Lost Isles: 23 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921041,9921400,9921398,9921397,9921396,9921395,9921394,9921190,9921185,9921179,9921066,9921065,9921061,9921060,9921059,9921056,9921055,9921050,9921047,9921046,9921045,9921043,9921069);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921041,9921041,0,0,2,0,0),
(9921041,9921400,5.7,8,2,0,0),
(9921041,9921398,3.7,360,2,0,0),
(9921041,9921397,3.2,360,2,0,0),
(9921041,9921396,2.0,2,2,0,0),
(9921041,9921395,2.0,360,2,0,0),
(9921041,9921394,2.0,0,2,0,0),
(9921041,9921190,2.1,360,2,0,0),
(9921041,9921185,2.0,180,2,0,0),
(9921041,9921179,2.0,180,2,0,0),
(9921041,9921066,6.0,10,2,0,0),
(9921041,9921065,2.0,360,2,0,0),
(9921041,9921061,3.0,0,2,0,0),
(9921041,9921060,4.1,0,2,0,0),
(9921041,9921059,5.3,2,2,0,0),
(9921041,9921056,4.5,0,2,0,0),
(9921041,9921055,2.5,360,2,0,0),
(9921041,9921050,5.5,5,2,0,0),
(9921041,9921047,4.4,0,2,0,0),
(9921041,9921046,2.4,360,2,0,0),
(9921041,9921045,2.8,360,2,0,0),
(9921041,9921043,4.9,360,2,0,0),
(9921041,9921069,5.7,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921400;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921400;
DELETE FROM `waypoint_data` WHERE `id`=99214000;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921398;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921398;
DELETE FROM `waypoint_data` WHERE `id`=99213980;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921397;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921397;
DELETE FROM `waypoint_data` WHERE `id`=99213970;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921396;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921396;
DELETE FROM `waypoint_data` WHERE `id`=99213960;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921395;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921395;
DELETE FROM `waypoint_data` WHERE `id`=99213950;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921394;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921394;
DELETE FROM `waypoint_data` WHERE `id`=99213940;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921190;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921190;
DELETE FROM `waypoint_data` WHERE `id`=99211900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921185;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921185;
DELETE FROM `waypoint_data` WHERE `id`=99211850;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921179;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921179;
DELETE FROM `waypoint_data` WHERE `id`=99211790;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921066;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921066;
DELETE FROM `waypoint_data` WHERE `id`=99210660;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921065;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921065;
DELETE FROM `waypoint_data` WHERE `id`=99210650;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921061;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921061;
DELETE FROM `waypoint_data` WHERE `id`=99210610;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921060;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921060;
DELETE FROM `waypoint_data` WHERE `id`=99210600;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921059;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921059;
DELETE FROM `waypoint_data` WHERE `id`=99210590;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921056;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921056;
DELETE FROM `waypoint_data` WHERE `id`=99210560;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921055;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921055;
DELETE FROM `waypoint_data` WHERE `id`=99210550;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921050;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921050;
DELETE FROM `waypoint_data` WHERE `id`=99210500;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921047;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921047;
DELETE FROM `waypoint_data` WHERE `id`=99210470;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921046;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921046;
DELETE FROM `waypoint_data` WHERE `id`=99210460;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921045;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921045;
DELETE FROM `waypoint_data` WHERE `id`=99210450;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921043;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921043;
DELETE FROM `waypoint_data` WHERE `id`=99210430;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921069;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921069;
DELETE FROM `waypoint_data` WHERE `id`=99210690;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921053, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921053,9921188,9921058);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921053,9921053,0,0,2,0,0),
(9921053,9921188,2.0,359,2,0,0),
(9921053,9921058,2.0,181,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921188;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921188;
DELETE FROM `waypoint_data` WHERE `id`=99211880;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921058;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921058;
DELETE FROM `waypoint_data` WHERE `id`=99210580;

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921063, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921063,9921508);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921063,9921063,0,0,2,0,0),
(9921063,9921508,2.6,130,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921508;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921508;
DELETE FROM `waypoint_data` WHERE `id`=99215080;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921070, The Lost Isles: 8 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921070,9921180,9921402,9921177,9921082,9921081,9921079,9921183);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921070,9921070,0,0,2,0,0),
(9921070,9921180,2.0,359,2,0,0),
(9921070,9921402,3.9,180,2,0,0),
(9921070,9921177,2.0,180,2,0,0),
(9921070,9921082,5.9,180,2,0,0),
(9921070,9921081,5.2,180,2,0,0),
(9921070,9921079,5.5,180,2,0,0),
(9921070,9921183,2.8,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921180;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921180;
DELETE FROM `waypoint_data` WHERE `id`=99211800;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921402;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921402;
DELETE FROM `waypoint_data` WHERE `id`=99214020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921177;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921177;
DELETE FROM `waypoint_data` WHERE `id`=99211770;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921082;
DELETE FROM `waypoint_data` WHERE `id`=99210820;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921081;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921081;
DELETE FROM `waypoint_data` WHERE `id`=99210810;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921079;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921079;
DELETE FROM `waypoint_data` WHERE `id`=99210790;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921183;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921183;
DELETE FROM `waypoint_data` WHERE `id`=99211830;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921071, The Lost Isles: 15 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921071,9921088,9921087,9921086,9921085,9921084,9921083,9921080,9921078,9921077,9921076,9921075,9921074,9921073,9921072);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921071,9921071,0,0,2,0,0),
(9921071,9921088,3.0,360,2,0,0),
(9921071,9921087,2.0,180,2,0,0),
(9921071,9921086,2.0,359,2,0,0),
(9921071,9921085,2.0,180,2,0,0),
(9921071,9921084,2.0,360,2,0,0),
(9921071,9921083,2.1,360,2,0,0),
(9921071,9921080,2.0,360,2,0,0),
(9921071,9921078,2.8,360,2,0,0),
(9921071,9921077,2.0,0,2,0,0),
(9921071,9921076,2.0,360,2,0,0),
(9921071,9921075,2.3,0,2,0,0),
(9921071,9921074,2.0,180,2,0,0),
(9921071,9921073,2.0,360,2,0,0),
(9921071,9921072,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921088;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921088;
DELETE FROM `waypoint_data` WHERE `id`=99210880;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921087;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921087;
DELETE FROM `waypoint_data` WHERE `id`=99210870;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921086;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921086;
DELETE FROM `waypoint_data` WHERE `id`=99210860;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921085;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921085;
DELETE FROM `waypoint_data` WHERE `id`=99210850;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921084;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921084;
DELETE FROM `waypoint_data` WHERE `id`=99210840;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921083;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921083;
DELETE FROM `waypoint_data` WHERE `id`=99210830;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921080;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921080;
DELETE FROM `waypoint_data` WHERE `id`=99210800;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921078;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921078;
DELETE FROM `waypoint_data` WHERE `id`=99210780;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921077;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921077;
DELETE FROM `waypoint_data` WHERE `id`=99210770;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921076;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921076;
DELETE FROM `waypoint_data` WHERE `id`=99210760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921075;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921075;
DELETE FROM `waypoint_data` WHERE `id`=99210750;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921074;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921074;
DELETE FROM `waypoint_data` WHERE `id`=99210740;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921073;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921073;
DELETE FROM `waypoint_data` WHERE `id`=99210730;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921072;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921072;
DELETE FROM `waypoint_data` WHERE `id`=99210720;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921181, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921181,9921415);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921181,9921181,0,0,2,0,0),
(9921181,9921415,5.1,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921415;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921415;
DELETE FROM `waypoint_data` WHERE `id`=99214150;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921182, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921182,9921212,9921417);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921182,9921182,0,0,2,0,0),
(9921182,9921212,4.4,180,2,0,0),
(9921182,9921417,2.2,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921212;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921212;
DELETE FROM `waypoint_data` WHERE `id`=99212120;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921417;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921417;
DELETE FROM `waypoint_data` WHERE `id`=99214170;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921184, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921184,9921192,9921419);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921184,9921184,0,0,2,0,0),
(9921184,9921192,3.9,180,2,0,0),
(9921184,9921419,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921192;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921192;
DELETE FROM `waypoint_data` WHERE `id`=99211920;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921419;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921419;
DELETE FROM `waypoint_data` WHERE `id`=99214190;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921194, The Lost Isles: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921194,9921476,9921424,9921217);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921194,9921194,0,0,2,0,0),
(9921194,9921476,2.0,180,2,0,0),
(9921194,9921424,2.0,360,2,0,0),
(9921194,9921217,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921476;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921476;
DELETE FROM `waypoint_data` WHERE `id`=99214760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921424;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921424;
DELETE FROM `waypoint_data` WHERE `id`=99214240;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921217;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921217;
DELETE FROM `waypoint_data` WHERE `id`=99212170;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921195, The Lost Isles: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921195,9921464,9921426,9921202);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921195,9921195,0,0,2,0,0),
(9921195,9921464,2.6,198,2,0,0),
(9921195,9921426,5.1,206,2,0,0),
(9921195,9921202,4.1,204,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921464;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921464;
DELETE FROM `waypoint_data` WHERE `id`=99214640;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921426;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921426;
DELETE FROM `waypoint_data` WHERE `id`=99214260;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921202;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921202;
DELETE FROM `waypoint_data` WHERE `id`=99212020;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921196, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921196,9921502,9921368);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921196,9921196,0,0,2,0,0),
(9921196,9921502,2.0,180,2,0,0),
(9921196,9921368,5.1,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921502;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921502;
DELETE FROM `waypoint_data` WHERE `id`=99215020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921368;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921368;
DELETE FROM `waypoint_data` WHERE `id`=99213680;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921198, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921198,9921366);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921198,9921198,0,0,2,0,0),
(9921198,9921366,5.4,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921366;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921366;
DELETE FROM `waypoint_data` WHERE `id`=99213660;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921199, The Lost Isles: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921199,9921364,9921200,9921232);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921199,9921199,0,0,2,0,0),
(9921199,9921364,2.6,180,2,0,0),
(9921199,9921200,4.6,179,2,0,0),
(9921199,9921232,4.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921364;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921364;
DELETE FROM `waypoint_data` WHERE `id`=99213640;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921200;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921200;
DELETE FROM `waypoint_data` WHERE `id`=99212000;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921232;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921232;
DELETE FROM `waypoint_data` WHERE `id`=99212320;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921201, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921201,9921465,9921372);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921201,9921201,0,0,2,0,0),
(9921201,9921465,5.8,36,2,0,0),
(9921201,9921372,4.9,36,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921465;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921465;
DELETE FROM `waypoint_data` WHERE `id`=99214650;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921372;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921372;
DELETE FROM `waypoint_data` WHERE `id`=99213720;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921204, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921204,9921446,9921234);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921204,9921204,0,0,2,0,0),
(9921204,9921446,3.1,0,2,0,0),
(9921204,9921234,4.1,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921446;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921446;
DELETE FROM `waypoint_data` WHERE `id`=99214460;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921234;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921234;
DELETE FROM `waypoint_data` WHERE `id`=99212340;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921205, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921205,9921375,9921373);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921205,9921205,0,0,2,0,0),
(9921205,9921375,2.0,358,2,0,0),
(9921205,9921373,2.0,358,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921375;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921375;
DELETE FROM `waypoint_data` WHERE `id`=99213750;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921373;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921373;
DELETE FROM `waypoint_data` WHERE `id`=99213730;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921206, The Lost Isles: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921206,9921437,9921467,9921455);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921206,9921206,0,0,2,0,0),
(9921206,9921437,2.0,9,2,0,0),
(9921206,9921467,2.7,180,2,0,0),
(9921206,9921455,5.5,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921437;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921437;
DELETE FROM `waypoint_data` WHERE `id`=99214370;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921467;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921467;
DELETE FROM `waypoint_data` WHERE `id`=99214670;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921455;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921455;
DELETE FROM `waypoint_data` WHERE `id`=99214550;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921207, The Lost Isles: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921207,9921435,9921241,9921240);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921207,9921207,0,0,2,0,0),
(9921207,9921435,2.0,360,2,0,0),
(9921207,9921241,2.8,180,2,0,0),
(9921207,9921240,3.0,10,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921435;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921435;
DELETE FROM `waypoint_data` WHERE `id`=99214350;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921241;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921241;
DELETE FROM `waypoint_data` WHERE `id`=99212410;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921240;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921240;
DELETE FROM `waypoint_data` WHERE `id`=99212400;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921208, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921208,9921243);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921208,9921208,0,0,2,0,0),
(9921208,9921243,5.9,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921243;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921243;
DELETE FROM `waypoint_data` WHERE `id`=99212430;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921209, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921209,9921251);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921209,9921209,0,0,2,0,0),
(9921209,9921251,4.8,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921251;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921251;
DELETE FROM `waypoint_data` WHERE `id`=99212510;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921210, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921210,9921385);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921210,9921210,0,0,2,0,0),
(9921210,9921385,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921385;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921385;
DELETE FROM `waypoint_data` WHERE `id`=99213850;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921216, The Lost Isles: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921216,9921475,9921423,9921365,9921363);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921216,9921216,0,0,2,0,0),
(9921216,9921475,2.9,180,2,0,0),
(9921216,9921423,2.0,180,2,0,0),
(9921216,9921365,2.0,180,2,0,0),
(9921216,9921363,3.8,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921475;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921475;
DELETE FROM `waypoint_data` WHERE `id`=99214750;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921423;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921423;
DELETE FROM `waypoint_data` WHERE `id`=99214230;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921365;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921365;
DELETE FROM `waypoint_data` WHERE `id`=99213650;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921363;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921363;
DELETE FROM `waypoint_data` WHERE `id`=99213630;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921220, The Lost Isles: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921220,9921227,9921490,9921484,9921479);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921220,9921220,0,0,2,0,0),
(9921220,9921227,2.0,0,2,0,0),
(9921220,9921490,2.8,180,2,0,0),
(9921220,9921484,2.7,180,2,0,0),
(9921220,9921479,5.9,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921227;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921227;
DELETE FROM `waypoint_data` WHERE `id`=99212270;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921490;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921490;
DELETE FROM `waypoint_data` WHERE `id`=99214900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921484;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921484;
DELETE FROM `waypoint_data` WHERE `id`=99214840;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921479;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921479;
DELETE FROM `waypoint_data` WHERE `id`=99214790;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921237, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921237,9921376,9921374);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921237,9921237,0,0,2,0,0),
(9921237,9921376,2.0,179,2,0,0),
(9921237,9921374,4.9,359,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921376;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921376;
DELETE FROM `waypoint_data` WHERE `id`=99213760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921374;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921374;
DELETE FROM `waypoint_data` WHERE `id`=99213740;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921245, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921245,9921469);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921245,9921245,0,0,2,0,0),
(9921245,9921469,4.9,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921469;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921469;
DELETE FROM `waypoint_data` WHERE `id`=99214690;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921369, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921369,9921371);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921369,9921369,0,0,2,0,0),
(9921369,9921371,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921371;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921371;
DELETE FROM `waypoint_data` WHERE `id`=99213710;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921377, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921377,9921456,9921438);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921377,9921377,0,0,2,0,0),
(9921377,9921456,2.0,180,2,0,0),
(9921377,9921438,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921456;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921456;
DELETE FROM `waypoint_data` WHERE `id`=99214560;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921438;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921438;
DELETE FROM `waypoint_data` WHERE `id`=99214380;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921378, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921378,9921436,9921380);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921378,9921378,0,0,2,0,0),
(9921378,9921436,2.0,180,2,0,0),
(9921378,9921380,5.2,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921436;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921436;
DELETE FROM `waypoint_data` WHERE `id`=99214360;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921380;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921380;
DELETE FROM `waypoint_data` WHERE `id`=99213800;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921379, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921379,9921381);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921379,9921379,0,0,2,0,0),
(9921379,9921381,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921381;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921381;
DELETE FROM `waypoint_data` WHERE `id`=99213810;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921382, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921382,9921452,9921451);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921382,9921382,0,0,2,0,0),
(9921382,9921452,2.0,152,2,0,0),
(9921382,9921451,2.0,166,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921452;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921452;
DELETE FROM `waypoint_data` WHERE `id`=99214520;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921451;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921451;
DELETE FROM `waypoint_data` WHERE `id`=99214510;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921388, The Lost Isles: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921388,9921448,9921445,9921473,9921430);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921388,9921388,0,0,2,0,0),
(9921388,9921448,5.6,358,2,0,0),
(9921388,9921445,4.4,358,2,0,0),
(9921388,9921473,3.9,178,2,0,0),
(9921388,9921430,4.9,178,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921448;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921448;
DELETE FROM `waypoint_data` WHERE `id`=99214480;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921445;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921445;
DELETE FROM `waypoint_data` WHERE `id`=99214450;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921473;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921473;
DELETE FROM `waypoint_data` WHERE `id`=99214730;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921430;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921430;
DELETE FROM `waypoint_data` WHERE `id`=99214300;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921389, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921389,9921449);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921389,9921389,0,0,2,0,0),
(9921389,9921449,5.7,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921449;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921449;
DELETE FROM `waypoint_data` WHERE `id`=99214490;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921390, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921390,9921463,9921450);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921390,9921390,0,0,2,0,0),
(9921390,9921463,2.0,0,2,0,0),
(9921390,9921450,2.3,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921463;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921463;
DELETE FROM `waypoint_data` WHERE `id`=99214630;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921450;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921450;
DELETE FROM `waypoint_data` WHERE `id`=99214500;

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921403, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921403,9921408);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921403,9921403,0,0,2,0,0),
(9921403,9921408,2.0,122,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921408;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921408;
DELETE FROM `waypoint_data` WHERE `id`=99214080;

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921405, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921405,9921406);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921405,9921405,0,0,2,0,0),
(9921405,9921406,4.7,351,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921406;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921406;
DELETE FROM `waypoint_data` WHERE `id`=99214060;

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921421, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921421,9921504);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921421,9921421,0,0,2,0,0),
(9921421,9921504,2.4,352,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921504;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921504;
DELETE FROM `waypoint_data` WHERE `id`=99215040;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921422, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921422,9921501);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921422,9921422,0,0,2,0,0),
(9921422,9921501,2.7,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921501;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921501;
DELETE FROM `waypoint_data` WHERE `id`=99215010;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921429, The Lost Isles: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921429,9921457,9921431,9921447,9921444);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921429,9921429,0,0,2,0,0),
(9921429,9921457,2.0,1,2,0,0),
(9921429,9921431,5.4,0,2,0,0),
(9921429,9921447,2.0,180,2,0,0),
(9921429,9921444,2.0,181,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921457;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921457;
DELETE FROM `waypoint_data` WHERE `id`=99214570;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921431;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921431;
DELETE FROM `waypoint_data` WHERE `id`=99214310;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921447;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921447;
DELETE FROM `waypoint_data` WHERE `id`=99214470;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921444;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921444;
DELETE FROM `waypoint_data` WHERE `id`=99214440;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921433, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921433,9921461,9921458);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921433,9921433,0,0,2,0,0),
(9921433,9921461,5.4,180,2,0,0),
(9921433,9921458,3.9,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921461;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921461;
DELETE FROM `waypoint_data` WHERE `id`=99214610;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921458;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921458;
DELETE FROM `waypoint_data` WHERE `id`=99214580;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921440, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921440,9921468);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921440,9921440,0,0,2,0,0),
(9921440,9921468,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921468;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921468;
DELETE FROM `waypoint_data` WHERE `id`=99214680;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921441, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921441,9921453);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921441,9921441,0,0,2,0,0),
(9921441,9921453,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921453;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921453;
DELETE FROM `waypoint_data` WHERE `id`=99214530;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921442, The Lost Isles: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921442,9921486,9921478);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921442,9921442,0,0,2,0,0),
(9921442,9921486,2.2,360,2,0,0),
(9921442,9921478,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921486;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921486;
DELETE FROM `waypoint_data` WHERE `id`=99214860;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921478;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921478;
DELETE FROM `waypoint_data` WHERE `id`=99214780;

-- generated (replace if real data turns up): Goblin Zombie (38816) guid 9921459, The Lost Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9921459,9921462);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9921459,9921459,0,0,2,0,0),
(9921459,9921462,2.0,359,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9921462;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921462;
DELETE FROM `waypoint_data` WHERE `id`=99214620;
