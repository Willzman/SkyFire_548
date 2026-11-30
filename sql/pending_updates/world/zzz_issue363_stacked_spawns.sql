-- Stacked creature spawns (issues #363, #364 and the same fault elsewhere).
-- The spawn data holds mobs that stand on top of an identical one: sniffed temporary
-- summons saved as permanent spawns, and the same spawn imported more than once.
-- A spawn is removed only when it is not used by a game event, pool, formation,
-- linked respawn or SmartAI script, and one of these holds:
--   Grim Batol: it has no counterpart in TDB 4.4.2 (TrinityCore Cataclysm Classic sniffs).
--   Other maps TDB 4.4.2 covers: it stands within 1 yard of a same-entry spawn (same phase,
--     overlapping spawn mask) and TDB has fewer spawns of that entry at that spot.
--   Maps TDB does not cover: it stands within 0.3 yards of a same-entry spawn
--     (1 yard inside instances). One spawn is always kept.

-- Grim Batol (#363, #364): the reinforcement groups stacked five and six deep at the three lower
-- trench points, the trogg stacks, the doubled drakes and three doubled trash mobs.

-- Map 670
-- Battered Red Drake (39294): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39294 AND `c`.`map` = 670 AND `c`.`guid` IN (221595, 221596, 221597, 221598, 221599);
DELETE FROM `creature` WHERE `id` = 39294 AND `map` = 670 AND `guid` IN (221595, 221596, 221597, 221598, 221599);
-- Trogg Dweller (39450): 28
DELETE FROM `waypoint_data` WHERE `id` IN (2219100, 2219650, 2219670, 2219760, 2219960, 2220890, 2221000, 2221120, 2221230, 2221280, 2221780);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39450 AND `c`.`map` = 670 AND `c`.`guid` IN (221904, 221910, 221943, 221960, 221965, 221967, 221973, 221976, 221996, 222017, 222054, 222089,
222100, 222112, 222116, 222120, 222123, 222128, 222142, 222154, 222171, 222174, 222176, 222178,
222179, 222181, 222185, 222189);
DELETE FROM `creature` WHERE `id` = 39450 AND `map` = 670 AND `guid` IN (221904, 221910, 221943, 221960, 221965, 221967, 221973, 221976, 221996, 222017, 222054, 222089,
222100, 222112, 222116, 222120, 222123, 222128, 222142, 222154, 222171, 222174, 222176, 222178,
222179, 222181, 222185, 222189);
-- Twilight Firecatcher (39870): 12
DELETE FROM `waypoint_data` WHERE `id` IN (2215830, 2217210, 2217290, 2217760, 2219660, 2220690);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39870 AND `c`.`map` = 670 AND `c`.`guid` IN (221583, 221718, 221721, 221729, 221776, 221780, 221898, 221966, 222069, 222130, 222191, 222195);
DELETE FROM `creature` WHERE `id` = 39870 AND `map` = 670 AND `guid` IN (221583, 221718, 221721, 221729, 221776, 221780, 221898, 221966, 222069, 222130, 222191, 222195);
-- Twilight Wyrmcaller (39873): 15
DELETE FROM `waypoint_data` WHERE `id` IN (2215880, 2217070, 2217130, 2219160, 2221020);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39873 AND `c`.`map` = 670 AND `c`.`guid` IN (221588, 221642, 221707, 221713, 221779, 221826, 221890, 221901, 221916, 221926, 221937, 221939,
222102, 222125, 222156);
DELETE FROM `creature` WHERE `id` = 39873 AND `map` = 670 AND `guid` IN (221588, 221642, 221707, 221713, 221779, 221826, 221890, 221901, 221916, 221926, 221937, 221939,
222102, 222125, 222156);
-- Twilight Earthshaper (39890): 12
DELETE FROM `waypoint_data` WHERE `id` IN (2216450, 2217040, 2217080, 2219480);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39890 AND `c`.`map` = 670 AND `c`.`guid` IN (221645, 221704, 221708, 221723, 221727, 221785, 221807, 221831, 221832, 221925, 221933, 221948);
DELETE FROM `creature` WHERE `id` = 39890 AND `map` = 670 AND `guid` IN (221645, 221704, 221708, 221723, 221727, 221785, 221807, 221831, 221832, 221925, 221933, 221948);
-- Twilight Stormbreaker (39962): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39962 AND `c`.`map` = 670 AND `c`.`guid` IN (221582);
DELETE FROM `creature` WHERE `id` = 39962 AND `map` = 670 AND `guid` IN (221582);
-- Twilight Thundercaller (40270): 3
DELETE FROM `waypoint_data` WHERE `id` IN (2219770);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40270 AND `c`.`map` = 670 AND `c`.`guid` IN (221977, 222153, 222173);
DELETE FROM `creature` WHERE `id` = 40270 AND `map` = 670 AND `guid` IN (221977, 222153, 222173);
-- Twilight Armsmaster (41073): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 41073 AND `c`.`map` = 670 AND `c`.`guid` IN (221579, 221726);
DELETE FROM `creature` WHERE `id` = 41073 AND `map` = 670 AND `guid` IN (221579, 221726);
-- Battered Red Drake (42571): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42571 AND `c`.`map` = 670 AND `c`.`guid` IN (222136, 222141);
DELETE FROM `creature` WHERE `id` = 42571 AND `map` = 670 AND `guid` IN (222136, 222141);

-- Stacks TDB 4.4.2 does not have.

-- Map 0
-- Flesh Eater (3): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95600020);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 3 AND `c`.`map` = 0 AND `c`.`guid` IN (9560002);
DELETE FROM `creature` WHERE `id` = 3 AND `map` = 0 AND `guid` IN (9560002);
-- Kobold Miner (40): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40 AND `c`.`map` = 0 AND `c`.`guid` IN (166709, 166714);
DELETE FROM `creature` WHERE `id` = 40 AND `map` = 0 AND `guid` IN (166709, 166714);
-- Murloc Forager (46): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95600210);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46 AND `c`.`map` = 0 AND `c`.`guid` IN (9560021);
DELETE FROM `creature` WHERE `id` = 46 AND `map` = 0 AND `guid` IN (9560021);
-- Stonard Grunt (866): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95601970);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 866 AND `c`.`map` = 0 AND `c`.`guid` IN (9560197);
DELETE FROM `creature` WHERE `id` = 866 AND `map` = 0 AND `guid` IN (9560197);
-- Wretched Ghoul (1502): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 1502 AND `c`.`map` = 0 AND `c`.`guid` IN (204082);
DELETE FROM `creature` WHERE `id` = 1502 AND `map` = 0 AND `guid` IN (204082);
-- Prairie Dog (2620): 4
DELETE FROM `waypoint_data` WHERE `id` IN (95604250, 95604260, 95604270, 95604280);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 2620 AND `c`.`map` = 0 AND `c`.`guid` IN (9560425, 9560426, 9560427, 9560428);
DELETE FROM `creature` WHERE `id` = 2620 AND `map` = 0 AND `guid` IN (9560425, 9560426, 9560427, 9560428);
-- Shadowforge Tunneler (2739): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 2739 AND `c`.`map` = 0 AND `c`.`guid` IN (190421);
DELETE FROM `creature` WHERE `id` = 2739 AND `map` = 0 AND `guid` IN (190421);
-- Dark Iron Steamsmith (5840): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 5840 AND `c`.`map` = 0 AND `c`.`guid` IN (1102454, 1102827, 1102845, 1102982);
DELETE FROM `creature` WHERE `id` = 5840 AND `map` = 0 AND `guid` IN (1102454, 1102827, 1102845, 1102982);
-- Magma Elemental (5855): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 5855 AND `c`.`map` = 0 AND `c`.`guid` IN (1102927);
DELETE FROM `creature` WHERE `id` = 5855 AND `map` = 0 AND `guid` IN (1102927);
-- Twilight Fire Guard (5861): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 5861 AND `c`.`map` = 0 AND `c`.`guid` IN (1102916);
DELETE FROM `creature` WHERE `id` = 5861 AND `map` = 0 AND `guid` IN (1102916);
-- Nethergarde Foreman (5998): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95605360);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 5998 AND `c`.`map` = 0 AND `c`.`guid` IN (9560536);
DELETE FROM `creature` WHERE `id` = 5998 AND `map` = 0 AND `guid` IN (9560536);
-- Shadowsworn Adept (6006): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 6006 AND `c`.`map` = 0 AND `c`.`guid` IN (92459);
DELETE FROM `creature` WHERE `id` = 6006 AND `map` = 0 AND `guid` IN (92459);
-- Dockworker (6927): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95605630);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 6927 AND `c`.`map` = 0 AND `c`.`guid` IN (9560563);
DELETE FROM `creature` WHERE `id` = 6927 AND `map` = 0 AND `guid` IN (9560563);
-- Blackrock Soldier (7025): 9
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7025 AND `c`.`map` = 0 AND `c`.`guid` IN (158811, 158820, 1104216, 1104221, 1104228, 1104229, 1104288, 1104338, 1104345);
DELETE FROM `creature` WHERE `id` = 7025 AND `map` = 0 AND `guid` IN (158811, 158820, 1104216, 1104221, 1104228, 1104229, 1104288, 1104338, 1104345);
-- Blackrock Warlock (7028): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7028 AND `c`.`map` = 0 AND `c`.`guid` IN (158470);
DELETE FROM `creature` WHERE `id` = 7028 AND `map` = 0 AND `guid` IN (158470);
-- Obsidian Elemental (7031): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7031 AND `c`.`map` = 0 AND `c`.`guid` IN (158610, 158611);
DELETE FROM `creature` WHERE `id` = 7031 AND `map` = 0 AND `guid` IN (158610, 158611);
-- Firegut Brute (7035): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7035 AND `c`.`map` = 0 AND `c`.`guid` IN (159277, 159279);
DELETE FROM `creature` WHERE `id` = 7035 AND `map` = 0 AND `guid` IN (159277, 159279);
-- Black Dragonspawn (7040): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7040 AND `c`.`map` = 0 AND `c`.`guid` IN (159519, 159550, 1104593, 1104797);
DELETE FROM `creature` WHERE `id` = 7040 AND `map` = 0 AND `guid` IN (159519, 159550, 1104593, 1104797);
-- Black Wyrmkin (7041): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7041 AND `c`.`map` = 0 AND `c`.`guid` IN (159303, 159304);
DELETE FROM `creature` WHERE `id` = 7041 AND `map` = 0 AND `guid` IN (159303, 159304);
-- Giant Ember Worg (9697): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 9697 AND `c`.`map` = 0 AND `c`.`guid` IN (1104777);
DELETE FROM `creature` WHERE `id` = 9697 AND `map` = 0 AND `guid` IN (1104777);
-- Lava Crab (9700): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 9700 AND `c`.`map` = 0 AND `c`.`guid` IN (1104431);
DELETE FROM `creature` WHERE `id` = 9700 AND `map` = 0 AND `guid` IN (1104431);
-- Flamekin Spitter (9776): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 9776 AND `c`.`map` = 0 AND `c`.`guid` IN (159256, 159296);
DELETE FROM `creature` WHERE `id` = 9776 AND `map` = 0 AND `guid` IN (159256, 159296);
-- Flamekin Torcher (9778): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 9778 AND `c`.`map` = 0 AND `c`.`guid` IN (159257, 159374, 159390, 1104848);
DELETE FROM `creature` WHERE `id` = 9778 AND `map` = 0 AND `guid` IN (159257, 159374, 159390, 1104848);
-- Northshire Peasant (11260): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95606680);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 11260 AND `c`.`map` = 0 AND `c`.`guid` IN (9560668);
DELETE FROM `creature` WHERE `id` = 11260 AND `map` = 0 AND `guid` IN (9560668);
-- Coldridge Defender (37177): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 37177 AND `c`.`map` = 0 AND `c`.`guid` IN (145829);
DELETE FROM `creature` WHERE `id` = 37177 AND `map` = 0 AND `guid` IN (145829);
-- Wendigo (40941): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40941 AND `c`.`map` = 0 AND `c`.`guid` IN (147113);
DELETE FROM `creature` WHERE `id` = 40941 AND `map` = 0 AND `guid` IN (147113);
-- Image of Razlo Crushcog (42505): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42505 AND `c`.`map` = 0 AND `c`.`guid` IN (147023);
DELETE FROM `creature` WHERE `id` = 42505 AND `map` = 0 AND `guid` IN (147023);
-- Dragonmaw Worker (43577): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 43577 AND `c`.`map` = 0 AND `c`.`guid` IN (8247355);
DELETE FROM `creature` WHERE `id` = 43577 AND `map` = 0 AND `guid` IN (8247355);
-- Dragonmaw Merchant (43578): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 43578 AND `c`.`map` = 0 AND `c`.`guid` IN (8247321);
DELETE FROM `creature` WHERE `id` = 43578 AND `map` = 0 AND `guid` IN (8247321);
-- Muddied Water Elemental (44011): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 44011 AND `c`.`map` = 0 AND `c`.`guid` IN (8247589);
DELETE FROM `creature` WHERE `id` = 44011 AND `map` = 0 AND `guid` IN (8247589);
-- Silent Shade (44028): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95617730);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 44028 AND `c`.`map` = 0 AND `c`.`guid` IN (9561773);
DELETE FROM `creature` WHERE `id` = 44028 AND `map` = 0 AND `guid` IN (9561773);
-- Highbank Marine (45174): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45174 AND `c`.`map` = 0 AND `c`.`guid` IN (8248981);
DELETE FROM `creature` WHERE `id` = 45174 AND `map` = 0 AND `guid` IN (8248981);
-- Axebite Marine (45175): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45175 AND `c`.`map` = 0 AND `c`.`guid` IN (8248898, 8248906);
DELETE FROM `creature` WHERE `id` = 45175 AND `map` = 0 AND `guid` IN (8248898, 8248906);
-- Forsaken Vanguard (45280): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95621730);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45280 AND `c`.`map` = 0 AND `c`.`guid` IN (9562173);
DELETE FROM `creature` WHERE `id` = 45280 AND `map` = 0 AND `guid` IN (9562173);
-- Worgen Rebel (45292): 3
DELETE FROM `waypoint_data` WHERE `id` IN (95621860, 95621890, 95621900);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45292 AND `c`.`map` = 0 AND `c`.`guid` IN (9562186, 9562189, 9562190);
DELETE FROM `creature` WHERE `id` = 45292 AND `map` = 0 AND `guid` IN (9562186, 9562189, 9562190);
-- Twilight Bonebreaker (45334): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45334 AND `c`.`map` = 0 AND `c`.`guid` IN (8249330, 8249332, 8249336);
DELETE FROM `creature` WHERE `id` = 45334 AND `map` = 0 AND `guid` IN (8249330, 8249332, 8249336);
-- Twilight Captivator (45359): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45359 AND `c`.`map` = 0 AND `c`.`guid` IN (8249302);
DELETE FROM `creature` WHERE `id` = 45359 AND `map` = 0 AND `guid` IN (8249302);
-- Worgen Rusher (45375): 3
DELETE FROM `waypoint_data` WHERE `id` IN (95622330, 95622500, 95622790);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45375 AND `c`.`map` = 0 AND `c`.`guid` IN (9562233, 9562250, 9562279);
DELETE FROM `creature` WHERE `id` = 45375 AND `map` = 0 AND `guid` IN (9562233, 9562250, 9562279);
-- Vermillion Deflector (45568): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45568 AND `c`.`map` = 0 AND `c`.`guid` IN (8248187);
DELETE FROM `creature` WHERE `id` = 45568 AND `map` = 0 AND `guid` IN (8248187);
-- Vermillion Flamelash (45569): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45569 AND `c`.`map` = 0 AND `c`.`guid` IN (8248181, 8248183);
DELETE FROM `creature` WHERE `id` = 45569 AND `map` = 0 AND `guid` IN (8248181, 8248183);
-- Bloodeye Brute (45787): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45787 AND `c`.`map` = 0 AND `c`.`guid` IN (8249539, 8249543);
DELETE FROM `creature` WHERE `id` = 45787 AND `map` = 0 AND `guid` IN (8249539, 8249543);
-- Twilight Wyrmkiller (45788): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45788 AND `c`.`map` = 0 AND `c`.`guid` IN (8249214);
DELETE FROM `creature` WHERE `id` = 45788 AND `map` = 0 AND `guid` IN (8249214);
-- Crushblow Warrior (45798): 9
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45798 AND `c`.`map` = 0 AND `c`.`guid` IN (8251977, 8251983, 8251985, 8252016, 8252026, 8252040, 8252052, 8252053, 8252063);
DELETE FROM `creature` WHERE `id` = 45798 AND `map` = 0 AND `guid` IN (8251977, 8251983, 8251985, 8252016, 8252026, 8252040, 8252052, 8252053, 8252063);
-- Blackscale Raider (45984): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45984 AND `c`.`map` = 0 AND `c`.`guid` IN (8247616);
DELETE FROM `creature` WHERE `id` = 45984 AND `map` = 0 AND `guid` IN (8247616);
-- Victor's Point Gryphon (46088): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46088 AND `c`.`map` = 0 AND `c`.`guid` IN (8252278, 8252283, 8252287);
DELETE FROM `creature` WHERE `id` = 46088 AND `map` = 0 AND `guid` IN (8252278, 8252283, 8252287);
-- Victor's Point Wildhammer (46106): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46106 AND `c`.`map` = 0 AND `c`.`guid` IN (8251024);
DELETE FROM `creature` WHERE `id` = 46106 AND `map` = 0 AND `guid` IN (8251024);
-- Obsidian Pyrewing (46141): 1
DELETE FROM `waypoint_data` WHERE `id` IN (82521440);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46141 AND `c`.`map` = 0 AND `c`.`guid` IN (8252144);
DELETE FROM `creature` WHERE `id` = 46141 AND `map` = 0 AND `guid` IN (8252144);
-- Twilight Vindicator (46203): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46203 AND `c`.`map` = 0 AND `c`.`guid` IN (8250144);
DELETE FROM `creature` WHERE `id` = 46203 AND `map` = 0 AND `guid` IN (8250144);
-- Shaman of the Black (46322): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46322 AND `c`.`map` = 0 AND `c`.`guid` IN (8247948);
DELETE FROM `creature` WHERE `id` = 46322 AND `map` = 0 AND `guid` IN (8247948);
-- Enslaved Inferno (46327): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46327 AND `c`.`map` = 0 AND `c`.`guid` IN (8252316);
DELETE FROM `creature` WHERE `id` = 46327 AND `map` = 0 AND `guid` IN (8252316);
-- Crazed Leper Gnome (46363): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46363 AND `c`.`map` = 0 AND `c`.`guid` IN (146861);
DELETE FROM `creature` WHERE `id` = 46363 AND `map` = 0 AND `guid` IN (146861);
-- Injured Gnome (46447): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46447 AND `c`.`map` = 0 AND `c`.`guid` IN (147001);
DELETE FROM `creature` WHERE `id` = 46447 AND `map` = 0 AND `guid` IN (147001);
-- Shifting Mireglob (46997): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46997 AND `c`.`map` = 0 AND `c`.`guid` IN (150962);
DELETE FROM `creature` WHERE `id` = 46997 AND `map` = 0 AND `guid` IN (150962);
-- Dark Iron Footman (47275): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47275 AND `c`.`map` = 0 AND `c`.`guid` IN (1102933, 1102935);
DELETE FROM `creature` WHERE `id` = 47275 AND `map` = 0 AND `guid` IN (1102933, 1102935);
-- Twilight Guardsman (47394): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47394 AND `c`.`map` = 0 AND `c`.`guid` IN (8249739);
DELETE FROM `creature` WHERE `id` = 47394 AND `map` = 0 AND `guid` IN (8249739);
-- Twilight Sentinel (47406): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47406 AND `c`.`map` = 0 AND `c`.`guid` IN (8249808);
DELETE FROM `creature` WHERE `id` = 47406 AND `map` = 0 AND `guid` IN (8249808);
-- Twilight Spearwarder (47490): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47490 AND `c`.`map` = 0 AND `c`.`guid` IN (8251148);
DELETE FROM `creature` WHERE `id` = 47490 AND `map` = 0 AND `guid` IN (8251148);
-- Axebite Soldier (47494): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47494 AND `c`.`map` = 0 AND `c`.`guid` IN (8250789);
DELETE FROM `creature` WHERE `id` = 47494 AND `map` = 0 AND `guid` IN (8250789);
-- Axebite Soldier (47505): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47505 AND `c`.`map` = 0 AND `c`.`guid` IN (8252070);
DELETE FROM `creature` WHERE `id` = 47505 AND `map` = 0 AND `guid` IN (8252070);
-- Vermillion Slayer (47798): 1
DELETE FROM `waypoint_data` WHERE `id` IN (82502400);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47798 AND `c`.`map` = 0 AND `c`.`guid` IN (8250240);
DELETE FROM `creature` WHERE `id` = 47798 AND `map` = 0 AND `guid` IN (8250240);
-- Fettered Red Whelpling (47814): 1
DELETE FROM `waypoint_data` WHERE `id` IN (110400048);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47814 AND `c`.`map` = 0 AND `c`.`guid` IN (1104469);
DELETE FROM `creature` WHERE `id` = 47814 AND `map` = 0 AND `guid` IN (1104469);
-- Fettered Bronze Whelpling (47822): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47822 AND `c`.`map` = 0 AND `c`.`guid` IN (158531);
DELETE FROM `creature` WHERE `id` = 47822 AND `map` = 0 AND `guid` IN (158531);
-- Smolderthorn Assassin (48119): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 48119 AND `c`.`map` = 0 AND `c`.`guid` IN (1104218, 1104265);
DELETE FROM `creature` WHERE `id` = 48119 AND `map` = 0 AND `guid` IN (1104218, 1104265);
-- Goblin Flamethrower (48153): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 48153 AND `c`.`map` = 0 AND `c`.`guid` IN (158734);
DELETE FROM `creature` WHERE `id` = 48153 AND `map` = 0 AND `guid` IN (158734);
-- Flamefly (48671): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 48671 AND `c`.`map` = 0 AND `c`.`guid` IN (159359);
DELETE FROM `creature` WHERE `id` = 48671 AND `map` = 0 AND `guid` IN (159359);
-- Axebite Infantry (49008): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49008 AND `c`.`map` = 0 AND `c`.`guid` IN (8251364);
DELETE FROM `creature` WHERE `id` = 49008 AND `map` = 0 AND `guid` IN (8251364);
-- Highbank Guardsman (49023): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49023 AND `c`.`map` = 0 AND `c`.`guid` IN (8251437, 8251442, 8251457, 8251461);
DELETE FROM `creature` WHERE `id` = 49023 AND `map` = 0 AND `guid` IN (8251437, 8251442, 8251457, 8251461);
-- Tidebreaker Sailor (49028): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49028 AND `c`.`map` = 0 AND `c`.`guid` IN (8251706, 8251708);
DELETE FROM `creature` WHERE `id` = 49028 AND `map` = 0 AND `guid` IN (8251706, 8251708);
-- Wildhammer Raider (49628): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49628 AND `c`.`map` = 0 AND `c`.`guid` IN (8250998, 8251003, 8251016, 8251017);
DELETE FROM `creature` WHERE `id` = 49628 AND `map` = 0 AND `guid` IN (8250998, 8251003, 8251016, 8251017);
-- Krazzworks Defender (49629): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49629 AND `c`.`map` = 0 AND `c`.`guid` IN (8250620, 8250643, 8250646);
DELETE FROM `creature` WHERE `id` = 49629 AND `map` = 0 AND `guid` IN (8250620, 8250643, 8250646);
-- Wildhammer Stormtalon (49683): 2
DELETE FROM `waypoint_data` WHERE `id` IN (82525560, 82525740);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49683 AND `c`.`map` = 0 AND `c`.`guid` IN (8252556, 8252574);
DELETE FROM `creature` WHERE `id` = 49683 AND `map` = 0 AND `guid` IN (8252556, 8252574);
-- Victor's Point Soldier (50682): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 50682 AND `c`.`map` = 0 AND `c`.`guid` IN (8252344);
DELETE FROM `creature` WHERE `id` = 50682 AND `map` = 0 AND `guid` IN (8252344);
-- Dragonmaw Skyclaw (52038): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 52038 AND `c`.`map` = 0 AND `c`.`guid` IN (8248761);
DELETE FROM `creature` WHERE `id` = 52038 AND `map` = 0 AND `guid` IN (8248761);

