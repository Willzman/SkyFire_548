-- Creature movement fixes: kalimdor
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Bat (20725) guid 8269516, Mount Hyjal: pauses 5 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82695160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82695160,1,5555.150,-3271.300,1541.140,3.6854,8000,0,0,100,0),
(82695160,2,5556.010,-3270.780,1540.620,0.5438,5000,0,0,100,0),
(82695160,3,5556.660,-3270.070,1540.220,0.0000,0,0,0,100,0),
(82695160,4,5556.660,-3270.070,1540.220,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bat (20725) guid 8269521, Mount Hyjal: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82695210;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82695210,1,5525.330,-3295.200,1561.750,0.0000,3000,0,0,100,0),
(82695210,2,5525.330,-3295.200,1561.750,0.0000,6000,0,0,100,0),
(82695210,3,5525.290,-3295.190,1561.750,0.0000,0,0,0,100,0),
(82695210,4,5525.290,-3295.190,1561.750,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Bat (20725) guid 8269531, Mount Hyjal: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=82695310;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82695310,1,5619.660,-3265.270,1567.970,0.0000,3000,0,0,100,0),
(82695310,2,5618.990,-3266.020,1568.030,0.0000,0,0,0,100,0),
(82695310,3,5614.920,-3264.000,1567.930,0.0000,4000,0,0,100,0),
(82695310,4,5614.920,-3264.000,1567.930,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Mill Courier (24007) guid 9563179, Dustwallow Marsh: pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95631790;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95631790,1,-4005.860,-4581.790,9.075,1.0579,3000,0,0,100,0),
(95631790,2,-4006.350,-4582.660,9.075,4.1995,8000,0,0,100,0),
(95631790,3,-4004.780,-4583.240,9.702,0.0000,0,0,0,100,0),
(95631790,4,-4002.010,-4585.120,10.973,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Marine Halters (24841) guid 9711507, Dustwallow Marsh: pauses 5 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=97115070;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97115070,1,0.000,8.530,41.750,0.0000,3000,0,0,100,0),
(97115070,2,0.000,8.530,41.750,0.0000,0,0,0,100,0),
(97115070,3,0.000,8.530,41.750,0.0000,0,0,0,100,0),
(97115070,4,0.530,8.270,41.480,5.8271,5000,0,0,100,0),
(97115070,5,0.530,8.270,41.480,0.0000,0,0,0,100,0),
(97115070,6,0.580,8.320,41.480,0.0000,0,0,0,100,0),
(97115070,7,1.000,8.860,41.470,0.0000,0,0,0,100,0),
(97115070,8,1.000,8.860,41.470,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521534, Ashenvale: pauses 4 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95215340;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95215340,1,3955.580,737.482,6.746,0.5550,3000,0,0,100,0),
(95215340,2,3954.730,736.955,6.746,3.6966,4000,0,0,100,0),
(95215340,3,3955.310,738.099,6.686,0.0000,0,0,0,100,0),
(95215340,4,3955.310,738.099,6.686,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Forsaken Looter (34046) guid 188949, Darkshore: pauses 5 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=1889490;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1889490,1,7191.960,-716.509,57.923,0.2511,3000,0,0,100,0),
(1889490,2,7186.700,-717.858,58.092,0.0000,0,0,0,100,0),
(1889490,3,7181.100,-721.005,58.129,0.0000,0,0,0,100,0),
(1889490,4,7176.740,-724.679,60.432,3.8418,5000,0,0,100,0),
(1889490,5,7181.100,-721.005,58.129,0.0000,0,0,0,100,0),
(1889490,6,7186.700,-717.858,58.092,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Dave's Industrial Light and Magic Bunny (Small) (34527) guid 8267990, Mount Hyjal: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267990;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267990;
DELETE FROM `waypoint_data` WHERE `id`=82679900;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563249, Northern Barrens: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563249;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563249;
DELETE FROM `waypoint_data` WHERE `id`=95632490;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563251, Northern Barrens: points 0.7 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563251;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563251;
DELETE FROM `waypoint_data` WHERE `id`=95632510;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563255, Northern Barrens: points 1.7 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563255;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563255;
DELETE FROM `waypoint_data` WHERE `id`=95632550;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563261, Northern Barrens: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95632610;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95632610,1,-365.510,-2830.230,93.920,0.0000,3000,0,0,100,0),
(95632610,2,-365.090,-2831.140,93.970,0.0000,0,0,0,100,0),
(95632610,3,-362.670,-2835.450,94.270,0.0000,5000,0,0,100,0),
(95632610,4,-362.670,-2835.450,94.270,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563271, Northern Barrens: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563271;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563271;
DELETE FROM `waypoint_data` WHERE `id`=95632710;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563274, Northern Barrens: pauses on a short loop
DELETE FROM `waypoint_data` WHERE `id`=95632740;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95632740,1,519.320,-2944.110,92.390,0.0000,7000,0,0,100,0),
(95632740,2,519.430,-2943.110,92.390,0.0000,0,0,0,100,0),
(95632740,3,519.400,-2938.170,92.950,0.0000,7000,0,0,100,0),
(95632740,4,519.400,-2938.170,92.950,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563275, Northern Barrens: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563275;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563275;
DELETE FROM `waypoint_data` WHERE `id`=95632750;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563276, Northern Barrens: pauses 6 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95632760;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95632760,1,438.205,-3165.890,103.790,4.0976,5000,0,0,100,0),
(95632760,2,439.730,-3163.730,101.190,0.9560,6000,0,0,100,0);

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563279, Northern Barrens: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563279;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563279;
DELETE FROM `waypoint_data` WHERE `id`=95632790;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563282, Northern Barrens: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563282;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563282;
DELETE FROM `waypoint_data` WHERE `id`=95632820;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563287, Northern Barrens: points 1.2 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563287;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563287;
DELETE FROM `waypoint_data` WHERE `id`=95632870;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563294, Northern Barrens: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563294;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563294;
DELETE FROM `waypoint_data` WHERE `id`=95632940;

-- generated (replace if real data turns up): Southsea Mutineer (34790) guid 9563339, Northern Barrens: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563339;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563339;
DELETE FROM `waypoint_data` WHERE `id`=95633390;

-- generated (replace if real data turns up): Southsea Mutineer (34790) guid 9563340, Northern Barrens: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563340;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563340;
DELETE FROM `waypoint_data` WHERE `id`=95633400;

-- generated (replace if real data turns up): Southsea Mutineer (34790) guid 9563341, Northern Barrens: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563341;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563341;
DELETE FROM `waypoint_data` WHERE `id`=95633410;

