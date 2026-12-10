-- Made-up patrols for ground creatures whose own paths could not be repaired (tools/pathaudit/replatrol.py)
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Energized Geode (43254) guid 227913, Deepholm: made-up patrol: a 14 yd loop around its spawn on the navmesh (its own path could not be repaired)
DELETE FROM `waypoint_data` WHERE `id`=2279130;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2279130,1,1227.790,277.330,-71.190,4.1208,7000,0,0,100,0),
(2279130,2,1216.000,259.780,-69.350,0.0000,0,0,0,100,0),
(2279130,3,1232.650,248.420,-68.080,0.9598,7000,0,0,100,0),
(2279130,4,1244.010,264.640,-74.150,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Lakeshire Guard (51921) guid 9562716, Eastern Kingdoms: made-up patrol: a 14 yd loop around its spawn on the navmesh (its own path could not be repaired)
DELETE FROM `waypoint_data` WHERE `id`=95627160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95627160,1,-9177.680,-2195.920,65.700,1.2836,6000,0,0,100,0),
(95627160,2,-9172.630,-2178.820,66.720,0.0000,0,0,0,100,0),
(95627160,3,-9190.530,-2172.760,64.050,4.4055,4000,0,0,100,0),
(95627160,4,-9196.390,-2191.250,64.050,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Meshlok the Harvester (12237) guid 203506, Maraudon: made-up patrol: a 8 yd loop around its spawn on the navmesh (its own path could not be repaired)
DELETE FROM `waypoint_data` WHERE `id`=2035060;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2035060,1,720.800,-89.450,-56.360,1.8209,6000,0,0,100,0),
(2035060,2,718.930,-82.130,-56.660,0.0000,0,0,0,100,0),
(2035060,3,710.670,-82.930,-56.660,4.7124,7000,0,0,100,0),
(2035060,4,710.670,-89.450,-56.470,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Cavern Shambler (12224) guid 8304002, Maraudon: its path could not be repaired and no loop fits around its spawn: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8304002;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8304002;
DELETE FROM `waypoint_data` WHERE `id`=83040020;

-- generated (replace if real data turns up): Firecaller Radison (2192) guid 8487001, Kalimdor: its path could not be repaired and no loop fits around its spawn: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8487001;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8487001;
DELETE FROM `waypoint_data` WHERE `id`=84870010;

-- generated (replace if real data turns up): Burning Blade Felsworn (4666) guid 8287458, Kalimdor: made-up patrol: a 14 yd loop around its spawn on the navmesh (its own path could not be repaired)
DELETE FROM `waypoint_data` WHERE `id`=82874580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82874580,1,-387.140,1821.840,127.440,3.7351,4000,0,0,100,0),
(82874580,2,-403.550,1810.770,127.220,0.0000,0,0,0,100,0),
(82874580,3,-392.480,1794.360,127.950,0.6160,5000,0,0,100,0),
(82874580,4,-375.470,1806.400,127.590,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Maraudine Mauler (4656) guid 8289154, Kalimdor: its path could not be repaired and no loop fits around its spawn: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8289154;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8289154;
DELETE FROM `waypoint_data` WHERE `id`=82891540;

-- generated (replace if real data turns up): Caliph Scorpidsting (7847) guid 9563107, Kalimdor: made-up patrol: a 14 yd loop around its spawn on the navmesh (its own path could not be repaired)
DELETE FROM `waypoint_data` WHERE `id`=95631070;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95631070,1,-7383.180,-4411.870,-4.600,2.0781,6000,0,0,100,0),
(95631070,2,-7392.780,-4394.600,-4.520,0.0000,0,0,0,100,0),
(95631070,3,-7409.920,-4404.500,-3.220,5.2362,7000,0,0,100,0),
(95631070,4,-7400.020,-4421.640,-2.370,0.0000,0,0,0,100,0);
