-- Lion's Landing scenario (Alliance, map 1103, LFG 590): instance script and the NPCs players talk to
-- (instance_krasarang_beach.cpp, shared with Domination Point). MADE UP from the client data, see the script's
-- header. Safe to run twice.
DELETE FROM `instance_template` WHERE `map` = 1103;
INSERT INTO `instance_template` (`map`, `parent`, `script`, `allowMount`) VALUES (1103, 0, 'instance_lions_landing_scenario', 1);

-- Daggin Windbeard (flight master, step 1) and Admiral Taylor (steps 2 and 5) were not spawned on the map.
-- MADE UP positions: Daggin beside the Golden Gryphon where the LFG entrance puts players (lfg_dungeon_template 590),
-- Taylor at the north end of the docks, past the S.H.A.R.K. sappers, rocketeers and medics; both on the navmesh.
DELETE FROM `creature` WHERE `guid` IN (9925300, 9925301);
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`) VALUES
(9925300, 68226, 1103, 4096, 0, 0, 0, 0, -1183.00, -1188.00, 37.50, 0.70, 300, 0, 0, 1, 0, 0, 0, 0, 0),
(9925301, 68685, 1103, 4096, 0, 0, 0, 0, -1080.00, -1000.00, 5.35, 4.30, 300, 0, 0, 1, 0, 0, 0, 0, 0);

-- Daggin Windbeard, Mishka, Sully "The Pickle" McLeary and Admiral Taylor (Legwork). Daggin also stands in
-- Krasarang: outside the scenario maps the helper leaves his normal gossip and flight paths alone.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1, `AIName` = '', `ScriptName` = 'npc_krasarang_beach_helper'
WHERE `entry` IN (68226, 68870, 68883, 68685);
