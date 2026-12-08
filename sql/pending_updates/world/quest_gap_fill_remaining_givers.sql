-- Quest gap fill: quest givers that no emulator database spawns, placed from QuestieDB (step 2 of the quest gap plan)
--   Obalis 66824 (Grand Master Pet Tamer, Uldum), Stone Cold Trixxy 66466 (Grand Master Pet Tamer, Winterspring) and
--   Anduin Wrynn 58609 (Temple of the Red Crane, Krasarang Wilds) had templates and quest links but no spawn anywhere.
--   Positions: QuestieDB's MoP corrections (zone percentages) turned into world coordinates with WorldMapArea.dbc;
--     height from the server's map files, checked against nearby spawns. None of the three areas has phasing.
--   Quest relations: TrinityCore 12.1.0, plus Questie (MoP) for 31975.
-- Isle of Thunder, Forge Ahead! (32292, 32587, 32722, 32724; owner's call 2026-12-08): Scout Captain Elsia 70551 (Horde)
--   and Scout Captain Daelin 70552 (Alliance) at Questie's raw position (58.4, 42), the Shado-Pan Garrison, approximate.
--   Each is shown to one faction only, the way this island already does it: aura 65052 (invisibility type 8, which the
--   island's Horde aura 65053 detects) and 65499 (type 9, Alliance aura 65497), as on our other Isle of Thunder spawns.
--   Daelin's faction 14 (hostile) becomes 35, as in TrinityCore 12.1.0. Enders from TrinityCore 12.1.0 / Questie.
-- Children's Week: the orphans are summoned by the Orphan Whistle, so they need quest links, not spawns.
--   Blood Elf Orphan 22817 starts 10960 during Children's Week (event 10), like its 10951 and 10963 (Questie).
--   (The Human Orphan's 1479, 1558 and 1687 were replaced by 29093, 29106 and 29107 in Cataclysm: removed, not linked.)
-- GUIDs 9698200-9698204. Safe to run twice.

DELETE FROM `creature` WHERE `guid` BETWEEN 9698200 AND 9698204;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,
`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9698200,66824,1,1,0,0,0,0,-9763.42,-1061.52,44.69,0,300,0,0,1,0,0,0,0,0), -- Obalis, Uldum (QuestieDB 56.56, 42)
(9698201,66466,1,1,0,0,0,0,6148.43,-5028.53,789.25,0,300,0,0,1,0,0,0,0,0), -- Stone Cold Trixxy, Winterspring (65.64, 64.52)
(9698202,58609,870,1,0,0,0,0,-1193.23,1049.95,21.97,0,300,0,0,1,0,0,0,0,0), -- Anduin Wrynn, Krasarang Wilds (40.49, 34.65)
(9698203,70551,1064,1,0,0,0,0,6990.29,5239.08,84.25,3.5,300,0,0,1,0,0,0,0,0), -- Scout Captain Elsia, Isle of Thunder (58.4, 42)
(9698204,70552,1064,1,0,0,0,0,6992.29,5236.08,84.25,3.5,300,0,0,1,0,0,0,0,0); -- Scout Captain Daelin, same spot

UPDATE `creature_template` SET `faction_A`=35, `faction_H`=35 WHERE `entry`=70552; -- Scout Captain Daelin (was 14, hostile)

DELETE FROM `creature_addon` WHERE `guid` BETWEEN 9698203 AND 9698204;
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES
(9698203,0,0,0,0,0,'65052'), -- Elsia: Horde only
(9698204,0,0,0,0,0,'65499'); -- Daelin: Alliance only

DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((66824,31970),(66824,31971),(66824,31985),(66824,31986),(66466,31975));
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(66824,31970), -- Grand Master Obalis
(66824,31971), -- Grand Master Obalis
(66824,31985), -- The Triumphant Return (Alliance)
(66824,31986), -- The Triumphant Return (Horde)
(66466,31975); -- The Returning Champion

DELETE FROM `creature_questender` WHERE (`id`,`quest`) IN ((66824,31970),(66824,31971),(58609,30375),(70551,32292),(70552,32587),(70551,32722),(70552,32724));
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(66824,31970), -- Grand Master Obalis
(66824,31971), -- Grand Master Obalis
(58609,30375), -- Sea Snakes
(70551,32292), -- Forge Ahead! (Horde)
(70552,32587), -- Forge Ahead! (Alliance)
(70551,32722), -- Forge Ahead! (Horde)
(70552,32724); -- Forge Ahead! (Alliance)

DELETE FROM `game_event_creature_quest` WHERE `id`=22817 AND `quest`=10960;
INSERT INTO `game_event_creature_quest` (`eventEntry`,`id`,`quest`) VALUES
(10,22817,10960); -- When I Grow Up... (Children's Week)
