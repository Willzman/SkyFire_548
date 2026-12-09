-- Creature movement fixes: vale and veiled stair
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Docile Porcupine (58411) guid 1084, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=1084;

-- generated (replace if real data turns up): Docile Porcupine (58411) guid 1085, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=1085;

-- generated (replace if real data turns up): Docile Porcupine (58411) guid 8157314, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8157314;

-- generated (replace if real data turns up): Docile Porcupine (58411) guid 8157664, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8157664;

-- generated (replace if real data turns up): Black Bengal Goat (58448) guid 1156, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=1156;

-- generated (replace if real data turns up): Black Bengal Goat (58448) guid 1157, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=1157;

-- generated (replace if real data turns up): Wooly Yak (58449) guid 8156648, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156648;

-- generated (replace if real data turns up): Wooly Yak (58449) guid 8156675, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156675;

-- generated (replace if real data turns up): Wooly Yak (58449) guid 8156678, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156678;

-- generated (replace if real data turns up): Wooly Yak (58449) guid 8156680, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156680;

-- generated (replace if real data turns up): Wooly Yak (58449) guid 8156681, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156681;

-- generated (replace if real data turns up): Wooly Yak (58449) guid 8156686, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156686;

-- generated (replace if real data turns up): Wooly Yak (58449) guid 8156694, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156694;

-- generated (replace if real data turns up): White Crane (58450) guid 8155828, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8155828;

-- generated (replace if real data turns up): White Crane (58450) guid 9785748, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9785748;

-- generated (replace if real data turns up): Mottled Cow (58453) guid 8156438, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156438;

-- generated (replace if real data turns up): Stillwater Crocolisk (58455) guid 8156492, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156492;

-- generated (replace if real data turns up): Stillwater Crocolisk (58455) guid 8157561, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8157561;

-- generated (replace if real data turns up): Ashweb Weaver (58588) guid 9627107, Vale of Eternal Blossoms: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9627107;

-- generated (replace if real data turns up): Ashweb Weaver (58588) guid 9627102, Vale of Eternal Blossoms: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=9627102;

-- generated (replace if real data turns up): Ashweb Weaver (58588) guid 9627088, Vale of Eternal Blossoms: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=9627088;

-- generated (replace if real data turns up): Ashweb Weaver (58588) guid 9627072, Vale of Eternal Blossoms: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=9627072;

-- generated (replace if real data turns up): Stone Guardian (59971) guid 9627225, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627225;

-- generated (replace if real data turns up): Stone Guardian (59971) guid 9627130, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627130;

-- generated (replace if real data turns up): Stone Guardian (59971) guid 9627274, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627274;

-- generated (replace if real data turns up): Stone Guardian (59971) guid 9627275, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627275;

-- generated (replace if real data turns up): Stone Guardian (59971) guid 9627318, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627318;

-- generated (replace if real data turns up): Stone Guardian (59971) guid 9627319, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627319;

-- generated (replace if real data turns up): Stone Guardian (59973) guid 9627129, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627129;

-- generated (replace if real data turns up): Stone Guardian (59973) guid 9627128, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627128;

-- generated (replace if real data turns up): Stone Guardian (59973) guid 9627276, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627276;

-- generated (replace if real data turns up): Dead Mountain Goat (60859) guid 8168857, The Veiled Stair: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168857;

-- generated (replace if real data turns up): Dead Mountain Goat (60859) guid 8168930, The Veiled Stair: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168930;

-- generated (replace if real data turns up): Dead Mountain Goat (60859) guid 8168946, The Veiled Stair: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168946;

-- generated (replace if real data turns up): Uigi (61762) guid 8168819, The Veiled Stair: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168819;

-- generated (replace if real data turns up): Travel Yak (62929) guid 8168811, The Veiled Stair: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168811;

-- generated (replace if real data turns up): Pack Goat (62938) guid 8156418, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156418;

-- generated (replace if real data turns up): Shelly (63987) guid 8155718, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8155718;

-- generated (replace if real data turns up): Saari (63989) guid 9627243, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627243;

-- generated (replace if real data turns up): Stonebound Quilen (64186) guid 9627250, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627250;

-- generated (replace if real data turns up): Stonebound Quilen (64186) guid 9627054, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627054;

-- generated (replace if real data turns up): Stonebound Quilen (64186) guid 9627053, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627053;

-- generated (replace if real data turns up): Stonebound Quilen (64186) guid 9627042, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627042;

-- generated (replace if real data turns up): Stonebound Quilen (64186) guid 9627041, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627041;

-- generated (replace if real data turns up): Stonebound Quilen (64186) guid 9627040, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9627040;

-- generated (replace if real data turns up): Bandit (64576) guid 8155866, Vale of Eternal Blossoms: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8155866;