-- Map 1
-- Rabbit (721): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 721 AND `c`.`map` = 1 AND `c`.`guid` IN (8268592, 8268596);
DELETE FROM `creature` WHERE `id` = 721 AND `map` = 1 AND `guid` IN (8268592, 8268596);
-- Kolkar Stormer (3273): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 3273 AND `c`.`map` = 1 AND `c`.`guid` IN (148768);
DELETE FROM `creature` WHERE `id` = 3273 AND `map` = 1 AND `guid` IN (148768);
-- Venture Co. Mercenary (3282): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 3282 AND `c`.`map` = 1 AND `c`.`guid` IN (148025);
DELETE FROM `creature` WHERE `id` = 3282 AND `map` = 1 AND `guid` IN (148025);
-- Venture Co. Enforcer (3283): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 3283 AND `c`.`map` = 1 AND `c`.`guid` IN (148120);
DELETE FROM `creature` WHERE `id` = 3283 AND `map` = 1 AND `guid` IN (148120);
-- Burning Blade Reaver (4664): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 4664 AND `c`.`map` = 1 AND `c`.`guid` IN (8289578);
DELETE FROM `creature` WHERE `id` = 4664 AND `map` = 1 AND `guid` IN (8289578);
-- Burning Blade Felsworn (4666): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 4666 AND `c`.`map` = 1 AND `c`.`guid` IN (8287464);
DELETE FROM `creature` WHERE `id` = 4666 AND `map` = 1 AND `guid` IN (8287464);
-- Burning Blade Shadowmage (4667): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 4667 AND `c`.`map` = 1 AND `c`.`guid` IN (8289892);
DELETE FROM `creature` WHERE `id` = 4667 AND `map` = 1 AND `guid` IN (8289892);
-- Scorpashi Snapper (4696): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 4696 AND `c`.`map` = 1 AND `c`.`guid` IN (8289407);
DELETE FROM `creature` WHERE `id` = 4696 AND `map` = 1 AND `guid` IN (8289407);
-- Blackfathom Tide Priestess (4802): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 4802 AND `c`.`map` = 1 AND `c`.`guid` IN (8487085, 8487231);
DELETE FROM `creature` WHERE `id` = 4802 AND `map` = 1 AND `guid` IN (8487085, 8487231);
-- Gordunni Warlock (5240): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 5240 AND `c`.`map` = 1 AND `c`.`guid` IN (8308533);
DELETE FROM `creature` WHERE `id` = 5240 AND `map` = 1 AND `guid` IN (8308533);
-- Tainted Ooze (7092): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7092 AND `c`.`map` = 1 AND `c`.`guid` IN (8328241);
DELETE FROM `creature` WHERE `id` = 7092 AND `map` = 1 AND `guid` IN (8328241);
-- Jadefire Satyr (7105): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7105 AND `c`.`map` = 1 AND `c`.`guid` IN (8328724, 8328729, 8328730, 8328731);
DELETE FROM `creature` WHERE `id` = 7105 AND `map` = 1 AND `guid` IN (8328724, 8328729, 8328730, 8328731);
-- Jadefire Felsworn (7109): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7109 AND `c`.`map` = 1 AND `c`.`guid` IN (8328692, 8328703, 8328712);
DELETE FROM `creature` WHERE `id` = 7109 AND `map` = 1 AND `guid` IN (8328692, 8328703, 8328712);
-- Jaedenar Cultist (7112): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7112 AND `c`.`map` = 1 AND `c`.`guid` IN (8328785);
DELETE FROM `creature` WHERE `id` = 7112 AND `map` = 1 AND `guid` IN (8328785);
-- Jaedenar Darkweaver (7118): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7118 AND `c`.`map` = 1 AND `c`.`guid` IN (8328473, 8328474, 8328476);
DELETE FROM `creature` WHERE `id` = 7118 AND `map` = 1 AND `guid` IN (8328473, 8328474, 8328476);
-- Deadwood Warrior (7153): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7153 AND `c`.`map` = 1 AND `c`.`guid` IN (8328752);
DELETE FROM `creature` WHERE `id` = 7153 AND `map` = 1 AND `guid` IN (8328752);
-- Deadwood Den Watcher (7156): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 7156 AND `c`.`map` = 1 AND `c`.`guid` IN (8328535, 8328542);
DELETE FROM `creature` WHERE `id` = 7156 AND `map` = 1 AND `guid` IN (8328535, 8328542);
-- Angerclaw Bear (8956): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 8956 AND `c`.`map` = 1 AND `c`.`guid` IN (8327728);
DELETE FROM `creature` WHERE `id` = 8956 AND `map` = 1 AND `guid` IN (8327728);
-- Angerclaw Mauler (8958): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 8958 AND `c`.`map` = 1 AND `c`.`guid` IN (8328424, 8328429, 8328434, 8328436);
DELETE FROM `creature` WHERE `id` = 8958 AND `map` = 1 AND `guid` IN (8328424, 8328429, 8328434, 8328436);
-- Felpaw Scavenger (8960): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 8960 AND `c`.`map` = 1 AND `c`.`guid` IN (8328298);
DELETE FROM `creature` WHERE `id` = 8960 AND `map` = 1 AND `guid` IN (8328298);
-- Young Diemetradon (9162): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 9162 AND `c`.`map` = 1 AND `c`.`guid` IN (8368083);
DELETE FROM `creature` WHERE `id` = 9162 AND `map` = 1 AND `guid` IN (8368083);
-- Tainted Rat (10016): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 10016 AND `c`.`map` = 1 AND `c`.`guid` IN (8327450, 8327625, 8327654, 8327669);
DELETE FROM `creature` WHERE `id` = 10016 AND `map` = 1 AND `guid` IN (8327450, 8327625, 8327654, 8327669);
-- Tainted Cockroach (10017): 33
DELETE FROM `waypoint_data` WHERE `id` IN (83271730);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 10017 AND `c`.`map` = 1 AND `c`.`guid` IN (8327112, 8327113, 8327125, 8327126, 8327135, 8327136, 8327140, 8327162, 8327167, 8327171, 8327173, 8327177,
8327183, 8327184, 8327185, 8327186, 8327188, 8327195, 8327196, 8327197, 8327206, 8327207, 8327208, 8327212,
8327214, 8327215, 8327232, 8327236, 8327237, 8327240, 8327242, 8327250, 8327251);
DELETE FROM `creature` WHERE `id` = 10017 AND `map` = 1 AND `guid` IN (8327112, 8327113, 8327125, 8327126, 8327135, 8327136, 8327140, 8327162, 8327167, 8327171, 8327173, 8327177,
8327183, 8327184, 8327185, 8327186, 8327188, 8327195, 8327196, 8327197, 8327206, 8327207, 8327208, 8327212,
8327214, 8327215, 8327232, 8327236, 8327237, 8327240, 8327242, 8327250, 8327251);
-- Hive'Zora Waywatcher (11725): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 11725 AND `c`.`map` = 1 AND `c`.`guid` IN (8348062);
DELETE FROM `creature` WHERE `id` = 11725 AND `map` = 1 AND `guid` IN (8348062);
-- Hive'Zora Wasp (11727): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 11727 AND `c`.`map` = 1 AND `c`.`guid` IN (8347003, 8347004, 8347094, 8347096);
DELETE FROM `creature` WHERE `id` = 11727 AND `map` = 1 AND `guid` IN (8347003, 8347004, 8347094, 8347096);
-- Hive'Zora Hive Sister (11729): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 11729 AND `c`.`map` = 1 AND `c`.`guid` IN (8348346);
DELETE FROM `creature` WHERE `id` = 11729 AND `map` = 1 AND `guid` IN (8348346);
-- Tortured Druid (12178): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 12178 AND `c`.`map` = 1 AND `c`.`guid` IN (8347945);
DELETE FROM `creature` WHERE `id` = 12178 AND `map` = 1 AND `guid` IN (8347945);
-- Tortured Sentinel (12179): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 12179 AND `c`.`map` = 1 AND `c`.`guid` IN (8347341);
DELETE FROM `creature` WHERE `id` = 12179 AND `map` = 1 AND `guid` IN (8347341);
-- Lor'danel Sentinel (32969): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 32969 AND `c`.`map` = 1 AND `c`.`guid` IN (8487238, 8487239, 8487240);
DELETE FROM `creature` WHERE `id` = 32969 AND `map` = 1 AND `guid` IN (8487238, 8487239, 8487240);
-- Ashenvale Skirmisher (33193): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95631940);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 33193 AND `c`.`map` = 1 AND `c`.`guid` IN (9563194);
DELETE FROM `creature` WHERE `id` = 33193 AND `map` = 1 AND `guid` IN (9563194);
-- Shatterspear Raider (34309): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 34309 AND `c`.`map` = 1 AND `c`.`guid` IN (8487248, 8487249);
DELETE FROM `creature` WHERE `id` = 34309 AND `map` = 1 AND `guid` IN (8487248, 8487249);
-- Young Grizzled Thistle Bear (34417): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 34417 AND `c`.`map` = 1 AND `c`.`guid` IN (8487277);
DELETE FROM `creature` WHERE `id` = 34417 AND `map` = 1 AND `guid` IN (8487277);
-- Slitherblade Invader (35605): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 35605 AND `c`.`map` = 1 AND `c`.`guid` IN (8288954, 8288955, 8288957, 8288959);
DELETE FROM `creature` WHERE `id` = 35605 AND `map` = 1 AND `guid` IN (8288954, 8288955, 8288957, 8288959);
-- Blackmaw Shaman (36012): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95634140);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 36012 AND `c`.`map` = 1 AND `c`.`guid` IN (9563414);
DELETE FROM `creature` WHERE `id` = 36012 AND `map` = 1 AND `guid` IN (9563414);
-- Elder Zhevra (37088): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 37088 AND `c`.`map` = 1 AND `c`.`guid` IN (153177);
DELETE FROM `creature` WHERE `id` = 37088 AND `map` = 1 AND `guid` IN (153177);
-- Spitescale Wavethrasher (38300): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38300 AND `c`.`map` = 1 AND `c`.`guid` IN (142620);
DELETE FROM `creature` WHERE `id` = 38300 AND `map` = 1 AND `guid` IN (142620);
-- Darkspear Tribesman (38324): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38324 AND `c`.`map` = 1 AND `c`.`guid` IN (142687);
DELETE FROM `creature` WHERE `id` = 38324 AND `map` = 1 AND `guid` IN (142687);
-- Ironbark Ancient (38902): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38902 AND `c`.`map` = 1 AND `c`.`guid` IN (8269379);
DELETE FROM `creature` WHERE `id` = 38902 AND `map` = 1 AND `guid` IN (8269379);
-- Hyjal Warden (38915): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38915 AND `c`.`map` = 1 AND `c`.`guid` IN (8269306, 8269323);
DELETE FROM `creature` WHERE `id` = 38915 AND `map` = 1 AND `guid` IN (8269306, 8269323);
-- Barrow Deeps Watcher (38934): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38934 AND `c`.`map` = 1 AND `c`.`guid` IN (8269388, 8269396);
DELETE FROM `creature` WHERE `id` = 38934 AND `map` = 1 AND `guid` IN (8269388, 8269396);
-- Twilight Assassin (38951): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38951 AND `c`.`map` = 1 AND `c`.`guid` IN (8269587, 8269589);
DELETE FROM `creature` WHERE `id` = 38951 AND `map` = 1 AND `guid` IN (8269587, 8269589);
-- Immolated Supplicant (39453): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39453 AND `c`.`map` = 1 AND `c`.`guid` IN (8271428);
DELETE FROM `creature` WHERE `id` = 39453 AND `map` = 1 AND `guid` IN (8271428);
-- Goldrinn Defender (39637): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39637 AND `c`.`map` = 1 AND `c`.`guid` IN (8268755);
DELETE FROM `creature` WHERE `id` = 39637 AND `map` = 1 AND `guid` IN (8268755);
-- Twilight Buzzard (39833): 2
DELETE FROM `waypoint_data` WHERE `id` IN (82710450, 82710460);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39833 AND `c`.`map` = 1 AND `c`.`guid` IN (8271045, 8271046);
DELETE FROM `creature` WHERE `id` = 39833 AND `map` = 1 AND `guid` IN (8271045, 8271046);
-- Howling Riftdweller (39844): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39844 AND `c`.`map` = 1 AND `c`.`guid` IN (8268970);
DELETE FROM `creature` WHERE `id` = 39844 AND `map` = 1 AND `guid` IN (8268970);
-- Grove Tender (39931): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39931 AND `c`.`map` = 1 AND `c`.`guid` IN (8268568);
DELETE FROM `creature` WHERE `id` = 39931 AND `map` = 1 AND `guid` IN (8268568);
-- Charbringer (40336): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40336 AND `c`.`map` = 1 AND `c`.`guid` IN (8268475);
DELETE FROM `creature` WHERE `id` = 40336 AND `map` = 1 AND `guid` IN (8268475);
-- Fiery Instructor (40564): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40564 AND `c`.`map` = 1 AND `c`.`guid` IN (8271562);
DELETE FROM `creature` WHERE `id` = 40564 AND `map` = 1 AND `guid` IN (8271562);
-- Wormwing Swifttalon (41028): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 41028 AND `c`.`map` = 1 AND `c`.`guid` IN (8269126);
DELETE FROM `creature` WHERE `id` = 41028 AND `map` = 1 AND `guid` IN (8269126);
-- Molten Tormentor (41565): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 41565 AND `c`.`map` = 1 AND `c`.`guid` IN (8267855);
DELETE FROM `creature` WHERE `id` = 41565 AND `map` = 1 AND `guid` IN (8267855);
-- Muddy Crawfish (42548): 2
DELETE FROM `waypoint_data` WHERE `id` IN (95636290);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42548 AND `c`.`map` = 1 AND `c`.`guid` IN (161658, 9563629);
DELETE FROM `creature` WHERE `id` = 42548 AND `map` = 1 AND `guid` IN (161658, 9563629);
-- Orgrimmar Skyway Peon (44158): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 44158 AND `c`.`map` = 1 AND `c`.`guid` IN (161498);
DELETE FROM `creature` WHERE `id` = 44158 AND `map` = 1 AND `guid` IN (161498);
-- Sunchaser Gazelle (45302): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95636570);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45302 AND `c`.`map` = 1 AND `c`.`guid` IN (9563657);
DELETE FROM `creature` WHERE `id` = 45302 AND `map` = 1 AND `guid` IN (9563657);
-- Lava Surger (46911): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46911 AND `c`.`map` = 1 AND `c`.`guid` IN (8268147);
DELETE FROM `creature` WHERE `id` = 46911 AND `map` = 1 AND `guid` IN (8268147);
-- Bloodvenom Slimeslave (47675): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47675 AND `c`.`map` = 1 AND `c`.`guid` IN (8328557, 8328560, 8328575);
DELETE FROM `creature` WHERE `id` = 47675 AND `map` = 1 AND `guid` IN (8328557, 8328560, 8328575);
-- Whisperwind Healer (48007): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 48007 AND `c`.`map` = 1 AND `c`.`guid` IN (8327873, 8327875, 8327884);
DELETE FROM `creature` WHERE `id` = 48007 AND `map` = 1 AND `guid` IN (8327873, 8327875, 8327884);
-- Talonbranch Wisp (48454): 2
DELETE FROM `waypoint_data` WHERE `id` IN (83280580);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 48454 AND `c`.`map` = 1 AND `c`.`guid` IN (8328058, 8328062);
DELETE FROM `creature` WHERE `id` = 48454 AND `map` = 1 AND `guid` IN (8328058, 8328062);
-- Schnottz Infantryman (48629): 7
DELETE FROM `waypoint_data` WHERE `id` IN (95638080, 95638590, 95638610, 95638620, 95638630, 95638690, 95638830);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 48629 AND `c`.`map` = 1 AND `c`.`guid` IN (9563808, 9563859, 9563861, 9563862, 9563863, 9563869, 9563883);
DELETE FROM `creature` WHERE `id` = 48629 AND `map` = 1 AND `guid` IN (9563808, 9563859, 9563861, 9563862, 9563863, 9563869, 9563883);
-- Coldlurk Creeper (49346): 11
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49346 AND `c`.`map` = 1 AND `c`.`guid` IN (170552, 170557, 170558, 170559, 170563, 170564, 170570, 170652, 170665, 170666, 170668);
DELETE FROM `creature` WHERE `id` = 49346 AND `map` = 1 AND `guid` IN (170552, 170557, 170558, 170559, 170563, 170564, 170570, 170652, 170665, 170666, 170668);
-- Coldlurk Burrower (49347): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49347 AND `c`.`map` = 1 AND `c`.`guid` IN (170555, 170565, 170633, 170659);
DELETE FROM `creature` WHERE `id` = 49347 AND `map` = 1 AND `guid` IN (170555, 170565, 170633, 170659);
-- Horned Lizard (49732): 4
DELETE FROM `waypoint_data` WHERE `id` IN (95640720, 95640830, 95640870, 95640950);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49732 AND `c`.`map` = 1 AND `c`.`guid` IN (9564072, 9564083, 9564087, 9564095);
DELETE FROM `creature` WHERE `id` = 49732 AND `map` = 1 AND `guid` IN (9564072, 9564083, 9564087, 9564095);
-- Dung Beetle (49743): 4
DELETE FROM `waypoint_data` WHERE `id` IN (95641260, 95641450, 95641660);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49743 AND `c`.`map` = 1 AND `c`.`guid` IN (162053, 9564126, 9564145, 9564166);
DELETE FROM `creature` WHERE `id` = 49743 AND `map` = 1 AND `guid` IN (162053, 9564126, 9564145, 9564166);
-- Desert Spider (49835): 2
DELETE FROM `waypoint_data` WHERE `id` IN (95642210, 95642390);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 49835 AND `c`.`map` = 1 AND `c`.`guid` IN (9564221, 9564239);
DELETE FROM `creature` WHERE `id` = 49835 AND `map` = 1 AND `guid` IN (9564221, 9564239);
-- Xorothian Imp (50321): 4
DELETE FROM `waypoint_data` WHERE `id` IN (95642990, 95643000, 95643010, 95643020);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 50321 AND `c`.`map` = 1 AND `c`.`guid` IN (9564299, 9564300, 9564301, 9564302);
DELETE FROM `creature` WHERE `id` = 50321 AND `map` = 1 AND `guid` IN (9564299, 9564300, 9564301, 9564302);
-- Essence of Doubt (53516): 4
DELETE FROM `waypoint_data` WHERE `id` IN (95646510, 95646550, 95646560, 95646570);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53516 AND `c`.`map` = 1 AND `c`.`guid` IN (9564651, 9564655, 9564656, 9564657);
DELETE FROM `creature` WHERE `id` = 53516 AND `map` = 1 AND `guid` IN (9564651, 9564655, 9564656, 9564657);
-- Baby Octopus (53522): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53522 AND `c`.`map` = 1 AND `c`.`guid` IN (8467037);
DELETE FROM `creature` WHERE `id` = 53522 AND `map` = 1 AND `guid` IN (8467037);
-- Spooks (54113): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 54113 AND `c`.`map` = 1 AND `c`.`guid` IN (161601);
DELETE FROM `creature` WHERE `id` = 54113 AND `map` = 1 AND `guid` IN (161601);

