-- GENERATED combat AI for Pandaria creatures that had spells in spell1-8 but no AI (reports/script-audit.csv, "spells";
-- owner 2026-12-09: spells from client data). Made by tools/pathaudit/gen_caster_ai.py: every spell is read from the
-- client DBCs (Spell, SpellMisc, SpellEffect, SpellCastTimes, SpellCooldowns, SpellDuration) and cast by what it does:
--   enemy spell on the victim: cast spells every 3-6 s plus the cast time, spells with a cooldown at that cooldown,
--   instant spells every 8-12 s; area spells around the caster when the victim is within 8 yd; charges at 8-25 yd;
--   self heals below 40% health; short self buffs in combat; Stealth and long armor buffs out of combat.
-- Passive, hidden, script-only, summon and utility spells are not cast. Only creatures with no AIName and no
-- ScriptName are changed. Safe to run twice.

-- ==== The Jade Forest
-- 59839 Xiao
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 59839 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 59839 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(59839, 0, 0, 0, 0, 0, 100, 0, 4000, 9000, 8000, 10400, 0, 11, 117830, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Xiao - In Combat - Cast ''Throw Brew'''),
(59839, 0, 1, 0, 0, 0, 100, 0, 2000, 5000, 4500, 7500, 0, 11, 102998, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Xiao - In Combat - Cast ''Throw Rice''');

-- 61557 Slingtail Treeleaper
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 61557 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 61557 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(61557, 0, 0, 0, 0, 0, 100, 0, 4000, 9000, 6000, 7800, 0, 11, 115062, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Slingtail Treeleaper - In Combat - Cast ''Throw Spear''');

-- 62647 Lan Hua
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62647 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62647 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62647, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 85625, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Lan Hua - In Combat - Cast ''Cleave'''),
(62647, 0, 1, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 108262, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Lan Hua - Within 0-8 Range - Cast ''Spinning Kick'''),
(62647, 0, 2, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 8078, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Lan Hua - Within 0-8 Range - Cast ''Thunderclap''');

-- 62649 Crimson Peony
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62649 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62649 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62649, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 130783, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Crimson Peony - In Combat - Cast ''Blackout Kick'''),
(62649, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 130782, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Crimson Peony - In Combat - Cast ''Tiger Palm''');

-- 62650 White Orchid
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62650 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62650 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62650, 0, 0, 0, 2, 0, 100, 0, 0, 40, 15000, 20000, 0, 11, 130770, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'White Orchid - Between 0-40% Health - Cast ''Healing Mists'''),
(62650, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 130784, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'White Orchid - In Combat - Cast ''Rising Sun Kick'''),
(62650, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 130782, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'White Orchid - In Combat - Cast ''Tiger Palm''');

-- 62653 Jade
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62653 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62653 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62653, 0, 0, 0, 2, 0, 100, 0, 0, 40, 15000, 20000, 0, 11, 130770, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Jade - Between 0-40% Health - Cast ''Healing Mists'''),
(62653, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 130784, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Jade - In Combat - Cast ''Rising Sun Kick'''),
(62653, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 130782, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Jade - In Combat - Cast ''Tiger Palm''');

-- 62655 Zhang Oxfoot
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62655 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62655 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62655, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 85625, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Zhang Oxfoot - In Combat - Cast ''Cleave'''),
(62655, 0, 1, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 108262, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Zhang Oxfoot - Within 0-8 Range - Cast ''Spinning Kick'''),
(62655, 0, 2, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 8078, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Zhang Oxfoot - Within 0-8 Range - Cast ''Thunderclap''');

-- 62945 Bloodthirsty Prowler
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62945 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62945 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62945, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 31289, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Bloodthirsty Prowler - In Combat - Cast ''Claw'''),
(62945, 0, 1, 0, 0, 0, 100, 0, 4000, 9000, 30000, 39000, 0, 11, 129325, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Bloodthirsty Prowler - In Combat - Cast ''Pounce'''),
(62945, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 24331, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Bloodthirsty Prowler - In Combat - Cast ''Rake''');

-- 63357 Greenstone Monk
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 63357 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 63357 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(63357, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 40505, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Greenstone Monk - In Combat - Cast ''Cleave'''),
(63357, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 95826, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Greenstone Monk - In Combat - Cast ''Shoot''');

-- 64269 Sha of Doubt Portal
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64269 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64269 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64269, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 125463, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Sha of Doubt Portal - Out of Combat - Cast ''Blown Portal''');

