-- Sylvanas' Music Box (item 52253, reward of quest 24918) did nothing when used: no
-- spell_script_names row for 73331.
-- From upstream SkyFire PR 1983; its Flippable Table, Hardened Shell, Celestial Defender's
-- Medallion and Spectral Grog rows are left out, we already bind those (spell_item_mop.cpp).
DELETE FROM `spell_script_names` WHERE `spell_id` = 73331;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(73331, 'spell_item_sylvanas_music_box');