-- generated (replace if real data turns up): The Fiddler (64577) guid 8155870, Vale of Eternal Blossoms: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8155870;

-- generated (replace if real data turns up): Cairo (64580) guid 8155869, Vale of Eternal Blossoms: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8155869;

-- generated (replace if real data turns up): Tungsten (64589) guid 1048, Vale of Eternal Blossoms: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=1048;

-- generated (replace if real data turns up): Magenta (64590) guid 1046, Vale of Eternal Blossoms: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=1046;

-- generated (replace if real data turns up): Seamus (64591) guid 1047, Vale of Eternal Blossoms: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=1047;

-- generated (replace if real data turns up): Bandicoon (64782) guid 8168797, The Veiled Stair: wander radius 15 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8168797;

-- generated (replace if real data turns up): Brownie (64976) guid 8155704, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8155704;

-- generated (replace if real data turns up): Squeakers (66075) guid 9627261, Vale of Eternal Blossoms: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9627261;

-- generated (replace if real data turns up): Squeakers (66075) guid 9627264, Vale of Eternal Blossoms: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9627264;

-- generated (replace if real data turns up): Thunderhoof Supply Kodo (70682) guid 8156150, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156150;

-- generated (replace if real data turns up): Thunderhoof Supply Kodo (70682) guid 8156151, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156151;

-- generated (replace if real data turns up): Black Bengal Goat (72275) guid 8155736, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8155736;

-- generated (replace if real data turns up): Black Bengal Goat (72275) guid 8155819, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8155819;

-- generated (replace if real data turns up): Black Bengal Goat (72275) guid 8155823, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8155823;

-- generated (replace if real data turns up): Black Bengal Goat (72275) guid 8156008, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156008;

-- generated (replace if real data turns up): Black Bengal Goat (72275) guid 8156167, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8156167;

-- generated (replace if real data turns up): Black Bengal Goat (72275) guid 8157754, Vale of Eternal Blossoms: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8157754;

