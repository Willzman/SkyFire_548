-- 10-player health of two Pandaria raid bosses. Their scripts used to set it by hand:
-- Gara'jal 117.8 million, Zor'lok 174.5 million (base health of a level 93 boss: 436,137).
UPDATE `creature_template` SET `Health_mod` = 270.1 WHERE `entry` = 60143;
UPDATE `creature_template` SET `Health_mod` = 400.1 WHERE `entry` = 62980;
