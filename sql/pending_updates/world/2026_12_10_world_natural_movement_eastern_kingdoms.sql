-- Natural movement: eastern kingdoms
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/natfix.py (out-and-back flyers loop, tiny shuffles stand or wander) and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Deadwind Warlock (7372) guid 1222, Blasted Lands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1222;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1222;
DELETE FROM `waypoint_data` WHERE `id`=12220;

-- generated (replace if real data turns up): Wailing Spectre (12377) guid 1297, Deadwind Pass: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1297;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1297;
DELETE FROM `waypoint_data` WHERE `id`=12970;

-- generated (replace if real data turns up): Unliving Resident (12380) guid 1304, Deadwind Pass: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1304;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1304;
DELETE FROM `waypoint_data` WHERE `id`=13040;

-- generated (replace if real data turns up): Unliving Caretaker (12379) guid 1307, Deadwind Pass: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1307;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1307;
DELETE FROM `waypoint_data` WHERE `id`=13070;

-- generated (replace if real data turns up): Unliving Resident (12380) guid 1333, Deadwind Pass: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1333;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1333;
DELETE FROM `waypoint_data` WHERE `id`=13330;

-- generated (replace if real data turns up): Unliving Resident (12380) guid 1335, Deadwind Pass: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1335;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1335;
DELETE FROM `waypoint_data` WHERE `id`=13350;

-- generated (replace if real data turns up): Deadwind Mauler (7371) guid 1365, Blasted Lands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1365;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1365;
DELETE FROM `waypoint_data` WHERE `id`=13650;

-- generated (replace if real data turns up): Fire Beetle (9699) guid 2369, Burning Steppes: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=2369;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=2369;
DELETE FROM `waypoint_data` WHERE `id`=23690;

-- generated (replace if real data turns up): Black Widow Hatchling (930) guid 5682, Duskwood: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5682;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5682;
DELETE FROM `waypoint_data` WHERE `id`=56820;

-- generated (replace if real data turns up): Roach (4076) guid 5689, Duskwood: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5689;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5689;
DELETE FROM `waypoint_data` WHERE `id`=56890;

-- generated (replace if real data turns up): Black Widow Hatchling (930) guid 5728, Duskwood: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5728;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5728;
DELETE FROM `waypoint_data` WHERE `id`=57280;

-- generated (replace if real data turns up): Watcher Fraizer (2470) guid 5736, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=5736;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5736;
DELETE FROM `waypoint_data` WHERE `id`=57360;

-- generated (replace if real data turns up): Watcher Wollpert (8310) guid 5769, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=5769;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5769;
DELETE FROM `waypoint_data` WHERE `id`=57690;

-- generated (replace if real data turns up): Dire Wolf (43704) guid 5798, Duskwood: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5798;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5798;
DELETE FROM `waypoint_data` WHERE `id`=57980;

-- generated (replace if real data turns up): Small Frog (13321) guid 5811, Duskwood: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5811;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5811;
DELETE FROM `waypoint_data` WHERE `id`=58110;

-- generated (replace if real data turns up): Skunk (17467) guid 5897, Duskwood: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5897;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5897;
DELETE FROM `waypoint_data` WHERE `id`=58970;

-- generated (replace if real data turns up): Black Widow Hatchling (930) guid 5907, Duskwood: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=5907;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=5907;
DELETE FROM `waypoint_data` WHERE `id`=59070;

-- generated (replace if real data turns up): Ironjaw Basilisk (1551) guid 15293, Stranglethorn Vale: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=15293;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=15293;
DELETE FROM `waypoint_data` WHERE `id`=152930;

-- generated (replace if real data turns up): Shore Crab (6827) guid 15506, The Cape of Stranglethorn: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=15506;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=15506;
DELETE FROM `waypoint_data` WHERE `id`=155060;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 30418, Stormwind City: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=30418;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=30418;
DELETE FROM `waypoint_data` WHERE `id`=304180;

-- generated (replace if real data turns up): Stormwind Orphan (53626) guid 30431, Stormwind City: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=30431;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=30431;
DELETE FROM `waypoint_data` WHERE `id`=304310;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 30606, Stormwind City: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=30606;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=30606;
DELETE FROM `waypoint_data` WHERE `id`=306060;

-- generated (replace if real data turns up): Rat (4075) guid 30827, Stormwind City: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=30827;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=30827;
DELETE FROM `waypoint_data` WHERE `id`=308270;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 30829, Stormwind City: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=30829;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=30829;
DELETE FROM `waypoint_data` WHERE `id`=308290;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 30868, Stormwind City: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=30868;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=30868;
DELETE FROM `waypoint_data` WHERE `id`=308680;

-- generated (replace if real data turns up): Anastasia (44773) guid 30999, Stormwind City: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=30999;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=30999;
DELETE FROM `waypoint_data` WHERE `id`=309990;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 31051, Stormwind City: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=31051;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31051;
DELETE FROM `waypoint_data` WHERE `id`=310510;

-- generated (replace if real data turns up): Rabbit (721) guid 31139, Stormwind City: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=31139;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31139;
DELETE FROM `waypoint_data` WHERE `id`=311390;

-- generated (replace if real data turns up): Squirrel (1412) guid 31172, Stormwind City: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=31172;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31172;
DELETE FROM `waypoint_data` WHERE `id`=311720;

-- generated (replace if real data turns up): Squirrel (1412) guid 31173, Stormwind City: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=31173;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31173;
DELETE FROM `waypoint_data` WHERE `id`=311730;

-- generated (replace if real data turns up): Stormwind Orphan (14496) guid 31252, Stormwind City: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=31252;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31252;
DELETE FROM `waypoint_data` WHERE `id`=312520;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 31270, Stormwind City: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=31270;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31270;
DELETE FROM `waypoint_data` WHERE `id`=312700;

-- generated (replace if real data turns up): Rabbit (721) guid 31290, Stormwind City: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=31290;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31290;
DELETE FROM `waypoint_data` WHERE `id`=312900;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 31299, Stormwind City: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=31299;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31299;
DELETE FROM `waypoint_data` WHERE `id`=312990;

-- generated (replace if real data turns up): Squirrel (1412) guid 31323, Stormwind City: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=31323;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=31323;
DELETE FROM `waypoint_data` WHERE `id`=313230;

-- generated (replace if real data turns up): Mountain Cottontail (49996) guid 89727, Redridge Mountains: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=89727;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=89727;
DELETE FROM `waypoint_data` WHERE `id`=897270;

-- generated (replace if real data turns up): Blackrock Renegade (437) guid 90097, Redridge Mountains: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=90097;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=90097;
DELETE FROM `waypoint_data` WHERE `id`=900970;

-- generated (replace if real data turns up): Blackrock Hunter (4462) guid 90111, Redridge Mountains: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=90111;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=90111;
DELETE FROM `waypoint_data` WHERE `id`=901110;

-- generated (replace if real data turns up): Blackrock Hunter (4462) guid 90145, Redridge Mountains: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=90145;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=90145;
DELETE FROM `waypoint_data` WHERE `id`=901450;

-- generated (replace if real data turns up): Blackrock Hunter (4462) guid 90148, Redridge Mountains: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=90148;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=90148;
DELETE FROM `waypoint_data` WHERE `id`=901480;

-- generated (replace if real data turns up): Blackrock Hunter (4462) guid 90158, Redridge Mountains: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=90158;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=90158;
DELETE FROM `waypoint_data` WHERE `id`=901580;

-- generated (replace if real data turns up): Shadowhide Darkweaver (429) guid 90372, Redridge Mountains: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=90372;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=90372;
DELETE FROM `waypoint_data` WHERE `id`=903720;

-- generated (replace if real data turns up): Shadowsworn Thug (6005) guid 92346, Blasted Lands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=92346;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=92346;
DELETE FROM `waypoint_data` WHERE `id`=923460;

-- generated (replace if real data turns up): Ashmane Boar (5992) guid 92554, Blasted Lands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=92554;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=92554;
DELETE FROM `waypoint_data` WHERE `id`=925540;

-- generated (replace if real data turns up): Rockpool Tadpole (41385) guid 92738, Blasted Lands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=92738;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=92738;
DELETE FROM `waypoint_data` WHERE `id`=927380;

-- generated (replace if real data turns up): Tainted Nightstalker (42337) guid 93092, Blasted Lands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=93092;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=93092;
DELETE FROM `waypoint_data` WHERE `id`=930920;

-- generated (replace if real data turns up): Long-tailed Mole (48972) guid 144016, Dun Morogh: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=144016;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=144016;
DELETE FROM `waypoint_data` WHERE `id`=1440160;

-- generated (replace if real data turns up): Snow Leopard Cub (42171) guid 144416, Dun Morogh: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=144416;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=144416;
DELETE FROM `waypoint_data` WHERE `id`=1444160;

-- generated (replace if real data turns up): Rockjaw Bonesnapper (1117) guid 144525, Dun Morogh: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=144525;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=144525;
DELETE FROM `waypoint_data` WHERE `id`=1445250;

-- generated (replace if real data turns up): Snow Leopard (42170) guid 144677, Dun Morogh: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=144677;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=144677;
DELETE FROM `waypoint_data` WHERE `id`=1446770;

-- generated (replace if real data turns up): Frostmane Warrior (41258) guid 144775, Dun Morogh: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=144775;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=144775;
DELETE FROM `waypoint_data` WHERE `id`=1447750;

-- generated (replace if real data turns up): Frostmane Warrior (41258) guid 144790, Dun Morogh: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=144790;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=144790;
DELETE FROM `waypoint_data` WHERE `id`=1447900;

-- generated (replace if real data turns up): Frostmane Warrior (41258) guid 144848, Dun Morogh: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=144848;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=144848;
DELETE FROM `waypoint_data` WHERE `id`=1448480;

-- generated (replace if real data turns up): Frostmane Blade (37507) guid 145601, Coldridge Valley: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=145601;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=145601;
DELETE FROM `waypoint_data` WHERE `id`=1456010;

-- generated (replace if real data turns up): Frostmane Troll Whelp (706) guid 145617, Coldridge Valley: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=145617;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=145617;
DELETE FROM `waypoint_data` WHERE `id`=1456170;

-- generated (replace if real data turns up): Frostmane Troll Whelp (706) guid 145632, Coldridge Valley: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=145632;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=145632;
DELETE FROM `waypoint_data` WHERE `id`=1456320;

-- generated (replace if real data turns up): Frostmane Troll Whelp (706) guid 145686, Coldridge Valley: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=145686;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=145686;
DELETE FROM `waypoint_data` WHERE `id`=1456860;

-- generated (replace if real data turns up): Winter Wolf (42290) guid 146086, New Tinkertown: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=146086;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146086;
DELETE FROM `waypoint_data` WHERE `id`=1460860;

-- generated (replace if real data turns up): Winter Wolf (42290) guid 146202, New Tinkertown: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=146202;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146202;
DELETE FROM `waypoint_data` WHERE `id`=1462020;

-- generated (replace if real data turns up): Winter Wolf (42290) guid 146214, New Tinkertown: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=146214;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146214;
DELETE FROM `waypoint_data` WHERE `id`=1462140;

-- generated (replace if real data turns up): Young Snow Leopard (42286) guid 146359, New Tinkertown: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=146359;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146359;
DELETE FROM `waypoint_data` WHERE `id`=1463590;

-- generated (replace if real data turns up): Crazed Leper Gnome (46363) guid 146798, Dun Morogh: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=146798;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146798;
DELETE FROM `waypoint_data` WHERE `id`=1467980;

-- generated (replace if real data turns up): Irradiated Roach (48956) guid 146819, Dun Morogh: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=146819;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146819;
DELETE FROM `waypoint_data` WHERE `id`=1468190;

-- generated (replace if real data turns up): Target Acquisition Device (46012) guid 146855, Dun Morogh: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=146855;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146855;
DELETE FROM `waypoint_data` WHERE `id`=1468550;

-- generated (replace if real data turns up): Target Acquisition Device (46012) guid 146873, Dun Morogh: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=146873;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146873;
DELETE FROM `waypoint_data` WHERE `id`=1468730;

-- generated (replace if real data turns up): Crazed Leper Gnome (46363) guid 146902, Dun Morogh: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=146902;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146902;
DELETE FROM `waypoint_data` WHERE `id`=1469020;

-- generated (replace if real data turns up): Target Acquisition Device (46012) guid 146956, Dun Morogh: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=146956;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=146956;
DELETE FROM `waypoint_data` WHERE `id`=1469560;

-- generated (replace if real data turns up): Snow Tracker Wolf (41478) guid 147126, Dun Morogh: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=147126;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=147126;
DELETE FROM `waypoint_data` WHERE `id`=1471260;

-- generated (replace if real data turns up): Reassuring Nethergarde Foreman (41171) guid 151150, Swamp of Sorrows: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=151150;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=151150;
DELETE FROM `waypoint_data` WHERE `id`=1511500;

-- generated (replace if real data turns up): Marshfin Murkdweller (45967) guid 151262, Swamp of Sorrows: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=151262;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=151262;
DELETE FROM `waypoint_data` WHERE `id`=1512620;

-- generated (replace if real data turns up): Blackrock Warlock (7028) guid 158467, Burning Steppes: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=158467;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=158467;
DELETE FROM `waypoint_data` WHERE `id`=1584670;

-- generated (replace if real data turns up): Fettered Blue Whelpling (47821) guid 158515, Burning Steppes: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=158515;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=158515;
DELETE FROM `waypoint_data` WHERE `id`=1585150;

-- generated (replace if real data turns up): Obsidian Elemental (7031) guid 158564, Burning Steppes: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=158564;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=158564;
DELETE FROM `waypoint_data` WHERE `id`=1585640;

-- generated (replace if real data turns up): Obsidian Elemental (7031) guid 158612, Burning Steppes: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=158612;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=158612;
DELETE FROM `waypoint_data` WHERE `id`=1586120;

-- generated (replace if real data turns up): Lava Crab (9700) guid 158621, Burning Steppes: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=158621;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=158621;
DELETE FROM `waypoint_data` WHERE `id`=1586210;

-- generated (replace if real data turns up): Flamekin Rager (9779) guid 159049, Burning Steppes: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159049;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159049;
DELETE FROM `waypoint_data` WHERE `id`=1590490;

-- generated (replace if real data turns up): Flamefly (48671) guid 159152, Burning Steppes: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159152;
DELETE FROM `waypoint_data` WHERE `id`=1591520;

-- generated (replace if real data turns up): Flamekin Spitter (9776) guid 159372, Burning Steppes: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159372;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159372;
DELETE FROM `waypoint_data` WHERE `id`=1593720;

-- generated (replace if real data turns up): Flamefly (48671) guid 159376, Burning Steppes: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159376;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159376;
DELETE FROM `waypoint_data` WHERE `id`=1593760;

-- generated (replace if real data turns up): Flamekin Torcher (9778) guid 159378, Burning Steppes: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159378;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159378;
DELETE FROM `waypoint_data` WHERE `id`=1593780;

-- generated (replace if real data turns up): Flamekin Rager (9779) guid 159389, Burning Steppes: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159389;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159389;
DELETE FROM `waypoint_data` WHERE `id`=1593890;

-- generated (replace if real data turns up): Blackrock Necromancer (48413) guid 159401, Burning Steppes: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159401;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159401;
DELETE FROM `waypoint_data` WHERE `id`=1594010;

-- generated (replace if real data turns up): Black Dragonspawn (7040) guid 159516, Burning Steppes: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159516;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159516;
DELETE FROM `waypoint_data` WHERE `id`=1595160;

-- generated (replace if real data turns up): Beetle (15475) guid 159630, Loch Modan: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=159630;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159630;
DELETE FROM `waypoint_data` WHERE `id`=1596300;

-- generated (replace if real data turns up): Shadowforge Surveyor (4844) guid 159674, Loch Modan: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159674;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159674;
DELETE FROM `waypoint_data` WHERE `id`=1596740;

-- generated (replace if real data turns up): Shadowforge Digger (4846) guid 159676, Loch Modan: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159676;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159676;
DELETE FROM `waypoint_data` WHERE `id`=1596760;

-- generated (replace if real data turns up): Shadowforge Ruffian (4845) guid 159681, Loch Modan: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=159681;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159681;
DELETE FROM `waypoint_data` WHERE `id`=1596810;

-- generated (replace if real data turns up): Loch Crocolisk (1693) guid 159945, Loch Modan: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=159945;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=159945;
DELETE FROM `waypoint_data` WHERE `id`=1599450;

-- generated (replace if real data turns up): Rat (4075) guid 160890, Loch Modan: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=160890;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=160890;
DELETE FROM `waypoint_data` WHERE `id`=1608900;

-- generated (replace if real data turns up): Drywhisker Digger (2574) guid 162330, Arathi Highlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162330;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162330;
DELETE FROM `waypoint_data` WHERE `id`=1623300;

-- generated (replace if real data turns up): Drywhisker Surveyor (2573) guid 162331, Arathi Highlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162331;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162331;
DELETE FROM `waypoint_data` WHERE `id`=1623310;

-- generated (replace if real data turns up): Drywhisker Digger (2574) guid 162332, Arathi Highlands: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162332;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162332;
DELETE FROM `waypoint_data` WHERE `id`=1623320;

-- generated (replace if real data turns up): Drywhisker Digger (2574) guid 162336, Arathi Highlands: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162336;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162336;
DELETE FROM `waypoint_data` WHERE `id`=1623360;

-- generated (replace if real data turns up): Drywhisker Digger (2574) guid 162337, Arathi Highlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162337;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162337;
DELETE FROM `waypoint_data` WHERE `id`=1623370;

-- generated (replace if real data turns up): Hammerfall Peon (2618) guid 162423, Arathi Highlands: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162423;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162423;
DELETE FROM `waypoint_data` WHERE `id`=1624230;

-- generated (replace if real data turns up): Hammerfall Peon (2618) guid 162424, Arathi Highlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162424;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162424;
DELETE FROM `waypoint_data` WHERE `id`=1624240;

-- generated (replace if real data turns up): Hammerfall Grunt (2619) guid 162440, Arathi Highlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162440;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162440;
DELETE FROM `waypoint_data` WHERE `id`=1624400;

