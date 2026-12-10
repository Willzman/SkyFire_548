-- GENERATED combat AI for Pandaria creatures that had spells in spell1-8 but no AI (reports/script-audit.csv, "spells";
-- owner 2026-12-09: spells from client data). Made by tools/pathaudit/gen_caster_ai.py: every spell is read from the
-- client DBCs (Spell, SpellMisc, SpellEffect, SpellCastTimes, SpellCooldowns, SpellDuration) and cast by what it does:
--   enemy spell on the victim: cast spells every 3-6 s plus the cast time, spells with a cooldown at that cooldown,
--   instant spells every 8-12 s; area spells around the caster when the victim is within 8 yd; charges at 8-25 yd;
--   self heals below 40% health; short self buffs in combat; Stealth and long armor buffs out of combat.
-- Passive, hidden, script-only, summon and utility spells are not cast. Only creatures with no AIName and no
-- ScriptName are changed. Safe to run twice.

-- ==== Kun-Lai Summit
-- 59578 Grummle Trail Guide
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 59578 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 59578 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(59578, 0, 0, 0, 0, 0, 100, 0, 4000, 9000, 6000, 7800, 0, 11, 26281, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Grummle Trail Guide - In Combat - Cast ''Taunt''');

-- 59593 Grummle Trail Guide
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 59593 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 59593 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(59593, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 16509, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Grummle Trail Guide - In Combat - Cast ''Rend'''),
(59593, 0, 1, 0, 0, 0, 100, 0, 4000, 9000, 6000, 7800, 0, 11, 26281, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Grummle Trail Guide - In Combat - Cast ''Taunt''');

-- 59877 Experienced Guide
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 59877 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 59877 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(59877, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 131652, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Experienced Guide - In Combat - Cast ''Fist Smash''');

-- 60090 Cho Cho the Wicked
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 60090 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 60090 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(60090, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 120947, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Cho Cho the Wicked - In Combat - Cast ''Cho Cho Go Go!'''),
(60090, 0, 1, 0, 0, 0, 100, 0, 2000, 5000, 5000, 8000, 0, 11, 120951, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Cho Cho the Wicked - In Combat - Cast ''Stop Trap''');

-- 60370 Angry Monkey Totem
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 60370 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 60370 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(60370, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 116472, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Angry Monkey Totem - In Combat - Cast ''Eyes of the Idol''');

-- 60775 Gnoll Decoy
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 60775 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 60775 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(60775, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 4000, 7000, 0, 11, 79721, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Gnoll Decoy - In Combat - Cast ''Explosive Shot''');

-- 63372 Guardian of the Peak
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63372 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63372 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63372, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 12024, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Guardian of the Peak - In Combat - Cast ''Net'''),
(63372, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 23337, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Guardian of the Peak - In Combat - Cast ''Shoot''');

-- 63447 Mogu Statue
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63447 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63447 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63447, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 126232, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Mogu Statue - Within 0-8 Range - Cast ''Crushing Stomp''');

-- 66101 Monk Trainee
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66101 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66101 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66101, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 5000, 8000, 0, 11, 130060, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Monk Trainee - In Combat - Cast ''Throw Rock''');

-- 66186 Luckydo
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66186 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66186 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66186, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 130160, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Luckydo - Out of Combat - Cast ''Luckydo''');

-- 66191 Luckydo
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66191 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66191 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66191, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 130166, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Luckydo - Out of Combat - Cast ''Luckydo''');

-- 66197 Luckydo
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66197 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66197 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66197, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 130180, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Luckydo - Out of Combat - Cast ''Luckydo''');

-- 66721 Piqua
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66721 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66721 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66721, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 581, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Piqua - Out of Combat - Cast ''Winter Wolf''');

