-- Silverpine Forest: Forsaken Rear Guard, North Tide's Beachhead and the Skittering Dark
-- (quests 27069 Steel Thunder, 27088 It's Only Poisonous if You Ingest It, 27093 Lost in the Darkness).
-- Scripts and texts from TrinityCore Cata Classic.

UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_forest_ettin' WHERE `entry` = 44367;
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_apothecary_wormcrud' WHERE `entry` = 44912;
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_drunken_orc_sea_dog' WHERE `entry` = 44913;
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_orc_sea_pup', `faction_A` = 29, `faction_H` = 29, `unit_flags` = 512 WHERE `entry` = 44914;
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_orc_crate' WHERE `entry` = 44915;
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_admiral_hatchet' WHERE `entry` = 44916;
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_mutant_bush_chicken', `faction_A` = 189, `faction_H` = 189 WHERE `entry` = 44935;
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_webbed_victim' WHERE `entry` = 44941;
-- the freed sea dogs fight beside the player: Horde, and of the zone's level
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_orc_sea_dog', `faction_A` = 29, `faction_H` = 29, `minlevel` = 12, `maxlevel` = 13 WHERE `entry` = 44942;
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_salty_rocka' WHERE `entry` = 45498;

DELETE FROM `areatrigger_scripts` WHERE `entry` = 6222;
INSERT INTO `areatrigger_scripts` (`entry`, `ScriptName`) VALUES
(6222, 'at_silverpine_forsaken_rear_guard');

DELETE FROM `spell_script_names` WHERE `spell_id` IN (83902, 83903, 83904, 83919);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(83902, 'spell_silverpine_release_diseased_mutant_bush_chicken'),
(83903, 'spell_silverpine_bush_explosion'),
(83904, 'spell_silverpine_ride_reverse_cast'),
(83919, 'spell_silverpine_free_webbed_victim_random');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (83838, 83840, 83865, 83903, 83935);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 17 AND `SourceEntry` = 83902;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 11901;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 83838, 0, 0, 31, 0, 3, 44914, 0, 0, 0, 0, '', 'Pick Up Orc Crate hits the Orc Sea Pup'),
(13, 1, 83840, 0, 0, 31, 0, 3, 44914, 0, 0, 0, 0, '', 'Despawn All Summons (Steel Thunder) hits the Orc Sea Pup'),
(13, 1, 83865, 0, 0, 31, 0, 3, 44914, 0, 0, 0, 0, '', 'Sea Pup Trigger hits the Orc Sea Pup'),
(13, 5, 83903, 0, 0, 31, 0, 3, 44367, 0, 0, 0, 0, '', 'Bush Explosion hits the Forest Ettin'),
(13, 1, 83935, 0, 0, 31, 0, 3, 44942, 0, 0, 0, 0, '', 'Despawn All Summons (Lost in the Darkness) hits the freed Orc Sea Dogs'),
(17, 0, 83902, 0, 0, 31, 1, 3, 44367, 0, 0, 0, 0, '', 'Mutant Bush Chicken Cage needs a Forest Ettin as its target'),
(15, 11901, 0, 0, 0, 9, 0, 27069, 0, 0, 0, 0, 0, '', 'Admiral Hatchet: a new sea pup only on quest Steel Thunder'),
(15, 11901, 0, 0, 0, 1, 0, 83839, 1, 0, 1, 0, 0, '', 'Admiral Hatchet: a new sea pup only without one');

DELETE FROM `gossip_menu_option` WHERE `MenuID` = 11901;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`) VALUES
(11901, 0, 0, 'I seem to have misplaced my sea pup, admiral. Do you have another that you could lend to me?', 45023, 1, 1, 0, 0, 0, 0, '', 0, 0);

-- four of the camp's drunk sea dogs are the ones being sick
DELETE FROM `creature_addon` WHERE `guid` IN (196468, 196486, 196532, 196542);
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`) VALUES
(196468, 0, 0, 0, 1, 0, '83832'),
(196486, 0, 0, 0, 1, 0, '83832'),
(196532, 0, 0, 0, 1, 0, '83832'),
(196542, 0, 0, 0, 1, 0, '83832');

