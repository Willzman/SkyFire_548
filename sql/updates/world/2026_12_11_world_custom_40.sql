-- Natural movement: cataclysm zones
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/natfix.py (out-and-back flyers loop, tiny shuffles stand or wander) and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Suspicious Villager (47657) guid 4988, Tol Barad Peninsula: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=4988;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=4988;
DELETE FROM `waypoint_data` WHERE `id`=49880;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5051, Tol Barad Peninsula: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5051;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5051;
DELETE FROM `waypoint_data` WHERE `id`=50510;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5052, Tol Barad Peninsula: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5052;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5052;
DELETE FROM `waypoint_data` WHERE `id`=50520;

-- generated (replace if real data turns up): Darkwood Broodmother (46507) guid 5058, Tol Barad Peninsula: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5058;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5058;
DELETE FROM `waypoint_data` WHERE `id`=50580;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5062, Tol Barad Peninsula: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5062;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5062;
DELETE FROM `waypoint_data` WHERE `id`=50620;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5063, Tol Barad Peninsula: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5063;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5063;
DELETE FROM `waypoint_data` WHERE `id`=50630;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5069, Tol Barad Peninsula: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5069;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5069;
DELETE FROM `waypoint_data` WHERE `id`=50690;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5082, Tol Barad Peninsula: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5082;
DELETE FROM `waypoint_data` WHERE `id`=50820;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5094, Tol Barad Peninsula: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5094;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5094;
DELETE FROM `waypoint_data` WHERE `id`=50940;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5095, Tol Barad Peninsula: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5095;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5095;
DELETE FROM `waypoint_data` WHERE `id`=50950;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5098, Tol Barad Peninsula: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5098;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5098;
DELETE FROM `waypoint_data` WHERE `id`=50980;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5100, Tol Barad Peninsula: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5100;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5100;
DELETE FROM `waypoint_data` WHERE `id`=51000;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5101, Tol Barad Peninsula: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5101;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5101;
DELETE FROM `waypoint_data` WHERE `id`=51010;

-- generated (replace if real data turns up): Darkwood Broodmother (46507) guid 5105, Tol Barad Peninsula: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5105;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5105;
DELETE FROM `waypoint_data` WHERE `id`=51050;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5106, Tol Barad Peninsula: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5106;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5106;
DELETE FROM `waypoint_data` WHERE `id`=51060;

-- generated (replace if real data turns up): Darkwood Broodmother (46507) guid 5110, Tol Barad Peninsula: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5110;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5110;
DELETE FROM `waypoint_data` WHERE `id`=51100;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5112, Tol Barad Peninsula: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5112;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5112;
DELETE FROM `waypoint_data` WHERE `id`=51120;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5114, Tol Barad Peninsula: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5114;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5114;
DELETE FROM `waypoint_data` WHERE `id`=51140;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5115, Tol Barad Peninsula: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5115;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5115;
DELETE FROM `waypoint_data` WHERE `id`=51150;

-- generated (replace if real data turns up): Darkwood Broodmother (46507) guid 5121, Tol Barad Peninsula: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5121;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5121;
DELETE FROM `waypoint_data` WHERE `id`=51210;

-- generated (replace if real data turns up): Darkwood Hatchling (46509) guid 5132, Tol Barad Peninsula: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5132;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5132;
DELETE FROM `waypoint_data` WHERE `id`=51320;

-- generated (replace if real data turns up): Squirrel (1412) guid 5194, Tol Barad Peninsula: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5194;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5194;
DELETE FROM `waypoint_data` WHERE `id`=51940;

-- generated (replace if real data turns up): Crazed Soldier (46989) guid 5245, Tol Barad Peninsula: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=5245;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5245;
DELETE FROM `waypoint_data` WHERE `id`=52450;

-- generated (replace if real data turns up): Crazed Soldier (46989) guid 5254, Tol Barad Peninsula: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=5254;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5254;
DELETE FROM `waypoint_data` WHERE `id`=52540;

-- generated (replace if real data turns up): Spiny Tidecrawler (46606) guid 5264, Tol Barad Peninsula: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5264;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5264;
DELETE FROM `waypoint_data` WHERE `id`=52640;

-- generated (replace if real data turns up): Spiny Tidecrawler (46606) guid 5270, Tol Barad Peninsula: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5270;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5270;
DELETE FROM `waypoint_data` WHERE `id`=52700;

-- generated (replace if real data turns up): Forgotten Ghoul (46569) guid 5485, Tol Barad Peninsula: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=5485;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5485;
DELETE FROM `waypoint_data` WHERE `id`=54850;

-- generated (replace if real data turns up): Forgotten Ghoul (46569) guid 5494, Tol Barad Peninsula: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=5494;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5494;
DELETE FROM `waypoint_data` WHERE `id`=54940;

-- generated (replace if real data turns up): Hobart Grapplehammer (48494) guid 222719, Kezan: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=222719;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=222719;
DELETE FROM `waypoint_data` WHERE `id`=2227190;

-- generated (replace if real data turns up): Black Rat (2110) guid 222765, Kezan: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222765;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=222765;
DELETE FROM `waypoint_data` WHERE `id`=2227650;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222827, Kezan: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222827;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=222827;
DELETE FROM `waypoint_data` WHERE `id`=2228270;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222830, Kezan: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222830;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=222830;
DELETE FROM `waypoint_data` WHERE `id`=2228300;

-- generated (replace if real data turns up): Tunneling Worm (34865) guid 222831, Kezan: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=222831;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=222831;
DELETE FROM `waypoint_data` WHERE `id`=2228310;

-- generated (replace if real data turns up): Pyrite Rockling (44947) guid 226193, Deepholm: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=226193;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=226193;
DELETE FROM `waypoint_data` WHERE `id`=2261930;