-- generated (replace if real data turns up): Dabyrie Laborer (2582) guid 162528, Arathi Highlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162528;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162528;
DELETE FROM `waypoint_data` WHERE `id`=1625280;

-- generated (replace if real data turns up): Androd Fadran (2816) guid 162632, Arathi Highlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162632;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162632;
DELETE FROM `waypoint_data` WHERE `id`=1626320;

-- generated (replace if real data turns up): Syndicate Prowler (2588) guid 162807, Arathi Highlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162807;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162807;
DELETE FROM `waypoint_data` WHERE `id`=1628070;

-- generated (replace if real data turns up): Syndicate Magus (2591) guid 162842, Arathi Highlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162842;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162842;
DELETE FROM `waypoint_data` WHERE `id`=1628420;

-- generated (replace if real data turns up): Syndicate Prowler (2588) guid 162882, Arathi Highlands: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162882;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162882;
DELETE FROM `waypoint_data` WHERE `id`=1628820;

-- generated (replace if real data turns up): Syndicate Prowler (2588) guid 162903, Arathi Highlands: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162903;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162903;
DELETE FROM `waypoint_data` WHERE `id`=1629030;

-- generated (replace if real data turns up): Stromgarde Soldier (2585) guid 162915, Arathi Highlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=162915;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=162915;
DELETE FROM `waypoint_data` WHERE `id`=1629150;

-- generated (replace if real data turns up): Syndicate Highwayman (2586) guid 163010, Arathi Highlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=163010;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163010;
DELETE FROM `waypoint_data` WHERE `id`=1630100;

-- generated (replace if real data turns up): Syndicate Highwayman (2586) guid 163036, Arathi Highlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=163036;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163036;
DELETE FROM `waypoint_data` WHERE `id`=1630360;

-- generated (replace if real data turns up): Syndicate Highwayman (2586) guid 163048, Arathi Highlands: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=163048;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163048;
DELETE FROM `waypoint_data` WHERE `id`=1630480;

-- generated (replace if real data turns up): Syndicate Highwayman (2586) guid 163050, Arathi Highlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=163050;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163050;
DELETE FROM `waypoint_data` WHERE `id`=1630500;

-- generated (replace if real data turns up): Plains Creeper (2563) guid 163081, Arathi Highlands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=163081;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163081;
DELETE FROM `waypoint_data` WHERE `id`=1630810;

-- generated (replace if real data turns up): Burning Exile (2760) guid 163101, Arathi Highlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=163101;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=163101;
DELETE FROM `waypoint_data` WHERE `id`=1631010;

-- generated (replace if real data turns up): Small Frog (13321) guid 166421, Elwynn Forest: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=166421;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166421;
DELETE FROM `waypoint_data` WHERE `id`=1664210;

-- generated (replace if real data turns up): Mangy Wolf (525) guid 166569, Elwynn Forest: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=166569;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166569;
DELETE FROM `waypoint_data` WHERE `id`=1665690;

-- generated (replace if real data turns up): Kobold Geomancer (476) guid 166699, Elwynn Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=166699;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166699;
DELETE FROM `waypoint_data` WHERE `id`=1666990;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 166702, Elwynn Forest: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=166702;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166702;
DELETE FROM `waypoint_data` WHERE `id`=1667020;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 166704, Elwynn Forest: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=166704;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166704;
DELETE FROM `waypoint_data` WHERE `id`=1667040;

-- generated (replace if real data turns up): Stormwind Rat (49540) guid 166707, Elwynn Forest: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=166707;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166707;
DELETE FROM `waypoint_data` WHERE `id`=1667070;

-- generated (replace if real data turns up): Servant of Azora (1949) guid 166765, Elwynn Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=166765;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166765;
DELETE FROM `waypoint_data` WHERE `id`=1667650;

-- generated (replace if real data turns up): Servant of Azora (1949) guid 166772, Elwynn Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=166772;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166772;
DELETE FROM `waypoint_data` WHERE `id`=1667720;

-- generated (replace if real data turns up): Servant of Azora (1949) guid 166776, Elwynn Forest: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=166776;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166776;
DELETE FROM `waypoint_data` WHERE `id`=1667760;

-- generated (replace if real data turns up): Servant of Azora (1949) guid 166777, Elwynn Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=166777;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166777;
DELETE FROM `waypoint_data` WHERE `id`=1667770;

-- generated (replace if real data turns up): Servant of Azora (1949) guid 166780, Elwynn Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=166780;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166780;
DELETE FROM `waypoint_data` WHERE `id`=1667800;

-- generated (replace if real data turns up): Small Frog (13321) guid 166832, Elwynn Forest: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=166832;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166832;
DELETE FROM `waypoint_data` WHERE `id`=1668320;

-- generated (replace if real data turns up): Small Frog (13321) guid 166869, Elwynn Forest: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=166869;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166869;
DELETE FROM `waypoint_data` WHERE `id`=1668690;

-- generated (replace if real data turns up): Small Frog (13321) guid 166967, Elwynn Forest: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=166967;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=166967;
DELETE FROM `waypoint_data` WHERE `id`=1669670;

-- generated (replace if real data turns up): Murloc Forager (46) guid 167007, Elwynn Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=167007;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167007;
DELETE FROM `waypoint_data` WHERE `id`=1670070;

-- generated (replace if real data turns up): Rogue Wizard (474) guid 167084, Elwynn Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=167084;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167084;
DELETE FROM `waypoint_data` WHERE `id`=1670840;

-- generated (replace if real data turns up): Small Frog (13321) guid 167317, Elwynn Forest: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=167317;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167317;
DELETE FROM `waypoint_data` WHERE `id`=1673170;

-- generated (replace if real data turns up): Small Frog (13321) guid 167408, Elwynn Forest: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=167408;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167408;
DELETE FROM `waypoint_data` WHERE `id`=1674080;

-- generated (replace if real data turns up): Bandit (116) guid 167529, Elwynn Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=167529;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167529;
DELETE FROM `waypoint_data` WHERE `id`=1675290;

-- generated (replace if real data turns up): Rabbit (721) guid 167539, Elwynn Forest: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=167539;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167539;
DELETE FROM `waypoint_data` WHERE `id`=1675390;

-- generated (replace if real data turns up): Mark (795) guid 167593, Elwynn Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=167593;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167593;
DELETE FROM `waypoint_data` WHERE `id`=1675930;

-- generated (replace if real data turns up): Forest Spider (30) guid 167646, Elwynn Forest: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=167646;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167646;
DELETE FROM `waypoint_data` WHERE `id`=1676460;

-- generated (replace if real data turns up): Cutpurse (94) guid 167662, Elwynn Forest: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=167662;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167662;
DELETE FROM `waypoint_data` WHERE `id`=1676620;

-- generated (replace if real data turns up): Bandit (116) guid 167677, Elwynn Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=167677;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167677;
DELETE FROM `waypoint_data` WHERE `id`=1676770;

-- generated (replace if real data turns up): Bandit (116) guid 167679, Elwynn Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=167679;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167679;
DELETE FROM `waypoint_data` WHERE `id`=1676790;

-- generated (replace if real data turns up): Cutpurse (94) guid 167699, Elwynn Forest: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=167699;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=167699;
DELETE FROM `waypoint_data` WHERE `id`=1676990;

-- generated (replace if real data turns up): Kobold Tunneler (475) guid 168003, Elwynn Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=168003;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=168003;
DELETE FROM `waypoint_data` WHERE `id`=1680030;

-- generated (replace if real data turns up): Kobold Tunneler (475) guid 168075, Elwynn Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=168075;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=168075;
DELETE FROM `waypoint_data` WHERE `id`=1680750;

-- generated (replace if real data turns up): Kobold Tunneler (475) guid 168122, Elwynn Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=168122;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=168122;
DELETE FROM `waypoint_data` WHERE `id`=1681220;

-- generated (replace if real data turns up): Kobold Tunneler (475) guid 168139, Elwynn Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=168139;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=168139;
DELETE FROM `waypoint_data` WHERE `id`=1681390;

-- generated (replace if real data turns up): Silvermane Howler (2925) guid 168744, The Hinterlands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=168744;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=168744;
DELETE FROM `waypoint_data` WHERE `id`=1687440;

-- generated (replace if real data turns up): Silvermane Howler (2925) guid 168839, The Hinterlands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=168839;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=168839;
DELETE FROM `waypoint_data` WHERE `id`=1688390;

-- generated (replace if real data turns up): Jade Ooze (2656) guid 168980, The Hinterlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=168980;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=168980;
DELETE FROM `waypoint_data` WHERE `id`=1689800;

-- generated (replace if real data turns up): Jade Ooze (2656) guid 169054, The Hinterlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=169054;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169054;
DELETE FROM `waypoint_data` WHERE `id`=1690540;

-- generated (replace if real data turns up): Green Sludge (2655) guid 169056, The Hinterlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=169056;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169056;
DELETE FROM `waypoint_data` WHERE `id`=1690560;

-- generated (replace if real data turns up): Vilebranch Soul Eater (2647) guid 169087, The Hinterlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=169087;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169087;
DELETE FROM `waypoint_data` WHERE `id`=1690870;

-- generated (replace if real data turns up): Vilebranch Shadow Hunter (2645) guid 169200, The Hinterlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=169200;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169200;
DELETE FROM `waypoint_data` WHERE `id`=1692000;

-- generated (replace if real data turns up): Vilebranch Soul Eater (2647) guid 169209, The Hinterlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=169209;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169209;
DELETE FROM `waypoint_data` WHERE `id`=1692090;

-- generated (replace if real data turns up): Vilebranch Berserker (2643) guid 169264, The Hinterlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=169264;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=169264;
DELETE FROM `waypoint_data` WHERE `id`=1692640;

-- generated (replace if real data turns up): Young Goretusk (454) guid 171497, Westfall: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=171497;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=171497;
DELETE FROM `waypoint_data` WHERE `id`=1714970;

-- generated (replace if real data turns up): Murloc Minor Oracle (456) guid 171510, Westfall: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=171510;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=171510;
DELETE FROM `waypoint_data` WHERE `id`=1715100;

-- generated (replace if real data turns up): Crime Scene Alarm-o-Bot (42311) guid 171564, Westfall: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=171564;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=171564;
DELETE FROM `waypoint_data` WHERE `id`=1715640;

-- generated (replace if real data turns up): Sand Crawler (830) guid 171695, Westfall: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=171695;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=171695;
DELETE FROM `waypoint_data` WHERE `id`=1716950;

-- generated (replace if real data turns up): Sand Crawler (830) guid 171736, Westfall: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=171736;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=171736;
DELETE FROM `waypoint_data` WHERE `id`=1717360;

-- generated (replace if real data turns up): Sand Crawler (830) guid 171739, Westfall: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=171739;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=171739;
DELETE FROM `waypoint_data` WHERE `id`=1717390;

-- generated (replace if real data turns up): Goretusk (157) guid 172262, Westfall: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=172262;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=172262;
DELETE FROM `waypoint_data` WHERE `id`=1722620;

-- generated (replace if real data turns up): Riverpaw Bandit (54371) guid 172662, Westfall: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=172662;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=172662;
DELETE FROM `waypoint_data` WHERE `id`=1726620;

-- generated (replace if real data turns up): Dragonmaw Whelpstealer (42041) guid 185152, Wetlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=185152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=185152;
DELETE FROM `waypoint_data` WHERE `id`=1851520;

-- generated (replace if real data turns up): Dark Iron Holdout (41394) guid 185350, Wetlands: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=185350;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=185350;
DELETE FROM `waypoint_data` WHERE `id`=1853500;

-- generated (replace if real data turns up): Ram (2098) guid 185903, Wetlands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=185903;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=185903;
DELETE FROM `waypoint_data` WHERE `id`=1859030;

-- generated (replace if real data turns up): Mottled Screecher (41342) guid 186629, Wetlands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=186629;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=186629;
DELETE FROM `waypoint_data` WHERE `id`=1866290;

-- generated (replace if real data turns up): Harbor Shredfin (41293) guid 187000, Wetlands: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=187000;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=187000;
DELETE FROM `waypoint_data` WHERE `id`=1870000;

-- generated (replace if real data turns up): Harbor Shredfin (41293) guid 187004, Wetlands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=187004;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=187004;
DELETE FROM `waypoint_data` WHERE `id`=1870040;

-- generated (replace if real data turns up): Exploding Sheep (50594) guid 189937, Badlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=189937;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=189937;
DELETE FROM `waypoint_data` WHERE `id`=1899370;

-- generated (replace if real data turns up): Exploding Sheep (50594) guid 189947, Badlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=189947;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=189947;
DELETE FROM `waypoint_data` WHERE `id`=1899470;

-- generated (replace if real data turns up): Exploding Sheep (50594) guid 189955, Badlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=189955;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=189955;
DELETE FROM `waypoint_data` WHERE `id`=1899550;

-- generated (replace if real data turns up): Billy Goat (46393) guid 190062, Badlands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190062;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190062;
DELETE FROM `waypoint_data` WHERE `id`=1900620;

-- generated (replace if real data turns up): Billy Goat (46393) guid 190082, Badlands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190082;
DELETE FROM `waypoint_data` WHERE `id`=1900820;

-- generated (replace if real data turns up): Billy Goat (46393) guid 190092, Badlands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190092;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190092;
DELETE FROM `waypoint_data` WHERE `id`=1900920;

-- generated (replace if real data turns up): Billy Goat (46393) guid 190120, Badlands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190120;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190120;
DELETE FROM `waypoint_data` WHERE `id`=1901200;

-- generated (replace if real data turns up): Ridge Huntress (2732) guid 190239, Badlands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190239;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190239;
DELETE FROM `waypoint_data` WHERE `id`=1902390;

-- generated (replace if real data turns up): Ridge Huntress (2732) guid 190240, Badlands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190240;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190240;
DELETE FROM `waypoint_data` WHERE `id`=1902400;

-- generated (replace if real data turns up): Gold Beetle (32258) guid 190260, Badlands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190260;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190260;
DELETE FROM `waypoint_data` WHERE `id`=1902600;

-- generated (replace if real data turns up): Beetle (15475) guid 190373, Badlands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190373;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190373;
DELETE FROM `waypoint_data` WHERE `id`=1903730;

-- generated (replace if real data turns up): Beetle (15475) guid 190389, Badlands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190389;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190389;
DELETE FROM `waypoint_data` WHERE `id`=1903890;

-- generated (replace if real data turns up): Shadowforge Darkweaver (2740) guid 190416, Badlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=190416;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190416;
DELETE FROM `waypoint_data` WHERE `id`=1904160;

-- generated (replace if real data turns up): Gold Beetle (32258) guid 190464, Badlands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190464;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190464;
DELETE FROM `waypoint_data` WHERE `id`=1904640;

-- generated (replace if real data turns up): Gold Beetle (32258) guid 190465, Badlands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190465;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190465;
DELETE FROM `waypoint_data` WHERE `id`=1904650;

-- generated (replace if real data turns up): Gold Beetle (32258) guid 190470, Badlands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190470;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190470;
DELETE FROM `waypoint_data` WHERE `id`=1904700;

-- generated (replace if real data turns up): Beetle (15475) guid 190632, Loch Modan: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190632;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190632;
DELETE FROM `waypoint_data` WHERE `id`=1906320;

-- generated (replace if real data turns up): Beetle (15475) guid 190716, Loch Modan: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190716;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190716;
DELETE FROM `waypoint_data` WHERE `id`=1907160;

-- generated (replace if real data turns up): Black Rat (2110) guid 190859, Badlands: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=190859;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=190859;
DELETE FROM `waypoint_data` WHERE `id`=1908590;

-- generated (replace if real data turns up): Barn Owl (44020) guid 191142, Duskwood: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=191142;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191142;
DELETE FROM `waypoint_data` WHERE `id`=1911420;

-- generated (replace if real data turns up): Plague Spreader (604) guid 191233, Duskwood: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191233;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191233;
DELETE FROM `waypoint_data` WHERE `id`=1912330;

-- generated (replace if real data turns up): Bone Chewer (210) guid 191287, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191287;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191287;
DELETE FROM `waypoint_data` WHERE `id`=1912870;

-- generated (replace if real data turns up): Plague Spreader (604) guid 191294, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191294;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191294;
DELETE FROM `waypoint_data` WHERE `id`=1912940;

-- generated (replace if real data turns up): Flesh Eater (3) guid 191295, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191295;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191295;
DELETE FROM `waypoint_data` WHERE `id`=1912950;

-- generated (replace if real data turns up): Bone Chewer (210) guid 191309, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191309;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191309;
DELETE FROM `waypoint_data` WHERE `id`=1913090;

-- generated (replace if real data turns up): Flesh Eater (3) guid 191326, Duskwood: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191326;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191326;
DELETE FROM `waypoint_data` WHERE `id`=1913260;

-- generated (replace if real data turns up): Rotted One (948) guid 191339, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191339;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191339;
DELETE FROM `waypoint_data` WHERE `id`=1913390;

-- generated (replace if real data turns up): Plague Spreader (604) guid 191342, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191342;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191342;
DELETE FROM `waypoint_data` WHERE `id`=1913420;

-- generated (replace if real data turns up): Black Rat (2110) guid 191349, Duskwood: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=191349;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191349;
DELETE FROM `waypoint_data` WHERE `id`=1913490;

-- generated (replace if real data turns up): Rotted One (948) guid 191356, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191356;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191356;
DELETE FROM `waypoint_data` WHERE `id`=1913560;

-- generated (replace if real data turns up): Flesh Eater (3) guid 191372, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191372;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191372;
DELETE FROM `waypoint_data` WHERE `id`=1913720;

-- generated (replace if real data turns up): Flesh Eater (3) guid 191425, Duskwood: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191425;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191425;
DELETE FROM `waypoint_data` WHERE `id`=1914250;

-- generated (replace if real data turns up): Plague Spreader (604) guid 191432, Duskwood: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191432;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191432;
DELETE FROM `waypoint_data` WHERE `id`=1914320;

-- generated (replace if real data turns up): Bone Chewer (210) guid 191441, Duskwood: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191441;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191441;
DELETE FROM `waypoint_data` WHERE `id`=1914410;

