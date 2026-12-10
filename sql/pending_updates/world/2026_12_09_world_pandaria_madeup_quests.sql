-- MADE UP: scripts and spawns for Pandaria quests no source scripts and no sniff covers (owner, 2026-12-09:
-- "place and script them", marked as made up). The scripts are in pandaria_madeup_quests.cpp; positions come from
-- Questie (zone percentages converted with WorldMapArea.dbc and snapped to our navmesh) unless noted.
-- Safe to run twice.

-- ---- Talk-and-credit NPCs (npc_madeup_quest_talker) ----
-- Amber Kearnen's "hack fix" SmartAI put the player in phase mask 29727 on accepting Take No Prisoners; the script
-- now handles that quest.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 55283 AND `source_type` = 0;
UPDATE `creature_template` SET `AIName` = '' WHERE `entry` = 55283;
-- Little Lu, the two jade statues, Widow Greenpaw, Amber Kearnen, Pearlfin Aqualytes, the Jade Cart, Miss Fanny,
-- Mudmug, Chen Stormstout (Halfhill and Sunset Brewgarden), Dusty Spots, the mogu statues of Bugging Out, the Divine
-- Bell credit, Ruthers and Chief Rikkitun. They keep their SmartAI; the script only adds gossip options.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1, `ScriptName` = 'npc_madeup_quest_talker'
WHERE `entry` IN (55284, 55378, 55380, 55381, 55283, 54959, 56585, 56591, 56592, 56527, 56192, 56474, 56133, 67138, 59574,
                  68913, 68873, 61163, 62771);
