-- "Attention" (29624): Instructor Xann calls out "Left!" / "Right!" and marks the bags on that side;
-- a hit on a marked Training Bag gives the credit (npc_instructor_xann, npc_xann_training_bag) (#805).
-- Xann's SmartAI (29623: say line 0, cast Perfection: Spell Bar on the player) moves into the C++ script.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 54917 AND `source_type` = 0;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_instructor_xann' WHERE `entry` = 54917;
UPDATE `creature_template` SET `ScriptName` = 'npc_xann_training_bag' WHERE `entry` = 55183;
-- The calls, from the quest text ("When I call out "Left", attack the bag on the left").
DELETE FROM `creature_text` WHERE `entry` = 54917 AND `groupid` IN (1, 2);
INSERT INTO `creature_text` (`entry`, `groupid`, `id`, `text`, `type`, `language`, `probability`, `emote`, `duration`, `sound`, `comment`) VALUES
(54917, 1, 0, 'Left!', 14, 0, 100, 0, 0, 0, 'Instructor Xann - Attention: left'),
(54917, 2, 0, 'Right!', 14, 0, 100, 0, 0, 0, 'Instructor Xann - Attention: right');
