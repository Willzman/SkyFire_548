-- Creature movement fixes: valley of the four winds
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Wayward Lamb (61077) guid 8158017, Valley of the Four Winds: pauses 0 s / 7 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=81580170;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81580170,1,469.861,-266.560,211.118,2.4981,7000,1,0,100,0),
(81580170,2,473.861,-269.560,211.118,0.0000,0,1,0,100,0),
(81580170,3,473.611,-265.060,211.118,0.0000,0,1,0,100,0),
(81580170,4,476.636,-269.164,211.150,0.0000,500,1,0,100,0),
(81580170,5,473.611,-265.060,211.118,0.0000,0,1,0,100,0),
(81580170,6,473.861,-269.560,211.118,0.0000,0,1,0,100,0),
(81580170,7,469.861,-266.560,211.118,0.0000,0,1,0,100,0),
(81580170,8,471.922,-271.281,210.837,0.0000,500,1,0,100,0);

-- generated (replace if real data turns up): Thundergill (67125) guid 8159495, Valley of the Four Winds: closes the loop along the navmesh
DELETE FROM `waypoint_data` WHERE `id`=81594950;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81594950,1,425.708,469.611,133.146,0.0000,0,0,0,100,0),
(81594950,2,426.342,496.964,133.146,0.0000,0,0,0,100,0),
(81594950,3,426.977,524.318,133.146,0.0000,0,0,0,100,0),
(81594950,4,423.394,543.083,133.146,0.0000,0,0,0,100,0),
(81594950,5,436.080,552.108,133.146,0.0000,0,0,0,100,0),
(81594950,6,456.655,535.679,133.146,0.0000,0,0,0,100,0),
(81594950,7,454.674,514.705,133.146,0.0000,0,0,0,100,0),
(81594950,8,452.693,493.731,133.146,0.0000,0,0,0,100,0),
(81594950,9,425.708,469.611,133.146,0.0000,0,0,0,100,0),
(81594950,10,426.342,496.964,133.146,0.0000,0,0,0,100,0),
(81594950,11,426.977,524.318,133.146,0.0000,0,0,0,100,0),
(81594950,12,423.394,543.083,133.146,0.0000,0,0,0,100,0),
(81594950,13,424.551,506.347,133.146,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Snagtooth Troublemaker (55873) guid 8157814, Valley of the Four Winds: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8157814;

-- generated (replace if real data turns up): Plump Marmot (56203) guid 9504113, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504113;

-- generated (replace if real data turns up): Plump Marmot (56203) guid 9504114, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504114;

-- generated (replace if real data turns up): Plump Marmot (56203) guid 9504115, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504115;

-- generated (replace if real data turns up): Plump Marmot (56203) guid 9504116, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504116;

-- generated (replace if real data turns up): Mushan Nomad (56523) guid 8158803, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8158803;

-- generated (replace if real data turns up): Mushan Nomad (56523) guid 8159187, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8159187;

-- from LoA: Cave Horror (57257) guid 8160905, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8160905;

-- from LoA: Cave Horror (57257) guid 8160908, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8160908;

-- from LoA: Cave Horror (57257) guid 8160910, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8160910;

-- from LoA: Cave Horror (57257) guid 8160911, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8160911;

-- from LoA: Cave Horror (57257) guid 8160912, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8160912;

-- generated (replace if real data turns up): Wilderland Doe (58490) guid 8162087, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162087;

-- generated (replace if real data turns up): Wilderland Doe (58490) guid 8162088, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162088;

-- from LoA: Dustback Mushan (58533) guid 8159176, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8159176;

-- from LoA: Dustback Mushan (58533) guid 8161060, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8161060;

-- from LoA: Dustback Mushan (58533) guid 8162103, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162103;

-- from LoA: Dustback Mushan (58533) guid 8162229, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162229;

-- from LoA: Dustback Mushan (58533) guid 8162301, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162301;

-- generated (replace if real data turns up): Glade Singer (58766) guid 8159502, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8159502;

-- generated (replace if real data turns up): Glade Singer (58766) guid 8159547, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8159547;

-- generated (replace if real data turns up): Wild Shaghorn (58892) guid 635, Valley of the Four Winds: wander radius 15 yd reached a drop (radius cut to 5.4 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=635;

-- generated (replace if real data turns up): Wild Shaghorn (58892) guid 1412, Valley of the Four Winds: wander radius 15 yd reached a drop (radius cut to 3.2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.2 WHERE `guid`=1412;

-- generated (replace if real data turns up): Wild Shaghorn (58892) guid 8158631, Valley of the Four Winds: wander radius 15 yd reached a drop (radius cut to 5.4 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=8158631;

-- generated (replace if real data turns up): Wild Shaghorn (58892) guid 8161166, Valley of the Four Winds: wander radius 15 yd reached a drop (radius cut to 5.4 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=8161166;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160213, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160213;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160214, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160214;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160215, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160215;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160216, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160216;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160217, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160217;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160218, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160218;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160219, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160219;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160220, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160220;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160230, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160230;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160231, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160231;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160232, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160232;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160233, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160233;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160250, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160250;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160251, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160251;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160254, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160254;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160255, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160255;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160256, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160256;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160257, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160257;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160259, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160259;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160269, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160269;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160271, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160271;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160272, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160272;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160273, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160273;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160274, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160274;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160276, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160276;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160279, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160279;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160280, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160280;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160281, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160281;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160282, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160282;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160284, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160284;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160285, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160285;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160287, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160287;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160288, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160288;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160289, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160289;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160290, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160290;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160422, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160422;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160428, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160428;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160432, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160432;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160434, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160434;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160437, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160437;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160776, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160776;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160782, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160782;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160800, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160800;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160814, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160814;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160815, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160815;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160816, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160816;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160818, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160818;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8160820, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160820;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162313, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162313;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162316, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162316;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162317, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162317;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162318, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162318;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162320, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162320;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162321, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162321;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162322, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162322;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162324, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162324;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162325, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162325;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162326, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162326;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162327, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162327;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162328, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162328;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162330, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162330;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162331, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162331;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162332, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162332;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162333, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162333;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162334, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162334;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162335, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162335;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162336, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162336;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162337, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162337;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162338, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162338;

-- generated (replace if real data turns up): Shaghorn (58906) guid 8162341, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162341;

-- generated (replace if real data turns up): Esrus (58908) guid 8160263, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160263;

-- generated (replace if real data turns up): Rim-Sim-Sim (58909) guid 8160264, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160264;

-- generated (replace if real data turns up): Pack Mushan (59013) guid 8162033, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162033;

-- generated (replace if real data turns up): Kunzen Rockflinger (59120) guid 8161451, Valley of the Four Winds: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8161451;

-- generated (replace if real data turns up): Insect Swarm (59531) guid 9504335, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504335;

-- generated (replace if real data turns up): Insect Swarm (59531) guid 9504350, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504350;

-- generated (replace if real data turns up): Insect Swarm (59531) guid 9504351, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504351;

-- generated (replace if real data turns up): Lost Hen (59615) guid 9504254, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504254;

-- generated (replace if real data turns up): Lost Hen (59615) guid 9504264, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504264;

-- generated (replace if real data turns up): Lost Hen (59615) guid 9504265, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504265;

-- generated (replace if real data turns up): Lost Hen (59615) guid 9504266, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504266;

-- generated (replace if real data turns up): Lost Hen (59615) guid 9504267, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504267;

-- generated (replace if real data turns up): Amorous Rooster (59616) guid 9504263, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504263;

-- generated (replace if real data turns up): Amorous Rooster (59616) guid 9504270, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504270;

-- generated (replace if real data turns up): Amorous Rooster (59616) guid 9504271, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504271;

-- generated (replace if real data turns up): Amorous Rooster (59616) guid 9504272, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504272;

-- generated (replace if real data turns up): Wild Prairie Chicken (59617) guid 9504255, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504255;

-- generated (replace if real data turns up): Wild Prairie Chicken (59617) guid 9504256, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504256;

-- generated (replace if real data turns up): Wild Prairie Chicken (59617) guid 9504257, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504257;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504074, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504074;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504075, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504075;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504078, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504078;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504079, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504079;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504080, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504080;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504081, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504081;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504082, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504082;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504083, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504083;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504084, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504084;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504085, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504085;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504089, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504089;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504092, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504092;

-- generated (replace if real data turns up): Disguised Marmot (59618) guid 9504094, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9504094;

-- from LoA: Pookie (59621) guid 8159985, Valley of the Four Winds: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8159985;

-- from LoA: Bella (59622) guid 8159982, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8159982;

-- from LoA: Virgil (59624) guid 8159986, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8159986;

-- from LoA: Casper (59627) guid 8160001, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8160001;

-- generated (replace if real data turns up): Shiro (59628) guid 8161122, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8161122;

-- generated (replace if real data turns up): Swooping Plainshawk (60072) guid 9504498, Valley of the Four Winds: wander radius 13 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9504498;

-- from LoA: Invisible Stalker (Template) (64396) guid 8157836, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8157836;

-- from LoA: Invisible Stalker (Template) (64396) guid 8157837, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8157837;

-- from LoA: Invisible Stalker (Template) (64396) guid 8157838, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8157838;

-- from LoA: Invisible Stalker (Template) (64396) guid 8157839, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8157839;

-- from LoA: Invisible Stalker (Template) (64396) guid 8157840, Valley of the Four Winds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8157840;

-- generated (replace if real data turns up): Bandicoon (64782) guid 8159775, Valley of the Four Winds: wander radius 15 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8159775;

-- generated (replace if real data turns up): Marsh Fiddler (64786) guid 8159570, Valley of the Four Winds: wander radius 15 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8159570;

-- generated (replace if real data turns up): Marsh Fiddler (64786) guid 8160506, Valley of the Four Winds: wander radius 15 yd reached a drop (radius cut to 5.4 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=8160506;

-- generated (replace if real data turns up): Zitz (65847) guid 8159371, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8159371;

-- generated (replace if real data turns up): Sturdy Yak (65853) guid 8159303, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8159303;

-- generated (replace if real data turns up): Riverbank Barbshell (66099) guid 8157777, Valley of the Four Winds: wander radius 15 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8157777;

-- generated (replace if real data turns up): Injured Shaghorn (66211) guid 8160248, Valley of the Four Winds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8160248;

-- generated (replace if real data turns up): Hillpaw's Chicken (69098) guid 9911062, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9911062;

-- generated (replace if real data turns up): Hillpaw's Chicken (69098) guid 9911061, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9911061;

-- generated (replace if real data turns up): Hillpaw's Chicken (69098) guid 9911060, Valley of the Four Winds: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9911060;