-- 65842 Strongarm Medic
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65842 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65842 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65842, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 131067, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Strongarm Medic - In Combat - Cast ''Inject Toxin'''),
(65842, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 131068, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Strongarm Medic - In Combat - Cast ''Inject Toxin''');

-- 66280 Garrosh'ar Peon
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66280 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66280 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66280, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 15572, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Garrosh''ar Peon - In Combat - Cast ''Sunder Armor''');

-- 66633 Ruukti
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66633 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66633 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66633, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 131145, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Ruukti - In Combat - Cast ''Bloody Prey'''),
(66633, 0, 1, 0, 0, 0, 100, 0, 4000, 9000, 8000, 10400, 0, 11, 2649, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Ruukti - In Combat - Cast ''Growl''');

-- 66901 Succubus
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66901 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66901 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66901, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 131485, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Succubus - Within 0-8 Range - Cast ''Crack the Whip''');

-- 67199 Arboretum Defender
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 67199 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 67199 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(67199, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 23337, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Arboretum Defender - In Combat - Cast ''Shoot'''),
(67199, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 95826, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Arboretum Defender - In Combat - Cast ''Shoot''');

-- ==== Valley of the Four Winds
-- 59830 Ko-Yan Na
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 59830 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 59830 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(59830, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 79853, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ko-Yan Na - In Combat - Cast ''Evasion'''),
(59830, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 79852, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Ko-Yan Na - In Combat - Cast ''Eviscerate'''),
(59830, 0, 2, 0, 0, 0, 100, 0, 4000, 9000, 45000, 58500, 0, 11, 60842, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Ko-Yan Na - In Combat - Cast ''Expose Armor'''),
(59830, 0, 3, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 60195, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Ko-Yan Na - In Combat - Cast ''Sinister Strike''');

-- 59831 Jooru Elderblade
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 59831 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 59831 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(59831, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 79822, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Jooru Elderblade - Within 0-8 Range - Cast ''Holy Nova'''),
(59831, 0, 1, 0, 0, 0, 100, 0, 2000, 5000, 5500, 8500, 0, 11, 9734, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Jooru Elderblade - In Combat - Cast ''Holy Smite'''),
(59831, 0, 2, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 48168, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Jooru Elderblade - Out of Combat - Cast ''Inner Fire''');

-- 66306 Blacktalon Agent
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66306 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66306 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66306, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 30000, 30000, 0, 11, 86603, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Blacktalon Agent - Out of Combat - Cast ''Stealth''');

-- 66695 Echoweb Hatchling
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66695 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66695 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66695, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 131021, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Echoweb Hatchling - In Combat - Cast ''Premature''');

-- 66716 Toothbreaker
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66716 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66716 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66716, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 745, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Toothbreaker - In Combat - Cast ''Web''');

-- ==== Krasarang Wilds
-- 60536 Dextrous Izissha
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 60536 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 60536 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(60536, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 90958, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Dextrous Izissha - In Combat - Cast ''Evasion'''),
(60536, 0, 1, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 119077, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Dextrous Izissha - Within 0-8 Range - Cast ''Fluid Like Water'''),
(60536, 0, 2, 0, 0, 0, 100, 0, 2000, 5000, 5000, 8000, 0, 11, 119078, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Dextrous Izissha - In Combat - Cast ''Still Waters Run Deep''');

-- 60539 Tukka-Tuk
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 60539 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 60539 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(60539, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 119506, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Tukka-Tuk - In Combat - Cast ''Kick You'''),
(60539, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 119511, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Tukka-Tuk - In Combat - Cast ''Pound You'''),
(60539, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 119504, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Tukka-Tuk - In Combat - Cast ''Punch You''');

-- 60540 Huck Wheelbarrow
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 60540 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 60540 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(60540, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 119526, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Huck Wheelbarrow - In Combat - Cast ''Wheel Punch'''),
(60540, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 119540, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Huck Wheelbarrow - In Combat - Cast ''Wheelbarrow Roll''');

