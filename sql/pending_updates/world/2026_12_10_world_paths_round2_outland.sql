-- Creature movement fixes: outland
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Eye of Dar'Khan (16320) guid 82866, Ghostlands: pauses 5 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=828660;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(828660,1,6330.640,-6441.110,86.010,3.8764,6000,0,0,100,0),
(828660,2,6352.540,-6421.320,74.822,0.0000,0,0,0,100,0),
(828660,3,6343.770,-6402.390,76.696,0.0000,0,0,0,100,0),
(828660,4,6341.210,-6368.730,78.164,0.0000,0,0,0,100,0),
(828660,5,6324.460,-6366.410,82.699,0.0000,0,0,0,100,0),
(828660,6,6313.790,-6365.320,82.710,0.0000,0,0,0,100,0),
(828660,7,6314.150,-6359.150,82.244,0.0000,0,0,0,100,0),
(828660,8,6311.040,-6356.020,80.682,0.0000,0,0,0,100,0),
(828660,9,6306.160,-6359.390,78.562,0.0000,0,0,0,100,0),
(828660,10,6305.440,-6364.380,78.025,0.0000,0,0,0,100,0),
(828660,11,6291.850,-6362.960,78.020,0.0000,0,0,0,100,0),
(828660,12,6292.500,-6356.790,78.018,0.0000,0,0,0,100,0),
(828660,13,6285.580,-6355.710,78.018,0.0000,0,0,0,100,0),
(828660,14,6283.280,-6367.920,78.018,0.0000,0,0,0,100,0),
(828660,15,6290.900,-6368.850,78.018,0.0000,0,0,0,100,0),
(828660,16,6291.850,-6362.960,78.020,0.0000,0,0,0,100,0),
(828660,17,6305.440,-6364.380,78.025,0.0000,0,0,0,100,0),
(828660,18,6305.420,-6370.850,79.300,0.0000,0,0,0,100,0),
(828660,19,6309.990,-6373.580,80.873,0.0000,0,0,0,100,0),
(828660,20,6313.490,-6370.020,82.593,0.0000,0,0,0,100,0),
(828660,21,6313.790,-6365.320,82.710,0.0000,0,0,0,100,0),
(828660,22,6324.460,-6366.410,82.699,0.0000,0,0,0,100,0),
(828660,23,6341.210,-6368.730,78.164,0.0000,0,0,0,100,0),
(828660,24,6334.460,-6350.810,77.142,0.0000,0,0,0,100,0),
(828660,25,6334.190,-6326.300,74.539,0.0000,0,0,0,100,0),
(828660,26,6342.840,-6311.020,73.289,0.0000,0,0,0,100,0),
(828660,27,6358.170,-6298.210,70.389,0.0000,0,0,0,100,0),
(828660,28,6347.740,-6282.330,73.269,0.0000,0,0,0,100,0),
(828660,29,6332.740,-6269.210,80.814,0.0000,0,0,0,100,0),
(828660,30,6316.710,-6254.650,80.813,2.4042,5000,0,0,100,0),
(828660,31,6332.740,-6269.210,80.814,0.0000,0,0,0,100,0),
(828660,32,6347.740,-6282.330,73.269,0.0000,0,0,0,100,0),
(828660,33,6358.170,-6298.210,70.389,0.0000,0,0,0,100,0),
(828660,34,6342.840,-6311.020,73.289,0.0000,0,0,0,100,0),
(828660,35,6334.190,-6326.300,74.539,0.0000,0,0,0,100,0),
(828660,36,6334.460,-6350.810,77.142,0.0000,0,0,0,100,0),
(828660,37,6341.210,-6368.730,78.164,0.0000,0,0,0,100,0),
(828660,38,6324.460,-6366.410,82.699,0.0000,0,0,0,100,0),
(828660,39,6313.790,-6365.320,82.710,0.0000,0,0,0,100,0),
(828660,40,6313.490,-6370.020,82.593,0.0000,0,0,0,100,0),
(828660,41,6309.990,-6373.580,80.873,0.0000,0,0,0,100,0),
(828660,42,6305.420,-6370.850,79.300,0.0000,0,0,0,100,0),
(828660,43,6305.440,-6364.380,78.025,0.0000,0,0,0,100,0),
(828660,44,6291.850,-6362.960,78.020,0.0000,0,0,0,100,0),
(828660,45,6290.900,-6368.850,78.018,0.0000,0,0,0,100,0),
(828660,46,6283.280,-6367.920,78.018,0.0000,0,0,0,100,0),
(828660,47,6285.580,-6355.710,78.018,0.0000,0,0,0,100,0),
(828660,48,6292.500,-6356.790,78.018,0.0000,0,0,0,100,0),
(828660,49,6291.850,-6362.960,78.020,0.0000,0,0,0,100,0),
(828660,50,6305.440,-6364.380,78.025,0.0000,0,0,0,100,0),
(828660,51,6306.160,-6359.390,78.562,0.0000,0,0,0,100,0),
(828660,52,6311.040,-6356.020,80.682,0.0000,0,0,0,100,0),
(828660,53,6314.150,-6359.150,82.244,0.0000,0,0,0,100,0),
(828660,54,6313.790,-6365.320,82.710,0.0000,0,0,0,100,0),
(828660,55,6324.460,-6366.410,82.699,0.0000,0,0,0,100,0),
(828660,56,6341.210,-6368.730,78.164,0.0000,0,0,0,100,0),
(828660,57,6343.770,-6402.390,76.696,0.0000,0,0,0,100,0),
(828660,58,6352.540,-6421.320,74.822,0.0000,0,0,0,100,0),
(828660,59,6330.640,-6441.110,86.010,0.0000,0,0,0,100,0),
(828660,60,6313.950,-6456.590,86.010,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Blackpaw Shaman (16337) guid 82582, Ghostlands: pauses 4 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=825820;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(825820,1,7001.190,-6262.550,6.511,2.3743,4000,0,0,100,0),
(825820,2,7009.890,-6270.940,5.008,0.0000,0,0,0,100,0),
(825820,3,7022.810,-6275.650,7.483,0.0000,0,0,0,100,0),
(825820,4,7039.360,-6277.720,8.733,0.0000,0,0,0,100,0),
(825820,5,7054.010,-6276.990,12.318,0.0000,0,0,0,100,0),
(825820,6,7069.660,-6269.710,15.899,0.0000,0,0,0,100,0),
(825820,7,7076.940,-6260.300,17.073,0.0000,0,0,0,100,0),
(825820,8,7072.610,-6244.680,19.408,0.0000,0,0,0,100,0),
(825820,9,7068.060,-6234.580,22.018,1.9941,4000,0,0,100,0),
(825820,10,7072.610,-6244.680,19.408,0.0000,0,0,0,100,0),
(825820,11,7076.940,-6260.300,17.073,0.0000,0,0,0,100,0),
(825820,12,7069.660,-6269.710,15.899,0.0000,0,0,0,100,0),
(825820,13,7054.010,-6276.990,12.318,0.0000,0,0,0,100,0),
(825820,14,7039.360,-6277.720,8.733,0.0000,0,0,0,100,0),
(825820,15,7022.810,-6275.650,7.483,0.0000,0,0,0,100,0),
(825820,16,7009.890,-6270.940,5.008,0.0000,0,0,0,100,0),
(825820,17,7001.190,-6262.550,6.511,0.0000,0,0,0,100,0),
(825820,18,7006.290,-6247.670,6.112,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Void Baron Galaxis (16939) guid 9564855, Hellfire Peninsula: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9564855;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564855;
DELETE FROM `waypoint_data` WHERE `id`=95648550;

-- generated (replace if real data turns up): Arcane Guardian (18103) guid 64058, Silvermoon City: pauses 3 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=640580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(640580,1,9507.370,-7278.340,14.015,3.2555,6000,0,0,100,0),
(640580,2,9528.820,-7275.885,14.117,0.0000,0,0,0,100,0),
(640580,3,9550.270,-7273.430,13.928,0.0000,0,0,0,100,0),
(640580,4,9578.470,-7274.920,13.940,0.0000,0,0,0,100,0),
(640580,5,9618.250,-7276.670,13.954,0.0000,0,0,0,100,0),
(640580,6,9656.480,-7274.750,13.934,0.0000,0,0,0,100,0),
(640580,7,9678.470,-7273.610,14.029,0.0000,0,0,0,100,0),
(640580,8,9675.060,-7295.330,13.935,0.0000,0,0,0,100,0),
(640580,9,9654.160,-7298.610,14.940,0.0000,0,0,0,100,0),
(640580,10,9655.120,-7309.980,14.952,0.0000,0,0,0,100,0),
(640580,11,9676.460,-7312.240,13.931,0.0000,0,0,0,100,0),
(640580,12,9677.170,-7327.430,13.777,0.0000,0,0,0,100,0),
(640580,13,9699.395,-7326.860,16.698,0.0000,0,0,0,100,0),
(640580,14,9721.620,-7326.290,19.620,0.0000,0,0,0,100,0),
(640580,15,9721.620,-7326.290,19.038,0.0000,0,0,0,100,0),
(640580,16,9743.130,-7316.910,21.914,0.0000,0,0,0,100,0),
(640580,17,9764.640,-7307.530,24.454,0.0000,0,0,0,100,0),
(640580,18,9790.760,-7288.160,26.832,0.0000,0,0,0,100,0),
(640580,19,9817.010,-7268.100,26.227,0.0000,0,0,0,100,0),
(640580,20,9805.370,-7246.830,26.083,0.0000,0,0,0,100,0),
(640580,21,9820.675,-7230.970,26.871,0.0000,0,0,0,100,0),
(640580,22,9835.980,-7215.110,27.533,0.0000,0,0,0,100,0),
(640580,23,9843.730,-7205.860,28.037,0.0000,0,0,0,100,0),
(640580,24,9830.890,-7194.370,31.055,0.0000,0,0,0,100,0),
(640580,25,9854.700,-7169.180,30.975,0.0000,0,0,0,100,0),
(640580,26,9888.470,-7178.520,31.031,0.0000,0,0,0,100,0),
(640580,27,9911.250,-7151.740,45.069,0.0000,0,0,0,100,0),
(640580,28,9920.000,-7146.670,47.260,0.0000,0,0,0,100,0),
(640580,29,9940.520,-7116.020,47.712,0.9808,3000,0,0,100,0),
(640580,30,9920.000,-7146.670,47.260,0.0000,0,0,0,100,0),
(640580,31,9911.250,-7151.740,45.620,0.0000,0,0,0,100,0),
(640580,32,9911.250,-7151.740,45.069,0.0000,0,0,0,100,0),
(640580,33,9888.470,-7178.520,31.031,0.0000,0,0,0,100,0),
(640580,34,9854.700,-7169.180,30.975,0.0000,0,0,0,100,0),
(640580,35,9830.890,-7194.370,31.055,0.0000,0,0,0,100,0),
(640580,36,9843.730,-7205.860,28.037,0.0000,0,0,0,100,0),
(640580,37,9835.980,-7215.110,27.533,0.0000,0,0,0,100,0),
(640580,38,9820.675,-7230.970,26.907,0.0000,0,0,0,100,0),
(640580,39,9805.370,-7246.830,26.083,0.0000,0,0,0,100,0),
(640580,40,9817.010,-7268.100,26.227,0.0000,0,0,0,100,0),
(640580,41,9790.760,-7288.160,26.832,0.0000,0,0,0,100,0),
(640580,42,9764.640,-7307.530,24.454,0.0000,0,0,0,100,0),
(640580,43,9728.000,-7317.330,23.260,0.0000,0,0,0,100,0),
(640580,44,9721.620,-7326.290,19.620,0.0000,0,0,0,100,0),
(640580,45,9721.620,-7326.290,19.038,0.0000,0,0,0,100,0),
(640580,46,9699.395,-7326.860,16.424,0.0000,0,0,0,100,0),
(640580,47,9677.170,-7327.430,13.777,0.0000,0,0,0,100,0),
(640580,48,9676.460,-7312.240,13.931,0.0000,0,0,0,100,0),
(640580,49,9655.350,-7310.000,14.955,0.0000,0,0,0,100,0),
(640580,50,9654.250,-7299.490,15.294,0.0000,0,0,0,100,0),
(640580,51,9675.060,-7295.330,13.935,0.0000,0,0,0,100,0),
(640580,52,9678.470,-7273.610,14.029,0.0000,0,0,0,100,0),
(640580,53,9656.480,-7274.750,13.934,0.0000,0,0,0,100,0),
(640580,54,9618.250,-7276.670,13.954,0.0000,0,0,0,100,0),
(640580,55,9578.470,-7274.920,13.940,0.0000,0,0,0,100,0),
(640580,56,9550.270,-7273.430,13.928,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Ango'rosh Souleater (18121) guid 64246, Zangarmarsh: pauses 3 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=642460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(642460,1,1483.500,8615.960,-23.329,3.1215,7000,0,0,100,0),
(642460,2,1502.410,8615.580,-27.779,0.0000,0,0,0,100,0),
(642460,3,1526.120,8614.475,-30.450,0.0000,0,0,0,100,0),
(642460,4,1549.830,8613.370,-33.610,0.0000,0,0,0,100,0),
(642460,5,1572.550,8610.775,-32.920,0.0000,0,0,0,100,0),
(642460,6,1595.270,8608.180,-32.230,6.1695,3000,0,0,100,0),
(642460,7,1595.270,8608.180,-32.857,0.0000,0,0,0,100,0),
(642460,8,1572.550,8610.775,-32.989,0.0000,0,0,0,100,0),
(642460,9,1549.830,8613.370,-33.610,0.0000,0,0,0,100,0),
(642460,10,1526.120,8614.475,-30.630,0.0000,0,0,0,100,0),
(642460,11,1502.410,8615.580,-27.779,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Force-Commander Gorax (19264) guid 68832, Hellfire Peninsula: pauses 3 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=688320;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(688320,1,-220.411,3101.740,-59.810,0.5331,7000,0,0,100,0),
(688320,2,-234.289,3093.550,-63.016,0.0000,0,0,0,100,0),
(688320,3,-247.627,3080.040,-65.404,3.9334,3000,0,0,100,0),
(688320,4,-233.714,3095.340,-62.887,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Netharel (21164) guid 74235, Shadowmoon Valley: pauses 3 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=742350;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(742350,1,-3923.830,441.340,104.029,0.0000,8000,0,0,100,0),
(742350,2,-3923.830,441.340,104.029,0.0000,0,0,0,100,0),
(742350,3,-3895.710,434.920,104.369,0.0000,0,0,0,100,0),
(742350,4,-3867.580,428.500,104.710,0.0000,0,0,0,100,0),
(742350,5,-3867.580,428.500,104.086,0.0000,0,0,0,100,0),
(742350,6,-3837.680,431.330,104.178,0.0000,0,0,0,100,0),
(742350,7,-3807.780,434.157,104.062,0.0943,3000,0,0,100,0),
(742350,8,-3837.510,431.519,104.381,0.0000,0,0,0,100,0),
(742350,9,-3867.240,428.880,104.700,0.0000,0,0,0,100,0),
(742350,10,-3867.240,428.877,104.087,0.0000,0,0,0,100,0),
(742350,11,-3895.530,435.108,104.349,0.0000,0,0,0,100,0),
(742350,12,-3923.830,441.340,104.610,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Shadow Council Zealot (21754) guid 9723069, Shadowmoon Valley: pauses 8 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97230690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97230690,1,-2645.050,2653.660,74.944,1.5779,4000,0,0,100,0),
(97230690,2,-2644.900,2632.500,74.947,0.0000,0,0,0,100,0),
(97230690,3,-2645.050,2597.800,74.947,0.0000,0,0,0,100,0),
(97230690,4,-2644.370,2564.330,74.367,0.0000,0,0,0,100,0),
(97230690,5,-2644.740,2531.430,74.947,0.0000,0,0,0,100,0),
(97230690,6,-2645.180,2513.080,74.322,4.6884,8000,0,0,100,0),
(97230690,7,-2644.740,2531.430,74.947,0.0000,0,0,0,100,0),
(97230690,8,-2644.370,2564.330,74.367,0.0000,0,0,0,100,0),
(97230690,9,-2645.050,2597.800,74.947,0.0000,0,0,0,100,0),
(97230690,10,-2644.900,2632.500,74.947,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Shadow Council Zealot (21754) guid 9723067, Shadowmoon Valley: pauses 4 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97230670;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97230670,1,-2737.030,2498.920,93.404,1.5603,4000,0,0,100,0),
(97230670,2,-2737.380,2465.540,93.381,0.0000,0,0,0,100,0),
(97230670,3,-2737.460,2428.080,92.201,4.7103,4000,0,0,100,0),
(97230670,4,-2737.380,2465.540,93.381,0.0000,0,0,0,100,0),
(97230670,5,-2737.030,2498.920,93.404,0.0000,0,0,0,100,0),
(97230670,6,-2736.390,2511.220,93.386,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Shadow Council Zealot (21754) guid 9723063, Shadowmoon Valley: pauses 3 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97230630;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97230630,1,-2785.220,2256.420,93.374,4.6964,4000,0,0,100,0),
(97230630,2,-2784.660,2291.460,92.249,0.0000,0,0,0,100,0),
(97230630,3,-2785.220,2256.420,93.374,4.6964,3000,0,0,100,0),
(97230630,4,-2785.460,2232.265,93.352,0.0000,0,0,0,100,0),
(97230630,5,-2785.700,2208.110,93.276,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Shadow Council Zealot (21754) guid 9723058, Shadowmoon Valley: pauses 3 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97230580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97230580,1,-2720.880,2469.590,93.326,4.7074,4000,0,0,100,0),
(97230580,2,-2720.770,2491.420,92.658,0.0000,0,0,0,100,0),
(97230580,3,-2720.660,2513.250,91.990,0.0000,0,0,0,100,0),
(97230580,4,-2720.660,2513.250,92.964,0.0000,3000,0,0,100,0),
(97230580,5,-2720.770,2491.420,93.147,0.0000,0,0,0,100,0),
(97230580,6,-2720.880,2469.590,93.326,0.0000,0,0,0,100,0),
(97230580,7,-2720.880,2434.870,92.508,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Voice of Grillok (22224) guid 9565000, Hellfire Peninsula: pauses 4 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95650000;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95650000,1,-1296.270,2333.870,100.800,5.1354,5000,0,0,100,0),
(95650000,2,-1301.200,2344.820,97.910,1.9938,4000,0,0,100,0);

-- generated (replace if real data turns up): Minion of Sar'this (23094) guid 96676, Terokkar Forest: pauses 4 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=966760;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(966760,1,-2433.320,4709.170,174.657,1.3479,5000,0,0,100,0),
(966760,2,-2435.920,4697.700,172.990,0.0000,0,0,0,100,0),
(966760,3,-2433.340,4691.460,175.110,0.0000,0,0,0,100,0),
(966760,4,-2429.180,4683.650,171.996,5.2018,4000,0,0,100,0),
(966760,5,-2433.490,4691.620,175.140,0.0000,0,0,0,100,0),
(966760,6,-2435.690,4696.690,172.972,0.0000,0,0,0,100,0),
(966760,7,-2432.910,4709.570,174.699,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Shattered Sun Marksman (25142) guid 96623, Shattrath City: spawn moved 17248 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=10531.600,`position_y`=-6421.660,`position_z`=3.176 WHERE `guid`=96623;

-- generated (replace if real data turns up): Shattered Sun Marksman (25142) guid 96632, Shattrath City: spawn moved 17110 yd onto its own path (point 2)
UPDATE `creature` SET `position_x`=10519.600,`position_y`=-6432.970,`position_z`=3.924 WHERE `guid`=96632;

-- generated (replace if real data turns up): Shattered Sun Marksman (25142) guid 96640, Shattrath City: spawn moved 17150 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=10585.700,`position_y`=-6378.700,`position_z`=1.093 WHERE `guid`=96640;

-- generated (replace if real data turns up): Honor Hold Defender (16842) guid 57943, Hellfire Peninsula: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (57943,9565084);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(57943,57943,0,0,2,0,0),
(57943,9565084,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565084;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565084;
DELETE FROM `waypoint_data` WHERE `id`=95650840;

-- generated (replace if real data turns up): Bleeding Hollow Refugee (18292) guid 65611, Nagrand: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (65611,65621);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(65611,65611,0,0,2,0,0),
(65611,65621,2.9,185,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=65621;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=65621;
DELETE FROM `waypoint_data` WHERE `id`=656210;

-- generated (replace if real data turns up): Empoor (18482) guid 66605, Terokkar Forest: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (66605,66606);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(66605,66605,0,0,2,0,0),
(66605,66606,2.0,275,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=66606;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=66606;
DELETE FROM `waypoint_data` WHERE `id`=666060;

-- generated (replace if real data turns up): Shattered Sun Bombardier (25144) guid 85372, Isle of Quel'Danas: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (85372,85373,85374);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(85372,85372,0,0,2,0,0),
(85372,85373,3.0,1,2,0,0),
(85372,85374,5.4,1,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=85373;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=85373;
DELETE FROM `waypoint_data` WHERE `id`=853730;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=85374;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=85374;
DELETE FROM `waypoint_data` WHERE `id`=853740;

-- generated (replace if real data turns up): Cursed Scarab (21306) guid 9564971, Hellfire Peninsula: 9 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564971,9564989,9564982,9564985,9564976,9564980,9564988,9564990,9564992);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564971,9564971,0,0,2,0,0),
(9564971,9564989,2.6,0,2,0,0),
(9564971,9564982,2.6,93,2,0,0),
(9564971,9564985,2.7,191,2,0,0),
(9564971,9564976,2.7,154,2,0,0),
(9564971,9564980,2.6,126,2,0,0),
(9564971,9564988,2.0,130,2,0,0),
(9564971,9564990,3.4,189,2,0,0),
(9564971,9564992,3.4,127,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564989;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564989;
DELETE FROM `waypoint_data` WHERE `id`=95649890;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564982;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564982;
DELETE FROM `waypoint_data` WHERE `id`=95649820;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564985;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564985;
DELETE FROM `waypoint_data` WHERE `id`=95649850;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564976;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564976;
DELETE FROM `waypoint_data` WHERE `id`=95649760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564980;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564980;
DELETE FROM `waypoint_data` WHERE `id`=95649800;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564988;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564988;
DELETE FROM `waypoint_data` WHERE `id`=95649880;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564990;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564990;
DELETE FROM `waypoint_data` WHERE `id`=95649900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564992;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564992;
DELETE FROM `waypoint_data` WHERE `id`=95649920;

-- generated (replace if real data turns up): Wood Mite (22419) guid 9565009, Terokkar Forest: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565009,9565010,9565011);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565009,9565009,0,0,2,0,0),
(9565009,9565010,2.0,7,2,0,0),
(9565009,9565011,2.6,342,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565010;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565010;
DELETE FROM `waypoint_data` WHERE `id`=95650100;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565011;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565011;
DELETE FROM `waypoint_data` WHERE `id`=95650110;

-- generated (replace if real data turns up): Wood Mite (22419) guid 9565012, Terokkar Forest: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565012,9565015);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565012,9565012,0,0,2,0,0),
(9565012,9565015,2.0,214,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565015;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565015;
DELETE FROM `waypoint_data` WHERE `id`=95650150;

-- generated (replace if real data turns up): Wood Mite (22419) guid 9565016, Terokkar Forest: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565016,9565019,9565017,9565018,9565020);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565016,9565016,0,0,2,0,0),
(9565016,9565019,2.0,27,2,0,0),
(9565016,9565017,2.1,0,2,0,0),
(9565016,9565018,2.0,20,2,0,0),
(9565016,9565020,2.0,33,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565019;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565019;
DELETE FROM `waypoint_data` WHERE `id`=95650190;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565017;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565017;
DELETE FROM `waypoint_data` WHERE `id`=95650170;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565018;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565018;
DELETE FROM `waypoint_data` WHERE `id`=95650180;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565020;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565020;
DELETE FROM `waypoint_data` WHERE `id`=95650200;

-- generated (replace if real data turns up): Wood Mite (22419) guid 9565022, Terokkar Forest: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565022,9565025,9565026);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565022,9565022,0,0,2,0,0),
(9565022,9565025,2.0,207,2,0,0),
(9565022,9565026,2.0,38,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565025;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565025;
DELETE FROM `waypoint_data` WHERE `id`=95650250;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565026;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565026;
DELETE FROM `waypoint_data` WHERE `id`=95650260;

-- generated (replace if real data turns up): Wood Mite (22419) guid 9565027, Terokkar Forest: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565027,9565029);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565027,9565027,0,0,2,0,0),
(9565027,9565029,2.0,346,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565029;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565029;
DELETE FROM `waypoint_data` WHERE `id`=95650290;

-- generated (replace if real data turns up): Wood Mite (22419) guid 9565033, Terokkar Forest: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565033,9565034,9565035,9565037,9565036);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565033,9565033,0,0,2,0,0),
(9565033,9565034,2.0,99,2,0,0),
(9565033,9565035,2.0,119,2,0,0),
(9565033,9565037,2.0,111,2,0,0),
(9565033,9565036,2.6,179,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565034;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565034;
DELETE FROM `waypoint_data` WHERE `id`=95650340;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565035;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565035;
DELETE FROM `waypoint_data` WHERE `id`=95650350;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565037;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565037;
DELETE FROM `waypoint_data` WHERE `id`=95650370;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565036;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565036;
DELETE FROM `waypoint_data` WHERE `id`=95650360;

-- generated (replace if real data turns up): Slavering Slave (23246) guid 9565053, Blade's Edge Mountains: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565053,9565055);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565053,9565053,0,0,2,0,0),
(9565053,9565055,5.8,336,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565055;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565055;
DELETE FROM `waypoint_data` WHERE `id`=95650550;

-- generated (replace if real data turns up): Slavering Slave (23246) guid 9565056, Blade's Edge Mountains: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9565056,9565058);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9565056,9565056,0,0,2,0,0),
(9565056,9565058,3.3,67,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9565058;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565058;
DELETE FROM `waypoint_data` WHERE `id`=95650580;
