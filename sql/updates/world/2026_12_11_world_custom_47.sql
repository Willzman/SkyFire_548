-- Pandaria creatures with spells in their template but no AI (gap list item 4, script audit "spells").
-- All 54 are friendly or neutral: 20 battle pet tamers (Heal Battle Pets belongs to pet battles), fishing, flying and
-- travel trainers and pets need nothing. Neither LoA nor pandaria_5.4.8 scripts any of them. These get SmartAI made
-- from their own template spells, each spell's targets read from the client's SpellEffect data: Klaxxi helpers,
-- friendly fighters and healers, sparring monks, plus ambient effects (Seething Hatred's emerge, Thunder Hold's
-- explosions, Pera Firestone's fireworks). The meditating Monk Trainees (67021) already have their Meditating aura.
-- Skipped: Kil'ruk (Sonic Divebomb is a vehicle-style jump), Mistweaver Monk (Soothing Mist needs conditions),
-- Dreadspinner Hatchling, Diamond, Pounder, Dog.
-- Safe to run twice; only creatures without AI or a C++ script are changed.
-- 66788 Sra'thik Subjugate
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66788 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66788 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66788, 0, 0, 0, 9, 0, 100, 0, 0, 8, 15000, 22000, 0, 11, 127373, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Sra''thik Subjugate - Within 0-8 Range - Cast ''Unstable Serum''');
-- 66790 Zan'thik Subjugate
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66790 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66790 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66790, 0, 0, 0, 9, 0, 100, 0, 0, 8, 15000, 22000, 0, 11, 127373, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Zan''thik Subjugate - Within 0-8 Range - Cast ''Unstable Serum''');
-- 66773 Xaril the Poisoned Mind
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66773 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66773 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66773, 0, 0, 0, 0, 0, 100, 0, 4000, 7000, 14000, 18000, 0, 11, 131340, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Xaril the Poisoned Mind - In Combat - Cast ''Xaril''s Fire Potion'''),
(66773, 0, 1, 0, 2, 0, 100, 0, 0, 50, 25000, 30000, 0, 11, 131344, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Xaril the Poisoned Mind - Between 0-50% Health - Cast ''Xaril''s Healing Potion''');
-- 63604 Ban Bearheart
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63604 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63604 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63604, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 79927, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ban Bearheart - Out of Combat - Cast ''Earth Shield'''),
(63604, 0, 1, 0, 74, 0, 100, 0, 0, 60, 8000, 12000, 30, 11, 11986, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Ban Bearheart - Friendly at 60% Health - Cast ''Healing Wave''');
-- 64540 Anduin Wrynn
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64540 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64540 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64540, 0, 0, 0, 74, 0, 100, 0, 0, 60, 6000, 9000, 30, 11, 126400, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Anduin Wrynn - Friendly at 60% Health - Cast ''Flash Heal''');
-- 62154 Lin Silentstrike
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62154 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62154 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62154, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 3500, 5500, 0, 11, 124030, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Lin Silentstrike - In Combat - Cast ''Flaming Bolt''');
-- 64434 Grohl Grohl
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64434 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64434 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64434, 0, 0, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 11, 42177, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Grohl Grohl - On Aggro - Cast ''Alert Drums''');
-- 65927 Chut Sri Nu
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65927 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65927 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65927, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 129002, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Chut Sri Nu - Within 0-8 Range - Cast ''Spinning Crane Kick''');
-- 66217 Siat Honeydew
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66217 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66217 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66217, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 129002, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Siat Honeydew - Within 0-8 Range - Cast ''Spinning Crane Kick''');
-- 66998 Jinho the Wind Breaker
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66998 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66998 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66998, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 129002, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Jinho the Wind Breaker - Within 0-8 Range - Cast ''Spinning Crane Kick''');
-- 64101 Taijing the Cyclone
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64101 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64101 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64101, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 129002, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Taijing the Cyclone - Within 0-8 Range - Cast ''Spinning Crane Kick''');
-- 66947 Monk Trainee
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66947 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66947 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66947, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 4000, 7000, 0, 11, 131575, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Monk Trainee - In Combat - Cast ''Throw Rock''');
-- 67066 Monk Trainee
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 67066 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 67066 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(67066, 0, 0, 0, 9, 0, 100, 0, 0, 8, 12000, 16000, 0, 11, 131617, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Monk Trainee - Within 0-8 Range - Cast ''Spinning Crane Kick''');
-- 66943 Serpent Statue
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66943 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66943 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66943, 0, 0, 0, 74, 0, 100, 0, 0, 70, 6000, 9000, 30, 11, 131572, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Serpent Statue - Friendly at 70% Health - Cast ''Soothing Mist''');
-- 61024 Seething Hatred
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 61024 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 61024 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(61024, 0, 0, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 11, 127653, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Seething Hatred - On Respawn - Cast ''Sha Emerge'''),
(61024, 0, 1, 0, 37, 0, 100, 0, 0, 0, 0, 0, 0, 11, 127653, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Seething Hatred - On AI Init - Cast ''Sha Emerge''');
-- 66742 Thunder Hold Fire Effects Bunny - Scorched Ground
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66742 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66742 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66742, 0, 0, 0, 1, 0, 100, 0, 2000, 8000, 6000, 14000, 0, 11, 130423, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Thunder Hold Fire Effects Bunny - Scorched Ground - Out of Combat - Cast ''Explosion''');
-- 64480 Pera Firestone
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64480 AND `AIName` IN ('', 'SmartAI') AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64480 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64480, 0, 0, 0, 1, 0, 100, 0, 20000, 60000, 120000, 240000, 0, 11, 11540, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Pera Firestone - Out of Combat - Cast ''Blue Firework'''),
(64480, 0, 1, 0, 1, 0, 100, 0, 50000, 90000, 120000, 240000, 0, 11, 6668, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Pera Firestone - Out of Combat - Cast ''Red Firework'''),
(64480, 0, 2, 0, 1, 0, 100, 0, 80000, 120000, 120000, 240000, 0, 11, 11543, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Pera Firestone - Out of Combat - Cast ''Red, White and Blue Firework'''),
(64480, 0, 3, 0, 1, 0, 100, 0, 110000, 150000, 120000, 240000, 0, 11, 128227, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Pera Firestone - Out of Combat - Cast ''Serpent''s Heart Firework'''),
(64480, 0, 4, 0, 1, 0, 100, 0, 140000, 180000, 120000, 240000, 0, 11, 128228, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Pera Firestone - Out of Combat - Cast ''Grand Celebration Firework'''),
(64480, 0, 5, 0, 1, 0, 100, 0, 170000, 210000, 120000, 240000, 0, 11, 128229, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Pera Firestone - Out of Combat - Cast ''Celestial Firework''');
