-- Quest credits that nothing gave (gap list item 3). The script audit listed 165 quests whose kill/credit target no
-- script ever credits. 17 are removed content (not in TrinityCore 12 or pandaria_5.4.8), most of the rest are given
-- by spells, item use or areatriggers the audit can't follow. Ported from Legends of Azeroth Pandaria (GPL v2):
-- Into the Raptor's Den, Rejek: First Blood, The Brashtide Crew, Bloodsail's End, To Catch A Spy, ...And Bury the Rest.
-- Safe to run twice.

-- 905 Into the Raptor's Den (Barrens): standing by each Raptor Nest with the Raptor Feather credits its colour.
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 34967 AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-149808, -149797, -149725) AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(-149808, 0, 0, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Respawn - Set Phase 0'),
(-149808, 0, 1, 2, 76, 0, 100, 0, 0, 195317, 5, 1000, 0, 22, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Distance Object - Set Phase 1'),
(-149808, 0, 2, 3, 61, 1, 100, 0, 0, 0, 0, 0, 0, 33, 34962, 0, 0, 0, 0, 0, 21, 5, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - Linked - Quest Credit Yellow Raptor'),
(-149808, 0, 3, 0, 61, 1, 100, 0, 0, 0, 0, 0, 0, 67, 34967, 30000, 30000, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - Linked - Create Timed Event'),
(-149808, 0, 4, 0, 59, 1, 100, 0, 34967, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Timed Event - Set Phase 0'),
(-149797, 0, 0, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Respawn - Set Phase 0'),
(-149797, 0, 1, 2, 76, 0, 100, 0, 0, 195317, 5, 1000, 0, 22, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Distance Object - Set Phase 1'),
(-149797, 0, 2, 3, 61, 1, 100, 0, 0, 0, 0, 0, 0, 33, 34963, 0, 0, 0, 0, 0, 21, 5, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - Linked - Quest Credit Blue Raptor'),
(-149797, 0, 3, 0, 61, 1, 100, 0, 0, 0, 0, 0, 0, 67, 34967, 30000, 30000, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - Linked - Create Timed Event'),
(-149797, 0, 4, 0, 59, 1, 100, 0, 34967, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Timed Event - Set Phase 0'),
(-149725, 0, 0, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Respawn - Set Phase 0'),
(-149725, 0, 1, 2, 76, 0, 100, 0, 0, 195317, 5, 1000, 0, 22, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Distance Object - Set Phase 1'),
(-149725, 0, 2, 3, 61, 1, 100, 0, 0, 0, 0, 0, 0, 33, 34964, 0, 0, 0, 0, 0, 21, 5, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - Linked - Quest Credit Red Raptor'),
(-149725, 0, 3, 0, 61, 1, 100, 0, 0, 0, 0, 0, 0, 67, 34967, 30000, 30000, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - Linked - Create Timed Event'),
(-149725, 0, 4, 0, 59, 1, 100, 0, 34967, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Raptor Nest Bunny - On Timed Event - Set Phase 0');

-- 12734 Rejek: First Blood (Sholazar): hitting a Hardknuckle Charger with Rejek's sword credits it.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 28096 AND `source_type` = 0 AND `id` IN (1, 2);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(28096, 0, 1, 2, 8, 0, 100, 1, 52992, 0, 0, 0, 0, 33, 36189, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Hardknuckle Charger - On Spellhit ''Blood Rejek''s Sword'' - Quest Credit'),
(28096, 0, 2, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Hardknuckle Charger - Linked - Despawn');

-- 26703 Bloodsail's End (Cape of Stranglethorn): engaging Fleet Master Firallon credits the party.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 2546 AND `source_type` = 0 AND `id` IN (1, 2);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(2546, 0, 1, 2, 4, 0, 100, 0, 0, 0, 0, 0, 0, 33, 43794, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 'Fleet Master Firallon - On Aggro - Quest Credit Bloodsail''s End'),
(2546, 0, 2, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 62, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, -14451.7, 508.069, 21.7682, 0, 'Fleet Master Firallon - Linked - Teleport party onto the ship');

-- 26662 The Brashtide Crew: Wailing Mary Smitts joins when asked (her fight spells stay as ids 0-2).
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 11761 AND `OptionID` = 0;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`) VALUES
(11761, 0, 0, 'You know the battle plan, right?', 43742, 1, 1, 0, 0, 0, 0, '', 0, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 11761 AND `SourceEntry` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 11761, 0, 0, 0, 9, 0, 26662, 0, 0, 0, 0, '', 'Wailing Mary Smitts gossip only with The Brashtide Crew taken');
DELETE FROM `creature_text` WHERE `entry` = 43661;
INSERT INTO `creature_text` (`entry`, `groupid`, `id`, `text`, `type`, `language`, `probability`, `emote`, `duration`, `sound`, `comment`) VALUES
(43661, 0, 0, 'Yes, $g sir: ma''am;.  We attack from the north at your signal.  The Brashtide will wash over Booty Bay!  Aroooo!!!!', 12, 0, 100, 0, 0, 0, 'Wailing Mary Smitts');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 43661 AND `source_type` = 0 AND `id` BETWEEN 3 AND 10;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(43661, 0, 3, 4, 62, 0, 100, 0, 11761, 0, 0, 0, 0, 64, 1, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Wailing Mary Smitts - On Gossip Select - Store Target'),
(43661, 0, 4, 5, 61, 0, 100, 0, 0, 0, 0, 0, 0, 33, 43668, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Wailing Mary Smitts - Linked - Quest Credit'),
(43661, 0, 5, 6, 61, 0, 100, 0, 0, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Wailing Mary Smitts - Linked - Close Gossip'),
(43661, 0, 6, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 1, 0, 2000, 0, 0, 0, 0, 12, 1, 0, 0, 0, 0, 0, 0, 'Wailing Mary Smitts - Linked - Say Line 0'),
(43661, 0, 7, 8, 52, 0, 100, 0, 0, 43661, 0, 0, 0, 36, 43665, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wailing Mary Smitts - On Text Over - Worgen Form'),
(43661, 0, 8, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 67, 43661, 100, 1000, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wailing Mary Smitts - Linked - Create Timed Event'),
(43661, 0, 9, 10, 59, 0, 100, 0, 43661, 0, 0, 0, 0, 5, 15, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wailing Mary Smitts - On Timed Event - Play Emote 15'),
(43661, 0, 10, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 41, 30000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Wailing Mary Smitts - Linked - Despawn after 30 sec');

-- 32381 To Catch A Spy (Brawler's Guild): hand the drink to Keith and the Rusty Dagger to Twix.
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (65104, 65105) AND `OptionID` = 0;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`) VALUES
(65104, 0, 0, 'Is this your drink order?', 70231, 1, 1, 0, 0, 0, 0, '', 0, 0),
(65105, 0, 0, 'You didn''t happen to order a Rusty Dagger did you?', 70232, 1, 1, 0, 0, 0, 0, '', 0, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (65104, 65105) AND `SourceEntry` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 65104, 0, 0, 0, 2, 0, 92975, 1, 0, 0, 0, '', 'Keith gossip only with the drink'),
(15, 65105, 0, 0, 0, 2, 0, 92976, 1, 0, 0, 0, '', 'Twix gossip only with the Rusty Dagger');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (68537, 68540) AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (68537, 68540) AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(68537, 0, 0, 1, 62, 0, 100, 0, 65104, 0, 0, 0, 0, 33, 68527, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Keith - On Gossip Select - Quest Credit'),
(68537, 0, 1, 2, 61, 0, 100, 0, 0, 0, 0, 0, 0, 57, 92975, 1, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Keith - Linked - Take the drink'),
(68537, 0, 2, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Keith - Linked - Close Gossip'),
(68540, 0, 0, 1, 62, 0, 100, 0, 65105, 0, 0, 0, 0, 33, 68528, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Twix Gearspark - On Gossip Select - Quest Credit'),
(68540, 0, 1, 2, 61, 0, 100, 0, 0, 0, 0, 0, 0, 57, 92976, 1, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Twix Gearspark - Linked - Take the Rusty Dagger'),
(68540, 0, 2, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Twix Gearspark - Linked - Close Gossip');

-- 25183 ...And Bury the Rest (Thousand Needles): setting off the Frazzlecraz Explosives credits it.
UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI' WHERE `entry` = 202596 AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 202596 AND `source_type` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(202596, 1, 0, 1, 70, 0, 100, 0, 2, 0, 0, 0, 0, 33, 39315, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Frazzlecraz Explosives - On State Change - Quest Credit'),
(202596, 1, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 41, 8000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Frazzlecraz Explosives - Linked - Despawn after 8 sec');