-- generated (replace if real data turns up): Energized Geode (43254) guid 227062, Deepholm: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=227062;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227062;
DELETE FROM `waypoint_data` WHERE `id`=2270620;

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 227412, Deepholm: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=227412;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227412;
DELETE FROM `waypoint_data` WHERE `id`=2274120;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227447, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=227447;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227447;
DELETE FROM `waypoint_data` WHERE `id`=2274470;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227456, Deepholm: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=227456;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227456;
DELETE FROM `waypoint_data` WHERE `id`=2274560;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 227500, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=227500;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227500;
DELETE FROM `waypoint_data` WHERE `id`=2275000;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 227501, Deepholm: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=227501;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=227501;
DELETE FROM `waypoint_data` WHERE `id`=2275010;

-- generated (replace if real data turns up): Living Blood (43123) guid 228115, Deepholm: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=228115;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228115;
DELETE FROM `waypoint_data` WHERE `id`=2281150;

-- generated (replace if real data turns up): Fungal Moth (49847) guid 228223, Deepholm: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=228223;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228223;
DELETE FROM `waypoint_data` WHERE `id`=2282230;

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 228267, Deepholm: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=228267;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228267;
DELETE FROM `waypoint_data` WHERE `id`=2282670;

-- generated (replace if real data turns up): Greater Quicksilver Ooze (44988) guid 228270, Deepholm: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=228270;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228270;
DELETE FROM `waypoint_data` WHERE `id`=2282700;

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 228284, Deepholm: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=228284;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228284;
DELETE FROM `waypoint_data` WHERE `id`=2282840;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 228289, Deepholm: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=228289;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228289;
DELETE FROM `waypoint_data` WHERE `id`=2282890;

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 228314, Deepholm: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=228314;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228314;
DELETE FROM `waypoint_data` WHERE `id`=2283140;

-- generated (replace if real data turns up): Jadecrest Basilisk (43981) guid 228469, Deepholm: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=228469;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228469;
DELETE FROM `waypoint_data` WHERE `id`=2284690;

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 228571, Deepholm: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=228571;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228571;
DELETE FROM `waypoint_data` WHERE `id`=2285710;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 228625, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=228625;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=228625;
DELETE FROM `waypoint_data` WHERE `id`=2286250;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 229251, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=229251;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=229251;
DELETE FROM `waypoint_data` WHERE `id`=2292510;

-- generated (replace if real data turns up): Stone Trogg Reinforcement (43960) guid 229751, Deepholm: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=229751;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=229751;
DELETE FROM `waypoint_data` WHERE `id`=2297510;

-- generated (replace if real data turns up): Fungal Moth (49847) guid 230279, Deepholm: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=230279;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=230279;
DELETE FROM `waypoint_data` WHERE `id`=2302790;

-- generated (replace if real data turns up): Mercurial Ooze (43158) guid 231181, Deepholm: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=231181;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231181;
DELETE FROM `waypoint_data` WHERE `id`=2311810;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 231657, Deepholm: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=231657;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231657;
DELETE FROM `waypoint_data` WHERE `id`=2316570;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 231666, Deepholm: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=231666;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231666;
DELETE FROM `waypoint_data` WHERE `id`=2316660;

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 231717, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=231717;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231717;
DELETE FROM `waypoint_data` WHERE `id`=2317170;

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 231737, Deepholm: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=231737;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231737;
DELETE FROM `waypoint_data` WHERE `id`=2317370;

-- generated (replace if real data turns up): Energized Geode (43254) guid 231860, Deepholm: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=231860;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=231860;
DELETE FROM `waypoint_data` WHERE `id`=2318600;

-- generated (replace if real data turns up): Crimson Shale Spider (44425) guid 232572, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=232572;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=232572;
DELETE FROM `waypoint_data` WHERE `id`=2325720;

-- generated (replace if real data turns up): Topaz Shale Hatchling (49859) guid 232596, Deepholm: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=232596;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=232596;
DELETE FROM `waypoint_data` WHERE `id`=2325960;

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 232729, Deepholm: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=232729;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=232729;
DELETE FROM `waypoint_data` WHERE `id`=2327290;

-- generated (replace if real data turns up): Verlok Grubthumper (43367) guid 232748, Deepholm: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=232748;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=232748;
DELETE FROM `waypoint_data` WHERE `id`=2327480;

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 232750, Deepholm: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=232750;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=232750;
DELETE FROM `waypoint_data` WHERE `id`=2327500;

-- generated (replace if real data turns up): Verlok Shroomtender (43368) guid 232762, Deepholm: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=232762;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=232762;
DELETE FROM `waypoint_data` WHERE `id`=2327620;

-- generated (replace if real data turns up): Forsaken Invader (38363) guid 233553, Gilneas: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=233553;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=233553;
DELETE FROM `waypoint_data` WHERE `id`=2335530;

-- generated (replace if real data turns up): Deer (883) guid 234768, Gilneas: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=234768;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234768;
DELETE FROM `waypoint_data` WHERE `id`=2347680;

-- generated (replace if real data turns up): Wild Horse (37785) guid 234931, Gilneas: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=234931;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234931;
DELETE FROM `waypoint_data` WHERE `id`=2349310;

-- generated (replace if real data turns up): Wild Horse (37785) guid 234932, Gilneas: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=234932;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234932;
DELETE FROM `waypoint_data` WHERE `id`=2349320;

-- generated (replace if real data turns up): Wild Horse (37785) guid 234939, Gilneas: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=234939;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234939;
DELETE FROM `waypoint_data` WHERE `id`=2349390;

