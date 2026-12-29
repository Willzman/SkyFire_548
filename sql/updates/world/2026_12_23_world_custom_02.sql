-- Temple of Kotmogu: the orbs grow stronger on their carrier, and say who took them
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_bg_orb_of_power';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(121164, 'spell_bg_orb_of_power'),
(121175, 'spell_bg_orb_of_power'),
(121176, 'spell_bg_orb_of_power'),
(121177, 'spell_bg_orb_of_power');

DELETE FROM `skyfire_string` WHERE `entry` BETWEEN 1988 AND 1995;
INSERT INTO `skyfire_string` (`entry`, `content_default`) VALUES
(1988, '$n has taken the |cFF01DFD7Blue|r orb!'),
(1989, '$n has taken the |cFFBF00FFPurple|r orb!'),
(1990, '$n has taken the |cFF01DF01Green|r orb!'),
(1991, '$n has taken the |cFFFF8000Orange|r orb!'),
(1992, 'The |cFFBF00FFPurple|r orb has been returned!'),
(1993, 'The |cFFFF8000Orange|r orb has been returned!'),
(1994, 'The |cFF01DF01Green|r orb has been returned!'),
(1995, 'The |cFF01DFD7Blue|r orb has been returned!');
