-- Creature movement fixes: isle of thunder
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Bloodrender Devilsaur (69148) guid 8206969, Mogu Island Daily Area: walks back the way it came instead of cutting 116 yd straight back
DELETE FROM `waypoint_data` WHERE `id`=82069690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82069690,1,6727.360,5550.650,10.993,4.4458,6000,0,0,100,0),
(82069690,2,6732.300,5568.740,10.991,1.2898,0,0,0,100,0),
(82069690,3,6750.400,5581.330,7.799,0.6059,0,0,0,100,0),
(82069690,4,6777.910,5590.480,6.664,0.4732,0,0,0,100,0),
(82069690,5,6842.830,5552.570,4.393,5.4590,120000,0,0,100,0),
(82069690,6,6777.910,5590.480,6.664,0.0000,0,0,0,100,0),
(82069690,7,6750.400,5581.330,7.799,0.0000,0,0,0,100,0),
(82069690,8,6732.300,5568.740,10.991,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Sunreaver Construct (67930) guid 8207023, Mogu Island Daily Area: walks back the way it came instead of cutting 77 yd straight back
DELETE FROM `waypoint_data` WHERE `id`=82070230;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82070230,1,6849.730,5973.160,13.386,4.3608,3000,0,0,100,0),
(82070230,2,6853.710,5984.010,13.061,1.2523,0,0,0,100,0),
(82070230,3,6857.440,6003.610,16.142,1.3518,5000,0,0,100,0),
(82070230,4,6853.870,5985.330,13.716,4.4151,0,0,0,100,0),
(82070230,5,6849.760,5972.770,13.436,4.2700,0,0,0,100,0),
(82070230,6,6824.650,5900.230,10.509,4.3819,5000,0,0,100,0),
(82070230,7,6849.760,5972.770,13.436,0.0000,0,0,0,100,0),
(82070230,8,6853.870,5985.330,13.716,0.0000,0,0,0,100,0),
(82070230,9,6857.440,6003.610,16.142,0.0000,0,0,0,100,0),
(82070230,10,6853.710,5984.010,13.061,0.0000,0,0,0,100,0);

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
(82070750,10,6936.960,5487.970,29.604,0.0000,0,0,0,100,0);
