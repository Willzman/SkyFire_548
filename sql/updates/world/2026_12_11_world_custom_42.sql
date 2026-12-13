-- Natural movement: kalimdor
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/natfix.py (out-and-back flyers loop, tiny shuffles stand or wander) and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Harlequin Frog (49735) guid 3650, Moonglade: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=3650;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=3650;
DELETE FROM `waypoint_data` WHERE `id`=36500;

-- generated (replace if real data turns up): Forest Moth (49842) guid 3713, Moonglade: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=3713;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=3713;
DELETE FROM `waypoint_data` WHERE `id`=37130;

-- generated (replace if real data turns up): Squirrel (1412) guid 3790, Moonglade: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=3790;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=3790;
DELETE FROM `waypoint_data` WHERE `id`=37900;

-- generated (replace if real data turns up): Towering Plainstrider (37085) guid 100869, Southern Barrens: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=100869;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=100869;
DELETE FROM `waypoint_data` WHERE `id`=1008690;

-- generated (replace if real data turns up): Wisp (48623) guid 138244, Shadowglen: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=138244;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138244;
DELETE FROM `waypoint_data` WHERE `id`=1382440;

-- generated (replace if real data turns up): Wisp (48623) guid 138270, Shadowglen: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=138270;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138270;
DELETE FROM `waypoint_data` WHERE `id`=1382700;

-- generated (replace if real data turns up): Wisp (48623) guid 138276, Shadowglen: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=138276;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138276;
DELETE FROM `waypoint_data` WHERE `id`=1382760;

-- generated (replace if real data turns up): Deer (883) guid 138286, Shadowglen: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=138286;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138286;
DELETE FROM `waypoint_data` WHERE `id`=1382860;

-- generated (replace if real data turns up): Toad (1420) guid 138302, Shadowglen: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=138302;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138302;
DELETE FROM `waypoint_data` WHERE `id`=1383020;

-- generated (replace if real data turns up): Deer (883) guid 138349, Shadowglen: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=138349;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138349;
DELETE FROM `waypoint_data` WHERE `id`=1383490;

-- generated (replace if real data turns up): Spider (14881) guid 138544, Shadowglen: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=138544;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138544;
DELETE FROM `waypoint_data` WHERE `id`=1385440;

-- generated (replace if real data turns up): Spider (14881) guid 138551, Shadowglen: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=138551;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138551;
DELETE FROM `waypoint_data` WHERE `id`=1385510;

-- generated (replace if real data turns up): Wisp (48623) guid 138701, Teldrassil: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=138701;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138701;
DELETE FROM `waypoint_data` WHERE `id`=1387010;

-- generated (replace if real data turns up): Wisp (48623) guid 138713, Teldrassil: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=138713;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138713;
DELETE FROM `waypoint_data` WHERE `id`=1387130;

-- generated (replace if real data turns up): Wisp (48623) guid 138758, Teldrassil: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=138758;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138758;
DELETE FROM `waypoint_data` WHERE `id`=1387580;

-- generated (replace if real data turns up): Wisp (48623) guid 138767, Teldrassil: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=138767;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=138767;
DELETE FROM `waypoint_data` WHERE `id`=1387670;

-- generated (replace if real data turns up): Squirrel (1412) guid 139323, Darnassus: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=139323;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=139323;
DELETE FROM `waypoint_data` WHERE `id`=1393230;

-- generated (replace if real data turns up): Small Frog (13321) guid 139354, Darnassus: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=139354;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=139354;
DELETE FROM `waypoint_data` WHERE `id`=1393540;

-- generated (replace if real data turns up): Toad (1420) guid 139838, Darnassus: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=139838;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=139838;
DELETE FROM `waypoint_data` WHERE `id`=1398380;

-- generated (replace if real data turns up): Wisp (48623) guid 140149, Teldrassil: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=140149;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140149;
DELETE FROM `waypoint_data` WHERE `id`=1401490;

-- generated (replace if real data turns up): Wisp (48623) guid 140161, Teldrassil: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=140161;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140161;
DELETE FROM `waypoint_data` WHERE `id`=1401610;

-- generated (replace if real data turns up): Wisp (48623) guid 140234, Teldrassil: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=140234;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140234;
DELETE FROM `waypoint_data` WHERE `id`=1402340;

-- generated (replace if real data turns up): Wisp (48623) guid 140235, Teldrassil: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=140235;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140235;
DELETE FROM `waypoint_data` WHERE `id`=1402350;

-- generated (replace if real data turns up): Wisp (48623) guid 140236, Teldrassil: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=140236;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140236;
DELETE FROM `waypoint_data` WHERE `id`=1402360;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 140332, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140332;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140332;
DELETE FROM `waypoint_data` WHERE `id`=1403320;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 140335, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140335;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140335;
DELETE FROM `waypoint_data` WHERE `id`=1403350;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 140569, Orgrimmar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140569;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140569;
DELETE FROM `waypoint_data` WHERE `id`=1405690;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 140618, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140618;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140618;
DELETE FROM `waypoint_data` WHERE `id`=1406180;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 140632, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140632;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140632;
DELETE FROM `waypoint_data` WHERE `id`=1406320;

-- generated (replace if real data turns up): Mezlik (44851) guid 140640, Orgrimmar: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=140640;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140640;
DELETE FROM `waypoint_data` WHERE `id`=1406400;

-- generated (replace if real data turns up): Swine (10685) guid 140714, Durotar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140714;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140714;
DELETE FROM `waypoint_data` WHERE `id`=1407140;

-- generated (replace if real data turns up): Mature Swine (42504) guid 140738, Durotar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140738;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140738;
DELETE FROM `waypoint_data` WHERE `id`=1407380;

-- generated (replace if real data turns up): Swine (10685) guid 140744, Durotar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140744;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140744;
DELETE FROM `waypoint_data` WHERE `id`=1407440;

-- generated (replace if real data turns up): Mature Swine (42504) guid 140940, Durotar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=140940;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=140940;
DELETE FROM `waypoint_data` WHERE `id`=1409400;

-- generated (replace if real data turns up): Burning Blade Neophyte (3196) guid 141048, Durotar: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=141048;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=141048;
DELETE FROM `waypoint_data` WHERE `id`=1410480;

-- generated (replace if real data turns up): Dustwind Savage (3117) guid 141054, Durotar: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=141054;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=141054;
DELETE FROM `waypoint_data` WHERE `id`=1410540;

-- generated (replace if real data turns up): Burning Blade Cultist (3199) guid 141056, Durotar: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=141056;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=141056;
DELETE FROM `waypoint_data` WHERE `id`=1410560;

-- generated (replace if real data turns up): Razor Hill Grunt (5953) guid 141189, Durotar: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=141189;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=141189;
DELETE FROM `waypoint_data` WHERE `id`=1411890;

-- generated (replace if real data turns up): Toad (1420) guid 141384, Durotar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=141384;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=141384;
DELETE FROM `waypoint_data` WHERE `id`=1413840;

-- generated (replace if real data turns up): Swollen Voidwalker (39603) guid 141538, Durotar: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=141538;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=141538;
DELETE FROM `waypoint_data` WHERE `id`=1415380;

-- generated (replace if real data turns up): Lost Bloodtalon Hatchling (39157) guid 142110, Echo Isles: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=142110;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=142110;
DELETE FROM `waypoint_data` WHERE `id`=1421100;

-- generated (replace if real data turns up): Bloodtalon Raptor (37956) guid 142168, Echo Isles: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=142168;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=142168;
DELETE FROM `waypoint_data` WHERE `id`=1421680;

-- generated (replace if real data turns up): Bloodtalon Hatchling (37960) guid 142175, Echo Isles: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=142175;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=142175;
DELETE FROM `waypoint_data` WHERE `id`=1421750;

-- generated (replace if real data turns up): Bloodtalon Hatchling (37960) guid 142181, Echo Isles: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=142181;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=142181;
DELETE FROM `waypoint_data` WHERE `id`=1421810;

-- generated (replace if real data turns up): Spitescale Wavethrasher (38300) guid 142810, Echo Isles: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=142810;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=142810;
DELETE FROM `waypoint_data` WHERE `id`=1428100;

-- generated (replace if real data turns up): Mottled Boar (3098) guid 143006, Valley of Trials: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=143006;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=143006;
DELETE FROM `waypoint_data` WHERE `id`=1430060;

-- generated (replace if real data turns up): Mottled Boar (3098) guid 143153, Valley of Trials: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=143153;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=143153;
DELETE FROM `waypoint_data` WHERE `id`=1431530;

-- generated (replace if real data turns up): Dire Mottled Boar (3099) guid 143240, Durotar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=143240;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=143240;
DELETE FROM `waypoint_data` WHERE `id`=1432400;

-- generated (replace if real data turns up): Lokarbo (43956) guid 147498, Northern Barrens: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=147498;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=147498;
DELETE FROM `waypoint_data` WHERE `id`=1474980;

-- generated (replace if real data turns up): Razormane Frenzy (34545) guid 147711, Northern Barrens: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=147711;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=147711;
DELETE FROM `waypoint_data` WHERE `id`=1477110;

-- generated (replace if real data turns up): Venture Co. Mercenary (52357) guid 148009, Northern Barrens: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148009;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148009;
DELETE FROM `waypoint_data` WHERE `id`=1480090;

-- generated (replace if real data turns up): Venture Co. Drudger (3284) guid 148027, Northern Barrens: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148027;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148027;
DELETE FROM `waypoint_data` WHERE `id`=1480270;

-- generated (replace if real data turns up): Venture Co. Drudger (3284) guid 148028, Northern Barrens: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148028;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148028;
DELETE FROM `waypoint_data` WHERE `id`=1480280;

-- generated (replace if real data turns up): Venture Co. Mercenary (3282) guid 148035, Northern Barrens: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148035;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148035;
DELETE FROM `waypoint_data` WHERE `id`=1480350;

-- generated (replace if real data turns up): Venture Co. Drudger (3284) guid 148044, Northern Barrens: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148044;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148044;
DELETE FROM `waypoint_data` WHERE `id`=1480440;

-- generated (replace if real data turns up): Venture Co. Drudger (52356) guid 148051, Northern Barrens: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148051;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148051;
DELETE FROM `waypoint_data` WHERE `id`=1480510;

-- generated (replace if real data turns up): Venture Co. Drudger (3284) guid 148054, Northern Barrens: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148054;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148054;
DELETE FROM `waypoint_data` WHERE `id`=1480540;

-- generated (replace if real data turns up): Venture Co. Enforcer (3283) guid 148123, Northern Barrens: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148123;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148123;
DELETE FROM `waypoint_data` WHERE `id`=1481230;

-- generated (replace if real data turns up): Kolkar Wrangler (3272) guid 148789, Northern Barrens: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=148789;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148789;
DELETE FROM `waypoint_data` WHERE `id`=1487890;

-- generated (replace if real data turns up): Oasis Snapjaw (3461) guid 148969, Northern Barrens: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=148969;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=148969;
DELETE FROM `waypoint_data` WHERE `id`=1489690;

-- generated (replace if real data turns up): Kolkar Marauder (3275) guid 149031, Northern Barrens: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=149031;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=149031;
DELETE FROM `waypoint_data` WHERE `id`=1490310;

-- generated (replace if real data turns up): Biletoad (3835) guid 149052, Northern Barrens: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=149052;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=149052;
DELETE FROM `waypoint_data` WHERE `id`=1490520;

-- generated (replace if real data turns up): Biletoad (3835) guid 149099, Northern Barrens: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=149099;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=149099;
DELETE FROM `waypoint_data` WHERE `id`=1490990;

-- generated (replace if real data turns up): Towering Plainstrider (37085) guid 152289, Southern Barrens: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=152289;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=152289;
DELETE FROM `waypoint_data` WHERE `id`=1522890;

-- generated (replace if real data turns up): Towering Plainstrider (37085) guid 152822, Southern Barrens: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=152822;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=152822;
DELETE FROM `waypoint_data` WHERE `id`=1528220;

-- generated (replace if real data turns up): Deviate Plainstrider (37091) guid 152967, Southern Barrens: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=152967;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=152967;
DELETE FROM `waypoint_data` WHERE `id`=1529670;

-- generated (replace if real data turns up): Deviate Terrortooth (37090) guid 153005, Southern Barrens: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=153005;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=153005;
DELETE FROM `waypoint_data` WHERE `id`=1530050;

-- generated (replace if real data turns up): Deviate Plainstrider (37091) guid 153006, Southern Barrens: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=153006;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=153006;
DELETE FROM `waypoint_data` WHERE `id`=1530060;

-- generated (replace if real data turns up): Deviate Plainstrider (37091) guid 153093, Southern Barrens: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=153093;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=153093;
DELETE FROM `waypoint_data` WHERE `id`=1530930;

-- generated (replace if real data turns up): Hecklefang Scavenger (37086) guid 153143, Southern Barrens: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=153143;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=153143;
DELETE FROM `waypoint_data` WHERE `id`=1531430;

-- generated (replace if real data turns up): Hecklefang Scavenger (37086) guid 153355, Southern Barrens: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=153355;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=153355;
DELETE FROM `waypoint_data` WHERE `id`=1533550;

-- generated (replace if real data turns up): Elder Zhevra (37088) guid 153421, Southern Barrens: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=153421;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=153421;
DELETE FROM `waypoint_data` WHERE `id`=1534210;

-- generated (replace if real data turns up): Triumph Vanguard (37923) guid 153548, Southern Barrens: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=153548;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=153548;
DELETE FROM `waypoint_data` WHERE `id`=1535480;

-- generated (replace if real data turns up): Dig Rat (3444) guid 154075, Southern Barrens: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=154075;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=154075;
DELETE FROM `waypoint_data` WHERE `id`=1540750;

-- generated (replace if real data turns up): Razorfen Servitor (6132) guid 154249, Southern Barrens: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=154249;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=154249;
DELETE FROM `waypoint_data` WHERE `id`=1542490;

-- generated (replace if real data turns up): Firemane Scalebane (4328) guid 154366, Dustwallow Marsh: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=154366;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=154366;
DELETE FROM `waypoint_data` WHERE `id`=1543660;

-- generated (replace if real data turns up): Drywallow Daggermaw (4345) guid 154419, Dustwallow Marsh: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=154419;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=154419;
DELETE FROM `waypoint_data` WHERE `id`=1544190;

-- generated (replace if real data turns up): Giant Darkfang Spider (4415) guid 154739, Dustwallow Marsh: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=154739;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=154739;
DELETE FROM `waypoint_data` WHERE `id`=1547390;

-- generated (replace if real data turns up): Firemane Scalebane (4328) guid 154805, Dustwallow Marsh: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=154805;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=154805;
DELETE FROM `waypoint_data` WHERE `id`=1548050;

-- generated (replace if real data turns up): Darkmist Spider (4376) guid 155246, Dustwallow Marsh: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=155246;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=155246;
DELETE FROM `waypoint_data` WHERE `id`=1552460;

-- generated (replace if real data turns up): Spider (14881) guid 155247, Dustwallow Marsh: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=155247;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=155247;
DELETE FROM `waypoint_data` WHERE `id`=1552470;

-- generated (replace if real data turns up): Mirefin Murloc (4359) guid 155753, Dustwallow Marsh: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=155753;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=155753;
DELETE FROM `waypoint_data` WHERE `id`=1557530;

-- generated (replace if real data turns up): Giant Marsh Frog (23979) guid 155829, Dustwallow Marsh: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=155829;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=155829;
DELETE FROM `waypoint_data` WHERE `id`=1558290;

-- generated (replace if real data turns up): Horace Alder (27704) guid 156073, Dustwallow Marsh: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=156073;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156073;
DELETE FROM `waypoint_data` WHERE `id`=1560730;

-- generated (replace if real data turns up): Spiny Rock Crab (44390) guid 156104, Dustwallow Marsh: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156104;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156104;
DELETE FROM `waypoint_data` WHERE `id`=1561040;

-- generated (replace if real data turns up): Spiny Rock Crab (44390) guid 156110, Dustwallow Marsh: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156110;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156110;
DELETE FROM `waypoint_data` WHERE `id`=1561100;

-- generated (replace if real data turns up): Spiny Rock Crab (44390) guid 156150, Dustwallow Marsh: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156150;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156150;
DELETE FROM `waypoint_data` WHERE `id`=1561500;

-- generated (replace if real data turns up): Squirrel (1412) guid 156216, Dustwallow Marsh: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156216;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156216;
DELETE FROM `waypoint_data` WHERE `id`=1562160;

-- generated (replace if real data turns up): Plainstrider (2955) guid 156678, Camp Narache: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156678;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156678;
DELETE FROM `waypoint_data` WHERE `id`=1566780;

-- generated (replace if real data turns up): Armored Battleboar (36696) guid 156725, Camp Narache: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156725;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156725;
DELETE FROM `waypoint_data` WHERE `id`=1567250;

-- generated (replace if real data turns up): Armored Battleboar (36696) guid 156727, Camp Narache: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156727;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156727;
DELETE FROM `waypoint_data` WHERE `id`=1567270;

-- generated (replace if real data turns up): Armored Battleboar (36696) guid 156730, Camp Narache: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156730;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156730;
DELETE FROM `waypoint_data` WHERE `id`=1567300;

-- generated (replace if real data turns up): Armored Battleboar (36696) guid 156734, Camp Narache: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156734;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156734;
DELETE FROM `waypoint_data` WHERE `id`=1567340;

-- generated (replace if real data turns up): Armored Battleboar (36696) guid 156735, Camp Narache: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156735;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156735;
DELETE FROM `waypoint_data` WHERE `id`=1567350;

-- generated (replace if real data turns up): Armored Battleboar (36696) guid 156746, Camp Narache: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=156746;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=156746;
DELETE FROM `waypoint_data` WHERE `id`=1567460;

-- generated (replace if real data turns up): Prairie Wolf (2958) guid 157436, Mulgore: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=157436;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=157436;
DELETE FROM `waypoint_data` WHERE `id`=1574360;

-- generated (replace if real data turns up): Palemane Tanner (2949) guid 157437, Mulgore: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=157437;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=157437;
DELETE FROM `waypoint_data` WHERE `id`=1574370;

-- generated (replace if real data turns up): Swoop (2970) guid 157566, Mulgore: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=157566;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=157566;
DELETE FROM `waypoint_data` WHERE `id`=1575660;

-- generated (replace if real data turns up): Grimtotem Straggler (36825) guid 157607, Mulgore: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=157607;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=157607;
DELETE FROM `waypoint_data` WHERE `id`=1576070;

-- generated (replace if real data turns up): Prairie Stalker (2959) guid 157992, Mulgore: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=157992;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=157992;
DELETE FROM `waypoint_data` WHERE `id`=1579920;

-- generated (replace if real data turns up): Prairie Stalker (2959) guid 158007, Mulgore: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=158007;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=158007;
DELETE FROM `waypoint_data` WHERE `id`=1580070;

-- generated (replace if real data turns up): Venture Co. Worker (2978) guid 158430, Mulgore: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=158430;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=158430;
DELETE FROM `waypoint_data` WHERE `id`=1584300;

-- generated (replace if real data turns up): Venture Co. Supervisor (2979) guid 158450, Mulgore: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=158450;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=158450;
DELETE FROM `waypoint_data` WHERE `id`=1584500;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 161052, Orgrimmar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161052;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161052;
DELETE FROM `waypoint_data` WHERE `id`=1610520;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161055, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161055;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161055;
DELETE FROM `waypoint_data` WHERE `id`=1610550;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161078, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161078;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161078;
DELETE FROM `waypoint_data` WHERE `id`=1610780;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161284, Orgrimmar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161284;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161284;
DELETE FROM `waypoint_data` WHERE `id`=1612840;