-- generated (replace if real data turns up): The Velocistar (36527) guid 9563420, Azshara: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95634200;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95634200,1,2594.760,-5703.490,111.057,2.2707,3000,0,0,100,0),
(95634200,2,2595.400,-5704.250,111.057,0.0000,0,0,0,100,0),
(95634200,3,2595.470,-5704.080,114.910,1.1802,6000,0,0,100,0),
(95634200,4,2595.690,-5703.740,110.940,0.0000,0,0,0,100,0),
(95634200,5,2595.690,-5703.740,110.940,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Airborne Goblin Priest (36552) guid 9563422, Azshara: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563422;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563422;
DELETE FROM `waypoint_data` WHERE `id`=95634220;

-- generated (replace if real data turns up): Airborne Goblin Priest (36552) guid 9563423, Azshara: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563423;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563423;
DELETE FROM `waypoint_data` WHERE `id`=95634230;

-- generated (replace if real data turns up): Bloodpetal Seed (38202) guid 8368556, Un'Goro Crater: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8368556;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8368556;
DELETE FROM `waypoint_data` WHERE `id`=83685560;

-- generated (replace if real data turns up): Bloodpetal Seed (38202) guid 8368559, Un'Goro Crater: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8368559;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8368559;
DELETE FROM `waypoint_data` WHERE `id`=83685590;

-- generated (replace if real data turns up): Steamwheedle Survivor (38571) guid 173812, Tanaris: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=173812;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=173812;
DELETE FROM `waypoint_data` WHERE `id`=1738120;

-- generated (replace if real data turns up): Charbringer (40336) guid 8268465, Mount Hyjal: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268465;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268465;
DELETE FROM `waypoint_data` WHERE `id`=82684650;

-- generated (replace if real data turns up): Blaithe (41084) guid 8270641, Mount Hyjal: pauses 8 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82706410;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82706410,1,5145.570,-2591.420,1637.520,1.1342,6000,0,0,100,0),
(82706410,2,5145.150,-2592.320,1637.620,4.2758,8000,0,0,100,0),
(82706410,3,5145.150,-2592.320,1638.470,0.0000,0,0,0,100,0),
(82706410,4,5145.150,-2592.320,1638.470,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Thisalee Crow (41234) guid 8270373, Mount Hyjal: pauses 8 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82703730;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82703730,1,3962.750,-2239.870,1131.930,4.5209,6000,0,0,100,0),
(82703730,2,3962.940,-2238.890,1131.900,1.3793,8000,0,0,100,0),
(82703730,3,3962.940,-2238.890,1131.900,0.0000,0,0,0,100,0),
(82703730,4,3962.940,-2238.890,1131.900,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Druid of the Talon (41243) guid 8270374, Mount Hyjal: pauses 7 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82703740;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82703740,1,3965.730,-2237.200,1131.790,0.7291,8000,0,0,100,0),
(82703740,2,3964.980,-2237.870,1131.830,3.8707,7000,0,0,100,0),
(82703740,3,3964.980,-2237.870,1131.830,0.0000,0,0,0,100,0),
(82703740,4,3964.980,-2237.870,1131.830,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Druid of the Talon (41243) guid 8270375, Mount Hyjal: pauses 6 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82703750;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82703750,1,3960.140,-2242.900,1131.620,4.0048,7000,0,0,100,0),
(82703750,2,3960.790,-2242.140,1131.710,0.8633,6000,0,0,100,0),
(82703750,3,3960.790,-2242.140,1131.710,0.0000,0,0,0,100,0),
(82703750,4,3960.790,-2242.140,1131.710,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Sethria's Hatchling (41981) guid 8267941, Mount Hyjal: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267941;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267941;
DELETE FROM `waypoint_data` WHERE `id`=82679410;

-- generated (replace if real data turns up): Sethria's Hatchling (41981) guid 8267942, Mount Hyjal: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267942;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267942;
DELETE FROM `waypoint_data` WHERE `id`=82679420;

-- generated (replace if real data turns up): Sethria's Hatchling (41981) guid 8267943, Mount Hyjal: points 1.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267943;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267943;
DELETE FROM `waypoint_data` WHERE `id`=82679430;

-- generated (replace if real data turns up): Hyjal Eagle (42657) guid 8268820, Mount Hyjal: pauses 7 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82688200;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82688200,1,5002.930,-2708.000,1460.800,1.3535,3000,0,0,100,0),
(82688200,2,5002.400,-2710.400,1461.070,0.0000,0,0,0,100,0),
(82688200,3,5002.400,-2710.400,1461.070,0.0000,7000,0,0,100,0),
(82688200,4,5002.930,-2708.000,1460.800,0.0000,0,0,0,100,0),
(82688200,5,5002.400,-2710.400,1461.070,0.0000,0,0,0,100,0),
(82688200,6,5002.400,-2710.400,1461.070,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Hyjal Roc (42658) guid 8268823, Mount Hyjal: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268823;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268823;
DELETE FROM `waypoint_data` WHERE `id`=82688230;

-- generated (replace if real data turns up): Hyjal Roc (42658) guid 8268826, Mount Hyjal: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268826;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268826;
DELETE FROM `waypoint_data` WHERE `id`=82688260;

-- generated (replace if real data turns up): Hyjal Screecher (42659) guid 8268846, Mount Hyjal: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268846;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268846;
DELETE FROM `waypoint_data` WHERE `id`=82688460;

-- generated (replace if real data turns up): Hyjal Darkhawk (42660) guid 8268094, Mount Hyjal: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268094;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268094;
DELETE FROM `waypoint_data` WHERE `id`=82680940;

-- generated (replace if real data turns up): Hyjal Darkhawk (42660) guid 8268096, Mount Hyjal: pauses 5 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82680960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82680960,1,4989.920,-2825.760,1504.830,3.4933,6000,0,0,100,0),
(82680960,2,4992.100,-2824.960,1505.070,0.3517,5000,0,0,100,0),
(82680960,3,4989.920,-2825.760,1504.830,0.0000,0,0,0,100,0),
(82680960,4,4992.100,-2824.960,1505.070,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Hyjal Darkhawk (42660) guid 8268101, Mount Hyjal: pauses 7 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82681010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82681010,1,4850.520,-2845.430,1469.330,3.8180,5000,0,0,100,0),
(82681010,2,4851.990,-2844.250,1469.870,0.0000,0,0,0,100,0),
(82681010,3,4850.930,-2842.130,1469.870,2.0344,7000,0,0,100,0),
(82681010,4,4850.520,-2845.430,1469.330,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Hyjal Owl (42663) guid 8268905, Mount Hyjal: pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82689050;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82689050,1,4864.000,-2748.270,1479.470,2.6817,8000,0,0,100,0),
(82689050,2,4865.070,-2748.800,1479.470,0.0000,0,0,0,100,0),
(82689050,3,4865.070,-2749.600,1479.470,0.0000,0,0,0,100,0),
(82689050,4,4864.520,-2750.010,1479.470,3.7822,8000,0,0,100,0),
(82689050,5,4862.930,-2748.800,1479.470,0.0000,0,0,0,100,0),
(82689050,6,4864.000,-2748.270,1479.470,0.0000,0,0,0,100,0),
(82689050,7,4865.070,-2748.800,1479.470,0.0000,0,0,0,100,0),
(82689050,8,4865.070,-2749.600,1479.470,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Hyjal Owl (42663) guid 8268907, Mount Hyjal: pauses 4 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82689070;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82689070,1,4993.330,-2798.670,1465.870,1.8534,5000,0,0,100,0),
(82689070,2,4993.870,-2800.530,1465.870,0.0000,0,0,0,100,0),
(82689070,3,4991.470,-2800.530,1465.870,3.1416,4000,0,0,100,0),
(82689070,4,4992.000,-2798.930,1465.870,0.0000,0,0,0,100,0),
(82689070,5,4993.330,-2798.670,1465.870,0.0000,0,0,0,100,0),
(82689070,6,4993.870,-2800.530,1465.870,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Hyjal Huntress (42664) guid 8268865, Mount Hyjal: pauses 8 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82688650;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82688650,1,5024.270,-2729.600,1489.600,0.0000,5000,0,0,100,0),
(82688650,2,5024.270,-2729.600,1489.600,0.0000,0,0,0,100,0),
(82688650,3,5024.270,-2730.670,1489.330,4.7124,8000,0,0,100,0),
(82688650,4,5024.270,-2729.600,1489.600,0.0000,0,0,0,100,0),
(82688650,5,5024.270,-2729.600,1489.600,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Highperch Wind Rider (47485) guid 210722, Thousand Needles: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=210722;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210722;
DELETE FROM `waypoint_data` WHERE `id`=2107220;

-- generated (replace if real data turns up): Highperch Wind Rider (47485) guid 210734, Thousand Needles: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=210734;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210734;
DELETE FROM `waypoint_data` WHERE `id`=2107340;

-- generated (replace if real data turns up): Highperch Wind Rider (47485) guid 210834, Thousand Needles: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=210834;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210834;
DELETE FROM `waypoint_data` WHERE `id`=2108340;

-- generated (replace if real data turns up): Highperch Wind Rider (47485) guid 210877, Thousand Needles: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=210877;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210877;
DELETE FROM `waypoint_data` WHERE `id`=2108770;

-- generated (replace if real data turns up): Myzerian (48428) guid 9563788, Uldum: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563788;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563788;
DELETE FROM `waypoint_data` WHERE `id`=95637880;

-- generated (replace if real data turns up): Spirit of Malorne (52401) guid 8271651, Mount Hyjal: pauses 7 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82716510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82716510,1,4589.070,-2700.640,1140.800,2.1505,8000,0,0,100,0),
(82716510,2,4589.620,-2701.480,1141.160,5.2921,7000,0,0,100,0),
(82716510,3,4589.620,-2701.480,1140.810,0.0000,0,0,0,100,0),
(82716510,4,4589.620,-2701.480,1140.810,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Alpine Songbird (52595) guid 8270340, Mount Hyjal: points 1.7 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8270340;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270340;
DELETE FROM `waypoint_data` WHERE `id`=82703400;

-- generated (replace if real data turns up): Forest Owl (52596) guid 8270452, Mount Hyjal: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8270452;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270452;
DELETE FROM `waypoint_data` WHERE `id`=82704520;

-- generated (replace if real data turns up): Forest Owl (52596) guid 8270458, Mount Hyjal: pauses 6 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82704580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82704580,1,4864.000,-1627.940,1312.980,1.5708,6000,0,0,100,0),
(82704580,2,4864.000,-1639.430,1312.840,4.7124,6000,0,0,100,0),
(82704580,3,4864.000,-1627.940,1312.980,0.0000,0,0,0,100,0),
(82704580,4,4864.000,-1639.430,1312.840,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Forest Owl (52596) guid 8270470, Mount Hyjal: pauses 6 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=82704700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82704700,1,5205.730,-1309.100,1379.260,3.0142,3000,0,0,100,0),
(82704700,2,5218.070,-1310.680,1391.990,6.1558,6000,0,0,100,0);

-- generated (replace if real data turns up): Forest Owl (52596) guid 8270476, Mount Hyjal: points 0.0 yd apart: stands instead of shuffling
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8270476;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270476;
DELETE FROM `waypoint_data` WHERE `id`=82704760;

-- generated (replace if real data turns up): Essence of Doubt (53516) guid 9564643, Uldum: pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95646430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95646430,1,-11230.000,284.180,629.750,4.3186,3000,0,0,100,0),
(95646430,2,-11218.500,311.860,629.750,1.1770,8000,0,0,100,0);

-- generated (replace if real data turns up): Essence of Doubt (53516) guid 9564645, Uldum: pauses 4 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95646450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95646450,1,-11230.000,284.180,629.750,4.3186,6000,0,0,100,0),
(95646450,2,-11218.500,311.860,629.750,1.1770,4000,0,0,100,0);

-- generated (replace if real data turns up): Essence of Doubt (53516) guid 9564646, Uldum: pauses 7 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95646460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95646460,1,-11229.400,284.740,629.750,4.3428,4000,0,0,100,0),
(95646460,2,-11218.600,312.620,629.750,1.2012,7000,0,0,100,0);

-- generated (replace if real data turns up): Shadowclaw (2175) guid 8487009, Darkshore: spawn moved 94 yd onto its own path (point 13)
UPDATE `creature` SET `position_x`=6655.860,`position_y`=320.140,`position_z`=12.110 WHERE `guid`=8487009;

-- generated (replace if real data turns up): Nal'taszar (4066) guid 9781109, Stonetalon Mountains: spawn moved 7227 yd onto its own path (point 84)
UPDATE `creature` SET `position_x`=6814.430,`position_y`=-3970.600,`position_z`=685.980 WHERE `guid`=9781109;

-- generated (replace if real data turns up): Murderous Blisterpaw (8208) guid 9781036, Tanaris: spawn moved 93 yd onto its own path (point 31)
UPDATE `creature` SET `position_x`=-7136.300,`position_y`=-3500.270,`position_z`=9.662 WHERE `guid`=9781036;

-- generated (replace if real data turns up): Branch Snapper (10641) guid 9563136, Ashenvale: spawn moved 34 yd onto its own path (point 22)
UPDATE `creature` SET `position_x`=2944.000,`position_y`=-1002.670,`position_z`=199.170 WHERE `guid`=9563136;

-- generated (replace if real data turns up): Time Watcher (19918) guid 175218, Tanaris: spawn moved 68 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=-8474.350,`position_y`=-4426.270,`position_z`=-84.540 WHERE `guid`=175218;

-- generated (replace if real data turns up): Time Watcher (19918) guid 175356, Tanaris: spawn moved 99 yd onto its own path (point 3)
UPDATE `creature` SET `position_x`=-8352.720,`position_y`=-4437.330,`position_z`=-94.000 WHERE `guid`=175356;

-- generated (replace if real data turns up): Marine Anderson (24842) guid 9711509, Dustwallow Marsh: spawn moved 6233 yd onto its own path (point 6)
UPDATE `creature` SET `position_x`=26.410,`position_y`=0.000,`position_z`=43.130 WHERE `guid`=9711509;

-- generated (replace if real data turns up): Azuregos (36676) guid 9563442, Azshara: spawn moved 148 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=4715.020,`position_y`=-7074.930,`position_z`=96.490 WHERE `guid`=9563442;

-- generated (replace if real data turns up): Omusa's Spirit (37759) guid 9563497, Southern Barrens: spawn moved 85 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=-2382.530,`position_y`=-1880.930,`position_z`=96.017 WHERE `guid`=9563497;

-- generated (replace if real data turns up): Pack of Juvenile Bloodpetals (38214) guid 8368546, Un'Goro Crater: spawn moved 112 yd onto its own path (point 2)
UPDATE `creature` SET `position_x`=-6945.820,`position_y`=-2220.770,`position_z`=-272.247 WHERE `guid`=8368546;

-- generated (replace if real data turns up): Emerald Drake (40780) guid 8271451, Mount Hyjal: spawn moved 85 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=4073.910,`position_y`=-4019.290,`position_z`=971.610 WHERE `guid`=8271451;