-- generated (replace if real data turns up): Bone Chewer (210) guid 191459, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191459;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191459;
DELETE FROM `waypoint_data` WHERE `id`=1914590;

-- generated (replace if real data turns up): Anguished Spirit (45614) guid 191478, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191478;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191478;
DELETE FROM `waypoint_data` WHERE `id`=1914780;

-- generated (replace if real data turns up): Flesh Eater (3) guid 191502, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191502;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191502;
DELETE FROM `waypoint_data` WHERE `id`=1915020;

-- generated (replace if real data turns up): Bone Chewer (210) guid 191511, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191511;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191511;
DELETE FROM `waypoint_data` WHERE `id`=1915110;

-- generated (replace if real data turns up): Mouse (6271) guid 191518, Duskwood: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=191518;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191518;
DELETE FROM `waypoint_data` WHERE `id`=1915180;

-- generated (replace if real data turns up): Forlorn Spirit (43923) guid 191543, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191543;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191543;
DELETE FROM `waypoint_data` WHERE `id`=1915430;

-- generated (replace if real data turns up): Anguished Spirit (45614) guid 191546, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191546;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191546;
DELETE FROM `waypoint_data` WHERE `id`=1915460;

-- generated (replace if real data turns up): Plague Spreader (604) guid 191558, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=191558;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=191558;
DELETE FROM `waypoint_data` WHERE `id`=1915580;

-- generated (replace if real data turns up): Nightbane Worgen (898) guid 192222, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=192222;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192222;
DELETE FROM `waypoint_data` WHERE `id`=1922220;

-- generated (replace if real data turns up): Black Rat (2110) guid 192298, Duskwood: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=192298;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192298;
DELETE FROM `waypoint_data` WHERE `id`=1922980;

-- generated (replace if real data turns up): Nightbane Shadow Weaver (533) guid 192322, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=192322;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192322;
DELETE FROM `waypoint_data` WHERE `id`=1923220;

-- generated (replace if real data turns up): Nightbane Shadow Weaver (533) guid 192326, Duskwood: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=192326;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192326;
DELETE FROM `waypoint_data` WHERE `id`=1923260;

-- generated (replace if real data turns up): Dusk Spiderling (49690) guid 192358, Duskwood: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=192358;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192358;
DELETE FROM `waypoint_data` WHERE `id`=1923580;

-- generated (replace if real data turns up): Venom Web Spider (217) guid 192403, Duskwood: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=192403;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192403;
DELETE FROM `waypoint_data` WHERE `id`=1924030;

-- generated (replace if real data turns up): Nightbane Stalker (44087) guid 192413, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=192413;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192413;
DELETE FROM `waypoint_data` WHERE `id`=1924130;

-- generated (replace if real data turns up): Nightbane Shadow Weaver (533) guid 192417, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=192417;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192417;
DELETE FROM `waypoint_data` WHERE `id`=1924170;

-- generated (replace if real data turns up): Nightbane Stalker (44087) guid 192432, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=192432;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=192432;
DELETE FROM `waypoint_data` WHERE `id`=1924320;

-- generated (replace if real data turns up): Unliving Mossflayer (11291) guid 193085, Eastern Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=193085;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=193085;
DELETE FROM `waypoint_data` WHERE `id`=1930850;

-- generated (replace if real data turns up): Infected Squirrel (10779) guid 193123, Eastern Plaguelands: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=193123;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=193123;
DELETE FROM `waypoint_data` WHERE `id`=1931230;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 193907, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=193907;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=193907;
DELETE FROM `waypoint_data` WHERE `id`=1939070;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 193933, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=193933;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=193933;
DELETE FROM `waypoint_data` WHERE `id`=1939330;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 194066, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194066;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194066;
DELETE FROM `waypoint_data` WHERE `id`=1940660;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 194072, Eastern Plaguelands: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194072;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194072;
DELETE FROM `waypoint_data` WHERE `id`=1940720;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 194089, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194089;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194089;
DELETE FROM `waypoint_data` WHERE `id`=1940890;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194105, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194105;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194105;
DELETE FROM `waypoint_data` WHERE `id`=1941050;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194118, Eastern Plaguelands: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194118;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194118;
DELETE FROM `waypoint_data` WHERE `id`=1941180;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194119, Eastern Plaguelands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194119;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194119;
DELETE FROM `waypoint_data` WHERE `id`=1941190;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 194128, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194128;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194128;
DELETE FROM `waypoint_data` WHERE `id`=1941280;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 194131, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194131;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194131;
DELETE FROM `waypoint_data` WHERE `id`=1941310;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194141, Eastern Plaguelands: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194141;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194141;
DELETE FROM `waypoint_data` WHERE `id`=1941410;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 194142, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194142;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194142;
DELETE FROM `waypoint_data` WHERE `id`=1941420;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194145, Eastern Plaguelands: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194145;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194145;
DELETE FROM `waypoint_data` WHERE `id`=1941450;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 194146, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194146;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194146;
DELETE FROM `waypoint_data` WHERE `id`=1941460;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 194154, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194154;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194154;
DELETE FROM `waypoint_data` WHERE `id`=1941540;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 194215, Eastern Plaguelands: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194215;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194215;
DELETE FROM `waypoint_data` WHERE `id`=1942150;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194219, Eastern Plaguelands: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194219;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194219;
DELETE FROM `waypoint_data` WHERE `id`=1942190;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194221, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194221;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194221;
DELETE FROM `waypoint_data` WHERE `id`=1942210;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194229, Eastern Plaguelands: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194229;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194229;
DELETE FROM `waypoint_data` WHERE `id`=1942290;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194232, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194232;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194232;
DELETE FROM `waypoint_data` WHERE `id`=1942320;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 194268, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194268;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194268;
DELETE FROM `waypoint_data` WHERE `id`=1942680;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 194277, Eastern Plaguelands: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194277;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194277;
DELETE FROM `waypoint_data` WHERE `id`=1942770;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 194280, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194280;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194280;
DELETE FROM `waypoint_data` WHERE `id`=1942800;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 194369, Eastern Plaguelands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=194369;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194369;
DELETE FROM `waypoint_data` WHERE `id`=1943690;

-- generated (replace if real data turns up): Gangled Golem (8544) guid 194518, Eastern Plaguelands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=194518;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194518;
DELETE FROM `waypoint_data` WHERE `id`=1945180;

-- generated (replace if real data turns up): Scourge Guard (8527) guid 194573, Eastern Plaguelands: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=194573;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=194573;
DELETE FROM `waypoint_data` WHERE `id`=1945730;

-- generated (replace if real data turns up): Risen Drudge (29212) guid 195297, Eastern Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=195297;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=195297;
DELETE FROM `waypoint_data` WHERE `id`=1952970;

-- generated (replace if real data turns up): Vile Fin Tidehunter (1768) guid 196421, Silverpine Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=196421;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=196421;
DELETE FROM `waypoint_data` WHERE `id`=1964210;

-- generated (replace if real data turns up): Skitterweb Lurker (1781) guid 196666, Silverpine Forest: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=196666;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=196666;
DELETE FROM `waypoint_data` WHERE `id`=1966660;

-- generated (replace if real data turns up): Toad (1420) guid 197472, Hillsbrad Foothills: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=197472;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=197472;
DELETE FROM `waypoint_data` WHERE `id`=1974720;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 198505, Hillsbrad Foothills: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=198505;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=198505;
DELETE FROM `waypoint_data` WHERE `id`=1985050;

-- generated (replace if real data turns up): Snowshoe Hare (26614) guid 199270, Hillsbrad Foothills: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=199270;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=199270;
DELETE FROM `waypoint_data` WHERE `id`=1992700;

-- generated (replace if real data turns up): Wretched Ghoul (1502) guid 204003, Deathknell: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=204003;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=204003;
DELETE FROM `waypoint_data` WHERE `id`=2040030;

-- generated (replace if real data turns up): Wretched Ghoul (1502) guid 204231, Deathknell: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=204231;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=204231;
DELETE FROM `waypoint_data` WHERE `id`=2042310;

-- generated (replace if real data turns up): Rat (4075) guid 205198, Tirisfal Glades: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=205198;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205198;
DELETE FROM `waypoint_data` WHERE `id`=2051980;

-- generated (replace if real data turns up): Rot Hide Mongrel (1675) guid 205217, Tirisfal Glades: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=205217;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205217;
DELETE FROM `waypoint_data` WHERE `id`=2052170;

-- generated (replace if real data turns up): Undercity Rat (49965) guid 205391, Tirisfal Glades: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=205391;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205391;
DELETE FROM `waypoint_data` WHERE `id`=2053910;

-- generated (replace if real data turns up): Squirming Slime Mold (53517) guid 205396, Tirisfal Glades: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=205396;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205396;
DELETE FROM `waypoint_data` WHERE `id`=2053960;

-- generated (replace if real data turns up): Squirming Slime Mold (53517) guid 205398, Tirisfal Glades: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=205398;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205398;
DELETE FROM `waypoint_data` WHERE `id`=2053980;

-- generated (replace if real data turns up): Squirming Slime Mold (53517) guid 205399, Tirisfal Glades: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=205399;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205399;
DELETE FROM `waypoint_data` WHERE `id`=2053990;

-- generated (replace if real data turns up): Squirming Slime Mold (53517) guid 205403, Tirisfal Glades: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=205403;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205403;
DELETE FROM `waypoint_data` WHERE `id`=2054030;

-- generated (replace if real data turns up): Junior Apothecary Holland (10665) guid 205474, Tirisfal Glades: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=205474;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205474;
DELETE FROM `waypoint_data` WHERE `id`=2054740;

-- generated (replace if real data turns up): Roach (4076) guid 205613, Tirisfal Glades: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=205613;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=205613;
DELETE FROM `waypoint_data` WHERE `id`=2056130;

-- generated (replace if real data turns up): Scarlet Zealot (1537) guid 206349, Tirisfal Glades: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=206349;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=206349;
DELETE FROM `waypoint_data` WHERE `id`=2063490;

-- generated (replace if real data turns up): Scarlet Zealot (1537) guid 206413, Tirisfal Glades: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=206413;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=206413;
DELETE FROM `waypoint_data` WHERE `id`=2064130;

-- generated (replace if real data turns up): Alliance Laborer (44433) guid 209305, Western Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=209305;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=209305;
DELETE FROM `waypoint_data` WHERE `id`=2093050;

-- generated (replace if real data turns up): Withdrawn Soul (45166) guid 210126, Western Plaguelands: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=210126;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210126;
DELETE FROM `waypoint_data` WHERE `id`=2101260;

-- generated (replace if real data turns up): Haunting Vision (4472) guid 210416, Western Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=210416;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210416;
DELETE FROM `waypoint_data` WHERE `id`=2104160;

-- generated (replace if real data turns up): Wailing Death (1804) guid 210417, Western Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=210417;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210417;
DELETE FROM `waypoint_data` WHERE `id`=2104170;

-- generated (replace if real data turns up): Cult-Sworn Pugilist (44444) guid 210432, Western Plaguelands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=210432;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210432;
DELETE FROM `waypoint_data` WHERE `id`=2104320;

-- generated (replace if real data turns up): Unholy Corpuscle (44486) guid 210492, Western Plaguelands: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=210492;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=210492;
DELETE FROM `waypoint_data` WHERE `id`=2104920;

-- generated (replace if real data turns up): Stranglethorn Raptor (685) guid 217069, Stranglethorn Vale: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=217069;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=217069;
DELETE FROM `waypoint_data` WHERE `id`=2170690;

-- generated (replace if real data turns up): Mosh'Ogg Shaman (679) guid 217597, Northern Stranglethorn: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=217597;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=217597;
DELETE FROM `waypoint_data` WHERE `id`=2175970;

-- generated (replace if real data turns up): Cold Eye Basilisk (690) guid 217996, The Cape of Stranglethorn: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=217996;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=217996;
DELETE FROM `waypoint_data` WHERE `id`=2179960;

-- generated (replace if real data turns up): Cold Eye Basilisk (690) guid 218117, The Cape of Stranglethorn: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=218117;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=218117;
DELETE FROM `waypoint_data` WHERE `id`=2181170;

-- generated (replace if real data turns up): Famished Great Shark (41998) guid 250068, Kelp'thar Forest: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=250068;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=250068;
DELETE FROM `waypoint_data` WHERE `id`=2500680;

-- generated (replace if real data turns up): Coilshell Sifter (39422) guid 250279, Shimmering Expanse: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=250279;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=250279;
DELETE FROM `waypoint_data` WHERE `id`=2502790;

-- generated (replace if real data turns up): Coilshell Sifter (39422) guid 250414, Shimmering Expanse: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=250414;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=250414;
DELETE FROM `waypoint_data` WHERE `id`=2504140;

-- generated (replace if real data turns up): Coilshell Sifter (39422) guid 251032, Shimmering Expanse: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=251032;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=251032;
DELETE FROM `waypoint_data` WHERE `id`=2510320;

-- generated (replace if real data turns up): Coilshell Sifter (39422) guid 251095, Shimmering Expanse: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=251095;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=251095;
DELETE FROM `waypoint_data` WHERE `id`=2510950;

-- generated (replace if real data turns up): Eel Larva (48841) guid 252433, Shimmering Expanse: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252433;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252433;
DELETE FROM `waypoint_data` WHERE `id`=2524330;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 252446, Vashj'ir: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252446;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252446;
DELETE FROM `waypoint_data` WHERE `id`=2524460;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 252549, Vashj'ir: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252549;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252549;
DELETE FROM `waypoint_data` WHERE `id`=2525490;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 252555, Vashj'ir: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252555;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252555;
DELETE FROM `waypoint_data` WHERE `id`=2525550;

-- generated (replace if real data turns up): Spotted Swellfish (44209) guid 252618, Shimmering Expanse: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252618;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252618;
DELETE FROM `waypoint_data` WHERE `id`=2526180;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 252674, Vashj'ir: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252674;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252674;
DELETE FROM `waypoint_data` WHERE `id`=2526740;

-- generated (replace if real data turns up): Crab Hatchling (48833) guid 252740, Shimmering Expanse: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252740;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252740;
DELETE FROM `waypoint_data` WHERE `id`=2527400;

-- generated (replace if real data turns up): Spotted Swellfish (44209) guid 252754, Shimmering Expanse: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252754;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252754;
DELETE FROM `waypoint_data` WHERE `id`=2527540;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 252822, Vashj'ir: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252822;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252822;
DELETE FROM `waypoint_data` WHERE `id`=2528220;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 252825, Vashj'ir: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252825;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252825;
DELETE FROM `waypoint_data` WHERE `id`=2528250;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 252865, Vashj'ir: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252865;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252865;
DELETE FROM `waypoint_data` WHERE `id`=2528650;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 252942, Vashj'ir: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=252942;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=252942;
DELETE FROM `waypoint_data` WHERE `id`=2529420;

-- generated (replace if real data turns up): Sandskin Pincer (40889) guid 253104, Vashj'ir: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=253104;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=253104;
DELETE FROM `waypoint_data` WHERE `id`=2531040;

-- generated (replace if real data turns up): Silversand Burrower (41609) guid 253938, Shimmering Expanse: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=253938;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=253938;
DELETE FROM `waypoint_data` WHERE `id`=2539380;

-- generated (replace if real data turns up): Silversand Burrower (41609) guid 254055, Shimmering Expanse: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=254055;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=254055;
DELETE FROM `waypoint_data` WHERE `id`=2540550;

-- generated (replace if real data turns up): Silversand Burrower (41609) guid 254071, Shimmering Expanse: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=254071;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=254071;
DELETE FROM `waypoint_data` WHERE `id`=2540710;

-- generated (replace if real data turns up): Silversand Burrower (41609) guid 254184, Shimmering Expanse: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=254184;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=254184;
DELETE FROM `waypoint_data` WHERE `id`=2541840;

-- generated (replace if real data turns up): Muckskin Scrounger (41566) guid 254287, Shimmering Expanse: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=254287;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=254287;
DELETE FROM `waypoint_data` WHERE `id`=2542870;

-- generated (replace if real data turns up): Silversand Burrower (41609) guid 254328, Shimmering Expanse: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=254328;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=254328;
DELETE FROM `waypoint_data` WHERE `id`=2543280;

-- generated (replace if real data turns up): Silversand Burrower (41609) guid 254363, Shimmering Expanse: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=254363;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=254363;
DELETE FROM `waypoint_data` WHERE `id`=2543630;

-- generated (replace if real data turns up): Nether Fiend (41650) guid 255847, Abyssal Depths: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=255847;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=255847;
DELETE FROM `waypoint_data` WHERE `id`=2558470;

-- generated (replace if real data turns up): Sea Cucumber (48802) guid 256460, Abyssal Depths: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=256460;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=256460;
DELETE FROM `waypoint_data` WHERE `id`=2564600;

-- generated (replace if real data turns up): Rift Elver (48838) guid 256765, Abyssal Depths: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=256765;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=256765;
DELETE FROM `waypoint_data` WHERE `id`=2567650;

-- generated (replace if real data turns up): Eel Larva (48841) guid 257097, Abyssal Depths: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=257097;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=257097;
DELETE FROM `waypoint_data` WHERE `id`=2570970;

-- generated (replace if real data turns up): Ravenous Thresher (40219) guid 257268, Kelp'thar Forest: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=257268;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=257268;
DELETE FROM `waypoint_data` WHERE `id`=2572680;

-- generated (replace if real data turns up): Giant Sea Grub (41042) guid 257643, Kelp'thar Forest: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=257643;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=257643;
DELETE FROM `waypoint_data` WHERE `id`=2576430;

-- generated (replace if real data turns up): Brinescale Serpent (39948) guid 257644, Kelp'thar Forest: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=257644;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=257644;
DELETE FROM `waypoint_data` WHERE `id`=2576440;

-- generated (replace if real data turns up): Zin'jatar Overseer (41549) guid 257930, Kelp'thar Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=257930;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=257930;
DELETE FROM `waypoint_data` WHERE `id`=2579300;

-- generated (replace if real data turns up): Dark Iron Slaver (5844) guid 1102601, Searing Gorge: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102601;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102601;
DELETE FROM `waypoint_data` WHERE `id`=11026010;