-- Followers: Sully (Take No Prisoners) and Mudmug (Barreling Along).
UPDATE `creature_template` SET `ScriptName` = 'npc_madeup_quest_follower', `minlevel` = 85, `maxlevel` = 85 WHERE `entry` IN (55408, 58341);
-- Kaz'tik (Reunited), Chao the Voice (The Challenger's Ring), Jiao (The Mariner's Revenge), Windblade's course.
UPDATE `creature_template` SET `ScriptName` = 'npc_madeup_kaztik' WHERE `entry` = 63876;
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1, `ScriptName` = 'npc_madeup_chao_the_voice' WHERE `entry` = 62550;
UPDATE `creature_template` SET `ScriptName` = 'npc_madeup_jiao', `faction_A` = 14, `faction_H` = 14, `minlevel` = 90, `maxlevel` = 90,
  `Health_mod` = 20 WHERE `entry` = 63330;
UPDATE `creature_template` SET `ScriptName` = 'npc_madeup_windblade_course', `InhabitType` = 7 WHERE `entry` = 58444;

-- Models: the Dusty Spots and the bell credit used a placeholder chicken. Dusty Spots become a dirt mound, the bell
-- credit a bell (the farm's Bells of Harmony; the Divine Bell itself has no model in our data).
UPDATE `creature_template` SET `modelid1` = 37862, `modelid2` = 0, `modelid3` = 0, `modelid4` = 0 WHERE `entry` = 59574;
UPDATE `creature_template` SET `modelid1` = 44754, `modelid2` = 0, `modelid3` = 0, `modelid4` = 0, `scale` = 2 WHERE `entry` = 68873;

-- Breath of Darkest Shadow: Ishi (68225) already stands by the bell; killing him counts as the quest's Ishi (68936).
UPDATE `creature_template` SET `KillCredit1` = 68936 WHERE `entry` = 68225;
-- The Ruins of Korune: Ishi (68337) ends a Horde quest, but was faction 14 (hostile to everyone).
UPDATE `creature_template` SET `faction_A` = 1735, `faction_H` = 1735 WHERE `entry` = 68337;
-- Do a Barrel Roll!: the Osul Treelaunchers were friendly and level 1.
UPDATE `creature_template` SET `faction_A` = 14, `faction_H` = 14, `minlevel` = 88, `maxlevel` = 89 WHERE `entry` = 60483;

-- ---- Objects ----
UPDATE `gameobject_template` SET `ScriptName` = 'go_madeup_quest_credit' WHERE `entry` IN (209615, 214477);   -- sign, final spirit wall
UPDATE `gameobject_template` SET `AIName` = '', `ScriptName` = 'go_madeup_quest_waves' WHERE `entry` IN (212933, 211396); -- Sonar Tower, axe

-- ---- Item spells ----
DELETE FROM `spell_script_names` WHERE `spell_id` IN (110557, 110455, 120084);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(110557, 'spell_madeup_throw_ball'),       -- Catch! (Bouncy Ball)
(110455, 'spell_madeup_feed_hatchling'),   -- Feeding Time (Saltback Meat)
(120084, 'spell_madeup_yak_lasso');        -- Pick a Yak (Yak Lasso)

-- ---- SmartAI ----
-- Pick a Yak: a lassoed Wild Townlong Yak beaten below 30% is "suitable": credit, then it runs off (despawns).
DELETE FROM `smart_scripts` WHERE `entryorguid` = 61635 AND `source_type` = 0 AND `id` IN (8, 9);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(61635, 0, 8, 9, 2, 0, 100, 0, 0, 30, 0, 0, 0, 33, 61664, 0, 0, 0, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 'Wild Townlong Yak - Health 0-30% - Kill Credit Captured Yak (made up)'),
(61635, 0, 9, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 41, 2000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wild Townlong Yak - Linked - Despawn (made up)');
-- Trapping the Leader: Shan Kien weakened below 20% gives the credit and is taken captive (despawns).
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 68378;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 68378 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(68378, 0, 0, 1, 2, 0, 100, 0, 0, 20, 0, 0, 0, 33, 68378, 0, 0, 0, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 'Shan Kien - Health 0-20% - Kill Credit Shan Kien weakened (made up)'),
(68378, 0, 1, 2, 61, 0, 100, 0, 0, 0, 0, 0, 0, 2, 35, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Shan Kien - Linked - Set Faction Friendly (made up)'),
(68378, 0, 2, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 41, 3000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Shan Kien - Linked - Despawn (made up)');

-- ---- Spawns (guids 9925400-9925499) ----
DELETE FROM `creature` WHERE `guid` BETWEEN 9925400 AND 9925499;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`) VALUES
(9925400, 55380, 870, 1, 0, 0, 0, 0, 1508.00, -1268.00, 244.88, 3.50, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925401, 55381, 870, 1, 0, 0, 0, 0, 1470.00, -1348.00, 248.11, 0.80, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925402, 56527, 870, 1, 0, 0, 0, 0, 2280.50, -1779.11, 234.11, 2.00, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925403, 56192, 870, 1, 0, 0, 0, 0, 536.65, -578.58, 258.81, 4.50, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925404, 67626, 870, 1, 0, 0, 0, 0, -2478.85, 2348.39, 0.20, 1.60, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925405, 67627, 870, 1, 0, 0, 0, 0, -2496.98, 2231.67, 0.20, 1.60, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925406, 68337, 870, 1, 0, 0, 0, 0, 4341.80, 2799.40, 54.72, 3.90, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925407, 68378, 870, 1, 0, 0, 0, 0, 3782.67, 1284.85, 758.93, 3.10, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925408, 60483, 870, 1, 0, 0, 0, 0, 3031.54, 2949.57, 425.23, 4.00, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925409, 60483, 870, 1, 0, 0, 0, 0, 2956.43, 2949.57, 413.77, 4.00, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925410, 60483, 870, 1, 0, 0, 0, 0, 3014.85, 2912.02, 428.17, 4.00, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925411, 60483, 870, 1, 0, 0, 0, 0, 2981.47, 2912.02, 422.23, 4.00, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925412, 68913, 870, 1, 0, 0, 0, 0, 2113.50, 1184.72, 476.77, 2.00, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925413, 68913, 870, 1, 0, 0, 0, 0, 2095.00, 1160.00, 478.59, 2.00, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925450, 59574, 870, 1, 0, 0, 0, 0, -277.89, 883.81, 161.38, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925451, 59574, 870, 1, 0, 0, 0, 0, -292.85, 887.53, 160.91, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925452, 59574, 870, 1, 0, 0, 0, 0, -288.39, 872.35, 161.09, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925453, 59574, 870, 1, 0, 0, 0, 0, -210.97, 988.19, 161.31, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925454, 59574, 870, 1, 0, 0, 0, 0, -226.21, 991.61, 161.82, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925455, 59574, 870, 1, 0, 0, 0, 0, -221.47, 976.73, 160.97, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925456, 59574, 870, 1, 0, 0, 0, 0, -232.95, 1123.21, 167.22, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925457, 59574, 870, 1, 0, 0, 0, 0, -248.19, 1126.63, 168.00, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925458, 59574, 870, 1, 0, 0, 0, 0, -243.45, 1111.75, 165.97, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925459, 59574, 870, 1, 0, 0, 0, 0, -206.26, 1382.26, 222.11, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925460, 59574, 870, 1, 0, 0, 0, 0, -221.50, 1385.68, 222.24, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925461, 59574, 870, 1, 0, 0, 0, 0, -216.76, 1370.80, 222.85, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925462, 59574, 870, 1, 0, 0, 0, 0, -25.97, 1323.38, 217.55, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925463, 59574, 870, 1, 0, 0, 0, 0, -41.21, 1326.80, 218.42, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925464, 59574, 870, 1, 0, 0, 0, 0, -36.47, 1311.92, 216.37, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925465, 59574, 870, 1, 0, 0, 0, 0, 110.10, 1301.80, 218.15, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925466, 59574, 870, 1, 0, 0, 0, 0, 94.86, 1305.22, 218.98, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925467, 59574, 870, 1, 0, 0, 0, 0, 99.60, 1290.34, 218.12, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925468, 59574, 870, 1, 0, 0, 0, 0, 235.96, 1216.00, 219.77, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925469, 59574, 870, 1, 0, 0, 0, 0, 220.72, 1219.26, 218.07, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925470, 59574, 870, 1, 0, 0, 0, 0, 225.46, 1204.38, 217.22, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925471, 59574, 870, 1, 0, 0, 0, 0, 69.80, 1100.44, 171.89, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925472, 59574, 870, 1, 0, 0, 0, 0, 54.56, 1103.86, 171.59, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925473, 59574, 870, 1, 0, 0, 0, 0, 59.30, 1088.98, 171.59, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925474, 59574, 870, 1, 0, 0, 0, 0, 195.93, 984.66, 166.17, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925475, 59574, 870, 1, 0, 0, 0, 0, 180.69, 988.08, 166.09, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925476, 59574, 870, 1, 0, 0, 0, 0, 185.43, 973.20, 166.25, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925477, 59574, 870, 1, 0, 0, 0, 0, 239.36, 824.52, 159.93, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925478, 59574, 870, 1, 0, 0, 0, 0, 224.12, 827.94, 160.54, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925479, 59574, 870, 1, 0, 0, 0, 0, 228.86, 813.06, 160.46, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925480, 59574, 870, 1, 0, 0, 0, 0, 99.37, 837.47, 160.94, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925481, 59574, 870, 1, 0, 0, 0, 0, 84.13, 840.89, 165.62, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925482, 59574, 870, 1, 0, 0, 0, 0, 88.87, 826.01, 163.41, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925483, 59574, 870, 1, 0, 0, 0, 0, -17.59, 881.43, 167.31, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925484, 59574, 870, 1, 0, 0, 0, 0, -32.83, 884.85, 165.11, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925485, 59574, 870, 1, 0, 0, 0, 0, -28.09, 869.97, 165.51, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925486, 59574, 870, 1, 0, 0, 0, 0, -89.55, 800.57, 161.30, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925487, 59574, 870, 1, 0, 0, 0, 0, -104.79, 803.99, 161.79, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925488, 59574, 870, 1, 0, 0, 0, 0, -100.05, 789.33, 160.91, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925489, 59574, 870, 1, 0, 0, 0, 0, -170.67, 787.23, 160.96, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925490, 59574, 870, 1, 0, 0, 0, 0, -185.91, 790.65, 160.94, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925491, 59574, 870, 1, 0, 0, 0, 0, -181.17, 775.77, 161.14, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925492, 59574, 870, 1, 0, 0, 0, 0, -404.92, 1414.08, 173.29, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925493, 59574, 870, 1, 0, 0, 0, 0, -400.18, 1399.20, 174.23, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0);
-- 9925400: Suspicious Jade Statue: next to the Lifelike Jade Statue (made up, no position in any source)
-- 9925401: Widow Greenpaw (quest version): by the "Stay out" sign (made up)
-- 9925402: Jade Cart, Hao Mann's quarry
-- 9925403: Miss Fanny, next to Pang Thunderfoot
-- 9925404: Captain Brent the Black: his ship is missing, so at the crew's deck height (made up)
-- 9925405: Captain Mulkey: by the powder magazines (made up)
-- 9925406: Ishi, Ruins of Korune
-- 9925407: Shan Kien, Tomb of Shadows
-- 9925408: Osul Treelauncher
-- 9925409: Osul Treelauncher
-- 9925410: Osul Treelauncher
-- 9925411: Osul Treelauncher
-- 9925412: Mogu Statue (Bugging Out)
-- 9925413: Mogu Statue (Bugging Out): third spot, made up
-- 9925450-9925493: Dusty Spots, three around each of Questie's 15 points in the Heartland (respawn 60 s).
