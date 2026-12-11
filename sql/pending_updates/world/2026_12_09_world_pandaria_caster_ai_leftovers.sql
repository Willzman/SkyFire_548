-- Pandaria casters the generator left without AI (reports/pandaria-caster-ai-plan.tsv, 66 rows with no actions).
-- 60 of them need none: friendly pet tamers (Heal Battle Pets), fishermen (Water Gliding), monk trainees and
-- festival NPCs whose spells are ambient or quest-scene effects (fireworks, meditation, Spinning Crane Kick shows),
-- triggers and pets. The six below have real combat spells; each spell's cast time, range and targets were read from
-- the client DBCs (Spell, SpellMisc, SpellEffect, SpellCastTimes, SpellRange). Timers are our choice. Safe to run twice.
-- Dusklight Ranger: Pitch-tipped Arrow (instant, 100 yd). Ba-Bam: BA-BAM! (3 s cast) and Rocket Barrage. Akkalou (druid):
-- Rejuvenation, Healing Rain, Healing Touch as his health drops. Jade Sentinel: Jade Smash (3 s, frontal knockback).
-- Yalia Sagewhisper and Omnia Priests (friendly): Power Word: Fortitude on themselves.
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (62123, 62466, 66932, 64852, 62303, 62790) AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (62123, 62466, 66932, 64852, 62303, 62790) AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(62123, 0, 0, 0, 0, 0, 100, 0, 2000, 5000, 12000, 16000, 0, 11, 129119, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Dusklight Ranger - In Combat - Cast ''Pitch-tipped Arrow'''),
(62466, 0, 0, 0, 0, 0, 100, 0, 6000, 9000, 14000, 18000, 0, 11, 121879, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Ba-Bam - In Combat - Cast ''BA-BAM!'''),
(62466, 0, 1, 0, 0, 0, 100, 0, 12000, 15000, 20000, 25000, 0, 11, 121961, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Ba-Bam - In Combat - Cast ''Rocket Barrage'''),
(66932, 0, 0, 0, 2, 0, 100, 0, 0, 75, 14000, 18000, 0, 11, 12160, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Akkalou - Between 0-75% Health - Cast ''Rejuvenation'''),
(66932, 0, 1, 0, 2, 0, 100, 0, 0, 60, 20000, 25000, 0, 11, 83504, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Akkalou - Between 0-60% Health - Cast ''Healing Rain'''),
(66932, 0, 2, 0, 2, 0, 100, 0, 0, 35, 15000, 20000, 0, 11, 11431, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Akkalou - Between 0-35% Health - Cast ''Healing Touch'''),
(64852, 0, 0, 0, 0, 0, 100, 0, 5000, 8000, 12000, 16000, 0, 11, 126822, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Jade Sentinel - In Combat - Cast ''Jade Smash'''),
(62303, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 13864, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Yalia Sagewhisper - Out of Combat - Cast ''Power Word: Fortitude'''),
(62790, 0, 0, 0, 1, 0, 100, 0, 1000, 3000, 600000, 600000, 0, 11, 13864, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Omnia Priest - Out of Combat - Cast ''Power Word: Fortitude''');