-- 66986 Monk Trainee
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66986 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66986 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66986, 0, 0, 0, 9, 0, 100, 0, 8, 25, 15000, 20000, 0, 11, 131656, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Monk Trainee - Within 8-25 Range - Cast ''Roll''');

-- 67092 Master Chow
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 67092 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 67092 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(67092, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 131962, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Master Chow - In Combat - Cast ''Slow Fall''');

-- 67095 Master Yeoh
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 67095 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 67095 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(67095, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 131962, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Master Yeoh - In Combat - Cast ''Slow Fall''');

-- ==== Townlong Steppes
-- 60801 Jung Duk
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 60801 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 60801 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(60801, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 130388, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Jung Duk - Out of Combat - Cast ''Empowering Flames'''),
(60801, 0, 1, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 128809, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Jung Duk - Out of Combat - Cast ''Wounded Pride''');

-- 61010 The Blade
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 61010 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 61010 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(61010, 0, 0, 0, 9, 0, 100, 0, 8, 25, 15000, 20000, 0, 11, 126601, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'The Blade - Within 8-25 Range - Cast ''Sword Charge''');

-- 62192 Keg Bomb
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62192 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62192 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62192, 0, 0, 0, 9, 0, 100, 0, 8, 25, 15000, 20000, 0, 11, 121010, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Keg Bomb - Within 8-25 Range - Cast ''Keg Bomb''');

-- 62354 Fei Li
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62354 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62354 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62354, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 79849, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Fei Li - Out of Combat - Cast ''Molten Armor''');

-- 62380 Snow Blossom
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62380 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62380 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62380, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 122950, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - Out of Combat - Cast ''Frost Armor''');

-- 62546 Protector Yi
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62546 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62546 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62546, 0, 0, 0, 9, 0, 100, 0, 8, 25, 15000, 20000, 0, 11, 97164, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - Within 8-25 Range - Cast ''Charge'''),
(62546, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 78660, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Devastate'''),
(62546, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 132169, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Storm Bolt'''),
(62546, 0, 3, 0, 0, 0, 100, 0, 4000, 9000, 30000, 39000, 0, 11, 107570, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Storm Bolt'''),
(62546, 0, 4, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 76622, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Sunder Armor'''),
(62546, 0, 5, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 85240, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Sundering Cleave''');

-- 62781 Snow Blossom
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62781 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62781 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62781, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 6136, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - In Combat - Cast ''Chilled'''),
(62781, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 15122, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - In Combat - Cast ''Counterspell'''),
(62781, 0, 2, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 122950, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - Out of Combat - Cast ''Frost Armor'''),
(62781, 0, 3, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 15532, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - Within 0-8 Range - Cast ''Frost Nova'''),
(62781, 0, 4, 0, 0, 0, 100, 0, 2000, 5000, 6000, 9000, 0, 11, 129032, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - In Combat - Cast ''Frostbolt''');

-- 62802 Taoshi
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62802 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62802 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62802, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 79862, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Taoshi - In Combat - Cast ''Backstab'''),
(62802, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 79863, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Taoshi - In Combat - Cast ''Hemorrhage''');

-- 62804 Lao-Chin the Iron Belly
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62804 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62804 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62804, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 128846, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Lao-Chin the Iron Belly - Within 0-8 Range - Cast ''Clash'''),
(62804, 0, 1, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 123063, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Lao-Chin the Iron Belly - Within 0-8 Range - Cast ''Keg Smash'''),
(62804, 0, 2, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 128787, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Lao-Chin the Iron Belly - Within 0-8 Range - Cast ''Leg Sweep''');

-- 62806 Ban Bearheart
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62806 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62806 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62806, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 17172, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Ban Bearheart - In Combat - Cast ''Hex''');

