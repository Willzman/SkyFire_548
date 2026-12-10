-- Sunsong Ranch farm, Valley of the Four Winds (npc_sunsong_farm_plot, spell_sunsong_plant_crop,
-- spell_sunsong_rusty_watering_can in zone_valley_of_the_four_winds.cpp). Safe to run twice.
-- MADE UP: no source has the farm. The 8 plots stand on the cleared west half of the field, where 8 sniffed
-- "Ripe Striped Melon" (66129, someone's crops, unusable: their spell click was Ride Vehicle) stood; their
-- positions match Questie's Tilled Soil positions for a farm with 2, 4 and 8 slots (QuestieDB mopNPCFixes 58563).
-- The east half keeps the debris of the not-yet-expanded farm, as on a new character's farm.

-- The plot: Untilled Soil, clicked through gossip instead of its Ride Vehicle spell click.
UPDATE `creature_template` SET `npcflag` = 1, `AIName` = '', `ScriptName` = 'npc_sunsong_farm_plot' WHERE `entry` = 58562;
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` = 58562 AND `spell_id` = 46598;

DELETE FROM `creature` WHERE `guid` BETWEEN 9504490 AND 9504497 AND `id` IN (66129, 58562);
DELETE FROM `creature` WHERE `guid` BETWEEN 9925200 AND 9925207;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`) VALUES
(9925200, 58562, 870, 1, 0, 0, 0, 0, -166.280, 636.965, 165.492, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925201, 58562, 870, 1, 0, 0, 0, 0, -171.543, 637.844, 165.492, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925202, 58562, 870, 1, 0, 0, 0, 0, -171.727, 642.276, 165.492, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925203, 58562, 870, 1, 0, 0, 0, 0, -166.521, 641.210, 165.492, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925204, 58562, 870, 1, 0, 0, 0, 0, -172.071, 646.583, 165.492, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925205, 58562, 870, 1, 0, 0, 0, 0, -166.536, 645.502, 165.492, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925206, 58562, 870, 1, 0, 0, 0, 0, -166.623, 649.691, 165.492, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0),
(9925207, 58562, 870, 1, 0, 0, 0, 0, -172.089, 650.839, 165.492, 0, 60, 0, 0, 1, 0, 0, 0, 0, 0);

-- Seeds: Plant EZ-Gro Green Cabbage, Green Cabbage, Juicycrunch Carrot, Scallions, Mogu Pumpkin, Red Blossom Leek,
-- Pink Turnip, White Turnip, Witchberries, Jade Squash, Striped Melon (client Spell.dbc names); and the can.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (115347, 111102, 123361, 123388, 123485, 123535, 123565, 123568, 129974, 129976, 129978, 111108);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(115347, 'spell_sunsong_plant_crop'),
(111102, 'spell_sunsong_plant_crop'),
(123361, 'spell_sunsong_plant_crop'),
(123388, 'spell_sunsong_plant_crop'),
(123485, 'spell_sunsong_plant_crop'),
(123535, 'spell_sunsong_plant_crop'),
(123565, 'spell_sunsong_plant_crop'),
(123568, 'spell_sunsong_plant_crop'),
(129974, 'spell_sunsong_plant_crop'),
(129976, 'spell_sunsong_plant_crop'),
(129978, 'spell_sunsong_plant_crop'),
(111108, 'spell_sunsong_rusty_watering_can');
