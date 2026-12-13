-- Monk Transcendence (101643) and Transcendence: Transfer (119996): bind the scripts ported from
-- Legends of Azeroth Pandaria. Without them the spirit did not look like the monk and Transfer
-- (a dummy spell) did nothing. Safe to run twice.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (101643,119996);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(101643,'spell_monk_transcendence'),
(119996,'spell_monk_transcendence_transfer');
