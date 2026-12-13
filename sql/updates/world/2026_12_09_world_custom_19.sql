-- Old Serra'kis (4830), Blackfathom Deeps: boss with no AI in SkyFire, LoA, TrinityCore 4.4.2 or 12.1.
-- New SmartAI, written from the client data (no script source exists to port):
--   Encounter Journal: encounter 447 "Old Serra'kis", section 4385 "Leech Pulse": "Serra'kis leeches
--     health from all nearby players, inflicting Shadow damage and healing himself every $8434t1 seconds."
--   Spell 8434 Leech Pulse (Spell.dbc / SpellEffect.dbc): aura 23 (periodic trigger spell), period 4000 ms,
--     triggers 8433 Leech Pulse (effect 9, health leech in an area around the caster).
-- So the whole fight is: put 8434 on himself when he enters combat; it pulses 8433 every 4 seconds.
-- Leaving combat (evade) removes the aura. Safe to run twice.
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 4830;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 4830 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(4830, 0, 0, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 11, 8434, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Old Serra''kis - On Aggro - Cast Leech Pulse (periodic 8433 every 4 s) on self');