-- generated (replace if real data turns up): Robo-Chick (49773) guid 161302, Orgrimmar: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161302;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161302;
DELETE FROM `waypoint_data` WHERE `id`=1613020;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161325, Orgrimmar: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161325;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161325;
DELETE FROM `waypoint_data` WHERE `id`=1613250;

-- generated (replace if real data turns up): Toad (1420) guid 161328, Orgrimmar: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161328;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161328;
DELETE FROM `waypoint_data` WHERE `id`=1613280;

-- generated (replace if real data turns up): Moccasin (4953) guid 161341, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161341;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161341;
DELETE FROM `waypoint_data` WHERE `id`=1613410;

-- generated (replace if real data turns up): Toad (1420) guid 161347, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161347;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161347;
DELETE FROM `waypoint_data` WHERE `id`=1613470;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161349, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161349;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161349;
DELETE FROM `waypoint_data` WHERE `id`=1613490;

-- generated (replace if real data turns up): Toad (1420) guid 161429, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161429;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161429;
DELETE FROM `waypoint_data` WHERE `id`=1614290;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161546, Orgrimmar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161546;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161546;
DELETE FROM `waypoint_data` WHERE `id`=1615460;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161567, Orgrimmar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161567;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161567;
DELETE FROM `waypoint_data` WHERE `id`=1615670;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161568, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161568;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161568;
DELETE FROM `waypoint_data` WHERE `id`=1615680;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 161575, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161575;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161575;
DELETE FROM `waypoint_data` WHERE `id`=1615750;

-- generated (replace if real data turns up): Toad (1420) guid 161677, Orgrimmar: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161677;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161677;
DELETE FROM `waypoint_data` WHERE `id`=1616770;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161681, Orgrimmar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161681;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161681;
DELETE FROM `waypoint_data` WHERE `id`=1616810;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161719, Orgrimmar: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161719;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161719;
DELETE FROM `waypoint_data` WHERE `id`=1617190;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161725, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161725;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161725;
DELETE FROM `waypoint_data` WHERE `id`=1617250;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 161727, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161727;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161727;
DELETE FROM `waypoint_data` WHERE `id`=1617270;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161748, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161748;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161748;
DELETE FROM `waypoint_data` WHERE `id`=1617480;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 161769, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161769;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161769;
DELETE FROM `waypoint_data` WHERE `id`=1617690;

-- generated (replace if real data turns up): Muddy Crawfish (42548) guid 161819, Orgrimmar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161819;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161819;
DELETE FROM `waypoint_data` WHERE `id`=1618190;

-- generated (replace if real data turns up): Toad (1420) guid 161821, Orgrimmar: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161821;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161821;
DELETE FROM `waypoint_data` WHERE `id`=1618210;

-- generated (replace if real data turns up): Toad (1420) guid 161826, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161826;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161826;
DELETE FROM `waypoint_data` WHERE `id`=1618260;

-- generated (replace if real data turns up): Stabled Hunter Pet (31758) guid 161870, Orgrimmar: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=161870;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161870;
DELETE FROM `waypoint_data` WHERE `id`=1618700;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 161900, Orgrimmar: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=161900;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=161900;
DELETE FROM `waypoint_data` WHERE `id`=1619000;

-- generated (replace if real data turns up): Weakened Mosshoof Stag (35096) guid 163333, Azshara: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=163333;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163333;
DELETE FROM `waypoint_data` WHERE `id`=1633330;

-- generated (replace if real data turns up): Talrendis Saboteur (35312) guid 163692, Azshara: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=163692;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163692;
DELETE FROM `waypoint_data` WHERE `id`=1636920;

-- generated (replace if real data turns up): Rocketway Rat (36437) guid 163869, Azshara: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=163869;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163869;
DELETE FROM `waypoint_data` WHERE `id`=1638690;

-- generated (replace if real data turns up): Rocketway Rat (36437) guid 163875, Azshara: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=163875;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163875;
DELETE FROM `waypoint_data` WHERE `id`=1638750;

-- generated (replace if real data turns up): Robo-Chick (49773) guid 163876, Azshara: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=163876;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163876;
DELETE FROM `waypoint_data` WHERE `id`=1638760;

-- generated (replace if real data turns up): Spitelash Stormfury (35831) guid 163976, Azshara: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=163976;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163976;
DELETE FROM `waypoint_data` WHERE `id`=1639760;

-- generated (replace if real data turns up): Mistwing Ravager (8764) guid 164729, Azshara: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=164729;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=164729;
DELETE FROM `waypoint_data` WHERE `id`=1647290;

-- generated (replace if real data turns up): Enslaved Son of Arkkoroc (36868) guid 165259, Azshara: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=165259;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=165259;
DELETE FROM `waypoint_data` WHERE `id`=1652590;

-- generated (replace if real data turns up): Makrinni Razorclaw (6350) guid 166139, Azshara: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=166139;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166139;
DELETE FROM `waypoint_data` WHERE `id`=1661390;

-- generated (replace if real data turns up): Shardtooth Bear (7444) guid 169779, Winterspring: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=169779;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169779;
DELETE FROM `waypoint_data` WHERE `id`=1697790;

-- generated (replace if real data turns up): Wretched Spirit (48664) guid 169904, Winterspring: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=169904;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169904;
DELETE FROM `waypoint_data` WHERE `id`=1699040;

-- generated (replace if real data turns up): Spider (14881) guid 169935, Winterspring: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=169935;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169935;
DELETE FROM `waypoint_data` WHERE `id`=1699350;

-- generated (replace if real data turns up): Spider (14881) guid 169940, Winterspring: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=169940;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169940;
DELETE FROM `waypoint_data` WHERE `id`=1699400;

-- generated (replace if real data turns up): Robo-Chick (49773) guid 170674, Winterspring: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=170674;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=170674;
DELETE FROM `waypoint_data` WHERE `id`=1706740;

-- generated (replace if real data turns up): Umaron Stragarelm (11757) guid 170794, Winterspring: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=170794;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=170794;
DELETE FROM `waypoint_data` WHERE `id`=1707940;

-- generated (replace if real data turns up): Crystal Spider (32261) guid 170857, Winterspring: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=170857;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=170857;
DELETE FROM `waypoint_data` WHERE `id`=1708570;

-- generated (replace if real data turns up): Ice Thistle Patriarch (7460) guid 170954, Winterspring: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=170954;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=170954;
DELETE FROM `waypoint_data` WHERE `id`=1709540;

-- generated (replace if real data turns up): Crystal Spider (32261) guid 170970, Winterspring: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=170970;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=170970;
DELETE FROM `waypoint_data` WHERE `id`=1709700;

-- generated (replace if real data turns up): Southsea Taskmaster (40593) guid 174957, Tanaris: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=174957;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=174957;
DELETE FROM `waypoint_data` WHERE `id`=1749570;

-- generated (replace if real data turns up): Glasshide Gazer (5420) guid 175341, Tanaris: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=175341;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=175341;
DELETE FROM `waypoint_data` WHERE `id`=1753410;

-- generated (replace if real data turns up): Silverwing Warrior (12897) guid 176809, Ashenvale: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=176809;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=176809;
DELETE FROM `waypoint_data` WHERE `id`=1768090;

-- generated (replace if real data turns up): Toad (1420) guid 177006, Ashenvale: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=177006;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=177006;
DELETE FROM `waypoint_data` WHERE `id`=1770060;

-- generated (replace if real data turns up): Foulweald Totemic (3750) guid 178662, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=178662;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=178662;
DELETE FROM `waypoint_data` WHERE `id`=1786620;

-- generated (replace if real data turns up): Felmusk Shadowstalker (3763) guid 178707, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=178707;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=178707;
DELETE FROM `waypoint_data` WHERE `id`=1787070;

-- generated (replace if real data turns up): Severed Keeper (3803) guid 178918, Ashenvale: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=178918;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=178918;
DELETE FROM `waypoint_data` WHERE `id`=1789180;

-- generated (replace if real data turns up): Severed Keeper (3803) guid 178921, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=178921;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=178921;
DELETE FROM `waypoint_data` WHERE `id`=1789210;

-- generated (replace if real data turns up): Severed Keeper (3803) guid 178927, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=178927;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=178927;
DELETE FROM `waypoint_data` WHERE `id`=1789270;

-- generated (replace if real data turns up): Wild Buck (3816) guid 179296, Darkshore: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=179296;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=179296;
DELETE FROM `waypoint_data` WHERE `id`=1792960;

-- generated (replace if real data turns up): Thistlefur Totemic (3922) guid 179892, Ashenvale: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=179892;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=179892;
DELETE FROM `waypoint_data` WHERE `id`=1798920;

-- generated (replace if real data turns up): Thistlefur Shaman (3924) guid 179898, Ashenvale: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=179898;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=179898;
DELETE FROM `waypoint_data` WHERE `id`=1798980;

-- generated (replace if real data turns up): Roach (4076) guid 180273, Ashenvale: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=180273;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=180273;
DELETE FROM `waypoint_data` WHERE `id`=1802730;

-- generated (replace if real data turns up): Roach (4076) guid 180286, Ashenvale: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=180286;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=180286;
DELETE FROM `waypoint_data` WHERE `id`=1802860;

-- generated (replace if real data turns up): Roach (4076) guid 180318, Ashenvale: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=180318;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=180318;
DELETE FROM `waypoint_data` WHERE `id`=1803180;

-- generated (replace if real data turns up): Roach (4076) guid 180327, Ashenvale: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=180327;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=180327;
DELETE FROM `waypoint_data` WHERE `id`=1803270;

-- generated (replace if real data turns up): Blackfathom Tide Priestess (4802) guid 180557, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=180557;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=180557;
DELETE FROM `waypoint_data` WHERE `id`=1805570;

-- generated (replace if real data turns up): Blackfathom Tide Priestess (4802) guid 180558, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=180558;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=180558;
DELETE FROM `waypoint_data` WHERE `id`=1805580;

-- generated (replace if real data turns up): Shimmershell Snail (48182) guid 180623, Ashenvale: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=180623;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=180623;
DELETE FROM `waypoint_data` WHERE `id`=1806230;

-- generated (replace if real data turns up): Shore Crab (6827) guid 180934, Ashenvale: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=180934;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=180934;
DELETE FROM `waypoint_data` WHERE `id`=1809340;

-- generated (replace if real data turns up): Bloodsnarl Hyena (45353) guid 181878, Uldum: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=181878;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=181878;
DELETE FROM `waypoint_data` WHERE `id`=1818780;

-- generated (replace if real data turns up): Sweeping Winds (51672) guid 181919, Uldum: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=181919;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=181919;
DELETE FROM `waypoint_data` WHERE `id`=1819190;

-- generated (replace if real data turns up): Desert Spider (49835) guid 181981, Uldum: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=181981;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=181981;
DELETE FROM `waypoint_data` WHERE `id`=1819810;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 181989, Uldum: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=181989;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=181989;
DELETE FROM `waypoint_data` WHERE `id`=1819890;

-- generated (replace if real data turns up): Longstrider Gazelle (51713) guid 182868, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=182868;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182868;
DELETE FROM `waypoint_data` WHERE `id`=1828680;

-- generated (replace if real data turns up): Oasis Moth (50496) guid 182948, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=182948;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=182948;
DELETE FROM `waypoint_data` WHERE `id`=1829480;

-- generated (replace if real data turns up): Neferset Crocolisk (46317) guid 183141, Uldum: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=183141;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183141;
DELETE FROM `waypoint_data` WHERE `id`=1831410;

-- generated (replace if real data turns up): Neferset Scalehunter (46315) guid 183241, Uldum: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=183241;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183241;
DELETE FROM `waypoint_data` WHERE `id`=1832410;

-- generated (replace if real data turns up): Locust (50490) guid 183249, Uldum: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=183249;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183249;
DELETE FROM `waypoint_data` WHERE `id`=1832490;

-- generated (replace if real data turns up): Marsh Serpent (51676) guid 183287, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=183287;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183287;
DELETE FROM `waypoint_data` WHERE `id`=1832870;

-- generated (replace if real data turns up): Rabid Hyena (51671) guid 183579, Uldum: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=183579;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183579;
DELETE FROM `waypoint_data` WHERE `id`=1835790;

-- generated (replace if real data turns up): Rabid Hyena (51671) guid 183792, Uldum: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=183792;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183792;
DELETE FROM `waypoint_data` WHERE `id`=1837920;

-- generated (replace if real data turns up): Venomblood Scorpid (45859) guid 183818, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=183818;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183818;
DELETE FROM `waypoint_data` WHERE `id`=1838180;

-- generated (replace if real data turns up): Oasis Moth (50496) guid 183939, Uldum: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=183939;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=183939;
DELETE FROM `waypoint_data` WHERE `id`=1839390;

-- generated (replace if real data turns up): Oasis Moth (50496) guid 184023, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=184023;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184023;
DELETE FROM `waypoint_data` WHERE `id`=1840230;

-- generated (replace if real data turns up): Sand-Husk Scarab (51674) guid 184052, Uldum: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=184052;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184052;
DELETE FROM `waypoint_data` WHERE `id`=1840520;

-- generated (replace if real data turns up): Sand-Husk Scarab (51674) guid 184122, Uldum: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=184122;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184122;
DELETE FROM `waypoint_data` WHERE `id`=1841220;

-- generated (replace if real data turns up): Venomscale Spitter (51673) guid 184136, Uldum: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=184136;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184136;
DELETE FROM `waypoint_data` WHERE `id`=1841360;

-- generated (replace if real data turns up): Sand-Husk Scarab (51674) guid 184177, Uldum: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=184177;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184177;
DELETE FROM `waypoint_data` WHERE `id`=1841770;

-- generated (replace if real data turns up): Desert Spider (49835) guid 184291, Uldum: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=184291;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184291;
DELETE FROM `waypoint_data` WHERE `id`=1842910;

-- generated (replace if real data turns up): Marsh Serpent (51676) guid 184791, Uldum: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=184791;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184791;
DELETE FROM `waypoint_data` WHERE `id`=1847910;

-- generated (replace if real data turns up): Rabid Hyena (51671) guid 184857, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=184857;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184857;
DELETE FROM `waypoint_data` WHERE `id`=1848570;

-- generated (replace if real data turns up): Rabid Hyena (51671) guid 184906, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=184906;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184906;
DELETE FROM `waypoint_data` WHERE `id`=1849060;

-- generated (replace if real data turns up): Cursed Engineer (46617) guid 184908, Uldum: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=184908;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=184908;
DELETE FROM `waypoint_data` WHERE `id`=1849080;

-- generated (replace if real data turns up): Cursed Surveyor (47014) guid 185048, Uldum: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=185048;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=185048;
DELETE FROM `waypoint_data` WHERE `id`=1850480;

-- generated (replace if real data turns up): Cursed Surveyor (47014) guid 185052, Uldum: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=185052;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=185052;
DELETE FROM `waypoint_data` WHERE `id`=1850520;

-- generated (replace if real data turns up): Cursed Surveyor (47014) guid 185057, Uldum: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=185057;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=185057;
DELETE FROM `waypoint_data` WHERE `id`=1850570;

-- generated (replace if real data turns up): Cursed Surveyor (47014) guid 185064, Uldum: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=185064;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=185064;
DELETE FROM `waypoint_data` WHERE `id`=1850640;

-- generated (replace if real data turns up): Cursed Surveyor (47014) guid 185065, Uldum: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=185065;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=185065;
DELETE FROM `waypoint_data` WHERE `id`=1850650;

-- generated (replace if real data turns up): Greymist Oracle (2207) guid 187437, Darkshore: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=187437;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=187437;
DELETE FROM `waypoint_data` WHERE `id`=1874370;

-- generated (replace if real data turns up): Corrupted Tide Crawler (32935) guid 187883, Darkshore: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=187883;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=187883;
DELETE FROM `waypoint_data` WHERE `id`=1878830;

-- generated (replace if real data turns up): Corrupted Tide Crawler (32935) guid 187885, Darkshore: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=187885;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=187885;
DELETE FROM `waypoint_data` WHERE `id`=1878850;

-- generated (replace if real data turns up): Frenzied Cyclone (32985) guid 188067, Darkshore: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188067;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188067;
DELETE FROM `waypoint_data` WHERE `id`=1880670;

-- generated (replace if real data turns up): Frenzied Cyclone (32985) guid 188082, Darkshore: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188082;
DELETE FROM `waypoint_data` WHERE `id`=1880820;

-- generated (replace if real data turns up): Shatterspear Raider (33071) guid 188354, Darkshore: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188354;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188354;
DELETE FROM `waypoint_data` WHERE `id`=1883540;

-- generated (replace if real data turns up): Darkscale Myrmidon (33079) guid 188368, Darkshore: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188368;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188368;
DELETE FROM `waypoint_data` WHERE `id`=1883680;

-- generated (replace if real data turns up): Darkscale Myrmidon (33079) guid 188372, Darkshore: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188372;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188372;
DELETE FROM `waypoint_data` WHERE `id`=1883720;

-- generated (replace if real data turns up): Darkscale Myrmidon (33079) guid 188373, Darkshore: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188373;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188373;
DELETE FROM `waypoint_data` WHERE `id`=1883730;

-- generated (replace if real data turns up): Darkscale Myrmidon (33079) guid 188375, Darkshore: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188375;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188375;
DELETE FROM `waypoint_data` WHERE `id`=1883750;

-- generated (replace if real data turns up): Darkscale Myrmidon (33079) guid 188378, Darkshore: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188378;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188378;
DELETE FROM `waypoint_data` WHERE `id`=1883780;

-- generated (replace if real data turns up): Darkscale Myrmidon (33079) guid 188386, Darkshore: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=188386;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=188386;
DELETE FROM `waypoint_data` WHERE `id`=1883860;

-- generated (replace if real data turns up): Greymist Refugee (34339) guid 189146, Darkshore: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=189146;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=189146;
DELETE FROM `waypoint_data` WHERE `id`=1891460;

-- generated (replace if real data turns up): Greymist Refugee (34339) guid 189149, Darkshore: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=189149;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=189149;
DELETE FROM `waypoint_data` WHERE `id`=1891490;

-- generated (replace if real data turns up): Greymist Refugee (34339) guid 189152, Darkshore: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=189152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=189152;
DELETE FROM `waypoint_data` WHERE `id`=1891520;

-- generated (replace if real data turns up): Stranded Sparkleshell (48128) guid 211810, Thousand Needles: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=211810;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=211810;
DELETE FROM `waypoint_data` WHERE `id`=2118100;

-- generated (replace if real data turns up): Black Rat (2110) guid 213193, Thousand Needles: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=213193;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=213193;
DELETE FROM `waypoint_data` WHERE `id`=2131930;

-- generated (replace if real data turns up): Stonetalon Wisp (35173) guid 213695, Stonetalon Mountains: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=213695;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=213695;
DELETE FROM `waypoint_data` WHERE `id`=2136950;

-- generated (replace if real data turns up): Stonetalon Wisp (35173) guid 213938, Stonetalon Mountains: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=213938;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=213938;
DELETE FROM `waypoint_data` WHERE `id`=2139380;

-- generated (replace if real data turns up): Krom'gar Berserker (35158) guid 214033, Stonetalon Mountains: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=214033;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=214033;
DELETE FROM `waypoint_data` WHERE `id`=2140330;

-- generated (replace if real data turns up): Sap Beast (4020) guid 214120, Stonetalon Mountains: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=214120;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=214120;
DELETE FROM `waypoint_data` WHERE `id`=2141200;

