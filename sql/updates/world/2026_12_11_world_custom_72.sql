-- Toys and companions from LoA-Pandaria-Playerbots (GPL v2): src/server/scripts/World/toys_and_companions.cpp, bound as that fork binds them
UPDATE `creature_template` SET `ScriptName` = 'npc_sky_lantern', `AIName` = '' WHERE `entry` = 73809;                  -- Sky Lantern: follows you on its string
UPDATE `creature_template` SET `ScriptName` = 'npc_anatomical_dummy', `AIName` = '' WHERE `entry` = 66374;             -- Anatomical Dummy: taunts while beaten
UPDATE `creature_template` SET `ScriptName` = 'npc_vision_of_the_naaru', `AIName` = '' WHERE `entry` = 51190;          -- Vision of the Naaru: three tiny draenei kneel
UPDATE `creature_template` SET `ScriptName` = 'npc_sword_dancers_stalker', `AIName` = '' WHERE `entry` = 51268;        -- Sword Dancers' show
UPDATE `creature_template` SET `ScriptName` = 'npc_sword_dancer', `AIName` = '' WHERE `entry` IN (51269, 51270, 51271, 51272);
UPDATE `creature_template` SET `ScriptName` = 'npc_toy_mini_maba_bomb', `AIName` = '' WHERE `entry` = 65903;           -- Mini Mana Bomb
UPDATE `creature_template` SET `ScriptName` = 'npc_scourge_haunt', `AIName` = '' WHERE `entry` = 29238;                -- Haunted Memento's Scourge Haunt
UPDATE `creature_template` SET `ScriptName` = 'npc_ethereal_soul_trader', `AIName` = '' WHERE `entry` = 27914;         -- Ethereal Soul-Trader
UPDATE `creature_template` SET `ScriptName` = 'npc_pandaren_firework_launcher', `AIName` = '' WHERE `entry` = 65934;   -- Pandaren firework launcher
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (73809, 66374, 51190, 51268, 51269, 51270, 51271, 51272, 65903, 29238, 27914, 65934);

DELETE FROM `creature_text` WHERE `entry` IN (27914, 66374);
INSERT INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(27914,0,0,'I have arrived. Shall we set to work, then?',12,0,100,0,0,0,'Ethereal Soul-Trader - summoned'),
(27914,1,0,'Ah, more essence to capture...',12,0,100,0,0,0,'Ethereal Soul-Trader - steals an essence'),
(27914,2,0,'Here is your share.',12,0,100,0,0,0,'Ethereal Soul-Trader - gives a token'),
(66374,0,0,'Ow.  That really hurts.  Not.',12,0,100,0,0,0,'Anatomical Dummy - in combat'),
(66374,0,1,'Oooh.  Mr. Big Mean Mogu.  I''m so scared.',12,0,100,0,0,0,'Anatomical Dummy - in combat'),
(66374,0,2,'Bring it on, jerk.',12,0,100,0,0,0,'Anatomical Dummy - in combat'),
(66374,0,3,'You want a piece of me?',12,0,100,0,0,0,'Anatomical Dummy - in combat'),
(66374,0,4,'That''s all you got?',12,0,100,0,0,0,'Anatomical Dummy - in combat'),
(66374,0,5,'That doesn''t even tickle.',12,0,100,0,0,0,'Anatomical Dummy - in combat'),
(66374,0,6,'You''re not very good at this torture thing.',12,0,100,0,0,0,'Anatomical Dummy - in combat'),
(66374,0,7,'Is that supposed to hurt?',12,0,100,0,0,0,'Anatomical Dummy - in combat');
