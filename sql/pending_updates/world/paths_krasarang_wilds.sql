-- Creature movement fixes: krasarang wilds
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- from LoA: Dojani Reclaimer (58227) guid 8180797, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8180797;

-- generated (replace if real data turns up): Sleeping Guardian (58419) guid 8180691, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8180691;

-- generated (replace if real data turns up): Sleeping Guardian (58419) guid 8180708, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8180708;

-- from LoA: Dustback Mushan (58533) guid 8160918, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8160918;

-- from LoA: Murkscale Striker (58631) guid 8181098, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181098;

-- from LoA: Murkscale Striker (58631) guid 8181099, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181099;

-- from LoA: Murkscale Striker (58631) guid 8181182, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181182;

-- from LoA: Murkscale Striker (58631) guid 8181188, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181188;

-- from LoA: Murkscale Striker (58631) guid 8181196, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181196;

-- from LoA: Murkscale Striker (58631) guid 8181202, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181202;

-- from LoA: Murkscale Striker (58631) guid 8181208, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181208;

-- from LoA: Murkscale Striker (58631) guid 8181212, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181212;

-- from LoA: Murkscale Striker (58631) guid 8181231, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181231;

-- from LoA: Murkscale Striker (58631) guid 8181238, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8181238;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181865, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181865;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181866, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181866;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181869, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181869;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181885, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181885;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181906, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181906;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181907, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181907;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181913, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181913;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181914, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181914;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181915, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181915;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181916, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181916;

-- generated (replace if real data turns up): Ruined Guardian (58645) guid 8181917, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181917;