-- generated (replace if real data turns up): Black Dragonspawn (7040) guid 1104664, Burning Steppes: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104664;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104664;
DELETE FROM `waypoint_data` WHERE `id`=11046640;

-- generated (replace if real data turns up): Firegut Brute (7035) guid 1104772, Burning Steppes: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104772;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104772;
DELETE FROM `waypoint_data` WHERE `id`=11047720;

-- generated (replace if real data turns up): Black Wyrmkin (7041) guid 1104871, Burning Steppes: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104871;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104871;
DELETE FROM `waypoint_data` WHERE `id`=11048710;

-- generated (replace if real data turns up): Blackscale Mistress (45985) guid 1110052, Twilight Highlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1110052;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1110052;
DELETE FROM `waypoint_data` WHERE `id`=11100520;

-- generated (replace if real data turns up): Zena (30140) guid 1110195, Twilight Highlands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=1110195;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1110195;
DELETE FROM `waypoint_data` WHERE `id`=11101950;

-- generated (replace if real data turns up): Obsidian Whelp (48394) guid 1110502, Twilight Highlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1110502;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1110502;
DELETE FROM `waypoint_data` WHERE `id`=11105020;

-- generated (replace if real data turns up): Obsidian Whelp (48394) guid 1110564, Twilight Highlands: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1110564;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1110564;
DELETE FROM `waypoint_data` WHERE `id`=11105640;

-- generated (replace if real data turns up): Dragonmaw Skyclaw (52038) guid 8248760, Twilight Highlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8248760;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8248760;
DELETE FROM `waypoint_data` WHERE `id`=82487600;

-- generated (replace if real data turns up): Storm Vortex (47728) guid 8249077, Twilight Highlands: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8249077;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8249077;
DELETE FROM `waypoint_data` WHERE `id`=82490770;

-- generated (replace if real data turns up): Axebite Soldier (47505) guid 8252073, Twilight Highlands: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8252073;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8252073;
DELETE FROM `waypoint_data` WHERE `id`=82520730;

-- generated (replace if real data turns up): Crushblow Defender (50740) guid 8252432, Twilight Highlands: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8252432;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8252432;
DELETE FROM `waypoint_data` WHERE `id`=82524320;

-- generated (replace if real data turns up): Vermillion Egg (45651) guid 8252646, Twilight Highlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=8252646;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8252646;
DELETE FROM `waypoint_data` WHERE `id`=82526460;

-- generated (replace if real data turns up): Wildhammer Gryphon Hatchling (48915) guid 8253014, Twilight Highlands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8253014;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=8253014;
DELETE FROM `waypoint_data` WHERE `id`=82530140;

-- generated (replace if real data turns up): Self-Turning and Oscillating Utility Target (24108) guid 9522304, Dun Morogh: shuffled back and forth over 7 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9522304;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9522304;
DELETE FROM `waypoint_data` WHERE `id`=95223040;

-- generated (replace if real data turns up): Crown Duster (37984) guid 9526619, Duskwood: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9526619;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9526619;
DELETE FROM `waypoint_data` WHERE `id`=95266190;

-- generated (replace if real data turns up): Crown Duster (37984) guid 9526622, Duskwood: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9526622;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9526622;
DELETE FROM `waypoint_data` WHERE `id`=95266220;

-- generated (replace if real data turns up): Forest Spider (30) guid 9560005, Elwynn Forest: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560005;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560005;
DELETE FROM `waypoint_data` WHERE `id`=95600050;

-- generated (replace if real data turns up): Kobold Miner (40) guid 9560014, Elwynn Forest: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560014;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560014;
DELETE FROM `waypoint_data` WHERE `id`=95600140;

-- generated (replace if real data turns up): Kobold Miner (40) guid 9560015, Elwynn Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560015;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560015;
DELETE FROM `waypoint_data` WHERE `id`=95600150;

-- generated (replace if real data turns up): Kobold Miner (40) guid 9560016, Elwynn Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560016;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560016;
DELETE FROM `waypoint_data` WHERE `id`=95600160;

-- generated (replace if real data turns up): Kobold Miner (40) guid 9560017, Elwynn Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560017;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560017;
DELETE FROM `waypoint_data` WHERE `id`=95600170;

-- generated (replace if real data turns up): Kobold Miner (40) guid 9560018, Elwynn Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560018;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560018;
DELETE FROM `waypoint_data` WHERE `id`=95600180;

-- generated (replace if real data turns up): Murloc Forager (46) guid 9560025, Elwynn Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560025;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560025;
DELETE FROM `waypoint_data` WHERE `id`=95600250;

-- generated (replace if real data turns up): Stonetusk Boar (113) guid 9560062, Elwynn Forest: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560062;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560062;
DELETE FROM `waypoint_data` WHERE `id`=95600620;

-- generated (replace if real data turns up): Prowler (118) guid 9560064, Elwynn Forest: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560064;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560064;
DELETE FROM `waypoint_data` WHERE `id`=95600640;

-- generated (replace if real data turns up): Riverpaw Brute (124) guid 9560074, Westfall: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560074;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560074;
DELETE FROM `waypoint_data` WHERE `id`=95600740;

-- generated (replace if real data turns up): Murloc Coastrunner (126) guid 9560075, Westfall: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560075;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560075;
DELETE FROM `waypoint_data` WHERE `id`=95600750;

-- generated (replace if real data turns up): Goretusk (157) guid 9560078, Westfall: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560078;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560078;
DELETE FROM `waypoint_data` WHERE `id`=95600780;

-- generated (replace if real data turns up): Bone Chewer (210) guid 9560080, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560080;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560080;
DELETE FROM `waypoint_data` WHERE `id`=95600800;

-- generated (replace if real data turns up): Bone Chewer (210) guid 9560081, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560081;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560081;
DELETE FROM `waypoint_data` WHERE `id`=95600810;

-- generated (replace if real data turns up): Plague Spreader (604) guid 9560133, Duskwood: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560133;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560133;
DELETE FROM `waypoint_data` WHERE `id`=95601330;

-- generated (replace if real data turns up): Plague Spreader (604) guid 9560134, Duskwood: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560134;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560134;
DELETE FROM `waypoint_data` WHERE `id`=95601340;

-- generated (replace if real data turns up): Plague Spreader (604) guid 9560135, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560135;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560135;
DELETE FROM `waypoint_data` WHERE `id`=95601350;

-- generated (replace if real data turns up): Plague Spreader (604) guid 9560136, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560136;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560136;
DELETE FROM `waypoint_data` WHERE `id`=95601360;

-- generated (replace if real data turns up): Undead Excavator (624) guid 9560141, Westfall: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560141;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560141;
DELETE FROM `waypoint_data` WHERE `id`=95601410;

-- generated (replace if real data turns up): Skullsplitter Hunter (669) guid 9560146, Northern Stranglethorn: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560146;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560146;
DELETE FROM `waypoint_data` WHERE `id`=95601460;

-- generated (replace if real data turns up): Rabbit (721) guid 9560156, Elwynn Forest: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560156;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560156;
DELETE FROM `waypoint_data` WHERE `id`=95601560;

-- generated (replace if real data turns up): Rabbit (721) guid 9560157, Elwynn Forest: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560157;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560157;
DELETE FROM `waypoint_data` WHERE `id`=95601570;

-- generated (replace if real data turns up): Murloc Lurker (732) guid 9560175, Elwynn Forest: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560175;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560175;
DELETE FROM `waypoint_data` WHERE `id`=95601750;

-- generated (replace if real data turns up): Fawn (890) guid 9560223, Elwynn Forest: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560223;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560223;
DELETE FROM `waypoint_data` WHERE `id`=95602230;

-- generated (replace if real data turns up): Rotted One (948) guid 9560225, Duskwood: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560225;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560225;
DELETE FROM `waypoint_data` WHERE `id`=95602250;

-- generated (replace if real data turns up): Rotted One (948) guid 9560226, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560226;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560226;
DELETE FROM `waypoint_data` WHERE `id`=95602260;

-- generated (replace if real data turns up): Rotted One (948) guid 9560228, Duskwood: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560228;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560228;
DELETE FROM `waypoint_data` WHERE `id`=95602280;

-- generated (replace if real data turns up): Rotted One (948) guid 9560229, Duskwood: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560229;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560229;
DELETE FROM `waypoint_data` WHERE `id`=95602290;

-- generated (replace if real data turns up): Squirrel (1412) guid 9560251, Elwynn Forest: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560251;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560251;
DELETE FROM `waypoint_data` WHERE `id`=95602510;

-- generated (replace if real data turns up): Squirrel (1412) guid 9560253, Loch Modan: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560253;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560253;
DELETE FROM `waypoint_data` WHERE `id`=95602530;

-- generated (replace if real data turns up): Squirrel (1412) guid 9560264, Stormwind City: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560264;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560264;
DELETE FROM `waypoint_data` WHERE `id`=95602640;

-- generated (replace if real data turns up): Toad (1420) guid 9560266, Silverpine Forest: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560266;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560266;
DELETE FROM `waypoint_data` WHERE `id`=95602660;

-- generated (replace if real data turns up): Toad (1420) guid 9560267, Silverpine Forest: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560267;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560267;
DELETE FROM `waypoint_data` WHERE `id`=95602670;

-- generated (replace if real data turns up): Vile Fin Tidehunter (1768) guid 9560289, Silverpine Forest: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560289;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560289;
DELETE FROM `waypoint_data` WHERE `id`=95602890;

-- generated (replace if real data turns up): Skeletal Sorcerer (1784) guid 9560290, Western Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560290;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560290;
DELETE FROM `waypoint_data` WHERE `id`=95602900;

-- generated (replace if real data turns up): Skeletal Sorcerer (1784) guid 9560291, Western Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560291;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560291;
DELETE FROM `waypoint_data` WHERE `id`=95602910;

-- generated (replace if real data turns up): Skeletal Sorcerer (1784) guid 9560292, Western Plaguelands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560292;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560292;
DELETE FROM `waypoint_data` WHERE `id`=95602920;

-- generated (replace if real data turns up): Skeletal Sorcerer (1784) guid 9560293, Western Plaguelands: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560293;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560293;
DELETE FROM `waypoint_data` WHERE `id`=95602930;

-- generated (replace if real data turns up): Skeletal Sorcerer (1784) guid 9560294, Western Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560294;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560294;
DELETE FROM `waypoint_data` WHERE `id`=95602940;

-- generated (replace if real data turns up): Wailing Death (1804) guid 9560297, Western Plaguelands: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560297;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560297;
DELETE FROM `waypoint_data` WHERE `id`=95602970;

-- generated (replace if real data turns up): Wailing Death (1804) guid 9560299, Western Plaguelands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560299;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560299;
DELETE FROM `waypoint_data` WHERE `id`=95602990;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 9560349, Hillsbrad Foothills: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560349;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560349;
DELETE FROM `waypoint_data` WHERE `id`=95603490;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 9560350, Hillsbrad Foothills: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560350;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560350;
DELETE FROM `waypoint_data` WHERE `id`=95603500;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 9560351, Hillsbrad Foothills: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560351;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560351;
DELETE FROM `waypoint_data` WHERE `id`=95603510;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 9560352, Hillsbrad Foothills: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560352;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560352;
DELETE FROM `waypoint_data` WHERE `id`=95603520;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 9560353, Hillsbrad Foothills: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560353;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560353;
DELETE FROM `waypoint_data` WHERE `id`=95603530;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 9560354, Hillsbrad Foothills: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560354;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560354;
DELETE FROM `waypoint_data` WHERE `id`=95603540;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 9560355, Hillsbrad Foothills: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560355;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560355;
DELETE FROM `waypoint_data` WHERE `id`=95603550;

-- generated (replace if real data turns up): Syndicate Spy (2242) guid 9560357, Hillsbrad Foothills: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560357;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560357;
DELETE FROM `waypoint_data` WHERE `id`=95603570;

-- generated (replace if real data turns up): Jaguero Stalker (2522) guid 9560374, The Cape of Stranglethorn: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560374;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560374;
DELETE FROM `waypoint_data` WHERE `id`=95603740;

-- generated (replace if real data turns up): Syndicate Highwayman (2586) guid 9560391, Arathi Highlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560391;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560391;
DELETE FROM `waypoint_data` WHERE `id`=95603910;

-- generated (replace if real data turns up): Prairie Dog (2620) guid 9560423, Arathi Highlands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560423;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560423;
DELETE FROM `waypoint_data` WHERE `id`=95604230;

-- generated (replace if real data turns up): Ridge Stalker (2731) guid 9560446, Badlands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560446;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560446;
DELETE FROM `waypoint_data` WHERE `id`=95604460;

-- generated (replace if real data turns up): Shadowforge Tunneler (2739) guid 9560450, Badlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560450;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560450;
DELETE FROM `waypoint_data` WHERE `id`=95604500;

-- generated (replace if real data turns up): Snake (2914) guid 9560454, Loch Modan: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560454;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560454;
DELETE FROM `waypoint_data` WHERE `id`=95604540;

-- generated (replace if real data turns up): Rat (4075) guid 9560474, Arathi Highlands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560474;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560474;
DELETE FROM `waypoint_data` WHERE `id`=95604740;

-- generated (replace if real data turns up): Roach (4076) guid 9560499, Stranglethorn Vale: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560499;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560499;
DELETE FROM `waypoint_data` WHERE `id`=95604990;

-- generated (replace if real data turns up): Roach (4076) guid 9560505, Tirisfal Glades: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560505;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560505;
DELETE FROM `waypoint_data` WHERE `id`=95605050;

-- generated (replace if real data turns up): Roach (4076) guid 9560506, Tirisfal Glades: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560506;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560506;
DELETE FROM `waypoint_data` WHERE `id`=95605060;

-- generated (replace if real data turns up): Roach (4076) guid 9560507, Tirisfal Glades: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560507;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560507;
DELETE FROM `waypoint_data` WHERE `id`=95605070;

-- generated (replace if real data turns up): Roach (4076) guid 9560508, Tirisfal Glades: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560508;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560508;
DELETE FROM `waypoint_data` WHERE `id`=95605080;

-- generated (replace if real data turns up): Vilebranch Warrior (4465) guid 9560512, The Hinterlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560512;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560512;
DELETE FROM `waypoint_data` WHERE `id`=95605120;

-- generated (replace if real data turns up): Dreadmaul Ogre (5974) guid 9560524, Blasted Lands: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560524;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560524;
DELETE FROM `waypoint_data` WHERE `id`=95605240;

-- generated (replace if real data turns up): Shadowsworn Thug (6005) guid 9560538, Blasted Lands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560538;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560538;
DELETE FROM `waypoint_data` WHERE `id`=95605380;

-- generated (replace if real data turns up): Shadowsworn Adept (6006) guid 9560541, Blasted Lands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560541;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560541;
DELETE FROM `waypoint_data` WHERE `id`=95605410;

-- generated (replace if real data turns up): Shadowsworn Adept (6006) guid 9560542, Blasted Lands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560542;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560542;
DELETE FROM `waypoint_data` WHERE `id`=95605420;

-- generated (replace if real data turns up): Deadwind Warlock (7372) guid 9560589, Deadwind Pass: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560589;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560589;
DELETE FROM `waypoint_data` WHERE `id`=95605890;

-- generated (replace if real data turns up): Scourge Soldier (8523) guid 9560599, Eastern Plaguelands: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560599;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560599;
DELETE FROM `waypoint_data` WHERE `id`=95605990;

-- generated (replace if real data turns up): Scourge Guard (8527) guid 9560600, Eastern Plaguelands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560600;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560600;
DELETE FROM `waypoint_data` WHERE `id`=95606000;

-- generated (replace if real data turns up): Small Frog (13321) guid 9560686, Elwynn Forest: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560686;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560686;
DELETE FROM `waypoint_data` WHERE `id`=95606860;

-- generated (replace if real data turns up): Small Frog (13321) guid 9560689, Elwynn Forest: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560689;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560689;
DELETE FROM `waypoint_data` WHERE `id`=95606890;

-- generated (replace if real data turns up): Small Frog (13321) guid 9560696, Arathi Highlands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560696;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560696;
DELETE FROM `waypoint_data` WHERE `id`=95606960;

-- generated (replace if real data turns up): Brown Marmot (22480) guid 9560734, The Hinterlands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560734;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560734;
DELETE FROM `waypoint_data` WHERE `id`=95607340;

-- generated (replace if real data turns up): Gold Beetle (32258) guid 9560756, Loch Modan: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560756;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560756;
DELETE FROM `waypoint_data` WHERE `id`=95607560;

-- generated (replace if real data turns up): Captain Grembul (36818) guid 9560762, Kelp'thar Forest: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560762;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560762;
DELETE FROM `waypoint_data` WHERE `id`=95607620;

-- generated (replace if real data turns up): Belindah (36821) guid 9560763, Kelp'thar Forest: shuffled back and forth over 0 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9560763;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560763;
DELETE FROM `waypoint_data` WHERE `id`=95607630;

-- generated (replace if real data turns up): Softshell Sea Turtle (40802) guid 9560900, Shimmering Expanse: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9560900;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9560900;
DELETE FROM `waypoint_data` WHERE `id`=95609000;

-- generated (replace if real data turns up): Kvaldir Plunderer (41108) guid 9561045, Shimmering Expanse: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561045;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561045;
DELETE FROM `waypoint_data` WHERE `id`=95610450;

-- generated (replace if real data turns up): Kvaldir Plunderer (41108) guid 9561048, Shimmering Expanse: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561048;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561048;
DELETE FROM `waypoint_data` WHERE `id`=95610480;

-- generated (replace if real data turns up): Shadowsworn Obstructor (41191) guid 9561056, Blasted Lands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561056;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561056;
DELETE FROM `waypoint_data` WHERE `id`=95610560;

-- generated (replace if real data turns up): Azsh'ir Soldier (41249) guid 9561063, Shimmering Expanse: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561063;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561063;
DELETE FROM `waypoint_data` WHERE `id`=95610630;

-- generated (replace if real data turns up): Azsh'ir Soldier (41249) guid 9561064, Shimmering Expanse: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561064;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561064;
DELETE FROM `waypoint_data` WHERE `id`=95610640;

-- generated (replace if real data turns up): Azsh'ir Soldier (41249) guid 9561066, Shimmering Expanse: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561066;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561066;
DELETE FROM `waypoint_data` WHERE `id`=95610660;