-- Map 229
-- Spirestone Reaver (9200): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 9200 AND `c`.`map` = 229 AND `c`.`guid` IN (9692165);
DELETE FROM `creature` WHERE `id` = 9200 AND `map` = 229 AND `guid` IN (9692165);

-- Map 230
-- Anvilrage Reservist (8901): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95647110);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 8901 AND `c`.`map` = 230 AND `c`.`guid` IN (9564711);
DELETE FROM `creature` WHERE `id` = 8901 AND `map` = 230 AND `guid` IN (9564711);

-- Map 329
-- Spectral Citizen (10384): 1
DELETE FROM `waypoint_data` WHERE `id` IN (84470610);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 10384 AND `c`.`map` = 329 AND `c`.`guid` IN (8447061);
DELETE FROM `creature` WHERE `id` = 10384 AND `map` = 329 AND `guid` IN (8447061);

-- Map 429
-- Residual Monstrosity (11484): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 11484 AND `c`.`map` = 429 AND `c`.`guid` IN (9692447);
DELETE FROM `creature` WHERE `id` = 11484 AND `map` = 429 AND `guid` IN (9692447);
-- Whip Lasher (13022): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 13022 AND `c`.`map` = 429 AND `c`.`guid` IN (9692492, 9692505, 9692534, 9692535, 9692550);
DELETE FROM `creature` WHERE `id` = 13022 AND `map` = 429 AND `guid` IN (9692492, 9692505, 9692534, 9692535, 9692550);
-- Gordok Mastiff (13036): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 13036 AND `c`.`map` = 429 AND `c`.`guid` IN (9692594, 9692595, 9692613);
DELETE FROM `creature` WHERE `id` = 13036 AND `map` = 429 AND `guid` IN (9692594, 9692595, 9692613);
-- Death Lash (13285): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 13285 AND `c`.`map` = 429 AND `c`.`guid` IN (9692680);
DELETE FROM `creature` WHERE `id` = 13285 AND `map` = 429 AND `guid` IN (9692680);

