-- Older-zone creatures with spells in their template but no AI (gap list item 4, second half). The generator
-- (tools/pathaudit/gen_caster_ai.py --old) already covered most; these are the hostile ones it could not place,
-- each spell's targets read from the client's SpellEffect data. The rest of its skipped list are friendly quest
-- NPCs, pets, scripted event casts (Madrigosa, Sylvanas, Malfurion, the Defias Digger's tunnel) and pet-bar spells
-- (Cower, Growl), which need no AI. Ulduar casts use the 10- or 25-player spell by difficulty.
-- Safe to run twice; only creatures without AI or a C++ script are changed.
-- 118 Prowler
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 118 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 118 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(118, 0, 0, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 11, 24604, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Prowler - On Aggro - Cast ''Furious Howl''');
-- 2033 Elder Nightsaber
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 2033 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 2033 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(2033, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 30000, 30000, 0, 11, 24450, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Elder Nightsaber - Out of Combat - Cast ''Prowl''');
-- 17202 Infected Nightstalker Runt
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 17202 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 17202 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(17202, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 30000, 30000, 0, 11, 24450, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Infected Nightstalker Runt - Out of Combat - Cast ''Prowl''');
-- 11789 Deep Borer
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 11789 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 11789 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(11789, 0, 0, 0, 0, 0, 100, 0, 3000, 6000, 9000, 13000, 0, 11, 3391, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Deep Borer - In Combat - Cast ''Thrash''');
-- 17197 Root Thresher
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 17197 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 17197 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(17197, 0, 0, 0, 0, 0, 100, 0, 3000, 6000, 9000, 13000, 0, 11, 3391, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Root Thresher - In Combat - Cast ''Thrash''');
-- 9879 Entropic Horror
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 9879 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 9879 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(9879, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 120000, 120000, 0, 11, 2602, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Entropic Horror - Out of Combat - Cast ''Fire Shield''');
-- 22500 Void Hound
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 22500 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 22500 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(22500, 0, 0, 0, 0, 0, 100, 0, 3000, 6000, 10000, 14000, 0, 11, 36406, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Void Hound - In Combat - Cast ''Double Breath''');
-- 21267 Mana Beast
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 21267 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 21267 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(21267, 0, 0, 0, 9, 0, 100, 0, 0, 8, 12000, 16000, 0, 11, 36484, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Mana Beast - Within 0-8 Range - Cast ''Mana Burn''');
-- 33526 Ironroot Lasher
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 33526 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 33526 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(33526, 0, 0, 0, 0, 0, 100, 2, 2000, 4000, 15000, 18000, 0, 11, 63240, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ironroot Lasher - In Combat - Cast ''Ironroot Thorns'' (10 player)'),
(33526, 0, 1, 0, 0, 0, 100, 4, 2000, 4000, 15000, 18000, 0, 11, 63553, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ironroot Lasher - In Combat - Cast ''Ironroot Thorns'' (25 player)');
-- 33527 Nature's Blade
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 33527 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 33527 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(33527, 0, 0, 0, 0, 0, 100, 2, 4000, 7000, 12000, 16000, 0, 11, 63247, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Nature''s Blade - In Combat - Cast ''Living Tsunami'' (10 player)'),
(33527, 0, 1, 0, 0, 0, 100, 4, 4000, 7000, 12000, 16000, 0, 11, 63568, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Nature''s Blade - In Combat - Cast ''Living Tsunami'' (25 player)');
-- 33884 Corrupted Duskrat
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 33884 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 33884 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(33884, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 60000, 60000, 0, 11, 63939, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Corrupted Duskrat - Out of Combat - Cast ''Darkshore Corruption''');
-- 39390 Twilight Drake
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 39390 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 39390 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(39390, 0, 0, 0, 0, 0, 100, 0, 5000, 8000, 12000, 16000, 0, 11, 76817, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Twilight Drake - In Combat - Cast ''Twilight Breath''');
-- 41117 Sira'kess Sea Witch
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 41117 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 41117 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(41117, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 15000, 20000, 0, 11, 76861, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Sira''kess Sea Witch - In Combat - Cast ''Weaken Flesh''');
-- 41273 Horghast Flarecrazed
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 41273 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 41273 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(41273, 0, 0, 0, 9, 0, 100, 0, 8, 25, 15000, 20000, 0, 11, 80576, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Horghast Flarecrazed - Within 8-25 Range - Cast ''Shadowstep''');
-- 44769 Twilight Desecrator
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 44769 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 44769 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(44769, 0, 0, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 11, 32064, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Twilight Desecrator - On Aggro - Cast ''Battle Shout''');
-- 54073 Flamewaker Hound Master
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 54073 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 54073 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(54073, 0, 0, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 11, 100778, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Flamewaker Hound Master - On Aggro - Cast ''Release The Hounds!''');
-- 22067 Scryer Dragonhawk
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 22067 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 22067 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(22067, 0, 0, 0, 0, 0, 100, 0, 3000, 6000, 10000, 14000, 0, 11, 20712, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Scryer Dragonhawk - In Combat - Cast ''Flame Breath''');
