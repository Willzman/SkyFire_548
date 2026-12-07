-- Kirin Tor and Sunreaver Beacons (items 95567 and 95568, rewards of quests 32680 and 32681)
-- cast nothing: no spell_script_names rows for 140295 and 140300.
-- From upstream SkyFire PR 1982; its Party G.R.E.N.A.D.E. and Swarmkeeper's Medallion rows are
-- left out, we already bind those (spell_item_mop.cpp).
DELETE FROM `spell_script_names` WHERE `spell_id` IN (140295, 140300);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(140295, 'spell_gen_isle_of_thunder_beacon'),
(140300, 'spell_gen_isle_of_thunder_beacon');