-- Map 509
-- Hive'Zara Wasp (15325): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 15325 AND `c`.`map` = 509 AND `c`.`guid` IN (9691132);
DELETE FROM `creature` WHERE `id` = 15325 AND `map` = 509 AND `guid` IN (9691132);

-- Map 530
-- Darkspear Axe Thrower (18970): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 18970 AND `c`.`map` = 530 AND `c`.`guid` IN (68124);
DELETE FROM `creature` WHERE `id` = 18970 AND `map` = 530 AND `guid` IN (68124);

-- Map 547
-- Wastewalker Captive (18206): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 18206 AND `c`.`map` = 547 AND `c`.`guid` IN (9687051);
DELETE FROM `creature` WHERE `id` = 18206 AND `map` = 547 AND `guid` IN (9687051);

-- Map 552
-- Protean Horror (20865): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 20865 AND `c`.`map` = 552 AND `c`.`guid` IN (9687603);
DELETE FROM `creature` WHERE `id` = 20865 AND `map` = 552 AND `guid` IN (9687603);
-- Defender Corpse (21303): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 21303 AND `c`.`map` = 552 AND `c`.`guid` IN (9687616);
DELETE FROM `creature` WHERE `id` = 21303 AND `map` = 552 AND `guid` IN (9687616);

-- Map 568
-- Amani'shi Savage (23889): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 23889 AND `c`.`map` = 568 AND `c`.`guid` IN (220917, 220923);
DELETE FROM `creature` WHERE `id` = 23889 AND `map` = 568 AND `guid` IN (220917, 220923);
-- Forest Frog (24396): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 24396 AND `c`.`map` = 568 AND `c`.`guid` IN (9507562, 9507569);
DELETE FROM `creature` WHERE `id` = 24396 AND `map` = 568 AND `guid` IN (9507562, 9507569);
-- Soaring Eagle (24858): 6
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 24858 AND `c`.`map` = 568 AND `c`.`guid` IN (221135, 221138, 221140, 221142, 221143, 221144);
DELETE FROM `creature` WHERE `id` = 24858 AND `map` = 568 AND `guid` IN (221135, 221138, 221140, 221142, 221143, 221144);

-- Map 609
-- Tirisfal Crusader (29103): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 29103 AND `c`.`map` = 609 AND `c`.`guid` IN (130789);
DELETE FROM `creature` WHERE `id` = 29103 AND `map` = 609 AND `guid` IN (130789);

-- Map 643
-- Deep Murloc Hunter (40579): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40579 AND `c`.`map` = 643 AND `c`.`guid` IN (9658019, 9658020);
DELETE FROM `creature` WHERE `id` = 40579 AND `map` = 643 AND `guid` IN (9658019, 9658020);

-- Map 646
-- Fungal Behemoth (42475): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95655540);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42475 AND `c`.`map` = 646 AND `c`.`guid` IN (9565554);
DELETE FROM `creature` WHERE `id` = 42475 AND `map` = 646 AND `guid` IN (9565554);
-- Stone Bat (42523): 8
DELETE FROM `waypoint_data` WHERE `id` IN (95655640, 95655650, 95655660, 95655670, 95655680, 95655750, 95655810, 95655900);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42523 AND `c`.`map` = 646 AND `c`.`guid` IN (9565564, 9565565, 9565566, 9565567, 9565568, 9565575, 9565581, 9565590);
DELETE FROM `creature` WHERE `id` = 42523 AND `map` = 646 AND `guid` IN (9565564, 9565565, 9565566, 9565567, 9565568, 9565575, 9565581, 9565590);
-- Verlok Grubthumper (43367): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95656110);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 43367 AND `c`.`map` = 646 AND `c`.`guid` IN (9565611);
DELETE FROM `creature` WHERE `id` = 43367 AND `map` = 646 AND `guid` IN (9565611);
-- Fungal Terror (43954): 1
DELETE FROM `waypoint_data` WHERE `id` IN (2301270);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 43954 AND `c`.`map` = 646 AND `c`.`guid` IN (230127);
DELETE FROM `creature` WHERE `id` = 43954 AND `map` = 646 AND `guid` IN (230127);

-- Map 648
-- Rat (4075): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 4075 AND `c`.`map` = 648 AND `c`.`guid` IN (8186726);
DELETE FROM `creature` WHERE `id` = 4075 AND `map` = 648 AND `guid` IN (8186726);
-- Shore Crab (6827): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 6827 AND `c`.`map` = 648 AND `c`.`guid` IN (8185080, 8185082);
DELETE FROM `creature` WHERE `id` = 6827 AND `map` = 648 AND `guid` IN (8185080, 8185082);
-- Kezan Citizen (35075): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 35075 AND `c`.`map` = 648 AND `c`.`guid` IN (222971);
DELETE FROM `creature` WHERE `id` = 35075 AND `map` = 648 AND `guid` IN (222971);
-- Smart Mining Monkey (35812): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 35812 AND `c`.`map` = 648 AND `c`.`guid` IN (8186485);
DELETE FROM `creature` WHERE `id` = 35812 AND `map` = 648 AND `guid` IN (8186485);
-- SI:7 Operative (36103): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 36103 AND `c`.`map` = 648 AND `c`.`guid` IN (8184744);
DELETE FROM `creature` WHERE `id` = 36103 AND `map` = 648 AND `guid` IN (8184744);
-- Island Turtle (36721): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 36721 AND `c`.`map` = 648 AND `c`.`guid` IN (8186090);
DELETE FROM `creature` WHERE `id` = 36721 AND `map` = 648 AND `guid` IN (8186090);
-- Wild Clucker (38111): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38111 AND `c`.`map` = 648 AND `c`.`guid` IN (8185459, 8185835, 8187585);
DELETE FROM `creature` WHERE `id` = 38111 AND `map` = 648 AND `guid` IN (8185459, 8185835, 8187585);
-- Spiny Raptor (38187): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38187 AND `c`.`map` = 648 AND `c`.`guid` IN (8185728);
DELETE FROM `creature` WHERE `id` = 38187 AND `map` = 648 AND `guid` IN (8185728);
-- Oomlot Warrior (38531): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38531 AND `c`.`map` = 648 AND `c`.`guid` IN (8185763, 8185815, 8187104, 8187196, 8187325);
DELETE FROM `creature` WHERE `id` = 38531 AND `map` = 648 AND `guid` IN (8185763, 8185815, 8187104, 8187196, 8187325);
-- Goblin Zombie (38753): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38753 AND `c`.`map` = 648 AND `c`.`guid` IN (8187619, 8187666, 8187989, 8187999);
DELETE FROM `creature` WHERE `id` = 38753 AND `map` = 648 AND `guid` IN (8187619, 8187666, 8187989, 8187999);
-- Alliance Paratrooper (39069): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39069 AND `c`.`map` = 648 AND `c`.`guid` IN (8188357);
DELETE FROM `creature` WHERE `id` = 39069 AND `map` = 648 AND `guid` IN (8188357);
-- Brute Overseer (39193): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 39193 AND `c`.`map` = 648 AND `c`.`guid` IN (8188608);
DELETE FROM `creature` WHERE `id` = 39193 AND `map` = 648 AND `guid` IN (8188608);
-- Jungle Panther (40064): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40064 AND `c`.`map` = 648 AND `c`.`guid` IN (8187506);
DELETE FROM `creature` WHERE `id` = 40064 AND `map` = 648 AND `guid` IN (8187506);

-- Map 654
-- Rampaging Worgen (34884): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 34884 AND `c`.`map` = 654 AND `c`.`guid` IN (236769, 236779, 236787);
DELETE FROM `creature` WHERE `id` = 34884 AND `map` = 654 AND `guid` IN (236769, 236779, 236787);
-- Gilneas City Guard (34916): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 34916 AND `c`.`map` = 654 AND `c`.`guid` IN (236742, 236753, 236756);
DELETE FROM `creature` WHERE `id` = 34916 AND `map` = 654 AND `guid` IN (236742, 236753, 236756);
-- Bloodfang Worgen (35118): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 35118 AND `c`.`map` = 654 AND `c`.`guid` IN (236625, 236627, 236660, 236667, 236691);
DELETE FROM `creature` WHERE `id` = 35118 AND `map` = 654 AND `guid` IN (236625, 236627, 236660, 236667, 236691);
-- Wolfmaw Outrider (37938): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 37938 AND `c`.`map` = 654 AND `c`.`guid` IN (9390107, 9390119);
DELETE FROM `creature` WHERE `id` = 37938 AND `map` = 654 AND `guid` IN (9390107, 9390119);

-- Map 657
-- Skyfall Star (45932): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 45932 AND `c`.`map` = 657 AND `c`.`guid` IN (9662049);
DELETE FROM `creature` WHERE `id` = 45932 AND `map` = 657 AND `guid` IN (9662049);