-- 62825 Yalia Sagewhisper
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62825 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62825 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62825, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 8000, 11000, 0, 11, 17142, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - In Combat - Cast ''Holy Fire'''),
(62825, 0, 1, 0, 0, 0, 100, 0, 2000, 5000, 5500, 8500, 0, 11, 15238, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - In Combat - Cast ''Holy Smite'''),
(62825, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 129033, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - In Combat - Cast ''Mind Flay'''),
(62825, 0, 3, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 129035, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - In Combat - Cast ''Pain Suppression'''),
(62825, 0, 4, 0, 0, 0, 100, 0, 1000, 3000, 30000, 40000, 0, 11, 122808, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - In Combat - Cast ''Power Word: Shield'''),
(62825, 0, 5, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 22884, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - Within 0-8 Range - Cast ''Psychic Scream''');

-- 62834 Snow Blossom
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62834 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62834 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62834, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 122950, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - Out of Combat - Cast ''Frost Armor''');

-- 63128 Blackguard Battlemaster
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63128 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63128 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63128, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 180000, 240000, 0, 11, 129020, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Battlemaster - In Combat - Cast ''Avatar'''),
(63128, 0, 1, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 128750, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Battlemaster - Within 0-8 Range - Cast ''Bladestorm'''),
(63128, 0, 2, 0, 0, 0, 100, 0, 4000, 9000, 45000, 58500, 0, 11, 60108, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Battlemaster - In Combat - Cast ''Heroic Leap'''),
(63128, 0, 3, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 60109, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Battlemaster - In Combat - Cast ''Heroic Leap'''),
(63128, 0, 4, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 32736, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Battlemaster - In Combat - Cast ''Mortal Strike'''),
(63128, 0, 5, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 123287, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Battlemaster - In Combat - Cast ''Pummel''');

-- 63136 Blackguard Brewmaster
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63136 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63136 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63136, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 128846, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Brewmaster - Within 0-8 Range - Cast ''Clash'''),
(63136, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 123367, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Brewmaster - In Combat - Cast ''Expel Harm'''),
(63136, 0, 2, 0, 0, 0, 100, 0, 1000, 3000, 30000, 40000, 0, 11, 128849, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Brewmaster - In Combat - Cast ''Guard'''),
(63136, 0, 3, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 128828, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Brewmaster - In Combat - Cast ''Healing Spheres'''),
(63136, 0, 4, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 123063, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Brewmaster - Within 0-8 Range - Cast ''Keg Smash'''),
(63136, 0, 5, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 128787, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blackguard Brewmaster - Within 0-8 Range - Cast ''Leg Sweep''');

-- 63616 Tenwu of the Red Smoke
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63616 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63616 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63616, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 130315, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Tenwu of the Red Smoke - In Combat - Cast ''Detection''');

-- 63904 Lao-Chin the Iron Belly
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63904 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63904 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63904, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 128846, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Lao-Chin the Iron Belly - Within 0-8 Range - Cast ''Clash'''),
(63904, 0, 1, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 123063, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Lao-Chin the Iron Belly - Within 0-8 Range - Cast ''Keg Smash'''),
(63904, 0, 2, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 128787, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Lao-Chin the Iron Belly - Within 0-8 Range - Cast ''Leg Sweep''');

-- 63905 Chao the Voice
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63905 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63905 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63905, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 180000, 240000, 0, 11, 107574, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Chao the Voice - In Combat - Cast ''Avatar'''),
(63905, 0, 1, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 122990, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Chao the Voice - Out of Combat - Cast ''Battle Stance'''),
(63905, 0, 2, 0, 1, 0, 100, 0, 1000, 3000, 240000, 240000, 0, 11, 7366, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Chao the Voice - Out of Combat - Cast ''Berserker Stance'''),
(63905, 0, 3, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 120445, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Chao the Voice - Within 0-8 Range - Cast ''Bladestorm'''),
(63905, 0, 4, 0, 0, 0, 100, 0, 1000, 3000, 120000, 160000, 0, 11, 118038, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Chao the Voice - In Combat - Cast ''Die by the Sword'''),
(63905, 0, 5, 0, 0, 0, 100, 0, 4000, 9000, 45000, 58500, 0, 11, 60108, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Chao the Voice - In Combat - Cast ''Heroic Leap''');

-- 63906 Protector Yi
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63906 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63906 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63906, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 180000, 180000, 0, 11, 7164, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - Out of Combat - Cast ''Defensive Stance'''),
(63906, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 78660, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Devastate'''),
(63906, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 132169, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Storm Bolt'''),
(63906, 0, 3, 0, 0, 0, 100, 0, 4000, 9000, 30000, 39000, 0, 11, 107570, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Storm Bolt'''),
(63906, 0, 4, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 76622, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Sunder Armor'''),
(63906, 0, 5, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 85240, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Protector Yi - In Combat - Cast ''Sundering Cleave''');

-- 63907 Snow Blossom
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63907 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63907 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63907, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 6136, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - In Combat - Cast ''Chilled'''),
(63907, 0, 1, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 122950, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - Out of Combat - Cast ''Frost Armor'''),
(63907, 0, 2, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 15532, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - Within 0-8 Range - Cast ''Frost Nova'''),
(63907, 0, 3, 0, 0, 0, 100, 0, 2000, 5000, 4000, 7000, 0, 11, 23102, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - In Combat - Cast ''Frostbolt'''),
(63907, 0, 4, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 121547, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Snow Blossom - In Combat - Cast ''Polymorph: Sheep''');