-- generated (replace if real data turns up): Spider (14881) guid 214691, Stonetalon Mountains: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=214691;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=214691;
DELETE FROM `waypoint_data` WHERE `id`=2146910;

-- generated (replace if real data turns up): Stonetalon Ram (34894) guid 215328, Stonetalon Mountains: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=215328;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=215328;
DELETE FROM `waypoint_data` WHERE `id`=2153280;

-- generated (replace if real data turns up): Darnassian Scout (41865) guid 215948, Stonetalon Mountains: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=215948;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=215948;
DELETE FROM `waypoint_data` WHERE `id`=2159480;

-- generated (replace if real data turns up): Fire-Proof Roach (49780) guid 8267077, Mount Hyjal: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8267077;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267077;
DELETE FROM `waypoint_data` WHERE `id`=82670770;

-- generated (replace if real data turns up): Fire-Proof Roach (49780) guid 8267133, Mount Hyjal: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8267133;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267133;
DELETE FROM `waypoint_data` WHERE `id`=82671330;

-- generated (replace if real data turns up): Horrorguard (48725) guid 8267279, Mount Hyjal: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267279;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267279;
DELETE FROM `waypoint_data` WHERE `id`=82672790;

-- generated (replace if real data turns up): Horrorguard (48725) guid 8267280, Mount Hyjal: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267280;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267280;
DELETE FROM `waypoint_data` WHERE `id`=82672800;

-- generated (replace if real data turns up): Horrorguard (48725) guid 8267284, Mount Hyjal: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267284;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267284;
DELETE FROM `waypoint_data` WHERE `id`=82672840;

-- generated (replace if real data turns up): Horrorguard (48725) guid 8267286, Mount Hyjal: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267286;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267286;
DELETE FROM `waypoint_data` WHERE `id`=82672860;

-- generated (replace if real data turns up): Horrorguard (48725) guid 8267287, Mount Hyjal: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267287;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267287;
DELETE FROM `waypoint_data` WHERE `id`=82672870;

-- generated (replace if real data turns up): Fire Beetle (9699) guid 8267406, Mount Hyjal: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8267406;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267406;
DELETE FROM `waypoint_data` WHERE `id`=82674060;

-- generated (replace if real data turns up): Carrion Rat (50485) guid 8267545, Mount Hyjal: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8267545;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267545;
DELETE FROM `waypoint_data` WHERE `id`=82675450;

-- generated (replace if real data turns up): Horrorguard (39724) guid 8267666, Mount Hyjal: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267666;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267666;
DELETE FROM `waypoint_data` WHERE `id`=82676660;

-- generated (replace if real data turns up): Twilight Retainer (40767) guid 8267677, Mount Hyjal: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267677;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267677;
DELETE FROM `waypoint_data` WHERE `id`=82676770;

-- generated (replace if real data turns up): Twilight Scorchlord (41500) guid 8267818, Mount Hyjal: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8267818;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8267818;
DELETE FROM `waypoint_data` WHERE `id`=82678180;

-- generated (replace if real data turns up): Hyjal Darkhawk (42660) guid 8268095, Mount Hyjal: walked a tiny loop over 4 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268095;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268095;
DELETE FROM `waypoint_data` WHERE `id`=82680950;

-- generated (replace if real data turns up): Hyjal Darkhawk (42660) guid 8268096, Mount Hyjal: shuffled back and forth over 2 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268096;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268096;
DELETE FROM `waypoint_data` WHERE `id`=82680960;

-- generated (replace if real data turns up): Hyjal Darkhawk (42660) guid 8268101, Mount Hyjal: shuffled back and forth over 3 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268101;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268101;
DELETE FROM `waypoint_data` WHERE `id`=82681010;

-- generated (replace if real data turns up): Lava Surger (46911) guid 8268118, Mount Hyjal: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268118;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268118;
DELETE FROM `waypoint_data` WHERE `id`=82681180;

-- generated (replace if real data turns up): Lava Surger (46911) guid 8268137, Mount Hyjal: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268137;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268137;
DELETE FROM `waypoint_data` WHERE `id`=82681370;

-- generated (replace if real data turns up): Lava Surger (46911) guid 8268152, Mount Hyjal: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268152;
DELETE FROM `waypoint_data` WHERE `id`=82681520;

-- generated (replace if real data turns up): Alpine Chipmunk (49779) guid 8268220, Mount Hyjal: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268220;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268220;
DELETE FROM `waypoint_data` WHERE `id`=82682200;

-- generated (replace if real data turns up): Pacified Hyjal Bear (40819) guid 8268452, Mount Hyjal: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268452;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268452;
DELETE FROM `waypoint_data` WHERE `id`=82684520;

-- generated (replace if real data turns up): Elfin Rabbit (49728) guid 8268612, Mount Hyjal: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268612;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268612;
DELETE FROM `waypoint_data` WHERE `id`=82686120;

-- generated (replace if real data turns up): Elfin Rabbit (49728) guid 8268630, Mount Hyjal: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268630;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268630;
DELETE FROM `waypoint_data` WHERE `id`=82686300;

-- generated (replace if real data turns up): Hyjal Eagle (42657) guid 8268820, Mount Hyjal: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268820;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268820;
DELETE FROM `waypoint_data` WHERE `id`=82688200;

-- generated (replace if real data turns up): Hyjal Huntress (42664) guid 8268865, Mount Hyjal: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8268865;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268865;
DELETE FROM `waypoint_data` WHERE `id`=82688650;

-- generated (replace if real data turns up): Hyjal Owl (42663) guid 8268905, Mount Hyjal: shuffled back and forth over 2 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268905;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268905;
DELETE FROM `waypoint_data` WHERE `id`=82689050;

-- generated (replace if real data turns up): Hyjal Owl (42663) guid 8268907, Mount Hyjal: shuffled back and forth over 3 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8268907;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8268907;
DELETE FROM `waypoint_data` WHERE `id`=82689070;

-- generated (replace if real data turns up): Grotto Vole (50419) guid 8269041, Mount Hyjal: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8269041;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269041;
DELETE FROM `waypoint_data` WHERE `id`=82690410;

-- generated (replace if real data turns up): Grotto Vole (50419) guid 8269042, Mount Hyjal: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8269042;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269042;
DELETE FROM `waypoint_data` WHERE `id`=82690420;

-- generated (replace if real data turns up): Grotto Vole (50419) guid 8269049, Mount Hyjal: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8269049;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269049;
DELETE FROM `waypoint_data` WHERE `id`=82690490;

-- generated (replace if real data turns up): Twilight Slavedriver (39438) guid 8269188, Mount Hyjal: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269188;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269188;
DELETE FROM `waypoint_data` WHERE `id`=82691880;

-- generated (replace if real data turns up): Twilight Slave (39431) guid 8269218, Mount Hyjal: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269218;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269218;
DELETE FROM `waypoint_data` WHERE `id`=82692180;

-- generated (replace if real data turns up): Silky Moth (49844) guid 8269420, Mount Hyjal: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269420;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269420;
DELETE FROM `waypoint_data` WHERE `id`=82694200;

-- generated (replace if real data turns up): Bat (20725) guid 8269516, Mount Hyjal: shuffled back and forth over 2 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269516;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269516;
DELETE FROM `waypoint_data` WHERE `id`=82695160;

-- generated (replace if real data turns up): Bat (20725) guid 8269517, Mount Hyjal: shuffled back and forth over 1 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269517;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269517;
DELETE FROM `waypoint_data` WHERE `id`=82695170;

-- generated (replace if real data turns up): Bat (20725) guid 8269521, Mount Hyjal: shuffled back and forth over 0 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269521;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269521;
DELETE FROM `waypoint_data` WHERE `id`=82695210;

-- generated (replace if real data turns up): Bat (20725) guid 8269524, Mount Hyjal: shuffled back and forth over 3 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269524;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269524;
DELETE FROM `waypoint_data` WHERE `id`=82695240;

-- generated (replace if real data turns up): Bat (20725) guid 8269531, Mount Hyjal: walked a tiny loop over 5 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269531;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269531;
DELETE FROM `waypoint_data` WHERE `id`=82695310;

-- generated (replace if real data turns up): School of Fish (6145) guid 8269542, Mount Hyjal: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8269542;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269542;
DELETE FROM `waypoint_data` WHERE `id`=82695420;

-- generated (replace if real data turns up): School of Fish (6145) guid 8269544, Mount Hyjal: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8269544;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269544;
DELETE FROM `waypoint_data` WHERE `id`=82695440;

-- generated (replace if real data turns up): Faerie Dragon (39921) guid 8269596, Mount Hyjal: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269596;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269596;
DELETE FROM `waypoint_data` WHERE `id`=82695960;

-- generated (replace if real data turns up): Faerie Dragon (39921) guid 8269608, Mount Hyjal: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269608;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269608;
DELETE FROM `waypoint_data` WHERE `id`=82696080;

-- generated (replace if real data turns up): Faerie Dragon (39921) guid 8269611, Mount Hyjal: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269611;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269611;
DELETE FROM `waypoint_data` WHERE `id`=82696110;

-- generated (replace if real data turns up): Scalding Rock Elemental (40229) guid 8269640, Mount Hyjal: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269640;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269640;
DELETE FROM `waypoint_data` WHERE `id`=82696400;

-- generated (replace if real data turns up): Scalding Rock Elemental (40229) guid 8269645, Mount Hyjal: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269645;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269645;
DELETE FROM `waypoint_data` WHERE `id`=82696450;

-- generated (replace if real data turns up): Charred Flamewaker (52791) guid 8269908, Mount Hyjal: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8269908;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8269908;
DELETE FROM `waypoint_data` WHERE `id`=82699080;

-- generated (replace if real data turns up): Alpine Songbird (52595) guid 8270345, Mount Hyjal: walked a tiny loop over 5 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8270345;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270345;
DELETE FROM `waypoint_data` WHERE `id`=82703450;

-- generated (replace if real data turns up): Thisalee Crow (41234) guid 8270373, Mount Hyjal: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8270373;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270373;
DELETE FROM `waypoint_data` WHERE `id`=82703730;

-- generated (replace if real data turns up): Druid of the Talon (41243) guid 8270374, Mount Hyjal: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8270374;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270374;
DELETE FROM `waypoint_data` WHERE `id`=82703740;

-- generated (replace if real data turns up): Druid of the Talon (41243) guid 8270375, Mount Hyjal: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8270375;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270375;
DELETE FROM `waypoint_data` WHERE `id`=82703750;

-- generated (replace if real data turns up): Blaithe (41084) guid 8270641, Mount Hyjal: shuffled back and forth over 1 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8270641;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8270641;
DELETE FROM `waypoint_data` WHERE `id`=82706410;

-- generated (replace if real data turns up): Immolated Supplicant (39453) guid 8271378, Mount Hyjal: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8271378;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271378;
DELETE FROM `waypoint_data` WHERE `id`=82713780;

-- generated (replace if real data turns up): Galenges (52399) guid 8271650, Mount Hyjal: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8271650;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271650;
DELETE FROM `waypoint_data` WHERE `id`=82716500;

-- generated (replace if real data turns up): Spirit of Malorne (52401) guid 8271651, Mount Hyjal: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8271651;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8271651;
DELETE FROM `waypoint_data` WHERE `id`=82716510;

-- generated (replace if real data turns up): Dread Swoop (4692) guid 8287421, Desolace: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8287421;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8287421;
DELETE FROM `waypoint_data` WHERE `id`=82874210;

-- generated (replace if real data turns up): Gelkis Earthcaller (4651) guid 8287694, Desolace: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8287694;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8287694;
DELETE FROM `waypoint_data` WHERE `id`=82876940;

-- generated (replace if real data turns up): Forest Moth (49842) guid 8287982, Desolace: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8287982;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8287982;
DELETE FROM `waypoint_data` WHERE `id`=82879820;

-- generated (replace if real data turns up): Rat (4075) guid 8288346, Desolace: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8288346;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8288346;
DELETE FROM `waypoint_data` WHERE `id`=82883460;

-- generated (replace if real data turns up): Ambereye Reaver (11786) guid 8288581, Desolace: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8288581;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8288581;
DELETE FROM `waypoint_data` WHERE `id`=82885810;

-- generated (replace if real data turns up): Burning Blade Warlock (35452) guid 8289082, Desolace: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8289082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8289082;
DELETE FROM `waypoint_data` WHERE `id`=82890820;

-- generated (replace if real data turns up): Hatefury Rogue (4670) guid 8289686, Desolace: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8289686;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8289686;
DELETE FROM `waypoint_data` WHERE `id`=82896860;

-- generated (replace if real data turns up): Hatefury Trickster (4671) guid 8289688, Desolace: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8289688;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8289688;
DELETE FROM `waypoint_data` WHERE `id`=82896880;

-- generated (replace if real data turns up): Lesser Infernal (35591) guid 8289937, Desolace: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8289937;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8289937;
DELETE FROM `waypoint_data` WHERE `id`=82899370;

-- generated (replace if real data turns up): Burning Blade Warlock (36414) guid 8290117, Desolace: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8290117;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8290117;
DELETE FROM `waypoint_data` WHERE `id`=82901170;

-- generated (replace if real data turns up): Burning Blade Warlock (36414) guid 8290155, Desolace: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8290155;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8290155;
DELETE FROM `waypoint_data` WHERE `id`=82901550;

-- generated (replace if real data turns up): Burning Blade Warlock (36414) guid 8290170, Desolace: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8290170;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8290170;
DELETE FROM `waypoint_data` WHERE `id`=82901700;

-- generated (replace if real data turns up): Burning Blade Warlock (36414) guid 8290171, Desolace: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8290171;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8290171;
DELETE FROM `waypoint_data` WHERE `id`=82901710;

-- generated (replace if real data turns up): Disciple of Elune (35384) guid 8290267, Desolace: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8290267;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8290267;
DELETE FROM `waypoint_data` WHERE `id`=82902670;

-- generated (replace if real data turns up): Disciple of Elune (35384) guid 8290279, Desolace: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8290279;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8290279;
DELETE FROM `waypoint_data` WHERE `id`=82902790;

-- generated (replace if real data turns up): Gordok Mauler (11442) guid 8307020, Feralas: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8307020;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8307020;
DELETE FROM `waypoint_data` WHERE `id`=83070200;

-- generated (replace if real data turns up): Jademir Echospawn (39395) guid 8307691, Feralas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8307691;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8307691;
DELETE FROM `waypoint_data` WHERE `id`=83076910;

-- generated (replace if real data turns up): Sea Elemental (5461) guid 8307943, Feralas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8307943;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8307943;
DELETE FROM `waypoint_data` WHERE `id`=83079430;

-- generated (replace if real data turns up): Druid of the Talon (51832) guid 8308019, Feralas: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308019;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308019;
DELETE FROM `waypoint_data` WHERE `id`=83080190;

-- generated (replace if real data turns up): Feral Scar Yeti (39896) guid 8308073, Feralas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308073;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308073;
DELETE FROM `waypoint_data` WHERE `id`=83080730;

-- generated (replace if real data turns up): Feral Scar Yeti (39896) guid 8308074, Feralas: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308074;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308074;
DELETE FROM `waypoint_data` WHERE `id`=83080740;

-- generated (replace if real data turns up): Feral Scar Yeti (39896) guid 8308075, Feralas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308075;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308075;
DELETE FROM `waypoint_data` WHERE `id`=83080750;

-- generated (replace if real data turns up): Feral Scar Yeti (39896) guid 8308077, Feralas: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308077;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308077;
DELETE FROM `waypoint_data` WHERE `id`=83080770;

-- generated (replace if real data turns up): Gordunni Warlock (5240) guid 8308520, Feralas: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308520;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308520;
DELETE FROM `waypoint_data` WHERE `id`=83085200;

-- generated (replace if real data turns up): Gordunni Warlock (5240) guid 8308523, Feralas: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308523;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308523;
DELETE FROM `waypoint_data` WHERE `id`=83085230;

-- generated (replace if real data turns up): Gordunni Warlock (5240) guid 8308536, Feralas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308536;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308536;
DELETE FROM `waypoint_data` WHERE `id`=83085360;

-- generated (replace if real data turns up): Gordunni Shaman (5236) guid 8308560, Feralas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308560;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308560;
DELETE FROM `waypoint_data` WHERE `id`=83085600;

-- generated (replace if real data turns up): Gordok Ogre-Mage (11443) guid 8308753, Feralas: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308753;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308753;
DELETE FROM `waypoint_data` WHERE `id`=83087530;

-- generated (replace if real data turns up): Gordok Ogre-Mage (11443) guid 8308769, Feralas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308769;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308769;
DELETE FROM `waypoint_data` WHERE `id`=83087690;

-- generated (replace if real data turns up): Zukk'ash Tunneler (5247) guid 8308854, Feralas: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8308854;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308854;
DELETE FROM `waypoint_data` WHERE `id`=83088540;

-- generated (replace if real data turns up): Grimtotem Raider (7725) guid 8308877, Feralas: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308877;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308877;
DELETE FROM `waypoint_data` WHERE `id`=83088770;

-- generated (replace if real data turns up): Grimtotem Raider (7725) guid 8308878, Feralas: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8308878;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8308878;
DELETE FROM `waypoint_data` WHERE `id`=83088780;

-- generated (replace if real data turns up): Oil Slime (51752) guid 8309515, Feralas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8309515;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8309515;
DELETE FROM `waypoint_data` WHERE `id`=83095150;

-- generated (replace if real data turns up): Oil Slime (51752) guid 8309517, Feralas: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8309517;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8309517;
DELETE FROM `waypoint_data` WHERE `id`=83095170;

-- generated (replace if real data turns up): Oil Slime (51752) guid 8309520, Feralas: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8309520;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8309520;
DELETE FROM `waypoint_data` WHERE `id`=83095200;

-- generated (replace if real data turns up): Warpwood Moss Flayer (7100) guid 8327031, Felwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8327031;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327031;
DELETE FROM `waypoint_data` WHERE `id`=83270310;

-- generated (replace if real data turns up): Tainted Cockroach (10017) guid 8327224, Felwood: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8327224;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327224;
DELETE FROM `waypoint_data` WHERE `id`=83272240;

-- generated (replace if real data turns up): Tainted Cockroach (10017) guid 8327248, Felwood: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8327248;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327248;
DELETE FROM `waypoint_data` WHERE `id`=83272480;

-- generated (replace if real data turns up): Whisperwind Healer (48007) guid 8327848, Felwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8327848;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327848;
DELETE FROM `waypoint_data` WHERE `id`=83278480;

-- generated (replace if real data turns up): Whisperwind Healer (48007) guid 8327849, Felwood: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8327849;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327849;
DELETE FROM `waypoint_data` WHERE `id`=83278490;

-- generated (replace if real data turns up): Whisperwind Healer (48007) guid 8327859, Felwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8327859;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8327859;
DELETE FROM `waypoint_data` WHERE `id`=83278590;

-- generated (replace if real data turns up): Tainted Ooze (7092) guid 8328207, Felwood: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8328207;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8328207;
DELETE FROM `waypoint_data` WHERE `id`=83282070;

-- generated (replace if real data turns up): Tainted Ooze (7092) guid 8328218, Felwood: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8328218;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8328218;
DELETE FROM `waypoint_data` WHERE `id`=83282180;

-- generated (replace if real data turns up): Entropic Horror (9879) guid 8328635, Felwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8328635;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8328635;
DELETE FROM `waypoint_data` WHERE `id`=83286350;

-- generated (replace if real data turns up): Talonbranch Prowler (48311) guid 8328991, Felwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8328991;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8328991;
DELETE FROM `waypoint_data` WHERE `id`=83289910;