-- Map 720
-- Kindleworm (54277): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 54277 AND `c`.`map` = 720 AND `c`.`guid` IN (9683152);
DELETE FROM `creature` WHERE `id` = 54277 AND `map` = 720 AND `guid` IN (9683152);

-- Map 725
-- Rock Borer (42845): 2
DELETE FROM `waypoint_data` WHERE `id` IN (95658380, 95658400);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42845 AND `c`.`map` = 725 AND `c`.`guid` IN (9565838, 9565840);
DELETE FROM `creature` WHERE `id` = 42845 AND `map` = 725 AND `guid` IN (9565838, 9565840);

-- Map 732
-- Imprisoned Imp (47549): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47549 AND `c`.`map` = 732 AND `c`.`guid` IN (8427046, 8427047, 8427057);
DELETE FROM `creature` WHERE `id` = 47549 AND `map` = 732 AND `guid` IN (8427046, 8427047, 8427057);
-- Suspicious Villager (47657): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47657 AND `c`.`map` = 732 AND `c`.`guid` IN (5000);
DELETE FROM `creature` WHERE `id` = 47657 AND `map` = 732 AND `guid` IN (5000);

-- Map 859
-- Gurubashi Worker (52089): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 52089 AND `c`.`map` = 859 AND `c`.`guid` IN (9507005, 9507006);
DELETE FROM `creature` WHERE `id` = 52089 AND `map` = 859 AND `guid` IN (9507005, 9507006);
-- Venomtip Needler (52379): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 52379 AND `c`.`map` = 859 AND `c`.`guid` IN (9507029);
DELETE FROM `creature` WHERE `id` = 52379 AND `map` = 859 AND `guid` IN (9507029);
-- Shredtooth Frenzy (52417): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 52417 AND `c`.`map` = 859 AND `c`.`guid` IN (9507088);
DELETE FROM `creature` WHERE `id` = 52417 AND `map` = 859 AND `guid` IN (9507088);

-- Map 861
-- Flamewaker Centurion (53308): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53308 AND `c`.`map` = 861 AND `c`.`guid` IN (8411755);
DELETE FROM `creature` WHERE `id` = 53308 AND `map` = 861 AND `guid` IN (8411755);
-- Cinderweb Skitterer (53477): 3
DELETE FROM `waypoint_data` WHERE `id` IN (84117750, 84117850);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53477 AND `c`.`map` = 861 AND `c`.`guid` IN (8411775, 8411785, 8411840);
DELETE FROM `creature` WHERE `id` = 53477 AND `map` = 861 AND `guid` IN (8411775, 8411785, 8411840);
-- Cinderweb Matriarch (53479): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53479 AND `c`.`map` = 861 AND `c`.`guid` IN (8411844);
DELETE FROM `creature` WHERE `id` = 53479 AND `map` = 861 AND `guid` IN (8411844);

-- Spawns standing exactly on an identical one, on maps TDB 4.4.2 does not cover.

-- Map 0
-- Zin'jatar Raider (40759): 4
DELETE FROM `waypoint_data` WHERE `id` IN (95608580, 95608600, 95608610, 95608620);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40759 AND `c`.`map` = 0 AND `c`.`guid` IN (9560858, 9560860, 9560861, 9560862);
DELETE FROM `creature` WHERE `id` = 40759 AND `map` = 0 AND `guid` IN (9560858, 9560860, 9560861, 9560862);
-- Zin'jatar Raider (40782): 6
DELETE FROM `waypoint_data` WHERE `id` IN (95608780, 95608820, 95608830, 95608850, 95608910, 95608920);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 40782 AND `c`.`map` = 0 AND `c`.`guid` IN (9560878, 9560882, 9560883, 9560885, 9560891, 9560892);
DELETE FROM `creature` WHERE `id` = 40782 AND `map` = 0 AND `guid` IN (9560878, 9560882, 9560883, 9560885, 9560891, 9560892);
-- Rockpool Murloc (41357): 3
DELETE FROM `waypoint_data` WHERE `id` IN (95611420, 95611500, 95611790);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 41357 AND `c`.`map` = 0 AND `c`.`guid` IN (9561142, 9561150, 9561179);
DELETE FROM `creature` WHERE `id` = 41357 AND `map` = 0 AND `guid` IN (9561142, 9561150, 9561179);
-- Rockpool Tadpole (41358): 2
DELETE FROM `waypoint_data` WHERE `id` IN (95612610, 95612890);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 41358 AND `c`.`map` = 0 AND `c`.`guid` IN (9561261, 9561289);
DELETE FROM `creature` WHERE `id` = 41358 AND `map` = 0 AND `guid` IN (9561261, 9561289);
-- Kvaldir Sandterror (41451): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95614190);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 41451 AND `c`.`map` = 0 AND `c`.`guid` IN (9561419);
DELETE FROM `creature` WHERE `id` = 41451 AND `map` = 0 AND `guid` IN (9561419);
-- Kvaldir Bonesnapper (42057): 2
DELETE FROM `waypoint_data` WHERE `id` IN (95615060, 95615070);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42057 AND `c`.`map` = 0 AND `c`.`guid` IN (9561506, 9561507);
DELETE FROM `creature` WHERE `id` = 42057 AND `map` = 0 AND `guid` IN (9561506, 9561507);
-- Faceless Shadoweaver (43475): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95617170);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 43475 AND `c`.`map` = 0 AND `c`.`guid` IN (9561717);
DELETE FROM `creature` WHERE `id` = 43475 AND `map` = 0 AND `guid` IN (9561717);
-- Faceless Mauler (43476): 2
DELETE FROM `waypoint_data` WHERE `id` IN (95617250, 95617380);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 43476 AND `c`.`map` = 0 AND `c`.`guid` IN (9561725, 9561738);
DELETE FROM `creature` WHERE `id` = 43476 AND `map` = 0 AND `guid` IN (9561725, 9561738);
-- Stickbone Berserker (44329): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95618510);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 44329 AND `c`.`map` = 0 AND `c`.`guid` IN (9561851);
DELETE FROM `creature` WHERE `id` = 44329 AND `map` = 0 AND `guid` IN (9561851);
-- Idra'kess Harpooner (44421): 3
DELETE FROM `waypoint_data` WHERE `id` IN (95618920, 95618980, 95619300);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 44421 AND `c`.`map` = 0 AND `c`.`guid` IN (9561892, 9561898, 9561930);
DELETE FROM `creature` WHERE `id` = 44421 AND `map` = 0 AND `guid` IN (9561892, 9561898, 9561930);
-- Sira'kess Tide Priestess (44422): 2
DELETE FROM `waypoint_data` WHERE `id` IN (95619490, 95619570);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 44422 AND `c`.`map` = 0 AND `c`.`guid` IN (9561949, 9561957);
DELETE FROM `creature` WHERE `id` = 44422 AND `map` = 0 AND `guid` IN (9561949, 9561957);
-- Stonard Ogre (46765): 3
DELETE FROM `waypoint_data` WHERE `id` IN (95624890, 95624910, 95625070);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 46765 AND `c`.`map` = 0 AND `c`.`guid` IN (9562489, 9562491, 9562507);
DELETE FROM `creature` WHERE `id` = 46765 AND `map` = 0 AND `guid` IN (9562489, 9562491, 9562507);
-- Blood of Iso'rath (48243): 1
DELETE FROM `waypoint_data` WHERE `id` IN (82494590);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 48243 AND `c`.`map` = 0 AND `c`.`guid` IN (8249459);
DELETE FROM `creature` WHERE `id` = 48243 AND `map` = 0 AND `guid` IN (8249459);
-- Obsidian Hatchling (50540): 13
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 50540 AND `c`.`map` = 0 AND `c`.`guid` IN (8251304, 8251326, 8251327, 8251328, 8251329, 8251330, 8251331, 8251350, 8251351, 8251352, 8251353, 8251354,
8251355);
DELETE FROM `creature` WHERE `id` = 50540 AND `map` = 0 AND `guid` IN (8251304, 8251326, 8251327, 8251328, 8251329, 8251330, 8251331, 8251350, 8251351, 8251352, 8251353, 8251354,
8251355);

-- Map 1
-- Nijel's Point Defender (35506): 12
DELETE FROM `waypoint_data` WHERE `id` IN (82903570, 82903580, 82903640, 82904070, 82904170, 82904230);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 35506 AND `c`.`map` = 1 AND `c`.`guid` IN (8290357, 8290358, 8290364, 8290382, 8290389, 8290392, 8290400, 8290402, 8290407, 8290414, 8290417, 8290423);
DELETE FROM `creature` WHERE `id` = 35506 AND `map` = 1 AND `guid` IN (8290357, 8290358, 8290364, 8290382, 8290389, 8290392, 8290400, 8290402, 8290407, 8290414, 8290417, 8290423);
-- Gnomish Flying Machine (42016): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95636000);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42016 AND `c`.`map` = 1 AND `c`.`guid` IN (9563600);
DELETE FROM `creature` WHERE `id` = 42016 AND `map` = 1 AND `guid` IN (9563600);
-- Schnottz Rifleman (47067): 1
DELETE FROM `waypoint_data` WHERE `id` IN (95637510);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 47067 AND `c`.`map` = 1 AND `c`.`guid` IN (9563751);
DELETE FROM `creature` WHERE `id` = 47067 AND `map` = 1 AND `guid` IN (9563751);
-- Alpine Songbird (52595): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 52595 AND `c`.`map` = 1 AND `c`.`guid` IN (8270344);
DELETE FROM `creature` WHERE `id` = 52595 AND `map` = 1 AND `guid` IN (8270344);

-- Map 109
-- Atal'ai Deathwalker's Spirit (8317): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 8317 AND `c`.`map` = 109 AND `c`.`guid` IN (9687336);
DELETE FROM `creature` WHERE `id` = 8317 AND `map` = 109 AND `guid` IN (9687336);

-- Map 229
-- Rookery Guardian (10258): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 10258 AND `c`.`map` = 229 AND `c`.`guid` IN (9692187);
DELETE FROM `creature` WHERE `id` = 10258 AND `map` = 229 AND `guid` IN (9692187);
-- Rookery Hatcher (10683): 2
DELETE FROM `waypoint_data` WHERE `id` IN (95646990, 95647000);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 10683 AND `c`.`map` = 229 AND `c`.`guid` IN (9564699, 9564700);
DELETE FROM `creature` WHERE `id` = 10683 AND `map` = 229 AND `guid` IN (9564699, 9564700);

-- Map 329
-- Broken Cadaver (10383): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 10383 AND `c`.`map` = 329 AND `c`.`guid` IN (8447098);
DELETE FROM `creature` WHERE `id` = 10383 AND `map` = 329 AND `guid` IN (8447098);
-- Plagued Rat (10441): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 10441 AND `c`.`map` = 329 AND `c`.`guid` IN (8447138, 8447139);
DELETE FROM `creature` WHERE `id` = 10441 AND `map` = 329 AND `guid` IN (8447138, 8447139);
-- Plagued Insect (10461): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 10461 AND `c`.`map` = 329 AND `c`.`guid` IN (8447242);
DELETE FROM `creature` WHERE `id` = 10461 AND `map` = 329 AND `guid` IN (8447242);
-- Plague Ghoul (42975): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 42975 AND `c`.`map` = 329 AND `c`.`guid` IN (8447029);
DELETE FROM `creature` WHERE `id` = 42975 AND `map` = 329 AND `guid` IN (8447029);

-- Map 369
-- Basking Shark (5186): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 5186 AND `c`.`map` = 369 AND `c`.`guid` IN (34120);
DELETE FROM `creature` WHERE `id` = 5186 AND `map` = 369 AND `guid` IN (34120);

-- Map 530
-- Cursed Scarab (21306): 4
DELETE FROM `waypoint_data` WHERE `id` IN (95649730, 95649740, 95649850, 95649870);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 21306 AND `c`.`map` = 530 AND `c`.`guid` IN (9564973, 9564974, 9564985, 9564987);
DELETE FROM `creature` WHERE `id` = 21306 AND `map` = 530 AND `guid` IN (9564973, 9564974, 9564985, 9564987);
-- Wood Mite (22419): 6
DELETE FROM `waypoint_data` WHERE `id` IN (95650140, 95650190, 95650240, 95650250, 95650280, 95650290);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 22419 AND `c`.`map` = 530 AND `c`.`guid` IN (9565014, 9565019, 9565024, 9565025, 9565028, 9565029);
DELETE FROM `creature` WHERE `id` = 22419 AND `map` = 530 AND `guid` IN (9565014, 9565019, 9565024, 9565025, 9565028, 9565029);

-- Map 648
-- Goblin Zombie (38815): 13
DELETE FROM `waypoint_data` WHERE `id` IN (95657750, 95657770, 95657810, 95657920, 95657950, 95658000, 95658020, 95658030, 95658040, 95658050, 95658090, 95658100,
95658110);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 38815 AND `c`.`map` = 648 AND `c`.`guid` IN (9565775, 9565777, 9565781, 9565792, 9565795, 9565800, 9565802, 9565803, 9565804, 9565805, 9565809, 9565810,
9565811);
DELETE FROM `creature` WHERE `id` = 38815 AND `map` = 648 AND `guid` IN (9565775, 9565777, 9565781, 9565792, 9565795, 9565800, 9565802, 9565803, 9565804, 9565805, 9565809, 9565810,
9565811);

