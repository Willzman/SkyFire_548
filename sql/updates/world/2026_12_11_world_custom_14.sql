-- Tak-Tak at Domination Point (68718): gossip with a ride for Rise of an Empire, To the Valley!, Echoes of Thunder
-- and The Kun-Lai Expedition (npc_tak_tak_domination_point). He had no npcflag and no script. Safe to run twice.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1, `AIName` = '', `ScriptName` = 'npc_tak_tak_domination_point' WHERE `entry` = 68718;