-- generated (replace if real data turns up): Wild Horse (37785) guid 234944, Gilneas: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=234944;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=234944;
DELETE FROM `waypoint_data` WHERE `id`=2349440;

-- generated (replace if real data turns up): Howling Banshee (37757) guid 235112, Gilneas: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=235112;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=235112;
DELETE FROM `waypoint_data` WHERE `id`=2351120;

-- generated (replace if real data turns up): Snake (2914) guid 235293, Gilneas: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=235293;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=235293;
DELETE FROM `waypoint_data` WHERE `id`=2352930;

-- generated (replace if real data turns up): Horrid Abomination (36231) guid 235698, Gilneas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=235698;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=235698;
DELETE FROM `waypoint_data` WHERE `id`=2356980;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236332, Gilneas City: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236332;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236332;
DELETE FROM `waypoint_data` WHERE `id`=2363320;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236398, Gilneas City: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236398;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236398;
DELETE FROM `waypoint_data` WHERE `id`=2363980;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236401, Gilneas City: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236401;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236401;
DELETE FROM `waypoint_data` WHERE `id`=2364010;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236427, Gilneas City: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236427;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236427;
DELETE FROM `waypoint_data` WHERE `id`=2364270;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236445, Gilneas City: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236445;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236445;
DELETE FROM `waypoint_data` WHERE `id`=2364450;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236452, Gilneas City: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236452;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236452;
DELETE FROM `waypoint_data` WHERE `id`=2364520;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236456, Gilneas City: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236456;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236456;
DELETE FROM `waypoint_data` WHERE `id`=2364560;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236466, Gilneas City: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236466;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236466;
DELETE FROM `waypoint_data` WHERE `id`=2364660;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236472, Gilneas City: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236472;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236472;
DELETE FROM `waypoint_data` WHERE `id`=2364720;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236483, Gilneas City: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236483;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236483;
DELETE FROM `waypoint_data` WHERE `id`=2364830;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236485, Gilneas City: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236485;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236485;
DELETE FROM `waypoint_data` WHERE `id`=2364850;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236490, Gilneas City: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236490;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236490;
DELETE FROM `waypoint_data` WHERE `id`=2364900;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236491, Gilneas City: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236491;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236491;
DELETE FROM `waypoint_data` WHERE `id`=2364910;

-- generated (replace if real data turns up): Bloodfang Ripper (35505) guid 236493, Gilneas City: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=236493;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=236493;
DELETE FROM `waypoint_data` WHERE `id`=2364930;

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 8187875, The Lost Isles: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8187875;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187875;
DELETE FROM `waypoint_data` WHERE `id`=81878750;

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 8187966, The Lost Isles: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8187966;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8187966;
DELETE FROM `waypoint_data` WHERE `id`=81879660;

-- generated (replace if real data turns up): Imprisoned Imp (47549) guid 8427041, Tol Barad: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8427041;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8427041;
DELETE FROM `waypoint_data` WHERE `id`=84270410;

-- generated (replace if real data turns up): Imprisoned Imp (47549) guid 8427048, Tol Barad: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8427048;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8427048;
DELETE FROM `waypoint_data` WHERE `id`=84270480;

-- generated (replace if real data turns up): Alliance Paladin Infantry (47600) guid 8427124, Tol Barad: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8427124;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8427124;
DELETE FROM `waypoint_data` WHERE `id`=84271240;

-- generated (replace if real data turns up): Snake (2914) guid 8427131, Tol Barad: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8427131;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8427131;
DELETE FROM `waypoint_data` WHERE `id`=84271310;

-- generated (replace if real data turns up): Verlok Basilisk Rider (42711) guid 9565603, Deepholm: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565603;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565603;
DELETE FROM `waypoint_data` WHERE `id`=95656030;

-- generated (replace if real data turns up): Deep Spider (49816) guid 9565667, Deepholm: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565667;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565667;
DELETE FROM `waypoint_data` WHERE `id`=95656670;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565679, Deepholm: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565679;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565679;
DELETE FROM `waypoint_data` WHERE `id`=95656790;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565680, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565680;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565680;
DELETE FROM `waypoint_data` WHERE `id`=95656800;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565681, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565681;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565681;
DELETE FROM `waypoint_data` WHERE `id`=95656810;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565683, Deepholm: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565683;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565683;
DELETE FROM `waypoint_data` WHERE `id`=95656830;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565684, Deepholm: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565684;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565684;
DELETE FROM `waypoint_data` WHERE `id`=95656840;

-- generated (replace if real data turns up): Emerald Shale Hatchling (49857) guid 9565689, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565689;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565689;
DELETE FROM `waypoint_data` WHERE `id`=95656890;

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565690, Deepholm: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565690;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565690;
DELETE FROM `waypoint_data` WHERE `id`=95656900;

-- generated (replace if real data turns up): Amethyst Shale Hatchling (49858) guid 9565702, Deepholm: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565702;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565702;
DELETE FROM `waypoint_data` WHERE `id`=95657020;

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 9565715, Deepholm: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565715;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565715;
DELETE FROM `waypoint_data` WHERE `id`=95657150;

-- generated (replace if real data turns up): Crimson Shale Hatchling (49929) guid 9565716, Deepholm: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565716;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565716;
DELETE FROM `waypoint_data` WHERE `id`=95657160;

-- generated (replace if real data turns up): Rat (4075) guid 9565725, The Lost Isles: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565725;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565725;
DELETE FROM `waypoint_data` WHERE `id`=95657250;

-- generated (replace if real data turns up): Lost Isles Mail Bird (39169) guid 9565814, The Lost Isles: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565814;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565814;
DELETE FROM `waypoint_data` WHERE `id`=95658140;