-- Map 720
-- Descend (53361): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53361 AND `c`.`map` = 720 AND `c`.`guid` IN (9683079, 9683092);
DELETE FROM `creature` WHERE `id` = 53361 AND `map` = 720 AND `guid` IN (9683079, 9683092);
-- Unstable Pyrelord (53630): 10
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53630 AND `c`.`map` = 720 AND `c`.`guid` IN (9683102, 9683103, 9683104, 9683105, 9683106, 9683107, 9683108, 9683109, 9683110, 9683111);
DELETE FROM `creature` WHERE `id` = 53630 AND `map` = 720 AND `guid` IN (9683102, 9683103, 9683104, 9683105, 9683106, 9683107, 9683108, 9683109, 9683110, 9683111);

-- Map 860
-- Pangolin (53705): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53705 AND `c`.`map` = 860 AND `c`.`guid` IN (226062);
DELETE FROM `creature` WHERE `id` = 53705 AND `map` = 860 AND `guid` IN (226062);
-- Pei-Wu Tiger Cub (56174): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 56174 AND `c`.`map` = 860 AND `c`.`guid` IN (226080);
DELETE FROM `creature` WHERE `id` = 56174 AND `map` = 860 AND `guid` IN (226080);
-- Skyseeker Sailor (56362): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 56362 AND `c`.`map` = 860 AND `c`.`guid` IN (225984, 225996);
DELETE FROM `creature` WHERE `id` = 56362 AND `map` = 860 AND `guid` IN (225984, 225996);

-- Map 861
-- Hyjal Defender (53411): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53411 AND `c`.`map` = 861 AND `c`.`guid` IN (8407195);
DELETE FROM `creature` WHERE `id` = 53411 AND `map` = 861 AND `guid` IN (8407195);
-- Hyjal Druid (53412): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53412 AND `c`.`map` = 861 AND `c`.`guid` IN (8407205);
DELETE FROM `creature` WHERE `id` = 53412 AND `map` = 861 AND `guid` IN (8407205);
-- Cinderweb Broodling (53753): 5
DELETE FROM `waypoint_data` WHERE `id` IN (84119960);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53753 AND `c`.`map` = 861 AND `c`.`guid` IN (8411996, 8412011, 8412015, 8412020, 8412023);
DELETE FROM `creature` WHERE `id` = 53753 AND `map` = 861 AND `guid` IN (8411996, 8412011, 8412015, 8412020, 8412023);
-- Seed of Fury (53928): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 53928 AND `c`.`map` = 861 AND `c`.`guid` IN (8407031, 8407049);
DELETE FROM `creature` WHERE `id` = 53928 AND `map` = 861 AND `guid` IN (8407031, 8407049);

-- Map 870
-- Greenwood Thief (54930): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 54930 AND `c`.`map` = 870 AND `c`.`guid` IN (8163515, 8163520);
DELETE FROM `creature` WHERE `id` = 54930 AND `map` = 870 AND `guid` IN (8163515, 8163520);
-- Lingering Doubt (57327): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 57327 AND `c`.`map` = 870 AND `c`.`guid` IN (8168365);
DELETE FROM `creature` WHERE `id` = 57327 AND `map` = 870 AND `guid` IN (8168365);
-- Stout Shaghorn (59139): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 59139 AND `c`.`map` = 870 AND `c`.`guid` IN (8161340, 8161405, 8161408);
DELETE FROM `creature` WHERE `id` = 59139 AND `map` = 870 AND `guid` IN (8161340, 8161405, 8161408);
-- Spider Mite (59488): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 59488 AND `c`.`map` = 870 AND `c`.`guid` IN (9504391);
DELETE FROM `creature` WHERE `id` = 59488 AND `map` = 870 AND `guid` IN (9504391);
-- Cattail Crab (59511): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 59511 AND `c`.`map` = 870 AND `c`.`guid` IN (8159682);
DELETE FROM `creature` WHERE `id` = 59511 AND `map` = 870 AND `guid` IN (8159682);
-- Sha-Infested Yaungol (60164): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 60164 AND `c`.`map` = 870 AND `c`.`guid` IN (8169453);
DELETE FROM `creature` WHERE `id` = 60164 AND `map` = 870 AND `guid` IN (8169453);
-- Scrawny Carp (60355): 9
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 60355 AND `c`.`map` = 870 AND `c`.`guid` IN (8182251, 8182268, 8182284, 8182305, 8182306, 8182329, 8182437, 8182452, 8182456);
DELETE FROM `creature` WHERE `id` = 60355 AND `map` = 870 AND `guid` IN (8182251, 8182268, 8182284, 8182305, 8182306, 8182329, 8182437, 8182452, 8182456);
-- Small Swamp Rodent (60758): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 60758 AND `c`.`map` = 870 AND `c`.`guid` IN (8174854, 8174855);
DELETE FROM `creature` WHERE `id` = 60758 AND `map` = 870 AND `guid` IN (8174854, 8174855);
-- Dreadspinner Hatchling (62143): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 62143 AND `c`.`map` = 870 AND `c`.`guid` IN (8176467);
DELETE FROM `creature` WHERE `id` = 62143 AND `map` = 870 AND `guid` IN (8176467);
-- Gai-Cho Gatewatcher (62568): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 62568 AND `c`.`map` = 870 AND `c`.`guid` IN (9624569);
DELETE FROM `creature` WHERE `id` = 62568 AND `map` = 870 AND `guid` IN (9624569);
-- Bandicoon Kit (63064): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 63064 AND `c`.`map` = 870 AND `c`.`guid` IN (8161832);
DELETE FROM `creature` WHERE `id` = 63064 AND `map` = 870 AND `guid` IN (8161832);
-- Luyu Moth (63289): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 63289 AND `c`.`map` = 870 AND `c`.`guid` IN (8180229);
DELETE FROM `creature` WHERE `id` = 63289 AND `map` = 870 AND `guid` IN (8180229);
-- Sea Monarch (63470): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 63470 AND `c`.`map` = 870 AND `c`.`guid` IN (9618206);
DELETE FROM `creature` WHERE `id` = 63470 AND `map` = 870 AND `guid` IN (9618206);
-- Tolai Hare Pup (63558): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 63558 AND `c`.`map` = 870 AND `c`.`guid` IN (8169260, 8171139);
DELETE FROM `creature` WHERE `id` = 63558 AND `map` = 870 AND `guid` IN (8169260, 8171139);
-- Dread Scarab (63587): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 63587 AND `c`.`map` = 870 AND `c`.`guid` IN (8178339);
DELETE FROM `creature` WHERE `id` = 63587 AND `map` = 870 AND `guid` IN (8178339);
-- Sra'thik Drone (63677): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 63677 AND `c`.`map` = 870 AND `c`.`guid` IN (8172498);
DELETE FROM `creature` WHERE `id` = 63677 AND `map` = 870 AND `guid` IN (8172498);
-- Sra'thik Mutilator (63678): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 63678 AND `c`.`map` = 870 AND `c`.`guid` IN (8172460);
DELETE FROM `creature` WHERE `id` = 63678 AND `map` = 870 AND `guid` IN (8172460);
-- Krik'thik Swarmer (63973): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 63973 AND `c`.`map` = 870 AND `c`.`guid` IN (8176769);
DELETE FROM `creature` WHERE `id` = 63973 AND `map` = 870 AND `guid` IN (8176769);
-- Saltscale Carp (64345): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 64345 AND `c`.`map` = 870 AND `c`.`guid` IN (8163939);
DELETE FROM `creature` WHERE `id` = 64345 AND `map` = 870 AND `guid` IN (8163939);
-- Bandicoon Kit (64783): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 64783 AND `c`.`map` = 870 AND `c`.`guid` IN (8160262);
DELETE FROM `creature` WHERE `id` = 64783 AND `map` = 870 AND `guid` IN (8160262);
-- Tolai Hare Pup (64796): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 64796 AND `c`.`map` = 870 AND `c`.`guid` IN (8169274, 8171149);
DELETE FROM `creature` WHERE `id` = 64796 AND `map` = 870 AND `guid` IN (8169274, 8171149);
-- Yakrat (64802): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 64802 AND `c`.`map` = 870 AND `c`.`guid` IN (8174900);
DELETE FROM `creature` WHERE `id` = 64802 AND `map` = 870 AND `guid` IN (8174900);
-- Widowspawn (65658): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 65658 AND `c`.`map` = 870 AND `c`.`guid` IN (8164624, 8227221, 8227243);
DELETE FROM `creature` WHERE `id` = 65658 AND `map` = 870 AND `guid` IN (8164624, 8227221, 8227243);
-- Siftworm (65711): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 65711 AND `c`.`map` = 870 AND `c`.`guid` IN (8164728, 8164820, 8164839);
DELETE FROM `creature` WHERE `id` = 65711 AND `map` = 870 AND `guid` IN (8164728, 8164820, 8164839);
-- Sun-Touched Flutterwing (65760): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 65760 AND `c`.`map` = 870 AND `c`.`guid` IN (8160121);
DELETE FROM `creature` WHERE `id` = 65760 AND `map` = 870 AND `guid` IN (8160121);
-- Muck Sifter (65790): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 65790 AND `c`.`map` = 870 AND `c`.`guid` IN (8179210, 8179211);
DELETE FROM `creature` WHERE `id` = 65790 AND `map` = 870 AND `guid` IN (8179210, 8179211);
-- Strongarm Lieutenant (65905): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 65905 AND `c`.`map` = 870 AND `c`.`guid` IN (8227774);
DELETE FROM `creature` WHERE `id` = 65905 AND `map` = 870 AND `guid` IN (8227774);
-- Tiny Mutated Silkmoth (65984): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 65984 AND `c`.`map` = 870 AND `c`.`guid` IN (8158984);
DELETE FROM `creature` WHERE `id` = 65984 AND `map` = 870 AND `guid` IN (8158984);
-- Waste Scavenger (66194): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 66194 AND `c`.`map` = 870 AND `c`.`guid` IN (8177429);
DELETE FROM `creature` WHERE `id` = 66194 AND `map` = 870 AND `guid` IN (8177429);
-- Wild Imp (66278): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 66278 AND `c`.`map` = 870 AND `c`.`guid` IN (8166273, 8166276, 8166292, 8166293);
DELETE FROM `creature` WHERE `id` = 66278 AND `map` = 870 AND `guid` IN (8166273, 8166276, 8166292, 8166293);
-- Sha Haunt (66425): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 66425 AND `c`.`map` = 870 AND `c`.`guid` IN (8162594, 8162782);
DELETE FROM `creature` WHERE `id` = 66425 AND `map` = 870 AND `guid` IN (8162594, 8162782);
-- Sra'thik Subjugate (66788): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 66788 AND `c`.`map` = 870 AND `c`.`guid` IN (9618704);
DELETE FROM `creature` WHERE `id` = 66788 AND `map` = 870 AND `guid` IN (9618704);
-- Hellscream's Vanguard (67131): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67131 AND `c`.`map` = 870 AND `c`.`guid` IN (8228860);
DELETE FROM `creature` WHERE `id` = 67131 AND `map` = 870 AND `guid` IN (8228860);
-- Shieldwall Footman (67304): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67304 AND `c`.`map` = 870 AND `c`.`guid` IN (8179912);
DELETE FROM `creature` WHERE `id` = 67304 AND `map` = 870 AND `guid` IN (8179912);
-- Polluted Viseclaw Fry (68583): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 68583 AND `c`.`map` = 870 AND `c`.`guid` IN (8183136);
DELETE FROM `creature` WHERE `id` = 68583 AND `map` = 870 AND `guid` IN (8183136);

-- Map 959
-- Volatile Energy (56766): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 56766 AND `c`.`map` = 959 AND `c`.`guid` IN (9850);
DELETE FROM `creature` WHERE `id` = 56766 AND `map` = 959 AND `guid` IN (9850);

-- Map 962
-- Krik'thik Glider (59885): 66
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 59885 AND `c`.`map` = 962 AND `c`.`guid` IN (8202746, 8202751, 8202758, 8202763, 8202764, 8202765, 8202766, 8202767, 8202768, 8202770, 8202771, 8202772,
8202773, 8202774, 8202775, 8202776, 8202777, 8202778, 8202779, 8202780, 8202781, 8202782, 8202783, 8202785,
8202787, 8202788, 8202789, 8202790, 8202791, 8202792, 8202793, 8202794, 8202795, 8202796, 8202797, 8202798,
8202800, 8202806, 8202807, 8202808, 8202809, 8202810, 8202811, 8202812, 8202814, 8202815, 8202816, 8202818,
8202819, 8202820, 8202821, 8202822, 8202823, 8202824, 8202825, 8202826, 8202827, 8202828, 8202829, 8202830,
8202831, 8202832, 8202833, 8202834, 8202835, 8202836);
DELETE FROM `creature` WHERE `id` = 59885 AND `map` = 962 AND `guid` IN (8202746, 8202751, 8202758, 8202763, 8202764, 8202765, 8202766, 8202767, 8202768, 8202770, 8202771, 8202772,
8202773, 8202774, 8202775, 8202776, 8202777, 8202778, 8202779, 8202780, 8202781, 8202782, 8202783, 8202785,
8202787, 8202788, 8202789, 8202790, 8202791, 8202792, 8202793, 8202794, 8202795, 8202796, 8202797, 8202798,
8202800, 8202806, 8202807, 8202808, 8202809, 8202810, 8202811, 8202812, 8202814, 8202815, 8202816, 8202818,
8202819, 8202820, 8202821, 8202822, 8202823, 8202824, 8202825, 8202826, 8202827, 8202828, 8202829, 8202830,
8202831, 8202832, 8202833, 8202834, 8202835, 8202836);