DELETE FROM `creature_text` WHERE `entry` IN (44912, 44913, 44914, 44916, 44917, 44942, 45497, 45498);
INSERT INTO `creature_text` (`entry`, `groupid`, `id`, `text`, `type`, `language`, `probability`, `emote`, `duration`, `sound`, `comment`) VALUES
(44912, 0, 0, 'Touch my chicken and I will kill you in your sleep. Am I understood?', 12, 1, 100, 1, 0, 0, 'Apothecary Wormcrud'),
(44913, 0, 0, 'What''sh with the huuuuge bush chick-a-doodle?', 12, 1, 100, 1, 0, 0, 'Orc Sea Dog beside Wormcrud'),
(44913, 1, 0, 'It''sh makin'' me hungry... why''s it shooo big? You shome kind of idiot or shomething? Makin'' a chicken so big... Who doesh that?', 12, 1, 100, 1, 0, 0, 'Orc Sea Dog beside Wormcrud'),
(44913, 2, 0, 'Forshaken do... that''sh who... It''sh sho big... Look at it''sh big stupid neck. I jusht want to choke it to death!', 12, 1, 100, 1, 0, 0, 'Orc Sea Dog beside Wormcrud'),
(44914, 0, 0, 'Where to going, captain?', 12, 1, 100, 66, 0, 0, 'Orc Sea Pup - summoned'),
(44914, 1, 0, 'OOF! Maybe trow little softer, captain?', 12, 1, 100, 0, 0, 0, 'Orc Sea Pup - crate 1'),
(44914, 2, 0, 'Heavy... no can see notin.', 12, 1, 100, 0, 0, 0, 'Orc Sea Pup - crate 2'),
(44914, 3, 0, 'Captain, pup need help!', 12, 1, 100, 0, 0, 0, 'Orc Sea Pup - crate 3'),
(44914, 4, 0, 'Please, captain, I can put box down?', 12, 1, 100, 0, 0, 0, 'Orc Sea Pup - crate 4'),
(44914, 5, 0, 'NO MORE! DIS IS MAXI... MAXIMO... ME... DIS TOO MUCH!', 12, 1, 100, 0, 0, 0, 'Orc Sea Pup - crate 5'),
(44914, 6, 0, 'Where to put? Dey falling! HELP!', 12, 1, 100, 0, 0, 0, 'Orc Sea Pup - delivers the crates'),
(44914, 7, 0, 'OOF!', 12, 1, 100, 0, 0, 0, 'Orc Sea Pup - carrying'),
(44916, 0, 0, 'Who''s not drunk, Torok?', 12, 0, 100, 0, 0, 0, 'Admiral Hatchet'),
(44916, 1, 0, 'Yes.', 12, 0, 100, 0, 0, 0, 'Admiral Hatchet'),
(44917, 0, 0, 'Including me?', 12, 0, 100, 0, 0, 0, 'Warlord Torok'),
(44917, 1, 0, '<hic!> Well... Let''s see... By my count, nobody. The whole crew''s drunk out of their gourds, admiral... ''cept the sea pups... <hic!>', 12, 0, 100, 0, 0, 0, 'Warlord Torok'),
(44942, 0, 0, 'We gotta find the matriarch of this operation and end her!', 12, 1, 100, 5, 0, 0, 'Orc Sea Dog - freed'),
(44942, 0, 1, 'Thank you, friend. Let''s kill us some overgrown... spiders. Sounded better in my head.', 12, 1, 100, 5, 0, 0, 'Orc Sea Dog - freed'),
(44942, 0, 2, 'I need a drink!', 12, 1, 100, 5, 0, 0, 'Orc Sea Dog - freed'),
(44942, 0, 3, 'Welcome to the party, $g pal:lady;!', 12, 1, 100, 5, 0, 0, 'Orc Sea Dog - freed'),
(45497, 0, 0, 'Hey, shtop bothering me. You''re a dishgrace to us all. You can''t even hold onto your own petsh!', 14, 1, 100, 5, 0, 0, '"Salty" Gorgar'),
(45497, 1, 0, 'Maybe you should worry about your pet and not me! I''m taking care of my bishinesh jusht fine!', 14, 1, 100, 5, 0, 0, '"Salty" Gorgar'),
(45497, 2, 0, 'Hey, shtop bothering me. You''re a dishgrace to us all. You can''t even hold onto your own petsh!', 14, 1, 100, 5, 0, 0, '"Salty" Gorgar'),
(45497, 3, 0, 'It''s "Salty!" I got here firsht! I got off the boat and onto land firsht! I called the name "Salty." Hey... Where''s your pet at?', 14, 1, 100, 5, 0, 0, '"Salty" Gorgar'),
(45497, 4, 0, '"Shalty." That''s my name! Your name should be "I can''t hold onto petsh." I can''t believe anyone would trusht you with a beasht.', 14, 1, 100, 5, 0, 0, '"Salty" Gorgar'),
(45498, 0, 0, 'Hey over there! Hey! Hey! Over there! How''sh everything going Gororgararar?', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 1, 0, 'HA! Shows how much you know. I left the critter back on the third ship!', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 2, 0, 'Yoo hoo! "Shmaltzy!" Hey, why come your shupplies... Whe... Oh... Um... You got lots of boxes to keep track of...', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 3, 0, 'I didn''t like that pet anyways. Beshides... people stop by all the time and give me their pets. If I lost one, it doesn''t matter. I''ve got dozens more to lose!', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 4, 0, 'Hey over there! Hey! Hey! Over there! How''sh everything going Gororgararar?', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 5, 0, 'My pet! Oh no! Uh... I am shure that pet is around here somewhere...', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 6, 0, 'Hey "Salty" when are you going to get a new name? Thish town ain''t big ''nough for two of ussh...', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 7, 0, 'Wait... whee is my pet? It''s gone! No need to panic... Just need a quick drink and I can figure out where he went to.', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 8, 0, '"Malty!" Hey, "Malty!" I thought you were going to get us shome more booze! What''sh the hold up?', 14, 1, 100, 5, 0, 0, '"Salty" Rocka'),
(45498, 9, 0, 'I didn''t like that pet anyways. Beshides... people stop by all the time and give me their pets. If I lost one, it doesn''t matter. I''ve got dozens more to lose!', 14, 1, 100, 5, 0, 0, '"Salty" Rocka');