-- generated (replace if real data turns up): Druid of the Talon (41008) guid 8268881, Mount Hyjal: spawn moved 66 yd onto its own path (point 10)
UPDATE `creature` SET `position_x`=4966.280,`position_y`=-2736.730,`position_z`=1433.160 WHERE `guid`=8268881;

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269012, Mount Hyjal: spawn moved 33 yd onto its own path (point 10)
UPDATE `creature` SET `position_x`=4926.790,`position_y`=-2689.670,`position_z`=1516.770 WHERE `guid`=8269012;

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269108, Mount Hyjal: spawn moved 31 yd onto its own path (point 5)
UPDATE `creature` SET `position_x`=4855.990,`position_y`=-2697.530,`position_z`=1473.400 WHERE `guid`=8269108;

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269113, Mount Hyjal: spawn moved 36 yd onto its own path (point 6)
UPDATE `creature` SET `position_x`=4869.340,`position_y`=-2778.450,`position_z`=1516.670 WHERE `guid`=8269113;

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269115, Mount Hyjal: spawn moved 36 yd onto its own path (point 4)
UPDATE `creature` SET `position_x`=4947.170,`position_y`=-2694.470,`position_z`=1480.590 WHERE `guid`=8269115;

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269116, Mount Hyjal: spawn moved 33 yd onto its own path (point 4)
UPDATE `creature` SET `position_x`=4892.740,`position_y`=-2649.430,`position_z`=1455.090 WHERE `guid`=8269116;

-- generated (replace if real data turns up): Sethria's Hatchling (41981) guid 8267929, Mount Hyjal: spawn moved 41 yd onto its own path (point 5)
UPDATE `creature` SET `position_x`=3852.690,`position_y`=-2274.190,`position_z`=1159.930 WHERE `guid`=8267929;

-- generated (replace if real data turns up): Goblin Siegeworker (42650) guid 9712634, Kalimdor: spawn moved 9632 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=2491.320,`position_y`=-4816.080,`position_z`=142.982 WHERE `guid`=9712634;

-- generated (replace if real data turns up): Highperch Wind Rider (47485) guid 210764, Thousand Needles: spawn moved 58 yd onto its own path (point 2)
UPDATE `creature` SET `position_x`=-4939.910,`position_y`=-909.650,`position_z`=62.950 WHERE `guid`=210764;

-- generated (replace if real data turns up): Essence of Doubt (53516) guid 9564648, Uldum: spawn moved 35 yd onto its own path (point 7)
UPDATE `creature` SET `position_x`=-11261.000,`position_y`=277.680,`position_z`=629.770 WHERE `guid`=9564648;