-- Map 999
-- Theramore Footman (58612): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58612 AND `c`.`map` = 999 AND `c`.`guid` IN (9595442, 9595445, 9595455, 9595471, 9595481);
DELETE FROM `creature` WHERE `id` = 58612 AND `map` = 999 AND `guid` IN (9595442, 9595445, 9595455, 9595471, 9595481);
-- Theramore Officer (58913): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58913 AND `c`.`map` = 999 AND `c`.`guid` IN (9595402);
DELETE FROM `creature` WHERE `id` = 58913 AND `map` = 999 AND `guid` IN (9595402);
-- 7th Fleet Marine (58929): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58929 AND `c`.`map` = 999 AND `c`.`guid` IN (9595388, 9595436);
DELETE FROM `creature` WHERE `id` = 58929 AND `map` = 999 AND `guid` IN (9595388, 9595436);
-- 7th Fleet Sailor (58934): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58934 AND `c`.`map` = 999 AND `c`.`guid` IN (9595379, 9595391);
DELETE FROM `creature` WHERE `id` = 58934 AND `map` = 999 AND `guid` IN (9595379, 9595391);
-- Theramore Marksman (59317): 7
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 59317 AND `c`.`map` = 999 AND `c`.`guid` IN (9595312, 9595356, 9595362, 9595437, 9595450, 9595472, 9595486);
DELETE FROM `creature` WHERE `id` = 59317 AND `map` = 999 AND `guid` IN (9595312, 9595356, 9595362, 9595437, 9595450, 9595472, 9595486);

-- Map 1001
-- Angry Hound (58674): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58674 AND `c`.`map` = 1001 AND `c`.`guid` IN (8203887);
DELETE FROM `creature` WHERE `id` = 58674 AND `map` = 1001 AND `guid` IN (8203887);
-- Starving Hound (58876): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58876 AND `c`.`map` = 1001 AND `c`.`guid` IN (8203924);
DELETE FROM `creature` WHERE `id` = 58876 AND `map` = 1001 AND `guid` IN (8203924);
-- Bucket of Meaty Dog Food (65379): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 65379 AND `c`.`map` = 1001 AND `c`.`guid` IN (8203878, 8203881);
DELETE FROM `creature` WHERE `id` = 65379 AND `map` = 1001 AND `guid` IN (8203878, 8203881);

-- Map 1004
-- Scarlet Fanatic (58555): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58555 AND `c`.`map` = 1004 AND `c`.`guid` IN (9509030, 9509053, 9509072);
DELETE FROM `creature` WHERE `id` = 58555 AND `map` = 1004 AND `guid` IN (9509030, 9509053, 9509072);
-- Scarlet Purifier (58569): 15
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58569 AND `c`.`map` = 1004 AND `c`.`guid` IN (8301042, 8301044, 8301092, 8301109, 8301122, 9509042, 9509044, 9509083, 9509092, 9509095, 9509108, 9509109,
9509120, 9509122, 9509123);
DELETE FROM `creature` WHERE `id` = 58569 AND `map` = 1004 AND `guid` IN (8301042, 8301044, 8301092, 8301109, 8301122, 9509042, 9509044, 9509083, 9509092, 9509095, 9509108, 9509109,
9509120, 9509122, 9509123);
-- Scarlet Zealot (58590): 10
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58590 AND `c`.`map` = 1004 AND `c`.`guid` IN (8301065, 8301066, 8301068, 8301070, 9509065, 9509066, 9509068, 9509069, 9509070, 9509101);
DELETE FROM `creature` WHERE `id` = 58590 AND `map` = 1004 AND `guid` IN (8301065, 8301066, 8301068, 8301070, 9509065, 9509066, 9509068, 9509069, 9509070, 9509101);
-- Scarlet Judicator (58605): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58605 AND `c`.`map` = 1004 AND `c`.`guid` IN (9509011, 9509016, 9509025);
DELETE FROM `creature` WHERE `id` = 58605 AND `map` = 1004 AND `guid` IN (9509011, 9509016, 9509025);
-- Scarlet Centurion (59746): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 59746 AND `c`.`map` = 1004 AND `c`.`guid` IN (9509131, 9509139, 9509144, 9509147, 9509152);
DELETE FROM `creature` WHERE `id` = 59746 AND `map` = 1004 AND `guid` IN (9509131, 9509139, 9509144, 9509147, 9509152);

-- Map 1005
-- Viletongue Warrior (58737): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58737 AND `c`.`map` = 1005 AND `c`.`guid` IN (9581082, 9581083);
DELETE FROM `creature` WHERE `id` = 58737 AND `map` = 1005 AND `guid` IN (9581082, 9581083);

-- Map 1007
-- Carrion Rat (50485): 31
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 50485 AND `c`.`map` = 1007 AND `c`.`guid` IN (9508119, 9508171, 9508184, 9508187, 9508191, 9508193, 9508200, 9508205, 9508206, 9508208, 9508213, 9508236,
9508255, 9508262, 9508268, 9508309, 9508312, 9508316, 9508355, 9508358, 9508382, 9508385, 9508420, 9508430,
9508439, 9508440, 9508444, 9508461, 9508550, 9508553, 9508570);
DELETE FROM `creature` WHERE `id` = 50485 AND `map` = 1007 AND `guid` IN (9508119, 9508171, 9508184, 9508187, 9508191, 9508193, 9508200, 9508205, 9508206, 9508208, 9508213, 9508236,
9508255, 9508262, 9508268, 9508309, 9508312, 9508316, 9508355, 9508358, 9508382, 9508385, 9508420, 9508430,
9508439, 9508440, 9508444, 9508461, 9508550, 9508553, 9508570);
-- Scholomance Acolyte (58757): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58757 AND `c`.`map` = 1007 AND `c`.`guid` IN (9508331, 9508344);
DELETE FROM `creature` WHERE `id` = 58757 AND `map` = 1007 AND `guid` IN (9508331, 9508344);
-- Scholomance Neophyte (58823): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58823 AND `c`.`map` = 1007 AND `c`.`guid` IN (9508340);
DELETE FROM `creature` WHERE `id` = 58823 AND `map` = 1007 AND `guid` IN (9508340);
-- Expired Test Subject (59100): 6
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 59100 AND `c`.`map` = 1007 AND `c`.`guid` IN (9508055, 9508065, 9508108, 9508120, 9508140, 9508159);
DELETE FROM `creature` WHERE `id` = 59100 AND `map` = 1007 AND `guid` IN (9508055, 9508065, 9508108, 9508120, 9508140, 9508159);
-- Brittle Skeleton (59503): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 59503 AND `c`.`map` = 1007 AND `c`.`guid` IN (9508515);
DELETE FROM `creature` WHERE `id` = 59503 AND `map` = 1007 AND `guid` IN (9508515);

-- Map 1008
-- Araign (65343): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 65343 AND `c`.`map` = 1008 AND `c`.`guid` IN (9501113, 9501122);
DELETE FROM `creature` WHERE `id` = 65343 AND `map` = 1008 AND `guid` IN (9501113, 9501122);

-- Map 1011
-- Resin Flake (61910): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 61910 AND `c`.`map` = 1011 AND `c`.`guid` IN (9505130, 9505145, 9505193, 9505210);
DELETE FROM `creature` WHERE `id` = 61910 AND `map` = 1011 AND `guid` IN (9505130, 9505145, 9505193, 9505210);

-- Map 1024
-- Wily Woodling (61155): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 61155 AND `c`.`map` = 1024 AND `c`.`guid` IN (9583161);
DELETE FROM `creature` WHERE `id` = 61155 AND `map` = 1024 AND `guid` IN (9583161);
-- Sassy Seedling (61157): 6
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 61157 AND `c`.`map` = 1024 AND `c`.`guid` IN (9583224, 9583252, 9583257, 9583268, 9583273, 9583274);
DELETE FROM `creature` WHERE `id` = 61157 AND `map` = 1024 AND `guid` IN (9583224, 9583252, 9583257, 9583268, 9583273, 9583274);
-- Greenstone Terror (61159): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 61159 AND `c`.`map` = 1024 AND `c`.`guid` IN (9583262, 9583298);
DELETE FROM `creature` WHERE `id` = 61159 AND `map` = 1024 AND `guid` IN (9583262, 9583298);
-- Belligerent Blossom (61183): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 61183 AND `c`.`map` = 1024 AND `c`.`guid` IN (9583042, 9583162, 9583207);
DELETE FROM `creature` WHERE `id` = 61183 AND `map` = 1024 AND `guid` IN (9583042, 9583162, 9583207);

-- Map 1030
-- Spawn of Anger (61709): 10
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 61709 AND `c`.`map` = 1030 AND `c`.`guid` IN (9587088, 9587090, 9587153, 9587160, 9587165, 9587177, 9587179, 9587180, 9587181, 9587185);
DELETE FROM `creature` WHERE `id` = 61709 AND `map` = 1030 AND `guid` IN (9587088, 9587090, 9587153, 9587160, 9587165, 9587177, 9587179, 9587180, 9587181, 9587185);

-- Map 1048
-- Amethyst Spiderling (64798): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 64798 AND `c`.`map` = 1048 AND `c`.`guid` IN (9585106);
DELETE FROM `creature` WHERE `id` = 64798 AND `map` = 1048 AND `guid` IN (9585106);
-- Savory Beetle (64799): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 64799 AND `c`.`map` = 1048 AND `c`.`guid` IN (9585124);
DELETE FROM `creature` WHERE `id` = 64799 AND `map` = 1048 AND `guid` IN (9585124);
-- Unga Rocket Surgeon (66195): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 66195 AND `c`.`map` = 1048 AND `c`.`guid` IN (9585131);
DELETE FROM `creature` WHERE `id` = 66195 AND `map` = 1048 AND `guid` IN (9585131);

-- Map 1050
-- Zan'thik Ambermancer (62838): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 62838 AND `c`.`map` = 1050 AND `c`.`guid` IN (9597754);
DELETE FROM `creature` WHERE `id` = 62838 AND `map` = 1050 AND `guid` IN (9597754);
-- Yaungol Brute (67711): 7
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67711 AND `c`.`map` = 1050 AND `c`.`guid` IN (9597561, 9597598, 9597599, 9597610, 9597789, 9597796, 9597817);
DELETE FROM `creature` WHERE `id` = 67711 AND `map` = 1050 AND `guid` IN (9597561, 9597598, 9597599, 9597610, 9597789, 9597796, 9597817);
-- Wild Scorpid (67712): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67712 AND `c`.`map` = 1050 AND `c`.`guid` IN (9597689, 9597691, 9597913, 9597918, 9597920);
DELETE FROM `creature` WHERE `id` = 67712 AND `map` = 1050 AND `guid` IN (9597689, 9597691, 9597913, 9597918, 9597920);
-- Zan'thik Slaver (67714): 7
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67714 AND `c`.`map` = 1050 AND `c`.`guid` IN (9597562, 9597582, 9597589, 9597595, 9597601, 9597795, 9597815);
DELETE FROM `creature` WHERE `id` = 67714 AND `map` = 1050 AND `guid` IN (9597562, 9597582, 9597589, 9597595, 9597601, 9597795, 9597815);
-- Zan'thik Drone (67720): 69
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67720 AND `c`.`map` = 1050 AND `c`.`guid` IN (9597010, 9597041, 9597044, 9597126, 9597128, 9597132, 9597141, 9597147, 9597156, 9597168, 9597173, 9597175,
9597184, 9597186, 9597188, 9597189, 9597194, 9597566, 9597569, 9597570, 9597575, 9597577, 9597581, 9597593,
9597615, 9597625, 9597636, 9597639, 9597640, 9597643, 9597668, 9597676, 9597677, 9597679, 9597680, 9597681,
9597682, 9597771, 9597775, 9597779, 9597788, 9597791, 9597798, 9597803, 9597805, 9597807, 9597809, 9597810,
9597811, 9597823, 9597828, 9597830, 9597831, 9597834, 9597838, 9597846, 9597847, 9597854, 9597855, 9597856,
9597864, 9597868, 9597871, 9597872, 9597876, 9597880, 9597887, 9597890, 9597896);
DELETE FROM `creature` WHERE `id` = 67720 AND `map` = 1050 AND `guid` IN (9597010, 9597041, 9597044, 9597126, 9597128, 9597132, 9597141, 9597147, 9597156, 9597168, 9597173, 9597175,
9597184, 9597186, 9597188, 9597189, 9597194, 9597566, 9597569, 9597570, 9597575, 9597577, 9597581, 9597593,
9597615, 9597625, 9597636, 9597639, 9597640, 9597643, 9597668, 9597676, 9597677, 9597679, 9597680, 9597681,
9597682, 9597771, 9597775, 9597779, 9597788, 9597791, 9597798, 9597803, 9597805, 9597807, 9597809, 9597810,
9597811, 9597823, 9597828, 9597830, 9597831, 9597834, 9597838, 9597846, 9597847, 9597854, 9597855, 9597856,
9597864, 9597868, 9597871, 9597872, 9597876, 9597880, 9597887, 9597890, 9597896);
-- 7th Legion Infiltrator (67727): 8
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67727 AND `c`.`map` = 1050 AND `c`.`guid` IN (9597703, 9597705, 9597737, 9597738, 9597926, 9597928, 9597938, 9597954);
DELETE FROM `creature` WHERE `id` = 67727 AND `map` = 1050 AND `guid` IN (9597703, 9597705, 9597737, 9597738, 9597926, 9597928, 9597938, 9597954);
-- Zan'thik Slasher (67809): 6
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67809 AND `c`.`map` = 1050 AND `c`.`guid` IN (9597716, 9597719, 9597722, 9597729, 9597733, 9597939);
DELETE FROM `creature` WHERE `id` = 67809 AND `map` = 1050 AND `guid` IN (9597716, 9597719, 9597722, 9597729, 9597733, 9597939);
-- 7th Legion Priest (67892): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67892 AND `c`.`map` = 1050 AND `c`.`guid` IN (9597707, 9597758, 9597930, 9597955);
DELETE FROM `creature` WHERE `id` = 67892 AND `map` = 1050 AND `guid` IN (9597707, 9597758, 9597930, 9597955);