-- generated (replace if real data turns up): Hive'Zora Wasp (11727) guid 8347015, Silithus: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347015;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347015;
DELETE FROM `waypoint_data` WHERE `id`=83470150;

-- generated (replace if real data turns up): Hive'Zora Wasp (11727) guid 8347039, Silithus: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347039;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347039;
DELETE FROM `waypoint_data` WHERE `id`=83470390;

-- generated (replace if real data turns up): Hive'Zora Wasp (11727) guid 8347041, Silithus: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347041;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347041;
DELETE FROM `waypoint_data` WHERE `id`=83470410;

-- generated (replace if real data turns up): Hive'Zora Wasp (11727) guid 8347058, Silithus: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347058;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347058;
DELETE FROM `waypoint_data` WHERE `id`=83470580;

-- generated (replace if real data turns up): Hive'Zora Wasp (11727) guid 8347079, Silithus: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347079;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347079;
DELETE FROM `waypoint_data` WHERE `id`=83470790;

-- generated (replace if real data turns up): Hive'Ashi Sandstalker (11723) guid 8347233, Silithus: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347233;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347233;
DELETE FROM `waypoint_data` WHERE `id`=83472330;

-- generated (replace if real data turns up): Hive'Ashi Sandstalker (11723) guid 8347234, Silithus: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347234;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347234;
DELETE FROM `waypoint_data` WHERE `id`=83472340;

-- generated (replace if real data turns up): Hive'Ashi Sandstalker (11723) guid 8347236, Silithus: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347236;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347236;
DELETE FROM `waypoint_data` WHERE `id`=83472360;

-- generated (replace if real data turns up): Hive'Ashi Sandstalker (11723) guid 8347238, Silithus: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347238;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347238;
DELETE FROM `waypoint_data` WHERE `id`=83472380;

-- generated (replace if real data turns up): Hive'Ashi Sandstalker (11723) guid 8347240, Silithus: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347240;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347240;
DELETE FROM `waypoint_data` WHERE `id`=83472400;

-- generated (replace if real data turns up): Hive'Ashi Sandstalker (11723) guid 8347245, Silithus: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347245;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347245;
DELETE FROM `waypoint_data` WHERE `id`=83472450;

-- generated (replace if real data turns up): Hive'Zora Reaver (11728) guid 8347300, Silithus: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347300;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347300;
DELETE FROM `waypoint_data` WHERE `id`=83473000;

-- generated (replace if real data turns up): Beetle (15475) guid 8347486, Silithus: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347486;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347486;
DELETE FROM `waypoint_data` WHERE `id`=83474860;

-- generated (replace if real data turns up): Beetle (15475) guid 8347704, Silithus: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347704;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347704;
DELETE FROM `waypoint_data` WHERE `id`=83477040;

-- generated (replace if real data turns up): Hive'Regal Slavemaker (11733) guid 8347905, Silithus: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347905;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347905;
DELETE FROM `waypoint_data` WHERE `id`=83479050;

-- generated (replace if real data turns up): Hive'Regal Ambusher (11730) guid 8347956, Silithus: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347956;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347956;
DELETE FROM `waypoint_data` WHERE `id`=83479560;

-- generated (replace if real data turns up): Hive'Regal Ambusher (11730) guid 8347960, Silithus: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347960;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347960;
DELETE FROM `waypoint_data` WHERE `id`=83479600;

-- generated (replace if real data turns up): Hive'Regal Ambusher (11730) guid 8347966, Silithus: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347966;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347966;
DELETE FROM `waypoint_data` WHERE `id`=83479660;

-- generated (replace if real data turns up): Hive'Regal Ambusher (11730) guid 8347971, Silithus: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347971;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347971;
DELETE FROM `waypoint_data` WHERE `id`=83479710;

-- generated (replace if real data turns up): Hive'Regal Ambusher (11730) guid 8347977, Silithus: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8347977;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8347977;
DELETE FROM `waypoint_data` WHERE `id`=83479770;

-- generated (replace if real data turns up): Hive'Zora Waywatcher (11725) guid 8348051, Silithus: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8348051;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8348051;
DELETE FROM `waypoint_data` WHERE `id`=83480510;

-- generated (replace if real data turns up): Twilight Avenger (11880) guid 8348859, Silithus: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8348859;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8348859;
DELETE FROM `waypoint_data` WHERE `id`=83488590;

-- generated (replace if real data turns up): Twilight Geolord (11881) guid 8348929, Silithus: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8348929;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8348929;
DELETE FROM `waypoint_data` WHERE `id`=83489290;

-- generated (replace if real data turns up): Stone Guardian (6560) guid 8367128, Un'Goro Crater: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8367128;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8367128;
DELETE FROM `waypoint_data` WHERE `id`=83671280;

-- generated (replace if real data turns up): Stone Guardian (6560) guid 8367135, Un'Goro Crater: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8367135;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8367135;
DELETE FROM `waypoint_data` WHERE `id`=83671350;

-- generated (replace if real data turns up): Silky Moth (49844) guid 8367315, Un'Goro Crater: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8367315;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8367315;
DELETE FROM `waypoint_data` WHERE `id`=83673150;

-- generated (replace if real data turns up): Silky Moth (49844) guid 8367331, Un'Goro Crater: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8367331;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8367331;
DELETE FROM `waypoint_data` WHERE `id`=83673310;

-- generated (replace if real data turns up): Silky Moth (49844) guid 8367352, Un'Goro Crater: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8367352;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8367352;
DELETE FROM `waypoint_data` WHERE `id`=83673520;

-- generated (replace if real data turns up): Parrot (9600) guid 8367770, Un'Goro Crater: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8367770;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8367770;
DELETE FROM `waypoint_data` WHERE `id`=83677700;

-- generated (replace if real data turns up): Parrot (9600) guid 8367831, Un'Goro Crater: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8367831;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8367831;
DELETE FROM `waypoint_data` WHERE `id`=83678310;

-- generated (replace if real data turns up): Cockroach (45439) guid 8367880, Un'Goro Crater: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8367880;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8367880;
DELETE FROM `waypoint_data` WHERE `id`=83678800;

-- generated (replace if real data turns up): Young Diemetradon (9162) guid 8368061, Un'Goro Crater: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8368061;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8368061;
DELETE FROM `waypoint_data` WHERE `id`=83680610;

-- generated (replace if real data turns up): Ravasaur Runner (6506) guid 8368354, Un'Goro Crater: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8368354;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8368354;
DELETE FROM `waypoint_data` WHERE `id`=83683540;

-- generated (replace if real data turns up): Plated Stegodon (6502) guid 8368466, Un'Goro Crater: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8368466;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8368466;
DELETE FROM `waypoint_data` WHERE `id`=83684660;

-- generated (replace if real data turns up): Tar Lord (6519) guid 8368500, Un'Goro Crater: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8368500;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8368500;
DELETE FROM `waypoint_data` WHERE `id`=83685000;

-- generated (replace if real data turns up): Muculent Ooze (6556) guid 8368606, Un'Goro Crater: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8368606;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8368606;
DELETE FROM `waypoint_data` WHERE `id`=83686060;

-- generated (replace if real data turns up): Marshal Expeditions Mercenary (51525) guid 8368623, Un'Goro Crater: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8368623;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8368623;
DELETE FROM `waypoint_data` WHERE `id`=83686230;

-- generated (replace if real data turns up): Moonstalker Matriarch (2071) guid 8487069, Darkshore: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8487069;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8487069;
DELETE FROM `waypoint_data` WHERE `id`=84870690;

-- generated (replace if real data turns up): Greymist Refugee (34339) guid 8487124, Darkshore: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8487124;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8487124;
DELETE FROM `waypoint_data` WHERE `id`=84871240;

-- generated (replace if real data turns up): Crown Thug (37917) guid 8487195, Darkshore: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8487195;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8487195;
DELETE FROM `waypoint_data` WHERE `id`=84871950;

-- generated (replace if real data turns up): Crown Thug (37917) guid 8487197, Darkshore: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8487197;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8487197;
DELETE FROM `waypoint_data` WHERE `id`=84871970;

-- generated (replace if real data turns up): Whitetail Doe (34396) guid 8487254, Darkshore: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8487254;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8487254;
DELETE FROM `waypoint_data` WHERE `id`=84872540;

-- generated (replace if real data turns up): Minion of Omen (15466) guid 9520370, Moonglade: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9520370;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9520370;
DELETE FROM `waypoint_data` WHERE `id`=95203700;

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521518, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521518;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521518;
DELETE FROM `waypoint_data` WHERE `id`=95215180;

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521534, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521534;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521534;
DELETE FROM `waypoint_data` WHERE `id`=95215340;

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521545, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521545;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521545;
DELETE FROM `waypoint_data` WHERE `id`=95215450;

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521546, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521546;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521546;
DELETE FROM `waypoint_data` WHERE `id`=95215460;

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521553, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521553;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521553;
DELETE FROM `waypoint_data` WHERE `id`=95215530;

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521555, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521555;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521555;
DELETE FROM `waypoint_data` WHERE `id`=95215550;

-- generated (replace if real data turns up): Twilight Firesworn (25863) guid 9521557, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521557;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521557;
DELETE FROM `waypoint_data` WHERE `id`=95215570;

-- generated (replace if real data turns up): Twilight Flameguard (25866) guid 9521570, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521570;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521570;
DELETE FROM `waypoint_data` WHERE `id`=95215700;

-- generated (replace if real data turns up): Twilight Flameguard (25866) guid 9521586, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521586;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521586;
DELETE FROM `waypoint_data` WHERE `id`=95215860;

-- generated (replace if real data turns up): Twilight Flameguard (25866) guid 9521595, Ashenvale: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521595;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521595;
DELETE FROM `waypoint_data` WHERE `id`=95215950;

-- generated (replace if real data turns up): Twilight Flameguard (25866) guid 9521606, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9521606;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9521606;
DELETE FROM `waypoint_data` WHERE `id`=95216060;

-- generated (replace if real data turns up): Crown Technician (51613) guid 9526780, Uldum: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9526780;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9526780;
DELETE FROM `waypoint_data` WHERE `id`=95267800;

-- generated (replace if real data turns up): Crown Technician (51613) guid 9526782, Uldum: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9526782;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9526782;
DELETE FROM `waypoint_data` WHERE `id`=95267820;

-- generated (replace if real data turns up): Toad (1420) guid 9562764, Orgrimmar: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562764;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562764;
DELETE FROM `waypoint_data` WHERE `id`=95627640;

-- generated (replace if real data turns up): Prairie Wolf Alpha (2960) guid 9562791, Mulgore: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562791;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562791;
DELETE FROM `waypoint_data` WHERE `id`=95627910;

-- generated (replace if real data turns up): Windfury Sorceress (2964) guid 9562795, Mulgore: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562795;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562795;
DELETE FROM `waypoint_data` WHERE `id`=95627950;

-- generated (replace if real data turns up): Venture Co. Worker (2978) guid 9562797, Mulgore: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562797;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562797;
DELETE FROM `waypoint_data` WHERE `id`=95627970;

-- generated (replace if real data turns up): Surf Crawler (3106) guid 9562815, Durotar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562815;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562815;
DELETE FROM `waypoint_data` WHERE `id`=95628150;

-- generated (replace if real data turns up): Dustwind Harpy (3115) guid 9562820, Durotar: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562820;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562820;
DELETE FROM `waypoint_data` WHERE `id`=95628200;

-- generated (replace if real data turns up): Kolkar Stormer (3273) guid 9562872, Northern Barrens: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562872;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562872;
DELETE FROM `waypoint_data` WHERE `id`=95628720;

-- generated (replace if real data turns up): Kolkar Stormer (3273) guid 9562873, Northern Barrens: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562873;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562873;
DELETE FROM `waypoint_data` WHERE `id`=95628730;

-- generated (replace if real data turns up): Venture Co. Mercenary (3282) guid 9562886, Northern Barrens: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562886;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562886;
DELETE FROM `waypoint_data` WHERE `id`=95628860;

-- generated (replace if real data turns up): Venture Co. Mercenary (3282) guid 9562887, Northern Barrens: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562887;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562887;
DELETE FROM `waypoint_data` WHERE `id`=95628870;

-- generated (replace if real data turns up): Venture Co. Enforcer (3283) guid 9562888, Northern Barrens: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562888;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562888;
DELETE FROM `waypoint_data` WHERE `id`=95628880;

-- generated (replace if real data turns up): Adder (3300) guid 9562904, Southern Barrens: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562904;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562904;
DELETE FROM `waypoint_data` WHERE `id`=95629040;

-- generated (replace if real data turns up): Flatland Prowler (3566) guid 9562929, Mulgore: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562929;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562929;
DELETE FROM `waypoint_data` WHERE `id`=95629290;

-- generated (replace if real data turns up): Flatland Prowler (3566) guid 9562934, Mulgore: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562934;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562934;
DELETE FROM `waypoint_data` WHERE `id`=95629340;

-- generated (replace if real data turns up): Flatland Prowler (3566) guid 9562936, Mulgore: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562936;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562936;
DELETE FROM `waypoint_data` WHERE `id`=95629360;

-- generated (replace if real data turns up): Wrathtail Wave Rider (3713) guid 9562948, Ashenvale: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562948;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562948;
DELETE FROM `waypoint_data` WHERE `id`=95629480;

-- generated (replace if real data turns up): Foulweald Warrior (3743) guid 9562949, Ashenvale: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562949;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562949;
DELETE FROM `waypoint_data` WHERE `id`=95629490;

-- generated (replace if real data turns up): Bleakheart Shadowstalker (3770) guid 9562951, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562951;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562951;
DELETE FROM `waypoint_data` WHERE `id`=95629510;

-- generated (replace if real data turns up): Bleakheart Shadowstalker (3770) guid 9562952, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562952;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562952;
DELETE FROM `waypoint_data` WHERE `id`=95629520;

-- generated (replace if real data turns up): Severed Druid (3799) guid 9562956, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562956;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562956;
DELETE FROM `waypoint_data` WHERE `id`=95629560;

-- generated (replace if real data turns up): Severed Keeper (3803) guid 9562958, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562958;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562958;
DELETE FROM `waypoint_data` WHERE `id`=95629580;

-- generated (replace if real data turns up): Severed Keeper (3803) guid 9562959, Ashenvale: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562959;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562959;
DELETE FROM `waypoint_data` WHERE `id`=95629590;

-- generated (replace if real data turns up): Sap Beast (4020) guid 9562969, Stonetalon Mountains: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562969;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562969;
DELETE FROM `waypoint_data` WHERE `id`=95629690;

-- generated (replace if real data turns up): Roach (4076) guid 9562973, Ashenvale: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562973;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562973;
DELETE FROM `waypoint_data` WHERE `id`=95629730;

-- generated (replace if real data turns up): Firemane Scalebane (4328) guid 9563008, Dustwallow Marsh: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563008;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563008;
DELETE FROM `waypoint_data` WHERE `id`=95630080;

-- generated (replace if real data turns up): Dunemaul Brute (5474) guid 9563032, Tanaris: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563032;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563032;
DELETE FROM `waypoint_data` WHERE `id`=95630320;

-- generated (replace if real data turns up): Shore Crab (6827) guid 9563098, Azshara: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563098;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563098;
DELETE FROM `waypoint_data` WHERE `id`=95630980;

-- generated (replace if real data turns up): Southsea Swashbuckler (7858) guid 9563108, Tanaris: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563108;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563108;
DELETE FROM `waypoint_data` WHERE `id`=95631080;

-- generated (replace if real data turns up): Mosshoof Courser (8761) guid 9563129, Azshara: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563129;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563129;
DELETE FROM `waypoint_data` WHERE `id`=95631290;

-- generated (replace if real data turns up): Kolkar Invader (9524) guid 9563133, Northern Barrens: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563133;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563133;
DELETE FROM `waypoint_data` WHERE `id`=95631330;

-- generated (replace if real data turns up): Prince Raze (10647) guid 9563138, Ashenvale: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563138;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563138;
DELETE FROM `waypoint_data` WHERE `id`=95631380;

-- generated (replace if real data turns up): Swarm of bees (14894) guid 9563155, Northern Barrens: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563155;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563155;
DELETE FROM `waypoint_data` WHERE `id`=95631550;

-- generated (replace if real data turns up): Mill Courier (24007) guid 9563179, Dustwallow Marsh: shuffled back and forth over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563179;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563179;
DELETE FROM `waypoint_data` WHERE `id`=95631790;

-- generated (replace if real data turns up): Barrens Vulture (34640) guid 9563276, Northern Barrens: shuffled back and forth over 4 yd: stands (its spawn point is off the ground, so wandering would drop it)
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563276;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563276;
DELETE FROM `waypoint_data` WHERE `id`=95632760;

-- generated (replace if real data turns up): Talrendis Scout (35095) guid 9563374, Azshara: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563374;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563374;
DELETE FROM `waypoint_data` WHERE `id`=95633740;

-- generated (replace if real data turns up): The Velocistar (36527) guid 9563420, Azshara: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563420;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563420;
DELETE FROM `waypoint_data` WHERE `id`=95634200;

-- generated (replace if real data turns up): Enslaved Son of Arkkoroc (36868) guid 9563452, Azshara: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563452;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563452;
DELETE FROM `waypoint_data` WHERE `id`=95634520;

-- generated (replace if real data turns up): Enslaved Son of Arkkoroc (36868) guid 9563455, Azshara: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563455;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563455;
DELETE FROM `waypoint_data` WHERE `id`=95634550;

-- generated (replace if real data turns up): Airborne Priest (36937) guid 9563459, Azshara: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563459;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563459;
DELETE FROM `waypoint_data` WHERE `id`=95634590;

-- generated (replace if real data turns up): Airborne Priest (36937) guid 9563460, Azshara: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563460;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563460;
DELETE FROM `waypoint_data` WHERE `id`=95634600;

-- generated (replace if real data turns up): Dusthoof Giraffe (37082) guid 9563468, Southern Barrens: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563468;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563468;
DELETE FROM `waypoint_data` WHERE `id`=95634680;

-- generated (replace if real data turns up): Hecklefang Scavenger (37086) guid 9563481, Southern Barrens: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563481;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563481;
DELETE FROM `waypoint_data` WHERE `id`=95634810;

-- generated (replace if real data turns up): Krom'gar Assassin (41291) guid 9563560, Stonetalon Mountains: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563560;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563560;
DELETE FROM `waypoint_data` WHERE `id`=95635600;

-- generated (replace if real data turns up): Krom'gar Assassin (41291) guid 9563561, Stonetalon Mountains: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563561;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563561;
DELETE FROM `waypoint_data` WHERE `id`=95635610;

-- generated (replace if real data turns up): Krom'gar Assassin (41291) guid 9563563, Stonetalon Mountains: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563563;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563563;
DELETE FROM `waypoint_data` WHERE `id`=95635630;

-- generated (replace if real data turns up): Krom'gar Assassin (41291) guid 9563564, Stonetalon Mountains: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563564;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563564;
DELETE FROM `waypoint_data` WHERE `id`=95635640;

-- generated (replace if real data turns up): Krom'gar Assassin (41291) guid 9563568, Stonetalon Mountains: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563568;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563568;
DELETE FROM `waypoint_data` WHERE `id`=95635680;

-- generated (replace if real data turns up): Krom'gar Assassin (41291) guid 9563572, Stonetalon Mountains: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563572;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563572;
DELETE FROM `waypoint_data` WHERE `id`=95635720;

-- generated (replace if real data turns up): Sentinel Ambusher (41854) guid 9563583, Stonetalon Mountains: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563583;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563583;
DELETE FROM `waypoint_data` WHERE `id`=95635830;

