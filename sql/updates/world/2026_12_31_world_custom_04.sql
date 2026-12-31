-- Creatures LoA scripts and we didn't. LoA world DB, GPL v2. Safe to run twice.
-- Blam Turret (46707): quest 27789 Troggish Troubles gave no credit for any of its four waves.
-- Ik'thik Colossus (56703), Right and Left (62941, 62942): their idle animations.
DELETE FROM `smart_scripts` WHERE (`source_type` = 0 AND `entryorguid` IN (46707,56703,62941,62942)) OR (`source_type` = 9 AND `entryorguid` IN (4670700,4670701));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(46707,0,0,1,27,0,100,0,0,0,0,0,0,64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Blam Turret - On Passenger Boarded - Store Target'),
(46707,0,1,2,61,0,100,0,0,0,0,0,0,103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Passenger Boarded - Set Root'),
(46707,0,2,0,61,0,100,0,0,0,0,0,0,80,4670700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Passenger Boarded - Run Script'),
(46707,0,3,0,28,0,100,0,0,0,0,0,0,80,4670701,2,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Passenger Removed - Run Script (ends the waves)'),
(46707,0,4,5,38,0,100,0,1,0,0,0,0,11,87029,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Data Set 1 0 - Cast Troggish Troubles: Summon Ruffian (Random)'),
(46707,0,5,6,61,0,100,0,0,0,0,0,0,11,87031,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Data Set 1 0 - Cast Troggish Troubles: Summon Goon (Random)'),
(46707,0,6,7,61,0,100,0,0,0,0,0,0,11,87029,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Data Set 1 0 - Cast Troggish Troubles: Summon Ruffian (Random)'),
(46707,0,7,8,61,0,100,0,0,0,0,0,0,11,87031,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Data Set 1 0 - Cast Troggish Troubles: Summon Goon (Random)'),
(46707,0,8,9,61,0,100,0,0,0,0,0,0,11,87029,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Data Set 1 0 - Cast Troggish Troubles: Summon Ruffian (Random)'),
(46707,0,9,10,61,0,100,0,0,0,0,0,0,11,87031,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Data Set 1 0 - Cast Troggish Troubles: Summon Goon (Random)'),
(46707,0,10,11,61,0,100,0,0,0,0,0,0,11,87029,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Data Set 1 0 - Cast Troggish Troubles: Summon Ruffian (Random)'),
(46707,0,11,0,61,0,100,0,0,0,0,0,0,11,87031,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - On Data Set 1 0 - Cast Troggish Troubles: Summon Goon (Random)'),
(4670700,9,0,0,0,0,100,0,5000,5000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 1)'),
(4670700,9,1,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 1)'),
(4670700,9,2,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 1)'),
(4670700,9,3,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 1)'),
(4670700,9,4,0,0,0,100,0,5000,5000,0,0,0,33,46737,0,0,0,0,0,12,1,0,0,0,0,0,0,'Blam Turret - Script - Kill Credit Wave 1'),
(4670700,9,5,0,0,0,100,0,5000,5000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 2)'),
(4670700,9,6,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 2)'),
(4670700,9,7,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 2)'),
(4670700,9,8,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 2)'),
(4670700,9,9,0,0,0,100,0,5000,5000,0,0,0,33,46738,0,0,0,0,0,12,1,0,0,0,0,0,0,'Blam Turret - Script - Kill Credit Wave 2'),
(4670700,9,10,0,0,0,100,0,5000,5000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 3)'),
(4670700,9,11,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 3)'),
(4670700,9,12,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 3)'),
(4670700,9,13,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 3)'),
(4670700,9,14,0,0,0,100,0,5000,5000,0,0,0,33,46739,0,0,0,0,0,12,1,0,0,0,0,0,0,'Blam Turret - Script - Kill Credit Wave 3'),
(4670700,9,15,0,0,0,100,0,5000,5000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 4)'),
(4670700,9,16,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 4)'),
(4670700,9,17,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 4)'),
(4670700,9,18,0,0,0,100,0,10000,10000,0,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Set Data 1 0 (wave 4)'),
(4670700,9,19,0,0,0,100,0,5000,5000,0,0,0,33,46740,0,0,0,0,0,12,1,0,0,0,0,0,0,'Blam Turret - Script - Kill Credit Wave 4'),
(4670701,9,0,0,0,0,100,0,0,0,0,0,0,103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Remove Root'),
(4670701,9,1,0,0,0,100,0,0,0,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blam Turret - Script - Evade'),
(56703,0,0,0,1,0,100,0,1000,2000,2000,3000,0,128,2888,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ik''thik Colossus - Out of Combat - Play Anim Kit 2888'),
(62941,0,0,0,25,0,100,0,0,0,0,0,0,128,3088,0,0,0,0,0,1,0,0,0,0,0,0,0,'Right - On Reset - Play Anim Kit 3088'),
(62942,0,0,0,25,0,100,0,0,0,0,0,0,128,3088,0,0,0,0,0,1,0,0,0,0,0,0,0,'Left - On Reset - Play Anim Kit 3088');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `ScriptName` = '' AND `entry` IN (46707,56703,62941,62942);
-- Triggers and scene figures that must not react to anyone
UPDATE `creature_template` SET `AIName` = 'NullCreatureAI' WHERE `AIName` = '' AND `ScriptName` = '' AND `entry` IN (29110,30413);
UPDATE `creature_template` SET `AIName` = 'PassiveAI' WHERE `AIName` = '' AND `ScriptName` = '' AND `entry` IN (56305,57281);