-- Map 1051
-- Plains Monitor (64792): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 64792 AND `c`.`map` = 1051 AND `c`.`guid` IN (9591175, 9591220, 9591222);
DELETE FROM `creature` WHERE `id` = 64792 AND `map` = 1051 AND `guid` IN (9591175, 9591220, 9591222);

-- Map 1064
-- zzTestSpawn - Compies (58071): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58071 AND `c`.`map` = 1064 AND `c`.`guid` IN (8205549);
DELETE FROM `creature` WHERE `id` = 58071 AND `map` = 1064 AND `guid` IN (8205549);
-- Sunreaver Magus (67661): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67661 AND `c`.`map` = 1064 AND `c`.`guid` IN (8206855);
DELETE FROM `creature` WHERE `id` = 67661 AND `map` = 1064 AND `guid` IN (8206855);
-- Sunreaver Mana Wyrm (67675): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67675 AND `c`.`map` = 1064 AND `c`.`guid` IN (8207113, 8207144);
DELETE FROM `creature` WHERE `id` = 67675 AND `map` = 1064 AND `guid` IN (8207113, 8207144);
-- Fierce Anklebiter (69244): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69244 AND `c`.`map` = 1064 AND `c`.`guid` IN (8205250);
DELETE FROM `creature` WHERE `id` = 69244 AND `map` = 1064 AND `guid` IN (8205250);
-- Ashen Weaver (69248): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69248 AND `c`.`map` = 1064 AND `c`.`guid` IN (8207764);
DELETE FROM `creature` WHERE `id` = 69248 AND `map` = 1064 AND `guid` IN (8207764);

-- Map 1095
-- Mature Saurok Egg (67779): 6
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67779 AND `c`.`map` = 1095 AND `c`.`guid` IN (9599181, 9599191, 9599201, 9599203, 9599206, 9599218);
DELETE FROM `creature` WHERE `id` = 67779 AND `map` = 1095 AND `guid` IN (9599181, 9599191, 9599201, 9599203, 9599206, 9599218);
-- Saurok Egg (67792): 15
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67792 AND `c`.`map` = 1095 AND `c`.`guid` IN (9599106, 9599111, 9599115, 9599117, 9599120, 9599123, 9599144, 9599148, 9599157, 9599158, 9599160, 9599161,
9599167, 9599215, 9599220);
DELETE FROM `creature` WHERE `id` = 67792 AND `map` = 1095 AND `guid` IN (9599106, 9599111, 9599115, 9599117, 9599120, 9599123, 9599144, 9599148, 9599157, 9599158, 9599160, 9599161,
9599167, 9599215, 9599220);
-- Corrupted Darkhatched Egg (67798): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67798 AND `c`.`map` = 1095 AND `c`.`guid` IN (9599090, 9599093, 9599240, 9599243);
DELETE FROM `creature` WHERE `id` = 67798 AND `map` = 1095 AND `guid` IN (9599090, 9599093, 9599240, 9599243);

-- Map 1098
-- Spirit Flayer (70246): 1
DELETE FROM `waypoint_data` WHERE `id` IN (96519990);
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70246 AND `c`.`map` = 1098 AND `c`.`guid` IN (9651999);
DELETE FROM `creature` WHERE `id` = 70246 AND `map` = 1098 AND `guid` IN (9651999);

-- Map 1104
-- Kor'kron Paratrooper (67708): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67708 AND `c`.`map` = 1104 AND `c`.`guid` IN (9603833);
DELETE FROM `creature` WHERE `id` = 67708 AND `map` = 1104 AND `guid` IN (9603833);
-- Muckmaw Crocolisk (67922): 8
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67922 AND `c`.`map` = 1104 AND `c`.`guid` IN (9603460, 9603754, 9603785, 9603803, 9603916, 9603923, 9603930, 9603970);
DELETE FROM `creature` WHERE `id` = 67922 AND `map` = 1104 AND `guid` IN (9603460, 9603754, 9603785, 9603803, 9603916, 9603923, 9603930, 9603970);
-- Lushwater Crane (68349): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 68349 AND `c`.`map` = 1104 AND `c`.`guid` IN (9603467, 9603748, 9603809, 9603978);
DELETE FROM `creature` WHERE `id` = 68349 AND `map` = 1104 AND `guid` IN (9603467, 9603748, 9603809, 9603978);
-- Jungle Strider (68353): 10
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 68353 AND `c`.`map` = 1104 AND `c`.`guid` IN (9603596, 9603679, 9603700, 9603702, 9603704, 9603750, 9603752, 9603770, 9603873, 9603910);
DELETE FROM `creature` WHERE `id` = 68353 AND `map` = 1104 AND `guid` IN (9603596, 9603679, 9603700, 9603702, 9603704, 9603750, 9603752, 9603770, 9603873, 9603910);
-- Ferra Pearl (68599): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 68599 AND `c`.`map` = 1104 AND `c`.`guid` IN (9603765);
DELETE FROM `creature` WHERE `id` = 68599 AND `map` = 1104 AND `guid` IN (9603765);
-- Shieldwall Footman (68844): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 68844 AND `c`.`map` = 1104 AND `c`.`guid` IN (9603735);
DELETE FROM `creature` WHERE `id` = 68844 AND `map` = 1104 AND `guid` IN (9603735);

-- Map 1126
-- zzTestSpawn - Compies (58071): 7
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 58071 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226223, 8226229, 8226230, 8226238, 8226240, 8226248, 8226251);
DELETE FROM `creature` WHERE `id` = 58071 AND `map` = 1126 AND `guid` IN (8226223, 8226229, 8226230, 8226238, 8226240, 8226248, 8226251);
-- Shan'ze Slaver (67466): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67466 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226154);
DELETE FROM `creature` WHERE `id` = 67466 AND `map` = 1126 AND `guid` IN (8226154);
-- Sunreaver Mana Wyrm (67675): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67675 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225977);
DELETE FROM `creature` WHERE `id` = 67675 AND `map` = 1126 AND `guid` IN (8225977);
-- Slateshell Wanderer (67703): 6
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67703 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225339, 8225340, 8225342, 8225347, 8225349, 8225351);
DELETE FROM `creature` WHERE `id` = 67703 AND `map` = 1126 AND `guid` IN (8225339, 8225340, 8225342, 8225347, 8225349, 8225351);
-- Barbtail Beaver (67704): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67704 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225372, 8225374, 8225379, 8225390);
DELETE FROM `creature` WHERE `id` = 67704 AND `map` = 1126 AND `guid` IN (8225372, 8225374, 8225379, 8225390);
-- Creeping Moor Beast (67772): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 67772 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225633);
DELETE FROM `creature` WHERE `id` = 67772 AND `map` = 1126 AND `guid` IN (8225633);
-- Zandalari Fetish-Binder (69155): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69155 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226277);
DELETE FROM `creature` WHERE `id` = 69155 AND `map` = 1126 AND `guid` IN (8226277);
-- Maturing Raptor (69183): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69183 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226340);
DELETE FROM `creature` WHERE `id` = 69183 AND `map` = 1126 AND `guid` IN (8226340);
-- Shan'ze Gravekeeper (69235): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69235 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225196);
DELETE FROM `creature` WHERE `id` = 69235 AND `map` = 1126 AND `guid` IN (8225196);
-- Risen Ancestor (69237): 15
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69237 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225081, 8225105, 8225112, 8225129, 8225131, 8225132, 8225133, 8225139, 8225140, 8225142, 8225143, 8225148,
8225149, 8225155, 8225156);
DELETE FROM `creature` WHERE `id` = 69237 AND `map` = 1126 AND `guid` IN (8225081, 8225105, 8225112, 8225129, 8225131, 8225132, 8225133, 8225139, 8225140, 8225142, 8225143, 8225148,
8225149, 8225155, 8225156);
-- Hatchling Direhorn (69246): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69246 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226303);
DELETE FROM `creature` WHERE `id` = 69246 AND `map` = 1126 AND `guid` IN (8226303);
-- Venom Skitterer (69429): 4
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69429 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225811, 8225816, 8225832, 8225897);
DELETE FROM `creature` WHERE `id` = 69429 AND `map` = 1126 AND `guid` IN (8225811, 8225816, 8225832, 8225897);
-- Sunreaver Bloodhawk (69489): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69489 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225029);
DELETE FROM `creature` WHERE `id` = 69489 AND `map` = 1126 AND `guid` IN (8225029);
-- Zeb'tula Beastcaller (69507): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69507 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225475);
DELETE FROM `creature` WHERE `id` = 69507 AND `map` = 1126 AND `guid` IN (8225475);
-- Fatty Goat (69523): 6
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69523 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226018, 8226020, 8226023, 8226025, 8226030, 8226034);
DELETE FROM `creature` WHERE `id` = 69523 AND `map` = 1126 AND `guid` IN (8226018, 8226020, 8226023, 8226025, 8226030, 8226034);
-- Zeb'tula Raptor (69540): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69540 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225444, 8225445);
DELETE FROM `creature` WHERE `id` = 69540 AND `map` = 1126 AND `guid` IN (8225444, 8225445);
-- Zeb'tula Beastcaller (69657): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 69657 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225398, 8225399);
DELETE FROM `creature` WHERE `id` = 69657 AND `map` = 1126 AND `guid` IN (8225398, 8225399);
-- Zandalari Spirit-Twister (70121): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70121 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226413);
DELETE FROM `creature` WHERE `id` = 70121 AND `map` = 1126 AND `guid` IN (8226413);
-- Sunreaver Ranger (70122): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70122 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226359, 8226360);
DELETE FROM `creature` WHERE `id` = 70122 AND `map` = 1126 AND `guid` IN (8226359, 8226360);
-- Sunreaver Assassin (70350): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70350 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225707, 8225709, 8225710, 8225719, 8225721);
DELETE FROM `creature` WHERE `id` = 70350 AND `map` = 1126 AND `guid` IN (8225707, 8225709, 8225710, 8225719, 8225721);
-- Sunreaver Pyromancer (70351): 5
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70351 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225649, 8225654, 8225660, 8225661, 8225662);
DELETE FROM `creature` WHERE `id` = 70351 AND `map` = 1126 AND `guid` IN (8225649, 8225654, 8225660, 8225661, 8225662);
-- Sunreaver Captain (70352): 11
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70352 AND `c`.`map` = 1126 AND `c`.`guid` IN (8225668, 8225678, 8225681, 8225684, 8225686, 8225687, 8225690, 8225691, 8225692, 8225693, 8225695);
DELETE FROM `creature` WHERE `id` = 70352 AND `map` = 1126 AND `guid` IN (8225668, 8225678, 8225681, 8225684, 8225686, 8225687, 8225690, 8225691, 8225692, 8225693, 8225695);
-- Sunreaver Magister (70573): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70573 AND `c`.`map` = 1126 AND `c`.`guid` IN (8226362);
DELETE FROM `creature` WHERE `id` = 70573 AND `map` = 1126 AND `guid` IN (8226362);

-- Map 1130
-- Frostmane Witch Doctor (70464): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70464 AND `c`.`map` = 1130 AND `c`.`guid` IN (9605190);
DELETE FROM `creature` WHERE `id` = 70464 AND `map` = 1130 AND `guid` IN (9605190);
-- Frostmane Headhunter (70473): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70473 AND `c`.`map` = 1130 AND `c`.`guid` IN (9605134);
DELETE FROM `creature` WHERE `id` = 70473 AND `map` = 1130 AND `guid` IN (9605134);

-- Map 1136
-- Horde Orphan (14499): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 14499 AND `c`.`map` = 1136 AND `c`.`guid` IN (237326, 237330, 237331);
DELETE FROM `creature` WHERE `id` = 14499 AND `map` = 1136 AND `guid` IN (237326, 237330, 237331);
-- Spike Mine (72656): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 72656 AND `c`.`map` = 1136 AND `c`.`guid` IN (237824);
DELETE FROM `creature` WHERE `id` = 72656 AND `map` = 1136 AND `guid` IN (237824);
-- Darkspear Vanguard (73726): 2
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 73726 AND `c`.`map` = 1136 AND `c`.`guid` IN (238276, 238278);
DELETE FROM `creature` WHERE `id` = 73726 AND `map` = 1136 AND `guid` IN (238276, 238278);
-- Darkspear Vanguard (73727): 3
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 73727 AND `c`.`map` = 1136 AND `c`.`guid` IN (238270, 238277, 238281);
DELETE FROM `creature` WHERE `id` = 73727 AND `map` = 1136 AND `guid` IN (238270, 238277, 238281);
-- Darkspear Vanguard (73728): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 73728 AND `c`.`map` = 1136 AND `c`.`guid` IN (238280);
DELETE FROM `creature` WHERE `id` = 73728 AND `map` = 1136 AND `guid` IN (238280);

-- Map 1144
-- Mouth of Terror (70691): 1
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 70691 AND `c`.`map` = 1144 AND `c`.`guid` IN (9609172);
DELETE FROM `creature` WHERE `id` = 70691 AND `map` = 1144 AND `guid` IN (9609172);
-- Quivering Blood (71112): 7
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid` WHERE `c`.`id` = 71112 AND `c`.`map` = 1144 AND `c`.`guid` IN (9609065, 9609144, 9609160, 9609162, 9609164, 9609173, 9609230);
DELETE FROM `creature` WHERE `id` = 71112 AND `map` = 1144 AND `guid` IN (9609065, 9609144, 9609160, 9609162, 9609164, 9609173, 9609230);
