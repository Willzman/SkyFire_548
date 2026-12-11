-- Creature movement fixes: instances and other maps
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Snake (2914) guid 38347, The Black Morass: no walkable route left in its path: wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=38347;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=38347;
DELETE FROM `waypoint_data` WHERE `id`=383470;

-- generated (replace if real data turns up): Snake (2914) guid 39540, The Black Morass: no walkable route left in its path: wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=39540;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=39540;
DELETE FROM `waypoint_data` WHERE `id`=395400;

-- generated (replace if real data turns up): Tortured Slave (10117) guid 47299, Blackrock Depths: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=472990;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(472990,1,443.999,-102.510,-53.650,0.0000,5000,0,0,100,0),
(472990,2,444.033,-101.511,-53.650,0.0000,0,0,0,100,0),
(472990,3,443.053,-101.634,-53.642,0.0000,0,0,0,100,0),
(472990,4,444.000,-98.670,-53.690,0.0000,5000,0,0,100,0),
(472990,5,441.745,-99.461,-53.603,0.0000,0,0,0,100,0),
(472990,6,444.033,-101.511,-53.650,0.0000,0,0,0,100,0),
(472990,7,444.033,-101.511,-53.650,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wildspawn Shadowstalker (11456) guid 56967, Dire Maul: pauses 8 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=569670;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(569670,1,45.431,-675.938,-25.161,5.0023,5000,0,0,100,0),
(569670,2,36.594,-646.321,-25.151,0.0000,0,0,0,100,0),
(569670,3,47.462,-626.025,-25.090,0.0000,0,0,0,100,0),
(569670,4,58.329,-605.731,-25.070,0.0000,0,0,0,100,0),
(569670,5,52.324,-584.952,-23.367,0.0000,0,0,0,100,0),
(569670,6,52.141,-565.774,-19.415,0.0000,0,0,0,100,0),
(569670,7,56.579,-558.306,-19.231,0.0000,0,0,0,100,0),
(569670,8,76.871,-545.987,-15.246,0.0000,0,0,0,100,0),
(569670,9,97.979,-544.021,-11.078,0.0929,8000,0,0,100,0),
(569670,10,76.871,-545.987,-15.246,0.0000,0,0,0,100,0),
(569670,11,56.579,-558.306,-19.231,0.0000,0,0,0,100,0),
(569670,12,52.141,-565.774,-19.415,0.0000,0,0,0,100,0),
(569670,13,52.324,-584.952,-23.367,0.0000,0,0,0,100,0),
(569670,14,58.329,-605.731,-25.070,0.0000,0,0,0,100,0),
(569670,15,47.460,-626.025,-25.050,0.0000,0,0,0,100,0),
(569670,16,36.594,-646.321,-25.151,0.0000,0,0,0,100,0),
(569670,17,45.431,-675.938,-25.161,0.0000,0,0,0,100,0),
(569670,18,62.530,-681.040,-24.980,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Warpwood Treant (11462) guid 72709, Dire Maul: pauses 8 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=727091;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(727091,1,18.627,-202.656,-4.113,4.1718,4000,0,0,100,0),
(727091,2,19.142,-201.798,-4.113,0.0000,0,0,0,100,0),
(727091,3,19.380,-199.334,-4.134,1.4745,8000,0,0,100,0),
(727091,4,19.380,-199.334,-4.134,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Meshlok the Harvester (12237) guid 9564761, Maraudon: pauses 5 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95647610;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95647610,1,626.822,-96.478,-57.488,3.2913,7000,0,0,100,0),
(95647610,2,627.810,-96.329,-57.488,0.1497,5000,0,0,100,0),
(95647610,3,628.392,-96.241,-57.472,0.0000,0,0,0,100,0),
(95647610,4,629.855,-96.021,-57.500,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Hydrospawn (13280) guid 84382, Dire Maul: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=84382;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=84382;
DELETE FROM `waypoint_data` WHERE `id`=843820;

-- generated (replace if real data turns up): Vekniss Soldier (15229) guid 87902, Ahn'Qiraj Temple: pauses 5 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=879020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(879020,1,-7902.710,1410.920,-66.087,1.0291,6000,1,0,100,0),
(879020,2,-7915.155,1390.240,-71.814,0.0000,0,1,0,100,0),
(879020,3,-7927.600,1369.560,-77.540,0.0000,0,1,0,100,0),
(879020,4,-7927.600,1369.560,-78.295,0.0000,0,1,0,100,0),
(879020,5,-7933.290,1346.485,-85.043,0.0000,0,1,0,100,0),
(879020,6,-7938.980,1323.410,-91.790,4.4706,5000,1,0,100,0),
(879020,7,-7938.980,1323.410,-92.478,0.0000,0,1,0,100,0),
(879020,8,-7933.290,1346.485,-85.009,0.0000,0,1,0,100,0),
(879020,9,-7927.600,1369.560,-77.540,0.0000,0,1,0,100,0),
(879020,10,-7927.600,1369.560,-78.295,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Vekniss Hive Crawler (15240) guid 87942, Ahn'Qiraj Temple: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=879420;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(879420,1,-8290.740,1337.270,-79.846,3.1821,3000,0,0,100,0),
(879420,2,-8269.420,1338.135,-82.458,0.0000,0,0,0,100,0),
(879420,3,-8248.100,1339.000,-85.394,0.0000,0,0,0,100,0),
(879420,4,-8243.515,1315.995,-86.452,0.0000,0,0,0,100,0),
(879420,5,-8238.930,1292.990,-87.834,0.0000,0,0,0,100,0),
(879420,6,-8220.655,1278.580,-89.902,0.0000,0,0,0,100,0),
(879420,7,-8202.380,1264.170,-92.272,0.0000,0,0,0,100,0),
(879420,8,-8192.830,1226.340,-92.154,4.9597,6000,0,0,100,0),
(879420,9,-8169.130,1230.140,-92.540,0.0000,0,0,0,100,0),
(879420,10,-8192.830,1226.340,-92.154,0.0000,0,0,0,100,0),
(879420,11,-8202.380,1264.170,-92.272,0.0000,0,0,0,100,0),
(879420,12,-8220.655,1278.580,-89.891,0.0000,0,0,0,100,0),
(879420,13,-8238.930,1292.990,-87.834,0.0000,0,0,0,100,0),
(879420,14,-8243.515,1315.995,-86.452,0.0000,0,0,0,100,0),
(879420,15,-8248.100,1339.000,-85.394,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Chess Square, WHITE (DND) (17208) guid 135453, Karazhan: pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=1354530;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1354530,1,-6241.200,319.528,382.653,0.2317,7000,0,0,100,0),
(1354530,2,-6246.180,318.353,382.690,0.0000,0,0,0,100,0),
(1354530,3,-6251.710,315.695,382.881,0.0000,0,0,0,100,0),
(1354530,4,-6255.190,309.290,383.183,0.0000,0,0,0,100,0),
(1354530,5,-6254.670,300.899,383.391,0.0000,0,0,0,100,0),
(1354530,6,-6253.770,286.724,383.996,0.0000,0,0,0,100,0),
(1354530,7,-6253.500,270.312,385.543,0.0000,0,0,0,100,0),
(1354530,8,-6256.840,254.312,388.483,0.0000,0,0,0,100,0),
(1354530,9,-6259.180,243.088,391.955,0.0000,0,0,0,100,0),
(1354530,10,-6262.230,228.553,397.598,0.0000,0,0,0,100,0),
(1354530,11,-6263.690,215.862,402.980,0.0000,0,0,0,100,0),
(1354530,12,-6265.390,203.745,408.138,0.0000,0,0,0,100,0),
(1354530,13,-6264.870,191.812,412.460,0.0000,0,0,0,100,0),
(1354530,14,-6256.470,180.566,416.544,0.0000,0,0,0,100,0),
(1354530,15,-6249.500,172.046,421.169,0.0000,0,0,0,100,0),
(1354530,16,-6241.760,162.946,424.855,5.4172,4000,0,0,100,0),
(1354530,17,-6249.500,172.046,421.169,0.0000,0,0,0,100,0),
(1354530,18,-6256.470,180.566,416.544,0.0000,0,0,0,100,0),
(1354530,19,-6264.870,191.812,412.460,0.0000,0,0,0,100,0),
(1354530,20,-6265.390,203.745,408.138,0.0000,0,0,0,100,0),
(1354530,21,-6263.690,215.862,402.980,0.0000,0,0,0,100,0),
(1354530,22,-6262.230,228.553,397.598,0.0000,0,0,0,100,0),
(1354530,23,-6259.180,243.088,391.955,0.0000,0,0,0,100,0),
(1354530,24,-6256.840,254.312,388.483,0.0000,0,0,0,100,0),
(1354530,25,-6253.500,270.312,385.543,0.0000,0,0,0,100,0),
(1354530,26,-6253.770,286.724,383.996,0.0000,0,0,0,100,0),
(1354530,27,-6254.670,300.899,383.391,0.0000,0,0,0,100,0),
(1354530,28,-6255.190,309.290,383.183,0.0000,0,0,0,100,0),
(1354530,29,-6251.710,315.695,382.881,0.0000,0,0,0,100,0),
(1354530,30,-6246.180,318.353,382.690,0.0000,0,0,0,100,0),
(1354530,31,-6241.200,319.528,382.653,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bog Giant (17723) guid 8319280, The Underbog: pauses 6 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83192800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83192800,1,87.738,-291.776,32.106,6.1208,8000,0,0,100,0),
(83192800,2,69.668,-288.816,32.210,0.0000,0,0,0,100,0),
(83192800,3,43.315,-293.660,32.704,0.0000,0,0,0,100,0),
(83192800,4,13.961,-314.496,31.627,3.7589,6000,0,0,100,0),
(83192800,5,43.315,-293.660,32.704,0.0000,0,0,0,100,0),
(83192800,6,69.668,-288.816,32.210,0.0000,0,0,0,100,0),
(83192800,7,87.738,-291.776,32.106,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bog Giant (17723) guid 8319278, The Underbog: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83192780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83192780,1,-40.485,-224.021,-4.535,0.0895,3000,0,0,100,0),
(83192780,2,-60.816,-225.846,-4.535,0.0000,0,0,0,100,0),
(83192780,3,-74.794,-226.624,-4.537,0.0000,0,0,0,100,0),
(83192780,4,-95.761,-227.792,-4.401,0.0000,0,0,0,100,0),
(83192780,5,-115.236,-224.761,-4.268,0.0000,0,0,0,100,0),
(83192780,6,-134.725,-227.578,-4.045,3.2851,6000,0,0,100,0),
(83192780,7,-115.236,-224.761,-4.268,0.0000,0,0,0,100,0),
(83192780,8,-95.761,-227.792,-4.401,0.0000,0,0,0,100,0),
(83192780,9,-74.794,-226.624,-4.537,0.0000,0,0,0,100,0),
(83192780,10,-60.816,-225.846,-4.535,0.0000,0,0,0,100,0),
(83192780,11,-40.485,-224.021,-4.535,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bog Giant (17723) guid 8319277, The Underbog: pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83192770;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83192770,1,-38.077,-263.434,-4.535,0.9319,3000,0,0,100,0),
(83192770,2,-49.053,-278.210,-4.535,0.0000,0,0,0,100,0),
(83192770,3,-59.194,-289.677,-4.534,0.0000,0,0,0,100,0),
(83192770,4,-78.344,-296.625,-4.535,0.0000,0,0,0,100,0),
(83192770,5,-97.440,-303.149,-4.545,0.0000,0,0,0,100,0),
(83192770,6,-119.157,-305.540,-4.629,3.2512,8000,0,0,100,0),
(83192770,7,-97.440,-303.149,-4.545,0.0000,0,0,0,100,0),
(83192770,8,-78.344,-296.625,-4.535,0.0000,0,0,0,100,0),
(83192770,9,-59.194,-289.677,-4.534,0.0000,0,0,0,100,0),
(83192770,10,-49.053,-278.210,-4.535,0.0000,0,0,0,100,0),
(83192770,11,-38.077,-263.434,-4.535,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Underbat (17724) guid 8319287, The Underbog: pauses 7 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83192870;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83192870,1,-17.999,-117.812,-4.534,1.7593,7000,1,0,100,0),
(83192870,2,-11.850,-150.052,-4.534,0.0000,0,1,0,100,0),
(83192870,3,2.884,-185.097,-4.534,0.0000,0,1,0,100,0),
(83192870,4,17.484,-192.446,-4.427,0.0000,0,1,0,100,0),
(83192870,5,35.610,-185.994,-4.076,0.0000,0,1,0,100,0),
(83192870,6,53.336,-171.197,-3.304,0.6956,7000,1,0,100,0),
(83192870,7,35.610,-185.994,-4.076,0.0000,0,1,0,100,0),
(83192870,8,17.484,-192.446,-4.427,0.0000,0,1,0,100,0),
(83192870,9,2.884,-185.097,-4.534,0.0000,0,1,0,100,0),
(83192870,10,-11.850,-150.052,-4.534,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Wrathfin Myrmidon (17726) guid 8319299, The Underbog: pauses 7 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83192990;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83192990,1,161.062,-432.518,48.088,4.4156,4000,0,0,100,0),
(83192990,2,165.591,-417.708,48.107,0.0000,0,0,0,100,0),
(83192990,3,188.941,-391.517,48.133,0.0000,0,0,0,100,0),
(83192990,4,202.642,-380.789,48.123,0.6643,7000,0,0,100,0),
(83192990,5,188.941,-391.517,48.133,0.0000,0,0,0,100,0),
(83192990,6,165.591,-417.708,48.107,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wrathfin Myrmidon (17726) guid 8319297, The Underbog: pauses 7 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83192970;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83192970,1,141.579,-416.629,48.601,5.8337,3000,0,0,100,0),
(83192970,2,115.961,-404.269,42.522,0.0000,0,0,0,100,0),
(83192970,3,99.415,-396.649,36.557,0.0000,0,0,0,100,0),
(83192970,4,90.521,-391.767,34.238,2.6396,7000,0,0,100,0),
(83192970,5,99.415,-396.649,36.557,0.0000,0,0,0,100,0),
(83192970,6,115.961,-404.269,42.522,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Sethekk Initiate (18318) guid 34050, Sethekk Halls: pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=340500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(340500,1,-258.261,182.913,0.039,0.4403,3000,0,0,100,0),
(340500,2,-264.946,179.763,0.034,3.5819,8000,0,0,100,0),
(340500,3,-258.261,182.913,0.039,0.0000,0,0,0,100,0),
(340500,4,-255.954,188.715,0.043,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Sethekk Initiate (18318) guid 83252, Sethekk Halls: pauses 5 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=832520;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(832520,1,-239.230,168.256,-0.088,5.9507,4000,0,0,100,0),
(832520,2,-245.334,170.364,0.045,2.8091,5000,0,0,100,0),
(832520,3,-239.230,168.256,-0.088,0.0000,0,0,0,100,0),
(832520,4,-238.540,160.601,-0.124,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Time-Lost Shadowmage (18320) guid 83283, Sethekk Halls: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=832830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(832830,1,-274.504,175.462,0.034,0.0000,0,0,0,100,0),
(832830,2,-274.015,152.113,13.539,0.0000,0,0,0,100,0),
(832830,3,-267.453,141.993,13.568,0.0000,0,0,0,100,0),
(832830,4,-241.714,141.775,26.767,0.0000,0,0,0,100,0),
(832830,5,-213.604,141.451,26.765,0.0000,0,0,0,100,0),
(832830,6,-220.530,156.270,26.300,0.0000,0,0,0,100,0),
(832830,7,-220.530,157.600,26.570,0.0000,0,0,0,100,0),
(832830,8,-219.470,159.730,27.100,0.0000,0,0,0,100,0),
(832830,9,-218.930,161.600,27.100,0.0000,0,0,0,100,0),
(832830,10,-216.610,184.495,26.995,0.0000,0,0,0,100,0),
(832830,11,-214.289,207.392,26.723,0.0000,0,0,0,100,0),
(832830,12,-238.775,207.254,27.098,0.0000,0,0,0,100,0),
(832830,13,-213.134,203.780,26.723,0.0000,0,0,0,100,0),
(832830,14,-212.617,178.155,26.782,0.0000,0,0,0,100,0),
(832830,15,-212.096,152.532,26.870,0.0000,0,0,0,100,0),
(832830,16,-218.404,143.278,26.777,0.0000,0,0,0,100,0),
(832830,17,-239.375,142.238,26.770,0.0000,0,0,0,100,0),
(832830,18,-257.826,142.459,14.867,0.0000,0,0,0,100,0),
(832830,19,-271.415,149.920,13.567,0.0000,0,0,0,100,0),
(832830,20,-271.829,168.476,1.488,0.0000,0,0,0,100,0),
(832830,21,-255.999,177.356,0.039,0.0000,0,0,0,100,0),
(832830,22,-240.256,174.089,0.114,0.0000,0,0,0,100,0),
(832830,23,-219.542,171.441,0.033,0.0000,0,0,0,100,0),
(832830,24,-247.021,173.451,0.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Sethekk Talon Lord (18321) guid 9565253, Sethekk Halls: pauses 5 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95652530;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95652530,1,-178.946,289.973,26.471,2.9051,3000,0,0,100,0),
(95652530,2,-167.463,287.205,26.719,6.0466,5000,0,0,100,0),
(95652530,3,-178.946,289.973,26.471,0.0000,0,0,0,100,0),
(95652530,4,-186.669,286.672,26.504,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Tempest-Forge Peacekeeper (18405) guid 83153, The Botanica: pauses 8 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=831530;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(831530,1,-1.238,53.230,-5.651,4.7080,5000,0,0,100,0),
(831530,2,-1.149,73.485,-5.615,0.0000,0,0,0,100,0),
(831530,3,-1.057,93.744,-5.652,0.0000,0,0,0,100,0),
(831530,4,-0.781,113.317,-5.583,1.5567,8000,0,0,100,0),
(831530,5,-1.384,95.682,-5.650,0.0000,0,0,0,100,0),
(831530,6,-1.397,75.366,-5.615,0.0000,0,0,0,100,0),
(831530,7,-1.410,55.045,-5.652,0.0000,0,0,0,100,0),
(831530,8,-1.026,43.838,-5.607,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Auchenai Soulpriest (18493) guid 83385, Auchenai Crypts: pauses 4 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=833850;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(833850,1,162.000,-165.000,26.018,0.0000,5000,0,0,100,0),
(833850,2,144.000,-165.000,12.557,0.0000,0,0,0,100,0),
(833850,3,124.000,-165.000,14.059,0.0000,0,0,0,100,0),
(833850,4,104.000,-165.000,15.560,0.0000,0,0,0,100,0),
(833850,5,104.000,-165.000,14.881,0.0000,4000,0,0,100,0),
(833850,6,124.000,-165.000,14.526,0.0000,0,0,0,100,0),
(833850,7,144.000,-165.000,14.170,0.0000,0,0,0,100,0),
(833850,8,144.000,-165.000,12.556,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Auchenai Vindicator (18495) guid 83378, Auchenai Crypts: pauses 5 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=833780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(833780,1,162.000,-161.000,26.018,0.0000,4000,0,0,100,0),
(833780,2,144.000,-161.000,12.557,0.0000,0,0,0,100,0),
(833780,3,124.000,-161.000,13.983,0.0000,0,0,0,100,0),
(833780,4,104.000,-161.000,15.410,0.0000,0,0,0,100,0),
(833780,5,104.000,-161.000,14.881,0.0000,5000,0,0,100,0),
(833780,6,124.000,-161.000,14.316,0.0000,0,0,0,100,0),
(833780,7,144.000,-161.000,13.750,0.0000,0,0,0,100,0),
(833780,8,144.000,-161.000,12.556,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Auchenai Monk (18497) guid 83392, Auchenai Crypts: pauses 8 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=833920;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(833920,1,162.000,-163.000,26.018,0.0000,6000,0,0,100,0),
(833920,2,144.000,-163.000,12.557,0.0000,0,0,0,100,0),
(833920,3,124.000,-163.000,13.979,0.0000,0,0,0,100,0),
(833920,4,104.000,-163.000,15.400,0.0000,0,0,0,100,0),
(833920,5,104.000,-163.000,14.881,0.0000,8000,0,0,100,0),
(833920,6,124.000,-163.000,14.421,0.0000,0,0,0,100,0),
(833920,7,144.000,-163.000,13.960,0.0000,0,0,0,100,0),
(833920,8,144.000,-163.000,12.556,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Auchenai Necromancer (18702) guid 83415, Auchenai Crypts: pauses 4 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=834150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(834150,1,-51.832,-361.962,26.611,1.2951,4000,0,0,100,0),
(834150,2,-54.044,-369.780,26.585,0.0000,0,0,0,100,0),
(834150,3,-53.099,-376.525,26.585,0.0000,0,0,0,100,0),
(834150,4,-48.329,-381.730,26.584,5.4542,4000,0,0,100,0),
(834150,5,-53.099,-376.525,26.585,0.0000,0,0,0,100,0),
(834150,6,-54.044,-369.780,26.585,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lykul Stinger (19632) guid 8319457, The Underbog: pauses 5 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83194570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83194570,1,266.329,-220.278,28.778,1.7294,7000,0,0,100,0),
(83194570,2,269.632,-240.932,27.488,0.0000,0,0,0,100,0),
(83194570,3,265.969,-271.004,24.540,0.0000,0,0,0,100,0),
(83194570,4,276.841,-289.825,21.845,0.0000,0,0,0,100,0),
(83194570,5,303.279,-310.310,18.873,5.6240,5000,0,0,100,0),
(83194570,6,276.841,-289.825,21.845,0.0000,0,0,0,100,0),
(83194570,7,265.969,-271.004,24.540,0.0000,0,0,0,100,0),
(83194570,8,269.632,-240.932,27.488,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Crimson Hand Inquisitor (20050) guid 8319737, Tempest Keep: pauses 6 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83197370;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83197370,1,569.405,-134.022,33.929,3.5145,6000,0,0,100,0),
(83197370,2,588.572,-126.524,36.050,0.0000,0,0,0,100,0),
(83197370,3,597.083,-122.835,38.357,0.0000,0,0,0,100,0),
(83197370,4,614.511,-114.189,44.410,0.0000,0,0,0,100,0),
(83197370,5,629.024,-104.859,46.769,0.0000,0,0,0,100,0),
(83197370,6,644.308,-89.037,46.819,0.0000,0,0,0,100,0),
(83197370,7,658.166,-70.976,46.769,0.9163,6000,0,0,100,0),
(83197370,8,644.308,-89.037,46.819,0.0000,0,0,0,100,0),
(83197370,9,629.024,-104.859,46.769,0.0000,0,0,0,100,0),
(83197370,10,614.511,-114.189,44.410,0.0000,0,0,0,100,0),
(83197370,11,597.083,-122.835,38.357,0.0000,0,0,0,100,0),
(83197370,12,588.572,-126.524,36.050,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Darkwater Crocolisk (20075) guid 37647, The Black Morass: no walkable route left in its path: wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=37647;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=37647;
DELETE FROM `waypoint_data` WHERE `id`=376470;

-- generated (replace if real data turns up): Darkwater Crocolisk (20075) guid 37693, The Black Morass: no walkable route left in its path: wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=37693;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=37693;
DELETE FROM `waypoint_data` WHERE `id`=376930;

-- generated (replace if real data turns up): Darkwater Crocolisk (20075) guid 37696, The Black Morass: no walkable route left in its path: wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=37696;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=37696;
DELETE FROM `waypoint_data` WHERE `id`=376960;

-- generated (replace if real data turns up): Darkwater Crocolisk (20075) guid 37697, The Black Morass: no walkable route left in its path: wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=37697;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=37697;
DELETE FROM `waypoint_data` WHERE `id`=376970;

-- generated (replace if real data turns up): Avian Warhawk (21904) guid 83266, Sethekk Halls: pauses 7 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=832660;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(832660,1,-116.988,275.103,27.158,2.5838,7000,0,0,100,0),
(832660,2,-110.642,271.144,26.157,5.7254,7000,0,0,100,0),
(832660,3,-116.988,275.103,27.158,0.0000,0,0,0,100,0),
(832660,4,-123.931,274.129,27.444,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Avian Warhawk (21904) guid 9565257, Sethekk Halls: pauses 8 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95652570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95652570,1,-87.080,275.749,26.679,1.3814,4000,0,0,100,0),
(95652570,2,-88.232,269.741,26.808,4.5229,8000,0,0,100,0),
(95652570,3,-87.080,275.749,26.679,0.0000,0,0,0,100,0),
(95652570,4,-82.037,277.924,26.708,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Avian Warhawk (21904) guid 9692998, Sethekk Halls: pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96929980;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96929980,1,-70.358,312.249,26.577,2.4548,8000,0,0,100,0),
(96929980,2,-66.265,308.893,26.428,0.0000,0,0,0,100,0),
(96929980,3,-62.639,301.127,26.220,5.1492,8000,0,0,100,0),
(96929980,4,-66.254,308.869,26.426,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Sunblade Vindicator (25369) guid 48396, Sunwell Plateau: pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=483960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(483960,1,1752.850,836.401,33.928,6.2739,7000,0,0,100,0),
(483960,2,1733.850,836.577,33.928,0.0000,0,0,0,100,0),
(483960,3,1714.560,836.651,35.555,0.0000,0,0,0,100,0),
(483960,4,1694.060,837.085,35.562,0.0000,0,0,0,100,0),
(483960,5,1658.320,838.133,33.928,0.0000,0,0,0,100,0),
(483960,6,1637.460,838.439,35.334,0.0000,0,0,0,100,0),
(483960,7,1624.530,840.198,36.071,0.0000,0,0,0,100,0),
(483960,8,1617.170,849.776,36.071,0.0000,0,0,0,100,0),
(483960,9,1610.100,858.779,36.071,0.0000,0,0,0,100,0),
(483960,10,1607.280,866.518,36.340,0.0000,0,0,0,100,0),
(483960,11,1606.870,884.179,35.575,0.0000,0,0,0,100,0),
(483960,12,1606.950,907.582,35.574,0.0000,0,0,0,100,0),
(483960,13,1607.660,933.418,35.573,0.0000,0,0,0,100,0),
(483960,14,1608.350,957.584,35.571,0.0000,0,0,0,100,0),
(483960,15,1608.940,987.124,35.579,1.5508,4000,0,0,100,0),
(483960,16,1608.350,957.584,35.571,0.0000,0,0,0,100,0),
(483960,17,1607.660,933.418,35.573,0.0000,0,0,0,100,0),
(483960,18,1606.950,907.582,35.574,0.0000,0,0,0,100,0),
(483960,19,1606.870,884.179,35.575,0.0000,0,0,0,100,0),
(483960,20,1607.280,866.518,36.340,0.0000,0,0,0,100,0),
(483960,21,1610.100,858.779,36.071,0.0000,0,0,0,100,0),
(483960,22,1617.170,849.776,36.071,0.0000,0,0,0,100,0),
(483960,23,1624.490,840.204,36.071,0.0000,0,0,0,100,0),
(483960,24,1637.410,838.440,35.476,0.0000,0,0,0,100,0),
(483960,25,1658.320,838.133,33.928,0.0000,0,0,0,100,0),
(483960,26,1694.060,837.085,35.562,0.0000,0,0,0,100,0),
(483960,27,1714.560,836.651,35.555,0.0000,0,0,0,100,0),
(483960,28,1733.850,836.577,33.928,0.0000,0,0,0,100,0),
(483960,29,1752.850,836.401,33.928,0.0000,0,0,0,100,0),
(483960,30,1768.210,836.360,35.152,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Shadowsword Commander (25837) guid 8319801, Sunwell Plateau: pauses 3 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=83198010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(83198010,1,1764.020,578.597,85.121,0.9593,7000,0,0,100,0),
(83198010,2,1758.390,570.567,85.129,0.0000,0,0,0,100,0),
(83198010,3,1752.360,564.839,85.134,3.9013,3000,0,0,100,0),
(83198010,4,1758.390,570.567,85.129,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Forgotten One (30414) guid 132300, Ahn'kahet: The Old Kingdom: pauses 5 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=1323000;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1323000,1,537.399,-526.580,26.356,4.0164,5000,0,0,100,0),
(1323000,2,550.830,-510.505,26.408,0.0000,0,0,0,100,0),
(1323000,3,564.256,-494.425,26.356,0.0000,0,0,0,100,0),
(1323000,4,546.668,-477.097,26.518,2.3637,5000,0,0,100,0),
(1323000,5,529.080,-459.774,26.356,0.0000,0,0,0,100,0),
(1323000,6,546.630,-477.072,26.408,0.0000,0,0,0,100,0),
(1323000,7,564.185,-494.365,26.356,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Tempest Warder (34015) guid 202595, Vault of Archavon: pauses 3 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=2025950;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2025950,1,-218.852,-200.847,97.593,4.7120,5000,0,0,100,0),
(2025950,2,-218.846,-185.633,97.593,0.0000,0,0,0,100,0),
(2025950,3,-218.796,-176.483,97.593,0.0000,0,0,0,100,0),
(2025950,4,-218.867,-166.531,97.593,0.0000,0,0,0,100,0),
(2025950,5,-218.839,-153.721,101.951,1.5686,3000,0,0,100,0),
(2025950,6,-218.867,-166.531,97.593,0.0000,0,0,0,100,0),
(2025950,7,-218.796,-176.483,97.593,0.0000,0,0,0,100,0),
(2025950,8,-218.846,-185.633,97.593,0.0000,0,0,0,100,0),
(2025950,9,-218.852,-200.847,97.593,0.0000,0,0,0,100,0),
(2025950,10,-218.905,-211.151,97.593,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Trogg Brute (40251) guid 9684010, Halls of Origination: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96840100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96840100,1,-321.201,301.885,87.416,0.0000,6000,0,0,100,0),
(96840100,2,-321.129,300.888,87.416,0.0000,0,0,0,100,0),
(96840100,3,-320.853,296.932,88.574,0.0000,6000,0,0,100,0),
(96840100,4,-320.853,296.932,88.574,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674058, Blackwing Descent: pauses 5 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740580,1,-168.220,-139.500,67.630,0.0898,6000,0,0,100,0),
(96740580,2,-169.220,-139.590,67.700,3.2314,5000,0,0,100,0),
(96740580,3,-169.221,-139.591,66.877,0.0000,0,0,0,100,0),
(96740580,4,-169.221,-139.591,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674057, Blackwing Descent: pauses 6 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740570,1,-168.220,-139.500,67.630,0.0898,5000,0,0,100,0),
(96740570,2,-169.220,-139.590,67.700,3.2314,6000,0,0,100,0),
(96740570,3,-169.221,-139.591,66.877,0.0000,0,0,0,100,0),
(96740570,4,-169.221,-139.591,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674056, Blackwing Descent: pauses 5 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740560,1,-166.740,-139.360,67.580,0.0997,4000,0,0,100,0),
(96740560,2,-167.740,-139.460,67.610,3.2413,5000,0,0,100,0),
(96740560,3,-167.736,-139.455,66.877,0.0000,0,0,0,100,0),
(96740560,4,-167.736,-139.455,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674055, Blackwing Descent: pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740550;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740550,1,-167.880,-139.470,67.620,0.0898,8000,0,0,100,0),
(96740550,2,-168.880,-139.560,67.680,3.2314,4000,0,0,100,0),
(96740550,3,-168.876,-139.559,66.877,0.0000,0,0,0,100,0),
(96740550,4,-168.876,-139.559,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674054, Blackwing Descent: pauses 8 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740540;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740540,1,-166.190,-139.310,67.560,0.0898,4000,0,0,100,0),
(96740540,2,-167.190,-139.400,67.600,3.2314,8000,0,0,100,0),
(96740540,3,-167.186,-139.404,66.877,0.0000,0,0,0,100,0),
(96740540,4,-167.186,-139.404,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674053, Blackwing Descent: pauses 4 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740530;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740530,1,-167.340,-139.420,67.600,0.0907,5000,0,0,100,0),
(96740530,2,-168.330,-139.510,67.640,3.2323,4000,0,0,100,0),
(96740530,3,-168.332,-139.510,66.877,0.0000,0,0,0,100,0),
(96740530,4,-168.332,-139.510,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674052, Blackwing Descent: pauses 5 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740520;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740520,1,-168.480,-139.520,67.650,0.0997,3000,0,0,100,0),
(96740520,2,-169.480,-139.620,67.720,3.2413,5000,0,0,100,0),
(96740520,3,-169.478,-139.615,66.877,0.0000,0,0,0,100,0),
(96740520,4,-169.478,-139.615,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674051, Blackwing Descent: pauses 3 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740510,1,-165.640,-139.260,67.540,0.0907,6000,0,0,100,0),
(96740510,2,-166.630,-139.350,67.580,3.2323,3000,0,0,100,0),
(96740510,3,-166.635,-139.353,66.877,0.0000,0,0,0,100,0),
(96740510,4,-166.635,-139.353,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674050, Blackwing Descent: pauses 6 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740500,1,-159.960,-138.740,67.360,0.0907,7000,0,0,100,0),
(96740500,2,-160.950,-138.830,67.390,3.2323,6000,0,0,100,0),
(96740500,3,-160.954,-138.831,66.877,0.0000,0,0,0,100,0),
(96740500,4,-160.954,-138.831,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674049, Blackwing Descent: pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740490;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740490,1,-157.120,-138.480,67.260,0.0898,5000,0,0,100,0),
(96740490,2,-158.120,-138.570,67.290,3.2314,7000,0,0,100,0),
(96740490,3,-158.117,-138.570,66.877,0.0000,0,0,0,100,0),
(96740490,4,-158.117,-138.570,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674048, Blackwing Descent: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96740480;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740480,1,-153.200,-143.130,68.550,0.0000,3000,0,0,100,0),
(96740480,2,-153.330,-143.200,68.550,0.0000,0,0,0,100,0),
(96740480,3,-155.904,-139.893,66.877,0.0000,7000,0,0,100,0),
(96740480,4,-155.904,-139.893,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674047, Blackwing Descent: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96740470;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740470,1,-153.200,-143.130,68.550,0.0000,4000,0,0,100,0),
(96740470,2,-153.330,-143.200,68.550,0.0000,0,0,0,100,0),
(96740470,3,-155.904,-139.893,66.877,0.0000,3000,0,0,100,0),
(96740470,4,-155.904,-139.893,66.877,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674046, Blackwing Descent: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96740460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740460,1,-146.730,-154.120,67.330,0.0000,7000,0,0,100,0),
(96740460,2,-146.800,-153.980,67.330,0.0000,0,0,0,100,0),
(96740460,3,-149.365,-155.378,66.158,0.0000,3000,0,0,100,0),
(96740460,4,-149.365,-155.378,66.158,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674045, Blackwing Descent: pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740450,1,-145.740,-154.090,67.340,0.3324,8000,0,0,100,0),
(96740450,2,-146.580,-154.380,67.340,3.4740,4000,0,0,100,0),
(96740450,3,-147.296,-154.795,67.197,0.0000,0,0,0,100,0),
(96740450,4,-147.296,-154.795,67.197,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674044, Blackwing Descent: pauses 8 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740440;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740440,1,-143.050,-153.140,67.340,0.3376,7000,0,0,100,0),
(96740440,2,-143.990,-153.470,67.340,3.4792,8000,0,0,100,0),
(96740440,3,-143.994,-153.475,66.879,0.0000,0,0,0,100,0),
(96740440,4,-143.994,-153.475,66.879,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674043, Blackwing Descent: pauses 7 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740430,1,-140.370,-152.190,67.240,0.3376,7000,0,0,100,0),
(96740430,2,-141.310,-152.520,67.300,3.4792,7000,0,0,100,0),
(96740430,3,-141.309,-152.524,66.821,0.0000,0,0,0,100,0),
(96740430,4,-141.309,-152.524,66.821,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674042, Blackwing Descent: pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740420;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740420,1,-134.980,-150.280,66.940,0.3437,5000,0,0,100,0),
(96740420,2,-135.930,-150.620,67.000,3.4853,7000,0,0,100,0),
(96740420,3,-135.925,-150.617,66.704,0.0000,0,0,0,100,0),
(96740420,4,-135.925,-150.617,66.704,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674041, Blackwing Descent: pauses 5 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740410;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740410,1,-132.300,-149.330,66.800,0.3376,6000,0,0,100,0),
(96740410,2,-133.240,-149.660,66.850,3.4792,5000,0,0,100,0),
(96740410,3,-133.240,-149.665,66.645,0.0000,0,0,0,100,0),
(96740410,4,-133.240,-149.665,66.645,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674040, Blackwing Descent: pauses 6 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740400;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740400,1,-129.620,-148.380,66.730,0.3471,4000,0,0,100,0),
(96740400,2,-130.560,-148.720,66.750,3.4887,6000,0,0,100,0),
(96740400,3,-130.561,-148.717,66.589,0.0000,0,0,0,100,0),
(96740400,4,-130.561,-148.717,66.589,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674039, Blackwing Descent: pauses 4 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740390;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740390,1,-126.930,-147.430,66.710,0.3343,7000,0,0,100,0),
(96740390,2,-127.880,-147.760,66.710,3.4759,4000,0,0,100,0),
(96740390,3,-127.876,-147.765,66.584,0.0000,0,0,0,100,0),
(96740390,4,-127.876,-147.765,66.584,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674038, Blackwing Descent: pauses 7 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740380;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740380,1,-121.550,-145.520,66.830,0.3471,8000,0,0,100,0),
(96740380,2,-122.490,-145.860,66.810,3.4887,7000,0,0,100,0),
(96740380,3,-122.492,-145.858,66.682,0.0000,0,0,0,100,0),
(96740380,4,-122.492,-145.858,66.682,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674037, Blackwing Descent: pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740370;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740370,1,-118.850,-144.570,66.910,0.3376,3000,0,0,100,0),
(96740370,2,-119.790,-144.900,66.880,3.4792,8000,0,0,100,0),
(96740370,3,-119.794,-144.902,66.682,0.0000,0,0,0,100,0),
(96740370,4,-119.794,-144.902,66.682,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674036, Blackwing Descent: pauses 3 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740360;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740360,1,-116.600,-144.820,67.000,0.4233,5000,0,0,100,0),
(96740360,2,-117.510,-145.230,66.980,3.5649,3000,0,0,100,0),
(96740360,3,-118.243,-145.736,66.678,0.0000,0,0,0,100,0),
(96740360,4,-118.243,-145.736,66.678,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Flame Breath (43037) guid 9674035, Blackwing Descent: pauses 5 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96740350;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96740350,1,-116.600,-144.820,67.000,0.4233,3000,0,0,100,0),
(96740350,2,-117.510,-145.230,66.980,3.5649,5000,0,0,100,0),
(96740350,3,-118.243,-145.736,66.678,0.0000,0,0,0,100,0),
(96740350,4,-118.243,-145.736,66.678,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lava Scarab (47079) guid 9676022, The Bastion of Twilight: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96760220;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96760220,1,-514.260,-703.491,788.151,0.0000,4000,0,0,100,0),
(96760220,2,-514.647,-704.413,788.151,0.0000,7000,0,0,100,0),
(96760220,3,-514.818,-704.820,789.305,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mining Monkey (48442) guid 8203526, The Deadmines: pauses 8 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82035260;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82035260,1,-194.123,-507.480,53.196,3.5197,5000,0,0,100,0),
(82035260,2,-193.194,-507.111,53.196,0.0000,0,0,0,100,0),
(82035260,3,-191.235,-506.772,53.241,0.1714,8000,0,0,100,0),
(82035260,4,-191.235,-506.772,53.241,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Siame-Quashi (52938) guid 9507582, Zul'Aman: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9507582;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9507582;
DELETE FROM `waypoint_data` WHERE `id`=95075820;

-- generated (replace if real data turns up): Siame-Quashi (52938) guid 9507583, Zul'Aman: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9507583;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9507583;
DELETE FROM `waypoint_data` WHERE `id`=95075830;

-- generated (replace if real data turns up): Siame-Quashi (52938) guid 9565288, Zul'Aman: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565288;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565288;
DELETE FROM `waypoint_data` WHERE `id`=95652880;

-- generated (replace if real data turns up): Fire Hawk (53245) guid 8411552, Molten Front: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8411552;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411552;
DELETE FROM `waypoint_data` WHERE `id`=84115520;

-- generated (replace if real data turns up): Fire Hawk (53245) guid 8411553, Molten Front: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8411553;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411553;
DELETE FROM `waypoint_data` WHERE `id`=84115530;

-- generated (replace if real data turns up): Fire Hawk (53245) guid 8411555, Molten Front: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8411555;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411555;
DELETE FROM `waypoint_data` WHERE `id`=84115550;

-- generated (replace if real data turns up): Ashtongue Adder (54275) guid 9785002, Firelands: pauses 5 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97850020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97850020,1,-333.158,-182.387,49.834,5.2418,8000,0,0,100,0),
(97850020,2,-333.663,-181.524,49.834,2.1002,5000,0,0,100,0),
(97850020,3,-333.545,-180.015,49.594,0.0000,0,0,0,100,0),
(97850020,4,-333.545,-180.015,49.594,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Ashtongue Adder (54275) guid 9785000, Firelands: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=97850000;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97850000,1,-329.266,-90.828,44.884,0.0000,4000,0,0,100,0),
(97850000,2,-330.266,-90.844,44.884,0.0000,0,0,0,100,0),
(97850000,3,-332.646,-89.908,44.884,0.0000,4000,0,0,100,0),
(97850000,4,-332.646,-89.908,44.884,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Cinderslither Snake (54276) guid 9683140, Firelands: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96831400;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96831400,1,-385.456,101.590,45.259,0.0000,4000,0,0,100,0),
(96831400,2,-386.428,101.824,45.259,0.0000,0,0,0,100,0),
(96831400,3,-384.073,105.429,45.614,0.0000,5000,0,0,100,0),
(96831400,4,-384.073,105.429,45.614,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Cinderslither Snake (54276) guid 9683142, Firelands: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96831420;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96831420,1,-100.532,216.954,45.906,0.0000,5000,0,0,100,0),
(96831420,2,-101.439,216.533,45.906,0.0000,0,0,0,100,0),
(96831420,3,-98.318,218.089,46.337,0.0000,7000,0,0,100,0),
(96831420,4,-98.318,218.089,46.337,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Cinderslither Snake (54276) guid 9683146, Firelands: pauses 4 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=96831460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96831460,1,-130.104,223.362,44.781,1.2924,5000,0,0,100,0),
(96831460,2,-130.379,222.400,44.781,4.4340,4000,0,0,100,0),
(96831460,3,-129.048,222.774,44.781,0.0000,0,0,0,100,0),
(96831460,4,-129.048,222.774,44.781,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kindleworm (54277) guid 9683154, Firelands: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96831540;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96831540,1,-428.684,-23.718,39.519,0.0000,6000,0,0,100,0),
(96831540,2,-429.324,-24.486,39.519,0.0000,0,0,0,100,0),
(96831540,3,-425.902,-22.416,40.144,0.0000,5000,0,0,100,0),
(96831540,4,-425.902,-22.416,40.144,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kindleworm (54277) guid 9683156, Firelands: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=96831560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96831560,1,-329.610,-72.590,45.759,0.0000,5000,0,0,100,0),
(96831560,2,-330.584,-72.818,45.759,0.0000,0,0,0,100,0),
(96831560,3,-329.607,-73.037,46.384,0.0000,0,0,0,100,0),
(96831560,4,-327.654,-73.475,45.509,0.0000,4000,0,0,100,0),
(96831560,5,-325.671,-73.924,45.067,0.0000,0,0,0,100,0),
(96831560,6,-325.671,-73.924,45.067,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kindleworm (54277) guid 9785001, Firelands: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=97850010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97850010,1,-244.075,43.427,44.884,0.0000,5000,0,0,100,0),
(97850010,2,-243.289,44.045,44.884,0.0000,0,0,0,100,0),
(97850010,3,-246.709,41.627,44.836,0.0000,5000,0,0,100,0),
(97850010,4,-246.709,41.627,44.836,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Sandfury Shadowhunter (7246) guid 9564674, Zul'Farrak: spawn moved 30 yd onto its own path (point 4)
UPDATE `creature` SET `position_x`=1801.800,`position_y`=1096.990,`position_z`=35.474 WHERE `guid`=9564674;

-- generated (replace if real data turns up): Eranikus the Chained (8506) guid 86278, Deeprun Tram: spawn moved 10439 yd onto its own path (point 16)
UPDATE `creature` SET `position_x`=10428.700,`position_y`=879.768,`position_z`=1323.540 WHERE `guid`=86278;

-- generated (replace if real data turns up): Spectral Sentry (16424) guid 135357, Karazhan: spawn moved 35 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=-10884.500,`position_y`=-1998.950,`position_z`=92.173 WHERE `guid`=135357;

-- generated (replace if real data turns up): Chess Square, WHITE (DND) (17208) guid 135445, Karazhan: no usable path: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=135445;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=135445;
DELETE FROM `waypoint_data` WHERE `id`=1354450;

-- generated (replace if real data turns up): Bonechewer Destroyer (17271) guid 202656, Hellfire Ramparts: spawn moved 220 yd onto its own path (point 2)
UPDATE `creature` SET `position_x`=-1288.770,`position_y`=1636.000,`position_z`=91.740 WHERE `guid`=202656;

-- generated (replace if real data turns up): Chess Square, BLACK (DND) (17305) guid 135729, Karazhan: spawn moved 2422 yd onto its own path (point 7)
UPDATE `creature` SET `position_x`=-12341.900,`position_y`=172.012,`position_z`=2.861 WHERE `guid`=135729;

-- generated (replace if real data turns up): Chess Square, OUSIDE WHITE (DND) (17317) guid 135805, Karazhan: spawn moved 4029 yd onto its own path (point 9)
UPDATE `creature` SET `position_x`=-14332.100,`position_y`=456.891,`position_z`=7.846 WHERE `guid`=135805;

-- generated (replace if real data turns up): Sethekk Prophet (18325) guid 83287, Sethekk Halls: spawn moved 139 yd onto its own path (point 3)
UPDATE `creature` SET `position_x`=-195.975,`position_y`=318.315,`position_z`=26.664 WHERE `guid`=83287;

-- generated (replace if real data turns up): Greyheart Nether-Mage (21230) guid 93854, Serpentshrine Cavern: spawn moved 36 yd onto its own path (point 9)
UPDATE `creature` SET `position_x`=344.510,`position_y`=-364.056,`position_z`=21.726 WHERE `guid`=93854;

-- generated (replace if real data turns up): Algalon Stalker (33086) guid 41781, Ulduar: spawn moved 3082 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=3563.500,`position_y`=-2737.700,`position_z`=137.190 WHERE `guid`=41781;

-- generated (replace if real data turns up): Magma Rager (34086) guid 136244, Ulduar: spawn moved 30 yd onto its own path (point 2)
UPDATE `creature` SET `position_x`=628.666,`position_y`=265.356,`position_z`=360.213 WHERE `guid`=136244;

-- generated (replace if real data turns up): Spire Frostwyrm (Ambient) (37528) guid 200887, Icecrown Citadel: spawn moved 31 yd onto its own path (point 44)
UPDATE `creature` SET `position_x`=-409.431,`position_y`=2075.070,`position_z`=416.719 WHERE `guid`=200887;

-- generated (replace if real data turns up): Sandstorm (54945) guid 9250329, End Time: spawn moved 30 yd onto its own path (point 3)
UPDATE `creature` SET `position_x`=4059.320,`position_y`=-404.928,`position_z`=121.399 WHERE `guid`=9250329;

-- generated (replace if real data turns up): Sandstorm (54945) guid 9250328, End Time: spawn moved 37 yd onto its own path (point 2)
UPDATE `creature` SET `position_x`=4059.770,`position_y`=-324.004,`position_z`=120.291 WHERE `guid`=9250328;

-- generated (replace if real data turns up): Darkmoon Parade Creature (55261) guid 9150, Darkmoon Island: spawn moved 126 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=-4374.810,`position_y`=6332.600,`position_z`=11.027 WHERE `guid`=9150;

-- generated (replace if real data turns up): Nerubian Flyer (55573) guid 9565533, Azjol-Nerub: spawn moved 61 yd onto its own path (point 3)
UPDATE `creature` SET `position_x`=555.920,`position_y`=280.635,`position_z`=229.945 WHERE `guid`=9565533;

-- generated (replace if real data turns up): Champion of the Emerald Dream (55914) guid 9680639, Dragon Soul: spawn moved 64 yd onto its own path (point 4)
UPDATE `creature` SET `position_x`=-1889.170,`position_y`=-2510.720,`position_z`=126.489 WHERE `guid`=9680639;

-- generated (replace if real data turns up): Force of Destruction (56143) guid 9250706, Hour of Twilight: spawn moved 54 yd onto its own path (point 5)
UPDATE `creature` SET `position_x`=3765.610,`position_y`=543.250,`position_z`=134.712 WHERE `guid`=9250706;

-- generated (replace if real data turns up): Force of Destruction (56143) guid 9680592, Dragon Soul: spawn moved 47 yd onto its own path (point 4)
UPDATE `creature` SET `position_x`=-1864.220,`position_y`=-2619.060,`position_z`=238.783 WHERE `guid`=9680592;

-- generated (replace if real data turns up): Coilfang Sorceress (17722) guid 1561, The Steamvault: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (1561,1723,9565181);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(1561,1561,0,0,2,0,0),
(1561,1723,3.7,282,2,0,0),
(1561,9565181,2.0,68,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=1723;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1723;
DELETE FROM `waypoint_data` WHERE `id`=17230;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565181;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565181;
DELETE FROM `waypoint_data` WHERE `id`=95651810;

-- generated (replace if real data turns up): Coilfang Warrior (17802) guid 1741, The Steamvault: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (1741,1742);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(1741,1741,0,0,2,0,0),
(1741,1742,2.0,320,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=1742;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1742;
DELETE FROM `waypoint_data` WHERE `id`=17420;

-- generated (replace if real data turns up): Flamewaker Cauterizer (53309) guid 2635, Molten Front: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (2635,2636,2639);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(2635,2635,0,0,2,0,0),
(2635,2636,4.8,145,2,0,0),
(2635,2639,5.9,82,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=2636;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=2636;
DELETE FROM `waypoint_data` WHERE `id`=26360;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=2639;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=2639;
DELETE FROM `waypoint_data` WHERE `id`=26390;

-- generated (replace if real data turns up): Cinderweb Skitterer (53477) guid 2829, Molten Front: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (2829,2831,3079);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(2829,2829,0,0,2,0,0),
(2829,2831,4.0,225,2,0,0),
(2829,3079,3.9,250,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=2831;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=2831;
DELETE FROM `waypoint_data` WHERE `id`=28310;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=3079;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=3079;
DELETE FROM `waypoint_data` WHERE `id`=30790;

-- generated (replace if real data turns up): Cinderweb Skitterer (53477) guid 2834, Molten Front: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (2834,2838,2841);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(2834,2834,0,0,2,0,0),
(2834,2838,3.7,35,2,0,0),
(2834,2841,5.7,270,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=2838;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=2838;
DELETE FROM `waypoint_data` WHERE `id`=28380;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=2841;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=2841;
DELETE FROM `waypoint_data` WHERE `id`=28410;

-- generated (replace if real data turns up): Cinderweb Skitterer (53477) guid 2951, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (2951,2952);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(2951,2951,0,0,2,0,0),
(2951,2952,4.0,252,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=2952;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=2952;
DELETE FROM `waypoint_data` WHERE `id`=29520;

-- generated (replace if real data turns up): Laughing Skull Enforcer (17370) guid 3169, The Blood Furnace: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (3169,3170);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(3169,3169,0,0,2,0,0),
(3169,3170,4.0,262,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=3170;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=3170;
DELETE FROM `waypoint_data` WHERE `id`=31700;

-- generated (replace if real data turns up): Moonweb Spider (55487) guid 8969, Darkmoon Island: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8969,8200158,8200190);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8969,8969,0,0,2,0,0),
(8969,8200158,5.6,116,2,0,0),
(8969,8200190,2.0,154,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8200158;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8200158;
DELETE FROM `waypoint_data` WHERE `id`=303872;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8200190;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8200190;
DELETE FROM `waypoint_data` WHERE `id`=303968;

-- generated (replace if real data turns up): Moonweb Spider (55487) guid 9027, Darkmoon Island: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9027,8200109);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9027,9027,0,0,2,0,0),
(9027,8200109,2.0,179,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8200109;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8200109;
DELETE FROM `waypoint_data` WHERE `id`=303808;

-- generated (replace if real data turns up): Pygmy Cockatrice (55119) guid 9064, Darkmoon Island: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9064,8200071);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9064,9064,0,0,2,0,0),
(9064,8200071,2.0,105,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8200071;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8200071;
DELETE FROM `waypoint_data` WHERE `id`=303742;

-- generated (replace if real data turns up): Pygmy Cockatrice (55119) guid 9097, Darkmoon Island: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9097,8200046);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9097,9097,0,0,2,0,0),
(9097,8200046,2.0,203,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8200046;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8200046;
DELETE FROM `waypoint_data` WHERE `id`=303648;

-- generated (replace if real data turns up): Darkmoon Penguin (55120) guid 9098, Darkmoon Island: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9098,8200064);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9098,9098,0,0,2,0,0),
(9098,8200064,2.0,341,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8200064;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8200064;
DELETE FROM `waypoint_data` WHERE `id`=303721;

-- generated (replace if real data turns up): Darkmoon Tide Crawler (55475) guid 9116, Darkmoon Island: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9116,8200206);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9116,9116,0,0,2,0,0),
(9116,8200206,2.0,253,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8200206;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8200206;
DELETE FROM `waypoint_data` WHERE `id`=304005;

-- generated (replace if real data turns up): Steam Surger (21696) guid 12684, The Steamvault: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (12684,12700,12701,12702,12703);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(12684,12684,0,0,2,0,0),
(12684,12700,2.7,226,2,0,0),
(12684,12701,2.0,3,2,0,0),
(12684,12702,2.9,208,2,0,0),
(12684,12703,2.7,169,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=12700;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=12700;
DELETE FROM `waypoint_data` WHERE `id`=127000;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=12701;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=12701;
DELETE FROM `waypoint_data` WHERE `id`=127010;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=12702;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=12702;
DELETE FROM `waypoint_data` WHERE `id`=127020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=12703;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=12703;
DELETE FROM `waypoint_data` WHERE `id`=127030;

-- generated (replace if real data turns up): Withered Spearhide (7332) guid 31956, Razorfen Downs: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (31956,9692042);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(31956,31956,0,0,2,0,0),
(31956,9692042,4.9,290,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9692042;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9692042;
DELETE FROM `waypoint_data` WHERE `id`=96920420;

-- generated (replace if real data turns up): Leprous Assistant (7603) guid 33433, Gnomeregan: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (33433,33435);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(33433,33433,0,0,2,0,0),
(33433,33435,5.4,86,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=33435;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=33435;
DELETE FROM `waypoint_data` WHERE `id`=334350;

-- generated (replace if real data turns up): Frozen Soul (7352) guid 42678, Razorfen Downs: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (42678,42681);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(42678,42678,0,0,2,0,0),
(42678,42681,2.0,66,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=42681;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=42681;
DELETE FROM `waypoint_data` WHERE `id`=426810;

-- generated (replace if real data turns up): Splinterbone Skeleton (7343) guid 42709, Razorfen Downs: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (42709,42710,87227);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(42709,42709,0,0,2,0,0),
(42709,42710,2.3,89,2,0,0),
(42709,87227,4.6,165,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=42710;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=42710;
DELETE FROM `waypoint_data` WHERE `id`=427100;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=87227;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=87227;
DELETE FROM `waypoint_data` WHERE `id`=872270;

-- generated (replace if real data turns up): Grim Patron (9545) guid 48094, Blackrock Depths: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (48094,90890);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(48094,48094,0,0,2,0,0),
(48094,90890,5.8,334,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=90890;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=90890;
DELETE FROM `waypoint_data` WHERE `id`=908900;

-- generated (replace if real data turns up): Sunblade Vindicator (25369) guid 48194, Sunwell Plateau: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (48194,48398,48393,48359);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(48194,48194,0,0,2,0,0),
(48194,48398,2.0,308,2,0,0),
(48194,48393,2.0,67,2,0,0),
(48194,48359,2.0,187,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=48398;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=48398;
DELETE FROM `waypoint_data` WHERE `id`=483980;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=48393;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=48393;
DELETE FROM `waypoint_data` WHERE `id`=483930;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=48359;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=48359;
DELETE FROM `waypoint_data` WHERE `id`=483590;

-- generated (replace if real data turns up): Ravaged Cadaver (10381) guid 52170, Stratholme: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (52170,53152);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(52170,52170,0,0,2,0,0),
(52170,53152,3.3,80,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=53152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=53152;
DELETE FROM `waypoint_data` WHERE `id`=531520;

-- generated (replace if real data turns up): Ravaged Cadaver (10381) guid 52172, Stratholme: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (52172,52207);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(52172,52172,0,0,2,0,0),
(52172,52207,5.3,186,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=52207;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=52207;
DELETE FROM `waypoint_data` WHERE `id`=522070;

-- generated (replace if real data turns up): Wrathfin Warrior (17735) guid 54420, The Underbog: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (54420,54421);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(54420,54420,0,0,2,0,0),
(54420,54421,6.0,257,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=54421;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=54421;
DELETE FROM `waypoint_data` WHERE `id`=544210;

-- generated (replace if real data turns up): Coilfang Technician (17940) guid 79363, The Slave Pens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (79363,79365);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(79363,79363,0,0,2,0,0),
(79363,79365,3.0,266,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=79365;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=79365;
DELETE FROM `waypoint_data` WHERE `id`=793650;

-- generated (replace if real data turns up): Coilfang Enchantress (17961) guid 79418, The Slave Pens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (79418,79419);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(79418,79418,0,0,2,0,0),
(79418,79419,2.0,271,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=79419;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=79419;
DELETE FROM `waypoint_data` WHERE `id`=794190;

-- generated (replace if real data turns up): Coilfang Defender (17958) guid 79420, The Slave Pens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (79420,79421);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(79420,79420,0,0,2,0,0),
(79420,79421,3.7,89,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=79421;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=79421;
DELETE FROM `waypoint_data` WHERE `id`=794210;

-- generated (replace if real data turns up): Greater Bogstrok (17817) guid 79524, The Slave Pens: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (79524,79852,79851);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(79524,79524,0,0,2,0,0),
(79524,79852,3.4,265,2,0,0),
(79524,79851,5.6,330,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=79852;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=79852;
DELETE FROM `waypoint_data` WHERE `id`=798520;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=79851;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=79851;
DELETE FROM `waypoint_data` WHERE `id`=798510;

-- generated (replace if real data turns up): Bogstrok (17816) guid 79850, The Slave Pens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (79850,80219);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(79850,79850,0,0,2,0,0),
(79850,80219,4.4,280,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=80219;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=80219;
DELETE FROM `waypoint_data` WHERE `id`=802190;

-- generated (replace if real data turns up): Ethereal Scavenger (18309) guid 83301, Mana-Tombs: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (83301,83302);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(83301,83301,0,0,2,0,0),
(83301,83302,3.2,79,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=83302;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=83302;
DELETE FROM `waypoint_data` WHERE `id`=833020;

-- generated (replace if real data turns up): Ethereal Priest (18317) guid 83329, Mana-Tombs: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (83329,83330);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(83329,83329,0,0,2,0,0),
(83329,83330,4.0,318,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=83330;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=83330;
DELETE FROM `waypoint_data` WHERE `id`=833300;

-- generated (replace if real data turns up): Durnholde Rifleman (17820) guid 83932, Old Hillsbrad Foothills: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (83932,83933);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(83932,83932,0,0,2,0,0),
(83932,83933,3.4,202,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=83933;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=83933;
DELETE FROM `waypoint_data` WHERE `id`=839330;

-- generated (replace if real data turns up): Quilguard Champion (4623) guid 87430, Razorfen Kraul: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (87430,87431);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(87430,87430,0,0,2,0,0),
(87430,87431,3.7,272,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=87431;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=87431;
DELETE FROM `waypoint_data` WHERE `id`=874310;

-- generated (replace if real data turns up): Grim Patron (9545) guid 91017, Blackrock Depths: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (91017,91064);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(91017,91017,0,0,2,0,0),
(91017,91064,3.6,279,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=91064;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=91064;
DELETE FROM `waypoint_data` WHERE `id`=910640;

-- generated (replace if real data turns up): Ethereal Sorcerer (18313) guid 91155, Mana-Tombs: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (91155,91156);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(91155,91155,0,0,2,0,0),
(91155,91156,2.0,167,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=91156;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=91156;
DELETE FROM `waypoint_data` WHERE `id`=911560;

-- generated (replace if real data turns up): Crystalline Tender (28231) guid 126440, The Nexus: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (126440,126600);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(126440,126440,0,0,2,0,0),
(126440,126600,5.0,263,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=126600;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=126600;
DELETE FROM `waypoint_data` WHERE `id`=1266000;

-- generated (replace if real data turns up): Dark Rune Warrior (27960) guid 126692, Halls of Stone: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (126692,126693);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(126692,126692,0,0,2,0,0),
(126692,126693,5.7,269,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=126693;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=126693;
DELETE FROM `waypoint_data` WHERE `id`=1266930;

-- generated (replace if real data turns up): Dark Rune Elementalist (27962) guid 126700, Halls of Stone: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (126700,126705);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(126700,126700,0,0,2,0,0),
(126700,126705,4.2,59,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=126705;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=126705;
DELETE FROM `waypoint_data` WHERE `id`=1267050;

-- generated (replace if real data turns up): Dark Rune Elementalist (27962) guid 126702, Halls of Stone: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (126702,126708);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(126702,126702,0,0,2,0,0),
(126702,126708,5.7,58,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=126708;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=126708;
DELETE FROM `waypoint_data` WHERE `id`=1267080;

-- generated (replace if real data turns up): Crystalline Shardling (27973) guid 126787, Halls of Stone: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (126787,126788);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(126787,126787,0,0,2,0,0),
(126787,126788,6.0,270,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=126788;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=126788;
DELETE FROM `waypoint_data` WHERE `id`=1267880;

-- generated (replace if real data turns up): Rumbling Earth (46262) guid 134041, The Stockade: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (134041,134043);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(134041,134041,0,0,2,0,0),
(134041,134043,5.2,21,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=134043;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=134043;
DELETE FROM `waypoint_data` WHERE `id`=1340430;

-- generated (replace if real data turns up): Blackhand Veteran (9819) guid 137884, Blackrock Spire: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (137884,9564682);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(137884,137884,0,0,2,0,0),
(137884,9564682,2.2,86,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564682;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564682;
DELETE FROM `waypoint_data` WHERE `id`=95646820;

-- generated (replace if real data turns up): Blackhand Veteran (9819) guid 137918, Blackrock Spire: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (137918,9564683,9564684);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(137918,137918,0,0,2,0,0),
(137918,9564683,4.5,171,2,0,0),
(137918,9564684,4.2,222,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564683;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564683;
DELETE FROM `waypoint_data` WHERE `id`=95646830;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564684;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564684;
DELETE FROM `waypoint_data` WHERE `id`=95646840;

-- generated (replace if real data turns up): Scarshield Legionnaire (9097) guid 138040, Blackrock Spire: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (138040,9564679);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(138040,138040,0,0,2,0,0),
(138040,9564679,2.0,14,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564679;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564679;
DELETE FROM `waypoint_data` WHERE `id`=95646790;

-- generated (replace if real data turns up): Bonechewer Hungerer (17259) guid 202614, Hellfire Ramparts: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (202614,202615);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(202614,202614,0,0,2,0,0),
(202614,202615,3.5,265,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=202615;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=202615;
DELETE FROM `waypoint_data` WHERE `id`=2026150;

-- generated (replace if real data turns up): Shredtooth Frenzy (52417) guid 219159, Zul'Gurub: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (219159,9565934);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(219159,219159,0,0,2,0,0),
(219159,9565934,3.4,26,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565934;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565934;
DELETE FROM `waypoint_data` WHERE `id`=95659340;

-- generated (replace if real data turns up): Shredtooth Frenzy (52417) guid 219502, Zul'Gurub: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (219502,9507048);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(219502,219502,0,0,2,0,0),
(219502,9507048,4.4,38,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9507048;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9507048;
DELETE FROM `waypoint_data` WHERE `id`=95070480;

-- generated (replace if real data turns up): Amani'shi Savage (23889) guid 220930, Zul'Aman: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (220930,220932);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(220930,220930,0,0,2,0,0),
(220930,220932,5.9,280,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=220932;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=220932;
DELETE FROM `waypoint_data` WHERE `id`=2209320;

-- generated (replace if real data turns up): Spider (14881) guid 220986, Zul'Aman: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (220986,9507515);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(220986,220986,0,0,2,0,0),
(220986,9507515,5.9,146,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9507515;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9507515;
DELETE FROM `waypoint_data` WHERE `id`=95075150;

-- generated (replace if real data turns up): Unbound Earth Rager (43662) guid 222266, The Stonecore: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (222266,222268);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(222266,222266,0,0,2,0,0),
(222266,222268,5.4,254,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=222268;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=222268;
DELETE FROM `waypoint_data` WHERE `id`=2222680;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 222474, The Stonecore: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (222474,222479);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(222474,222474,0,0,2,0,0),
(222474,222479,2.0,232,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=222479;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=222479;
DELETE FROM `waypoint_data` WHERE `id`=2224790;

-- generated (replace if real data turns up): Jerrica (55269) guid 8200030, Darkmoon Island: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8200030,8200032);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8200030,8200030,0,0,2,0,0),
(8200030,8200032,2.4,172,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8200032;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8200032;
DELETE FROM `waypoint_data` WHERE `id`=303614;

-- generated (replace if real data turns up): Mine Bunny (48351) guid 8203496, The Deadmines: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8203496,8203506);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8203496,8203496,0,0,2,0,0),
(8203496,8203506,5.6,52,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8203506;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8203506;
DELETE FROM `waypoint_data` WHERE `id`=82035060;

-- generated (replace if real data turns up): Seed of Fury (53928) guid 8407028, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8407028,8407051);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8407028,8407028,0,0,2,0,0),
(8407028,8407051,4.9,358,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8407051;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8407051;
DELETE FROM `waypoint_data` WHERE `id`=84070510;

-- generated (replace if real data turns up): Seed of Fury (53928) guid 8407040, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8407040,8412082);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8407040,8407040,0,0,2,0,0),
(8407040,8412082,2.0,95,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8412082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8412082;
DELETE FROM `waypoint_data` WHERE `id`=84120820;

-- generated (replace if real data turns up): Seed of Fury (53928) guid 8407042, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8407042,8407058);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8407042,8407042,0,0,2,0,0),
(8407042,8407058,2.0,336,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8407058;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8407058;
DELETE FROM `waypoint_data` WHERE `id`=84070580;

-- generated (replace if real data turns up): Seed of Fury (53928) guid 8407045, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8407045,8407053);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8407045,8407045,0,0,2,0,0),
(8407045,8407053,2.0,346,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8407053;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8407053;
DELETE FROM `waypoint_data` WHERE `id`=84070530;

-- generated (replace if real data turns up): Charred Soldier (52504) guid 8411203, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8411203,8411220);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8411203,8411203,0,0,2,0,0),
(8411203,8411220,2.7,288,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8411220;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411220;
DELETE FROM `waypoint_data` WHERE `id`=84112200;

-- generated (replace if real data turns up): Obsidian Monstrosity (53384) guid 8411294, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8411294,8411295);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8411294,8411294,0,0,2,0,0),
(8411294,8411295,3.2,104,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8411295;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411295;
DELETE FROM `waypoint_data` WHERE `id`=84112950;

-- generated (replace if real data turns up): Cinderweb Skitterer (53477) guid 8411786, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8411786,8411794);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8411786,8411786,0,0,2,0,0),
(8411786,8411794,4.0,135,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8411794;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411794;
DELETE FROM `waypoint_data` WHERE `id`=84117940;

-- generated (replace if real data turns up): Cinderweb Skitterer (53477) guid 8411788, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8411788,8411793);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8411788,8411788,0,0,2,0,0),
(8411788,8411793,4.0,225,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8411793;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411793;
DELETE FROM `waypoint_data` WHERE `id`=84117930;

-- generated (replace if real data turns up): Cinderweb Skitterer (53477) guid 8411790, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8411790,8411797);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8411790,8411790,0,0,2,0,0),
(8411790,8411797,4.6,322,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8411797;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411797;
DELETE FROM `waypoint_data` WHERE `id`=84117970;

-- generated (replace if real data turns up): Cinderweb Skitterer (53477) guid 8411802, Molten Front: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8411802,8411804);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8411802,8411802,0,0,2,0,0),
(8411802,8411804,5.7,270,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8411804;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8411804;
DELETE FROM `waypoint_data` WHERE `id`=84118040;

-- generated (replace if real data turns up): Plagued Rat (10441) guid 8447143, Stratholme: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8447143,8447144,8447145);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8447143,8447143,0,0,2,0,0),
(8447143,8447144,2.0,192,2,0,0),
(8447143,8447145,2.0,189,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8447144;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8447144;
DELETE FROM `waypoint_data` WHERE `id`=84471440;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8447145;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8447145;
DELETE FROM `waypoint_data` WHERE `id`=84471450;

-- generated (replace if real data turns up): Vengeful Phantom (10387) guid 8447163, Stratholme: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8447163,8447164);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8447163,8447163,0,0,2,0,0),
(8447163,8447164,2.0,200,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8447164;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8447164;
DELETE FROM `waypoint_data` WHERE `id`=84471640;

-- generated (replace if real data turns up): Black Guard Sentry (10394) guid 8447264, Stratholme: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8447264,8447265,8447266,8447267);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8447264,8447264,0,0,2,0,0),
(8447264,8447265,2.2,80,2,0,0),
(8447264,8447266,2.0,227,2,0,0),
(8447264,8447267,4.8,104,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8447265;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8447265;
DELETE FROM `waypoint_data` WHERE `id`=84472650;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8447266;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8447266;
DELETE FROM `waypoint_data` WHERE `id`=84472660;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8447267;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8447267;
DELETE FROM `waypoint_data` WHERE `id`=84472670;

-- generated (replace if real data turns up): Sandstorm (54945) guid 9250325, End Time: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9250325,9250334);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9250325,9250325,0,0,2,0,0),
(9250325,9250334,2.0,270,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9250334;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9250334;
DELETE FROM `waypoint_data` WHERE `id`=9250334;

-- generated (replace if real data turns up): Sandstorm (54945) guid 9250332, End Time: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9250332,9250333);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9250332,9250332,0,0,2,0,0),
(9250332,9250333,4.5,174,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9250333;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9250333;
DELETE FROM `waypoint_data` WHERE `id`=9250333;

-- generated (replace if real data turns up): Spider (14881) guid 9507513, Zul'Aman: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9507513,9565277);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9507513,9507513,0,0,2,0,0),
(9507513,9565277,3.2,14,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565277;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565277;
DELETE FROM `waypoint_data` WHERE `id`=95652770;

-- generated (replace if real data turns up): Amani Dragonhawk (23834) guid 9507530, Zul'Aman: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9507530,9507531);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9507530,9507530,0,0,2,0,0),
(9507530,9507531,4.2,90,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9507531;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9507531;
DELETE FROM `waypoint_data` WHERE `id`=95075310;

-- generated (replace if real data turns up): Zul'Farrak Dead Hero (7276) guid 9564675, Zul'Farrak: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564675,9564676);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564675,9564675,0,0,2,0,0),
(9564675,9564676,5.9,158,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564676;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564676;
DELETE FROM `waypoint_data` WHERE `id`=95646760;

-- generated (replace if real data turns up): Chromatic Whelp (10442) guid 9564689, Blackrock Spire: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564689,9564695,9564690);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564689,9564689,0,0,2,0,0),
(9564689,9564695,4.7,112,2,0,0),
(9564689,9564690,5.6,92,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564695;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564695;
DELETE FROM `waypoint_data` WHERE `id`=95646950;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564690;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564690;
DELETE FROM `waypoint_data` WHERE `id`=95646900;

-- generated (replace if real data turns up): Chromatic Whelp (10442) guid 9564691, Blackrock Spire: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564691,9564692);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564691,9564691,0,0,2,0,0),
(9564691,9564692,2.5,210,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564692;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564692;
DELETE FROM `waypoint_data` WHERE `id`=95646920;

-- generated (replace if real data turns up): Chromatic Whelp (10442) guid 9564693, Blackrock Spire: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564693,9564704,9564694);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564693,9564693,0,0,2,0,0),
(9564693,9564704,4.0,158,2,0,0),
(9564693,9564694,3.1,158,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564704;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564704;
DELETE FROM `waypoint_data` WHERE `id`=95647040;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564694;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564694;
DELETE FROM `waypoint_data` WHERE `id`=95646940;

-- generated (replace if real data turns up): Anvilrage Reservist (8901) guid 9564707, Blackrock Depths: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564707,9564708);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564707,9564707,0,0,2,0,0),
(9564707,9564708,2.6,277,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564708;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564708;
DELETE FROM `waypoint_data` WHERE `id`=95647080;

-- generated (replace if real data turns up): Whip Lasher (13022) guid 9564795, Dire Maul: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564795,9564802,9564799,9564801);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564795,9564795,0,0,2,0,0),
(9564795,9564802,6.0,348,2,0,0),
(9564795,9564799,5.7,235,2,0,0),
(9564795,9564801,3.5,261,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564802;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564802;
DELETE FROM `waypoint_data` WHERE `id`=95648020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564799;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564799;
DELETE FROM `waypoint_data` WHERE `id`=95647990;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564801;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564801;
DELETE FROM `waypoint_data` WHERE `id`=95648010;

-- generated (replace if real data turns up): Whip Lasher (13022) guid 9564796, Dire Maul: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564796,9564797);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564796,9564796,0,0,2,0,0),
(9564796,9564797,4.8,84,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564797;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564797;
DELETE FROM `waypoint_data` WHERE `id`=95647970;

-- generated (replace if real data turns up): Whip Lasher (13022) guid 9564798, Dire Maul: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564798,9564803);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564798,9564798,0,0,2,0,0),
(9564798,9564803,5.0,83,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564803;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564803;
DELETE FROM `waypoint_data` WHERE `id`=95648030;

-- generated (replace if real data turns up): Carrion Swarmer (13160) guid 9564810, Dire Maul: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564810,9564812);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564810,9564810,0,0,2,0,0),
(9564810,9564812,5.2,129,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564812;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564812;
DELETE FROM `waypoint_data` WHERE `id`=95648120;

-- generated (replace if real data turns up): Rabid Warhound (17669) guid 9565170, The Shattered Halls: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565170,9565172,9565171);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565170,9565170,0,0,2,0,0),
(9565170,9565172,3.0,91,2,0,0),
(9565170,9565171,6.0,91,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565172;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565172;
DELETE FROM `waypoint_data` WHERE `id`=95651720;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565171;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565171;
DELETE FROM `waypoint_data` WHERE `id`=95651710;

-- generated (replace if real data turns up): Wrathfin Myrmidon (17726) guid 9565190, The Underbog: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565190,9565191);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565190,9565190,0,0,2,0,0),
(9565190,9565191,4.0,275,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565191;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565191;
DELETE FROM `waypoint_data` WHERE `id`=95651910;

-- generated (replace if real data turns up): Fen Ray (17731) guid 9565195, The Underbog: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565195,9565196,9565197);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565195,9565195,0,0,2,0,0),
(9565195,9565196,2.1,92,2,0,0),
(9565195,9565197,2.0,41,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565196;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565196;
DELETE FROM `waypoint_data` WHERE `id`=95651960;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565197;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565197;
DELETE FROM `waypoint_data` WHERE `id`=95651970;

-- generated (replace if real data turns up): Lykul Wasp (17732) guid 9565198, The Underbog: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565198,9565199,9565202);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565198,9565198,0,0,2,0,0),
(9565198,9565199,2.1,271,2,0,0),
(9565198,9565202,2.0,232,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565199;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565199;
DELETE FROM `waypoint_data` WHERE `id`=95651990;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565202;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565202;
DELETE FROM `waypoint_data` WHERE `id`=95652020;

-- generated (replace if real data turns up): Lykul Wasp (17732) guid 9565200, The Underbog: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565200,9565201,9565203);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565200,9565200,0,0,2,0,0),
(9565200,9565201,3.7,72,2,0,0),
(9565200,9565203,2.3,38,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565201;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565201;
DELETE FROM `waypoint_data` WHERE `id`=95652010;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565203;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565203;
DELETE FROM `waypoint_data` WHERE `id`=95652030;

-- generated (replace if real data turns up): Bogstrok (17816) guid 9565204, The Slave Pens: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565204,9565205,9565207,9565208);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565204,9565204,0,0,2,0,0),
(9565204,9565205,4.6,238,2,0,0),
(9565204,9565207,2.7,204,2,0,0),
(9565204,9565208,3.4,284,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565205;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565205;
DELETE FROM `waypoint_data` WHERE `id`=95652050;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565207;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565207;
DELETE FROM `waypoint_data` WHERE `id`=95652070;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565208;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565208;
DELETE FROM `waypoint_data` WHERE `id`=95652080;

-- generated (replace if real data turns up): Bogstrok (17816) guid 9565206, The Slave Pens: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565206,9565210,9565209);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565206,9565206,0,0,2,0,0),
(9565206,9565210,3.3,28,2,0,0),
(9565206,9565209,3.3,315,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565210;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565210;
DELETE FROM `waypoint_data` WHERE `id`=95652100;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565209;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565209;
DELETE FROM `waypoint_data` WHERE `id`=95652090;

-- generated (replace if real data turns up): Greater Bogstrok (17817) guid 9565211, The Slave Pens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565211,9565212);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565211,9565211,0,0,2,0,0),
(9565211,9565212,3.8,186,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565212;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565212;
DELETE FROM `waypoint_data` WHERE `id`=95652120;

-- generated (replace if real data turns up): Greater Bogstrok (17817) guid 9565213, The Slave Pens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565213,9565214);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565213,9565213,0,0,2,0,0),
(9565213,9565214,3.6,90,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565214;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565214;
DELETE FROM `waypoint_data` WHERE `id`=95652140;

-- generated (replace if real data turns up): Coilfang Observer (17938) guid 9565215, The Slave Pens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565215,9565221);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565215,9565215,0,0,2,0,0),
(9565215,9565221,2.4,92,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565221;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565221;
DELETE FROM `waypoint_data` WHERE `id`=95652210;

-- generated (replace if real data turns up): Coilfang Observer (17938) guid 9565216, The Slave Pens: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565216,9565232,9565238);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565216,9565216,0,0,2,0,0),
(9565216,9565232,2.7,55,2,0,0),
(9565216,9565238,2.6,295,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565232;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565232;
DELETE FROM `waypoint_data` WHERE `id`=95652320;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565238;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565238;
DELETE FROM `waypoint_data` WHERE `id`=95652380;

-- generated (replace if real data turns up): Coilfang Defender (17958) guid 9565223, The Slave Pens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565223,9565224);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565223,9565223,0,0,2,0,0),
(9565223,9565224,3.4,85,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565224;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565224;
DELETE FROM `waypoint_data` WHERE `id`=95652240;

-- generated (replace if real data turns up): Amani'shi Savage (23889) guid 9565279, Zul'Aman: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565279,9565280);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565279,9565279,0,0,2,0,0),
(9565279,9565280,4.7,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565280;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565280;
DELETE FROM `waypoint_data` WHERE `id`=95652800;

-- generated (replace if real data turns up): Amani'shi Savage (23889) guid 9565282, Zul'Aman: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565282,9565283);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565282,9565282,0,0,2,0,0),
(9565282,9565283,4.7,1,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565283;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565283;
DELETE FROM `waypoint_data` WHERE `id`=95652830;

-- generated (replace if real data turns up): Twilight Apostle (30179) guid 9565539, Ahn'kahet: The Old Kingdom: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565539,9565542);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565539,9565539,0,0,2,0,0),
(9565539,9565542,2.0,218,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565542;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565542;
DELETE FROM `waypoint_data` WHERE `id`=95655420;

-- generated (replace if real data turns up): Twilight Apostle (30179) guid 9565540, Ahn'kahet: The Old Kingdom: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565540,9565544,9565547);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565540,9565540,0,0,2,0,0),
(9565540,9565544,3.5,258,2,0,0),
(9565540,9565547,3.5,78,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565544;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565544;
DELETE FROM `waypoint_data` WHERE `id`=95655440;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565547;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565547;
DELETE FROM `waypoint_data` WHERE `id`=95655470;

-- generated (replace if real data turns up): Twilight Apostle (30179) guid 9565541, Ahn'kahet: The Old Kingdom: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565541,9565545,9565548);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565541,9565541,0,0,2,0,0),
(9565541,9565545,3.0,71,2,0,0),
(9565541,9565548,3.1,269,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565545;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565545;
DELETE FROM `waypoint_data` WHERE `id`=95655450;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565548;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565548;
DELETE FROM `waypoint_data` WHERE `id`=95655480;

-- generated (replace if real data turns up): Time Warden (56142) guid 9680279, Dragon Soul: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9680279,9680290,9680364,9680395,9680446);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9680279,9680279,0,0,2,0,0),
(9680279,9680290,2.0,4,2,0,0),
(9680279,9680364,2.0,3,2,0,0),
(9680279,9680395,2.9,188,2,0,0),
(9680279,9680446,2.0,187,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680290;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680290;
DELETE FROM `waypoint_data` WHERE `id`=96802900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680364;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680364;
DELETE FROM `waypoint_data` WHERE `id`=96803640;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680395;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680395;
DELETE FROM `waypoint_data` WHERE `id`=96803950;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680446;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680446;
DELETE FROM `waypoint_data` WHERE `id`=96804460;

-- generated (replace if real data turns up): Arcane Warden (56141) guid 9680285, Dragon Soul: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9680285,9680363);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9680285,9680285,0,0,2,0,0),
(9680285,9680363,4.7,348,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680363;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680363;
DELETE FROM `waypoint_data` WHERE `id`=96803630;

-- generated (replace if real data turns up): Champion of Magic (55912) guid 9680293, Dragon Soul: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9680293,9680385,9680693);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9680293,9680293,0,0,2,0,0),
(9680293,9680385,3.5,20,2,0,0),
(9680293,9680693,2.0,211,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680385;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680385;
DELETE FROM `waypoint_data` WHERE `id`=96803850;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680693;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680693;
DELETE FROM `waypoint_data` WHERE `id`=96806930;

-- generated (replace if real data turns up): Champion of Life (55911) guid 9680294, Dragon Soul: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9680294,9680386);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9680294,9680294,0,0,2,0,0),
(9680294,9680386,3.4,4,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680386;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680386;
DELETE FROM `waypoint_data` WHERE `id`=96803860;

-- generated (replace if real data turns up): Champion of the Emerald Dream (55914) guid 9680331, Dragon Soul: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9680331,9680609);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9680331,9680331,0,0,2,0,0),
(9680331,9680609,2.0,182,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9680609;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9680609;
DELETE FROM `waypoint_data` WHERE `id`=96806090;