-- generated (replace if real data turns up): Putrid Worg (46570) guid 9565870, Tol Barad Peninsula: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9565870;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565870;
DELETE FROM `waypoint_data` WHERE `id`=95658700;

-- generated (replace if real data turns up): Rustberg Bandit (47627) guid 9565901, Tol Barad Peninsula: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9565901;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9565901;
DELETE FROM `waypoint_data` WHERE `id`=95659010;

-- generated (replace if real data turns up): Rustberg Bandit (47627) guid 9770201, Tol Barad Peninsula: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9770201;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9770201;
DELETE FROM `waypoint_data` WHERE `id`=97702010;

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920806, The Lost Isles: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9920806;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9920806;
DELETE FROM `waypoint_data` WHERE `id`=99208060;

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920818, The Lost Isles: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9920818;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9920818;
DELETE FROM `waypoint_data` WHERE `id`=99208180;

-- generated (replace if real data turns up): SI:7 Assassin (36092) guid 9920871, The Lost Isles: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9920871;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9920871;
DELETE FROM `waypoint_data` WHERE `id`=99208710;

-- generated (replace if real data turns up): Yngwie (38696) guid 9920996, The Lost Isles: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9920996;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9920996;
DELETE FROM `waypoint_data` WHERE `id`=99209960;

-- generated (replace if real data turns up): Oomlot Shaman (38644) guid 9921052, The Lost Isles: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9921052;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921052;
DELETE FROM `waypoint_data` WHERE `id`=99210520;

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921099, The Lost Isles: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9921099;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921099;
DELETE FROM `waypoint_data` WHERE `id`=99210990;