-- 63908 Ban Bearheart
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63908 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63908 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63908, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 17172, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Ban Bearheart - In Combat - Cast ''Hex''');

-- 63909 Yalia Sagewhisper
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63909 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63909 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63909, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 8000, 11000, 0, 11, 17142, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - In Combat - Cast ''Holy Fire'''),
(63909, 0, 1, 0, 0, 0, 100, 0, 2000, 5000, 5500, 8500, 0, 11, 15498, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - In Combat - Cast ''Holy Smite''');

-- 63910 Fei Li
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63910 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63910 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63910, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 79857, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Fei Li - Within 0-8 Range - Cast ''Blast Wave'''),
(63910, 0, 1, 0, 0, 0, 100, 0, 2000, 5000, 6000, 9000, 0, 11, 79854, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Fei Li - In Combat - Cast ''Fireball'''),
(63910, 0, 2, 0, 0, 0, 100, 0, 2000, 5000, 6000, 9000, 0, 11, 79856, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Fei Li - In Combat - Cast ''Flamestrike'''),
(63910, 0, 3, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 79849, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Fei Li - Out of Combat - Cast ''Molten Armor'''),
(63910, 0, 4, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 79848, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Fei Li - In Combat - Cast ''Molten Armor'''),
(63910, 0, 5, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 121547, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Fei Li - In Combat - Cast ''Polymorph: Sheep''');

-- 64473 Wu Kao Rogue
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64473 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64473 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64473, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 30981, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Rogue - In Combat - Cast ''Crippling Poison'''),
(64473, 0, 1, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 128919, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Rogue - In Combat - Cast ''Evasion'''),
(64473, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 128918, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Rogue - In Combat - Cast ''Eviscerate'''),
(64473, 0, 3, 0, 0, 0, 100, 0, 4000, 9000, 45000, 58500, 0, 11, 60842, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Rogue - In Combat - Cast ''Expose Armor'''),
(64473, 0, 4, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 128903, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Rogue - In Combat - Cast ''Garrote'''),
(64473, 0, 5, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 128904, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Rogue - In Combat - Cast ''Garrote - Silence'''),
(64473, 0, 6, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 128910, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Rogue - In Combat - Cast ''Shadowstep''');