-- generated (replace if real data turns up): Essence of Doubt (53516) guid 9714869, Uldum: spawn moved 62 yd onto its own path (point 2)
UPDATE `creature` SET `position_x`=-11229.400,`position_y`=284.740,`position_z`=629.750 WHERE `guid`=9714869;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 140326, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (140326,9564260);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(140326,140326,0,0,2,0,0),
(140326,9564260,4.8,157,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564260;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564260;
DELETE FROM `waypoint_data` WHERE `id`=95642600;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 140327, Orgrimmar: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (140327,161617,9564107);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(140327,140327,0,0,2,0,0),
(140327,161617,2.0,139,2,0,0),
(140327,9564107,2.0,224,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=161617;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161617;
DELETE FROM `waypoint_data` WHERE `id`=1616170;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564107;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564107;
DELETE FROM `waypoint_data` WHERE `id`=95641070;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 140336, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (140336,161616);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(140336,140336,0,0,2,0,0),
(140336,161616,2.0,237,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=161616;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161616;
DELETE FROM `waypoint_data` WHERE `id`=1616160;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 140340, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (140340,9563617);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(140340,140340,0,0,2,0,0),
(140340,9563617,2.5,155,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563617;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563617;
DELETE FROM `waypoint_data` WHERE `id`=95636170;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 140417, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (140417,161566);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(140417,140417,0,0,2,0,0),
(140417,161566,2.0,11,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=161566;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161566;
DELETE FROM `waypoint_data` WHERE `id`=1615660;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 140425, Orgrimmar: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (140425,161581,9563621);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(140425,140425,0,0,2,0,0),
(140425,161581,2.0,359,2,0,0),
(140425,9563621,2.0,299,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=161581;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161581;
DELETE FROM `waypoint_data` WHERE `id`=1615810;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563621;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563621;
DELETE FROM `waypoint_data` WHERE `id`=95636210;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 140439, Orgrimmar: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (140439,9563620,9563618,9563619,9563622);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(140439,140439,0,0,2,0,0),
(140439,9563620,2.0,252,2,0,0),
(140439,9563618,4.0,222,2,0,0),
(140439,9563619,3.1,232,2,0,0),
(140439,9563622,2.1,257,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563620;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563620;
DELETE FROM `waypoint_data` WHERE `id`=95636200;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563618;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563618;
DELETE FROM `waypoint_data` WHERE `id`=95636180;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563619;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563619;
DELETE FROM `waypoint_data` WHERE `id`=95636190;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563622;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563622;
DELETE FROM `waypoint_data` WHERE `id`=95636220;

-- generated (replace if real data turns up): White Chicken (44338) guid 140586, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (140586,162052);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(140586,140586,0,0,2,0,0),
(140586,162052,4.8,13,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=162052;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162052;
DELETE FROM `waypoint_data` WHERE `id`=1620520;

-- generated (replace if real data turns up): Sen'jin Watcher (3297) guid 141922, Durotar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (141922,141926);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(141922,141922,0,0,2,0,0),
(141922,141926,5.8,135,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=141926;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=141926;
DELETE FROM `waypoint_data` WHERE `id`=1419260;

-- generated (replace if real data turns up): Bloodtalon Hatchling (37960) guid 142172, Echo Isles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (142172,142174);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(142172,142172,0,0,2,0,0),
(142172,142174,4.1,228,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=142174;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=142174;
DELETE FROM `waypoint_data` WHERE `id`=1421740;

-- generated (replace if real data turns up): Azure Iron Ore (40995) guid 148540, Stonetalon Mountains: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (148540,148557,148956);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(148540,148540,0,0,2,0,0),
(148540,148557,2.0,232,2,0,0),
(148540,148956,3.9,234,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=148557;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148557;
DELETE FROM `waypoint_data` WHERE `id`=1485570;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=148956;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148956;
DELETE FROM `waypoint_data` WHERE `id`=1489560;

-- generated (replace if real data turns up): Landquaker Kodo (37555) guid 154026, Southern Barrens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (154026,154028);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(154026,154026,0,0,2,0,0),
(154026,154028,5.9,147,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=154028;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=154028;
DELETE FROM `waypoint_data` WHERE `id`=1540280;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161072, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161072,9564103);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161072,161072,0,0,2,0,0),
(161072,9564103,5.1,247,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564103;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564103;
DELETE FROM `waypoint_data` WHERE `id`=95641030;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161192, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161192,9564106);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161192,161192,0,0,2,0,0),
(161192,9564106,2.0,69,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564106;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564106;
DELETE FROM `waypoint_data` WHERE `id`=95641060;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161267, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161267,9563623);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161267,161267,0,0,2,0,0),
(161267,9563623,3.3,192,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563623;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563623;
DELETE FROM `waypoint_data` WHERE `id`=95636230;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161348, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161348,9563624);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161348,161348,0,0,2,0,0),
(161348,9563624,2.0,89,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563624;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563624;
DELETE FROM `waypoint_data` WHERE `id`=95636240;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161562, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161562,9564265);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161562,161562,0,0,2,0,0),
(161562,9564265,4.9,182,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564265;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564265;
DELETE FROM `waypoint_data` WHERE `id`=95642650;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161569, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161569,9564270);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161569,161569,0,0,2,0,0),
(161569,9564270,3.4,243,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564270;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564270;
DELETE FROM `waypoint_data` WHERE `id`=95642700;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 161584, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161584,9564280);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161584,161584,0,0,2,0,0),
(161584,9564280,2.0,132,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564280;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564280;
DELETE FROM `waypoint_data` WHERE `id`=95642800;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 161596, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161596,9564264);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161596,161596,0,0,2,0,0),
(161596,9564264,2.0,290,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564264;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564264;
DELETE FROM `waypoint_data` WHERE `id`=95642640;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 161647, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161647,9564259);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161647,161647,0,0,2,0,0),
(161647,9564259,4.7,343,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564259;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564259;
DELETE FROM `waypoint_data` WHERE `id`=95642590;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161649, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161649,161661);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161649,161649,0,0,2,0,0),
(161649,161661,5.7,56,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=161661;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161661;
DELETE FROM `waypoint_data` WHERE `id`=1616610;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161720, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161720,161723);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161720,161720,0,0,2,0,0),
(161720,161723,4.5,294,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=161723;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161723;
DELETE FROM `waypoint_data` WHERE `id`=1617230;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161755, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161755,9563627);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161755,161755,0,0,2,0,0),
(161755,9563627,4.6,276,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563627;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563627;
DELETE FROM `waypoint_data` WHERE `id`=95636270;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161807, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161807,9783917);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161807,161807,0,0,2,0,0),
(161807,9783917,4.1,274,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783917;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783917;
DELETE FROM `waypoint_data` WHERE `id`=97839170;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161869, Orgrimmar: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161869,161872,9563628);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161869,161869,0,0,2,0,0),
(161869,161872,4.8,79,2,0,0),
(161869,9563628,4.0,63,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=161872;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161872;
DELETE FROM `waypoint_data` WHERE `id`=1618720;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563628;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563628;
DELETE FROM `waypoint_data` WHERE `id`=95636280;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 161981, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161981,9564277);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161981,161981,0,0,2,0,0),
(161981,9564277,5.2,309,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564277;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564277;
DELETE FROM `waypoint_data` WHERE `id`=95642770;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161982, Orgrimmar: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (161982,9564100,9564252);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(161982,161982,0,0,2,0,0),
(161982,9564100,3.6,321,2,0,0),
(161982,9564252,3.0,318,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564100;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564100;
DELETE FROM `waypoint_data` WHERE `id`=95641000;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564252;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564252;
DELETE FROM `waypoint_data` WHERE `id`=95642520;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 162030, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (162030,9564108);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(162030,162030,0,0,2,0,0),
(162030,9564108,4.8,126,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564108;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564108;
DELETE FROM `waypoint_data` WHERE `id`=95641080;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 162045, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (162045,9564098);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(162045,162045,0,0,2,0,0),
(162045,9564098,2.0,325,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564098;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564098;
DELETE FROM `waypoint_data` WHERE `id`=95640980;

-- generated (replace if real data turns up): Blackmaw Warrior (36013) guid 164392, Azshara: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (164392,9712043);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(164392,164392,0,0,2,0,0),
(164392,9712043,4.9,181,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9712043;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9712043;
DELETE FROM `waypoint_data` WHERE `id`=97120430;

-- generated (replace if real data turns up): Time Watcher (19918) guid 175735, Tanaris: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (175735,176029);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(175735,175735,0,0,2,0,0),
(175735,176029,2.0,181,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=176029;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=176029;
DELETE FROM `waypoint_data` WHERE `id`=1760290;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182730, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182730,9783990,182731);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182730,182730,0,0,2,0,0),
(182730,9783990,2.1,180,2,0,0),
(182730,182731,4.0,270,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783990;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783990;
DELETE FROM `waypoint_data` WHERE `id`=97839900;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182731;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182731;
DELETE FROM `waypoint_data` WHERE `id`=1827310;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182745, Uldum: 7 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182745,9783981,182748,182749,182755,9563925,9563926);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182745,182745,0,0,2,0,0),
(182745,9783981,2.0,358,2,0,0),
(182745,182748,3.6,1,2,0,0),
(182745,182749,4.0,91,2,0,0),
(182745,182755,5.4,49,2,0,0),
(182745,9563925,4.9,132,2,0,0),
(182745,9563926,3.0,186,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783981;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783981;
DELETE FROM `waypoint_data` WHERE `id`=97839810;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182748;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182748;
DELETE FROM `waypoint_data` WHERE `id`=1827480;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182749;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182749;
DELETE FROM `waypoint_data` WHERE `id`=1827490;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182755;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182755;
DELETE FROM `waypoint_data` WHERE `id`=1827550;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563925;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563925;
DELETE FROM `waypoint_data` WHERE `id`=95639250;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563926;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563926;
DELETE FROM `waypoint_data` WHERE `id`=95639260;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182747, Uldum: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182747,182754,9783989,9563843,182757,182750);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182747,182747,0,0,2,0,0),
(182747,182754,3.8,3,2,0,0),
(182747,9783989,2.6,7,2,0,0),
(182747,9563843,5.4,177,2,0,0),
(182747,182757,5.6,49,2,0,0),
(182747,182750,4.1,94,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182754;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182754;
DELETE FROM `waypoint_data` WHERE `id`=1827540;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783989;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783989;
DELETE FROM `waypoint_data` WHERE `id`=97839890;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563843;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563843;
DELETE FROM `waypoint_data` WHERE `id`=95638430;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182757;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182757;
DELETE FROM `waypoint_data` WHERE `id`=1827570;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182750;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182750;
DELETE FROM `waypoint_data` WHERE `id`=1827500;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182751, Uldum: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182751,9563928,9783980,9563924,9563927);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182751,182751,0,0,2,0,0),
(182751,9563928,5.5,316,2,0,0),
(182751,9783980,4.0,79,2,0,0),
(182751,9563924,2.0,21,2,0,0),
(182751,9563927,3.4,269,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563928;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563928;
DELETE FROM `waypoint_data` WHERE `id`=95639280;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783980;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783980;
DELETE FROM `waypoint_data` WHERE `id`=97839800;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563924;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563924;
DELETE FROM `waypoint_data` WHERE `id`=95639240;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563927;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563927;
DELETE FROM `waypoint_data` WHERE `id`=95639270;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182753, Uldum: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182753,9783988,182759,9563846);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182753,182753,0,0,2,0,0),
(182753,9783988,2.8,6,2,0,0),
(182753,182759,4.0,2,2,0,0),
(182753,9563846,5.0,177,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783988;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783988;
DELETE FROM `waypoint_data` WHERE `id`=97839880;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182759;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182759;
DELETE FROM `waypoint_data` WHERE `id`=1827590;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563846;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563846;
DELETE FROM `waypoint_data` WHERE `id`=95638460;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182761, Uldum: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182761,9783985,9563871,182763,9563873);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182761,182761,0,0,2,0,0),
(182761,9783985,3.7,52,2,0,0),
(182761,9563871,2.0,93,2,0,0),
(182761,182763,4.0,184,2,0,0),
(182761,9563873,4.5,155,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783985;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783985;
DELETE FROM `waypoint_data` WHERE `id`=97839850;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563871;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563871;
DELETE FROM `waypoint_data` WHERE `id`=95638710;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182763;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182763;
DELETE FROM `waypoint_data` WHERE `id`=1827630;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563873;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563873;
DELETE FROM `waypoint_data` WHERE `id`=95638730;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182765, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182765,9563872);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182765,182765,0,0,2,0,0),
(182765,9563872,2.2,94,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563872;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563872;
DELETE FROM `waypoint_data` WHERE `id`=95638720;

-- generated (replace if real data turns up): Schnottz Elite Infantryman (48631) guid 182767, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182767,9563823);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182767,182767,0,0,2,0,0),
(182767,9563823,5.2,187,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563823;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563823;
DELETE FROM `waypoint_data` WHERE `id`=95638230;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182769, Uldum: 13 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182769,9784006,182770,9563835,9563836,182777,182778,9784007,182774,9563861,9563831,9563832,9563834);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182769,182769,0,0,2,0,0),
(182769,9784006,4.2,253,2,0,0),
(182769,182770,4.2,304,2,0,0),
(182769,9563835,3.7,219,2,0,0),
(182769,9563836,6.0,219,2,0,0),
(182769,182777,3.9,4,2,0,0),
(182769,182778,4.2,357,2,0,0),
(182769,9784007,4.2,110,2,0,0),
(182769,182774,4.1,94,2,0,0),
(182769,9563861,4.9,55,2,0,0),
(182769,9563831,5.3,182,2,0,0),
(182769,9563832,4.7,56,2,0,0),
(182769,9563834,2.3,359,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784006;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784006;
DELETE FROM `waypoint_data` WHERE `id`=97840060;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182770;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182770;
DELETE FROM `waypoint_data` WHERE `id`=1827700;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563835;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563835;
DELETE FROM `waypoint_data` WHERE `id`=95638350;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563836;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563836;
DELETE FROM `waypoint_data` WHERE `id`=95638360;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182777;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182777;
DELETE FROM `waypoint_data` WHERE `id`=1827770;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182778;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182778;
DELETE FROM `waypoint_data` WHERE `id`=1827780;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784007;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784007;
DELETE FROM `waypoint_data` WHERE `id`=97840070;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182774;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182774;
DELETE FROM `waypoint_data` WHERE `id`=1827740;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563861;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563861;
DELETE FROM `waypoint_data` WHERE `id`=95638610;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563831;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563831;
DELETE FROM `waypoint_data` WHERE `id`=95638310;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563832;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563832;
DELETE FROM `waypoint_data` WHERE `id`=95638320;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563834;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563834;
DELETE FROM `waypoint_data` WHERE `id`=95638340;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182781, Uldum: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182781,9563955,9563863,9563956);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182781,182781,0,0,2,0,0),
(182781,9563955,2.0,76,2,0,0),
(182781,9563863,3.7,159,2,0,0),
(182781,9563956,4.2,145,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563955;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563955;
DELETE FROM `waypoint_data` WHERE `id`=95639550;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563863;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563863;
DELETE FROM `waypoint_data` WHERE `id`=95638630;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563956;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563956;
DELETE FROM `waypoint_data` WHERE `id`=95639560;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182784, Uldum: 12 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182784,9563838,9783999,9783987,182785,182787,182788,9563811,9563812,9563939,9563837,9563944);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182784,182784,0,0,2,0,0),
(182784,9563838,5.9,223,2,0,0),
(182784,9783999,2.0,242,2,0,0),
(182784,9783987,3.1,360,2,0,0),
(182784,182785,4.0,270,2,0,0),
(182784,182787,3.6,360,2,0,0),
(182784,182788,5.4,313,2,0,0),
(182784,9563811,2.0,347,2,0,0),
(182784,9563812,4.2,289,2,0,0),
(182784,9563939,2.0,219,2,0,0),
(182784,9563837,4.3,180,2,0,0),
(182784,9563944,4.2,188,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563838;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563838;
DELETE FROM `waypoint_data` WHERE `id`=95638380;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783999;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783999;
DELETE FROM `waypoint_data` WHERE `id`=97839990;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783987;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783987;
DELETE FROM `waypoint_data` WHERE `id`=97839870;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182785;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182785;
DELETE FROM `waypoint_data` WHERE `id`=1827850;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182787;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182787;
DELETE FROM `waypoint_data` WHERE `id`=1827870;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182788;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182788;
DELETE FROM `waypoint_data` WHERE `id`=1827880;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563811;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563811;
DELETE FROM `waypoint_data` WHERE `id`=95638110;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563812;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563812;
DELETE FROM `waypoint_data` WHERE `id`=95638120;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563939;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563939;
DELETE FROM `waypoint_data` WHERE `id`=95639390;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563837;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563837;
DELETE FROM `waypoint_data` WHERE `id`=95638370;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563944;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563944;
DELETE FROM `waypoint_data` WHERE `id`=95639440;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182786, Uldum: 7 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182786,9563813,9563839,9563943,9563945,9563946,182789);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182786,182786,0,0,2,0,0),
(182786,9563813,2.0,0,2,0,0),
(182786,9563839,4.3,180,2,0,0),
(182786,9563943,2.0,215,2,0,0),
(182786,9563945,5.7,142,2,0,0),
(182786,9563946,4.6,187,2,0,0),
(182786,182789,3.6,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563813;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563813;
DELETE FROM `waypoint_data` WHERE `id`=95638130;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563839;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563839;
DELETE FROM `waypoint_data` WHERE `id`=95638390;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563943;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563943;
DELETE FROM `waypoint_data` WHERE `id`=95639430;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563945;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563945;
DELETE FROM `waypoint_data` WHERE `id`=95639450;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563946;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563946;
DELETE FROM `waypoint_data` WHERE `id`=95639460;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182789;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182789;
DELETE FROM `waypoint_data` WHERE `id`=1827890;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182790, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182790,9563809);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182790,182790,0,0,2,0,0),
(182790,9563809,4.6,117,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563809;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563809;
DELETE FROM `waypoint_data` WHERE `id`=95638090;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182800, Uldum: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182800,9783996,9783970,9783969,182802);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182800,182800,0,0,2,0,0),
(182800,9783996,2.0,188,2,0,0),
(182800,9783970,2.3,358,2,0,0),
(182800,9783969,4.8,180,2,0,0),
(182800,182802,4.0,89,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783996;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783996;
DELETE FROM `waypoint_data` WHERE `id`=97839960;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783970;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783970;
DELETE FROM `waypoint_data` WHERE `id`=97839700;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783969;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783969;
DELETE FROM `waypoint_data` WHERE `id`=97839690;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182802;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182802;
DELETE FROM `waypoint_data` WHERE `id`=1828020;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182807, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182807,9711516,9783995);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182807,182807,0,0,2,0,0),
(182807,9711516,4.8,180,2,0,0),
(182807,9783995,2.0,181,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9711516;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711516;
DELETE FROM `waypoint_data` WHERE `id`=97115160;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783995;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783995;
DELETE FROM `waypoint_data` WHERE `id`=97839950;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182813, Uldum: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182813,182821,9783976,182816,182818);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182813,182813,0,0,2,0,0),
(182813,182821,5.4,48,2,0,0),
(182813,9783976,2.0,0,2,0,0),
(182813,182816,3.6,0,2,0,0),
(182813,182818,4.0,90,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182821;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182821;
DELETE FROM `waypoint_data` WHERE `id`=1828210;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783976;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783976;
DELETE FROM `waypoint_data` WHERE `id`=97839760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182816;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182816;
DELETE FROM `waypoint_data` WHERE `id`=1828160;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182818;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182818;
DELETE FROM `waypoint_data` WHERE `id`=1828180;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182817, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182817,182822);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182817,182817,0,0,2,0,0),
(182817,182822,4.1,116,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182822;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182822;
DELETE FROM `waypoint_data` WHERE `id`=1828220;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 182823, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182823,9783975,9563959);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182823,182823,0,0,2,0,0),
(182823,9783975,2.0,359,2,0,0),
(182823,9563959,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783975;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783975;
DELETE FROM `waypoint_data` WHERE `id`=97839750;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563959;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563959;
DELETE FROM `waypoint_data` WHERE `id`=95639590;

-- generated (replace if real data turns up): Schnottz Elite Infantryman (48631) guid 182824, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (182824,182827);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(182824,182824,0,0,2,0,0),
(182824,182827,5.4,132,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=182827;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182827;
DELETE FROM `waypoint_data` WHERE `id`=1828270;

-- generated (replace if real data turns up): Sheep (1933) guid 183052, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (183052,183057);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(183052,183052,0,0,2,0,0),
(183052,183057,5.4,77,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=183057;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183057;
DELETE FROM `waypoint_data` WHERE `id`=1830570;

-- generated (replace if real data turns up): Bloodsnarl Hyena (45353) guid 183094, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (183094,9712792);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(183094,183094,0,0,2,0,0),
(183094,9712792,4.1,228,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9712792;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9712792;
DELETE FROM `waypoint_data` WHERE `id`=97127920;

-- generated (replace if real data turns up): Sheep (1933) guid 183105, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (183105,183106);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(183105,183105,0,0,2,0,0),
(183105,183106,2.8,21,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=183106;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183106;
DELETE FROM `waypoint_data` WHERE `id`=1831060;

-- generated (replace if real data turns up): Sheep (1933) guid 183107, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (183107,183108);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(183107,183107,0,0,2,0,0),
(183107,183108,2.0,146,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=183108;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183108;
DELETE FROM `waypoint_data` WHERE `id`=1831080;

-- generated (replace if real data turns up): Neferset Denizen (48267) guid 183312, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (183312,9563781);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(183312,183312,0,0,2,0,0),
(183312,9563781,2.0,236,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563781;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563781;
DELETE FROM `waypoint_data` WHERE `id`=95637810;

-- generated (replace if real data turns up): Hive'Regal Slavemaker (11733) guid 183649, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (183649,183653);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(183649,183649,0,0,2,0,0),
(183649,183653,3.1,274,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=183653;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183653;
DELETE FROM `waypoint_data` WHERE `id`=1836530;

-- generated (replace if real data turns up): Beetle (15475) guid 183650, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (183650,9563160);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(183650,183650,0,0,2,0,0),
(183650,9563160,2.7,229,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563160;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563160;
DELETE FROM `waypoint_data` WHERE `id`=95631600;

-- generated (replace if real data turns up): Carrion Bird (51760) guid 184808, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (184808,9564621);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(184808,184808,0,0,2,0,0),
(184808,9564621,5.4,340,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564621;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564621;
DELETE FROM `waypoint_data` WHERE `id`=95646210;

-- generated (replace if real data turns up): Cursed Surveyor (47014) guid 185060, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (185060,9713256);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(185060,185060,0,0,2,0,0),
(185060,9713256,4.0,224,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9713256;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9713256;
DELETE FROM `waypoint_data` WHERE `id`=97132560;

-- generated (replace if real data turns up): Tide Crawler Hatchling (32936) guid 187940, Darkshore: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (187940,187941);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(187940,187940,0,0,2,0,0),
(187940,187941,3.4,165,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=187941;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=187941;
DELETE FROM `waypoint_data` WHERE `id`=1879410;

-- generated (replace if real data turns up): Tide Crawler Hatchling (32936) guid 187946, Darkshore: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (187946,187947);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(187946,187946,0,0,2,0,0),
(187946,187947,2.0,217,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=187947;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=187947;
DELETE FROM `waypoint_data` WHERE `id`=1879470;

-- generated (replace if real data turns up): Scorpid Cliffcrawler (48130) guid 213273, Thousand Needles: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (213273,9713494);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(213273,213273,0,0,2,0,0),
(213273,9713494,4.2,182,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9713494;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9713494;
DELETE FROM `waypoint_data` WHERE `id`=97134940;

-- generated (replace if real data turns up): Dave's Industrial Light and Magic Bunny (Medium)(Sessile) (38821) guid 8267254, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8267254,8267256);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8267254,8267254,0,0,2,0,0),
(8267254,8267256,5.3,14,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8267256;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267256;
DELETE FROM `waypoint_data` WHERE `id`=82672560;

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8268983, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8268983,8268994);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8268983,8268983,0,0,2,0,0),
(8268983,8268994,3.9,344,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8268994;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268994;
DELETE FROM `waypoint_data` WHERE `id`=82689940;

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269100, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269100,8269105);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269100,8269100,0,0,2,0,0),
(8269100,8269105,3.8,259,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269105;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269105;
DELETE FROM `waypoint_data` WHERE `id`=82691050;

-- generated (replace if real data turns up): Twilight Proveditor (39436) guid 8269165, Mount Hyjal: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269165,8269203,8269202,8269201);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269165,8269165,0,0,2,0,0),
(8269165,8269203,5.9,65,2,0,0),
(8269165,8269202,2.0,114,2,0,0),
(8269165,8269201,5.6,185,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269203;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269203;
DELETE FROM `waypoint_data` WHERE `id`=82692030;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269202;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269202;
DELETE FROM `waypoint_data` WHERE `id`=82692020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269201;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269201;
DELETE FROM `waypoint_data` WHERE `id`=82692010;

-- generated (replace if real data turns up): Twilight Proveditor (39436) guid 8269172, Mount Hyjal: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269172,8269208,8269209,8269226,8269227);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269172,8269172,0,0,2,0,0),
(8269172,8269208,2.0,195,2,0,0),
(8269172,8269209,5.4,115,2,0,0),
(8269172,8269226,2.0,205,2,0,0),
(8269172,8269227,5.2,112,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269208;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269208;
DELETE FROM `waypoint_data` WHERE `id`=82692080;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269209;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269209;
DELETE FROM `waypoint_data` WHERE `id`=82692090;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269226;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269226;
DELETE FROM `waypoint_data` WHERE `id`=82692260;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269227;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269227;
DELETE FROM `waypoint_data` WHERE `id`=82692270;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269187, Mount Hyjal: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269187,8269198,8269199,8269200);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269187,8269187,0,0,2,0,0),
(8269187,8269198,2.0,108,2,0,0),
(8269187,8269199,2.0,87,2,0,0),
(8269187,8269200,2.7,100,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269198;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269198;
DELETE FROM `waypoint_data` WHERE `id`=82691980;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269199;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269199;
DELETE FROM `waypoint_data` WHERE `id`=82691990;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269200;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269200;
DELETE FROM `waypoint_data` WHERE `id`=82692000;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269189, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269189,8269204);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269189,8269189,0,0,2,0,0),
(8269189,8269204,5.1,19,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269204;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269204;
DELETE FROM `waypoint_data` WHERE `id`=82692040;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269190, Mount Hyjal: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269190,8269207,8269225,8269196);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269190,8269190,0,0,2,0,0),
(8269190,8269207,5.3,22,2,0,0),
(8269190,8269225,5.7,20,2,0,0),
(8269190,8269196,2.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269207;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269207;
DELETE FROM `waypoint_data` WHERE `id`=82692070;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269225;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269225;
DELETE FROM `waypoint_data` WHERE `id`=82692250;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269196;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269196;
DELETE FROM `waypoint_data` WHERE `id`=82691960;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269191, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269191,8269210);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269191,8269191,0,0,2,0,0),
(8269191,8269210,5.4,22,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269210;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269210;
DELETE FROM `waypoint_data` WHERE `id`=82692100;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269192, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269192,8269213);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269192,8269192,0,0,2,0,0),
(8269192,8269213,5.3,23,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269213;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269213;
DELETE FROM `waypoint_data` WHERE `id`=82692130;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269194, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269194,8269219);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269194,8269194,0,0,2,0,0),
(8269194,8269219,5.4,23,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269219;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269219;
DELETE FROM `waypoint_data` WHERE `id`=82692190;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269195, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269195,8269222);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269195,8269195,0,0,2,0,0),
(8269195,8269222,5.0,17,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269222;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269222;
DELETE FROM `waypoint_data` WHERE `id`=82692220;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269197, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269197,8269228);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269197,8269197,0,0,2,0,0),
(8269197,8269228,5.3,23,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269228;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269228;
DELETE FROM `waypoint_data` WHERE `id`=82692280;

-- generated (replace if real data turns up): Twilight Slave (39431) guid 8269205, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269205,8269206);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269205,8269205,0,0,2,0,0),
(8269205,8269206,5.3,131,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269206;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269206;
DELETE FROM `waypoint_data` WHERE `id`=82692060;

-- generated (replace if real data turns up): Twilight Slave (39431) guid 8269211, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269211,8269212);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269211,8269211,0,0,2,0,0),
(8269211,8269212,5.3,113,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269212;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269212;
DELETE FROM `waypoint_data` WHERE `id`=82692120;

-- generated (replace if real data turns up): Twilight Slave (39431) guid 8269214, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269214,8269215);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269214,8269214,0,0,2,0,0),
(8269214,8269215,5.4,113,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269215;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269215;
DELETE FROM `waypoint_data` WHERE `id`=82692150;

-- generated (replace if real data turns up): Twilight Slave (39431) guid 8269216, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269216,8269217);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269216,8269216,0,0,2,0,0),
(8269216,8269217,5.6,32,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269217;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269217;
DELETE FROM `waypoint_data` WHERE `id`=82692170;

-- generated (replace if real data turns up): Twilight Slave (39431) guid 8269220, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269220,8269221);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269220,8269220,0,0,2,0,0),
(8269220,8269221,5.4,113,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269221;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269221;
DELETE FROM `waypoint_data` WHERE `id`=82692210;

-- generated (replace if real data turns up): Twilight Slave (39431) guid 8269223, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269223,8269224);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269223,8269223,0,0,2,0,0),
(8269223,8269224,5.2,129,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269224;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269224;
DELETE FROM `waypoint_data` WHERE `id`=82692240;

-- generated (replace if real data turns up): Twilight Slave (39431) guid 8269229, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8269229,8269230);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8269229,8269229,0,0,2,0,0),
(8269229,8269230,5.4,112,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8269230;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269230;
DELETE FROM `waypoint_data` WHERE `id`=82692300;

-- generated (replace if real data turns up): Hyjal Warden (53823) guid 8270053, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8270053,8270055);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8270053,8270053,0,0,2,0,0),
(8270053,8270055,4.0,225,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8270055;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270055;
DELETE FROM `waypoint_data` WHERE `id`=82700550;

-- generated (replace if real data turns up): Hyjal Warden (53823) guid 8270054, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8270054,8270056);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8270054,8270054,0,0,2,0,0),
(8270054,8270056,4.0,315,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8270056;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270056;
DELETE FROM `waypoint_data` WHERE `id`=82700560;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271054, Mount Hyjal: 8 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271054,8271071,8271089,8271130,8271154,8271188,8271239,8271252);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271054,8271054,0,0,2,0,0),
(8271054,8271071,2.0,180,2,0,0),
(8271054,8271089,2.0,180,2,0,0),
(8271054,8271130,2.0,180,2,0,0),
(8271054,8271154,2.0,180,2,0,0),
(8271054,8271188,2.0,90,2,0,0),
(8271054,8271239,2.0,180,2,0,0),
(8271054,8271252,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271071;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271071;
DELETE FROM `waypoint_data` WHERE `id`=82710710;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271089;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271089;
DELETE FROM `waypoint_data` WHERE `id`=82710890;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271130;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271130;
DELETE FROM `waypoint_data` WHERE `id`=82711300;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271154;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271154;
DELETE FROM `waypoint_data` WHERE `id`=82711540;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271188;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271188;
DELETE FROM `waypoint_data` WHERE `id`=82711880;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271239;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271239;
DELETE FROM `waypoint_data` WHERE `id`=82712390;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271252;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271252;
DELETE FROM `waypoint_data` WHERE `id`=82712520;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271056, Mount Hyjal: 8 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271056,8271074,8271091,8271103,8271113,8271178,8271222,8271306);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271056,8271056,0,0,2,0,0),
(8271056,8271074,2.0,180,2,0,0),
(8271056,8271091,2.0,0,2,0,0),
(8271056,8271103,2.0,0,2,0,0),
(8271056,8271113,2.0,180,2,0,0),
(8271056,8271178,2.0,0,2,0,0),
(8271056,8271222,2.0,180,2,0,0),
(8271056,8271306,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271074;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271074;
DELETE FROM `waypoint_data` WHERE `id`=82710740;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271091;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271091;
DELETE FROM `waypoint_data` WHERE `id`=82710910;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271103;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271103;
DELETE FROM `waypoint_data` WHERE `id`=82711030;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271113;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271113;
DELETE FROM `waypoint_data` WHERE `id`=82711130;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271178;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271178;
DELETE FROM `waypoint_data` WHERE `id`=82711780;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271222;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271222;
DELETE FROM `waypoint_data` WHERE `id`=82712220;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271306;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271306;
DELETE FROM `waypoint_data` WHERE `id`=82713060;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271057, Mount Hyjal: 8 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271057,8271125,8271151,8271238,8271261,8271264,8271280,8271304);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271057,8271057,0,0,2,0,0),
(8271057,8271125,2.0,333,2,0,0),
(8271057,8271151,2.0,333,2,0,0),
(8271057,8271238,2.0,333,2,0,0),
(8271057,8271261,2.0,333,2,0,0),
(8271057,8271264,2.0,333,2,0,0),
(8271057,8271280,2.0,333,2,0,0),
(8271057,8271304,2.0,333,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271125;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271125;
DELETE FROM `waypoint_data` WHERE `id`=82711250;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271151;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271151;
DELETE FROM `waypoint_data` WHERE `id`=82711510;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271238;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271238;
DELETE FROM `waypoint_data` WHERE `id`=82712380;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271261;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271261;
DELETE FROM `waypoint_data` WHERE `id`=82712610;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271264;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271264;
DELETE FROM `waypoint_data` WHERE `id`=82712640;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271280;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271280;
DELETE FROM `waypoint_data` WHERE `id`=82712800;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271304;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271304;
DELETE FROM `waypoint_data` WHERE `id`=82713040;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271062, Mount Hyjal: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271062,8271076,8271121,8271155,8271172,8271289);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271062,8271062,0,0,2,0,0),
(8271062,8271076,2.0,180,2,0,0),
(8271062,8271121,2.0,180,2,0,0),
(8271062,8271155,2.0,180,2,0,0),
(8271062,8271172,2.0,180,2,0,0),
(8271062,8271289,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271076;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271076;
DELETE FROM `waypoint_data` WHERE `id`=82710760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271121;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271121;
DELETE FROM `waypoint_data` WHERE `id`=82711210;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271155;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271155;
DELETE FROM `waypoint_data` WHERE `id`=82711550;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271172;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271172;
DELETE FROM `waypoint_data` WHERE `id`=82711720;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271289;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271289;
DELETE FROM `waypoint_data` WHERE `id`=82712890;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271064, Mount Hyjal: 9 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271064,8271108,8271165,8271202,8271227,8271230,8271256,8271330,8271365);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271064,8271064,0,0,2,0,0),
(8271064,8271108,2.0,180,2,0,0),
(8271064,8271165,2.0,90,2,0,0),
(8271064,8271202,2.0,180,2,0,0),
(8271064,8271227,2.0,180,2,0,0),
(8271064,8271230,2.0,180,2,0,0),
(8271064,8271256,2.0,180,2,0,0),
(8271064,8271330,2.0,90,2,0,0),
(8271064,8271365,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271108;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271108;
DELETE FROM `waypoint_data` WHERE `id`=82711080;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271165;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271165;
DELETE FROM `waypoint_data` WHERE `id`=82711650;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271202;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271202;
DELETE FROM `waypoint_data` WHERE `id`=82712020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271227;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271227;
DELETE FROM `waypoint_data` WHERE `id`=82712270;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271230;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271230;
DELETE FROM `waypoint_data` WHERE `id`=82712300;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271256;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271256;
DELETE FROM `waypoint_data` WHERE `id`=82712560;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271330;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271330;
DELETE FROM `waypoint_data` WHERE `id`=82713300;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271365;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271365;
DELETE FROM `waypoint_data` WHERE `id`=82713650;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271065, Mount Hyjal: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271065,8271107,8271152,8271182,8271240,8271367);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271065,8271065,0,0,2,0,0),
(8271065,8271107,2.0,90,2,0,0),
(8271065,8271152,2.0,90,2,0,0),
(8271065,8271182,2.0,180,2,0,0),
(8271065,8271240,2.0,90,2,0,0),
(8271065,8271367,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271107;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271107;
DELETE FROM `waypoint_data` WHERE `id`=82711070;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271152;
DELETE FROM `waypoint_data` WHERE `id`=82711520;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271182;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271182;
DELETE FROM `waypoint_data` WHERE `id`=82711820;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271240;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271240;
DELETE FROM `waypoint_data` WHERE `id`=82712400;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271367;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271367;
DELETE FROM `waypoint_data` WHERE `id`=82713670;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271069, Mount Hyjal: 9 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271069,8271110,8271128,8271235,8271262,8271276,8271287,8271296,8271300);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271069,8271069,0,0,2,0,0),
(8271069,8271110,2.0,180,2,0,0),
(8271069,8271128,2.0,0,2,0,0),
(8271069,8271235,2.0,180,2,0,0),
(8271069,8271262,2.0,180,2,0,0),
(8271069,8271276,2.0,0,2,0,0),
(8271069,8271287,2.0,0,2,0,0),
(8271069,8271296,2.0,0,2,0,0),
(8271069,8271300,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271110;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271110;
DELETE FROM `waypoint_data` WHERE `id`=82711100;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271128;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271128;
DELETE FROM `waypoint_data` WHERE `id`=82711280;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271235;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271235;
DELETE FROM `waypoint_data` WHERE `id`=82712350;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271262;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271262;
DELETE FROM `waypoint_data` WHERE `id`=82712620;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271276;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271276;
DELETE FROM `waypoint_data` WHERE `id`=82712760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271287;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271287;
DELETE FROM `waypoint_data` WHERE `id`=82712870;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271296;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271296;
DELETE FROM `waypoint_data` WHERE `id`=82712960;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271300;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271300;
DELETE FROM `waypoint_data` WHERE `id`=82713000;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271080, Mount Hyjal: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271080,8271094,8271123,8271164,8271251,8271363);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271080,8271080,0,0,2,0,0),
(8271080,8271094,2.0,180,2,0,0),
(8271080,8271123,2.0,180,2,0,0),
(8271080,8271164,2.0,180,2,0,0),
(8271080,8271251,2.0,180,2,0,0),
(8271080,8271363,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271094;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271094;
DELETE FROM `waypoint_data` WHERE `id`=82710940;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271123;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271123;
DELETE FROM `waypoint_data` WHERE `id`=82711230;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271164;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271164;
DELETE FROM `waypoint_data` WHERE `id`=82711640;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271251;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271251;
DELETE FROM `waypoint_data` WHERE `id`=82712510;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271363;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271363;
DELETE FROM `waypoint_data` WHERE `id`=82713630;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271092, Mount Hyjal: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271092,8271102,8271129,8271179,8271232,8271281);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271092,8271092,0,0,2,0,0),
(8271092,8271102,2.0,180,2,0,0),
(8271092,8271129,2.0,180,2,0,0),
(8271092,8271179,2.0,180,2,0,0),
(8271092,8271232,2.0,270,2,0,0),
(8271092,8271281,2.0,270,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271102;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271102;
DELETE FROM `waypoint_data` WHERE `id`=82711020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271129;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271129;
DELETE FROM `waypoint_data` WHERE `id`=82711290;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271179;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271179;
DELETE FROM `waypoint_data` WHERE `id`=82711790;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271232;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271232;
DELETE FROM `waypoint_data` WHERE `id`=82712320;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271281;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271281;
DELETE FROM `waypoint_data` WHERE `id`=82712810;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271097, Mount Hyjal: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271097,8271114,8271171,8271195,8271258,8271266);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271097,8271097,0,0,2,0,0),
(8271097,8271114,2.0,180,2,0,0),
(8271097,8271171,2.0,180,2,0,0),
(8271097,8271195,2.0,180,2,0,0),
(8271097,8271258,2.0,180,2,0,0),
(8271097,8271266,2.0,90,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271114;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271114;
DELETE FROM `waypoint_data` WHERE `id`=82711140;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271171;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271171;
DELETE FROM `waypoint_data` WHERE `id`=82711710;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271195;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271195;
DELETE FROM `waypoint_data` WHERE `id`=82711950;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271258;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271258;
DELETE FROM `waypoint_data` WHERE `id`=82712580;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271266;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271266;
DELETE FROM `waypoint_data` WHERE `id`=82712660;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271101, Mount Hyjal: 6 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271101,8271241,8271272,8271297,8271332,8271368);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271101,8271101,0,0,2,0,0),
(8271101,8271241,2.0,180,2,0,0),
(8271101,8271272,2.0,0,2,0,0),
(8271101,8271297,2.0,180,2,0,0),
(8271101,8271332,2.0,0,2,0,0),
(8271101,8271368,2.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271241;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271241;
DELETE FROM `waypoint_data` WHERE `id`=82712410;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271272;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271272;
DELETE FROM `waypoint_data` WHERE `id`=82712720;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271297;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271297;
DELETE FROM `waypoint_data` WHERE `id`=82712970;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271332;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271332;
DELETE FROM `waypoint_data` WHERE `id`=82713320;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271368;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271368;
DELETE FROM `waypoint_data` WHERE `id`=82713680;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271211, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271211,8271337);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271211,8271211,0,0,2,0,0),
(8271211,8271337,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271337;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271337;
DELETE FROM `waypoint_data` WHERE `id`=82713370;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271318, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271318,8271327);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271318,8271318,0,0,2,0,0),
(8271318,8271327,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271327;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271327;
DELETE FROM `waypoint_data` WHERE `id`=82713270;

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271343, Mount Hyjal: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8271343,8271351);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8271343,8271343,0,0,2,0,0),
(8271343,8271351,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8271351;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271351;
DELETE FROM `waypoint_data` WHERE `id`=82713510;

-- generated (replace if real data turns up): Nijel's Point Guard (8151) guid 8288465, Desolace: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8288465,8288466);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8288465,8288465,0,0,2,0,0),
(8288465,8288466,5.0,191,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8288466;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8288466;
DELETE FROM `waypoint_data` WHERE `id`=82884660;

-- generated (replace if real data turns up): Warpwood Moss Flayer (7100) guid 8327026, Felwood: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8327026,8327786);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8327026,8327026,0,0,2,0,0),
(8327026,8327786,4.0,70,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8327786;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327786;
DELETE FROM `waypoint_data` WHERE `id`=83277860;

-- generated (replace if real data turns up): Warpwood Moss Flayer (7100) guid 8327036, Felwood: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8327036,8327790);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8327036,8327036,0,0,2,0,0),
(8327036,8327790,4.8,345,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8327790;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327790;
DELETE FROM `waypoint_data` WHERE `id`=83277900;

-- generated (replace if real data turns up): Tainted Cockroach (10017) guid 8327175, Felwood: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8327175,8327176);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8327175,8327175,0,0,2,0,0),
(8327175,8327176,2.0,286,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8327176;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327176;
DELETE FROM `waypoint_data` WHERE `id`=83271760;

-- generated (replace if real data turns up): Talonbranch Wisp (48454) guid 8328036, Felwood: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8328036,8328063,8328058);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8328036,8328036,0,0,2,0,0),
(8328036,8328063,2.0,152,2,0,0),
(8328036,8328058,2.0,324,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8328063;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8328063;
DELETE FROM `waypoint_data` WHERE `id`=83280630;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8328058;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8328058;
DELETE FROM `waypoint_data` WHERE `id`=83280580;

-- generated (replace if real data turns up): Talonbranch Wisp (48454) guid 8328044, Felwood: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8328044,8328056,8328061);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8328044,8328044,0,0,2,0,0),
(8328044,8328056,2.4,51,2,0,0),
(8328044,8328061,3.6,65,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8328056;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8328056;
DELETE FROM `waypoint_data` WHERE `id`=83280560;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8328061;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8328061;
DELETE FROM `waypoint_data` WHERE `id`=83280610;

-- generated (replace if real data turns up): Hive'Zora Wasp (11727) guid 8347100, Silithus: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8347100,8347101);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8347100,8347100,0,0,2,0,0),
(8347100,8347101,4.3,137,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8347101;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347101;
DELETE FROM `waypoint_data` WHERE `id`=83471010;

-- generated (replace if real data turns up): Vile Spray (32928) guid 8487269, Darkshore: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (8487269,8487270);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(8487269,8487269,0,0,2,0,0),
(8487269,8487270,2.0,179,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=8487270;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8487270;
DELETE FROM `waypoint_data` WHERE `id`=84872700;

-- generated (replace if real data turns up): Minion of Omen (15466) guid 9520369, Moonglade: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9520369,9520395);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9520369,9520369,0,0,2,0,0),
(9520369,9520395,4.8,312,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9520395;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9520395;
DELETE FROM `waypoint_data` WHERE `id`=95203950;

-- generated (replace if real data turns up): Minion of Omen (15466) guid 9520375, Moonglade: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9520375,9520382);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9520375,9520375,0,0,2,0,0),
(9520375,9520382,2.5,236,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9520382;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9520382;
DELETE FROM `waypoint_data` WHERE `id`=95203820;

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521531, Ashenvale: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9521531,9521561);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9521531,9521531,0,0,2,0,0),
(9521531,9521561,2.0,312,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9521561;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521561;
DELETE FROM `waypoint_data` WHERE `id`=95215610;

-- generated (replace if real data turns up): Toad (1420) guid 9562762, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9562762,9562763);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9562762,9562762,0,0,2,0,0),
(9562762,9562763,4.1,1,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9562763;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562763;
DELETE FROM `waypoint_data` WHERE `id`=95627630;

-- generated (replace if real data turns up): Lizzarik (3658) guid 9562944, Northern Barrens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9562944,9562945);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9562944,9562944,0,0,2,0,0),
(9562944,9562945,2.4,262,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9562945;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562945;
DELETE FROM `waypoint_data` WHERE `id`=95629450;

-- generated (replace if real data turns up): Theramore Guard (4979) guid 9563029, Dustwallow Marsh: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563029,9563030);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563029,9563029,0,0,2,0,0),
(9563029,9563030,2.8,119,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563030;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563030;
DELETE FROM `waypoint_data` WHERE `id`=95630300;

-- generated (replace if real data turns up): Horde Orphan (14499) guid 9563145, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563145,9563146);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563145,9563145,0,0,2,0,0),
(9563145,9563146,2.9,171,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563146;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563146;
DELETE FROM `waypoint_data` WHERE `id`=95631460;

-- generated (replace if real data turns up): Silverwing Elite (14715) guid 9563147, Ashenvale: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563147,9563148,9563149);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563147,9563147,0,0,2,0,0),
(9563147,9563148,4.5,31,2,0,0),
(9563147,9563149,2.1,212,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563148;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563148;
DELETE FROM `waypoint_data` WHERE `id`=95631480;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563149;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563149;
DELETE FROM `waypoint_data` WHERE `id`=95631490;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563270, Northern Barrens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563270,9563297);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563270,9563270,0,0,2,0,0),
(9563270,9563297,3.2,179,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563297;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563297;
DELETE FROM `waypoint_data` WHERE `id`=95632970;

-- generated (replace if real data turns up): Invisible Stalker (Walk 5, Run 14) (34641) guid 9563320, Northern Barrens: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563320,9563326);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563320,9563320,0,0,2,0,0),
(9563320,9563326,4.6,33,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563326;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563326;
DELETE FROM `waypoint_data` WHERE `id`=95633260;

-- generated (replace if real data turns up): Krom'gar Marauder (41360) guid 9563575, Stonetalon Mountains: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563575,9563577,9563576);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563575,9563575,0,0,2,0,0),
(9563575,9563577,6.0,45,2,0,0),
(9563575,9563576,3.0,45,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563577;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563577;
DELETE FROM `waypoint_data` WHERE `id`=95635770;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563576;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563576;
DELETE FROM `waypoint_data` WHERE `id`=95635760;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 9563625, Orgrimmar: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563625,9563629,9563626);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563625,9563625,0,0,2,0,0),
(9563625,9563629,2.0,117,2,0,0),
(9563625,9563626,2.0,117,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563629;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563629;
DELETE FROM `waypoint_data` WHERE `id`=95636290;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563626;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563626;
DELETE FROM `waypoint_data` WHERE `id`=95636260;

-- generated (replace if real data turns up): Schnottz Rifleman (47067) guid 9563732, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563732,9563736,9563737);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563732,9563732,0,0,2,0,0),
(9563732,9563736,5.3,129,2,0,0),
(9563732,9563737,5.7,80,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563736;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563736;
DELETE FROM `waypoint_data` WHERE `id`=95637360;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563737;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563737;
DELETE FROM `waypoint_data` WHERE `id`=95637370;

-- generated (replace if real data turns up): Schnottz Rifleman (47067) guid 9563735, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563735,9563740);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563735,9563735,0,0,2,0,0),
(9563735,9563740,5.7,225,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563740;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563740;
DELETE FROM `waypoint_data` WHERE `id`=95637400;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563800, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563800,9563859,9713703);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563800,9563800,0,0,2,0,0),
(9563800,9563859,2.0,112,2,0,0),
(9563800,9713703,5.3,122,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563859;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563859;
DELETE FROM `waypoint_data` WHERE `id`=95638590;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9713703;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9713703;
DELETE FROM `waypoint_data` WHERE `id`=97137030;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563801, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563801,9563822,9713699);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563801,9563801,0,0,2,0,0),
(9563801,9563822,4.0,270,2,0,0),
(9563801,9713699,4.0,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563822;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563822;
DELETE FROM `waypoint_data` WHERE `id`=95638220;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9713699;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9713699;
DELETE FROM `waypoint_data` WHERE `id`=97136990;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563804, Uldum: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563804,9563862,9563805,9563860,9563954);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563804,9563804,0,0,2,0,0),
(9563804,9563862,2.0,54,2,0,0),
(9563804,9563805,4.3,149,2,0,0),
(9563804,9563860,3.3,161,2,0,0),
(9563804,9563954,2.0,168,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563862;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563862;
DELETE FROM `waypoint_data` WHERE `id`=95638620;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563805;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563805;
DELETE FROM `waypoint_data` WHERE `id`=95638050;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563860;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563860;
DELETE FROM `waypoint_data` WHERE `id`=95638600;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563954;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563954;
DELETE FROM `waypoint_data` WHERE `id`=95639540;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563810, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563810,9783977);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563810,9563810,0,0,2,0,0),
(9563810,9783977,4.1,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783977;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783977;
DELETE FROM `waypoint_data` WHERE `id`=97839770;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563814, Uldum: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563814,9711522,9563818,9563816,9563817);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563814,9563814,0,0,2,0,0),
(9563814,9711522,4.0,113,2,0,0),
(9563814,9563818,4.0,203,2,0,0),
(9563814,9563816,4.1,293,2,0,0),
(9563814,9563817,5.6,248,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9711522;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711522;
DELETE FROM `waypoint_data` WHERE `id`=97115220;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563818;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563818;
DELETE FROM `waypoint_data` WHERE `id`=95638180;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563816;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563816;
DELETE FROM `waypoint_data` WHERE `id`=95638160;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563817;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563817;
DELETE FROM `waypoint_data` WHERE `id`=95638170;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563815, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563815,9563820,9711521);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563815,9563815,0,0,2,0,0),
(9563815,9563820,3.9,293,2,0,0),
(9563815,9711521,4.0,113,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563820;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563820;
DELETE FROM `waypoint_data` WHERE `id`=95638200;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9711521;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711521;
DELETE FROM `waypoint_data` WHERE `id`=97115210;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563821, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563821,9713698,9783979);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563821,9563821,0,0,2,0,0),
(9563821,9713698,5.4,48,2,0,0),
(9563821,9783979,2.5,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9713698;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9713698;
DELETE FROM `waypoint_data` WHERE `id`=97136980;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783979;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783979;
DELETE FROM `waypoint_data` WHERE `id`=97839790;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563824, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563824,9563833);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563824,9563824,0,0,2,0,0),
(9563824,9563833,4.9,34,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563833;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563833;
DELETE FROM `waypoint_data` WHERE `id`=95638330;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563825, Uldum: 10 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563825,9784005,9784004,9783974,9563827,9563884,9784003,9783973,9783982,9563826);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563825,9563825,0,0,2,0,0),
(9563825,9784005,4.2,286,2,0,0),
(9563825,9784004,4.9,259,2,0,0),
(9563825,9783974,5.4,312,2,0,0),
(9563825,9563827,4.0,271,2,0,0),
(9563825,9563884,4.8,237,2,0,0),
(9563825,9784003,3.7,62,2,0,0),
(9563825,9783973,5.4,48,2,0,0),
(9563825,9783982,4.8,139,2,0,0),
(9563825,9563826,4.0,89,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784005;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784005;
DELETE FROM `waypoint_data` WHERE `id`=97840050;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784004;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784004;
DELETE FROM `waypoint_data` WHERE `id`=97840040;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783974;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783974;
DELETE FROM `waypoint_data` WHERE `id`=97839740;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563827;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563827;
DELETE FROM `waypoint_data` WHERE `id`=95638270;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563884;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563884;
DELETE FROM `waypoint_data` WHERE `id`=95638840;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784003;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784003;
DELETE FROM `waypoint_data` WHERE `id`=97840030;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783973;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783973;
DELETE FROM `waypoint_data` WHERE `id`=97839730;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783982;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783982;
DELETE FROM `waypoint_data` WHERE `id`=97839820;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563826;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563826;
DELETE FROM `waypoint_data` WHERE `id`=95638260;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563828, Uldum: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563828,9563829,9563851,9563854);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563828,9563828,0,0,2,0,0),
(9563828,9563829,4.0,90,2,0,0),
(9563828,9563851,5.7,45,2,0,0),
(9563828,9563854,4.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563829;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563829;
DELETE FROM `waypoint_data` WHERE `id`=95638290;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563851;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563851;
DELETE FROM `waypoint_data` WHERE `id`=95638510;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563854;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563854;
DELETE FROM `waypoint_data` WHERE `id`=95638540;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563830, Uldum: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563830,9783997,9783978,9563853);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563830,9563830,0,0,2,0,0),
(9563830,9783997,2.0,183,2,0,0),
(9563830,9783978,2.6,176,2,0,0),
(9563830,9563853,4.0,0,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783997;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783997;
DELETE FROM `waypoint_data` WHERE `id`=97839970;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783978;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783978;
DELETE FROM `waypoint_data` WHERE `id`=97839780;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563853;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563853;
DELETE FROM `waypoint_data` WHERE `id`=95638530;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563840, Uldum: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563840,9563841,9563947,9563948);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563840,9563840,0,0,2,0,0),
(9563840,9563841,4.2,263,2,0,0),
(9563840,9563947,2.0,249,2,0,0),
(9563840,9563948,4.2,261,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563841;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563841;
DELETE FROM `waypoint_data` WHERE `id`=95638410;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563947;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563947;
DELETE FROM `waypoint_data` WHERE `id`=95639470;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563948;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563948;
DELETE FROM `waypoint_data` WHERE `id`=95639480;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563842, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563842,9563949);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563842,9563842,0,0,2,0,0),
(9563842,9563949,2.0,240,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563949;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563949;
DELETE FROM `waypoint_data` WHERE `id`=95639490;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563844, Uldum: 5 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563844,9563856,9783983,9563845,9563855);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563844,9563844,0,0,2,0,0),
(9563844,9563856,5.6,225,2,0,0),
(9563844,9783983,4.1,160,2,0,0),
(9563844,9563845,5.6,135,2,0,0),
(9563844,9563855,4.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563856;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563856;
DELETE FROM `waypoint_data` WHERE `id`=95638560;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783983;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783983;
DELETE FROM `waypoint_data` WHERE `id`=97839830;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563845;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563845;
DELETE FROM `waypoint_data` WHERE `id`=95638450;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563855;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563855;
DELETE FROM `waypoint_data` WHERE `id`=95638550;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563847, Uldum: 8 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563847,9784002,9783993,9783992,9563941,9563848,9563849,9784001);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563847,9563847,0,0,2,0,0),
(9563847,9784002,4.6,136,2,0,0),
(9563847,9783993,5.0,126,2,0,0),
(9563847,9783992,5.1,232,2,0,0),
(9563847,9563941,4.6,190,2,0,0),
(9563847,9563848,4.1,77,2,0,0),
(9563847,9563849,4.1,283,2,0,0),
(9563847,9784001,5.5,239,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784002;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784002;
DELETE FROM `waypoint_data` WHERE `id`=97840020;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783993;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783993;
DELETE FROM `waypoint_data` WHERE `id`=97839930;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783992;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783992;
DELETE FROM `waypoint_data` WHERE `id`=97839920;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563941;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563941;
DELETE FROM `waypoint_data` WHERE `id`=95639410;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563848;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563848;
DELETE FROM `waypoint_data` WHERE `id`=95638480;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563849;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563849;
DELETE FROM `waypoint_data` WHERE `id`=95638490;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784001;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784001;
DELETE FROM `waypoint_data` WHERE `id`=97840010;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563857, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563857,9563883,9563885);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563857,9563857,0,0,2,0,0),
(9563857,9563883,2.0,180,2,0,0),
(9563857,9563885,2.8,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563883;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563883;
DELETE FROM `waypoint_data` WHERE `id`=95638830;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563885;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563885;
DELETE FROM `waypoint_data` WHERE `id`=95638850;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563874, Uldum: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563874,9563876,9563878,9563880);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563874,9563874,0,0,2,0,0),
(9563874,9563876,5.7,43,2,0,0),
(9563874,9563878,4.0,84,2,0,0),
(9563874,9563880,3.7,179,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563876;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563876;
DELETE FROM `waypoint_data` WHERE `id`=95638760;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563878;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563878;
DELETE FROM `waypoint_data` WHERE `id`=95638780;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563880;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563880;
DELETE FROM `waypoint_data` WHERE `id`=95638800;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563881, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563881,9713704,9711530);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563881,9563881,0,0,2,0,0),
(9563881,9713704,4.1,257,2,0,0),
(9563881,9711530,4.1,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9713704;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9713704;
DELETE FROM `waypoint_data` WHERE `id`=97137040;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9711530;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711530;
DELETE FROM `waypoint_data` WHERE `id`=97115300;

-- generated (replace if real data turns up): Schnottz Elite Infantryman (48631) guid 9563889, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563889,9711525);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563889,9563889,0,0,2,0,0),
(9563889,9711525,4.7,278,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9711525;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711525;
DELETE FROM `waypoint_data` WHERE `id`=97115250;

-- generated (replace if real data turns up): Schnottz Elite Infantryman (48631) guid 9563891, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563891,9563940);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563891,9563891,0,0,2,0,0),
(9563891,9563940,5.0,251,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563940;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563940;
DELETE FROM `waypoint_data` WHERE `id`=95639400;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563920, Uldum: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563920,9563921,9563923,9563929);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563920,9563920,0,0,2,0,0),
(9563920,9563921,4.0,270,2,0,0),
(9563920,9563923,3.9,181,2,0,0),
(9563920,9563929,5.6,226,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563921;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563921;
DELETE FROM `waypoint_data` WHERE `id`=95639210;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563923;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563923;
DELETE FROM `waypoint_data` WHERE `id`=95639230;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563929;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563929;
DELETE FROM `waypoint_data` WHERE `id`=95639290;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563922, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563922,9563930);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563922,9563922,0,0,2,0,0),
(9563922,9563930,3.9,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563930;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563930;
DELETE FROM `waypoint_data` WHERE `id`=95639300;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563931, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563931,9563951);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563931,9563931,0,0,2,0,0),
(9563931,9563951,4.0,272,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563951;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563951;
DELETE FROM `waypoint_data` WHERE `id`=95639510;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563934, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563934,9563936,9563937);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563934,9563934,0,0,2,0,0),
(9563934,9563936,4.2,72,2,0,0),
(9563934,9563937,3.7,182,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563936;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563936;
DELETE FROM `waypoint_data` WHERE `id`=95639360;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563937;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563937;
DELETE FROM `waypoint_data` WHERE `id`=95639370;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563957, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563957,9563960,9563961);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563957,9563957,0,0,2,0,0),
(9563957,9563960,5.5,40,2,0,0),
(9563957,9563961,3.8,87,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563960;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563960;
DELETE FROM `waypoint_data` WHERE `id`=95639600;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563961;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563961;
DELETE FROM `waypoint_data` WHERE `id`=95639610;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563962, Uldum: 4 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563962,9563963,9563966,9563965);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563962,9563962,0,0,2,0,0),
(9563962,9563963,4.1,103,2,0,0),
(9563962,9563966,5.4,48,2,0,0),
(9563962,9563965,3.6,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563963;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563963;
DELETE FROM `waypoint_data` WHERE `id`=95639630;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563966;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563966;
DELETE FROM `waypoint_data` WHERE `id`=95639660;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563965;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563965;
DELETE FROM `waypoint_data` WHERE `id`=95639650;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563964, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563964,9563967);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563964,9563964,0,0,2,0,0),
(9563964,9563967,3.6,360,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563967;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563967;
DELETE FROM `waypoint_data` WHERE `id`=95639670;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563968, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9563968,9563969);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9563968,9563968,0,0,2,0,0),
(9563968,9563969,3.9,88,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9563969;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563969;
DELETE FROM `waypoint_data` WHERE `id`=95639690;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 9564154, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564154,9564155,9564156);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564154,9564154,0,0,2,0,0),
(9564154,9564155,2.3,35,2,0,0),
(9564154,9564156,2.0,247,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564155;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564155;
DELETE FROM `waypoint_data` WHERE `id`=95641550;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564156;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564156;
DELETE FROM `waypoint_data` WHERE `id`=95641560;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 9564159, Uldum: 3 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564159,9564160,9564161);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564159,9564159,0,0,2,0,0),
(9564159,9564160,2.0,260,2,0,0),
(9564159,9564161,4.3,226,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564160;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564160;
DELETE FROM `waypoint_data` WHERE `id`=95641600;
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564161;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564161;
DELETE FROM `waypoint_data` WHERE `id`=95641610;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 9564247, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564247,9564274);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564247,9564247,0,0,2,0,0),
(9564247,9564274,3.1,355,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564274;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564274;
DELETE FROM `waypoint_data` WHERE `id`=95642740;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 9564248, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564248,9564255);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564248,9564248,0,0,2,0,0),
(9564248,9564255,2.5,290,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564255;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564255;
DELETE FROM `waypoint_data` WHERE `id`=95642550;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 9564251, Orgrimmar: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564251,9564276);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564251,9564251,0,0,2,0,0),
(9564251,9564276,2.4,337,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564276;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564276;
DELETE FROM `waypoint_data` WHERE `id`=95642760;

-- generated (replace if real data turns up): Oasis Moth (50496) guid 9564439, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564439,9564616);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564439,9564439,0,0,2,0,0),
(9564439,9564616,2.7,217,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564616;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564616;
DELETE FROM `waypoint_data` WHERE `id`=95646160;

-- generated (replace if real data turns up): Oasis Moth (50496) guid 9564441, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9564441,9564442);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9564441,9564441,0,0,2,0,0),
(9564441,9564442,2.2,260,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9564442;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564442;
DELETE FROM `waypoint_data` WHERE `id`=95644420;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9711518, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9711518,9783998);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9711518,9711518,0,0,2,0,0),
(9711518,9783998,2.0,280,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9783998;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783998;
DELETE FROM `waypoint_data` WHERE `id`=97839980;

-- generated (replace if real data turns up): Azurous (10202) guid 9781091, Winterspring: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9781091,9784152);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9781091,9781091,0,0,2,0,0),
(9781091,9784152,2.0,180,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784152;
DELETE FROM `waypoint_data` WHERE `id`=97841520;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9784000, Uldum: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9784000,9784009);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9784000,9784000,0,0,2,0,0),
(9784000,9784009,5.7,352,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9784009;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9784009;
DELETE FROM `waypoint_data` WHERE `id`=97840090;