-- generated (replace if real data turns up): Sentinel Ambusher (41854) guid 9563584, Stonetalon Mountains: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563584;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563584;
DELETE FROM `waypoint_data` WHERE `id`=95635840;

-- generated (replace if real data turns up): Sentinel Ambusher (41854) guid 9563585, Stonetalon Mountains: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563585;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563585;
DELETE FROM `waypoint_data` WHERE `id`=95635850;

-- generated (replace if real data turns up): Sentinel Ambusher (41854) guid 9563586, Stonetalon Mountains: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563586;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563586;
DELETE FROM `waypoint_data` WHERE `id`=95635860;

-- generated (replace if real data turns up): Sentinel Ambusher (41854) guid 9563587, Stonetalon Mountains: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563587;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563587;
DELETE FROM `waypoint_data` WHERE `id`=95635870;

-- generated (replace if real data turns up): Darnassian Scout (41865) guid 9563592, Stonetalon Mountains: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563592;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563592;
DELETE FROM `waypoint_data` WHERE `id`=95635920;

-- generated (replace if real data turns up): Bilgewater Foreman (42777) guid 9563643, Azshara: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563643;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563643;
DELETE FROM `waypoint_data` WHERE `id`=95636430;

-- generated (replace if real data turns up): Emerald Scarab (46128) guid 9563687, Uldum: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563687;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563687;
DELETE FROM `waypoint_data` WHERE `id`=95636870;

-- generated (replace if real data turns up): Amethyst Scarab (46129) guid 9563696, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563696;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563696;
DELETE FROM `waypoint_data` WHERE `id`=95636960;

-- generated (replace if real data turns up): Amethyst Scarab (46129) guid 9563697, Uldum: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563697;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563697;
DELETE FROM `waypoint_data` WHERE `id`=95636970;

-- generated (replace if real data turns up): Neferset Crocolisk (46317) guid 9563706, Uldum: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563706;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563706;
DELETE FROM `waypoint_data` WHERE `id`=95637060;

-- generated (replace if real data turns up): Neferset Crocolisk (46317) guid 9563707, Uldum: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563707;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563707;
DELETE FROM `waypoint_data` WHERE `id`=95637070;

-- generated (replace if real data turns up): Neferset Crocolisk (46317) guid 9563708, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563708;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563708;
DELETE FROM `waypoint_data` WHERE `id`=95637080;

-- generated (replace if real data turns up): Stillwater Slitherer (46868) guid 9563725, Uldum: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563725;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563725;
DELETE FROM `waypoint_data` WHERE `id`=95637250;

-- generated (replace if real data turns up): Stillwater Slitherer (46868) guid 9563726, Uldum: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9563726;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563726;
DELETE FROM `waypoint_data` WHERE `id`=95637260;

-- generated (replace if real data turns up): Neferset Denizen (48267) guid 9563779, Uldum: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563779;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563779;
DELETE FROM `waypoint_data` WHERE `id`=95637790;

-- generated (replace if real data turns up): Neferset Denizen (48267) guid 9563780, Uldum: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563780;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563780;
DELETE FROM `waypoint_data` WHERE `id`=95637800;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563819, Uldum: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563819;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563819;
DELETE FROM `waypoint_data` WHERE `id`=95638190;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563850, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563850;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563850;
DELETE FROM `waypoint_data` WHERE `id`=95638500;

-- generated (replace if real data turns up): Schnottz Infantryman (48629) guid 9563864, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563864;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563864;
DELETE FROM `waypoint_data` WHERE `id`=95638640;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563912, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563912;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563912;
DELETE FROM `waypoint_data` WHERE `id`=95639120;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563935, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563935;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563935;
DELETE FROM `waypoint_data` WHERE `id`=95639350;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563938, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563938;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563938;
DELETE FROM `waypoint_data` WHERE `id`=95639380;

-- generated (replace if real data turns up): Schnottz Infantryman (48713) guid 9563958, Uldum: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9563958;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9563958;
DELETE FROM `waypoint_data` WHERE `id`=95639580;

-- generated (replace if real data turns up): Sidewinder (49727) guid 9564027, Ahn'Qiraj: The Fallen Kingdom: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564027;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564027;
DELETE FROM `waypoint_data` WHERE `id`=95640270;

-- generated (replace if real data turns up): Sidewinder (49727) guid 9564035, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564035;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564035;
DELETE FROM `waypoint_data` WHERE `id`=95640350;

-- generated (replace if real data turns up): Sidewinder (49727) guid 9564060, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564060;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564060;
DELETE FROM `waypoint_data` WHERE `id`=95640600;

-- generated (replace if real data turns up): Horned Lizard (49732) guid 9564076, Uldum: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564076;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564076;
DELETE FROM `waypoint_data` WHERE `id`=95640760;

-- generated (replace if real data turns up): Horned Lizard (49732) guid 9564082, Uldum: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564082;
DELETE FROM `waypoint_data` WHERE `id`=95640820;

-- generated (replace if real data turns up): Horned Lizard (49732) guid 9564086, Uldum: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564086;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564086;
DELETE FROM `waypoint_data` WHERE `id`=95640860;

-- generated (replace if real data turns up): Horned Lizard (49732) guid 9564089, Uldum: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564089;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564089;
DELETE FROM `waypoint_data` WHERE `id`=95640890;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 9564097, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564097;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564097;
DELETE FROM `waypoint_data` WHERE `id`=95640970;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 9564105, Orgrimmar: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564105;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564105;
DELETE FROM `waypoint_data` WHERE `id`=95641050;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 9564112, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564112;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564112;
DELETE FROM `waypoint_data` WHERE `id`=95641120;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 9564125, Uldum: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564125;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564125;
DELETE FROM `waypoint_data` WHERE `id`=95641250;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 9564149, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564149;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564149;
DELETE FROM `waypoint_data` WHERE `id`=95641490;

-- generated (replace if real data turns up): Dung Beetle (49743) guid 9564167, Orgrimmar: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564167;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564167;
DELETE FROM `waypoint_data` WHERE `id`=95641670;

-- generated (replace if real data turns up): Rabbot (49772) guid 9564172, Winterspring: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564172;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564172;
DELETE FROM `waypoint_data` WHERE `id`=95641720;

-- generated (replace if real data turns up): Robo-Chick (49773) guid 9564174, Azshara: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564174;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564174;
DELETE FROM `waypoint_data` WHERE `id`=95641740;

-- generated (replace if real data turns up): Rabid Nut Varmint 5000 (49774) guid 9564180, Winterspring: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564180;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564180;
DELETE FROM `waypoint_data` WHERE `id`=95641800;

-- generated (replace if real data turns up): Leopard Scorpion (49832) guid 9564199, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564199;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564199;
DELETE FROM `waypoint_data` WHERE `id`=95641990;

-- generated (replace if real data turns up): Desert Spider (49835) guid 9564240, Uldum: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564240;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564240;
DELETE FROM `waypoint_data` WHERE `id`=95642400;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 9564257, Orgrimmar: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564257;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564257;
DELETE FROM `waypoint_data` WHERE `id`=95642570;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 9564262, Orgrimmar: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564262;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564262;
DELETE FROM `waypoint_data` WHERE `id`=95642620;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 9564271, Orgrimmar: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564271;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564271;
DELETE FROM `waypoint_data` WHERE `id`=95642710;

-- generated (replace if real data turns up): Spiny Lizard (49837) guid 9564273, Orgrimmar: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564273;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564273;
DELETE FROM `waypoint_data` WHERE `id`=95642730;

-- generated (replace if real data turns up): Locust (50490) guid 9564305, Uldum: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564305;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564305;
DELETE FROM `waypoint_data` WHERE `id`=95643050;

-- generated (replace if real data turns up): Locust (50490) guid 9564317, Uldum: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564317;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564317;
DELETE FROM `waypoint_data` WHERE `id`=95643170;

-- generated (replace if real data turns up): Mac Frog (50491) guid 9564391, Uldum: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564391;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564391;
DELETE FROM `waypoint_data` WHERE `id`=95643910;

-- generated (replace if real data turns up): Mac Frog (50491) guid 9564411, Uldum: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564411;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564411;
DELETE FROM `waypoint_data` WHERE `id`=95644110;

-- generated (replace if real data turns up): Mulgore Protector (51515) guid 9564576, Mulgore: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9564576;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564576;
DELETE FROM `waypoint_data` WHERE `id`=95645760;

-- generated (replace if real data turns up): Venomscale Spitter (51673) guid 9564588, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564588;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564588;
DELETE FROM `waypoint_data` WHERE `id`=95645880;

-- generated (replace if real data turns up): Venomscale Spitter (51673) guid 9564589, Uldum: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564589;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564589;
DELETE FROM `waypoint_data` WHERE `id`=95645890;

-- generated (replace if real data turns up): Sand-Husk Scarab (51674) guid 9564594, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564594;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564594;
DELETE FROM `waypoint_data` WHERE `id`=95645940;

-- generated (replace if real data turns up): Oasis Crocolisk (51675) guid 9564596, Uldum: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564596;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564596;
DELETE FROM `waypoint_data` WHERE `id`=95645960;

-- generated (replace if real data turns up): Oasis Crocolisk (51675) guid 9564607, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564607;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564607;
DELETE FROM `waypoint_data` WHERE `id`=95646070;

-- generated (replace if real data turns up): Marsh Serpent (51676) guid 9564611, Uldum: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564611;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564611;
DELETE FROM `waypoint_data` WHERE `id`=95646110;

-- generated (replace if real data turns up): Longstrider Gazelle (51713) guid 9564613, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9564613;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564613;
DELETE FROM `waypoint_data` WHERE `id`=95646130;

-- generated (replace if real data turns up): Northwatch Guard (51853) guid 9564631, Southern Barrens: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9564631;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564631;
DELETE FROM `waypoint_data` WHERE `id`=95646310;

-- generated (replace if real data turns up): Moonglade Warden (53563) guid 9564659, Moonglade: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9564659;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9564659;
DELETE FROM `waypoint_data` WHERE `id`=95646590;

-- generated (replace if real data turns up): Sunscale Lashtail (3254) guid 9710583, Northern Barrens: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9710583;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9710583;
DELETE FROM `waypoint_data` WHERE `id`=97105830;

-- generated (replace if real data turns up): Shadethicket Bark Ripper (3784) guid 9710860, Ashenvale: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9710860;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9710860;
DELETE FROM `waypoint_data` WHERE `id`=97108600;

-- generated (replace if real data turns up): Marine Halters (24841) guid 9711507, Dustwallow Marsh: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9711507;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711507;
DELETE FROM `waypoint_data` WHERE `id`=97115070;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9711523, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9711523;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711523;
DELETE FROM `waypoint_data` WHERE `id`=97115230;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9711526, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9711526;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711526;
DELETE FROM `waypoint_data` WHERE `id`=97115260;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9711527, Uldum: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9711527;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711527;
DELETE FROM `waypoint_data` WHERE `id`=97115270;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9711528, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9711528;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711528;
DELETE FROM `waypoint_data` WHERE `id`=97115280;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9711529, Uldum: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9711529;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9711529;
DELETE FROM `waypoint_data` WHERE `id`=97115290;

-- generated (replace if real data turns up): Grimtotem Straggler (36825) guid 9712244, Mulgore: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9712244;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9712244;
DELETE FROM `waypoint_data` WHERE `id`=97122440;

-- generated (replace if real data turns up): Oasis Moth (50496) guid 9714382, Uldum: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9714382;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9714382;
DELETE FROM `waypoint_data` WHERE `id`=97143820;

-- generated (replace if real data turns up): Oasis Crocolisk (51675) guid 9714618, Uldum: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9714618;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9714618;
DELETE FROM `waypoint_data` WHERE `id`=97146180;

-- generated (replace if real data turns up): Marsh Serpent (51676) guid 9714674, Uldum: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9714674;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9714674;
DELETE FROM `waypoint_data` WHERE `id`=97146740;

-- generated (replace if real data turns up): Carrion Bird (51760) guid 9714766, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9714766;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9714766;
DELETE FROM `waypoint_data` WHERE `id`=97147660;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9783972, Uldum: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783972;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783972;
DELETE FROM `waypoint_data` WHERE `id`=97839720;

-- generated (replace if real data turns up): Totally Generic Bunny (JSB) (28960) guid 9783991, Uldum: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783991;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783991;
DELETE FROM `waypoint_data` WHERE `id`=97839910;

