-- Elites and rares that had no script here and have one in another GPL core (issue #333, plan item G2).
-- Only the scripts this core can run as they are; the rest of the list needs SmartAI types we lack (#331)
-- or C++ scripts that are not ported yet.

-- Taskmaster Fizzule: his script is in zone_the_barrens.cpp, the template never named it.
UPDATE `creature_template` SET `ScriptName` = 'npc_taskmaster_fizzule' WHERE `entry` = 7233 AND `ScriptName` = '';

-- ---------------------------------------------------------------------------------------------------------
-- TrinityCore 3.3.5 (TDB): combat spells of old-world rares and elites. Every spell exists in 5.4.8.
-- TC's combat-move cast flag (0x40) has no meaning here and is left out.
-- ---------------------------------------------------------------------------------------------------------
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (1284, 3652, 5935, 13896, 14445, 15444);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1284, 0, 0, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 4, 5883, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Archbishop Benedictus - On Aggro - Play Sound 5883'),
(1284, 0, 1, 0, 0, 0, 100, 0, 0, 0, 2000, 3500, 0, 11, 20695, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Archbishop Benedictus - In Combat - Cast Holy Smite'),
(1284, 0, 2, 0, 9, 0, 100, 0, 0, 8, 3000, 5000, 0, 11, 20694, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Archbishop Benedictus - Within 0-8 Range - Cast Holy Nova'),
(1284, 0, 3, 0, 0, 0, 100, 0, 12000, 18000, 35000, 45000, 0, 11, 20697, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Archbishop Benedictus - In Combat - Cast Power Word: Shield'),
(3652, 0, 0, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 11, 3417, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Trigore the Lasher - On Reset - Cast Thrash'),
(5935, 0, 0, 0, 0, 0, 100, 0, 8000, 12000, 24000, 28000, 0, 11, 11020, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 'Ironeye the Invincible - In Combat - Cast Petrify'),
(13896, 0, 0, 0, 0, 0, 100, 0, 0, 0, 10000, 14000, 0, 11, 7938, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Scalebeard - In Combat - Cast Fatal Bite'),
(14445, 0, 0, 0, 0, 0, 100, 0, 9000, 12000, 9000, 12000, 0, 11, 12533, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Captain Wyrmak - In Combat - Cast Acid Breath'),
(14445, 0, 1, 0, 9, 0, 100, 0, 0, 5, 5000, 8000, 0, 11, 15496, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Captain Wyrmak - Within 0-5 Range - Cast Cleave'),
(15444, 0, 0, 0, 0, 0, 100, 0, 0, 0, 3000, 5000, 0, 11, 13375, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Nozzlespring - In Combat - Cast Fireball'),
(15444, 0, 1, 0, 0, 0, 100, 0, 6000, 9000, 14000, 20000, 0, 11, 15790, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Nozzlespring - In Combat - Cast Arcane Missiles');

-- ---------------------------------------------------------------------------------------------------------
-- LoA: Drakkari Guardian (Drak'Tharon Keep, the Novos event), and two quest flights.
-- LoA's "both dungeon modes" event flags (0x6) mean no difficulty limit and are dropped.
-- ---------------------------------------------------------------------------------------------------------
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (26620, 40358, 43052);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26620, 0, 0, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 2, 1965, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Drakkari Guardian - On Reset - Set Faction 1965'),
(26620, 0, 1, 0, 1, 0, 100, 0, 500, 500, 1000, 1000, 0, 49, 0, 0, 0, 0, 0, 0, 25, 20, 0, 0, 0, 0, 0, 0, 'Drakkari Guardian - Out of Combat - Attack Closest Enemy'),
(26620, 0, 2, 0, 2, 0, 100, 0, 0, 40, 5000, 10000, 0, 11, 47668, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Drakkari Guardian - Between 0-40% Health - Cast Heal'),
(26620, 0, 3, 0, 1, 0, 100, 0, 1000, 1000, 1000, 1000, 0, 28, 49852, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Drakkari Guardian - Out of Combat - Remove Aura Bloody Explosion'),
(26620, 0, 4, 0, 0, 0, 100, 0, 1000, 1000, 1000, 1000, 0, 13, 0, 100, 0, 0, 0, 0, 11, 26623, 30, 0, 0, 0, 0, 0, 'Drakkari Guardian - In Combat - Drop Threat on Scourge Brute'),
(26620, 0, 5, 0, 0, 0, 100, 0, 1000, 1000, 1000, 1000, 0, 13, 0, 100, 0, 0, 0, 0, 11, 26635, 30, 0, 0, 0, 0, 0, 'Drakkari Guardian - In Combat - Drop Threat on Risen Drakkari Warrior'),
(26620, 0, 6, 0, 0, 0, 100, 0, 1000, 1000, 1000, 1000, 0, 13, 0, 100, 0, 0, 0, 0, 11, 26636, 30, 0, 0, 0, 0, 0, 'Drakkari Guardian - In Combat - Drop Threat on Risen Drakkari Soulmage'),
(40358, 0, 0, 1, 62, 0, 100, 0, 11372, 1, 0, 0, 0, 33, 39897, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Dyslix Silvergrub - On Gossip Option 1 - Quest Credit'),
(40358, 0, 1, 2, 61, 0, 100, 0, 0, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Dyslix Silvergrub - On Gossip Option 1 - Close Gossip'),
(40358, 0, 2, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 52, 718, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Dyslix Silvergrub - On Gossip Option 1 - Fly to Westreach Summit'),
(40358, 0, 3, 4, 62, 0, 100, 0, 11372, 2, 0, 0, 0, 33, 39897, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Dyslix Silvergrub - On Gossip Option 2 - Quest Credit'),
(40358, 0, 4, 5, 61, 0, 100, 0, 0, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Dyslix Silvergrub - On Gossip Option 2 - Close Gossip'),
(40358, 0, 5, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 52, 1974, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Dyslix Silvergrub - On Gossip Option 2 - Fly to New Thalanaar'),
(43052, 0, 0, 1, 62, 0, 100, 0, 11789, 1, 0, 0, 0, 52, 2250, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Raskha - On Gossip Option 1 - Fly to Hardwrench Hideaway'),
(43052, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Raskha - On Gossip Option 1 - Close Gossip');

UPDATE `creature_template` SET `AIName` = 'SmartAI'
WHERE `entry` IN (1284, 3652, 5935, 13896, 14445, 15444, 26620, 40358, 43052) AND `ScriptName` = '';

-- The gossip options the two flight scripts answer to (LoA; option 1 of menu 11372 is already here).
DELETE FROM `gossip_menu_option` WHERE (`MenuID` = 11372 AND `OptionID` = 2) OR (`MenuID` = 11789 AND `OptionID` = 1);
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcflag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`) VALUES
(11372, 2, 0, 'Dyslix, I need to get to New Thalanaar!', 40364, 1, 1, 0, 0, 0, 0, '', 0),
(11789, 1, 0, 'Skeezy says he already paid for my flight to Hardwrench Hideaway.  I''m ready to depart.', 44381, 1, 1, 0, 0, 0, 0, '', 0);

-- New Thalanaar is offered while its quest (25479) is taken, as Westreach Summit is for 25478.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 11372 AND `SourceEntry` = 2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15, 11372, 2, 0, 0, 9, 0, 25479, 0, 0, 0, 0, 0, '', 'Dyslix Silvergrub - show the New Thalanaar flight while quest 25479 is taken');