-- generated (replace if real data turns up): Golden Lotus Guard (64200) guid 9627049, Vale of Eternal Blossoms: patrols its camp (8 guards, none walking): stops by Cornered Villager, Golden Lotus Guard, Cornered Villager, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96270490;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96270490,1,728.034,1660.870,378.195,5.1389,8000,0,0,100,0),
(96270490,2,746.670,1664.000,373.550,0.0000,0,0,0,100,0),
(96270490,3,747.846,1666.033,373.490,0.2549,7000,0,0,100,0),
(96270490,4,712.800,1654.130,378.350,0.0000,0,0,0,100,0),
(96270490,5,710.670,1653.600,378.080,0.0000,0,0,0,100,0),
(96270490,6,708.800,1653.600,377.810,0.0000,0,0,0,100,0),
(96270490,7,706.400,1653.870,377.810,0.0000,0,0,0,100,0),
(96270490,8,706.670,1657.600,378.610,0.0000,0,0,0,100,0),
(96270490,9,708.800,1658.930,378.610,0.0000,0,0,0,100,0),
(96270490,10,713.128,1659.929,378.610,3.2046,4000,0,0,100,0),
(96270490,11,708.800,1658.930,378.610,0.0000,0,0,0,100,0),
(96270490,12,706.670,1657.600,378.610,0.0000,0,0,0,100,0),
(96270490,13,706.400,1653.870,377.810,0.0000,0,0,0,100,0),
(96270490,14,708.800,1653.600,377.810,0.0000,0,0,0,100,0),
(96270490,15,710.670,1653.600,378.080,0.0000,0,0,0,100,0),
(96270490,16,712.000,1653.870,378.350,0.0000,0,0,0,100,0),
(96270490,17,746.670,1651.470,377.810,0.0000,0,0,0,100,0),
(96270490,18,747.513,1652.763,377.370,5.8888,5000,0,0,100,0),
(96270490,19,746.670,1651.470,377.810,0.0000,0,0,0,100,0),
(96270490,20,743.200,1651.730,378.080,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9627049,96270490,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=64200 ON DUPLICATE KEY UPDATE `path_id`=96270490;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9627049;

-- generated (replace if real data turns up): Golden Lotus Guard (64200) guid 9627010, Vale of Eternal Blossoms: patrols its camp (8 guards, none walking): stops by Cornered Villager, Cornered Villager, Cornered Villager, Cornered Villager, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96270100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96270100,1,709.201,1616.570,377.954,0.3032,6000,0,0,100,0),
(96270100,2,713.529,1629.662,377.860,1.2515,4000,0,0,100,0),
(96270100,3,686.714,1635.630,378.300,2.4385,6000,0,0,100,0),
(96270100,4,686.670,1623.200,378.880,0.0000,0,0,0,100,0),
(96270100,5,686.930,1621.330,378.880,0.0000,0,0,0,100,0),
(96270100,6,690.993,1598.201,384.140,3.9314,8000,0,0,100,0),
(96270100,7,698.400,1598.130,381.730,0.0000,0,0,0,100,0),
(96270100,8,712.270,1596.530,377.460,0.0000,0,0,0,100,0),
(96270100,9,716.800,1579.730,376.930,0.0000,0,0,0,100,0),
(96270100,10,719.184,1570.971,378.450,4.9279,7000,0,0,100,0),
(96270100,11,716.800,1579.730,376.930,0.0000,0,0,0,100,0),
(96270100,12,716.270,1582.130,377.200,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9627010,96270100,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=64200 ON DUPLICATE KEY UPDATE `path_id`=96270100;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9627010;

-- generated (replace if real data turns up): Golden Lotus Guard (64200) guid 9627050, Vale of Eternal Blossoms: patrols its camp (8 guards, none walking): stops by Golden Lotus Guard, Cornered Villager, Cornered Villager, Cornered Villager, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96270500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96270500,1,702.257,1629.360,377.963,0.5270,8000,0,0,100,0),
(96270500,2,703.469,1648.676,378.010,1.5081,7000,0,0,100,0),
(96270500,3,701.600,1647.200,378.350,0.0000,0,0,0,100,0),
(96270500,4,687.151,1636.315,378.280,2.7101,5000,0,0,100,0),
(96270500,5,686.670,1623.200,378.880,0.0000,0,0,0,100,0),
(96270500,6,689.999,1598.854,384.050,4.3303,5000,0,0,100,0),
(96270500,7,704.000,1600.000,378.800,0.0000,0,0,0,100,0),
(96270500,8,717.573,1608.930,378.100,5.3557,4000,0,0,100,0),
(96270500,9,709.070,1621.330,377.810,0.0000,0,0,0,100,0),
(96270500,10,703.200,1625.870,378.080,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9627050,96270500,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=64200 ON DUPLICATE KEY UPDATE `path_id`=96270500;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9627050;

-- generated (replace if real data turns up): Golden Lotus Guard (64200) guid 9627045, Vale of Eternal Blossoms: patrols its camp (8 guards, none walking): stops by Cornered Villager, Cornered Villager, Cornered Villager, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96270450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96270450,1,752.011,1682.070,374.594,2.7034,9000,0,0,100,0),
(96270450,2,733.806,1683.891,374.110,3.0419,4000,0,0,100,0),
(96270450,3,744.270,1681.600,373.550,0.0000,0,0,0,100,0),
(96270450,4,744.530,1680.800,374.610,0.0000,0,0,0,100,0),
(96270450,5,746.400,1672.800,374.610,0.0000,0,0,0,100,0),
(96270450,6,746.670,1672.270,373.550,0.0000,0,0,0,100,0),
(96270450,7,750.996,1669.780,373.320,4.6300,6000,0,0,100,0),
(96270450,8,768.000,1659.200,370.880,0.0000,0,0,0,100,0),
(96270450,9,775.001,1655.701,371.000,5.4295,4000,0,0,100,0),
(96270450,10,768.000,1664.000,371.150,0.0000,0,0,0,100,0),
(96270450,11,762.400,1669.600,372.750,0.0000,0,0,0,100,0),
(96270450,12,753.870,1676.000,375.410,0.0000,0,0,0,100,0),
(96270450,13,752.800,1677.330,375.950,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9627045,96270450,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=64200 ON DUPLICATE KEY UPDATE `path_id`=96270450;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9627045;

-- generated (replace if real data turns up): Golden Lotus Guard (65796) guid 8157278, Vale of Eternal Blossoms: patrols its camp (6 guards, none walking): stops by Golden Lotus Guard, Golden Lotus Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81572780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81572780,1,1518.660,1424.670,442.443,2.0842,8000,0,0,100,0),
(81572780,2,1518.669,1467.740,442.230,1.5706,6000,0,0,100,0),
(81572780,3,1517.538,1467.841,442.280,1.5968,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8157278,81572780,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=65796 ON DUPLICATE KEY UPDATE `path_id`=81572780;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8157278;

-- generated (replace if real data turns up): Golden Lotus Guard (65795) guid 8157268, Vale of Eternal Blossoms: patrols its camp (6 guards, none walking): stops by Golden Lotus Guard, Golden Lotus Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81572680;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81572680,1,1518.670,1470.740,443.282,3.1308,6000,0,0,100,0),
(81572680,2,1518.661,1427.670,442.710,4.7122,6000,0,0,100,0),
(81572680,3,1519.782,1427.779,442.690,4.7383,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8157268,81572680,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=65795 ON DUPLICATE KEY UPDATE `path_id`=81572680;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8157268;
