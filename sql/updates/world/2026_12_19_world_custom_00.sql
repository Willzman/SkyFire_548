-- Kill Command (83381): the script now uses the 5.4.8 client formula, 1.5 * (m1 + 0.938 * the hunter's ranged
-- attack power) (Kill Command 34026's tooltip). The row's extra 1.0 * the pet's own attack power counted it twice.
-- Safe to run twice.
UPDATE `spell_bonus_data` SET `ap_bonus` = 0, `comments` = 'Hunter - Kill Command (AP in spell_hun_kill_command_damage)' WHERE `entry` = 83381;
