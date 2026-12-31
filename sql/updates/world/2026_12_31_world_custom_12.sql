-- Getting In With the Bloodsail (26624) makes the Bloodsail Buccaneers friendly with a spell nothing implemented: the
-- pirates of Your First Day as a Pirate (26631) and the quests after it attacked instead of talking.
-- 139962 (Seeking Zin'jun, 31774) is the same kind of spell.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (81310, 139962);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(81310, 'spell_gen_set_faction_standing'),
(139962, 'spell_gen_set_faction_standing');
