-- Domination Point scenario (Horde, map 1102, LFG 595): instance script and the NPCs players talk to or click
-- (instance_krasarang_beach.cpp). MADE UP from the client data, see the script's header. Safe to run twice.
DELETE FROM `instance_template` WHERE `map` = 1102;
INSERT INTO `instance_template` (`map`, `parent`, `script`, `allowMount`) VALUES (1102, 0, 'instance_domination_point_scenario', 1);

-- Kromthar (flight master), Shokia, Shademaster Kiryn and Rivett Clutchpop (Legwork), and the three weapon spots
-- (also used by Lion's Landing). They had no gossip flag; the helper only acts on the two scenario maps.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1, `AIName` = '', `ScriptName` = 'npc_krasarang_beach_helper'
WHERE `entry` IN (68998, 69001, 69000, 68999, 68884, 68885, 68886);