-- generated (replace if real data turns up): Darnassus Hippogryph Rider (51371) guid 139357, Darnassus: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=1393570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1393570,1,10097.500,2531.020,1386.950,5.3133,0,1,0,100,0),
(1393570,2,10062.200,2582.515,1378.710,0.0000,0,1,0,100,0),
(1393570,3,10026.900,2634.010,1370.470,0.0000,0,1,0,100,0),
(1393570,4,10026.900,2634.010,1370.470,0.0000,0,1,0,100,0),
(1393570,5,9989.155,2580.280,1376.060,0.0000,0,1,0,100,0),
(1393570,6,9951.410,2526.550,1381.650,0.0000,0,1,0,100,0),
(1393570,7,9913.670,2472.825,1387.235,0.0000,0,1,0,100,0),
(1393570,8,9875.930,2419.100,1392.820,0.0000,0,1,0,100,0),
(1393570,9,9838.185,2365.370,1398.410,0.0000,0,1,0,100,0),
(1393570,10,9800.440,2311.640,1404.000,0.0000,0,1,0,100,0),
(1393570,11,9880.410,2341.060,1396.770,0.0000,0,1,0,100,0),
(1393570,12,9960.370,2370.480,1389.530,0.3525,0,1,0,100,0),
(1393570,13,10006.080,2423.993,1388.670,0.0000,0,1,0,100,0),
(1393570,14,10051.790,2477.507,1387.810,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Darnassus Hippogryph Rider (51371) guid 139458, Darnassus: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=1394580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1394580,1,10117.100,2486.550,1348.280,2.5518,0,1,0,100,0),
(1394580,2,10169.300,2451.615,1361.160,0.0000,0,1,0,100,0),
(1394580,3,10221.500,2416.680,1374.040,0.0000,0,1,0,100,0),
(1394580,4,10174.700,2337.540,1380.150,0.0000,0,1,0,100,0),
(1394580,5,10127.800,2258.410,1386.260,0.0000,0,1,0,100,0),
(1394580,6,10069.400,2298.355,1381.030,0.0000,0,1,0,100,0),
(1394580,7,10011.000,2338.300,1375.800,0.0000,0,1,0,100,0),
(1394580,8,9952.630,2378.250,1370.570,0.0000,0,1,0,100,0),
(1394580,9,9894.260,2418.200,1365.340,0.0000,0,1,0,100,0),
(1394580,10,9910.720,2507.660,1363.460,0.0000,0,1,0,100,0),
(1394580,11,9927.190,2597.110,1361.580,0.0000,0,1,0,100,0),
(1394580,12,9955.240,2560.750,1347.120,0.0000,0,1,0,100,0),
(1394580,13,10008.200,2566.360,1341.740,0.1055,0,1,0,100,0),
(1394580,14,10062.650,2526.455,1345.010,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Darnassus Hippogryph Rider (51371) guid 139546, Darnassus: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=1395460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1395460,1,10157.100,2614.140,1358.510,2.5600,0,1,0,100,0),
(1395460,2,10222.000,2571.470,1366.780,0.0000,0,1,0,100,0),
(1395460,3,10286.900,2528.800,1375.040,0.0000,0,1,0,100,0),
(1395460,4,10259.500,2485.465,1375.725,0.0000,0,1,0,100,0),
(1395460,5,10232.100,2442.130,1376.410,0.0000,0,1,0,100,0),
(1395460,6,10204.700,2398.795,1377.095,0.0000,0,1,0,100,0),
(1395460,7,10177.300,2355.460,1377.780,0.0000,0,1,0,100,0),
(1395460,8,10149.900,2312.125,1378.465,0.0000,0,1,0,100,0),
(1395460,9,10122.500,2268.790,1379.150,0.0000,0,1,0,100,0),
(1395460,10,10063.850,2259.085,1378.210,0.0000,0,1,0,100,0),
(1395460,11,10005.200,2249.380,1377.270,0.0000,0,1,0,100,0),
(1395460,12,9946.530,2239.675,1376.325,0.0000,0,1,0,100,0),
(1395460,13,9887.860,2229.970,1375.380,0.0000,0,1,0,100,0),
(1395460,14,9869.165,2285.755,1377.560,0.0000,0,1,0,100,0),
(1395460,15,9850.470,2341.540,1379.740,0.0000,0,1,0,100,0),
(1395460,16,9831.775,2397.330,1381.920,0.0000,0,1,0,100,0),
(1395460,17,9813.080,2453.120,1384.100,0.0000,0,1,0,100,0),
(1395460,18,9879.610,2452.920,1384.660,0.0000,0,1,0,100,0),
(1395460,19,9946.140,2452.720,1385.220,0.0000,0,1,0,100,0),
(1395460,20,10012.670,2452.515,1385.785,0.0000,0,1,0,100,0),
(1395460,21,10079.200,2452.310,1386.350,0.0000,0,1,0,100,0),
(1395460,22,10094.000,2384.670,1355.890,4.9278,0,1,0,100,0),
(1395460,23,10115.033,2461.160,1356.763,0.0000,0,1,0,100,0),
(1395460,24,10136.067,2537.650,1357.637,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Darnassus Hippogryph Rider (51371) guid 139556, Darnassus: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=1395560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1395560,1,10006.700,2410.920,1361.760,1.9460,0,1,0,100,0),
(1395560,2,10051.900,2296.170,1370.380,0.0000,0,1,0,100,0),
(1395560,3,10187.200,2298.910,1396.860,0.0000,0,1,0,100,0),
(1395560,4,10261.500,2330.400,1405.960,0.0000,0,1,0,100,0),
(1395560,5,10235.000,2383.420,1393.460,0.0000,0,1,0,100,0),
(1395560,6,10184.000,2415.550,1371.170,2.5794,0,1,0,100,0),
(1395560,7,10235.000,2383.420,1393.460,0.0000,0,1,0,100,0),
(1395560,8,10261.500,2330.400,1405.960,0.0000,0,1,0,100,0),
(1395560,9,10187.200,2298.910,1396.860,0.0000,0,1,0,100,0),
(1395560,10,10051.900,2296.170,1370.380,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Darnassus Hippogryph Rider (51371) guid 139680, Darnassus: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=1396800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(1396800,1,10185.900,2405.570,1395.250,5.2745,0,1,0,100,0),
(1396800,2,10135.100,2486.210,1387.950,0.0000,0,1,0,100,0),
(1396800,3,10074.450,2487.695,1387.165,0.0000,0,1,0,100,0),
(1396800,4,10013.800,2489.180,1386.380,0.0000,0,1,0,100,0),
(1396800,5,9953.160,2490.660,1385.600,0.0000,0,1,0,100,0),
(1396800,6,9892.520,2492.140,1384.820,0.0000,0,1,0,100,0),
(1396800,7,9831.875,2493.625,1384.035,0.0000,0,1,0,100,0),
(1396800,8,9771.230,2495.110,1383.250,0.0000,0,1,0,100,0),
(1396800,9,9717.320,2436.950,1386.710,0.0000,0,1,0,100,0),
(1396800,10,9702.510,2374.510,1387.915,0.0000,0,1,0,100,0),
(1396800,11,9687.700,2312.070,1389.120,0.0000,0,1,0,100,0),
(1396800,12,9736.330,2280.935,1395.005,0.0000,0,1,0,100,0),
(1396800,13,9784.960,2249.800,1400.890,0.0000,0,1,0,100,0),
(1396800,14,9833.595,2218.670,1406.775,0.0000,0,1,0,100,0),
(1396800,15,9882.230,2187.540,1412.660,5.7138,0,1,0,100,0),
(1396800,16,9958.147,2242.048,1408.308,0.0000,0,1,0,100,0),
(1396800,17,10034.065,2296.555,1403.955,0.0000,0,1,0,100,0),
(1396800,18,10109.983,2351.062,1399.602,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8268981, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82689810;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82689810,1,4929.120,-2452.140,1452.580,2.6012,0,0,0,100,0),
(82689810,2,4929.970,-2452.650,1452.580,0.0000,0,0,0,100,0),
(82689810,3,4930.800,-2453.540,1453.980,0.0000,0,0,0,100,0),
(82689810,4,4933.270,-2456.730,1449.320,0.0000,0,0,0,100,0),
(82689810,5,4938.470,-2464.200,1451.680,0.0000,0,0,0,100,0),
(82689810,6,4936.500,-2474.500,1459.310,0.0000,0,0,0,100,0),
(82689810,7,4928.070,-2496.740,1464.040,0.0000,0,0,0,100,0),
(82689810,8,4937.260,-2513.010,1478.230,0.0000,0,0,0,100,0),
(82689810,9,4951.040,-2613.110,1513.560,0.0000,0,0,0,100,0),
(82689810,10,4926.790,-2689.670,1516.770,0.0000,0,0,0,100,0),
(82689810,11,4902.550,-2766.220,1519.980,0.0000,0,0,0,100,0),
(82689810,12,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82689810,13,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82689810,14,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82689810,15,4902.550,-2766.220,1519.980,0.0000,0,0,0,100,0),
(82689810,16,4926.790,-2689.670,1516.770,0.0000,0,0,0,100,0),
(82689810,17,4951.040,-2613.110,1513.560,0.0000,0,0,0,100,0),
(82689810,18,4937.260,-2513.010,1478.230,0.0000,0,0,0,100,0),
(82689810,19,4928.070,-2496.740,1464.040,0.0000,0,0,0,100,0),
(82689810,20,4936.500,-2474.500,1459.310,0.0000,0,0,0,100,0),
(82689810,21,4938.470,-2464.200,1451.680,0.0000,0,0,0,100,0),
(82689810,22,4933.270,-2456.730,1449.320,0.0000,0,0,0,100,0),
(82689810,23,4930.800,-2453.540,1453.980,0.0000,0,0,0,100,0),
(82689810,24,4929.970,-2452.650,1452.580,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8268996, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82689960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82689960,1,4924.770,-2575.280,1436.990,1.6407,0,0,0,100,0),
(82689960,2,4924.840,-2576.280,1436.990,0.0000,0,0,0,100,0),
(82689960,3,4924.430,-2576.090,1434.050,0.0000,0,0,0,100,0),
(82689960,4,4916.880,-2582.480,1436.210,0.0000,0,0,0,100,0),
(82689960,5,4913.360,-2587.450,1439.320,0.0000,0,0,0,100,0),
(82689960,6,4913.330,-2612.340,1451.320,0.0000,0,0,0,100,0),
(82689960,7,4896.080,-2657.200,1469.680,0.0000,0,0,0,100,0),
(82689960,8,4840.920,-2700.280,1500.880,0.0000,0,0,0,100,0),
(82689960,9,4866.120,-2777.210,1522.480,0.0000,0,0,0,100,0),
(82689960,10,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82689960,11,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82689960,12,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82689960,13,4866.120,-2777.210,1522.480,0.0000,0,0,0,100,0),
(82689960,14,4840.920,-2700.280,1500.880,0.0000,0,0,0,100,0),
(82689960,15,4896.080,-2657.200,1469.680,0.0000,0,0,0,100,0),
(82689960,16,4913.330,-2612.340,1451.320,0.0000,0,0,0,100,0),
(82689960,17,4913.360,-2587.450,1439.320,0.0000,0,0,0,100,0),
(82689960,18,4916.880,-2582.480,1436.210,0.0000,0,0,0,100,0),
(82689960,19,4924.430,-2576.090,1434.050,0.0000,0,0,0,100,0),
(82689960,20,4924.840,-2576.280,1436.990,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8268999, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82689990;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82689990,1,4924.770,-2575.280,1436.990,1.6407,0,0,0,100,0),
(82689990,2,4924.840,-2576.280,1436.990,0.0000,0,0,0,100,0),
(82689990,3,4924.430,-2576.090,1434.050,0.0000,0,0,0,100,0),
(82689990,4,4916.880,-2582.480,1436.210,0.0000,0,0,0,100,0),
(82689990,5,4913.360,-2587.450,1439.320,0.0000,0,0,0,100,0),
(82689990,6,4913.330,-2612.340,1451.320,0.0000,0,0,0,100,0),
(82689990,7,4896.080,-2657.200,1469.680,0.0000,0,0,0,100,0),
(82689990,8,4840.920,-2700.280,1500.880,0.0000,0,0,0,100,0),
(82689990,9,4866.120,-2777.210,1522.480,0.0000,0,0,0,100,0),
(82689990,10,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82689990,11,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82689990,12,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82689990,13,4866.120,-2777.210,1522.480,0.0000,0,0,0,100,0),
(82689990,14,4840.920,-2700.280,1500.880,0.0000,0,0,0,100,0),
(82689990,15,4896.080,-2657.200,1469.680,0.0000,0,0,0,100,0),
(82689990,16,4913.330,-2612.340,1451.320,0.0000,0,0,0,100,0),
(82689990,17,4913.360,-2587.450,1439.320,0.0000,0,0,0,100,0),
(82689990,18,4916.880,-2582.480,1436.210,0.0000,0,0,0,100,0),
(82689990,19,4924.430,-2576.090,1434.050,0.0000,0,0,0,100,0),
(82689990,20,4924.840,-2576.280,1436.990,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269000, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82690000;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690000,1,4929.120,-2452.140,1452.580,2.6012,0,0,0,100,0),
(82690000,2,4929.970,-2452.650,1452.580,0.0000,0,0,0,100,0),
(82690000,3,4930.800,-2453.540,1453.980,0.0000,0,0,0,100,0),
(82690000,4,4933.270,-2456.730,1449.320,0.0000,0,0,0,100,0),
(82690000,5,4938.470,-2464.200,1451.680,0.0000,0,0,0,100,0),
(82690000,6,4936.500,-2474.500,1459.310,0.0000,0,0,0,100,0),
(82690000,7,4928.070,-2496.740,1464.040,0.0000,0,0,0,100,0),
(82690000,8,4937.260,-2513.010,1478.230,0.0000,0,0,0,100,0),
(82690000,9,4951.040,-2613.110,1513.560,0.0000,0,0,0,100,0),
(82690000,10,4926.790,-2689.670,1516.770,0.0000,0,0,0,100,0),
(82690000,11,4902.550,-2766.220,1519.980,0.0000,0,0,0,100,0),
(82690000,12,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690000,13,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690000,14,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690000,15,4902.550,-2766.220,1519.980,0.0000,0,0,0,100,0),
(82690000,16,4926.790,-2689.670,1516.770,0.0000,0,0,0,100,0),
(82690000,17,4951.040,-2613.110,1513.560,0.0000,0,0,0,100,0),
(82690000,18,4937.260,-2513.010,1478.230,0.0000,0,0,0,100,0),
(82690000,19,4928.070,-2496.740,1464.040,0.0000,0,0,0,100,0),
(82690000,20,4936.500,-2474.500,1459.310,0.0000,0,0,0,100,0),
(82690000,21,4938.470,-2464.200,1451.680,0.0000,0,0,0,100,0),
(82690000,22,4933.270,-2456.730,1449.320,0.0000,0,0,0,100,0),
(82690000,23,4930.800,-2453.540,1453.980,0.0000,0,0,0,100,0),
(82690000,24,4929.970,-2452.650,1452.580,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269001, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82690010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690010,1,4928.470,-2583.830,1453.070,0.6935,0,0,0,100,0),
(82690010,2,4927.700,-2584.470,1453.070,0.0000,0,0,0,100,0),
(82690010,3,4925.680,-2586.220,1456.640,0.0000,0,0,0,100,0),
(82690010,4,4955.420,-2605.570,1477.000,0.0000,0,0,0,100,0),
(82690010,5,4925.430,-2703.040,1496.840,0.0000,0,0,0,100,0),
(82690010,6,4884.270,-2759.500,1518.760,0.0000,0,0,0,100,0),
(82690010,7,4878.250,-2777.330,1518.760,0.0000,0,0,0,100,0),
(82690010,8,4874.070,-2783.860,1517.340,0.0000,0,0,0,100,0),
(82690010,9,4874.070,-2783.860,1517.340,0.0000,0,0,0,100,0),
(82690010,10,4874.070,-2783.860,1517.340,0.0000,0,0,0,100,0),
(82690010,11,4878.250,-2777.330,1518.760,0.0000,0,0,0,100,0),
(82690010,12,4884.270,-2759.500,1518.760,0.0000,0,0,0,100,0),
(82690010,13,4925.430,-2703.040,1496.840,0.0000,0,0,0,100,0),
(82690010,14,4955.420,-2605.570,1477.000,0.0000,0,0,0,100,0),
(82690010,15,4925.680,-2586.220,1456.640,0.0000,0,0,0,100,0),
(82690010,16,4927.700,-2584.470,1453.070,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269002, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82690020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690020,1,4924.770,-2575.280,1436.990,1.6407,0,0,0,100,0),
(82690020,2,4924.840,-2576.280,1436.990,0.0000,0,0,0,100,0),
(82690020,3,4924.430,-2576.090,1434.050,0.0000,0,0,0,100,0),
(82690020,4,4916.880,-2582.480,1436.210,0.0000,0,0,0,100,0),
(82690020,5,4913.360,-2587.450,1439.320,0.0000,0,0,0,100,0),
(82690020,6,4913.330,-2612.340,1451.320,0.0000,0,0,0,100,0),
(82690020,7,4896.080,-2657.200,1469.680,0.0000,0,0,0,100,0),
(82690020,8,4840.920,-2700.280,1500.880,0.0000,0,0,0,100,0),
(82690020,9,4866.120,-2777.210,1522.480,0.0000,0,0,0,100,0),
(82690020,10,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82690020,11,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82690020,12,4865.640,-2787.510,1520.540,0.0000,0,0,0,100,0),
(82690020,13,4866.120,-2777.210,1522.480,0.0000,0,0,0,100,0),
(82690020,14,4840.920,-2700.280,1500.880,0.0000,0,0,0,100,0),
(82690020,15,4896.080,-2657.200,1469.680,0.0000,0,0,0,100,0),
(82690020,16,4913.330,-2612.340,1451.320,0.0000,0,0,0,100,0),
(82690020,17,4913.360,-2587.450,1439.320,0.0000,0,0,0,100,0),
(82690020,18,4916.880,-2582.480,1436.210,0.0000,0,0,0,100,0),
(82690020,19,4924.430,-2576.090,1434.050,0.0000,0,0,0,100,0),
(82690020,20,4924.840,-2576.280,1436.990,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269003, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82690030;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690030,1,4929.120,-2452.140,1452.580,2.6012,0,0,0,100,0),
(82690030,2,4929.970,-2452.650,1452.580,0.0000,0,0,0,100,0),
(82690030,3,4930.800,-2453.540,1453.980,0.0000,0,0,0,100,0),
(82690030,4,4933.270,-2456.730,1449.320,0.0000,0,0,0,100,0),
(82690030,5,4938.470,-2464.200,1451.680,0.0000,0,0,0,100,0),
(82690030,6,4936.500,-2474.500,1459.310,0.0000,0,0,0,100,0),
(82690030,7,4928.070,-2496.740,1464.040,0.0000,0,0,0,100,0),
(82690030,8,4937.260,-2513.010,1478.230,0.0000,0,0,0,100,0),
(82690030,9,4951.040,-2613.110,1513.560,0.0000,0,0,0,100,0),
(82690030,10,4926.790,-2689.670,1516.770,0.0000,0,0,0,100,0),
(82690030,11,4902.550,-2766.220,1519.980,0.0000,0,0,0,100,0),
(82690030,12,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690030,13,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690030,14,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690030,15,4902.550,-2766.220,1519.980,0.0000,0,0,0,100,0),
(82690030,16,4926.790,-2689.670,1516.770,0.0000,0,0,0,100,0),
(82690030,17,4951.040,-2613.110,1513.560,0.0000,0,0,0,100,0),
(82690030,18,4937.260,-2513.010,1478.230,0.0000,0,0,0,100,0),
(82690030,19,4928.070,-2496.740,1464.040,0.0000,0,0,0,100,0),
(82690030,20,4936.500,-2474.500,1459.310,0.0000,0,0,0,100,0),
(82690030,21,4938.470,-2464.200,1451.680,0.0000,0,0,0,100,0),
(82690030,22,4933.270,-2456.730,1449.320,0.0000,0,0,0,100,0),
(82690030,23,4930.800,-2453.540,1453.980,0.0000,0,0,0,100,0),
(82690030,24,4929.970,-2452.650,1452.580,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269004, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82690040;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690040,1,5001.630,-2599.670,1458.690,2.6012,0,0,0,100,0),
(82690040,2,5002.480,-2600.180,1458.690,0.0000,0,0,0,100,0),
(82690040,3,5001.530,-2602.960,1445.460,0.0000,0,0,0,100,0),
(82690040,4,5014.570,-2595.830,1452.020,0.0000,0,0,0,100,0),
(82690040,5,5023.060,-2592.620,1463.210,0.0000,0,0,0,100,0),
(82690040,6,5026.450,-2622.150,1466.100,0.0000,0,0,0,100,0),
(82690040,7,4984.450,-2684.380,1499.600,0.0000,0,0,0,100,0),
(82690040,8,4928.540,-2782.910,1512.820,0.0000,0,0,0,100,0),
(82690040,9,4922.880,-2789.780,1504.570,0.0000,0,0,0,100,0),
(82690040,10,4922.880,-2789.780,1504.570,0.0000,0,0,0,100,0),
(82690040,11,4922.880,-2789.780,1504.570,0.0000,0,0,0,100,0),
(82690040,12,4928.540,-2782.910,1512.820,0.0000,0,0,0,100,0),
(82690040,13,4984.450,-2684.380,1499.600,0.0000,0,0,0,100,0),
(82690040,14,5026.450,-2622.150,1466.100,0.0000,0,0,0,100,0),
(82690040,15,5023.060,-2592.620,1463.210,0.0000,0,0,0,100,0),
(82690040,16,5014.570,-2595.830,1452.020,0.0000,0,0,0,100,0),
(82690040,17,5001.530,-2602.960,1445.460,0.0000,0,0,0,100,0),
(82690040,18,5002.480,-2600.180,1458.690,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269012, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82690120;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690120,1,4929.120,-2452.140,1452.580,2.6012,0,0,0,100,0),
(82690120,2,4929.970,-2452.650,1452.580,0.0000,0,0,0,100,0),
(82690120,3,4930.800,-2453.540,1453.980,0.0000,0,0,0,100,0),
(82690120,4,4933.270,-2456.730,1449.320,0.0000,0,0,0,100,0),
(82690120,5,4938.470,-2464.200,1451.680,0.0000,0,0,0,100,0),
(82690120,6,4936.500,-2474.500,1459.310,0.0000,0,0,0,100,0),
(82690120,7,4928.070,-2496.740,1464.040,0.0000,0,0,0,100,0),
(82690120,8,4937.260,-2513.010,1478.230,0.0000,0,0,0,100,0),
(82690120,9,4951.040,-2613.110,1513.560,0.0000,0,0,0,100,0),
(82690120,10,4926.790,-2689.670,1516.770,0.0000,0,0,0,100,0),
(82690120,11,4902.550,-2766.220,1519.980,0.0000,0,0,0,100,0),
(82690120,12,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690120,13,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690120,14,4890.440,-2782.840,1514.090,0.0000,0,0,0,100,0),
(82690120,15,4902.550,-2766.220,1519.980,0.0000,0,0,0,100,0),
(82690120,16,4926.790,-2689.670,1516.770,0.0000,0,0,0,100,0),
(82690120,17,4951.040,-2613.110,1513.560,0.0000,0,0,0,100,0),
(82690120,18,4937.260,-2513.010,1478.230,0.0000,0,0,0,100,0),
(82690120,19,4928.070,-2496.740,1464.040,0.0000,0,0,0,100,0),
(82690120,20,4936.500,-2474.500,1459.310,0.0000,0,0,0,100,0),
(82690120,21,4938.470,-2464.200,1451.680,0.0000,0,0,0,100,0),
(82690120,22,4933.270,-2456.730,1449.320,0.0000,0,0,0,100,0),
(82690120,23,4930.800,-2453.540,1453.980,0.0000,0,0,0,100,0),
(82690120,24,4929.970,-2452.650,1452.580,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269013, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82690130;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690130,1,4965.190,-2469.670,1454.810,2.5926,0,0,0,100,0),
(82690130,2,4966.040,-2470.190,1454.810,0.0000,0,0,0,100,0),
(82690130,3,4970.780,-2469.790,1453.550,0.0000,0,0,0,100,0),
(82690130,4,4974.590,-2475.350,1453.550,0.0000,0,0,0,100,0),
(82690130,5,4970.260,-2491.740,1461.440,0.0000,0,0,0,100,0),
(82690130,6,4956.350,-2531.200,1476.140,0.0000,0,0,0,100,0),
(82690130,7,4968.930,-2653.460,1504.280,0.0000,0,0,0,100,0),
(82690130,8,4929.730,-2710.110,1504.280,0.0000,0,0,0,100,0),
(82690130,9,4914.770,-2771.840,1518.640,0.0000,0,0,0,100,0),
(82690130,10,4905.810,-2783.920,1509.470,0.0000,0,0,0,100,0),
(82690130,11,4905.810,-2783.920,1509.470,0.0000,0,0,0,100,0),
(82690130,12,4905.810,-2783.920,1509.470,0.0000,0,0,0,100,0),
(82690130,13,4914.770,-2771.840,1518.640,0.0000,0,0,0,100,0),
(82690130,14,4929.730,-2710.110,1504.280,0.0000,0,0,0,100,0),
(82690130,15,4968.930,-2653.460,1504.280,0.0000,0,0,0,100,0),
(82690130,16,4956.350,-2531.200,1476.140,0.0000,0,0,0,100,0),
(82690130,17,4970.260,-2491.740,1461.440,0.0000,0,0,0,100,0),
(82690130,18,4974.590,-2475.350,1453.550,0.0000,0,0,0,100,0),
(82690130,19,4970.780,-2469.790,1453.550,0.0000,0,0,0,100,0),
(82690130,20,4966.040,-2470.190,1454.810,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Screecher (41027) guid 8269014, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82690140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690140,1,5001.630,-2599.670,1458.690,2.6012,0,0,0,100,0),
(82690140,2,5002.480,-2600.180,1458.690,0.0000,0,0,0,100,0),
(82690140,3,5001.530,-2602.960,1445.460,0.0000,0,0,0,100,0),
(82690140,4,5014.570,-2595.830,1452.020,0.0000,0,0,0,100,0),
(82690140,5,5023.060,-2592.620,1463.210,0.0000,0,0,0,100,0),
(82690140,6,5026.450,-2622.150,1466.100,0.0000,0,0,0,100,0),
(82690140,7,4984.450,-2684.380,1499.600,0.0000,0,0,0,100,0),
(82690140,8,4928.540,-2782.910,1512.820,0.0000,0,0,0,100,0),
(82690140,9,4922.880,-2789.780,1504.570,0.0000,0,0,0,100,0),
(82690140,10,4922.880,-2789.780,1504.570,0.0000,0,0,0,100,0),
(82690140,11,4922.880,-2789.780,1504.570,0.0000,0,0,0,100,0),
(82690140,12,4928.540,-2782.910,1512.820,0.0000,0,0,0,100,0),
(82690140,13,4984.450,-2684.380,1499.600,0.0000,0,0,0,100,0),
(82690140,14,5026.450,-2622.150,1466.100,0.0000,0,0,0,100,0),
(82690140,15,5023.060,-2592.620,1463.210,0.0000,0,0,0,100,0),
(82690140,16,5014.570,-2595.830,1452.020,0.0000,0,0,0,100,0),
(82690140,17,5001.530,-2602.960,1445.460,0.0000,0,0,0,100,0),
(82690140,18,5002.480,-2600.180,1458.690,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269080, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82690800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690800,1,4930.850,-2451.160,1476.920,0.7854,0,0,0,100,0),
(82690800,2,4930.140,-2451.870,1476.920,0.0000,0,0,0,100,0),
(82690800,3,4933.280,-2454.270,1478.890,0.0000,0,0,0,100,0),
(82690800,4,4923.580,-2506.550,1484.995,0.0000,0,0,0,100,0),
(82690800,5,4913.880,-2558.830,1491.100,0.0000,0,0,0,100,0),
(82690800,6,4904.185,-2611.110,1497.205,0.0000,0,0,0,100,0),
(82690800,7,4894.490,-2663.390,1503.310,0.0000,0,0,0,100,0),
(82690800,8,4891.680,-2712.780,1536.810,0.0000,0,0,0,100,0),
(82690800,9,4879.570,-2780.800,1512.860,0.0000,0,0,0,100,0),
(82690800,10,4879.570,-2780.800,1512.860,0.0000,0,0,0,100,0),
(82690800,11,4892.390,-2698.390,1503.875,0.0000,0,0,0,100,0),
(82690800,12,4905.210,-2615.980,1494.890,0.0000,0,0,0,100,0),
(82690800,13,4918.030,-2533.570,1485.905,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269082, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82690820;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82690820,1,4999.410,-2611.320,1479.810,0.7925,0,0,0,100,0),
(82690820,2,4998.710,-2612.030,1479.810,0.0000,0,0,0,100,0),
(82690820,3,4997.270,-2617.680,1480.590,0.0000,0,0,0,100,0),
(82690820,4,4947.170,-2694.470,1480.590,0.0000,0,0,0,100,0),
(82690820,5,4918.550,-2737.340,1496.510,0.0000,0,0,0,100,0),
(82690820,6,4910.110,-2785.230,1506.100,0.0000,0,0,0,100,0),
(82690820,7,4910.110,-2785.230,1506.100,0.0000,0,0,0,100,0),
(82690820,8,4954.760,-2698.275,1492.955,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269101, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691010;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691010,1,5038.530,-2634.900,1441.820,2.0613,0,0,0,100,0),
(82691010,2,5039.000,-2635.780,1441.820,0.0000,0,0,0,100,0),
(82691010,3,5037.510,-2635.410,1435.240,0.0000,0,0,0,100,0),
(82691010,4,5041.710,-2636.670,1435.240,0.0000,0,0,0,100,0),
(82691010,5,5045.980,-2647.340,1446.840,0.0000,0,0,0,100,0),
(82691010,6,5035.070,-2661.680,1456.700,0.0000,0,0,0,100,0),
(82691010,7,5022.790,-2721.230,1477.790,0.0000,0,0,0,100,0),
(82691010,8,4971.490,-2751.050,1486.120,0.0000,0,0,0,100,0),
(82691010,9,4919.440,-2790.930,1500.930,0.0000,0,0,0,100,0),
(82691010,10,4919.440,-2790.930,1500.930,0.0000,0,0,0,100,0),
(82691010,11,4959.137,-2738.920,1481.227,0.0000,0,0,0,100,0),
(82691010,12,4998.833,-2686.910,1461.523,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269104, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691040;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691040,1,5038.530,-2634.900,1441.820,2.0613,0,0,0,100,0),
(82691040,2,5039.000,-2635.780,1441.820,0.0000,0,0,0,100,0),
(82691040,3,5037.510,-2635.410,1435.240,0.0000,0,0,0,100,0),
(82691040,4,5041.710,-2636.670,1435.240,0.0000,0,0,0,100,0),
(82691040,5,5045.980,-2647.340,1446.840,0.0000,0,0,0,100,0),
(82691040,6,5035.070,-2661.680,1456.700,0.0000,0,0,0,100,0),
(82691040,7,5022.790,-2721.230,1477.790,0.0000,0,0,0,100,0),
(82691040,8,4971.490,-2751.050,1486.120,0.0000,0,0,0,100,0),
(82691040,9,4919.440,-2790.930,1500.930,0.0000,0,0,0,100,0),
(82691040,10,4919.440,-2790.930,1500.930,0.0000,0,0,0,100,0),
(82691040,11,4959.137,-2738.920,1481.227,0.0000,0,0,0,100,0),
(82691040,12,4998.833,-2686.910,1461.523,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269106, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691060;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691060,1,5021.810,-2475.650,1457.400,0.7854,0,0,0,100,0),
(82691060,2,5021.100,-2476.360,1457.400,0.0000,0,0,0,100,0),
(82691060,3,5022.670,-2476.520,1456.170,0.0000,0,0,0,100,0),
(82691060,4,5021.950,-2485.460,1453.120,0.0000,0,0,0,100,0),
(82691060,5,5013.290,-2504.630,1462.450,0.0000,0,0,0,100,0),
(82691060,6,4979.060,-2567.670,1477.090,0.0000,0,0,0,100,0),
(82691060,7,4951.930,-2641.230,1487.910,0.0000,0,0,0,100,0),
(82691060,8,4924.800,-2714.790,1498.730,0.0000,0,0,0,100,0),
(82691060,9,4912.320,-2732.830,1511.290,0.0000,0,0,0,100,0),
(82691060,10,4893.060,-2782.070,1509.400,0.0000,0,0,0,100,0),
(82691060,11,4893.060,-2782.070,1509.400,0.0000,0,0,0,100,0),
(82691060,12,4925.248,-2705.465,1496.400,0.0000,0,0,0,100,0),
(82691060,13,4957.435,-2628.860,1483.400,0.0000,0,0,0,100,0),
(82691060,14,4989.623,-2552.255,1470.400,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269107, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691070;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691070,1,4999.410,-2611.320,1479.810,0.7925,0,0,0,100,0),
(82691070,2,4998.710,-2612.030,1479.810,0.0000,0,0,0,100,0),
(82691070,3,4997.270,-2617.680,1480.590,0.0000,0,0,0,100,0),
(82691070,4,4947.170,-2694.470,1480.590,0.0000,0,0,0,100,0),
(82691070,5,4918.550,-2737.340,1496.510,0.0000,0,0,0,100,0),
(82691070,6,4910.110,-2785.230,1506.100,0.0000,0,0,0,100,0),
(82691070,7,4910.110,-2785.230,1506.100,0.0000,0,0,0,100,0),
(82691070,8,4954.760,-2698.275,1492.955,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269108, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82691080;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691080,1,4925.860,-2574.100,1454.050,5.8953,0,0,0,100,0),
(82691080,2,4924.930,-2573.720,1454.050,0.0000,0,0,0,100,0),
(82691080,3,4920.960,-2571.910,1455.090,0.0000,0,0,0,100,0),
(82691080,4,4892.740,-2649.430,1455.090,0.0000,0,0,0,100,0),
(82691080,5,4855.990,-2697.530,1473.400,0.0000,0,0,0,100,0),
(82691080,6,4869.340,-2778.450,1516.670,0.0000,0,0,0,100,0),
(82691080,7,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691080,8,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691080,9,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691080,10,4869.340,-2778.450,1516.670,0.0000,0,0,0,100,0),
(82691080,11,4855.990,-2697.530,1473.400,0.0000,0,0,0,100,0),
(82691080,12,4892.740,-2649.430,1455.090,0.0000,0,0,0,100,0),
(82691080,13,4920.960,-2571.910,1455.090,0.0000,0,0,0,100,0),
(82691080,14,4924.930,-2573.720,1454.050,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269109, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691090;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691090,1,5038.530,-2634.900,1441.820,2.0613,0,0,0,100,0),
(82691090,2,5039.000,-2635.780,1441.820,0.0000,0,0,0,100,0),
(82691090,3,5037.510,-2635.410,1435.240,0.0000,0,0,0,100,0),
(82691090,4,5041.710,-2636.670,1435.240,0.0000,0,0,0,100,0),
(82691090,5,5045.980,-2647.340,1446.840,0.0000,0,0,0,100,0),
(82691090,6,5035.070,-2661.680,1456.700,0.0000,0,0,0,100,0),
(82691090,7,5022.790,-2721.230,1477.790,0.0000,0,0,0,100,0),
(82691090,8,4971.490,-2751.050,1486.120,0.0000,0,0,0,100,0),
(82691090,9,4919.440,-2790.930,1500.930,0.0000,0,0,0,100,0),
(82691090,10,4919.440,-2790.930,1500.930,0.0000,0,0,0,100,0),
(82691090,11,4959.137,-2738.920,1481.227,0.0000,0,0,0,100,0),
(82691090,12,4998.833,-2686.910,1461.523,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269110, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691100,1,4999.410,-2611.320,1479.810,0.7925,0,0,0,100,0),
(82691100,2,4998.710,-2612.030,1479.810,0.0000,0,0,0,100,0),
(82691100,3,4997.270,-2617.680,1480.590,0.0000,0,0,0,100,0),
(82691100,4,4947.170,-2694.470,1480.590,0.0000,0,0,0,100,0),
(82691100,5,4918.550,-2737.340,1496.510,0.0000,0,0,0,100,0),
(82691100,6,4910.110,-2785.230,1506.100,0.0000,0,0,0,100,0),
(82691100,7,4910.110,-2785.230,1506.100,0.0000,0,0,0,100,0),
(82691100,8,4954.760,-2698.275,1492.955,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269111, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691110;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691110,1,4930.850,-2451.160,1476.920,0.7854,0,0,0,100,0),
(82691110,2,4930.140,-2451.870,1476.920,0.0000,0,0,0,100,0),
(82691110,3,4933.280,-2454.270,1478.890,0.0000,0,0,0,100,0),
(82691110,4,4923.580,-2506.550,1484.995,0.0000,0,0,0,100,0),
(82691110,5,4913.880,-2558.830,1491.100,0.0000,0,0,0,100,0),
(82691110,6,4904.185,-2611.110,1497.205,0.0000,0,0,0,100,0),
(82691110,7,4894.490,-2663.390,1503.310,0.0000,0,0,0,100,0),
(82691110,8,4891.680,-2712.780,1536.810,0.0000,0,0,0,100,0),
(82691110,9,4879.570,-2780.800,1512.860,0.0000,0,0,0,100,0),
(82691110,10,4879.570,-2780.800,1512.860,0.0000,0,0,0,100,0),
(82691110,11,4892.390,-2698.390,1503.875,0.0000,0,0,0,100,0),
(82691110,12,4905.210,-2615.980,1494.890,0.0000,0,0,0,100,0),
(82691110,13,4918.030,-2533.570,1485.905,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269112, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691120;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691120,1,5021.810,-2475.650,1457.400,0.7854,0,0,0,100,0),
(82691120,2,5021.100,-2476.360,1457.400,0.0000,0,0,0,100,0),
(82691120,3,5022.670,-2476.520,1456.170,0.0000,0,0,0,100,0),
(82691120,4,5021.950,-2485.460,1453.120,0.0000,0,0,0,100,0),
(82691120,5,5013.290,-2504.630,1462.450,0.0000,0,0,0,100,0),
(82691120,6,4979.060,-2567.670,1477.090,0.0000,0,0,0,100,0),
(82691120,7,4951.930,-2641.230,1487.910,0.0000,0,0,0,100,0),
(82691120,8,4924.800,-2714.790,1498.730,0.0000,0,0,0,100,0),
(82691120,9,4912.320,-2732.830,1511.290,0.0000,0,0,0,100,0),
(82691120,10,4893.060,-2782.070,1509.400,0.0000,0,0,0,100,0),
(82691120,11,4893.060,-2782.070,1509.400,0.0000,0,0,0,100,0),
(82691120,12,4925.248,-2705.465,1496.400,0.0000,0,0,0,100,0),
(82691120,13,4957.435,-2628.860,1483.400,0.0000,0,0,0,100,0),
(82691120,14,4989.623,-2552.255,1470.400,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269113, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82691130;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691130,1,4925.860,-2574.100,1454.050,5.8953,0,0,0,100,0),
(82691130,2,4924.930,-2573.720,1454.050,0.0000,0,0,0,100,0),
(82691130,3,4920.960,-2571.910,1455.090,0.0000,0,0,0,100,0),
(82691130,4,4892.740,-2649.430,1455.090,0.0000,0,0,0,100,0),
(82691130,5,4855.990,-2697.530,1473.400,0.0000,0,0,0,100,0),
(82691130,6,4869.340,-2778.450,1516.670,0.0000,0,0,0,100,0),
(82691130,7,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691130,8,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691130,9,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691130,10,4869.340,-2778.450,1516.670,0.0000,0,0,0,100,0),
(82691130,11,4855.990,-2697.530,1473.400,0.0000,0,0,0,100,0),
(82691130,12,4892.740,-2649.430,1455.090,0.0000,0,0,0,100,0),
(82691130,13,4920.960,-2571.910,1455.090,0.0000,0,0,0,100,0),
(82691130,14,4924.930,-2573.720,1454.050,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269115, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691150,1,4999.410,-2611.320,1479.810,0.7925,0,0,0,100,0),
(82691150,2,4998.710,-2612.030,1479.810,0.0000,0,0,0,100,0),
(82691150,3,4997.270,-2617.680,1480.590,0.0000,0,0,0,100,0),
(82691150,4,4947.170,-2694.470,1480.590,0.0000,0,0,0,100,0),
(82691150,5,4918.550,-2737.340,1496.510,0.0000,0,0,0,100,0),
(82691150,6,4910.110,-2785.230,1506.100,0.0000,0,0,0,100,0),
(82691150,7,4910.110,-2785.230,1506.100,0.0000,0,0,0,100,0),
(82691150,8,4954.760,-2698.275,1492.955,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269116, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82691160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691160,1,4925.860,-2574.100,1454.050,5.8953,0,0,0,100,0),
(82691160,2,4924.930,-2573.720,1454.050,0.0000,0,0,0,100,0),
(82691160,3,4920.960,-2571.910,1455.090,0.0000,0,0,0,100,0),
(82691160,4,4892.740,-2649.430,1455.090,0.0000,0,0,0,100,0),
(82691160,5,4855.990,-2697.530,1473.400,0.0000,0,0,0,100,0),
(82691160,6,4869.340,-2778.450,1516.670,0.0000,0,0,0,100,0),
(82691160,7,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691160,8,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691160,9,4864.540,-2788.780,1515.310,0.0000,0,0,0,100,0),
(82691160,10,4869.340,-2778.450,1516.670,0.0000,0,0,0,100,0),
(82691160,11,4855.990,-2697.530,1473.400,0.0000,0,0,0,100,0),
(82691160,12,4892.740,-2649.430,1455.090,0.0000,0,0,0,100,0),
(82691160,13,4920.960,-2571.910,1455.090,0.0000,0,0,0,100,0),
(82691160,14,4924.930,-2573.720,1454.050,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269117, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691170;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691170,1,4930.850,-2451.160,1476.920,0.7854,0,0,0,100,0),
(82691170,2,4930.140,-2451.870,1476.920,0.0000,0,0,0,100,0),
(82691170,3,4933.280,-2454.270,1478.890,0.0000,0,0,0,100,0),
(82691170,4,4923.580,-2506.550,1484.995,0.0000,0,0,0,100,0),
(82691170,5,4913.880,-2558.830,1491.100,0.0000,0,0,0,100,0),
(82691170,6,4904.185,-2611.110,1497.205,0.0000,0,0,0,100,0),
(82691170,7,4894.490,-2663.390,1503.310,0.0000,0,0,0,100,0),
(82691170,8,4891.680,-2712.780,1536.810,0.0000,0,0,0,100,0),
(82691170,9,4879.570,-2780.800,1512.860,0.0000,0,0,0,100,0),
(82691170,10,4879.570,-2780.800,1512.860,0.0000,0,0,0,100,0),
(82691170,11,4892.390,-2698.390,1503.875,0.0000,0,0,0,100,0),
(82691170,12,4905.210,-2615.980,1494.890,0.0000,0,0,0,100,0),
(82691170,13,4918.030,-2533.570,1485.905,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Wormwing Swifttalon (41028) guid 8269118, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82691180;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82691180,1,5021.810,-2475.650,1457.400,0.7854,0,0,0,100,0),
(82691180,2,5021.100,-2476.360,1457.400,0.0000,0,0,0,100,0),
(82691180,3,5022.670,-2476.520,1456.170,0.0000,0,0,0,100,0),
(82691180,4,5021.950,-2485.460,1453.120,0.0000,0,0,0,100,0),
(82691180,5,5013.290,-2504.630,1462.450,0.0000,0,0,0,100,0),
(82691180,6,4979.060,-2567.670,1477.090,0.0000,0,0,0,100,0),
(82691180,7,4951.930,-2641.230,1487.910,0.0000,0,0,0,100,0),
(82691180,8,4924.800,-2714.790,1498.730,0.0000,0,0,0,100,0),
(82691180,9,4912.320,-2732.830,1511.290,0.0000,0,0,0,100,0),
(82691180,10,4893.060,-2782.070,1509.400,0.0000,0,0,0,100,0),
(82691180,11,4893.060,-2782.070,1509.400,0.0000,0,0,0,100,0),
(82691180,12,4925.248,-2705.465,1496.400,0.0000,0,0,0,100,0),
(82691180,13,4957.435,-2628.860,1483.400,0.0000,0,0,0,100,0),
(82691180,14,4989.623,-2552.255,1470.400,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271143, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82711430;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82711430,1,4636.560,-2499.800,874.392,5.1003,0,0,0,100,0),
(82711430,2,4636.180,-2498.870,874.392,0.0000,0,0,0,100,0),
(82711430,3,4636.180,-2498.870,777.705,0.0000,0,0,0,100,0),
(82711430,4,4636.180,-2498.870,681.018,0.0000,0,0,0,100,0),
(82711430,5,4636.180,-2498.870,681.018,0.0000,0,0,0,100,0),
(82711430,6,4636.370,-2499.335,777.705,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271183, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82711830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82711830,1,4737.070,-2503.340,875.774,5.1805,0,0,0,100,0),
(82711830,2,4736.620,-2502.450,875.774,0.0000,0,0,0,100,0),
(82711830,3,4736.620,-2502.450,778.417,0.0000,0,0,0,100,0),
(82711830,4,4736.620,-2502.450,681.059,0.0000,0,0,0,100,0),
(82711830,5,4736.620,-2502.450,681.059,0.0000,0,0,0,100,0),
(82711830,6,4736.845,-2502.895,778.417,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271185, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82711850;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82711850,1,4772.530,-2490.560,859.865,2.7092,0,0,0,100,0),
(82711850,2,4773.440,-2490.980,859.865,0.0000,0,0,0,100,0),
(82711850,3,4773.200,-2491.100,772.865,0.0000,0,0,0,100,0),
(82711850,4,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82711850,5,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82711850,6,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82711850,7,4773.200,-2491.100,772.865,0.0000,0,0,0,100,0),
(82711850,8,4773.440,-2490.980,859.865,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271189, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82711890;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82711890,1,4573.930,-2425.350,847.961,5.7926,0,0,0,100,0),
(82711890,2,4573.050,-2424.880,847.961,0.0000,0,0,0,100,0),
(82711890,3,4573.050,-2424.880,767.527,0.0000,0,0,0,100,0),
(82711890,4,4573.050,-2424.880,687.093,0.0000,0,0,0,100,0),
(82711890,5,4573.050,-2424.880,687.093,0.0000,0,0,0,100,0),
(82711890,6,4573.490,-2425.115,767.527,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271210, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82712100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82712100,1,4643.520,-2362.950,880.213,3.2115,0,0,0,100,0),
(82712100,2,4644.520,-2362.880,880.213,0.0000,0,0,0,100,0),
(82712100,3,4644.520,-2362.880,801.309,0.0000,0,0,0,100,0),
(82712100,4,4644.520,-2362.880,722.405,0.0000,0,0,0,100,0),
(82712100,5,4644.520,-2362.880,722.405,0.0000,0,0,0,100,0),
(82712100,6,4644.520,-2362.880,722.405,0.0000,0,0,0,100,0),
(82712100,7,4644.520,-2362.880,801.309,0.0000,0,0,0,100,0),
(82712100,8,4644.520,-2362.880,880.213,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271213, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82712130;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82712130,1,4573.930,-2425.350,847.961,5.7926,0,0,0,100,0),
(82712130,2,4573.050,-2424.880,847.961,0.0000,0,0,0,100,0),
(82712130,3,4573.050,-2424.880,767.527,0.0000,0,0,0,100,0),
(82712130,4,4573.050,-2424.880,687.093,0.0000,0,0,0,100,0),
(82712130,5,4573.050,-2424.880,687.093,0.0000,0,0,0,100,0),
(82712130,6,4573.490,-2425.115,767.527,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271214, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82712140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82712140,1,4636.560,-2499.800,874.392,5.1003,0,0,0,100,0),
(82712140,2,4636.180,-2498.870,874.392,0.0000,0,0,0,100,0),
(82712140,3,4636.180,-2498.870,777.705,0.0000,0,0,0,100,0),
(82712140,4,4636.180,-2498.870,681.018,0.0000,0,0,0,100,0),
(82712140,5,4636.180,-2498.870,681.018,0.0000,0,0,0,100,0),
(82712140,6,4636.370,-2499.335,777.705,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271219, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82712190;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82712190,1,4772.530,-2490.560,859.865,2.7092,0,0,0,100,0),
(82712190,2,4773.440,-2490.980,859.865,0.0000,0,0,0,100,0),
(82712190,3,4773.200,-2491.100,772.865,0.0000,0,0,0,100,0),
(82712190,4,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82712190,5,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82712190,6,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82712190,7,4773.200,-2491.100,772.865,0.0000,0,0,0,100,0),
(82712190,8,4773.440,-2490.980,859.865,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271220, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82712200;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82712200,1,4737.070,-2503.340,875.774,5.1805,0,0,0,100,0),
(82712200,2,4736.620,-2502.450,875.774,0.0000,0,0,0,100,0),
(82712200,3,4736.620,-2502.450,778.417,0.0000,0,0,0,100,0),
(82712200,4,4736.620,-2502.450,681.059,0.0000,0,0,0,100,0),
(82712200,5,4736.620,-2502.450,681.059,0.0000,0,0,0,100,0),
(82712200,6,4736.845,-2502.895,778.417,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271223, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82712230;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82712230,1,4750.570,-2539.630,845.150,4.2443,0,0,0,100,0),
(82712230,2,4751.020,-2538.740,845.150,0.0000,0,0,0,100,0),
(82712230,3,4751.020,-2538.740,763.208,0.0000,0,0,0,100,0),
(82712230,4,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82712230,5,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82712230,6,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82712230,7,4751.020,-2538.740,763.208,0.0000,0,0,0,100,0),
(82712230,8,4751.020,-2538.740,845.150,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271250, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82712500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82712500,1,4643.520,-2362.950,880.213,3.2115,0,0,0,100,0),
(82712500,2,4644.520,-2362.880,880.213,0.0000,0,0,0,100,0),
(82712500,3,4644.520,-2362.880,801.309,0.0000,0,0,0,100,0),
(82712500,4,4644.520,-2362.880,722.405,0.0000,0,0,0,100,0),
(82712500,5,4644.520,-2362.880,722.405,0.0000,0,0,0,100,0),
(82712500,6,4644.520,-2362.880,722.405,0.0000,0,0,0,100,0),
(82712500,7,4644.520,-2362.880,801.309,0.0000,0,0,0,100,0),
(82712500,8,4644.520,-2362.880,880.213,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271309, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82713090;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713090,1,4645.290,-2522.230,871.035,4.8330,0,0,0,100,0),
(82713090,2,4645.170,-2521.240,871.035,0.0000,0,0,0,100,0),
(82713090,3,4645.170,-2521.240,776.464,0.0000,0,0,0,100,0),
(82713090,4,4645.170,-2521.240,681.893,0.0000,0,0,0,100,0),
(82713090,5,4645.170,-2521.240,681.893,0.0000,0,0,0,100,0),
(82713090,6,4645.230,-2521.735,776.464,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271311, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82713110;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713110,1,4675.750,-2517.960,857.407,3.7213,0,0,0,100,0),
(82713110,2,4676.590,-2517.410,857.407,0.0000,0,0,0,100,0),
(82713110,3,4676.590,-2517.410,770.839,0.0000,0,0,0,100,0),
(82713110,4,4676.590,-2517.410,684.271,0.0000,0,0,0,100,0),
(82713110,5,4676.590,-2517.410,684.271,0.0000,0,0,0,100,0),
(82713110,6,4676.170,-2517.685,770.839,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271315, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82713150;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713150,1,4772.530,-2490.560,859.865,2.7092,0,0,0,100,0),
(82713150,2,4773.440,-2490.980,859.865,0.0000,0,0,0,100,0),
(82713150,3,4773.200,-2491.100,772.865,0.0000,0,0,0,100,0),
(82713150,4,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82713150,5,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82713150,6,4772.960,-2491.230,685.864,0.0000,0,0,0,100,0),
(82713150,7,4773.200,-2491.100,772.865,0.0000,0,0,0,100,0),
(82713150,8,4773.440,-2490.980,859.865,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271317, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82713170;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713170,1,4618.370,-2381.890,883.118,4.4505,0,0,0,100,0),
(82713170,2,4618.630,-2380.920,883.118,0.0000,0,0,0,100,0),
(82713170,3,4618.630,-2380.920,806.009,0.0000,0,0,0,100,0),
(82713170,4,4618.630,-2380.920,728.900,0.0000,0,0,0,100,0),
(82713170,5,4618.630,-2380.920,728.900,0.0000,0,0,0,100,0),
(82713170,6,4618.630,-2380.920,728.900,0.0000,0,0,0,100,0),
(82713170,7,4618.630,-2380.920,806.009,0.0000,0,0,0,100,0),
(82713170,8,4618.630,-2380.920,883.118,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271319, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82713190;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713190,1,4716.420,-2391.810,877.335,0.4233,0,0,0,100,0),
(82713190,2,4715.510,-2392.220,877.335,0.0000,0,0,0,100,0),
(82713190,3,4715.510,-2392.220,779.499,0.0000,0,0,0,100,0),
(82713190,4,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713190,5,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713190,6,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713190,7,4715.510,-2392.220,779.499,0.0000,0,0,0,100,0),
(82713190,8,4715.510,-2392.220,877.335,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271322, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82713220;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713220,1,4750.570,-2539.630,845.150,4.2443,0,0,0,100,0),
(82713220,2,4751.020,-2538.740,845.150,0.0000,0,0,0,100,0),
(82713220,3,4751.020,-2538.740,763.208,0.0000,0,0,0,100,0),
(82713220,4,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82713220,5,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82713220,6,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82713220,7,4751.020,-2538.740,763.208,0.0000,0,0,0,100,0),
(82713220,8,4751.020,-2538.740,845.150,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271331, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82713310;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713310,1,4716.420,-2391.810,877.335,0.4233,0,0,0,100,0),
(82713310,2,4715.510,-2392.220,877.335,0.0000,0,0,0,100,0),
(82713310,3,4715.510,-2392.220,779.499,0.0000,0,0,0,100,0),
(82713310,4,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713310,5,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713310,6,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713310,7,4715.510,-2392.220,779.499,0.0000,0,0,0,100,0),
(82713310,8,4715.510,-2392.220,877.335,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271341, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82713410;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713410,1,4737.070,-2503.340,875.774,5.1805,0,0,0,100,0),
(82713410,2,4736.620,-2502.450,875.774,0.0000,0,0,0,100,0),
(82713410,3,4736.620,-2502.450,778.417,0.0000,0,0,0,100,0),
(82713410,4,4736.620,-2502.450,681.059,0.0000,0,0,0,100,0),
(82713410,5,4736.620,-2502.450,681.059,0.0000,0,0,0,100,0),
(82713410,6,4736.845,-2502.895,778.417,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271342, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82713420;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713420,1,4657.540,-2460.350,878.000,3.7851,0,0,0,100,0),
(82713420,2,4658.340,-2459.750,878.000,0.0000,0,0,0,100,0),
(82713420,3,4658.340,-2459.750,781.024,0.0000,0,0,0,100,0),
(82713420,4,4658.340,-2459.750,684.047,0.0000,0,0,0,100,0),
(82713420,5,4658.340,-2459.750,684.047,0.0000,0,0,0,100,0),
(82713420,6,4657.940,-2460.050,781.024,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271345, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82713450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713450,1,4737.070,-2503.340,875.774,5.1805,0,0,0,100,0),
(82713450,2,4736.620,-2502.450,875.774,0.0000,0,0,0,100,0),
(82713450,3,4736.620,-2502.450,778.417,0.0000,0,0,0,100,0),
(82713450,4,4736.620,-2502.450,681.059,0.0000,0,0,0,100,0),
(82713450,5,4736.620,-2502.450,681.059,0.0000,0,0,0,100,0),
(82713450,6,4736.845,-2502.895,778.417,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271346, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82713460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713460,1,4750.570,-2539.630,845.150,4.2443,0,0,0,100,0),
(82713460,2,4751.020,-2538.740,845.150,0.0000,0,0,0,100,0),
(82713460,3,4751.020,-2538.740,763.208,0.0000,0,0,0,100,0),
(82713460,4,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82713460,5,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82713460,6,4751.020,-2538.740,681.267,0.0000,0,0,0,100,0),
(82713460,7,4751.020,-2538.740,763.208,0.0000,0,0,0,100,0),
(82713460,8,4751.020,-2538.740,845.150,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271355, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82713550;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713550,1,4645.290,-2522.230,871.035,4.8330,0,0,0,100,0),
(82713550,2,4645.170,-2521.240,871.035,0.0000,0,0,0,100,0),
(82713550,3,4645.170,-2521.240,776.464,0.0000,0,0,0,100,0),
(82713550,4,4645.170,-2521.240,681.893,0.0000,0,0,0,100,0),
(82713550,5,4645.170,-2521.240,681.893,0.0000,0,0,0,100,0),
(82713550,6,4645.230,-2521.735,776.464,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271357, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82713570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713570,1,4636.560,-2499.800,874.392,5.1003,0,0,0,100,0),
(82713570,2,4636.180,-2498.870,874.392,0.0000,0,0,0,100,0),
(82713570,3,4636.180,-2498.870,777.705,0.0000,0,0,0,100,0),
(82713570,4,4636.180,-2498.870,681.018,0.0000,0,0,0,100,0),
(82713570,5,4636.180,-2498.870,681.018,0.0000,0,0,0,100,0),
(82713570,6,4636.370,-2499.335,777.705,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271358, Mount Hyjal: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=82713580;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713580,1,4657.540,-2460.350,878.000,3.7851,0,0,0,100,0),
(82713580,2,4658.340,-2459.750,878.000,0.0000,0,0,0,100,0),
(82713580,3,4658.340,-2459.750,781.024,0.0000,0,0,0,100,0),
(82713580,4,4658.340,-2459.750,684.047,0.0000,0,0,0,100,0),
(82713580,5,4658.340,-2459.750,684.047,0.0000,0,0,0,100,0),
(82713580,6,4657.940,-2460.050,781.024,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Falling Boulder (40708) guid 8271359, Mount Hyjal: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82713590;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82713590,1,4716.420,-2391.810,877.335,0.4233,0,0,0,100,0),
(82713590,2,4715.510,-2392.220,877.335,0.0000,0,0,0,100,0),
(82713590,3,4715.510,-2392.220,779.499,0.0000,0,0,0,100,0),
(82713590,4,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713590,5,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713590,6,4715.510,-2392.220,681.662,0.0000,0,0,0,100,0),
(82713590,7,4715.510,-2392.220,779.499,0.0000,0,0,0,100,0),
(82713590,8,4715.510,-2392.220,877.335,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Thunderhead Stagwing (6377) guid 9563086, Azshara: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95630860;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95630860,1,3645.850,-4388.700,177.511,2.2293,0,0,0,100,0),
(95630860,2,3693.780,-4450.650,171.264,0.0000,0,0,0,100,0),
(95630860,3,3710.595,-4504.870,171.264,0.0000,0,0,0,100,0),
(95630860,4,3727.410,-4559.090,171.264,0.0000,0,0,0,100,0),
(95630860,5,3726.220,-4596.550,171.264,0.0000,0,0,0,100,0),
(95630860,6,3693.120,-4633.220,162.681,0.0000,0,0,0,100,0),
(95630860,7,3681.340,-4661.800,155.459,0.0000,0,0,0,100,0),
(95630860,8,3663.470,-4705.310,152.682,0.0000,0,0,0,100,0),
(95630860,9,3626.960,-4778.370,152.682,0.0000,0,0,0,100,0),
(95630860,10,3604.960,-4776.820,152.682,0.0000,0,0,0,100,0),
(95630860,11,3570.220,-4738.150,152.682,0.0000,0,0,0,100,0),
(95630860,12,3587.680,-4670.910,152.682,0.0000,0,0,0,100,0),
(95630860,13,3587.980,-4604.980,160.487,0.0000,0,0,0,100,0),
(95630860,14,3587.440,-4583.950,180.281,0.0000,0,0,0,100,0),
(95630860,15,3586.910,-4562.920,174.902,0.0000,0,0,0,100,0),
(95630860,16,3586.370,-4541.890,177.511,0.0000,0,0,0,100,0),
(95630860,17,3589.270,-4502.550,177.511,0.0000,0,0,0,100,0),
(95630860,18,3587.650,-4443.780,178.539,0.0000,0,0,0,100,0),
(95630860,19,3601.000,-4426.790,180.483,0.0000,0,0,0,100,0),
(95630860,20,3645.850,-4388.700,177.511,0.0000,0,0,0,100,0),
(95630860,21,3693.780,-4450.650,171.264,0.0000,0,0,0,100,0),
(95630860,22,3710.595,-4504.870,171.264,0.0000,0,0,0,100,0),
(95630860,23,3727.410,-4559.090,171.264,5.0131,0,0,0,100,0),
(95630860,24,3686.630,-4473.895,174.387,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Thunderhead Stagwing (6377) guid 9563087, Azshara: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95630870;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95630870,1,3645.850,-4388.700,177.511,2.2293,0,0,0,100,0),
(95630870,2,3693.780,-4450.650,171.264,0.0000,0,0,0,100,0),
(95630870,3,3710.595,-4504.870,171.264,0.0000,0,0,0,100,0),
(95630870,4,3727.410,-4559.090,171.264,0.0000,0,0,0,100,0),
(95630870,5,3726.220,-4596.550,171.264,0.0000,0,0,0,100,0),
(95630870,6,3693.120,-4633.220,162.681,0.0000,0,0,0,100,0),
(95630870,7,3681.340,-4661.800,155.459,0.0000,0,0,0,100,0),
(95630870,8,3663.470,-4705.310,152.682,0.0000,0,0,0,100,0),
(95630870,9,3626.960,-4778.370,152.682,0.0000,0,0,0,100,0),
(95630870,10,3604.960,-4776.820,152.682,0.0000,0,0,0,100,0),
(95630870,11,3570.220,-4738.150,152.682,0.0000,0,0,0,100,0),
(95630870,12,3587.680,-4670.910,152.682,0.0000,0,0,0,100,0),
(95630870,13,3587.980,-4604.980,160.487,0.0000,0,0,0,100,0),
(95630870,14,3587.440,-4583.950,180.281,0.0000,0,0,0,100,0),
(95630870,15,3586.910,-4562.920,174.902,0.0000,0,0,0,100,0),
(95630870,16,3586.370,-4541.890,177.511,0.0000,0,0,0,100,0),
(95630870,17,3589.270,-4502.550,177.511,0.0000,0,0,0,100,0),
(95630870,18,3587.650,-4443.780,178.539,0.0000,0,0,0,100,0),
(95630870,19,3601.000,-4426.790,180.483,0.0000,0,0,0,100,0),
(95630870,20,3645.850,-4388.700,177.511,0.0000,0,0,0,100,0),
(95630870,21,3693.780,-4450.650,171.264,0.0000,0,0,0,100,0),
(95630870,22,3710.595,-4504.870,171.264,0.0000,0,0,0,100,0),
(95630870,23,3727.410,-4559.090,171.264,5.0131,0,0,0,100,0),
(95630870,24,3686.630,-4473.895,174.387,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Schnottz Fighter (48214) guid 9563776, Uldum: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95637760;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95637760,1,-8984.880,99.672,145.368,2.3178,0,0,0,100,0),
(95637760,2,-8984.200,98.938,145.368,0.0000,0,0,0,100,0),
(95637760,3,-8973.950,86.057,145.874,0.0000,0,0,0,100,0),
(95637760,4,-8961.130,70.528,145.922,0.0000,0,0,0,100,0),
(95637760,5,-8943.380,48.746,145.657,0.0000,0,0,0,100,0),
(95637760,6,-8921.520,22.189,146.257,0.0000,0,0,0,100,0),
(95637760,7,-8903.670,-0.002,152.290,0.0000,0,0,0,100,0),
(95637760,8,-8875.150,-32.922,176.776,0.0000,0,0,0,100,0),
(95637760,9,-8822.950,-92.846,234.172,0.0000,0,0,0,100,0),
(95637760,10,-8790.650,-139.313,256.743,0.0000,0,0,0,100,0),
(95637760,11,-8758.350,-185.780,279.315,0.0000,0,0,0,100,0),
(95637760,12,-8758.350,-185.780,279.315,0.0000,0,0,0,100,0),
(95637760,13,-8814.983,-114.417,245.828,0.0000,0,0,0,100,0),
(95637760,14,-8871.615,-43.054,212.341,0.0000,0,0,0,100,0),
(95637760,15,-8928.247,28.309,178.855,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Hyjal Darkhawk (42660) guid 8268096, Mount Hyjal: stands now: spawn moved from under the ground to the first point of its old path
UPDATE `creature` SET `position_x`=4989.920,`position_y`=-2825.760,`position_z`=1504.830 WHERE `guid`=8268096;

-- generated (replace if real data turns up): Hyjal Owl (42663) guid 8268907, Mount Hyjal: stands now: spawn moved from under the ground to the first point of its old path
UPDATE `creature` SET `position_x`=4993.330,`position_y`=-2798.670,`position_z`=1465.870 WHERE `guid`=8268907;
