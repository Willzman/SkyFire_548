-- Pandaria: spawn quest creatures that no source ever placed (owner 2026-12-09: "place and script them").
-- MADE UP: the positions come from Questie's NPC data (QuestieDB-git data/MoP/mopNpcDB.lua and
-- src/corrections/MoP/mopNPCFixes.lua, zone percentages, reference only), converted to world coordinates with the
-- client's WorldMapArea.dbc and dropped onto the server's navmesh; phase copied from the nearest existing spawns.
-- Orientations are random. Check them in game. GUIDs 9925100-9925157. Safe to run twice.
--   Tear It Up (32126, Brolic, Krasarang): "Destroy 8 Alliance Supply Drops." 16 x 67639, respawn 2 min.
--   Sprite Plight (30190, Mayor Shiyo, Vale): "Kill 8 Slateskin Troublemakers." 31 x 58673, wandering 5 yd
--     (one Questie point dropped: it sat 33 yd above the ground).
--   Bloodlines (32192, Lor'themar, Kun-Lai): "Free 6 Domination Mages by killing Korune Wardens." 10 x 67587;
--     each one killed frees a mage (credit 67605 Silvermoon Runeseeker, SmartAI below).
--   Carp Diem (29906, Admiral Taylor, Jade Forest): "Kill Chief Gukgut." 1 x 54868.
-- Not placed: Captain Brent the Black and Captain Mulkey (All Dead, All Dead): they stand on Alliance ships that no
-- source has; only the ships' powder magazines are spawned.
DELETE FROM `creature` WHERE `guid` BETWEEN 9925100 AND 9925157;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`) VALUES
(9925100, 67639, 870, 1, 171, 0, 0, 0, -2228.23, 2436.51, 3.15, 2.9077, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_0
(9925101, 67639, 870, 1, 171, 0, 0, 0, -2234.79, 2401.35, 2.13, 2.3444, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_1
(9925102, 67639, 870, 1, 171, 0, 0, 0, -2276.35, 2308.54, 0.29, 0.8700, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_2
(9925103, 67639, 870, 1, 171, 0, 0, 0, -2264.48, 2290.73, 0.13, 5.4420, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_3
(9925104, 67639, 870, 1, 170, 0, 0, 0, -2141.04, 2551.35, 0.86, 0.0404, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_4
(9925105, 67639, 870, 1, 171, 0, 0, 0, -2023.23, 2569.17, 2.58, 3.1575, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_5
(9925106, 67639, 870, 1, 171, 0, 0, 0, -1994.17, 2584.64, 3.71, 5.6413, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_6
(9925107, 67639, 870, 1, 171, 0, 0, 0, -1977.92, 2545.26, 2.30, 0.5075, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_7
(9925108, 67639, 870, 1, 171, 0, 0, 0, -1967.60, 2602.45, 1.91, 3.4808, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_8
(9925109, 67639, 870, 1, 171, 0, 0, 0, -2007.60, 2606.67, 1.40, 3.8726, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_9
(9925110, 67639, 870, 1, 171, 0, 0, 0, -2106.67, 2565.89, 2.99, 0.2568, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_10
(9925111, 67639, 870, 1, 171, 0, 0, 0, -2063.85, 2591.20, 0.70, 2.3802, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_11
(9925112, 67639, 870, 1, 171, 0, 0, 0, -2051.98, 2562.14, 4.90, 4.4179, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_12
(9925113, 67639, 870, 1, 171, 0, 0, 0, -2085.42, 2539.64, 7.02, 2.8387, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_13
(9925114, 67639, 870, 1, 170, 0, 0, 0, -2122.60, 2547.60, 3.23, 4.5534, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_14
(9925115, 67639, 870, 1, 171, 0, 0, 0, -2133.85, 2491.82, 3.02, 0.9869, 120, 0, 0, 1, 0, 0, 0, 0, 0), -- Alliance Supply Drop, Questie 67639_15
(9925116, 58673, 870, 1, 0, 0, 0, 0, 736.29, 1660.45, 376.44, 1.4947, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_0
(9925117, 58673, 870, 1, 0, 0, 0, 0, 682.67, 1660.45, 378.48, 0.6968, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_1
(9925118, 58673, 870, 1, 0, 0, 0, 0, 729.54, 1650.32, 378.01, 3.1794, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_2
(9925119, 58673, 870, 1, 0, 0, 0, 0, 716.16, 1650.46, 378.31, 5.8017, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_3
(9925120, 58673, 870, 1, 0, 0, 0, 0, 702.46, 1640.23, 378.23, 3.7079, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_4
(9925121, 58673, 870, 1, 0, 0, 0, 0, 672.17, 1640.18, 377.70, 4.8620, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_5
(9925122, 58673, 870, 1, 0, 0, 0, 0, 709.29, 1624.98, 377.81, 2.4094, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_6
(9925123, 58673, 870, 1, 0, 0, 0, 0, 726.17, 1609.78, 377.67, 4.6855, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_7
(9925124, 58673, 870, 1, 0, 0, 0, 0, 726.17, 1584.45, 375.82, 0.6385, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_8
(9925125, 58673, 870, 1, 0, 0, 0, 0, 692.42, 1584.45, 385.10, 1.8286, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_9
(9925126, 58673, 870, 1, 0, 0, 0, 0, 742.92, 1569.30, 373.83, 4.2342, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_10
(9925127, 58673, 870, 1, 0, 0, 0, 0, 759.92, 1564.18, 373.56, 4.5574, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_11
(9925128, 58673, 870, 1, 0, 0, 0, 0, 719.42, 1564.18, 378.35, 2.6486, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_12
(9925129, 58673, 870, 1, 0, 0, 0, 0, 704.24, 1559.32, 379.74, 0.5508, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_13
(9925130, 58673, 870, 1, 0, 0, 0, 0, 672.17, 1557.33, 383.03, 1.6751, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_14
(9925131, 58673, 870, 1, 0, 0, 0, 0, 611.42, 1559.12, 400.95, 1.3181, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_15
(9925132, 58673, 870, 1, 0, 0, 0, 0, 685.67, 1548.98, 380.27, 1.7658, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_16
(9925133, 58673, 870, 1, 0, 0, 0, 0, 651.92, 1543.92, 389.35, 5.0837, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_18
(9925134, 58673, 870, 1, 0, 0, 0, 0, 624.92, 1543.92, 399.87, 1.2528, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_19
(9925135, 58673, 870, 1, 0, 0, 0, 0, 601.29, 1538.85, 400.84, 5.5666, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_20
(9925136, 58673, 870, 1, 0, 0, 0, 0, 574.29, 1533.78, 412.52, 5.5225, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_21
(9925137, 58673, 870, 1, 0, 0, 0, 0, 608.04, 1523.65, 404.18, 0.3441, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_22
(9925138, 58673, 870, 1, 0, 0, 0, 0, 628.29, 1513.52, 412.61, 2.3790, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_23
(9925139, 58673, 870, 1, 0, 0, 0, 0, 641.79, 1508.45, 412.67, 3.0879, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_24
(9925140, 58673, 870, 1, 0, 0, 0, 0, 591.17, 1508.45, 411.82, 0.1475, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_25
(9925141, 58673, 870, 1, 0, 0, 0, 0, 604.67, 1503.38, 412.66, 2.6673, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_26
(9925142, 58673, 870, 1, 0, 0, 0, 0, 689.04, 1493.25, 412.40, 5.6923, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_27
(9925143, 58673, 870, 1, 0, 0, 0, 0, 665.42, 1493.25, 412.40, 0.7037, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_28
(9925144, 58673, 870, 1, 0, 0, 0, 0, 655.29, 1493.25, 412.40, 3.7482, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_29
(9925145, 58673, 870, 1, 0, 0, 0, 0, 621.54, 1483.12, 412.65, 0.7613, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_30
(9925146, 58673, 870, 1, 0, 0, 0, 0, 641.79, 1478.05, 412.23, 3.6342, 300, 5, 0, 1, 0, 1, 0, 0, 0), -- Slateskin Troublemaker, Questie 58673_31
(9925147, 67587, 870, 1, 0, 0, 0, 0, 2388.91, 1309.88, 535.11, 5.6225, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_0
(9925148, 67587, 870, 1, 0, 0, 0, 0, 2464.02, 1272.33, 534.16, 1.2752, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_1
(9925149, 67587, 870, 1, 0, 0, 0, 0, 2338.84, 1272.33, 515.87, 0.0518, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_2
(9925150, 67587, 870, 1, 0, 0, 0, 0, 2413.95, 1259.82, 534.40, 0.5244, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_3
(9925151, 67587, 870, 1, 0, 0, 0, 0, 2489.06, 1247.30, 534.54, 3.3898, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_4
(9925152, 67587, 870, 1, 0, 0, 0, 0, 2447.33, 1222.27, 534.16, 0.1097, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_5
(9925153, 67587, 870, 1, 0, 0, 0, 0, 2497.41, 1209.75, 534.16, 0.5328, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_6
(9925154, 67587, 870, 1, 0, 0, 0, 0, 2605.90, 1184.72, 559.65, 3.1195, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_7
(9925155, 67587, 870, 1, 0, 0, 0, 0, 2555.65, 1184.57, 534.79, 5.7834, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_8
(9925156, 67587, 870, 1, 0, 0, 0, 0, 2514.10, 1147.17, 534.31, 2.6383, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- Korune Warden, Questie 67587_9
(9925157, 54868, 870, 1, 0, 0, 0, 0, -80.56, -2360.82, 28.43, 2.5003, 300, 0, 0, 1, 0, 0, 0, 0, 0); -- Chief Gukgut, Questie 54868_0

UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 67587;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 67587 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(67587, 0, 0, 0, 6, 0, 100, 0, 0, 0, 0, 0, 0, 33, 67605, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Korune Warden - On Death - Credit Silvermoon Runeseeker (Blood Elves saved)');
