-- Quest gap fill follow-up: spawns for quest givers that had none (owner's answer of 2026-12-08:
-- "import the missing givers' spawns from LoA / pandaria / TrinityCore").
-- Of the 75 unspawned givers in reports/quest-giver-unspawned.csv, only these 10 have a spawn in any
-- source; the rest are summoned by scripts or missing from every source (see the report).
-- Positions from pandaria_5.4.8 (same as LoA) where it has the spawn, else TrinityCore TDB 12.1.0.
-- GUIDs 9697000-9697008 (creatures) and 9697000 (gameobject).

DELETE FROM `creature` WHERE `guid` BETWEEN 9697000 AND 9697008;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9697000,63067,1,1,0,0,0,0,-2205.99,-477.733,-9.05784,2.5476,120,0,0,1,0,0,0,0,0),        -- Naleen, Mulgore (TDB 12.1.0)
(9697001,63073,0,1,0,0,0,0,2201.07,280.155,39.1889,0,120,0,0,1,0,0,0,0,0),                -- Ansel Fincap, Tirisfal Glades (TDB 12.1.0)
(9697002,63075,0,1,0,0,0,0,-5576.8,-499.059,403.972,1.95702,120,0,0,1,0,0,0,0,0),         -- Grady Bannson, Dun Morogh (TDB 12.1.0)
(9697003,63077,530,1,0,0,0,0,-4208.71,-12507.5,45.249,6.06466,300,0,0,1,0,0,0,0,0),       -- Lehna, Azuremyst Isle (pandaria)
(9697004,63080,530,1,0,0,0,0,9487.78,-6819.15,16.4924,0.246753,300,0,0,1,0,0,0,0,0),      -- Jarson Everlong, Eversong Woods (pandaria)
(9697005,66815,646,1,0,0,0,0,856.13,508.818,-62.5991,4.73275,120,0,0,1,0,0,0,0,0),        -- Bordin Steadyfist, Deepholm (TDB 12.1.0)
(9697006,66819,1,1,0,0,0,0,5269.79,-3534.61,1595.53,3.22234,120,0,0,1,0,0,0,0,0),         -- Brok, Mount Hyjal (TDB 12.1.0)
(9697007,66822,0,1,0,0,0,0,-4152.23,-5420.39,17.6737,2.31928,120,0,0,1,0,0,0,0,0),        -- Goz Banefury, Twilight Highlands (TDB 12.1.0)
(9697008,40917,0,1,0,0,0,0,-6793.86,4196,-480.039,2.3911,300,0,0,1,0,0,0,0,0);            -- Legionnaire Nazgrim, Shimmering Expanse (pandaria)

-- Ice Stone (Ahune's summoning stone), The Slave Pens, Midsummer Fire Festival only (event 1) (TDB 12.1.0)
DELETE FROM `game_event_gameobject` WHERE `guid` = 9697000;
DELETE FROM `gameobject` WHERE `guid` = 9697000;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`) VALUES
(9697000,187882,547,6,0,0,-69.9045,-162.245,-2.36656,2.42601,0,0,0.936673,0.350206,120,255,1);
INSERT INTO `game_event_gameobject` (`eventEntry`,`guid`) VALUES (1,9697000);

-- Quest links for the newly spawned givers (Questie (MoP); TDB 12.1.0 agrees where noted)
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((63075,31548),(63075,31549),(63075,31551),(63077,31556),(63077,31568),(63077,31569),
(63067,31573),(63067,31574),(63067,31575),(63067,31831),(63073,31576),(63073,31577),(63073,31578),(63080,31580),(63080,31581),(63080,31824),
(66819,31972),(66815,31973),(66822,31974));
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(63075,31548), -- Learning the Ropes: Grady Bannson
(63075,31549), -- On The Mend: Grady Bannson
(63075,31551), -- Got one!: Grady Bannson
(63077,31556), -- Learning the Ropes: Lehna
(63077,31568), -- On The Mend: Lehna
(63077,31569), -- Got one!: Lehna
(63067,31573), -- Learning the Ropes: Naleen
(63067,31574), -- On The Mend: Naleen
(63067,31575), -- Got one!: Naleen
(63067,31831), -- Level Up!: Naleen
(63073,31576), -- Learning the Ropes: Ansel Fincap
(63073,31577), -- On The Mend: Ansel Fincap
(63073,31578), -- Got one!: Ansel Fincap
(63080,31580), -- On The Mend: Jarson Everlong
(63080,31581), -- Got one!: Jarson Everlong
(63080,31824), -- Level Up!: Jarson Everlong
(66819,31972), -- Brok: Brok (Questie; TDB 12.1.0)
(66815,31973), -- Bordin Steadyfist: Bordin Steadyfist (Questie; TDB 12.1.0)
(66822,31974); -- Goz Banefury: Goz Banefury (Questie; TDB 12.1.0)

DELETE FROM `creature_questender` WHERE (`id`,`quest`) IN ((66819,31972),(66815,31973),(66822,31974),(40917,25632));
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(66819,31972), -- Brok: Brok (Questie; TDB 12.1.0)
(66815,31973), -- Bordin Steadyfist: Bordin Steadyfist (Questie; TDB 12.1.0)
(66822,31974), -- Goz Banefury: Goz Banefury (Questie; TDB 12.1.0)
(40917,25632); -- Swift Approach: Legionnaire Nazgrim (Questie; TDB 12.1.0)

DELETE FROM `gameobject_questender` WHERE `id` = 187882 AND `quest` = 11691;
INSERT INTO `gameobject_questender` (`id`,`quest`) VALUES
(187882,11691); -- Summon Ahune: Ice Stone (Questie; TDB 12.1.0, 4.4.2, 3.3.5)

UPDATE `creature_template` SET `npcflag` = `npcflag` | 2 WHERE `entry` IN (66815,66819,66822);
