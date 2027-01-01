-- The last elites with a script in LoA 5.4.8 and none here that the game can use (#333).
-- Kor'kron Loyalist (39609): the gossip option calls the battle worg. Shan Kien (68339) kneels and can't be attacked.
-- Grand Magister Rommath (68586) comes along on the Dalaran assassination quests 32403-32406; Magister Surdiel (68716) gives his credit
-- when the Tear of the Sin'dorei (135330) is used on him.
-- Aeonaxx (50062): immune to crowd control, as LoA's boss_aeonaxx.
DELETE FROM `smart_scripts` WHERE (`source_type`=0 AND `entryorguid` IN (39609,68339,68586,68716)) OR (`source_type`=9 AND `entryorguid`=6858600);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(39609,0,0,1,62,0,100,0,11245,0,0,0,0,85,74031,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kor\'kron Loyalist - On Gossip Option 0 Selected - Invoker Cast Message For Garrosh: Summon Battleworg'),
(39609,0,1,0,61,0,100,0,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kor\'kron Loyalist - On Link - Close Gossip'),
(68339,0,0,1,11,0,100,0,0,0,0,0,0,18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shan Kien - On Respawn - Not attackable'),
(68339,0,1,0,61,0,100,0,0,0,0,0,0,90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shan Kien - On Respawn - Not attackable'),
(68586,0,0,0,19,0,100,0,32403,0,0,0,0,85,135127,2,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath - Invoker cast 135127'),
(68586,0,1,0,19,0,100,0,32404,0,0,0,0,85,135128,2,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath - Invoker cast 135128'),
(68586,0,2,0,19,0,100,0,32405,0,0,0,0,85,135130,2,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath - Invoker cast 135130'),
(68586,0,3,0,19,0,100,0,32406,0,0,0,0,85,135131,2,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath - Invoker cast 135131'),
(68586,0,4,0,1,0,100,0,0,0,600000,600000,0,11,79849,2,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath - Cast 79849'),
(68586,0,5,0,54,0,100,0,0,0,0,0,0,80,6858600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath - Call timed action list 6858600'),
(68716,0,0,1,8,0,100,1,135330,0,0,0,0,33,68716,0,0,0,0,0,7,0,0,0,0,0,0,0,'Magister Surdiel - Kill credit 68716'),
(68716,0,1,2,61,0,100,0,0,0,0,0,0,1,0,0,1,0,0,0,7,0,0,0,0,0,0,0,'Magister Surdiel - Talk 0'),
(68716,0,2,0,61,0,100,0,0,0,0,0,0,41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magister Surdiel - Despawn'),
(6858600,9,0,0,0,0,100,0,1000,1000,0,0,0,59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath (Script) - Set run'),
(6858600,9,1,0,0,0,100,0,0,0,0,0,0,114,0,0,0,0,0,0,1,0,0,0,0,34,0,0,'Grand Magister Rommath (Script) - Move forward'),
(6858600,9,2,0,0,0,100,0,8000,8000,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath (Script) - Talk 0'),
(6858600,9,3,0,0,0,100,0,1000,1000,0,0,0,12,68636,3,90000,0,0,0,8,0,0,0,5799.22,812.475,662.021,1.50236,'Grand Magister Rommath (Script) - Summon 68636'),
(6858600,9,4,0,0,0,100,0,7000,7000,0,0,0,114,0,0,0,0,0,0,1,0,0,0,0,5,0,0,'Grand Magister Rommath (Script) - Move forward'),
(6858600,9,5,0,0,0,100,0,500,500,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath (Script) - Talk 1'),
(6858600,9,6,0,0,0,100,0,500,500,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Grand Magister Rommath (Script) - Despawn');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (39609,68339,68586,68716) AND `ScriptName`='';

DELETE FROM `creature_text` WHERE `entry` IN (68586,68716);
INSERT INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(68586,0,0,'Aethas, this way! Into the portal!',12,0,100,0,0,34275,'Grand Magister Rommath'),
(68586,1,0,'Enter the portal!',41,0,100,0,0,0,'Grand Magister Rommath'),
(68716,0,0,'I hope the Horde has a place for another mage...',12,0,100,0,0,0,'Magister Surdiel');

UPDATE `creature_template` SET `mechanic_immune_mask`=`mechanic_immune_mask`|545331827 WHERE `entry`=50062;

-- The portal Rommath opens, and the Loyalist's gossip option.
DELETE FROM `creature_template` WHERE `entry`=68636;
INSERT INTO `creature_template` (`entry`,`modelid1`,`name`,`minlevel`,`maxlevel`,`exp`,`faction_A`,`faction_H`,`npcflag`,`scale`,`unit_class`,`unit_flags`,`type`,`type_flags`,`InhabitType`) VALUES
(68636,30615,'Rommath\'s Portal',90,90,4,35,35,0,1,1,512,10,1611661392,3);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=11245 AND `OptionID`=0;
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionType`,`OptionNpcflag`) VALUES
(11245,0,0,'Use my wolf to reach Garrosh',1,1);