-- 60544 Thelonius
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 60544 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 60544 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(60544, 0, 0, 0, 9, 0, 100, 0, 8, 25, 15000, 20000, 0, 11, 119500, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Thelonius - Within 8-25 Range - Cast ''Flying Serpent Kick'''),
(60544, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 119498, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Thelonius - In Combat - Cast ''Uppercut''');

-- 62982 Mindbender
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62982 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62982 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62982, 0, 0, 0, 0, 0, 100, 0, 4000, 9000, 6000, 7800, 0, 11, 63619, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Mindbender - In Combat - Cast ''Shadowcrawl''');

-- 65738 Whitescale Cranefish
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65738 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65738 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65738, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 129307, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Whitescale Cranefish - In Combat - Cast ''Thousand Nibbles''');

-- 65739 Bluescale Cranefish
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65739 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65739 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65739, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 129307, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Bluescale Cranefish - In Combat - Cast ''Thousand Nibbles''');

-- 65740 Redscale Cranefish
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65740 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65740 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65740, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 129307, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Redscale Cranefish - In Combat - Cast ''Thousand Nibbles''');

-- 65741 Greenscale Cranefish
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 65741 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 65741 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(65741, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 129307, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Greenscale Cranefish - In Combat - Cast ''Thousand Nibbles''');

-- 66867 Wild Seahorse
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66867 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66867 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66867, 0, 0, 0, 9, 0, 100, 0, 8, 25, 15000, 20000, 0, 11, 93497, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Wild Seahorse - Within 8-25 Range - Cast ''Bubble Charge''');

-- 66936 Clawlord Kril'mandar
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66936 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66936 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66936, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 4500, 7500, 0, 11, 75017, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Clawlord Kril''mandar - In Combat - Cast ''Curse of Doom'''),
(66936, 0, 1, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 81173, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Clawlord Kril''mandar - In Combat - Cast ''Frenzy'''),
(66936, 0, 2, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 19643, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Clawlord Kril''mandar - In Combat - Cast ''Mortal Strike'''),
(66936, 0, 3, 0, 0, 0, 100, 0, 2000, 5000, 4000, 7000, 0, 11, 46983, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Clawlord Kril''mandar - In Combat - Cast ''Water Bolt''');

-- ==== Unga Ingoo
-- 62469 Unga Totem
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62469 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62469 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62469, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 121890, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Unga Totem - In Combat - Cast ''Eyes See You''');

-- 62488 Grooka Grooka
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62488 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62488 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62488, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 4500, 7500, 0, 11, 121931, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Grooka Grooka - In Combat - Cast ''Flamethrower'''),
(62488, 0, 1, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 115006, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Grooka Grooka - In Combat - Cast ''Hozen Rage'''),
(62488, 0, 2, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 121484, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Grooka Grooka - Within 0-8 Range - Cast ''Ook''em''');

-- 62492 Unga Totemchipper
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62492 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62492 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62492, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 6000, 9000, 0, 11, 9532, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Unga Totemchipper - In Combat - Cast ''Lightning Bolt''');

-- 62495 Unga Villager
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62495 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62495 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62495, 0, 0, 0, 0, 0, 100, 0, 1000, 3000, 15000, 20000, 0, 11, 119683, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Unga Villager - In Combat - Cast ''Ook the Village!'''),
(62495, 0, 1, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 119681, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Unga Villager - In Combat - Cast ''Ooked in the Dook!''');

-- 62557 Unga Totem
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 62557 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 62557 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62557, 0, 0, 0, 0, 0, 100, 0, 3000, 7000, 8000, 12000, 0, 11, 121890, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Unga Totem - In Combat - Cast ''Eyes See You''');

-- 66195 Unga Rocket Surgeon
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 66195 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 66195 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(66195, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 130205, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Unga Rocket Surgeon - Within 0-8 Range - Cast ''Rocket Blast''');

-- ==== Brewmoon Festival
-- 64089 Xuen Shield Bearer
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 64089 AND `AIName` = '' AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 64089 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(64089, 0, 0, 0, 9, 0, 100, 0, 0, 8, 10000, 15000, 0, 11, 125039, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Xuen Shield Bearer - Within 0-8 Range - Cast ''Taunt''');

