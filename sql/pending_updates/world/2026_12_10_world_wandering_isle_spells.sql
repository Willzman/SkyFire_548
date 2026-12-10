-- Wandering Isle quest spells from LoA-Pandaria-Playerbots (GPL v2): src/server/scripts/Pandaria/zone_wandering_island_spells.cpp
DELETE FROM `spell_script_names` WHERE `spell_id` IN (105156, 105157, 105158) AND `ScriptName` = 'spell_lit_brazier_of_flame';
DELETE FROM `spell_script_names` WHERE `spell_id` = 108958 AND `ScriptName` = 'spell_feet_of_fury';
DELETE FROM `spell_script_names` WHERE `spell_id` = 104127 AND `ScriptName` = 'spell_monkey_wisdom';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(105156, 'spell_lit_brazier_of_flame'),  -- The Challenger's Fires (29664): a brazier gives no second credit
(105157, 'spell_lit_brazier_of_flame'),
(105158, 'spell_lit_brazier_of_flame'),
(108958, 'spell_feet_of_fury'),          -- Master Li Fei: Feet of Fury strikes his target
(104127, 'spell_monkey_wisdom');         -- the monkey's sayings
