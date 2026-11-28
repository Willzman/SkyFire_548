-- B33 (issue #271): holiday quests were offered all year. 314 creature and 181 gameobject quest starters were
-- listed both in the always-loaded tables and in the game event tables; the game event adds and removes the
-- starter with its holiday, so the always-loaded copy goes.
DELETE s FROM `creature_queststarter` s JOIN `game_event_creature_quest` g ON g.`id` = s.`id` AND g.`quest` = s.`quest`;
DELETE s FROM `gameobject_queststarter` s JOIN `game_event_gameobject_quest` g ON g.`id` = s.`id` AND g.`quest` = s.`quest`;

-- The Master of Summer Lore (11970) had no event row for the city commoners who offer it: tie them to the
-- Midsummer Fire Festival (event 1).
DELETE FROM `creature_queststarter` WHERE `quest` = 11970 AND `id` IN (18927, 19148, 19171, 19172, 19173, 20102);
DELETE FROM `game_event_creature_quest` WHERE `quest` = 11970 AND `id` IN (18927, 19148, 19171, 19172, 19173, 20102);
INSERT INTO `game_event_creature_quest` (`eventEntry`, `id`, `quest`) VALUES
(1, 18927, 11970), (1, 19148, 11970), (1, 19171, 11970), (1, 19172, 11970), (1, 19173, 11970), (1, 20102, 11970);

-- B4: Torben Zapblast (46293), "Send me to the surface, Torben." did nothing: the gossip option is number 1
-- in menu 12104, the SmartAI rows waited for option 0.
UPDATE `smart_scripts` SET `event_param2` = 1 WHERE `entryorguid` = 46293 AND `source_type` = 0 AND `event_type` = 62 AND `event_param1` = 12104 AND `event_param2` = 0;

-- Shyn (39898): the SmartAI row waits for option 1 of menu 11304, which was missing.
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 11304 AND `OptionID` = 1;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`) VALUES
(11304, 1, 0, 'Shyn, I need to get to Westreach Summit!', 39922, 1, 1);

-- Bug reports BUG-6 and BUG-7 (issues #290, #291): Coldridge Valley had stacked Rockjaw Invaders (37070) and
-- Coldridge Mountaineers (853), up to twelve on one spot. Remove the standing spawns that share a 5 yard spot
-- with another one; the ones that walk a path stay. 39 -> 27 invaders, 16 -> 13 mountaineers.
DELETE FROM `creature_addon` WHERE `guid` IN (145540, 145914, 145915, 145866, 145878, 145890, 145891, 145892, 145893, 145894, 145897, 145898, 145899, 145900, 145902);
DELETE FROM `creature` WHERE `map` = 0 AND `id` IN (853, 37070) AND `guid` IN (145540, 145914, 145915, 145866, 145878, 145890, 145891, 145892, 145893, 145894, 145897, 145898, 145899, 145900, 145902);
