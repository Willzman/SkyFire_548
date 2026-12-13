-- Creature movement fixes: jade forest
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- from TC 12.1: Thunder Hold Laborer (66202) guid 8228740, The Jade Forest: adds the path from TC 12.1 at the same spot
DELETE FROM `waypoint_data` WHERE `id`=82287400;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82287400,1,3221.800,-905.253,268.515,0.0000,0,1,0,100,0),
(82287400,2,3221.550,-916.253,268.515,0.0000,0,1,0,100,0),
(82287400,3,3220.300,-926.253,268.515,0.0000,0,1,0,100,0),
(82287400,4,3214.300,-938.503,268.515,0.0000,0,1,0,100,0),
(82287400,5,3213.550,-954.003,268.515,0.0000,0,1,0,100,0),
(82287400,6,3213.050,-968.253,268.515,0.0000,0,1,0,100,0),
(82287400,7,3212.800,-970.288,268.260,0.0000,5000,1,0,100,0),
(82287400,8,3213.050,-968.253,268.515,0.0000,0,1,0,100,0),
(82287400,9,3213.550,-954.003,268.515,0.0000,0,1,0,100,0),
(82287400,10,3214.300,-938.503,268.515,0.0000,0,1,0,100,0),
(82287400,11,3220.300,-926.503,268.515,0.0000,0,1,0,100,0),
(82287400,12,3221.550,-916.253,268.515,0.0000,0,1,0,100,0),
(82287400,13,3221.800,-905.503,268.515,0.0000,0,1,0,100,0),
(82287400,14,3221.810,-903.219,268.270,0.0000,5000,1,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8228740,82287400,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=66202 ON DUPLICATE KEY UPDATE `path_id`=82287400;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8228740;

-- from TC 12.1: Thunder Hold Laborer (66202) guid 8228743, The Jade Forest: adds the path from TC 12.1 at the same spot
DELETE FROM `waypoint_data` WHERE `id`=82287430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82287430,1,3044.410,-950.883,257.694,0.0000,0,1,0,100,0),
(82287430,2,3038.410,-945.883,257.694,0.0000,0,1,0,100,0),
(82287430,3,3032.660,-937.133,257.694,0.0000,0,1,0,100,0),
(82287430,4,3031.160,-928.383,257.694,0.0000,0,1,0,100,0),
(82287430,5,3029.660,-918.383,257.694,0.0000,0,1,0,100,0),
(82287430,6,3030.910,-911.133,257.694,0.0000,0,1,0,100,0),
(82287430,7,3035.160,-903.383,257.694,0.0000,0,1,0,100,0),
(82287430,8,3036.660,-895.133,257.694,0.0000,0,1,0,100,0),
(82287430,9,3036.700,-893.974,257.444,0.0000,5000,1,0,100,0),
(82287430,10,3036.660,-895.383,257.694,0.0000,0,1,0,100,0),
(82287430,11,3035.160,-903.383,257.694,0.0000,0,1,0,100,0),
(82287430,12,3030.910,-911.133,257.694,0.0000,0,1,0,100,0),
(82287430,13,3029.660,-918.133,257.694,0.0000,0,1,0,100,0),
(82287430,14,3031.160,-928.383,257.694,0.0000,0,1,0,100,0),
(82287430,15,3032.660,-937.133,257.694,0.0000,0,1,0,100,0),
(82287430,16,3038.410,-945.883,257.694,0.0000,0,1,0,100,0),
(82287430,17,3044.410,-950.883,257.694,0.0000,0,1,0,100,0),
(82287430,18,3045.110,-951.792,257.444,0.0000,5000,1,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8228743,82287430,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=66202 ON DUPLICATE KEY UPDATE `path_id`=82287430;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8228743;

-- generated (replace if real data turns up): Rell Nightwind (55355) guid 8228024, The Jade Forest: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8228024;

-- from LoA: Torso Kill Credit Bunny (55379) guid 8162862, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162862;

-- from LoA: Arm Kill Credit Bunny (55383) guid 8162879, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162879;

-- from LoA: Shoulder Kill Credit Bunny (55388) guid 8162920, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162920;

-- from LoA: Head Kill Credit Bunny (55392) guid 8162936, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162936;

-- from LoA: Hozen Corpse (55464) guid 8162842, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162842;

-- from LoA: Hozen Corpse (55464) guid 8162843, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162843;

-- from LoA: Hozen Corpse (55464) guid 8162844, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162844;

-- from LoA: Hozen Corpse (55464) guid 8162845, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162845;

-- from LoA: Hozen Corpse (55464) guid 8162846, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162846;

-- from LoA: Hozen Corpse (55464) guid 8162847, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162847;

-- from LoA: Hozen Corpse (55464) guid 8162848, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162848;

-- from LoA: Hozen Corpse (55464) guid 8162849, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162849;

-- from LoA: Hozen Corpse (55464) guid 8162850, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162850;

-- from LoA: Hozen Corpse (55464) guid 8162853, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162853;

-- from LoA: Hozen Corpse (55464) guid 8162854, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162854;

-- from LoA: Hozen Corpse (55464) guid 8162855, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162855;

-- from LoA: Hozen Corpse (55464) guid 8162856, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162856;

-- from LoA: Hozen Corpse (55464) guid 8162904, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162904;

-- from LoA: Hozen Corpse (55464) guid 8162905, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162905;

-- from LoA: Hozen Corpse (55464) guid 8162906, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162906;

-- generated (replace if real data turns up): Raging Beast Spirit (55790) guid 8228152, The Jade Forest: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8228152;

-- generated (replace if real data turns up): Raging Beast Spirit (55790) guid 8228159, The Jade Forest: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8228159;

-- from LoA: Incense Bunny (56020) guid 8163177, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163177;

-- from LoA: Incense Bunny (56020) guid 8163178, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163178;

-- from LoA: Gong of Hope (56226) guid 8165466, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165466;

-- from LoA: Forest Prowler (56272) guid 8163169, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163169;

-- generated (replace if real data turns up): Forest Prowler (56272) guid 8163180, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8163180;

-- from LoA: Forest Prowler (56272) guid 8163359, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163359;

-- generated (replace if real data turns up): Forest Prowler (56272) guid 8165546, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165546;

-- from LoA: Forest Prowler (56272) guid 8165547, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165547;

-- from LoA: Forest Prowler (56272) guid 8165548, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165548;

-- from LoA: Forest Prowler (56272) guid 8165549, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165549;

-- from LoA: Forest Prowler (56272) guid 8165559, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165559;

-- from LoA: Forest Prowler (56272) guid 8165565, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165565;

-- generated (replace if real data turns up): Forest Prowler (56272) guid 8165575, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165575;

-- from LoA: Forest Prowler (56272) guid 8165579, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165579;

-- from LoA: Forest Prowler (56272) guid 8165592, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165592;

-- generated (replace if real data turns up): Forest Prowler (56272) guid 8165607, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165607;

-- generated (replace if real data turns up): Forest Prowler (56272) guid 8165610, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165610;

-- from LoA: Forest Prowler (56272) guid 8165618, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165618;

-- from LoA: Enthralled Forest Prowler (56286) guid 8163238, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163238;

-- from LoA: Enthralled Forest Prowler (56286) guid 8163242, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163242;

-- generated (replace if real data turns up): Enthralled Forest Prowler (56286) guid 8165696, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165696;

-- generated (replace if real data turns up): Enthralled Forest Prowler (56286) guid 8165701, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165701;

-- generated (replace if real data turns up): Enthralled Forest Prowler (56286) guid 8165702, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165702;

-- from LoA: Enthralled Forest Prowler (56286) guid 8165736, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165736;

-- from LoA: Enthralled Forest Prowler (56286) guid 8165737, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165737;

-- from LoA: Enthralled Forest Prowler (56286) guid 8165742, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165742;

-- generated (replace if real data turns up): Enthralled Forest Prowler (56286) guid 8165792, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165792;

-- generated (replace if real data turns up): Enthralled Forest Prowler (56286) guid 8165797, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165797;

-- generated (replace if real data turns up): Enthralled Forest Prowler (56286) guid 8165799, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165799;

-- generated (replace if real data turns up): Enthralled Forest Prowler (56286) guid 8165800, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165800;

-- from LoA: Tortured Spirit (56444) guid 8167187, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.0 WHERE `guid`=8167187;

-- from LoA: Alliance Camp (56509) guid 8165844, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165844;

-- from LoA: Dynamite Fishing Event Bunny ZTO (56583) guid 8165788, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165788;

-- generated (replace if real data turns up): Wild Huntress (56655) guid 8228378, The Jade Forest: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8228378;

-- from LoA: Injured Hatchling (58416) guid 8164157, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164157;

-- from LoA: Injured Hatchling (58416) guid 8164159, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164159;

-- from LoA: Injured Hatchling (58416) guid 8164160, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164160;

-- generated (replace if real data turns up): Injured Hatchling (58416) guid 8164161, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164161;

-- from LoA: Injured Hatchling (58416) guid 8164177, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164177;

-- from LoA: Injured Hatchling (58416) guid 8164178, The Jade Forest: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8164178;

-- generated (replace if real data turns up): Injured Hatchling (58416) guid 8164180, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164180;

-- from LoA: Injured Hatchling (58416) guid 8164186, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164186;

-- from LoA: Injured Hatchling (58416) guid 8164187, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164187;

-- from LoA: Injured Hatchling (58416) guid 8164188, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164188;

-- from LoA: Injured Hatchling (58416) guid 8164190, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164190;

-- from LoA: Injured Hatchling (58416) guid 8164207, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164207;

-- from LoA: Injured Hatchling (58416) guid 8164210, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164210;

-- from LoA: Injured Hatchling (58416) guid 8164211, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164211;

-- from LoA: Injured Hatchling (58416) guid 8164222, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164222;

-- from LoA: Injured Hatchling (58416) guid 8164228, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164228;

-- from LoA: Injured Hatchling (58416) guid 8164229, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164229;

-- from LoA: Injured Hatchling (58416) guid 8164236, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164236;

-- generated (replace if real data turns up): Injured Hatchling (58416) guid 8164278, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164278;

-- from LoA: Injured Hatchling (58416) guid 8164281, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164281;

-- from LoA: Injured Hatchling (58416) guid 8164282, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164282;

-- from LoA: Injured Hatchling (58416) guid 8164291, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164291;

-- from LoA: Injured Hatchling (58416) guid 8164292, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164292;

-- from LoA: Injured Hatchling (58416) guid 8164296, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164296;

-- from LoA: Injured Hatchling (58416) guid 8164298, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164298;

-- from LoA: Injured Hatchling (58416) guid 8164305, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164305;

-- from LoA: Injured Hatchling (58416) guid 8164313, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164313;

-- generated (replace if real data turns up): Injured Hatchling (58416) guid 8164321, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164321;

-- generated (replace if real data turns up): Injured Hatchling (58416) guid 8164323, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164323;

-- from LoA: Injured Hatchling (58416) guid 8164324, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164324;

-- from LoA: Injured Hatchling (58416) guid 8164327, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164327;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164680, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164680;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164681, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164681;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164682, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164682;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164683, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164683;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164688, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164688;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164689, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164689;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164693, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164693;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164703, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164703;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164731, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164731;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164734, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164734;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164737, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164737;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164744, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164744;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164746, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164746;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164783, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164783;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164789, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164789;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164803, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164803;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164832, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164832;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164841, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164841;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164854, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164854;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164860, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164860;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164869, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164869;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164870, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164870;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164884, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164884;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164891, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164891;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164893, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164893;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164899, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164899;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164902, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164902;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164904, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164904;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164934, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164934;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164960, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164960;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164983, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164983;

-- generated (replace if real data turns up): Garden Frog (58696) guid 8164984, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8164984;

-- from LoA: Hozen Nibstabber (58945) guid 8163040, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163040;

-- from LoA: Hozen Nibstabber (58945) guid 8163146, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163146;

-- from LoA: Flies in Fort Grookin (58996) guid 8165744, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165744;

-- from LoA: Flies in Fort Grookin (58996) guid 8165745, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165745;

-- from LoA: Flies in Fort Grookin (58996) guid 8165746, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165746;

-- from LoA: Flies in Fort Grookin (58996) guid 8165747, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165747;

-- from LoA: Flies in Fort Grookin (58996) guid 8165749, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165749;

-- from LoA: Dynamite Fishing Bunny ZTO/JLR (59015) guid 8165772, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165772;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167249, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167249;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167252, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167252;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167254, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167254;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167256, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167256;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167257, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167257;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167258, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167258;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167263, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167263;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167271, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167271;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167274, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167274;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167275, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167275;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167295, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167295;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167299, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167299;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167305, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167305;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167307, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167307;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167311, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167311;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167312, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167312;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167316, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167316;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167327, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167327;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167460, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167460;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167463, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167463;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167474, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167474;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167475, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167475;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167540, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167540;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167541, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167541;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167545, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167545;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167548, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167548;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167549, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167549;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167554, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167554;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167558, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167558;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167579, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167579;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167581, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167581;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167667, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167667;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167676, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167676;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167682, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167682;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167683, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167683;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167695, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167695;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167703, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167703;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167706, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167706;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167708, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167708;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167714, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167714;

-- generated (replace if real data turns up): Pearly Tortoise (59084) guid 8167734, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167734;

-- generated (replace if real data turns up): Forest Cub (59103) guid 8165227, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165227;

-- generated (replace if real data turns up): Forest Cub (59103) guid 8165244, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165244;

-- generated (replace if real data turns up): Forest Cub (59103) guid 8165297, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165297;

-- generated (replace if real data turns up): Forest Cub (59103) guid 8165368, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165368;

-- generated (replace if real data turns up): Forest Cub (59103) guid 8165380, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165380;

-- generated (replace if real data turns up): Forest Cub (59103) guid 8165425, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165425;

-- generated (replace if real data turns up): Shrine Elk (59104) guid 8165255, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165255;

-- generated (replace if real data turns up): Shrine Elk (59104) guid 8165258, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165258;

-- generated (replace if real data turns up): Shrine Elk (59104) guid 8165271, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165271;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8165286, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8165286;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8167847, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167847;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8167849, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167849;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8167852, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167852;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8167900, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167900;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8167902, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167902;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8167903, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167903;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8167906, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167906;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168724, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168724;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168727, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168727;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168730, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168730;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168731, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168731;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168737, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168737;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168739, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168739;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168740, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168740;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168759, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168759;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168761, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168761;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168762, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168762;

-- generated (replace if real data turns up): Fox Pup (59110) guid 8168763, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168763;

-- generated (replace if real data turns up): Emerald Turtle (59666) guid 8167701, The Jade Forest: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8167701;

-- generated (replace if real data turns up): Painted Carp (59667) guid 8167833, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8167833;

-- generated (replace if real data turns up): Grookin Muckflick (59730) guid 8165724, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8165724;

-- generated (replace if real data turns up): Grookin Muckflick (59730) guid 8165735, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8165735;

-- generated (replace if real data turns up): Grookin Muckflick (59730) guid 8165763, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8165763;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167898, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167898;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167914, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167914;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167917, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167917;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167924, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167924;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167928, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167928;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167932, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167932;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167933, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167933;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167938, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167938;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167939, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167939;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167940, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167940;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167943, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167943;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167944, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167944;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167950, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167950;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167953, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167953;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8167959, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167959;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8168778, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168778;

-- generated (replace if real data turns up): Golden Tiger (59753) guid 8168780, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168780;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167891, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167891;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167896, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167896;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167897, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167897;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167908, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167908;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167916, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167916;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167918, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167918;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167919, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167919;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167929, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167929;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167930, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167930;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167941, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167941;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167945, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167945;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167958, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167958;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8167969, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8167969;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8168777, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168777;

-- generated (replace if real data turns up): Mottled Caterpillar (59754) guid 8168784, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8168784;

-- from LoA: Coin Bunny (61125) guid 8163685, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163685;

-- from LoA: Jade Mines Cave-In Bunny (61622) guid 8163523, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163523;

-- from LoA: Jade Mines Cave-In Bunny (61622) guid 8163524, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163524;

-- from LoA: Jade Mines Cave-In Bunny (61622) guid 8163529, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163529;

-- from LoA: Jade Mines Cave-In Bunny (61622) guid 8165373, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165373;

-- from LoA: Jade Mines Cave-In Bunny (61622) guid 8165387, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165387;

-- from LoA: Jade Mines Cave-In Bunny (61622) guid 8165389, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8165389;

-- generated (replace if real data turns up): Eyan Gerdzu (61861) guid 8165199, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8165199;

-- generated (replace if real data turns up): Hozen Dangler (62537) guid 8163147, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8163147;

-- generated (replace if real data turns up): Hozen Dangler (62537) guid 8163149, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8163149;

-- from LoA: Large Fire (62545) guid 8162921, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162921;

-- from LoA: Large Fire (62545) guid 8162922, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162922;

-- from LoA: Rocket Jumpers Shoreline Bunny (62870) guid 8163091, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163091;

-- from LoA: Rocket Jumpers Shoreline Bunny 02 (62891) guid 8163114, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163114;

-- from LoA: Quest - Jade Forest (Lay of the Land Kill Credit 02) - JSB (63059) guid 8163202, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163202;

-- from LoA: Flare Bunny (63768) guid 8163212, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163212;

-- from LoA: Flare Bunny (63768) guid 8163213, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163213;

-- from LoA: Flare Bunny (63768) guid 8163293, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163293;

-- from LoA: Flare Bunny (63768) guid 8163294, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163294;

-- generated (replace if real data turns up): Autumn (64295) guid 8166871, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8166871;

-- from LoA: Kor'kron Dubs (64868) guid 8162701, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162701;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227287, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227287;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227288, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227288;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227289, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227289;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227290, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227290;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227291, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227291;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227292, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227292;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227293, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227293;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227294, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227294;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227295, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227295;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227296, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227296;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227297, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227297;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227298, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227298;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227299, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227299;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227300, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227300;

-- generated (replace if real data turns up): Weeping Widow (65653) guid 8227302, The Jade Forest: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8227302;

-- from LoA: Sha Bunny 1 (65663) guid 8164637, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164637;

-- from LoA: Sha Bunny 2 (65666) guid 8164602, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164602;

-- from LoA: Sha Bunny 3 (65667) guid 8164636, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8164636;

-- generated (replace if real data turns up): Jade Cloud Serpent (65731) guid 8164756, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164756;

-- generated (replace if real data turns up): Azure Cloud Serpent (65732) guid 8164763, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164763;

-- generated (replace if real data turns up): Golden Cloud Serpent (65733) guid 8164760, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164760;

-- from LoA: Strongarm Airman (65840) guid 8163052, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163052;

-- from LoA: Strongarm Airman (65840) guid 8163059, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163059;

-- from LoA: Strongarm Private (65841) guid 8162944, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162944;

-- from LoA: Strongarm Private (65841) guid 8162951, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162951;

-- from LoA: Strongarm Private (65841) guid 8163044, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163044;

-- from LoA: Strongarm Private (65841) guid 8163053, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163053;

-- from LoA: Strongarm Medic (65842) guid 8162945, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162945;

-- from LoA: Strongarm Medic (65842) guid 8162953, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162953;

-- from LoA: Strongarm Lieutenant (65905) guid 8163056, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8163056;

-- from LoA: Garrosh'ar Gear-Greaser (66290) guid 20350, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=20350;

-- from LoA: Garrosh'ar Gear-Greaser (66290) guid 20358, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=20358;

-- from LoA: Garrosh'ar Gear-Greaser (66290) guid 20360, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=20360;

-- from LoA: Garrosh'ar Gear-Greaser (66290) guid 20361, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=20361;

-- from LoA: Thunder Hold Sharp-Shooter (66647) guid 8162666, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162666;

-- from LoA: Thunder Hold Sharp-Shooter (66647) guid 8162708, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162708;

-- from LoA: Thunder Hold Sharp-Shooter (66647) guid 8162743, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162743;

-- from LoA: Thunder Hold Sharp-Shooter (66647) guid 8162796, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162796;

-- from LoA: Thunder Hold Sharp-Shooter (66647) guid 8162802, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162802;

-- from LoA: Thunder Hold Mender (66649) guid 8162546, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162546;

-- from LoA: Thunder Hold Mender (66649) guid 8162714, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162714;

-- from LoA: Thunder Hold Mender (66649) guid 8162804, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162804;

-- from LoA: Thunder Hold Mender (66649) guid 8162812, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162812;

-- from LoA: Thunder Hold Mender (66649) guid 8162813, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162813;

-- from LoA: Thunder Hold Infantryman (66650) guid 8162450, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162450;

-- from LoA: Thunder Hold Infantryman (66650) guid 8162550, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162550;

-- from LoA: Thunder Hold Infantryman (66650) guid 8162582, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162582;

-- from LoA: Thunder Hold Infantryman (66650) guid 8162679, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162679;

-- from LoA: Thunder Hold Infantryman (66650) guid 8162690, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162690;

-- from LoA: Thunder Hold Infantryman (66650) guid 8162702, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162702;

-- from LoA: Thunder Hold Infantryman (66650) guid 8162703, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162703;

-- from LoA: Thunder Hold Infantryman (66650) guid 8162751, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162751;

-- from LoA: Thunder Hold Laborer (66651) guid 8162698, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162698;

-- from LoA: Thunder Hold Laborer (66651) guid 8162712, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162712;

-- from LoA: Thunder Hold Laborer (66651) guid 8162748, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162748;

-- from LoA: Thunder Hold Fire Effects Bunny - Scorched Ground (66742) guid 8162823, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162823;

-- from LoA: Parachute Bunny (66857) guid 8162445, The Jade Forest: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8162445;

-- generated (replace if real data turns up): Hozen Groundpounder (66917) guid 8162898, The Jade Forest: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8162898;

-- from LoA: Ancient Statue Arm (67017) guid 8162933, The Jade Forest: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8162933;

-- from LoA: Ancient Statue Head (67018) guid 8162941, The Jade Forest: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8162941;

-- generated (replace if real data turns up): Wary Forest Prowler (67071) guid 8228640, The Jade Forest: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8228640;

-- generated (replace if real data turns up): Windward Alpha (67085) guid 8164010, The Jade Forest: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8164010;

-- generated (replace if real data turns up): Pearlfin Poolwatcher (56701) guid 8167618, The Jade Forest: patrols its camp (14 guards, none walking): stops by Pearlfin Poolwatcher, Pearlfin Poolwatcher, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81676180;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81676180,1,-140.587,-2447.180,18.086,2.1708,9000,0,0,100,0),
(81676180,2,-167.577,-2442.276,21.890,2.9619,6000,0,0,100,0),
(81676180,3,-150.522,-2458.422,15.250,3.9886,8000,0,0,100,0),
(81676180,4,-149.330,-2453.330,15.780,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8167618,81676180,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=56701 ON DUPLICATE KEY UPDATE `path_id`=81676180;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8167618;

-- generated (replace if real data turns up): Pearlfin Poolwatcher (56701) guid 8167615, The Jade Forest: patrols its camp (14 guards, none walking): stops by Pearlfin Poolwatcher, Pearlfin Poolwatcher, Pearlfin Poolwatcher, Pearlfin Poolwatcher, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81676150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81676150,1,-152.509,-2460.670,15.913,1.3898,10000,0,0,100,0),
(81676150,2,-149.330,-2453.330,15.780,0.0000,0,0,0,100,0),
(81676150,3,-142.574,-2449.428,17.450,0.8470,8000,0,0,100,0),
(81676150,4,-168.461,-2443.913,21.780,2.3316,4000,0,0,100,0),
(81676150,5,-154.670,-2457.870,15.780,0.0000,0,0,0,100,0),
(81676150,6,-154.400,-2459.470,15.780,0.0000,0,0,0,100,0),
(81676150,7,-156.000,-2461.330,16.040,0.0000,0,0,0,100,0),
(81676150,8,-159.730,-2463.470,16.310,0.0000,0,0,0,100,0),
(81676150,9,-159.952,-2475.711,13.110,4.2529,4000,0,0,100,0),
(81676150,10,-140.436,-2469.934,10.600,5.6287,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8167615,81676150,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=56701 ON DUPLICATE KEY UPDATE `path_id`=81676150;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8167615;

-- generated (replace if real data turns up): Guardian of the Dawn (63351) guid 8227584, The Jade Forest: patrols its camp (26 guards, none walking): stops by Guardian of the Dawn, Guardian of the Dawn, Guardian of the Dawn, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=82275840;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82275840,1,1600.450,-1800.570,259.977,2.1344,9000,0,0,100,0),
(82275840,2,1607.733,-1787.691,262.410,1.0561,5000,0,0,100,0),
(82275840,3,1596.795,-1783.126,261.930,1.7773,6000,0,0,100,0),
(82275840,4,1586.089,-1821.102,262.420,4.1020,5000,0,0,100,0),
(82275840,5,1594.400,-1806.670,260.110,0.0000,0,0,0,100,0),
(82275840,6,1597.070,-1802.400,260.110,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8227584,82275840,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63351 ON DUPLICATE KEY UPDATE `path_id`=82275840;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8227584;

-- generated (replace if real data turns up): Guardian of the Dawn (63351) guid 8227573, The Jade Forest: patrols its camp (26 guards, none walking): stops by Guardian of the Dawn, Dawn Watcher, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=82275730;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82275730,1,1513.120,-1923.580,256.611,5.7906,10000,0,0,100,0),
(82275730,2,1514.670,-1920.000,256.910,0.0000,0,0,0,100,0),
(82275730,3,1531.564,-1899.945,256.740,0.9081,8000,0,0,100,0),
(82275730,4,1526.400,-1914.670,256.650,0.0000,0,0,0,100,0),
(82275730,5,1525.870,-1920.000,256.650,0.0000,0,0,0,100,0),
(82275730,6,1526.130,-1921.070,256.650,0.0000,0,0,0,100,0),
(82275730,7,1531.470,-1930.930,256.910,0.0000,0,0,0,100,0),
(82275730,8,1535.606,-1931.126,257.450,5.9594,6000,0,0,100,0),
(82275730,9,1531.470,-1930.930,256.910,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8227573,82275730,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63351 ON DUPLICATE KEY UPDATE `path_id`=82275730;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8227573;

-- generated (replace if real data turns up): Guardian of the Dawn (63351) guid 8227569, The Jade Forest: patrols its camp (26 guards, none walking): stops by Guardian of the Dawn, Guardian of the Dawn, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=82275690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82275690,1,1476.190,-1966.190,230.180,3.2066,10000,0,0,100,0),
(82275690,2,1472.000,-1962.670,231.050,0.0000,0,0,0,100,0),
(82275690,3,1460.868,-1959.631,229.000,2.7371,4000,0,0,100,0),
(82275690,4,1464.800,-1963.470,230.250,0.0000,0,0,0,100,0),
(82275690,5,1465.870,-1970.400,229.450,0.0000,0,0,0,100,0),
(82275690,6,1457.954,-1985.072,228.030,3.9444,8000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8227569,82275690,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63351 ON DUPLICATE KEY UPDATE `path_id`=82275690;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8227569;

-- generated (replace if real data turns up): Guardian of the Dawn (63351) guid 8227570, The Jade Forest: patrols its camp (26 guards, none walking): stops by Guardian of the Dawn, Keg Runner Lee, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=82275700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82275700,1,1488.670,-1819.760,246.141,1.0389,10000,0,0,100,0),
(82275700,2,1495.452,-1806.280,245.900,1.1047,6000,0,0,100,0),
(82275700,3,1498.060,-1831.136,246.250,5.4024,8000,0,0,100,0),
(82275700,4,1493.330,-1824.270,246.250,0.0000,0,0,0,100,0),
(82275700,5,1489.870,-1820.530,246.250,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8227570,82275700,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63351 ON DUPLICATE KEY UPDATE `path_id`=82275700;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8227570;

-- generated (replace if real data turns up): Guardian of the Dawn (63351) guid 8227574, The Jade Forest: patrols its camp (26 guards, none walking): stops by Singegruff, Lorewalker Cho, Keg Runner Lee, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=82275740;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82275740,1,1517.170,-1828.610,246.199,2.6961,6000,0,0,100,0),
(82275740,2,1527.409,-1809.048,246.290,1.0886,7000,0,0,100,0),
(82275740,3,1506.475,-1807.077,246.250,2.0318,7000,0,0,100,0),
(82275740,4,1502.858,-1832.637,246.250,3.4159,8000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8227574,82275740,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63351 ON DUPLICATE KEY UPDATE `path_id`=82275740;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8227574;

-- generated (replace if real data turns up): Skyfire Marine (66300) guid 8166609, The Jade Forest: patrols its camp (7 guards, none walking): stops by Skyfire Marine, Skyfire Marine, Skyfire Marine, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81666090;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81666090,1,-760.543,-1642.300,9.997,1.4866,7000,0,0,100,0),
(81666090,2,-768.797,-1625.764,17.260,2.0338,8000,0,0,100,0),
(81666090,3,-765.870,-1637.070,10.300,0.0000,0,0,0,100,0),
(81666090,4,-766.400,-1642.670,10.300,0.0000,0,0,0,100,0),
(81666090,5,-777.044,-1670.042,6.100,4.1758,8000,0,0,100,0),
(81666090,6,-746.670,-1664.000,9.770,0.0000,0,0,0,100,0),
(81666090,7,-729.786,-1659.891,14.480,5.7637,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8166609,81666090,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=66300 ON DUPLICATE KEY UPDATE `path_id`=81666090;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8166609;

-- generated (replace if real data turns up): Skyfire Marine (66300) guid 8166688, The Jade Forest: patrols its camp (12 guards, none walking): stops by Skyfire Marine, Skyfire Marine, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81666880;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81666880,1,-827.774,-1746.720,8.368,1.7052,9000,0,0,100,0),
(81666880,2,-836.513,-1757.270,8.900,4.0206,5000,0,0,100,0),
(81666880,3,-825.756,-1759.686,8.590,4.8668,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8166688,81666880,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=66300 ON DUPLICATE KEY UPDATE `path_id`=81666880;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8166688;

-- generated (replace if real data turns up): Garrosh'ar Grunt (66457) guid 8166617, The Jade Forest: patrols its camp (15 guards, none walking): stops by Garrosh'ar Grunt, Garrosh'ar Grunt, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81666170;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81666170,1,-728.469,-1664.910,13.941,2.9941,7000,0,0,100,0),
(81666170,2,-725.070,-1653.330,15.630,0.0000,0,0,0,100,0),
(81666170,3,-723.470,-1653.070,15.900,0.0000,0,0,0,100,0),
(81666170,4,-713.009,-1652.278,16.570,0.6851,7000,0,0,100,0),
(81666170,5,-741.870,-1650.400,11.100,0.0000,0,0,0,100,0),
(81666170,6,-756.932,-1638.836,9.830,2.4000,8000,0,0,100,0),
(81666170,7,-746.670,-1642.670,9.770,0.0000,0,0,0,100,0),
(81666170,8,-745.870,-1646.400,9.770,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8166617,81666170,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=66457 ON DUPLICATE KEY UPDATE `path_id`=81666170;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8166617;

-- generated (replace if real data turns up): Garrosh'ar Grunt (66457) guid 8166660, The Jade Forest: patrols its camp (15 guards, none walking): stops by Garrosh'ar Grunt, Garrosh'ar Gear-Greaser, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81666600;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81666600,1,-682.762,-1704.110,16.789,0.6466,7000,0,0,100,0),
(81666600,2,-650.400,-1683.200,14.300,0.0000,0,0,0,100,0),
(81666600,3,-648.392,-1681.470,14.180,0.5825,8000,0,0,100,0),
(81666600,4,-664.530,-1669.600,15.900,0.0000,0,0,0,100,0),
(81666600,5,-685.400,-1662.394,17.400,1.6339,7000,0,0,100,0),
(81666600,6,-691.200,-1675.730,16.170,0.0000,0,0,0,100,0),
(81666600,7,-690.930,-1677.070,15.370,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8166660,81666600,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=66457 ON DUPLICATE KEY UPDATE `path_id`=81666600;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8166660;

-- generated (replace if real data turns up): Garrosh'ar Grunt (66457) guid 8166579, The Jade Forest: patrols its camp (15 guards, none walking): stops by Garrosh'ar Grunt, Garrosh'ar Gear-Greaser, Garrosh'ar Grunt, Garrosh'ar Gear-Greaser, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81665790;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81665790,1,-710.686,-1650.380,16.431,3.9546,8000,0,0,100,0),
(81665790,2,-707.477,-1626.134,19.980,1.4392,6000,0,0,100,0),
(81665790,3,-724.442,-1639.311,18.000,2.4640,7000,0,0,100,0),
(81665790,4,-726.146,-1663.012,14.390,3.8267,7000,0,0,100,0),
(81665790,5,-688.412,-1658.385,17.710,5.9382,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8166579,81665790,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=66457 ON DUPLICATE KEY UPDATE `path_id`=81665790;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8166579;
