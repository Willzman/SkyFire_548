-- Creature movement fixes: isle of thunder
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Horned Battlebeast (69142) guid 8207075, Mogu Island Daily Area: walks back the way it came instead of cutting 54 yd straight back
DELETE FROM `waypoint_data` WHERE `id`=82070750;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82070750,1,6899.130,5526.780,29.575,2.3434,3000,0,0,100,0),
(82070750,2,6936.960,5487.970,29.604,5.5393,0,0,0,100,0),
(82070750,3,6992.580,5543.190,29.534,0.7815,0,0,0,100,0),
(82070750,4,7055.850,5605.420,29.533,0.8188,0,0,0,100,0),
(82070750,5,6992.580,5543.190,29.534,0.7815,0,0,0,100,0),
(82070750,6,6937.360,5488.550,29.772,3.9217,4000,0,0,100,0),
(82070750,7,6992.580,5543.190,29.534,0.0000,0,0,0,100,0),
(82070750,8,7055.850,5605.420,29.533,0.0000,0,0,0,100,0),
(82070750,9,6992.580,5543.190,29.534,0.0000,0,0,0,100,0),
(82070750,10,6936.960,5487.970,29.604,3.9234,8000,0,0,100,0),
(82070750,11,6992.580,5543.190,29.534,0.0000,0,0,0,100,0),
(82070750,12,7055.850,5605.420,29.533,0.0000,0,0,0,100,0),
(82070750,13,6992.580,5543.190,29.534,0.0000,0,0,0,100,0),
(82070750,14,6937.360,5488.550,29.772,0.0000,0,0,0,100,0),
(82070750,15,6992.580,5543.190,29.534,0.0000,0,0,0,100,0),
(82070750,16,7055.850,5605.420,29.533,0.0000,0,0,0,100,0),
(82070750,17,6992.580,5543.190,29.534,0.0000,0,0,0,100,0),
(82070750,18,6936.960,5487.970,29.604,0.0000,0,0,0,100,0);
