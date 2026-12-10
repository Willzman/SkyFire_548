-- "The Alliance Way" (30988), Hogger's minions and "Extinguishing Hope" (26391), from LoA-Pandaria-Playerbots (GPL v2):
-- the scripts in src/server/scripts/EasternKingdoms/zone_elwynn_alliance_way.cpp, bound as that fork binds them.

-- King Varian Wrynn in Stormwind Keep: accepting The Alliance Way summons his escort, Aysa and Jojo. His script runs on
-- SmartAI, so his SmartAI rows ("Where Kings Walk") keep working.
UPDATE `creature_template` SET `ScriptName` = 'npc_king_varian_wrynn' WHERE `entry` = 29611;
-- Aysa Cloudsinger and Jojo Ironbrow, summoned for The Alliance Way
UPDATE `creature_template` SET `ScriptName` = 'npc_ayisa_jojo_alliance_way_quest', `AIName` = '' WHERE `entry` IN (61792, 61793);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (61792, 61793);
-- Minion of Hogger: joins Hogger's fight and casts Adventurer's Rush when it dies
UPDATE `creature_template` SET `ScriptName` = 'npc_minion_of_hogger', `AIName` = '' WHERE `entry` = 46932;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 46932;

-- Summon Varian (120352): moves the player into the escort's phase
DELETE FROM `spell_script_names` WHERE `spell_id` = 120352 AND `ScriptName` = 'spell_summ_varian_alliance_way';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (120352, 'spell_summ_varian_alliance_way');

-- Aysa's lines during Varian's walk (Jojo has none)
DELETE FROM `creature_text` WHERE `entry` = 61792;
INSERT INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(61792,0,0,'Yes. Go on.',12,0,100,273,0,27390,'Aysa Cloudsinger - The Alliance Way'),
(61792,1,0,'Certainly.',12,0,100,273,0,27391,'Aysa Cloudsinger - The Alliance Way'),
(61792,2,0,'Yes... of course.',12,0,100,24,0,27392,'Aysa Cloudsinger - The Alliance Way'),
(61792,3,0,'Careful, $p! You do not want to hurt your new king...',12,0,100,274,0,27393,'Aysa Cloudsinger - The Alliance Way');