-- generated (replace if real data turns up): Goblin Zombie (38753) guid 9921341, The Lost Isles: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9921341;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9921341;
DELETE FROM `waypoint_data` WHERE `id`=99213410;

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226637, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=2266370;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2266370,1,1775.670,-216.305,125.295,0.4019,0,0,0,100,0),
(2266370,2,1774.750,-216.696,125.295,0.0000,0,0,0,100,0),
(2266370,3,1705.690,-233.080,78.720,0.0000,0,0,0,100,0),
(2266370,4,1658.440,-241.936,45.943,0.0000,0,0,0,100,0),
(2266370,5,1631.590,-247.800,35.998,0.0000,0,0,0,100,0),
(2266370,6,1596.550,-254.538,36.609,0.0000,0,0,0,100,0),
(2266370,7,1527.300,-258.396,49.915,0.0000,0,0,0,100,0),
(2266370,8,1437.970,-260.559,49.915,0.0000,0,0,0,100,0),
(2266370,9,1342.590,-254.458,49.915,0.0000,0,0,0,100,0),
(2266370,10,1292.740,-216.353,57.151,0.0000,0,0,0,100,0),
(2266370,11,1242.890,-178.248,64.387,0.0000,0,0,0,100,0),
(2266370,12,1194.070,-116.234,64.387,0.0000,0,0,0,100,0),
(2266370,13,1145.260,-54.221,64.387,0.0000,0,0,0,100,0),
(2266370,14,1145.260,-54.221,64.387,0.0000,0,0,0,100,0),
(2266370,15,1235.319,-77.376,73.088,0.0000,0,0,0,100,0),
(2266370,16,1325.377,-100.531,81.789,0.0000,0,0,0,100,0),
(2266370,17,1415.436,-123.686,90.490,0.0000,0,0,0,100,0),
(2266370,18,1505.494,-146.840,99.192,0.0000,0,0,0,100,0),
(2266370,19,1595.553,-169.995,107.893,0.0000,0,0,0,100,0),
(2266370,20,1685.611,-193.150,116.594,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226639, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=2266390;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2266390,1,1806.920,-248.606,137.274,5.1014,0,0,0,100,0),
(2266390,2,1806.540,-247.679,137.274,0.0000,0,0,0,100,0),
(2266390,3,1796.820,-219.424,103.669,0.0000,0,0,0,100,0),
(2266390,4,1775.370,-169.146,62.947,0.0000,0,0,0,100,0),
(2266390,5,1762.750,-136.533,45.114,0.0000,0,0,0,100,0),
(2266390,6,1752.130,-95.609,45.114,0.0000,0,0,0,100,0),
(2266390,7,1741.450,-45.139,50.085,0.0000,0,0,0,100,0),
(2266390,8,1741.025,7.413,64.912,0.0000,0,0,0,100,0),
(2266390,9,1740.600,59.965,79.739,0.0000,0,0,0,100,0),
(2266390,10,1748.080,144.865,106.521,0.0000,0,0,0,100,0),
(2266390,11,1748.080,144.865,106.521,0.0000,0,0,0,100,0),
(2266390,12,1762.790,46.497,114.209,0.0000,0,0,0,100,0),
(2266390,13,1777.500,-51.870,121.898,0.0000,0,0,0,100,0),
(2266390,14,1792.210,-150.238,129.586,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226704, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=2267040;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267040,1,1502.710,-253.987,86.728,4.1183,0,0,0,100,0),
(2267040,2,1503.270,-253.158,86.728,0.0000,0,0,0,100,0),
(2267040,3,1506.050,-249.286,86.548,0.0000,0,0,0,100,0),
(2267040,4,1518.810,-228.069,63.048,0.0000,0,0,0,100,0),
(2267040,5,1525.910,-217.311,58.104,0.0000,0,0,0,100,0),
(2267040,6,1543.220,-191.194,55.965,0.0000,0,0,0,100,0),
(2267040,7,1565.390,-154.481,60.687,0.0000,0,0,0,100,0),
(2267040,8,1581.650,-93.875,68.187,0.0000,0,0,0,100,0),
(2267040,9,1559.630,-36.636,68.187,0.0000,0,0,0,100,0),
(2267040,10,1537.610,20.602,68.187,0.0000,0,0,0,100,0),
(2267040,11,1524.390,38.681,105.440,0.0000,0,0,0,100,0),
(2267040,12,1511.170,56.760,103.760,0.0000,0,0,0,100,0),
(2267040,13,1497.950,74.838,98.590,0.0000,0,0,0,100,0),
(2267040,14,1484.730,92.917,68.187,0.0000,0,0,0,100,0),
(2267040,15,1471.510,110.996,68.187,0.0000,0,0,0,100,0),
(2267040,16,1458.290,129.075,68.187,0.0000,0,0,0,100,0),
(2267040,17,1458.290,129.075,68.187,0.0000,0,0,0,100,0),
(2267040,18,1469.395,33.309,72.822,0.0000,0,0,0,100,0),
(2267040,19,1480.500,-62.456,77.457,0.0000,0,0,0,100,0),
(2267040,20,1491.605,-158.222,82.093,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226705, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=2267050;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267050,1,1484.430,-109.738,91.536,2.5137,0,0,0,100,0),
(2267050,2,1485.240,-110.326,91.536,0.0000,0,0,0,100,0),
(2267050,3,1492.670,-115.031,88.697,0.0000,0,0,0,100,0),
(2267050,4,1510.070,-126.288,72.447,0.0000,0,0,0,100,0),
(2267050,5,1529.290,-140.163,67.253,0.0000,0,0,0,100,0),
(2267050,6,1559.210,-163.762,63.808,0.0000,0,0,0,100,0),
(2267050,7,1594.620,-190.293,77.364,0.0000,0,0,0,100,0),
(2267050,8,1649.560,-236.649,117.086,0.0000,0,0,0,100,0),
(2267050,9,1676.185,-276.754,158.572,0.0000,0,0,0,100,0),
(2267050,10,1702.810,-316.858,200.058,0.0000,0,0,0,100,0),
(2267050,11,1702.810,-316.858,200.058,0.0000,0,0,0,100,0),
(2267050,12,1648.215,-265.078,172.928,0.0000,0,0,0,100,0),
(2267050,13,1593.620,-213.298,145.797,0.0000,0,0,0,100,0),
(2267050,14,1539.025,-161.518,118.666,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226743, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=2267430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267430,1,1699.460,-315.067,110.640,5.2360,0,0,0,100,0),
(2267430,2,1698.960,-314.201,110.640,0.0000,0,0,0,100,0),
(2267430,3,1696.940,-301.773,114.679,0.0000,0,0,0,100,0),
(2267430,4,1694.930,-289.345,99.230,0.0000,0,0,0,100,0),
(2267430,5,1682.280,-250.819,62.035,0.0000,0,0,0,100,0),
(2267430,6,1669.570,-199.385,40.758,0.0000,0,0,0,100,0),
(2267430,7,1658.320,-145.240,40.758,0.0000,0,0,0,100,0),
(2267430,8,1636.320,-50.111,57.952,0.0000,0,0,0,100,0),
(2267430,9,1584.640,-2.628,72.202,0.0000,0,0,0,100,0),
(2267430,10,1500.400,-4.269,89.924,0.0000,0,0,0,100,0),
(2267430,11,1430.955,-13.208,101.132,0.0000,0,0,0,100,0),
(2267430,12,1361.510,-22.146,112.341,0.0000,0,0,0,100,0),
(2267430,13,1361.510,-22.146,112.341,0.0000,0,0,0,100,0),
(2267430,14,1429.100,-80.730,112.001,0.0000,0,0,0,100,0),
(2267430,15,1496.690,-139.314,111.661,0.0000,0,0,0,100,0),
(2267430,16,1564.280,-197.899,111.320,0.0000,0,0,0,100,0),
(2267430,17,1631.870,-256.483,110.980,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 226763, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=2267630;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2267630,1,1733.990,-276.426,108.076,3.5945,0,0,0,100,0),
(2267630,2,1734.890,-275.988,108.076,0.0000,0,0,0,100,0),
(2267630,3,1743.560,-271.144,102.702,0.0000,0,0,0,100,0),
(2267630,4,1792.770,-246.502,64.563,0.0000,0,0,0,100,0),
(2267630,5,1832.530,-224.193,40.785,0.0000,0,0,0,100,0),
(2267630,6,1857.660,-205.563,36.507,0.0000,0,0,0,100,0),
(2267630,7,1879.690,-185.620,37.757,0.0000,0,0,0,100,0),
(2267630,8,1896.160,-150.490,61.591,0.0000,0,0,0,100,0),
(2267630,9,1871.850,-126.253,95.352,0.0000,0,0,0,100,0),
(2267630,10,1825.820,-99.766,136.602,0.0000,0,0,0,100,0),
(2267630,11,1825.820,-99.766,136.602,0.0000,0,0,0,100,0),
(2267630,12,1795.210,-158.653,127.093,0.0000,0,0,0,100,0),
(2267630,13,1764.600,-217.539,117.585,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stonescale Drake (43971) guid 231126, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=2311260;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(2311260,1,-66.004,108.469,170.195,5.1204,0,0,0,100,0),
(2311260,2,-104.576,197.694,172.389,0.0000,0,0,0,100,0),
(2311260,3,-113.531,255.615,191.167,0.0000,0,0,0,100,0),
(2311260,4,-97.944,297.372,205.723,0.0000,0,0,0,100,0),
(2311260,5,-87.925,248.043,235.417,0.0000,0,0,0,100,0),
(2311260,6,-97.875,155.398,260.778,0.0000,0,0,0,100,0),
(2311260,7,-69.445,77.628,260.778,0.0000,0,0,0,100,0),
(2311260,8,-41.016,-0.142,260.778,0.0000,0,0,0,100,0),
(2311260,9,-60.892,-35.257,260.778,0.0000,0,0,0,100,0),
(2311260,10,-35.717,-98.389,265.620,0.0000,0,0,0,100,0),
(2311260,11,-2.502,-119.573,273.592,0.0000,0,0,0,100,0),
(2311260,12,50.590,-90.983,268.981,0.0000,0,0,0,100,0),
(2311260,13,24.238,-53.568,252.481,0.0000,0,0,0,100,0),
(2311260,14,15.134,-36.882,257.445,0.0000,0,0,0,100,0),
(2311260,15,-24.181,-3.892,218.639,0.0000,0,0,0,100,0),
(2311260,16,-31.960,30.257,187.306,0.0000,0,0,0,100,0),
(2311260,17,-66.004,108.469,170.195,0.0000,0,0,0,100,0),
(2311260,18,-104.576,197.694,172.389,0.0000,0,0,0,100,0),
(2311260,19,-113.531,255.615,191.167,1.7242,0,0,0,100,0),
(2311260,20,-89.768,182.042,180.681,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stone Drake (44077) guid 9565616, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95656160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95656160,1,2201.940,-212.943,169.576,0.3306,0,0,0,100,0),
(95656160,2,2200.990,-213.269,169.576,0.0000,0,0,0,100,0),
(95656160,3,2199.010,-212.472,156.465,0.0000,0,0,0,100,0),
(95656160,4,2183.570,-210.238,105.409,0.0000,0,0,0,100,0),
(95656160,5,2155.380,-201.370,72.604,0.0000,0,0,0,100,0),
(95656160,6,2096.360,-176.644,71.909,0.0000,0,0,0,100,0),
(95656160,7,2011.930,-172.977,71.909,0.0000,0,0,0,100,0),
(95656160,8,1951.050,-171.463,71.909,0.0000,0,0,0,100,0),
(95656160,9,1890.170,-169.948,71.909,0.0000,0,0,0,100,0),
(95656160,10,1841.050,-154.774,71.909,0.0000,0,0,0,100,0),
(95656160,11,1791.930,-139.599,71.909,0.0000,0,0,0,100,0),
(95656160,12,1729.120,-107.038,71.909,0.0000,0,0,0,100,0),
(95656160,13,1676.105,-90.764,71.909,0.0000,0,0,0,100,0),
(95656160,14,1623.090,-74.490,71.909,0.0000,0,0,0,100,0),
(95656160,15,1561.170,-56.557,50.937,0.0000,0,0,0,100,0),
(95656160,16,1494.240,-33.527,25.951,0.0000,0,0,0,100,0),
(95656160,17,1427.310,-10.496,0.965,0.0000,0,0,0,100,0),
(95656160,18,1370.030,19.526,-5.494,0.0000,0,0,0,100,0),
(95656160,19,1312.750,49.549,-11.952,0.0000,0,0,0,100,0),
(95656160,20,1312.750,49.549,-11.952,0.0000,0,0,0,100,0),
(95656160,21,1401.669,23.300,6.201,0.0000,0,0,0,100,0),
(95656160,22,1490.588,-2.949,24.354,0.0000,0,0,0,100,0),
(95656160,23,1579.507,-29.199,42.506,0.0000,0,0,0,100,0),
(95656160,24,1668.426,-55.448,60.659,0.0000,0,0,0,100,0),
(95656160,25,1757.345,-81.697,78.812,0.0000,0,0,0,100,0),
(95656160,26,1846.264,-107.946,96.965,0.0000,0,0,0,100,0),
(95656160,27,1935.183,-134.195,115.118,0.0000,0,0,0,100,0),
(95656160,28,2024.102,-160.445,133.270,0.0000,0,0,0,100,0),
(95656160,29,2113.021,-186.694,151.423,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9565769, Kezan: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95657690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95657690,1,-7991.730,1531.610,193.101,4.6724,0,0,0,100,0),
(95657690,2,-7991.690,1532.610,193.101,0.0000,0,0,0,100,0),
(95657690,3,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(95657690,4,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(95657690,5,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(95657690,6,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(95657690,7,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(95657690,8,-8236.100,1789.180,193.101,0.0000,0,0,0,100,0),
(95657690,9,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(95657690,10,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(95657690,11,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(95657690,12,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(95657690,13,-8456.670,1496.440,193.101,0.0000,0,0,0,100,0),
(95657690,14,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(95657690,15,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(95657690,16,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(95657690,17,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(95657690,18,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(95657690,19,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(95657690,20,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(95657690,21,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(95657690,22,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(95657690,23,-8032.080,1417.030,193.101,0.0000,0,0,0,100,0),
(95657690,24,-8019.850,1470.450,193.101,0.0000,0,0,0,100,0),
(95657690,25,-8007.625,1523.875,193.101,0.0000,0,0,0,100,0),
(95657690,26,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(95657690,27,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(95657690,28,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(95657690,29,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(95657690,30,-8142.900,1779.230,193.101,2.2017,0,0,0,100,0),
(95657690,31,-8092.510,1696.690,193.101,0.0000,0,0,0,100,0),
(95657690,32,-8042.120,1614.150,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783645, Kezan: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=97836450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836450,1,-8003.180,1467.140,193.101,4.4382,0,0,0,100,0),
(97836450,2,-8002.910,1468.100,193.101,0.0000,0,0,0,100,0),
(97836450,3,-7999.155,1522.700,193.101,0.0000,0,0,0,100,0),
(97836450,4,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836450,5,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(97836450,6,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(97836450,7,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(97836450,8,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836450,9,-8236.100,1789.180,193.101,0.0000,0,0,0,100,0),
(97836450,10,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836450,11,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836450,12,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836450,13,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836450,14,-8456.670,1496.440,193.101,0.0000,0,0,0,100,0),
(97836450,15,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836450,16,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(97836450,17,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836450,18,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(97836450,19,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(97836450,20,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(97836450,21,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836450,22,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(97836450,23,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836450,24,-8032.080,1417.030,193.101,0.0000,0,0,0,100,0),
(97836450,25,-8019.850,1470.450,193.101,0.0000,0,0,0,100,0),
(97836450,26,-8007.625,1523.875,193.101,0.0000,0,0,0,100,0),
(97836450,27,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836450,28,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(97836450,29,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(97836450,30,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(97836450,31,-8142.900,1779.230,193.101,2.2017,0,0,0,100,0),
(97836450,32,-8107.970,1701.207,193.101,0.0000,0,0,0,100,0),
(97836450,33,-8073.040,1623.185,193.101,0.0000,0,0,0,100,0),
(97836450,34,-8038.110,1545.163,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783646, Kezan: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=97836460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836460,1,-8373.490,1261.650,193.101,3.0838,0,0,0,100,0),
(97836460,2,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(97836460,3,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(97836460,4,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(97836460,5,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836460,6,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(97836460,7,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836460,8,-8032.080,1417.030,193.101,0.0000,0,0,0,100,0),
(97836460,9,-8019.850,1470.450,193.101,0.0000,0,0,0,100,0),
(97836460,10,-8007.625,1523.875,193.101,0.0000,0,0,0,100,0),
(97836460,11,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836460,12,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(97836460,13,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(97836460,14,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(97836460,15,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836460,16,-8236.100,1789.180,193.101,0.0000,0,0,0,100,0),
(97836460,17,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836460,18,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836460,19,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836460,20,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836460,21,-8456.670,1496.440,193.101,0.0000,0,0,0,100,0),
(97836460,22,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836460,23,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(97836460,24,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836460,25,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(97836460,26,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(97836460,27,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(97836460,28,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836460,29,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(97836460,30,-8044.310,1363.610,193.101,0.8085,0,0,0,100,0),
(97836460,31,-8126.605,1338.120,193.101,0.0000,0,0,0,100,0),
(97836460,32,-8208.900,1312.630,193.101,0.0000,0,0,0,100,0),
(97836460,33,-8291.195,1287.140,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783649, Kezan: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=97836490;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836490,1,-8037.580,1666.440,193.101,5.3004,0,0,0,100,0),
(97836490,2,-8038.140,1667.280,193.101,0.0000,0,0,0,100,0),
(97836490,3,-8090.520,1723.260,193.101,0.0000,0,0,0,100,0),
(97836490,4,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836490,5,-8236.100,1789.180,193.101,0.0000,0,0,0,100,0),
(97836490,6,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836490,7,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836490,8,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836490,9,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836490,10,-8456.670,1496.440,193.101,0.0000,0,0,0,100,0),
(97836490,11,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836490,12,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(97836490,13,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836490,14,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(97836490,15,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(97836490,16,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(97836490,17,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836490,18,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(97836490,19,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836490,20,-8032.080,1417.030,193.101,0.0000,0,0,0,100,0),
(97836490,21,-8019.850,1470.450,193.101,0.0000,0,0,0,100,0),
(97836490,22,-8007.625,1523.875,193.101,0.0000,0,0,0,100,0),
(97836490,23,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836490,24,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(97836490,25,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(97836490,26,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(97836490,27,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836490,28,-8236.100,1789.180,193.101,0.0000,0,0,0,100,0),
(97836490,29,-8329.300,1799.120,193.101,3.0353,0,0,0,100,0),
(97836490,30,-8256.370,1765.950,193.101,0.0000,0,0,0,100,0),
(97836490,31,-8183.440,1732.780,193.101,0.0000,0,0,0,100,0),
(97836490,32,-8110.510,1699.610,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783650, Kezan: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=97836500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836500,1,-8464.280,1447.990,193.101,1.6414,0,0,0,100,0),
(97836500,2,-8464.210,1447.000,193.101,0.0000,0,0,0,100,0),
(97836500,3,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836500,4,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(97836500,5,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836500,6,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(97836500,7,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(97836500,8,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(97836500,9,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836500,10,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(97836500,11,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836500,12,-8032.080,1417.030,193.101,0.0000,0,0,0,100,0),
(97836500,13,-8019.850,1470.450,193.101,0.0000,0,0,0,100,0),
(97836500,14,-8007.625,1523.875,193.101,0.0000,0,0,0,100,0),
(97836500,15,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836500,16,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(97836500,17,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(97836500,18,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(97836500,19,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836500,20,-8236.100,1789.180,193.101,0.0000,0,0,0,100,0),
(97836500,21,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836500,22,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836500,23,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836500,24,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836500,25,-8456.670,1496.440,193.101,0.0000,0,0,0,100,0),
(97836500,26,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836500,27,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(97836500,28,-8373.490,1261.650,193.101,5.2146,0,0,0,100,0),
(97836500,29,-8403.753,1323.763,193.101,0.0000,0,0,0,100,0),
(97836500,30,-8434.017,1385.877,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783651, Kezan: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=97836510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836510,1,-8153.800,1248.940,193.101,3.9501,0,0,0,100,0),
(97836510,2,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(97836510,3,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836510,4,-8032.080,1417.030,193.101,0.0000,0,0,0,100,0),
(97836510,5,-8019.850,1470.450,193.101,0.0000,0,0,0,100,0),
(97836510,6,-8007.625,1523.875,193.101,0.0000,0,0,0,100,0),
(97836510,7,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836510,8,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(97836510,9,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(97836510,10,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(97836510,11,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836510,12,-8236.100,1789.180,193.101,0.0000,0,0,0,100,0),
(97836510,13,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836510,14,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836510,15,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836510,16,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836510,17,-8456.670,1496.440,193.101,0.0000,0,0,0,100,0),
(97836510,18,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836510,19,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(97836510,20,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836510,21,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(97836510,22,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(97836510,23,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(97836510,24,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836510,25,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(97836510,26,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836510,27,-8032.080,1417.030,193.101,0.0000,0,0,0,100,0),
(97836510,28,-8019.850,1470.450,193.101,0.0000,0,0,0,100,0),
(97836510,29,-8007.625,1523.875,193.101,0.0000,0,0,0,100,0),
(97836510,30,-7995.400,1577.300,193.101,1.3458,0,0,0,100,0),
(97836510,31,-8035.000,1495.210,193.101,0.0000,0,0,0,100,0),
(97836510,32,-8074.600,1413.120,193.101,0.0000,0,0,0,100,0),
(97836510,33,-8114.200,1331.030,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kaja'Cola Balloon (37804) guid 9783654, Kezan: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=97836540;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97836540,1,-8459.680,1418.590,193.101,2.0730,0,0,0,100,0),
(97836540,2,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(97836540,3,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836540,4,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(97836540,5,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(97836540,6,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(97836540,7,-8153.800,1248.940,193.101,0.0000,0,0,0,100,0),
(97836540,8,-8099.060,1306.280,193.101,0.0000,0,0,0,100,0),
(97836540,9,-8044.310,1363.610,193.101,0.0000,0,0,0,100,0),
(97836540,10,-8032.080,1417.030,193.101,0.0000,0,0,0,100,0),
(97836540,11,-8019.850,1470.450,193.101,0.0000,0,0,0,100,0),
(97836540,12,-8007.625,1523.875,193.101,0.0000,0,0,0,100,0),
(97836540,13,-7995.400,1577.300,193.101,0.0000,0,0,0,100,0),
(97836540,14,-8032.275,1627.785,193.101,0.0000,0,0,0,100,0),
(97836540,15,-8069.150,1678.270,193.101,0.0000,0,0,0,100,0),
(97836540,16,-8106.025,1728.750,193.101,0.0000,0,0,0,100,0),
(97836540,17,-8142.900,1779.230,193.101,0.0000,0,0,0,100,0),
(97836540,18,-8236.100,1789.180,193.101,0.0000,0,0,0,100,0),
(97836540,19,-8329.300,1799.120,193.101,0.0000,0,0,0,100,0),
(97836540,20,-8385.690,1730.660,193.101,0.0000,0,0,0,100,0),
(97836540,21,-8442.080,1662.200,193.101,0.0000,0,0,0,100,0),
(97836540,22,-8453.660,1574.300,193.101,0.0000,0,0,0,100,0),
(97836540,23,-8456.670,1496.440,193.101,0.0000,0,0,0,100,0),
(97836540,24,-8459.680,1418.590,193.101,0.0000,0,0,0,100,0),
(97836540,25,-8416.580,1340.120,193.101,0.0000,0,0,0,100,0),
(97836540,26,-8373.490,1261.650,193.101,0.0000,0,0,0,100,0),
(97836540,27,-8318.565,1258.475,193.101,0.0000,0,0,0,100,0),
(97836540,28,-8263.640,1255.300,193.101,0.0000,0,0,0,100,0),
(97836540,29,-8208.720,1252.120,193.101,0.0000,0,0,0,100,0),
(97836540,30,-8153.800,1248.940,193.101,6.2254,0,0,0,100,0),
(97836540,31,-8230.270,1291.352,193.101,0.0000,0,0,0,100,0),
(97836540,32,-8306.740,1333.765,193.101,0.0000,0,0,0,100,0),
(97836540,33,-8383.210,1376.178,193.101,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Twilight Pyremaw (42824) guid 9784675, Deepholm: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=97846750;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97846750,1,1699.460,-315.067,110.640,5.2360,0,0,0,100,0),
(97846750,2,1698.960,-314.201,110.640,0.0000,0,0,0,100,0),
(97846750,3,1696.940,-301.773,114.679,0.0000,0,0,0,100,0),
(97846750,4,1694.930,-289.345,99.230,0.0000,0,0,0,100,0),
(97846750,5,1682.280,-250.819,62.035,0.0000,0,0,0,100,0),
(97846750,6,1669.570,-199.385,40.758,0.0000,0,0,0,100,0),
(97846750,7,1658.320,-145.240,40.758,0.0000,0,0,0,100,0),
(97846750,8,1636.320,-50.111,57.952,0.0000,0,0,0,100,0),
(97846750,9,1584.640,-2.628,72.202,0.0000,0,0,0,100,0),
(97846750,10,1500.400,-4.269,89.924,0.0000,0,0,0,100,0),
(97846750,11,1430.955,-13.208,101.132,0.0000,0,0,0,100,0),
(97846750,12,1361.510,-22.146,112.341,0.0000,0,0,0,100,0),
(97846750,13,1361.510,-22.146,112.341,0.0000,0,0,0,100,0),
(97846750,14,1429.100,-80.730,112.001,0.0000,0,0,0,100,0),
(97846750,15,1496.690,-139.314,111.661,0.0000,0,0,0,100,0),
(97846750,16,1564.280,-197.899,111.320,0.0000,0,0,0,100,0),
(97846750,17,1631.870,-256.483,110.980,0.0000,0,0,0,100,0);