-- 64474 Wu Kao Hawkmaster
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64474 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64474 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64474, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 5000, 8000, 0, 11, 128937, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Hawkmaster - In Combat - Cast ''Aimed Shot'''),
(64474, 0, 1, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 128961, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Hawkmaster - Within 0-8 Range - Cast ''Explosive Trap Effect'''),
(64474, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 80016, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Wu Kao Hawkmaster - In Combat - Cast ''Hunter''s Mark''');

-- 64802 Yakrat
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64802 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64802 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64802, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 130388, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Yakrat - Out of Combat - Cast ''Empowering Flames''');

-- 65373 Li Vera
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65373 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65373 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65373, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 79849, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Li Vera - Out of Combat - Cast ''Molten Armor''');

-- 66938 Odd'nirok
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66938 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66938 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66938, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 5500, 8500, 0, 11, 37054, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Odd''nirok - In Combat - Cast ''Water Bolt'''),
(66938, 0, 1, 0, 0, 0, 100, 0, 2000, 5000, 5000, 8000, 0, 11, 78799, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Odd''nirok - In Combat - Cast ''Wave Crash''');

-- 66940 Icy Orb
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66940 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66940 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66940, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 4000, 7000, 0, 11, 131545, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Icy Orb - In Combat - Cast ''Icy Shards''');

-- ==== Dread Wastes
-- 61302 Agitated Seedstealer
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 61302 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 61302 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(61302, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 6000, 9000, 0, 11, 120429, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Agitated Seedstealer - In Combat - Cast ''Throw Volatile Orb''');

-- 62588 Kil'ruk the Wind-Reaver
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62588 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62588 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62588, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 30000, 40000, 0, 11, 131698, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Kil''ruk the Wind-Reaver - In Combat - Cast ''Shadow Power''');

-- 63071 Skeer the Bloodseeker
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63071 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63071 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63071, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 15284, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Skeer the Bloodseeker - In Combat - Cast ''Cleave'''),
(63071, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 9080, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Skeer the Bloodseeker - In Combat - Cast ''Hamstring'''),
(63071, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 57846, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Skeer the Bloodseeker - In Combat - Cast ''Heroic Strike''');

-- 63783 Eye of the Empress
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63783 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63783 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63783, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 30000, 40000, 0, 11, 131698, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Eye of the Empress - In Combat - Cast ''Shadow Power''');

-- 63871 Ringtail Bandit
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63871 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63871 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63871, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 127357, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ringtail Bandit - Out of Combat - Cast ''Seek and Destroy'''),
(63871, 0, 1, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 127359, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ringtail Bandit - Out of Combat - Cast ''Seek and Destroy'''),
(63871, 0, 2, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 127358, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ringtail Bandit - Out of Combat - Cast ''Seek and Destroy'''),
(63871, 0, 3, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 124735, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ringtail Bandit - Out of Combat - Cast ''Stealin'' Some Honey!''');

-- 64583 Klaxxi Traitor
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64583 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64583 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64583, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 126598, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Klaxxi Traitor - Out of Combat - Cast ''Traitors Mark''');

-- 65512 Warlord Gurthan Controller
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65512 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65512 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65512, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 30000, 40000, 0, 11, 131698, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Warlord Gurthan Controller - In Combat - Cast ''Shadow Power''');

-- 66755 Shrouded Cetacean
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66755 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66755 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66755, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 131103, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shrouded Cetacean - In Combat - Cast ''Bite''');

-- 66782 Iyyokuk the Lucid
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66782 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66782 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66782, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 125004, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Iyyokuk the Lucid - In Combat - Cast ''Sonic Blast''');