-- generated (replace if real data turns up): Azsh'ir Wave Screamer (41250) guid 9561077, Shimmering Expanse: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561077;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561077;
DELETE FROM `waypoint_data` WHERE `id`=95610770;

-- generated (replace if real data turns up): Covert Operative (41335) guid 9561080, Dun Morogh: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561080;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561080;
DELETE FROM `waypoint_data` WHERE `id`=95610800;

-- generated (replace if real data turns up): Covert Operative (41335) guid 9561082, Dun Morogh: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561082;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561082;
DELETE FROM `waypoint_data` WHERE `id`=95610820;

-- generated (replace if real data turns up): Rockpool Murloc (41357) guid 9561217, Blasted Lands: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561217;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561217;
DELETE FROM `waypoint_data` WHERE `id`=95612170;

-- generated (replace if real data turns up): Zin'jatar Overseer (41549) guid 9561439, Kelp'thar Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561439;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561439;
DELETE FROM `waypoint_data` WHERE `id`=95614390;

-- generated (replace if real data turns up): Idra'kess Ambusher (41579) guid 9561441, Shimmering Expanse: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561441;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561441;
DELETE FROM `waypoint_data` WHERE `id`=95614410;

-- generated (replace if real data turns up): Helm's Bed Surger (41762) guid 9561451, Dun Morogh: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561451;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561451;
DELETE FROM `waypoint_data` WHERE `id`=95614510;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561452, Shimmering Expanse: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561452;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561452;
DELETE FROM `waypoint_data` WHERE `id`=95614520;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561453, Shimmering Expanse: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561453;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561453;
DELETE FROM `waypoint_data` WHERE `id`=95614530;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561454, Shimmering Expanse: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561454;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561454;
DELETE FROM `waypoint_data` WHERE `id`=95614540;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561455, Shimmering Expanse: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561455;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561455;
DELETE FROM `waypoint_data` WHERE `id`=95614550;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561456, Shimmering Expanse: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561456;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561456;
DELETE FROM `waypoint_data` WHERE `id`=95614560;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561457, Shimmering Expanse: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561457;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561457;
DELETE FROM `waypoint_data` WHERE `id`=95614570;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561458, Shimmering Expanse: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561458;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561458;
DELETE FROM `waypoint_data` WHERE `id`=95614580;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561459, Shimmering Expanse: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561459;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561459;
DELETE FROM `waypoint_data` WHERE `id`=95614590;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561460, Shimmering Expanse: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561460;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561460;
DELETE FROM `waypoint_data` WHERE `id`=95614600;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561461, Shimmering Expanse: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561461;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561461;
DELETE FROM `waypoint_data` WHERE `id`=95614610;

-- generated (replace if real data turns up): Nespirah Fluid (41790) guid 9561462, Shimmering Expanse: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561462;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561462;
DELETE FROM `waypoint_data` WHERE `id`=95614620;

-- generated (replace if real data turns up): Shadowsworn Spellblade (42296) guid 9561559, Blasted Lands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561559;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561559;
DELETE FROM `waypoint_data` WHERE `id`=95615590;

-- generated (replace if real data turns up): Tainted Black Bear (42336) guid 9561572, Blasted Lands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9561572;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561572;
DELETE FROM `waypoint_data` WHERE `id`=95615720;

-- generated (replace if real data turns up): Faceless Shadoweaver (42370) guid 9561591, Abyssal Depths: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561591;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561591;
DELETE FROM `waypoint_data` WHERE `id`=95615910;

-- generated (replace if real data turns up): Small-time Hustler (42390) guid 9561594, Westfall: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561594;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561594;
DELETE FROM `waypoint_data` WHERE `id`=95615940;

-- generated (replace if real data turns up): Azsh'ir Depthseeker (42819) guid 9561621, Abyssal Depths: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561621;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561621;
DELETE FROM `waypoint_data` WHERE `id`=95616210;

-- generated (replace if real data turns up): Gurubashi Soldier (42871) guid 9561641, Northern Stranglethorn: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561641;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561641;
DELETE FROM `waypoint_data` WHERE `id`=95616410;

-- generated (replace if real data turns up): Lime Thief (43542) guid 9561742, The Cape of Stranglethorn: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561742;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561742;
DELETE FROM `waypoint_data` WHERE `id`=95617420;

-- generated (replace if real data turns up): Ninja (43553) guid 9561746, The Cape of Stranglethorn: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561746;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561746;
DELETE FROM `waypoint_data` WHERE `id`=95617460;

-- generated (replace if real data turns up): Ninja (43553) guid 9561755, The Cape of Stranglethorn: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561755;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561755;
DELETE FROM `waypoint_data` WHERE `id`=95617550;

-- generated (replace if real data turns up): Ninja (43553) guid 9561757, The Cape of Stranglethorn: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9561757;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9561757;
DELETE FROM `waypoint_data` WHERE `id`=95617570;

-- generated (replace if real data turns up): Cult-Sworn Pugilist (44444) guid 9562070, Western Plaguelands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562070;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562070;
DELETE FROM `waypoint_data` WHERE `id`=95620700;

-- generated (replace if real data turns up): Redpine Shaman (44479) guid 9562077, Western Plaguelands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562077;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562077;
DELETE FROM `waypoint_data` WHERE `id`=95620770;

-- generated (replace if real data turns up): Provincial Minuteman (44944) guid 9562119, Western Plaguelands: shuffled back and forth over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562119;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562119;
DELETE FROM `waypoint_data` WHERE `id`=95621190;

-- generated (replace if real data turns up): Hillsbrad Worgen (45254) guid 9562150, Silverpine Forest: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562150;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562150;
DELETE FROM `waypoint_data` WHERE `id`=95621500;

-- generated (replace if real data turns up): Worgen Rebel (45292) guid 9562176, Ruins of Gilneas: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562176;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562176;
DELETE FROM `waypoint_data` WHERE `id`=95621760;

-- generated (replace if real data turns up): Worgen Rebel (45292) guid 9562178, Ruins of Gilneas: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562178;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562178;
DELETE FROM `waypoint_data` WHERE `id`=95621780;

-- generated (replace if real data turns up): 7th Legion Submariner (45403) guid 9562287, Ruins of Gilneas: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562287;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562287;
DELETE FROM `waypoint_data` WHERE `id`=95622870;

-- generated (replace if real data turns up): Bloodfang Scout (45481) guid 9562311, Ruins of Gilneas: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562311;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562311;
DELETE FROM `waypoint_data` WHERE `id`=95623110;

-- generated (replace if real data turns up): Worgen Rusher (45535) guid 9562331, Ruins of Gilneas: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562331;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562331;
DELETE FROM `waypoint_data` WHERE `id`=95623310;

-- generated (replace if real data turns up): Worgen Rusher (45535) guid 9562332, Ruins of Gilneas: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562332;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562332;
DELETE FROM `waypoint_data` WHERE `id`=95623320;

-- generated (replace if real data turns up): Worgen Rusher (45535) guid 9562333, Ruins of Gilneas: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562333;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562333;
DELETE FROM `waypoint_data` WHERE `id`=95623330;

-- generated (replace if real data turns up): Worgen Rusher (45535) guid 9562336, Ruins of Gilneas: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562336;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562336;
DELETE FROM `waypoint_data` WHERE `id`=95623360;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 9562380, Eastern Plaguelands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562380;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562380;
DELETE FROM `waypoint_data` WHERE `id`=95623800;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 9562381, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562381;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562381;
DELETE FROM `waypoint_data` WHERE `id`=95623810;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 9562382, Eastern Plaguelands: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562382;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562382;
DELETE FROM `waypoint_data` WHERE `id`=95623820;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 9562383, Eastern Plaguelands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562383;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562383;
DELETE FROM `waypoint_data` WHERE `id`=95623830;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 9562384, Eastern Plaguelands: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562384;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562384;
DELETE FROM `waypoint_data` WHERE `id`=95623840;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 9562385, Eastern Plaguelands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562385;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562385;
DELETE FROM `waypoint_data` WHERE `id`=95623850;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 9562386, Eastern Plaguelands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562386;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562386;
DELETE FROM `waypoint_data` WHERE `id`=95623860;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 9562387, Eastern Plaguelands: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562387;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562387;
DELETE FROM `waypoint_data` WHERE `id`=95623870;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 9562388, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562388;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562388;
DELETE FROM `waypoint_data` WHERE `id`=95623880;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 9562389, Eastern Plaguelands: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562389;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562389;
DELETE FROM `waypoint_data` WHERE `id`=95623890;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 9562390, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562390;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562390;
DELETE FROM `waypoint_data` WHERE `id`=95623900;

-- generated (replace if real data turns up): Dwarven Infantry (45855) guid 9562399, Silverpine Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562399;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562399;
DELETE FROM `waypoint_data` WHERE `id`=95623990;

-- generated (replace if real data turns up): 7th Legion Scout (45883) guid 9562410, Silverpine Forest: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562410;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562410;
DELETE FROM `waypoint_data` WHERE `id`=95624100;

-- generated (replace if real data turns up): 7th Legion Scout (45883) guid 9562412, Silverpine Forest: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562412;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562412;
DELETE FROM `waypoint_data` WHERE `id`=95624120;

-- generated (replace if real data turns up): 7th Legion Scout (45883) guid 9562414, Silverpine Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562414;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562414;
DELETE FROM `waypoint_data` WHERE `id`=95624140;

-- generated (replace if real data turns up): 7th Legion Scout (45883) guid 9562418, Silverpine Forest: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562418;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562418;
DELETE FROM `waypoint_data` WHERE `id`=95624180;

-- generated (replace if real data turns up): 7th Legion Scout (45883) guid 9562419, Silverpine Forest: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562419;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562419;
DELETE FROM `waypoint_data` WHERE `id`=95624190;

-- generated (replace if real data turns up): 7th Legion Scout (45883) guid 9562420, Silverpine Forest: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562420;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562420;
DELETE FROM `waypoint_data` WHERE `id`=95624200;

-- generated (replace if real data turns up): 7th Legion Scout (45883) guid 9562422, Silverpine Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562422;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562422;
DELETE FROM `waypoint_data` WHERE `id`=95624220;

-- generated (replace if real data turns up): 7th Legion Scout (45883) guid 9562423, Silverpine Forest: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562423;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562423;
DELETE FROM `waypoint_data` WHERE `id`=95624230;

-- generated (replace if real data turns up): Target Acquisition Device (46012) guid 9562428, Dun Morogh: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562428;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562428;
DELETE FROM `waypoint_data` WHERE `id`=95624280;

-- generated (replace if real data turns up): Dwarven Infantry (46039) guid 9562432, Silverpine Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562432;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562432;
DELETE FROM `waypoint_data` WHERE `id`=95624320;

-- generated (replace if real data turns up): Hillsbrad Worgen (46063) guid 9562433, Silverpine Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562433;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562433;
DELETE FROM `waypoint_data` WHERE `id`=95624330;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562434, Silverpine Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562434;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562434;
DELETE FROM `waypoint_data` WHERE `id`=95624340;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562435, Silverpine Forest: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562435;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562435;
DELETE FROM `waypoint_data` WHERE `id`=95624350;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562436, Silverpine Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562436;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562436;
DELETE FROM `waypoint_data` WHERE `id`=95624360;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562437, Silverpine Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562437;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562437;
DELETE FROM `waypoint_data` WHERE `id`=95624370;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562438, Silverpine Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562438;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562438;
DELETE FROM `waypoint_data` WHERE `id`=95624380;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562439, Silverpine Forest: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562439;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562439;
DELETE FROM `waypoint_data` WHERE `id`=95624390;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562440, Silverpine Forest: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562440;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562440;
DELETE FROM `waypoint_data` WHERE `id`=95624400;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562441, Silverpine Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562441;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562441;
DELETE FROM `waypoint_data` WHERE `id`=95624410;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562442, Silverpine Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562442;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562442;
DELETE FROM `waypoint_data` WHERE `id`=95624420;

-- generated (replace if real data turns up): Catapult Target (46070) guid 9562443, Silverpine Forest: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562443;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562443;
DELETE FROM `waypoint_data` WHERE `id`=95624430;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562444, Badlands: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562444;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562444;
DELETE FROM `waypoint_data` WHERE `id`=95624440;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562445, Badlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562445;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562445;
DELETE FROM `waypoint_data` WHERE `id`=95624450;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562446, Badlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562446;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562446;
DELETE FROM `waypoint_data` WHERE `id`=95624460;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562447, Badlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562447;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562447;
DELETE FROM `waypoint_data` WHERE `id`=95624470;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562448, Badlands: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562448;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562448;
DELETE FROM `waypoint_data` WHERE `id`=95624480;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562449, Badlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562449;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562449;
DELETE FROM `waypoint_data` WHERE `id`=95624490;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562450, Badlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562450;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562450;
DELETE FROM `waypoint_data` WHERE `id`=95624500;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562452, Badlands: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562452;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562452;
DELETE FROM `waypoint_data` WHERE `id`=95624520;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562454, Badlands: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562454;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562454;
DELETE FROM `waypoint_data` WHERE `id`=95624540;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562455, Badlands: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562455;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562455;
DELETE FROM `waypoint_data` WHERE `id`=95624550;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562456, Badlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562456;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562456;
DELETE FROM `waypoint_data` WHERE `id`=95624560;

-- generated (replace if real data turns up): Dang-Blasted Rock Elemental (46467) guid 9562457, Badlands: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562457;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562457;
DELETE FROM `waypoint_data` WHERE `id`=95624570;

-- generated (replace if real data turns up): Stonard Ogre (46765) guid 9562468, Swamp of Sorrows: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562468;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562468;
DELETE FROM `waypoint_data` WHERE `id`=95624680;

-- generated (replace if real data turns up): Shifting Mireglob (46997) guid 9562538, Swamp of Sorrows: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562538;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562538;
DELETE FROM `waypoint_data` WHERE `id`=95625380;

-- generated (replace if real data turns up): Alpine Hare (48935) guid 9562622, New Tinkertown: shuffled back and forth over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562622;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562622;
DELETE FROM `waypoint_data` WHERE `id`=95626220;

-- generated (replace if real data turns up): Alpine Hare (48935) guid 9562630, Dun Morogh: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562630;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562630;
DELETE FROM `waypoint_data` WHERE `id`=95626300;

-- generated (replace if real data turns up): Undercity Rat (49965) guid 9562656, Tirisfal Glades: walked a tiny loop over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562656;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562656;
DELETE FROM `waypoint_data` WHERE `id`=95626560;

-- generated (replace if real data turns up): Jungle Serpent (52224) guid 9562717, Northern Stranglethorn: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9562717;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562717;
DELETE FROM `waypoint_data` WHERE `id`=95627170;

-- generated (replace if real data turns up): Tides of Longing (53646) guid 9562725, Abyssal Depths: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9562725;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9562725;
DELETE FROM `waypoint_data` WHERE `id`=95627250;

-- generated (replace if real data turns up): Flesh Eater (3) guid 9700005, Duskwood: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9700005;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9700005;
DELETE FROM `waypoint_data` WHERE `id`=97000050;

-- generated (replace if real data turns up): Highland Fleshstalker (2561) guid 9700795, Arathi Highlands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9700795;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9700795;
DELETE FROM `waypoint_data` WHERE `id`=97007950;

-- generated (replace if real data turns up): Shadowsworn Thug (6005) guid 9701322, Blasted Lands: walked a tiny loop over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9701322;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9701322;
DELETE FROM `waypoint_data` WHERE `id`=97013220;

-- generated (replace if real data turns up): Refuge Pointe Defender (10696) guid 9701766, Arathi Highlands: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9701766;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9701766;
DELETE FROM `waypoint_data` WHERE `id`=97017660;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 9706337, Eastern Plaguelands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9706337;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9706337;
DELETE FROM `waypoint_data` WHERE `id`=97063370;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 9706342, Eastern Plaguelands: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9706342;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9706342;
DELETE FROM `waypoint_data` WHERE `id`=97063420;

-- generated (replace if real data turns up): Plague Puffer (45650) guid 9706345, Eastern Plaguelands: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9706345;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9706345;
DELETE FROM `waypoint_data` WHERE `id`=97063450;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 9706349, Eastern Plaguelands: shuffled back and forth over 1 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9706349;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9706349;
DELETE FROM `waypoint_data` WHERE `id`=97063490;

-- generated (replace if real data turns up): Infectis Incher (45655) guid 9706356, Eastern Plaguelands: shuffled back and forth over 2 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9706356;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9706356;
DELETE FROM `waypoint_data` WHERE `id`=97063560;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 9706366, Eastern Plaguelands: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9706366;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9706366;
DELETE FROM `waypoint_data` WHERE `id`=97063660;

-- generated (replace if real data turns up): Infectis Scuttler (45657) guid 9706369, Eastern Plaguelands: walked a tiny loop over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9706369;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9706369;
DELETE FROM `waypoint_data` WHERE `id`=97063690;

-- generated (replace if real data turns up): Crazed Leper Gnome (46363) guid 9706701, Dun Morogh: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9706701;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9706701;
DELETE FROM `waypoint_data` WHERE `id`=97067010;

-- generated (replace if real data turns up): Irradiated Roach (48956) guid 9707426, Dun Morogh: shuffled back and forth over 3 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9707426;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9707426;
DELETE FROM `waypoint_data` WHERE `id`=97074260;

-- generated (replace if real data turns up): Black Widow Hatchling (930) guid 9782613, Duskwood: walked a tiny loop over 4 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9782613;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9782613;
DELETE FROM `waypoint_data` WHERE `id`=97826130;

-- generated (replace if real data turns up): Cutpurse (94) guid 9782714, Elwynn Forest: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9782714;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9782714;
DELETE FROM `waypoint_data` WHERE `id`=97827140;

-- generated (replace if real data turns up): Murloc Forager (46) guid 9782936, Elwynn Forest: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9782936;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9782936;
DELETE FROM `waypoint_data` WHERE `id`=97829360;

-- generated (replace if real data turns up): Murloc Lurker (732) guid 9783196, Elwynn Forest: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9783196;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9783196;
DELETE FROM `waypoint_data` WHERE `id`=97831960;

