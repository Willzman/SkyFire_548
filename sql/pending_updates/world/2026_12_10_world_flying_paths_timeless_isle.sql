-- Flying creature paths: timeless isle
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/flyfix.py and flyvmap.py (navmesh, terrain, vmaps) and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Moori (73023) guid 8183939, Timeless Isle: flying path: 2 leg(s) that clipped the ground lifted; 1 leg(s) that clipped the ground lifted
DELETE FROM `waypoint_data` WHERE `id`=81839390;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81839390,1,-562.668,-5096.630,7.180,1.4572,0,0,0,100,0),
(81839390,2,-555.359,-5094.070,6.554,0.4096,0,0,0,100,0),
(81839390,3,-552.500,-5105.950,7.991,4.8846,0,0,0,100,0),
(81839390,4,-551.786,-5118.640,7.171,4.3959,0,0,0,100,0),
(81839390,5,-557.166,-5118.183,15.500,0.0000,0,0,0,100,0),
(81839390,6,-559.856,-5117.954,15.500,0.0000,0,0,0,100,0),
(81839390,7,-562.545,-5117.725,8.300,0.0000,0,0,0,100,0),
(81839390,8,-573.305,-5116.810,7.485,3.0703,0,0,0,100,0),
(81839390,9,-569.816,-5100.100,7.049,1.3874,0,0,0,100,0),
(81839390,10,-564.981,-5090.380,6.089,5.7403,0,0,0,100,0),
(81839390,11,-563.728,-5099.275,8.300,0.0000,0,0,0,100,0),
(81839390,12,-562.475,-5108.170,2.057,4.8179,0,0,0,100,0),
(81839390,13,-562.695,-5106.600,2.057,1.5676,10000,0,0,100,0);