-- 66935 Clamstok
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66935 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66935 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66935, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 4500, 7500, 0, 11, 90325, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Clamstok - In Combat - Cast ''Slam''');

-- ==== Vale of Eternal Blossoms
-- 59379 Shao-Tien Surveyor
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 59379 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 59379 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(59379, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 5500, 8500, 0, 11, 127487, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Surveyor - In Combat - Cast ''Rain of Shadow'''),
(59379, 0, 1, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 127486, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Surveyor - In Combat - Cast ''Shadow Empowerment'''),
(59379, 0, 2, 0, 1, 0, 100, 0, 1000, 3000, 30000, 30000, 0, 11, 86603, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Surveyor - Out of Combat - Cast ''Stealth'''),
(59379, 0, 3, 0, 0, 0, 100, 0, 4000, 9000, 6000, 7800, 0, 11, 127484, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Surveyor - In Combat - Cast ''Succumb to Shadows''');

-- 63641 Shao-Tien Torturer
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63641 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63641 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63641, 0, 0, 0, 0, 0, 100, 0, 4000, 9000, 6000, 7800, 0, 11, 127482, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Torturer - In Combat - Cast ''Melt Flesh'''),
(63641, 0, 1, 0, 0, 0, 100, 0, 4000, 9000, 12000, 15600, 0, 11, 127483, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Torturer - In Combat - Cast ''Torture Mind''');

-- 63947 Shao-Tien Subjugator
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63947 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63947 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63947, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 6000, 9000, 0, 11, 126284, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Subjugator - In Combat - Cast ''Elemental Destruction'''),
(63947, 0, 1, 0, 0, 0, 100, 0, 4000, 9000, 6000, 7800, 0, 11, 126277, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Subjugator - In Combat - Cast ''Forceful Kick'''),
(63947, 0, 2, 0, 0, 0, 100, 0, 4000, 9000, 9000, 11700, 0, 11, 126261, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shao-Tien Subjugator - In Combat - Cast ''Subjugate''');

-- 64584 Dawnchaser Brave
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64584 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64584 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64584, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 95826, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Dawnchaser Brave - In Combat - Cast ''Shoot''');

-- 64587 Horde Peacekeeper
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64587 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64587 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64587, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 18328, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Horde Peacekeeper - Within 0-8 Range - Cast ''Incapacitating Shout'''),
(64587, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 19643, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Horde Peacekeeper - In Combat - Cast ''Mortal Strike'''),
(64587, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 81210, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Horde Peacekeeper - In Combat - Cast ''Net'''),
(64587, 0, 3, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 23337, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Horde Peacekeeper - In Combat - Cast ''Shoot'''),
(64587, 0, 4, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 15618, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Horde Peacekeeper - In Combat - Cast ''Snap Kick''');

-- 64976 Brownie
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64976 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64976 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64976, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 31279, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Brownie - In Combat - Cast ''Swipe''');

-- 66687 Spider Egg
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66687 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66687 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66687, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 131013, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Spider Egg - Within 0-8 Range - Cast ''Egg Sac Splat''');

-- 66726 Stormlash
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66726 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66726 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66726, 0, 0, 0, 9, 0, 100, 0, 0, 8, 25000, 37500, 0, 11, 122, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Stormlash - Within 0-8 Range - Cast ''Frost Nova''');

-- 66975 Anduin Wrynn
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66975 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66975 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66975, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 38660, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Anduin Wrynn - Within 0-8 Range - Cast ''Fear''');

-- ==== The Veiled Stair
-- 65160 Blacktalon Watcher
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65160 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65160 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65160, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 30000, 30000, 0, 11, 86603, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blacktalon Watcher - Out of Combat - Cast ''Stealth''');

-- ==== Shado-Pan Monastery
-- 59741 Shado-Pan Guardian
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 59741 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 59741 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(59741, 0, 0, 0, 0, 0, 100, 0, 4000, 9000, 6000, 7800, 0, 11, 106421, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Shado-Pan Guardian - In Combat - Cast ''Palm Strike''');

-- 62236 Ban Bearheart
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62236 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62236 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62236, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 30000, 30000, 0, 11, 58506, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ban Bearheart - Out of Combat - Cast ''Stealth''');

-- ==== Siege of Niuzao Temple
-- 61965 Sap Puddle
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 61965 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 61965 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(61965, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 120593, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Sap Puddle - Within 0-8 Range - Cast ''Sap Puddle''');