-- generated (replace if real data turns up): Isle of Conquest Emissary (34950) guid 9870331, Dun Morogh: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=9870331;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9870331;
DELETE FROM `waypoint_data` WHERE `id`=98703310;

-- generated (replace if real data turns up): Magma Elemental (5855) guid 1102152, Searing Gorge: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102152;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102152;
DELETE FROM `waypoint_data` WHERE `id`=110200020;

-- generated (replace if real data turns up): Dark Iron Lookout (8566) guid 1102523, Searing Gorge: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102523;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102523;
DELETE FROM `waypoint_data` WHERE `id`=110200059;

-- generated (replace if real data turns up): Dark Iron Steamsmith (5840) guid 1102543, Searing Gorge: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102543;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102543;
DELETE FROM `waypoint_data` WHERE `id`=110200060;

-- generated (replace if real data turns up): Dark Iron Steamsmith (5840) guid 1102570, Searing Gorge: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102570;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102570;
DELETE FROM `waypoint_data` WHERE `id`=110200062;

-- generated (replace if real data turns up): Dark Iron Watchman (8637) guid 1102710, Searing Gorge: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102710;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102710;
DELETE FROM `waypoint_data` WHERE `id`=110200079;

-- generated (replace if real data turns up): Magma Elemental (5855) guid 1102875, Searing Gorge: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102875;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102875;
DELETE FROM `waypoint_data` WHERE `id`=110200108;

-- generated (replace if real data turns up): Inferno Elemental (5852) guid 1102883, Searing Gorge: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102883;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102883;
DELETE FROM `waypoint_data` WHERE `id`=110200112;

-- generated (replace if real data turns up): Twilight Fire Guard (5861) guid 1102922, Searing Gorge: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102922;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102922;
DELETE FROM `waypoint_data` WHERE `id`=110200115;

-- generated (replace if real data turns up): Inferno Elemental (5852) guid 1102928, Searing Gorge: walked a tiny loop over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102928;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102928;
DELETE FROM `waypoint_data` WHERE `id`=110200117;

-- generated (replace if real data turns up): Blazing Elemental (5850) guid 1102930, Searing Gorge: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102930;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102930;
DELETE FROM `waypoint_data` WHERE `id`=110200118;

-- generated (replace if real data turns up): Dark Iron Taskmaster (5846) guid 1102961, Searing Gorge: walked a tiny loop over 4 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1102961;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1102961;
DELETE FROM `waypoint_data` WHERE `id`=110200123;

-- generated (replace if real data turns up): Firegut Flamespeaker (48121) guid 1104169, Burning Steppes: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104169;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104169;
DELETE FROM `waypoint_data` WHERE `id`=110400023;

-- generated (replace if real data turns up): Blackrock Warlock (7028) guid 1104417, Burning Steppes: shuffled back and forth over 1 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104417;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104417;
DELETE FROM `waypoint_data` WHERE `id`=110400040;

-- generated (replace if real data turns up): Firegut Ogre Mage (7034) guid 1104438, Burning Steppes: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104438;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104438;
DELETE FROM `waypoint_data` WHERE `id`=110400043;

-- generated (replace if real data turns up): Flamefly (48671) guid 1104497, Burning Steppes: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104497;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104497;
DELETE FROM `waypoint_data` WHERE `id`=110400053;

-- generated (replace if real data turns up): Black Wyrmkin (7041) guid 1104613, Burning Steppes: shuffled back and forth over 3 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104613;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104613;
DELETE FROM `waypoint_data` WHERE `id`=110400059;

-- generated (replace if real data turns up): Black Dragonspawn (7040) guid 1104630, Burning Steppes: walked a tiny loop over 5 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104630;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104630;
DELETE FROM `waypoint_data` WHERE `id`=110400062;

-- generated (replace if real data turns up): Giant Ember Worg (9697) guid 1104646, Burning Steppes: walked a tiny loop over 5 yd: wanders 3 yd
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=1104646;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104646;
DELETE FROM `waypoint_data` WHERE `id`=110400067;

-- generated (replace if real data turns up): Smolderthorn Shaman (48118) guid 1104725, Burning Steppes: shuffled back and forth over 2 yd: stands
UPDATE `creature` SET `MovementType`=0,`spawndist`=0.0 WHERE `guid`=1104725;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=1104725;
DELETE FROM `waypoint_data` WHERE `id`=110400081;

-- generated (replace if real data turns up): Vermillion Sentinel (45503) guid 1108092, Twilight Highlands: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=11080920;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(11080920,1,-2780.040,-3791.550,223.345,4.6117,0,65,0,100,0),
(11080920,2,-2779.940,-3790.560,223.345,0.0000,0,65,0,100,0),
(11080920,3,-2775.410,-3733.860,202.519,0.0000,0,65,0,100,0),
(11080920,4,-2772.560,-3685.940,193.225,0.0000,0,65,0,100,0),
(11080920,5,-2769.450,-3644.510,194.316,0.0000,0,65,0,100,0),
(11080920,6,-2760.380,-3585.060,202.762,0.0000,0,65,0,100,0),
(11080920,7,-2730.390,-3535.350,227.207,0.0000,0,65,0,100,0),
(11080920,8,-2691.190,-3504.400,246.946,0.0000,0,65,0,100,0),
(11080920,9,-2651.990,-3473.450,266.685,0.0000,0,65,0,100,0),
(11080920,10,-2581.990,-3452.300,290.483,0.0000,0,65,0,100,0),
(11080920,11,-2581.990,-3452.300,290.483,0.0000,0,65,0,100,0),
(11080920,12,-2631.502,-3537.113,273.699,0.0000,0,65,0,100,0),
(11080920,13,-2681.015,-3621.925,256.914,0.0000,0,65,0,100,0),
(11080920,14,-2730.528,-3706.738,240.130,0.0000,0,65,0,100,0);

-- generated (replace if real data turns up): Vermillion Sentinel (45503) guid 1108093, Twilight Highlands: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=11080930;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(11080930,1,-2899.260,-3587.520,250.835,3.1916,0,65,0,100,0),
(11080930,2,-2898.260,-3587.470,250.835,0.0000,0,65,0,100,0),
(11080930,3,-2863.630,-3586.310,226.660,0.0000,0,65,0,100,0),
(11080930,4,-2837.070,-3585.460,205.555,0.0000,0,65,0,100,0),
(11080930,5,-2804.840,-3583.010,191.865,0.0000,0,65,0,100,0),
(11080930,6,-2758.770,-3580.480,191.707,0.0000,0,65,0,100,0),
(11080930,7,-2715.860,-3567.560,202.995,0.0000,0,65,0,100,0),
(11080930,8,-2656.200,-3527.150,233.196,0.0000,0,65,0,100,0),
(11080930,9,-2614.210,-3508.000,268.133,0.0000,0,65,0,100,0),
(11080930,10,-2567.180,-3490.170,276.036,0.0000,0,65,0,100,0),
(11080930,11,-2567.180,-3490.170,276.036,0.0000,0,65,0,100,0),
(11080930,12,-2650.200,-3514.508,269.736,0.0000,0,65,0,100,0),
(11080930,13,-2733.220,-3538.845,263.435,0.0000,0,65,0,100,0),
(11080930,14,-2816.240,-3563.182,257.135,0.0000,0,65,0,100,0);

-- generated (replace if real data turns up): Vermillion Sentinel (45503) guid 1108094, Twilight Highlands: flew its route out and back with pauses: now loops, straight back to the start; way back lifted over what was in it; way back lifted over what was in it
DELETE FROM `waypoint_data` WHERE `id`=11080940;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(11080940,1,-2632.170,-3537.570,229.704,5.5191,0,65,0,100,0),
(11080940,2,-2632.890,-3536.880,229.704,0.0000,0,65,0,100,0),
(11080940,3,-2697.690,-3481.190,196.189,0.0000,0,65,0,100,0),
(11080940,4,-2721.580,-3461.470,194.158,0.0000,0,65,0,100,0),
(11080940,5,-2747.360,-3442.100,196.669,0.0000,0,65,0,100,0),
(11080940,6,-2770.690,-3411.950,216.422,0.0000,0,65,0,100,0),
(11080940,7,-2775.940,-3389.380,232.753,0.0000,0,65,0,100,0),
(11080940,8,-2769.590,-3337.630,242.592,0.0000,0,65,0,100,0),
(11080940,9,-2761.880,-3307.100,246.417,0.0000,0,65,0,100,0),
(11080940,10,-2761.880,-3307.100,246.417,0.0000,0,65,0,100,0),
(11080940,11,-2752.615,-3323.562,245.223,0.0000,0,65,0,100,0),
(11080940,12,-2743.350,-3340.024,248.539,0.0000,0,65,0,100,0),
(11080940,13,-2738.717,-3348.255,258.455,0.0000,0,65,0,100,0),
(11080940,14,-2734.085,-3356.486,253.985,0.0000,0,65,0,100,0),
(11080940,15,-2724.820,-3372.949,245.660,0.0000,0,65,0,100,0),
(11080940,16,-2715.555,-3389.411,240.448,0.0000,0,65,0,100,0),
(11080940,17,-2706.290,-3405.873,239.254,0.0000,0,65,0,100,0),
(11080940,18,-2697.025,-3422.335,245.156,0.0000,0,65,0,100,0),
(11080940,19,-2687.760,-3438.797,236.867,0.0000,0,65,0,100,0),
(11080940,20,-2678.495,-3455.259,235.673,0.0000,0,65,0,100,0),
(11080940,21,-2669.230,-3471.721,234.479,0.0000,0,65,0,100,0),
(11080940,22,-2659.965,-3488.184,233.285,0.0000,0,65,0,100,0),
(11080940,23,-2650.700,-3504.646,232.092,0.0000,0,65,0,100,0),
(11080940,24,-2641.435,-3521.108,230.898,0.0000,0,65,0,100,0);

-- generated (replace if real data turns up): Vermillion Ashmaw (47799) guid 1110928, Twilight Highlands: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=11109280;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(11109280,1,-4651.060,-5515.180,123.657,0.4324,0,65,0,100,0),
(11109280,2,-4651.970,-5515.600,123.657,0.0000,0,65,0,100,0),
(11109280,3,-4694.715,-5536.510,105.976,0.0000,0,65,0,100,0),
(11109280,4,-4737.460,-5557.420,88.295,0.0000,0,65,0,100,0),
(11109280,5,-4758.830,-5567.870,79.454,0.0000,0,65,0,100,0),
(11109280,6,-4780.210,-5578.330,70.614,0.0000,0,65,0,100,0),
(11109280,7,-4801.580,-5588.780,65.850,0.0000,0,65,0,100,0),
(11109280,8,-4822.950,-5599.230,52.933,0.0000,0,65,0,100,0),
(11109280,9,-4822.950,-5599.230,52.933,0.0000,0,65,0,100,0),
(11109280,10,-4765.653,-5571.213,76.508,0.0000,0,65,0,100,0),
(11109280,11,-4708.357,-5543.197,100.082,0.0000,0,65,0,100,0);

-- generated (replace if real data turns up): Vermillion Ashmaw (47799) guid 1110948, Twilight Highlands: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=11109480;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(11109480,1,-4621.420,-5570.170,121.059,0.8067,0,65,0,100,0),
(11109480,2,-4622.110,-5570.890,121.059,0.0000,0,65,0,100,0),
(11109480,3,-4683.890,-5632.910,87.302,0.0000,0,65,0,100,0),
(11109480,4,-4699.330,-5648.420,78.863,0.0000,0,65,0,100,0),
(11109480,5,-4714.780,-5663.920,70.424,0.0000,0,65,0,100,0),
(11109480,6,-4730.230,-5679.420,65.530,0.0000,0,65,0,100,0),
(11109480,7,-4737.950,-5687.180,63.980,0.0000,0,65,0,100,0),
(11109480,8,-4745.670,-5694.930,53.545,0.0000,0,65,0,100,0),
(11109480,9,-4745.670,-5694.930,53.545,0.0000,0,65,0,100,0),
(11109480,10,-4683.545,-5632.550,87.302,0.0000,0,65,0,100,0);

-- generated (replace if real data turns up): Vermillion Ashmaw (47799) guid 1110949, Twilight Highlands: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=11109490;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(11109490,1,-4565.610,-5612.280,111.366,0.9054,0,65,0,100,0),
(11109490,2,-4566.230,-5613.070,111.366,0.0000,0,65,0,100,0),
(11109490,3,-4614.080,-5677.310,80.905,0.0000,0,65,0,100,0),
(11109490,4,-4626.040,-5693.370,73.290,0.0000,0,65,0,100,0),
(11109490,5,-4638.010,-5709.430,65.674,0.0000,0,65,0,100,0),
(11109490,6,-4649.980,-5725.490,59.832,0.0000,0,65,0,100,0),
(11109490,7,-4655.960,-5733.520,59.200,0.0000,0,65,0,100,0),
(11109490,8,-4661.940,-5741.550,50.444,0.0000,0,65,0,100,0),
(11109490,9,-4661.940,-5741.550,50.444,0.0000,0,65,0,100,0),
(11109490,10,-4613.775,-5676.915,80.905,0.0000,0,65,0,100,0);

-- generated (replace if real data turns up): Vermillion Ashmaw (47799) guid 1110950, Twilight Highlands: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=11109500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(11109500,1,-4618.460,-5552.290,126.211,0.4905,0,65,0,100,0),
(11109500,2,-4619.340,-5552.760,126.211,0.0000,0,65,0,100,0),
(11109500,3,-4699.810,-5587.120,92.675,0.0000,0,65,0,100,0),
(11109500,4,-4719.920,-5595.710,84.291,0.0000,0,65,0,100,0),
(11109500,5,-4740.040,-5604.310,75.907,0.0000,0,65,0,100,0),
(11109500,6,-4760.150,-5612.900,69.550,0.0000,0,65,0,100,0),
(11109500,7,-4780.270,-5621.490,59.139,0.0000,0,65,0,100,0),
(11109500,8,-4780.270,-5621.490,59.139,0.0000,0,65,0,100,0),
(11109500,9,-4699.365,-5586.890,92.675,0.0000,0,65,0,100,0);

-- generated (replace if real data turns up): Vermillion Ashmaw (47799) guid 1110957, Twilight Highlands: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=11109570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(11109570,1,-4662.350,-5540.770,133.848,0.7641,0,65,0,100,0),
(11109570,2,-4663.070,-5541.460,133.848,0.0000,0,65,0,100,0),
(11109570,3,-4695.315,-5578.045,112.537,0.0000,0,65,0,100,0),
(11109570,4,-4727.560,-5614.630,91.225,0.0000,0,65,0,100,0),
(11109570,5,-4743.680,-5632.920,80.569,0.0000,0,65,0,100,0),
(11109570,6,-4759.800,-5651.220,69.913,0.0000,0,65,0,100,0),
(11109570,7,-4775.920,-5669.520,61.235,0.0000,0,65,0,100,0),
(11109570,8,-4792.040,-5687.810,48.601,0.0000,0,65,0,100,0),
(11109570,9,-4792.040,-5687.810,48.601,0.0000,0,65,0,100,0),
(11109570,10,-4748.810,-5638.797,77.017,0.0000,0,65,0,100,0),
(11109570,11,-4705.580,-5589.783,105.432,0.0000,0,65,0,100,0);