-- generated (replace if real data turns up): Wild Shaghorn (58892) guid 8180118, Krasarang Wilds: wander radius 15 yd reached a drop (radius cut to 5.4 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=8180118;

-- generated (replace if real data turns up): Riverblade Bloodletter (58981) guid 9621067, Krasarang Wilds: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9621067;

-- generated (replace if real data turns up): Riverblade Bloodletter (58983) guid 9621061, Krasarang Wilds: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9621061;

-- generated (replace if real data turns up): Krasari Huntress (59116) guid 8180359, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8180359;

-- generated (replace if real data turns up): Krasari Prowler (59196) guid 8162157, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8162157;

-- from LoA: Krasari Prowler (59196) guid 8180766, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=6.0 WHERE `guid`=8180766;

-- from LoA: Deceased Mortbreath (60279) guid 8182132, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182132;

-- from LoA: Deceased Mortbreath (60279) guid 8182143, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182143;

-- from LoA: Deceased Mortbreath (60279) guid 8182144, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182144;

-- from LoA: Deceased Mortbreath (60279) guid 8182145, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182145;

-- from LoA: Deceased Mortbreath (60279) guid 8182146, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182146;

-- from LoA: Deceased Mortbreath (60279) guid 8182147, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182147;

-- from LoA: Deceased Mortbreath (60279) guid 8182150, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182150;

-- from LoA: Deceased Mortbreath (60279) guid 8182151, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182151;

-- from LoA: Deceased Mortbreath (60279) guid 8182152, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182152;

-- from LoA: Deceased Mortbreath (60279) guid 8182153, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182153;

-- from LoA: Deceased Mortbreath (60279) guid 8182154, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182154;

-- from LoA: Deceased Mortbreath (60279) guid 8182155, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182155;

-- from LoA: Deceased Mortbreath (60279) guid 8182156, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182156;

-- from LoA: Deceased Mortbreath (60279) guid 8182160, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182160;

-- from LoA: Deceased Mortbreath (60279) guid 8182161, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182161;

-- from LoA: Deceased Mortbreath (60279) guid 8182162, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182162;

-- from LoA: Deceased Mortbreath (60279) guid 8182163, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182163;

-- from LoA: Deceased Mortbreath (60279) guid 8182164, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182164;

-- from LoA: Deceased Mortbreath (60279) guid 8182165, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182165;

-- from LoA: Deceased Mortbreath (60279) guid 8182166, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182166;

-- from LoA: Deceased Mortbreath (60279) guid 8182167, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182167;

-- from LoA: Deceased Mortbreath (60279) guid 8182168, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182168;

-- from LoA: Deceased Mortbreath (60279) guid 8182169, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182169;

-- from LoA: Deceased Mortbreath (60279) guid 8182170, Krasarang Wilds: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8182170;

-- generated (replace if real data turns up): Spirit of the Crane (60487) guid 8182054, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182054;

-- generated (replace if real data turns up): Cobalt Hammerhead (61027) guid 8180507, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8180507;

-- generated (replace if real data turns up): Cobalt Hammerhead (61027) guid 8180523, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8180523;

-- generated (replace if real data turns up): Angler Chris (65382) guid 8182223, Krasarang Wilds: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8182223;

-- generated (replace if real data turns up): Grant (65384) guid 8182222, Krasarang Wilds: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8182222;

-- generated (replace if real data turns up): Krasarang Frog (66069) guid 9621350, Krasarang Wilds: wander radius 9 yd reached a drop (radius cut to 3.2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.2 WHERE `guid`=9621350;

-- generated (replace if real data turns up): Krasarang Frog (66069) guid 9621348, Krasarang Wilds: wander radius 9 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=9621348;

-- generated (replace if real data turns up): Krasarang Frog (66069) guid 9621343, Krasarang Wilds: wander radius 9 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=9621343;

-- generated (replace if real data turns up): Krasarang Frog (66069) guid 9621342, Krasarang Wilds: wander radius 9 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=9621342;

-- generated (replace if real data turns up): Krasarang Frog (66069) guid 9621372, Krasarang Wilds: wander radius 9 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=9621372;

-- generated (replace if real data turns up): Krasarang Frog (66069) guid 9621383, Krasarang Wilds: wander radius 9 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=9621383;

-- generated (replace if real data turns up): Krasarang Frog (66069) guid 9621386, Krasarang Wilds: wander radius 9 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=9621386;

-- generated (replace if real data turns up): Krasarang Frog (66069) guid 9621390, Krasarang Wilds: wander radius 9 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.4 WHERE `guid`=9621390;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181178, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181178;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181180, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181180;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181187, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181187;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181190, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181190;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181193, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181193;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181197, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181197;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181200, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181200;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181460, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181460;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181464, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181464;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181467, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181467;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181468, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181468;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181475, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181475;

-- generated (replace if real data turns up): Fallstrider (66892) guid 8181482, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8181482;

-- generated (replace if real data turns up): Grease Worker (67281) guid 8183090, Krasarang Wilds: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8183090;

-- generated (replace if real data turns up): Drudge Mook (67284) guid 9922070, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922070;

-- generated (replace if real data turns up): Drudge Mook (67284) guid 9922069, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922069;

-- generated (replace if real data turns up): Drudge Mook (67284) guid 9922066, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922066;

-- generated (replace if real data turns up): Drudge Mook (67284) guid 9922062, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922062;

-- generated (replace if real data turns up): Drudge Mook (67284) guid 9922037, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922037;

-- generated (replace if real data turns up): Shieldwall Engineer (67441) guid 9921970, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9921970;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8182907, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182907;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8182960, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182960;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8182961, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182961;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8182970, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182970;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8182975, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182975;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8182988, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182988;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8182993, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182993;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8182998, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182998;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8183016, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183016;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 8183030, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183030;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 9786260, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9786260;

-- generated (replace if real data turns up): Agitated Shale Spider (67759) guid 9786262, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9786262;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182689, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182689;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182799, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182799;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182863, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182863;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182865, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182865;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182875, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182875;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182884, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182884;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182885, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182885;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182886, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182886;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8182919, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182919;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183033, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183033;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183036, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183036;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183037, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183037;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183047, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183047;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183120, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183120;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183123, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183123;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183127, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183127;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183132, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183132;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183134, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183134;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183138, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183138;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183143, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183143;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183153, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183153;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183157, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183157;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183158, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183158;

-- generated (replace if real data turns up): Polluted Viseclaw (67896) guid 8183164, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183164;

-- generated (replace if real data turns up): Shieldwall Engineer (67971) guid 9922105, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922105;

-- generated (replace if real data turns up): Shieldwall Engineer (67971) guid 9922086, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922086;

-- generated (replace if real data turns up): Shieldwall Engineer (67971) guid 9922077, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922077;

-- generated (replace if real data turns up): Shieldwall Engineer (67971) guid 9922075, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922075;

-- generated (replace if real data turns up): Shieldwall Engineer (67971) guid 9922074, Krasarang Wilds: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922074;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182661, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182661;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182680, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182680;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182684, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182684;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182687, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182687;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182688, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182688;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182694, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182694;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182862, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182862;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182869, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182869;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182874, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182874;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182876, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182876;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182877, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182877;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182878, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182878;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182880, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182880;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182881, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182881;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182882, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182882;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182890, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182890;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182894, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182894;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182896, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182896;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182903, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182903;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8182925, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8182925;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183018, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183018;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183023, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183023;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183029, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183029;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183041, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183041;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183043, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183043;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183046, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183046;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183049, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183049;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183066, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183066;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183141, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183141;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183142, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183142;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183144, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183144;

-- generated (replace if real data turns up): Polluted Viseclaw Scuttler (68584) guid 8183156, Krasarang Wilds: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183156;

-- generated (replace if real data turns up): Horde Grunt (67903) guid 9922244, Krasarang Wilds: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922244;

-- generated (replace if real data turns up): Horde Grunt (67903) guid 9922241, Krasarang Wilds: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922241;

-- generated (replace if real data turns up): Horde Grunt (67903) guid 9922239, Krasarang Wilds: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9922239;

-- generated (replace if real data turns up): Anglers Expedition Defender (60774) guid 8180567, Krasarang Wilds: patrols its camp (15 guards, none walking): stops by Anglers Expedition Defender, Anglers Expedition Defender, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81805670;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81805670,1,-1432.120,33.052,-0.189,5.4740,7000,0,0,100,0),
(81805670,2,-1420.530,36.270,1.140,0.0000,0,0,0,100,0),
(81805670,3,-1406.729,41.728,2.500,0.3292,8000,0,0,100,0),
(81805670,4,-1413.114,5.042,0.890,5.3085,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8180567,81805670,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60774 ON DUPLICATE KEY UPDATE `path_id`=81805670;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8180567;

-- generated (replace if real data turns up): Anglers Expedition Defender (60774) guid 8180572, Krasarang Wilds: patrols its camp (15 guards, none walking): stops by Anglers Expedition Defender, Anglers Expedition Defender, Anglers Expedition Defender, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81805720;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81805720,1,-1359.120,27.047,3.717,6.1233,8000,0,0,100,0),
(81805720,2,-1380.365,39.749,3.180,2.6027,7000,0,0,100,0),
(81805720,3,-1383.200,33.070,2.740,0.0000,0,0,0,100,0),
(81805720,4,-1383.730,31.730,3.540,0.0000,0,0,0,100,0),
(81805720,5,-1381.870,30.130,3.800,0.0000,0,0,0,100,0),
(81805720,6,-1381.330,28.800,2.740,0.0000,0,0,0,100,0),
(81805720,7,-1386.002,6.849,2.230,3.7860,6000,0,0,100,0),
(81805720,8,-1351.592,0.976,2.620,4.9935,5000,0,0,100,0),
(81805720,9,-1355.730,9.330,2.740,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8180572,81805720,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60774 ON DUPLICATE KEY UPDATE `path_id`=81805720;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8180572;

-- generated (replace if real data turns up): Anglers Expedition Defender (60774) guid 8180537, Krasarang Wilds: patrols its camp (15 guards, none walking): stops by Anglers Expedition Defender, Anglers Expedition Defender, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81805370;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81805370,1,-1414.410,81.396,0.733,5.3631,8000,0,0,100,0),
(81805370,2,-1418.670,54.670,1.140,0.0000,0,0,0,100,0),
(81805370,3,-1418.670,53.330,1.400,0.0000,0,0,0,100,0),
(81805370,4,-1417.600,46.400,1.670,0.0000,0,0,0,100,0),
(81805370,5,-1417.070,44.270,1.670,0.0000,0,0,0,100,0),
(81805370,6,-1417.330,42.670,1.670,0.0000,0,0,0,100,0),
(81805370,7,-1417.600,41.600,1.670,0.0000,0,0,0,100,0),
(81805370,8,-1418.930,41.330,1.400,0.0000,0,0,0,100,0),
(81805370,9,-1419.323,43.681,1.400,4.5829,8000,0,0,100,0),
(81805370,10,-1418.930,41.330,1.400,0.0000,0,0,0,100,0),
(81805370,11,-1417.600,41.600,1.670,0.0000,0,0,0,100,0),
(81805370,12,-1410.130,54.670,2.200,0.0000,0,0,0,100,0),
(81805370,13,-1410.400,56.530,2.200,0.0000,0,0,0,100,0),
(81805370,14,-1411.818,61.018,1.940,4.8389,4000,0,0,100,0),
(81805370,15,-1409.600,60.800,3.540,0.0000,0,0,0,100,0),
(81805370,16,-1409.070,61.600,3.540,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8180537,81805370,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60774 ON DUPLICATE KEY UPDATE `path_id`=81805370;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8180537;

-- generated (replace if real data turns up): Bloodhilt Honor Guard (67334) guid 8182846, Krasarang Wilds: patrols its camp (29 guards, none walking): stops by Bloodhilt Honor Guard, Bloodhilt Honor Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81828460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81828460,1,-1789.550,2385.150,14.189,3.0387,9000,0,0,100,0),
(81828460,2,-1815.267,2389.203,15.990,2.9853,5000,0,0,100,0),
(81828460,3,-1807.435,2375.737,15.330,3.6261,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8182846,81828460,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=67334 ON DUPLICATE KEY UPDATE `path_id`=81828460;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8182846;

-- generated (replace if real data turns up): Dominance Grunt (67357) guid 9696121, Krasarang Wilds: patrols its camp (29 guards, none walking): stops by Dominance Grunt, Heavy Mook, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96961210;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96961210,1,-2104.230,2473.750,2.106,2.0877,6000,0,0,100,0),
(96961210,2,-2123.098,2486.721,3.080,2.5393,7000,0,0,100,0),
(96961210,3,-2086.140,2467.394,8.270,5.9453,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9696121,96961210,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=67357 ON DUPLICATE KEY UPDATE `path_id`=96961210;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9696121;

-- generated (replace if real data turns up): Bloodhilt Honor Guard (67334) guid 8182818, Krasarang Wilds: patrols its camp (29 guards, none walking): stops by Bloodhilt Honor Guard, Warlord Bloodhilt, Bloodhilt Honor Guard, Bloodhilt Honor Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81828180;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81828180,1,-1810.090,2374.340,14.533,2.7193,7000,0,0,100,0),
(81828180,2,-1792.205,2383.753,15.270,0.4845,6000,0,0,100,0),
(81828180,3,-1823.287,2377.584,14.050,2.9006,8000,0,0,100,0),
(81828180,4,-1822.402,2366.475,13.420,3.7101,4000,0,0,100,0),
(81828180,5,-1799.528,2355.855,15.640,5.2315,5000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8182818,81828180,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=67334 ON DUPLICATE KEY UPDATE `path_id`=81828180;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8182818;

-- generated (replace if real data turns up): Bloodhilt Honor Guard (67334) guid 8182787, Krasarang Wilds: patrols its camp (29 guards, none walking): stops by Bloodhilt Honor Guard, Dominance Raider, Heavy Mook, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81827870;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81827870,1,-1913.700,2376.430,8.096,3.1420,6000,0,0,100,0),
(81827870,2,-1902.574,2402.589,5.890,1.1687,4000,0,0,100,0),
(81827870,3,-1914.533,2394.613,7.110,1.6166,7000,0,0,100,0),
(81827870,4,-1926.670,2377.070,7.590,0.0000,0,0,0,100,0),
(81827870,5,-1945.302,2358.754,9.310,3.6516,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8182787,81827870,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=67334 ON DUPLICATE KEY UPDATE `path_id`=81827870;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8182787;

-- generated (replace if real data turns up): Dominance Grunt (67357) guid 8182735, Krasarang Wilds: patrols its camp (29 guards, none walking): stops by Dominance Grunt, Heavy Mook, Heavy Mook, Heavy Mook, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81827350;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81827350,1,-2033.580,2486.100,7.599,2.7172,7000,0,0,100,0),
(81827350,2,-2032.168,2511.195,9.150,1.5146,5000,0,0,100,0),
(81827350,3,-2036.612,2501.010,7.560,1.7714,7000,0,0,100,0),
(81827350,4,-2036.530,2488.800,7.590,0.0000,0,0,0,100,0),
(81827350,5,-2036.530,2486.400,7.590,0.0000,0,0,0,100,0),
(81827350,6,-2039.427,2462.194,7.670,4.4725,4000,0,0,100,0),
(81827350,7,-2026.670,2474.670,7.590,0.0000,0,0,0,100,0),
(81827350,8,-2019.446,2480.308,6.460,5.8942,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8182735,81827350,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=67357 ON DUPLICATE KEY UPDATE `path_id`=81827350;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8182735;

-- generated (replace if real data turns up): Dominance Grunt (67357) guid 8182708, Krasarang Wilds: patrols its camp (8 guards, none walking): stops by Dominance Battlemage, Dominance Grunt, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81827080;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81827080,1,-2229.710,2390.010,2.542,2.7922,6000,0,0,100,0),
(81827080,2,-2199.160,2398.902,4.050,0.2832,6000,0,0,100,0),
(81827080,3,-2214.018,2376.146,4.480,5.5596,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8182708,81827080,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=67357 ON DUPLICATE KEY UPDATE `path_id`=81827080;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8182708;
