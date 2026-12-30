-- 10-player health of two Pandaria raid bosses. Their scripts used to set it by hand:
-- Gara'jal 117.8 million, Zor'lok 174.5 million (base health of a level 93 boss: 436,137).
UPDATE `creature_template` SET `Health_mod` = 270.1 WHERE `entry` = 60143;
UPDATE `creature_template` SET `Health_mod` = 400.1 WHERE `entry` = 62980;
-- Sha of Pride and Sun Tenderheart were level 90 on 10/25-player normal; raid bosses are 93, like on the other
-- difficulties. Health_mod is lowered to keep their health (base 393,941 at level 90, 436,137 at 93).
UPDATE `creature_template` SET `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 881.6 WHERE `entry` = 71734;
UPDATE `creature_template` SET `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 232.5 WHERE `entry` = 71480;
UPDATE `creature_difficulty_stats` SET `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 2730.7 WHERE `entry` = 71734 AND `difficulty` = 4;