-- generated (replace if real data turns up): Wildhammer Raider (49632) guid 8252525, Twilight Highlands: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=82525250;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(82525250,1,-2593.570,-6616.380,236.170,5.8061,0,0,0,100,0),
(82525250,2,-2594.460,-6615.920,236.170,0.0000,0,0,0,100,0),
(82525250,3,-2700.050,-6550.110,213.263,0.0000,0,0,0,100,0),
(82525250,4,-2749.350,-6528.570,213.263,0.0000,0,0,0,100,0),
(82525250,5,-2766.000,-6487.960,244.185,0.0000,0,0,0,100,0),
(82525250,6,-2767.800,-6443.050,248.073,0.0000,0,0,0,100,0),
(82525250,7,-2767.800,-6443.050,248.073,0.0000,0,0,0,100,0),
(82525250,8,-2767.800,-6443.050,248.073,0.0000,0,0,0,100,0),
(82525250,9,-2766.000,-6487.960,244.185,0.0000,0,0,0,100,0),
(82525250,10,-2749.350,-6528.570,213.263,0.0000,0,0,0,100,0),
(82525250,11,-2700.050,-6550.110,213.263,0.0000,0,0,0,100,0),
(82525250,12,-2594.460,-6615.920,236.170,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Stormwind Gryphon Rider (51348) guid 9562678, Stormwind City: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95626780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95626780,1,-8439.600,624.750,150.528,5.1992,0,1,0,100,0),
(95626780,2,-8463.465,669.832,145.840,0.0000,0,1,0,100,0),
(95626780,3,-8487.330,714.915,141.153,0.0000,0,1,0,100,0),
(95626780,4,-8522.520,753.908,141.153,0.0000,0,1,0,100,0),
(95626780,5,-8573.210,814.531,141.153,0.0000,0,1,0,100,0),
(95626780,6,-8610.960,858.330,141.153,0.0000,0,1,0,100,0),
(95626780,7,-8659.500,877.300,141.153,0.0000,0,1,0,100,0),
(95626780,8,-8733.825,878.141,142.142,0.0000,0,1,0,100,0),
(95626780,9,-8808.150,878.983,143.132,0.0000,0,1,0,100,0),
(95626780,10,-8863.905,885.349,144.458,0.0000,0,1,0,100,0),
(95626780,11,-8919.660,891.714,145.784,0.0000,0,1,0,100,0),
(95626780,12,-8967.990,866.460,143.345,0.0000,0,1,0,100,0),
(95626780,13,-8968.460,813.198,146.712,0.0000,0,1,0,100,0),
(95626780,14,-8874.940,798.168,142.210,0.0000,0,1,0,100,0),
(95626780,15,-8789.520,791.961,142.210,0.0000,0,1,0,100,0),
(95626780,16,-8704.100,785.753,142.210,0.0000,0,1,0,100,0),
(95626780,17,-8619.590,766.451,142.210,0.0000,0,1,0,100,0),
(95626780,18,-8606.350,686.962,142.210,0.0000,0,1,0,100,0),
(95626780,19,-8581.475,626.548,142.210,0.0000,0,1,0,100,0),
(95626780,20,-8556.600,566.135,142.210,5.1030,0,1,0,100,0),
(95626780,21,-8498.100,595.442,146.369,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Stormwind Gryphon Rider (51348) guid 9562679, Stormwind City: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95626790;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95626790,1,-8557.020,700.450,202.784,4.2776,0,1,0,100,0),
(95626790,2,-8530.280,758.020,200.771,0.0000,0,1,0,100,0),
(95626790,3,-8503.540,815.590,198.758,0.0000,0,1,0,100,0),
(95626790,4,-8476.800,873.160,196.745,0.0000,0,1,0,100,0),
(95626790,5,-8450.060,930.730,194.733,0.0000,0,1,0,100,0),
(95626790,6,-8423.320,988.300,192.720,0.0000,0,1,0,100,0),
(95626790,7,-8396.580,1045.870,190.707,0.0000,0,1,0,100,0),
(95626790,8,-8461.395,1025.530,190.707,0.0000,0,1,0,100,0),
(95626790,9,-8526.210,1005.190,190.707,0.0000,0,1,0,100,0),
(95626790,10,-8591.030,984.850,190.707,0.0000,0,1,0,100,0),
(95626790,11,-8655.850,964.510,190.707,0.0000,0,1,0,100,0),
(95626790,12,-8674.795,902.164,190.707,0.0000,0,1,0,100,0),
(95626790,13,-8693.740,839.819,190.707,0.0000,0,1,0,100,0),
(95626790,14,-8712.680,777.474,190.707,0.0000,0,1,0,100,0),
(95626790,15,-8731.620,715.128,190.707,0.0000,0,1,0,100,0),
(95626790,16,-8699.170,652.105,195.450,0.0000,0,1,0,100,0),
(95626790,17,-8666.720,589.082,200.192,0.0000,0,1,0,100,0),
(95626790,18,-8634.275,526.058,204.935,0.0000,0,1,0,100,0),
(95626790,19,-8601.830,463.035,209.677,0.0000,0,1,0,100,0),
(95626790,20,-8542.660,489.899,204.516,0.0000,0,1,0,100,0),
(95626790,21,-8483.490,516.764,199.355,0.0000,0,1,0,100,0),
(95626790,22,-8442.690,579.959,198.685,0.0000,0,1,0,100,0),
(95626790,23,-8401.890,643.154,198.014,0.0000,0,1,0,100,0),
(95626790,24,-8375.825,700.103,197.406,0.0000,0,1,0,100,0),
(95626790,25,-8349.760,757.052,196.799,0.0000,0,1,0,100,0),
(95626790,26,-8323.690,814.000,196.192,0.0000,0,1,0,100,0),
(95626790,27,-8297.620,870.949,195.584,0.0000,0,1,0,100,0),
(95626790,28,-8271.555,927.898,194.976,0.0000,0,1,0,100,0),
(95626790,29,-8245.490,984.847,194.369,0.0000,0,1,0,100,0),
(95626790,30,-8226.725,1033.254,179.141,0.0000,0,1,0,100,0),
(95626790,31,-8207.960,1081.660,163.913,0.0000,0,1,0,100,0),
(95626790,32,-8189.190,1130.065,148.685,0.0000,0,1,0,100,0),
(95626790,33,-8170.420,1178.470,133.457,0.0000,0,1,0,100,0),
(95626790,34,-8192.115,1242.850,132.933,0.0000,0,1,0,100,0),
(95626790,35,-8213.810,1307.230,132.408,0.0000,0,1,0,100,0),
(95626790,36,-8271.885,1300.385,130.401,0.0000,0,1,0,100,0),
(95626790,37,-8329.960,1293.540,128.394,0.0000,0,1,0,100,0),
(95626790,38,-8388.040,1286.690,126.387,0.0000,0,1,0,100,0),
(95626790,39,-8446.120,1279.840,124.380,0.0000,0,1,0,100,0),
(95626790,40,-8498.985,1254.960,133.120,0.0000,0,1,0,100,0),
(95626790,41,-8551.850,1230.080,141.861,0.0000,0,1,0,100,0),
(95626790,42,-8604.715,1205.205,150.601,0.0000,0,1,0,100,0),
(95626790,43,-8657.580,1180.330,159.341,0.0000,0,1,0,100,0),
(95626790,44,-8702.050,1148.380,162.860,0.0000,0,1,0,100,0),
(95626790,45,-8746.520,1116.430,166.379,0.0000,0,1,0,100,0),
(95626790,46,-8790.990,1084.475,169.897,0.0000,0,1,0,100,0),
(95626790,47,-8835.460,1052.520,173.416,0.0000,0,1,0,100,0),
(95626790,48,-8850.995,987.043,176.780,0.0000,0,1,0,100,0),
(95626790,49,-8866.530,921.567,180.144,0.0000,0,1,0,100,0),
(95626790,50,-8882.060,856.090,183.508,0.0000,0,1,0,100,0),
(95626790,51,-8897.590,790.613,186.873,0.0000,0,1,0,100,0),
(95626790,52,-8865.405,736.022,189.230,0.0000,0,1,0,100,0),
(95626790,53,-8833.220,681.431,191.587,0.0000,0,1,0,100,0),
(95626790,54,-8801.040,626.840,193.945,0.0000,0,1,0,100,0),
(95626790,55,-8768.860,572.248,196.302,0.0000,0,1,0,100,0),
(95626790,56,-8736.675,517.657,198.659,0.0000,0,1,0,100,0),
(95626790,57,-8704.490,463.066,201.016,0.0000,0,1,0,100,0),
(95626790,58,-8615.970,448.533,206.542,6.1205,0,1,0,100,0),
(95626790,59,-8596.320,532.505,205.289,0.0000,0,1,0,100,0),
(95626790,60,-8576.670,616.478,204.037,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Stormwind Gryphon Rider (51348) guid 9562683, Stormwind City: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95626830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95626830,1,-8866.700,597.299,142.020,2.1299,0,1,0,100,0),
(95626830,2,-8862.530,590.635,142.419,0.0000,0,1,0,100,0),
(95626830,3,-8831.790,545.938,144.794,0.0000,0,1,0,100,0),
(95626830,4,-8801.050,501.240,147.169,0.0000,0,1,0,100,0),
(95626830,5,-8716.940,459.880,175.414,0.0000,0,1,0,100,0),
(95626830,6,-8673.105,437.763,201.668,0.0000,0,1,0,100,0),
(95626830,7,-8629.270,415.646,227.922,0.0000,0,1,0,100,0),
(95626830,8,-8577.290,400.483,245.245,0.0000,0,1,0,100,0),
(95626830,9,-8579.840,357.731,228.349,0.0000,0,1,0,100,0),
(95626830,10,-8626.580,362.580,206.048,0.0000,0,1,0,100,0),
(95626830,11,-8619.040,407.828,195.239,0.0000,0,1,0,100,0),
(95626830,12,-8569.110,426.938,181.514,0.0000,0,1,0,100,0),
(95626830,13,-8506.350,451.104,169.891,0.0000,0,1,0,100,0),
(95626830,14,-8436.900,450.958,186.917,0.0000,0,1,0,100,0),
(95626830,15,-8398.650,408.287,205.990,0.0000,0,1,0,100,0),
(95626830,16,-8360.400,365.615,225.063,0.0000,0,1,0,100,0),
(95626830,17,-8342.460,309.236,256.155,0.0000,0,1,0,100,0),
(95626830,18,-8324.520,252.858,287.248,0.0000,0,1,0,100,0),
(95626830,19,-8338.750,237.658,298.700,0.0000,0,1,0,100,0),
(95626830,20,-8352.980,222.457,300.950,0.0000,0,1,0,100,0),
(95626830,21,-8367.210,207.257,300.469,0.0000,0,1,0,100,0),
(95626830,22,-8410.300,224.194,278.709,0.0000,0,1,0,100,0),
(95626830,23,-8399.940,276.401,247.633,0.0000,0,1,0,100,0),
(95626830,24,-8318.910,306.375,207.150,0.0000,0,1,0,100,0),
(95626830,25,-8263.270,364.595,176.376,0.0000,0,1,0,100,0),
(95626830,26,-8207.630,422.814,145.602,0.0000,0,1,0,100,0),
(95626830,27,-8227.420,478.406,147.267,0.0000,0,1,0,100,0),
(95626830,28,-8247.210,533.998,148.932,0.0000,0,1,0,100,0),
(95626830,29,-8276.890,613.651,153.447,0.0000,0,1,0,100,0),
(95626830,30,-8337.120,600.957,145.838,0.0000,0,1,0,100,0),
(95626830,31,-8397.350,588.264,138.229,0.0000,0,1,0,100,0),
(95626830,32,-8466.730,537.111,140.736,0.0000,0,1,0,100,0),
(95626830,33,-8484.080,524.322,141.362,0.0000,0,1,0,100,0),
(95626830,34,-8501.420,511.534,141.989,0.0000,0,1,0,100,0),
(95626830,35,-8518.760,498.745,147.130,0.0000,0,1,0,100,0),
(95626830,36,-8527.440,492.351,147.130,0.0000,0,1,0,100,0),
(95626830,37,-8536.110,485.957,143.242,0.0000,0,1,0,100,0),
(95626830,38,-8616.510,453.611,142.062,0.0000,0,1,0,100,0),
(95626830,39,-8696.920,421.264,140.882,0.0000,0,1,0,100,0),
(95626830,40,-8719.650,474.144,139.290,0.0000,0,1,0,100,0),
(95626830,41,-8742.380,527.025,137.697,0.0000,0,1,0,100,0),
(95626830,42,-8765.115,579.905,136.105,0.0000,0,1,0,100,0),
(95626830,43,-8787.850,632.786,134.513,0.0000,0,1,0,100,0),
(95626830,44,-8792.840,727.148,148.678,0.0000,0,1,0,100,0),
(95626830,45,-8797.830,821.510,162.844,0.0000,0,1,0,100,0),
(95626830,46,-8835.620,892.898,166.613,0.0000,0,1,0,100,0),
(95626830,47,-8873.410,964.285,170.381,0.0000,0,1,0,100,0),
(95626830,48,-8936.490,988.684,159.825,0.0000,0,1,0,100,0),
(95626830,49,-8993.520,946.758,163.875,0.0000,0,1,0,100,0),
(95626830,50,-9050.550,904.833,167.925,0.0000,0,1,0,100,0),
(95626830,51,-9063.880,860.320,169.024,0.0000,0,1,0,100,0),
(95626830,52,-9020.330,818.071,164.487,0.0000,0,1,0,100,0),
(95626830,53,-8955.000,744.620,159.855,5.4393,0,1,0,100,0),
(95626830,54,-8910.850,670.959,150.938,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Stormwind Gryphon Rider (51348) guid 9562684, Stormwind City: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95626840;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95626840,1,-8718.010,460.504,139.386,0.9812,0,1,0,100,0),
(95626840,2,-8756.325,403.227,164.533,0.0000,0,1,0,100,0),
(95626840,3,-8794.640,345.950,189.680,0.0000,0,1,0,100,0),
(95626840,4,-8743.560,309.958,164.267,0.0000,0,1,0,100,0),
(95626840,5,-8692.630,366.066,146.725,0.0000,0,1,0,100,0),
(95626840,6,-8634.230,438.868,143.901,0.0000,0,1,0,100,0),
(95626840,7,-8554.900,497.146,141.922,0.0000,0,1,0,100,0),
(95626840,8,-8475.570,555.425,139.942,0.0000,0,1,0,100,0),
(95626840,9,-8400.570,597.570,137.983,0.0000,0,1,0,100,0),
(95626840,10,-8325.560,639.715,136.023,0.0000,0,1,0,100,0),
(95626840,11,-8313.200,716.352,150.065,0.0000,0,1,0,100,0),
(95626840,12,-8397.440,707.875,146.610,0.0000,0,1,0,100,0),
(95626840,13,-8459.970,660.630,146.283,0.0000,0,1,0,100,0),
(95626840,14,-8511.790,617.610,144.087,0.0000,0,1,0,100,0),
(95626840,15,-8563.610,574.589,141.890,3.8345,0,1,0,100,0),
(95626840,16,-8640.810,517.547,140.638,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Stormwind Gryphon Rider (51348) guid 9562685, Stormwind City: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=95626850;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95626850,1,-8699.540,937.335,137.876,1.6257,0,1,0,100,0),
(95626850,2,-8694.240,840.808,137.876,0.0000,0,1,0,100,0),
(95626850,3,-8688.930,744.281,137.876,0.0000,0,1,0,100,0),
(95626850,4,-8642.135,712.338,140.486,0.0000,0,1,0,100,0),
(95626850,5,-8595.340,680.396,143.096,0.0000,0,1,0,100,0),
(95626850,6,-8548.550,648.454,145.707,0.0000,0,1,0,100,0),
(95626850,7,-8501.760,616.512,148.317,0.0000,0,1,0,100,0),
(95626850,8,-8445.885,590.875,155.011,0.0000,0,1,0,100,0),
(95626850,9,-8390.010,565.238,161.705,0.0000,0,1,0,100,0),
(95626850,10,-8334.140,539.601,168.399,0.0000,0,1,0,100,0),
(95626850,11,-8278.270,513.963,175.092,0.0000,0,1,0,100,0),
(95626850,12,-8222.395,488.326,181.786,0.0000,0,1,0,100,0),
(95626850,13,-8166.520,462.689,188.480,0.0000,0,1,0,100,0),
(95626850,14,-8177.250,390.078,192.423,0.0000,0,1,0,100,0),
(95626850,15,-8187.980,317.467,196.367,0.0000,0,1,0,100,0),
(95626850,16,-8239.780,352.342,197.998,0.0000,0,1,0,100,0),
(95626850,17,-8291.580,387.217,199.630,0.0000,0,1,0,100,0),
(95626850,18,-8343.385,422.092,201.261,0.0000,0,1,0,100,0),
(95626850,19,-8395.190,456.967,202.892,0.0000,0,1,0,100,0),
(95626850,20,-8454.470,491.591,202.353,0.0000,0,1,0,100,0),
(95626850,21,-8513.750,526.215,201.815,0.0000,0,1,0,100,0),
(95626850,22,-8573.030,560.839,201.276,0.0000,0,1,0,100,0),
(95626850,23,-8632.310,595.462,200.738,0.0000,0,1,0,100,0),
(95626850,24,-8710.140,622.443,175.788,0.0000,0,1,0,100,0),
(95626850,25,-8766.330,696.184,172.732,0.0000,0,1,0,100,0),
(95626850,26,-8777.140,759.192,172.732,0.0000,0,1,0,100,0),
(95626850,27,-8787.950,822.200,172.732,0.0000,0,1,0,100,0),
(95626850,28,-8825.820,893.890,177.870,0.0000,0,1,0,100,0),
(95626850,29,-8863.690,965.580,183.008,0.0000,0,1,0,100,0),
(95626850,30,-8914.500,962.232,177.870,0.0000,0,1,0,100,0),
(95626850,31,-8965.310,958.884,172.732,0.0000,0,1,0,100,0),
(95626850,32,-8949.195,900.245,170.218,0.0000,0,1,0,100,0),
(95626850,33,-8933.080,841.606,167.704,0.0000,0,1,0,100,0),
(95626850,34,-8911.630,776.969,167.704,0.0000,0,1,0,100,0),
(95626850,35,-8890.180,712.333,167.704,0.0000,0,1,0,100,0),
(95626850,36,-8868.730,647.697,167.704,0.0000,0,1,0,100,0),
(95626850,37,-8847.280,583.061,167.704,0.0000,0,1,0,100,0),
(95626850,38,-8842.380,501.010,178.096,0.0000,0,1,0,100,0),
(95626850,39,-8837.470,418.958,188.487,0.0000,0,1,0,100,0),
(95626850,40,-8812.620,343.264,188.487,0.0000,0,1,0,100,0),
(95626850,41,-8735.290,402.178,168.370,0.0000,0,1,0,100,0),
(95626850,42,-8657.950,461.092,148.253,0.0000,0,1,0,100,0),
(95626850,43,-8637.930,477.786,144.424,0.0000,0,1,0,100,0),
(95626850,44,-8611.150,499.786,141.483,0.0000,0,1,0,100,0),
(95626850,45,-8543.810,547.188,141.483,0.0000,0,1,0,100,0),
(95626850,46,-8485.475,556.632,141.483,0.0000,0,1,0,100,0),
(95626850,47,-8427.140,566.076,141.483,0.0000,0,1,0,100,0),
(95626850,48,-8394.970,659.396,141.483,0.0000,0,1,0,100,0),
(95626850,49,-8471.430,677.364,141.483,0.0000,0,1,0,100,0),
(95626850,50,-8547.890,695.332,141.483,0.0000,0,1,0,100,0),
(95626850,51,-8554.260,785.438,154.384,0.0000,0,1,0,100,0),
(95626850,52,-8604.160,853.540,141.483,0.0000,0,1,0,100,0),
(95626850,53,-8566.200,888.149,141.483,0.0000,0,1,0,100,0),
(95626850,54,-8528.240,922.757,141.483,0.0000,0,1,0,100,0),
(95626850,55,-8502.295,965.738,120.374,0.0000,0,1,0,100,0),
(95626850,56,-8476.350,1008.720,99.264,0.0000,0,1,0,100,0),
(95626850,57,-8450.405,1051.700,78.154,0.0000,0,1,0,100,0),
(95626850,58,-8424.460,1094.680,57.045,0.0000,0,1,0,100,0),
(95626850,59,-8418.810,1181.810,57.045,0.0000,0,1,0,100,0),
(95626850,60,-8413.160,1268.930,57.045,0.0000,0,1,0,100,0),
(95626850,61,-8464.390,1276.870,57.045,0.0000,0,1,0,100,0),
(95626850,62,-8515.620,1284.810,57.045,0.0000,0,1,0,100,0),
(95626850,63,-8566.850,1292.750,57.045,0.0000,0,1,0,100,0),
(95626850,64,-8618.080,1300.690,57.045,0.0000,0,1,0,100,0),
(95626850,65,-8651.445,1246.580,68.494,0.0000,0,1,0,100,0),
(95626850,66,-8684.810,1192.470,79.943,0.0000,0,1,0,100,0),
(95626850,67,-8718.175,1138.360,91.392,0.0000,0,1,0,100,0),
(95626850,68,-8751.540,1084.250,102.840,4.1598,0,1,0,100,0),
(95626850,69,-8725.540,1010.793,120.358,0.0000,0,1,0,100,0);

-- generated (replace if real data turns up): Twilight Candidate (42250) guid 9783456, Abyssal Depths: flew its route out and back with pauses: now loops, straight back to the start
DELETE FROM `waypoint_data` WHERE `id`=97834560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97834560,1,-6688.980,6892.980,-792.101,3.1416,0,0,0,100,0),
(97834560,2,-6687.980,6892.980,-792.101,0.0000,0,0,0,100,0),
(97834560,3,-6612.490,6895.330,-795.298,0.0000,0,0,0,100,0),
(97834560,4,-6537.000,6897.690,-798.495,0.0000,0,0,0,100,0),
(97834560,5,-6537.000,6897.690,-798.495,0.0000,0,0,0,100,0),
(97834560,6,-6612.990,6895.335,-795.298,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Rippa (14490) guid 9810000, The Cape of Stranglethorn: flew out and back with pauses; the way back to the start is blocked, so it keeps the route without hovering at the ends
DELETE FROM `waypoint_data` WHERE `id`=98100000;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98100000,1,-14451.600,806.170,-36.708,2.7498,0,0,0,100,0),
(98100000,2,-14423.200,794.435,-29.977,0.0000,0,0,0,100,0),
(98100000,3,-14394.700,796.652,-23.444,0.0000,0,0,0,100,0),
(98100000,4,-14364.700,756.168,-11.926,0.0000,0,0,0,100,0),
(98100000,5,-14310.100,667.067,-30.459,0.0000,0,0,0,100,0),
(98100000,6,-14306.600,614.361,-29.925,0.0000,0,0,0,100,0),
(98100000,7,-14328.500,579.791,-29.518,0.0000,0,0,0,100,0),
(98100000,8,-14366.700,525.810,-28.860,0.0000,0,0,0,100,0),
(98100000,9,-14376.300,512.238,-28.695,0.0000,0,0,0,100,0),
(98100000,10,-14394.700,501.280,-28.481,0.0000,0,0,0,100,0),
(98100000,11,-14395.500,480.046,-28.270,0.0000,0,0,0,100,0),
(98100000,12,-14387.600,474.030,-28.162,0.0000,0,0,0,100,0),
(98100000,13,-14376.400,475.312,-28.050,0.0000,0,0,0,100,0),
(98100000,14,-14355.900,510.096,-27.648,0.0000,0,0,0,100,0),
(98100000,15,-14349.800,521.758,-27.517,0.0000,0,0,0,100,0),
(98100000,16,-14339.500,547.574,-27.241,0.0000,0,0,0,100,0),
(98100000,17,-14316.900,560.702,-26.981,0.0000,0,0,0,100,0),
(98100000,18,-14297.300,582.538,-26.689,0.0000,0,0,0,100,0),
(98100000,19,-14277.700,624.366,-26.229,0.0000,0,0,0,100,0),
(98100000,20,-14193.000,623.122,-1.524,0.0000,0,0,0,100,0),
(98100000,21,-14140.800,619.160,-35.570,0.0000,0,0,0,100,0),
(98100000,22,-14102.900,596.130,-37.223,0.0000,0,0,0,100,0),
(98100000,23,-14060.600,620.132,-35.311,0.0000,0,0,0,100,0),
(98100000,24,-14039.300,676.141,-32.950,0.0000,0,0,0,100,0),
(98100000,25,-14038.200,712.946,-31.500,0.0000,0,0,0,100,0),
(98100000,26,-14021.600,732.849,-30.477,0.0000,0,0,0,100,0),
(98100000,27,-14004.300,753.493,-29.416,0.0000,0,0,0,100,0),
(98100000,28,-13987.900,754.757,-28.768,0.0000,0,0,0,100,0),
(98100000,29,-13973.800,755.245,-28.210,0.0000,0,0,0,100,0),
(98100000,30,-13959.600,755.732,-27.653,0.0000,0,0,0,100,0),
(98100000,31,-13945.900,756.914,-25.608,0.0000,0,0,0,100,0),
(98100000,32,-13936.700,757.818,-24.006,0.0000,0,0,0,100,0),
(98100000,33,-13920.400,758.972,-22.036,0.0000,0,0,0,100,0),
(98100000,34,-13906.300,759.693,-20.932,0.0000,0,0,0,100,0),
(98100000,35,-13892.200,760.294,-20.040,0.0000,0,0,0,100,0),
(98100000,36,-13878.100,760.781,-19.482,0.0000,0,0,0,100,0),
(98100000,37,-13861.600,761.349,-18.832,0.0000,0,0,0,100,0),
(98100000,38,-13846.100,761.884,-18.219,0.0000,0,0,0,100,0),
(98100000,39,-13818.400,750.603,-20.262,0.0000,0,0,0,100,0),
(98100000,40,-13771.300,734.012,-10.050,0.0000,0,0,0,100,0),
(98100000,41,-13764.200,743.429,-10.050,0.0000,0,0,0,100,0),
(98100000,42,-13754.000,756.835,-10.050,0.0000,0,0,0,100,0),
(98100000,43,-13737.500,757.558,-10.050,0.0000,0,0,0,100,0),
(98100000,44,-13711.600,758.695,-10.050,0.0000,0,0,0,100,0),
(98100000,45,-13691.700,759.566,-10.050,0.0000,0,0,0,100,0),
(98100000,46,-13666.100,728.798,-10.050,0.0000,0,0,0,100,0),
(98100000,47,-13668.400,705.532,-10.050,0.0000,0,0,0,100,0),
(98100000,48,-13650.900,683.306,-10.050,0.0000,0,0,0,100,0),
(98100000,49,-13639.100,668.488,-10.050,0.0000,0,0,0,100,0),
(98100000,50,-13633.300,661.079,-10.050,0.0000,0,0,0,100,0),
(98100000,51,-13620.100,644.409,-10.050,0.0000,0,0,0,100,0),
(98100000,52,-13607.000,627.858,-10.050,0.0000,0,0,0,100,0),
(98100000,53,-13603.700,604.482,-10.050,0.0000,0,0,0,100,0),
(98100000,54,-13600.400,581.106,-10.050,0.0000,0,0,0,100,0),
(98100000,55,-13597.400,560.067,-10.050,0.0000,0,0,0,100,0),
(98100000,56,-13594.100,536.691,-10.050,0.0000,0,0,0,100,0),
(98100000,57,-13596.300,516.137,-10.050,0.0000,0,0,0,100,0),
(98100000,58,-13599.600,497.530,-10.050,0.0000,0,0,0,100,0),
(98100000,59,-13602.400,481.249,-10.050,0.0000,0,0,0,100,0),
(98100000,60,-13604.800,467.251,-10.050,0.0000,0,0,0,100,0),
(98100000,61,-13604.400,452.763,-10.050,0.0000,0,0,0,100,0),
(98100000,62,-13604.000,441.823,-10.050,0.0000,0,0,0,100,0),
(98100000,63,-13603.800,436.075,-10.050,0.0000,0,0,0,100,0),
(98100000,64,-13602.000,429.627,-10.050,4.9846,0,0,0,100,0),
(98100000,65,-13603.800,436.075,-10.050,0.0000,0,0,0,100,0),
(98100000,66,-13604.000,441.823,-10.050,0.0000,0,0,0,100,0),
(98100000,67,-13604.400,452.763,-10.050,0.0000,0,0,0,100,0),
(98100000,68,-13604.800,467.251,-10.050,0.0000,0,0,0,100,0),
(98100000,69,-13602.400,481.249,-10.050,0.0000,0,0,0,100,0),
(98100000,70,-13599.600,497.530,-10.050,0.0000,0,0,0,100,0),
(98100000,71,-13596.300,516.137,-10.050,0.0000,0,0,0,100,0),
(98100000,72,-13594.100,536.691,-10.050,0.0000,0,0,0,100,0),
(98100000,73,-13597.400,560.067,-10.050,0.0000,0,0,0,100,0),
(98100000,74,-13600.400,581.106,-10.050,0.0000,0,0,0,100,0),
(98100000,75,-13603.700,604.482,-10.050,0.0000,0,0,0,100,0),
(98100000,76,-13607.000,627.858,-10.050,0.0000,0,0,0,100,0),
(98100000,77,-13620.100,644.409,-10.050,0.0000,0,0,0,100,0),
(98100000,78,-13633.300,661.079,-10.050,0.0000,0,0,0,100,0),
(98100000,79,-13639.100,668.488,-10.050,0.0000,0,0,0,100,0),
(98100000,80,-13650.900,683.306,-10.050,0.0000,0,0,0,100,0),
(98100000,81,-13668.400,705.532,-10.050,0.0000,0,0,0,100,0),
(98100000,82,-13666.100,728.798,-10.050,0.0000,0,0,0,100,0),
(98100000,83,-13691.700,759.566,-10.050,0.0000,0,0,0,100,0),
(98100000,84,-13711.600,758.695,-10.050,0.0000,0,0,0,100,0),
(98100000,85,-13737.500,757.558,-10.050,0.0000,0,0,0,100,0),
(98100000,86,-13754.000,756.835,-10.050,0.0000,0,0,0,100,0),
(98100000,87,-13764.200,743.429,-10.050,0.0000,0,0,0,100,0),
(98100000,88,-13771.300,734.012,-10.050,0.0000,0,0,0,100,0),
(98100000,89,-13818.400,750.603,-20.262,0.0000,0,0,0,100,0),
(98100000,90,-13846.100,761.884,-18.219,0.0000,0,0,0,100,0),
(98100000,91,-13861.600,761.349,-18.832,0.0000,0,0,0,100,0),
(98100000,92,-13878.100,760.781,-19.482,0.0000,0,0,0,100,0),
(98100000,93,-13892.200,760.294,-20.040,0.0000,0,0,0,100,0),
(98100000,94,-13906.300,759.693,-20.932,0.0000,0,0,0,100,0),
(98100000,95,-13920.400,758.972,-22.036,0.0000,0,0,0,100,0),
(98100000,96,-13936.700,757.818,-24.006,0.0000,0,0,0,100,0),
(98100000,97,-13945.900,756.914,-25.608,0.0000,0,0,0,100,0),
(98100000,98,-13959.600,755.732,-27.653,0.0000,0,0,0,100,0),
(98100000,99,-13973.800,755.245,-28.210,0.0000,0,0,0,100,0),
(98100000,100,-13987.900,754.757,-28.768,0.0000,0,0,0,100,0),
(98100000,101,-14004.300,753.493,-29.416,0.0000,0,0,0,100,0),
(98100000,102,-14021.600,732.849,-30.477,0.0000,0,0,0,100,0),
(98100000,103,-14038.200,712.946,-31.500,0.0000,0,0,0,100,0),
(98100000,104,-14039.300,676.141,-32.950,0.0000,0,0,0,100,0),
(98100000,105,-14060.600,620.132,-35.311,0.0000,0,0,0,100,0),
(98100000,106,-14102.900,596.130,-37.223,0.0000,0,0,0,100,0),
(98100000,107,-14140.800,619.160,-35.570,0.0000,0,0,0,100,0),
(98100000,108,-14193.000,623.122,-1.524,0.0000,0,0,0,100,0),
(98100000,109,-14277.700,624.366,-26.229,0.0000,0,0,0,100,0),
(98100000,110,-14297.300,582.538,-26.689,0.0000,0,0,0,100,0),
(98100000,111,-14316.900,560.702,-26.981,0.0000,0,0,0,100,0),
(98100000,112,-14339.500,547.574,-27.241,0.0000,0,0,0,100,0),
(98100000,113,-14349.800,521.758,-27.517,0.0000,0,0,0,100,0),
(98100000,114,-14355.900,510.096,-27.648,0.0000,0,0,0,100,0),
(98100000,115,-14376.400,475.312,-28.050,0.0000,0,0,0,100,0),
(98100000,116,-14387.600,474.030,-28.162,0.0000,0,0,0,100,0),
(98100000,117,-14395.500,480.046,-28.270,0.0000,0,0,0,100,0),
(98100000,118,-14394.700,501.280,-28.481,0.0000,0,0,0,100,0),
(98100000,119,-14376.300,512.238,-28.695,0.0000,0,0,0,100,0),
(98100000,120,-14366.700,525.810,-28.860,0.0000,0,0,0,100,0),
(98100000,121,-14328.500,579.791,-29.518,0.0000,0,0,0,100,0),
(98100000,122,-14306.600,614.361,-29.925,0.0000,0,0,0,100,0),
(98100000,123,-14310.100,667.067,-30.459,0.0000,0,0,0,100,0),
(98100000,124,-14364.700,756.168,-11.926,0.0000,0,0,0,100,0),
(98100000,125,-14394.700,796.652,-23.444,0.0000,0,0,0,100,0),
(98100000,126,-14423.200,794.435,-29.977,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Rippa (14490) guid 9810066, The Cape of Stranglethorn: flew its route out and back with pauses: now loops, straight back to the start; way back lifted over what was in it
DELETE FROM `waypoint_data` WHERE `id`=98100660;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(98100660,1,-14780.500,353.594,-18.401,5.7183,0,0,0,100,0),
(98100660,2,-14796.400,363.670,-16.814,0.0000,0,0,0,100,0),
(98100660,3,-14805.600,372.977,-15.694,0.0000,0,0,0,100,0),
(98100660,4,-14812.700,382.283,-14.541,0.0000,0,0,0,100,0),
(98100660,5,-14817.000,390.234,-13.588,0.0000,0,0,0,100,0),
(98100660,6,-14840.300,435.448,-8.976,0.0000,0,0,0,100,0),
(98100660,7,-14863.600,480.663,-4.363,0.0000,0,0,0,100,0),
(98100660,8,-14879.600,487.333,-2.888,0.0000,0,0,0,100,0),
(98100660,9,-14893.300,493.252,-1.801,0.0000,0,0,0,100,0),
(98100660,10,-14892.700,505.464,-13.624,0.0000,0,0,0,100,0),
(98100660,11,-14889.300,529.094,-13.744,0.0000,0,0,0,100,0),
(98100660,12,-14867.100,536.869,-13.585,0.0000,0,0,0,100,0),
(98100660,13,-14859.900,540.102,-13.178,0.0000,0,0,0,100,0),
(98100660,14,-14857.900,536.800,-9.964,0.0000,0,0,0,100,0),
(98100660,15,-14856.700,533.738,-6.950,0.0000,0,0,0,100,0),
(98100660,16,-14852.600,532.237,-2.950,0.0000,0,0,0,100,0),
(98100660,17,-14840.800,531.643,-3.109,0.0000,0,0,0,100,0),
(98100660,18,-14828.300,532.470,-12.150,0.0000,0,0,0,100,0),
(98100660,19,-14812.900,536.225,-13.673,0.0000,0,0,0,100,0),
(98100660,20,-14803.700,538.793,-13.644,0.0000,0,0,0,100,0),
(98100660,21,-14795.000,548.984,-13.725,0.0000,0,0,0,100,0),
(98100660,22,-14786.900,560.196,-14.627,0.0000,0,0,0,100,0),
(98100660,23,-14785.400,565.642,-17.326,0.0000,0,0,0,100,0),
(98100660,24,-14783.900,570.588,-21.079,0.0000,0,0,0,100,0),
(98100660,25,-14782.800,574.315,-23.908,0.0000,0,0,0,100,0),
(98100660,26,-14781.300,579.624,-27.936,0.0000,0,0,0,100,0),
(98100660,27,-14779.200,586.460,-33.123,0.0000,0,0,0,100,0),
(98100660,28,-14768.200,601.928,-34.591,0.0000,0,0,0,100,0),
(98100660,29,-14752.500,595.599,-34.573,0.0000,0,0,0,100,0),
(98100660,30,-14734.700,593.639,-34.374,0.0000,0,0,0,100,0),
(98100660,31,-14711.900,591.271,-34.613,0.0000,0,0,0,100,0),
(98100660,32,-14697.300,583.803,-34.623,0.0000,0,0,0,100,0),
(98100660,33,-14686.700,593.096,-34.624,0.0000,0,0,0,100,0),
(98100660,34,-14673.400,600.593,-34.615,0.0000,0,0,0,100,0),
(98100660,35,-14663.300,611.934,-34.622,0.0000,0,0,0,100,0),
(98100660,36,-14663.400,620.444,-34.624,0.0000,0,0,0,100,0),
(98100660,37,-14671.700,626.369,-34.624,0.0000,0,0,0,100,0),
(98100660,38,-14688.800,622.564,-34.624,0.0000,0,0,0,100,0),
(98100660,39,-14708.900,610.160,-34.624,3.6945,0,0,0,100,0),
(98100660,40,-14714.014,591.834,-28.624,0.0000,0,0,0,100,0),
(98100660,41,-14719.129,573.508,-0.188,0.0000,0,0,0,100,0),
(98100660,42,-14724.243,555.182,6.527,0.0000,0,0,0,100,0),
(98100660,43,-14729.357,536.855,9.088,0.0000,0,0,0,100,0),
(98100660,44,-14734.471,518.529,9.539,0.0000,0,0,0,100,0),
(98100660,45,-14739.586,500.203,9.539,0.0000,0,0,0,100,0),
(98100660,46,-14744.700,481.877,8.803,0.0000,0,0,0,100,0),
(98100660,47,-14749.814,463.551,6.268,0.0000,0,0,0,100,0),
(98100660,48,-14754.929,445.225,-3.967,0.0000,0,0,0,100,0),
(98100660,49,-14760.043,426.899,-10.867,0.0000,0,0,0,100,0),
(98100660,50,-14765.157,408.572,-18.510,0.0000,0,0,0,100,0),
(98100660,51,-14770.271,390.246,-18.184,0.0000,0,0,0,100,0),
(98100660,52,-14775.386,371.920,-14.451,0.0000,0,0,0,100,0);
