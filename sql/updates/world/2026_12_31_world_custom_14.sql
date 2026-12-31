-- Upstream sync 5: fit upstream's Deeprun Tram and Brawlpub update (2026_12_31_world_00 to _04) to this fork.

-- 1. Upstream's 2026_12_31_world_04 deletes and reuses gossip menus 60000-60024 and texts 60000-60028.
--    Ours (60000-60015) move to 62020-62035, their texts (60000-60006) to 62020-62026.
DELETE FROM `npc_text` WHERE `ID` BETWEEN 62020 AND 62026;
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `lang0`, `prob0`, `em0_0`, `em0_1`, `em0_2`, `em0_3`, `em0_4`, `em0_5`, `text1_0`, `text1_1`, `lang1`, `prob1`, `em1_0`, `em1_1`, `em1_2`, `em1_3`, `em1_4`, `em1_5`, `text2_0`, `text2_1`, `lang2`, `prob2`, `em2_0`, `em2_1`, `em2_2`, `em2_3`, `em2_4`, `em2_5`, `text3_0`, `text3_1`, `lang3`, `prob3`, `em3_0`, `em3_1`, `em3_2`, `em3_3`, `em3_4`, `em3_5`, `text4_0`, `text4_1`, `lang4`, `prob4`, `em4_0`, `em4_1`, `em4_2`, `em4_3`, `em4_4`, `em4_5`, `text5_0`, `text5_1`, `lang5`, `prob5`, `em5_0`, `em5_1`, `em5_2`, `em5_3`, `em5_4`, `em5_5`, `text6_0`, `text6_1`, `lang6`, `prob6`, `em6_0`, `em6_1`, `em6_2`, `em6_3`, `em6_4`, `em6_5`, `text7_0`, `text7_1`, `lang7`, `prob7`, `em7_0`, `em7_1`, `em7_2`, `em7_3`, `em7_4`, `em7_5`, `WDBVerified`) VALUES (62020,'Beautiful day for fishing, don\'t you think?  You a fisherman, $n?  I\'ve got this old fishing lure if you\'d like it, works wonders in the waters here.','',0,100,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,1);
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `lang0`, `prob0`, `em0_0`, `em0_1`, `em0_2`, `em0_3`, `em0_4`, `em0_5`, `text1_0`, `text1_1`, `lang1`, `prob1`, `em1_0`, `em1_1`, `em1_2`, `em1_3`, `em1_4`, `em1_5`, `text2_0`, `text2_1`, `lang2`, `prob2`, `em2_0`, `em2_1`, `em2_2`, `em2_3`, `em2_4`, `em2_5`, `text3_0`, `text3_1`, `lang3`, `prob3`, `em3_0`, `em3_1`, `em3_2`, `em3_3`, `em3_4`, `em3_5`, `text4_0`, `text4_1`, `lang4`, `prob4`, `em4_0`, `em4_1`, `em4_2`, `em4_3`, `em4_4`, `em4_5`, `text5_0`, `text5_1`, `lang5`, `prob5`, `em5_0`, `em5_1`, `em5_2`, `em5_3`, `em5_4`, `em5_5`, `text6_0`, `text6_1`, `lang6`, `prob6`, `em6_0`, `em6_1`, `em6_2`, `em6_3`, `em6_4`, `em6_5`, `text7_0`, `text7_1`, `lang7`, `prob7`, `em7_0`, `em7_1`, `em7_2`, `em7_3`, `em7_4`, `em7_5`, `WDBVerified`) VALUES (62021,'You seem like a craftsman, $pc.  Do you think you can cut it as a woodcrafter?  If so, I have something that may help you.','',0,100,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,1);
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `lang0`, `prob0`, `em0_0`, `em0_1`, `em0_2`, `em0_3`, `em0_4`, `em0_5`, `text1_0`, `text1_1`, `lang1`, `prob1`, `em1_0`, `em1_1`, `em1_2`, `em1_3`, `em1_4`, `em1_5`, `text2_0`, `text2_1`, `lang2`, `prob2`, `em2_0`, `em2_1`, `em2_2`, `em2_3`, `em2_4`, `em2_5`, `text3_0`, `text3_1`, `lang3`, `prob3`, `em3_0`, `em3_1`, `em3_2`, `em3_3`, `em3_4`, `em3_5`, `text4_0`, `text4_1`, `lang4`, `prob4`, `em4_0`, `em4_1`, `em4_2`, `em4_3`, `em4_4`, `em4_5`, `text5_0`, `text5_1`, `lang5`, `prob5`, `em5_0`, `em5_1`, `em5_2`, `em5_3`, `em5_4`, `em5_5`, `text6_0`, `text6_1`, `lang6`, `prob6`, `em6_0`, `em6_1`, `em6_2`, `em6_3`, `em6_4`, `em6_5`, `text7_0`, `text7_1`, `lang7`, `prob7`, `em7_0`, `em7_1`, `em7_2`, `em7_3`, `em7_4`, `em7_5`, `WDBVerified`) VALUES (62022,'There is a glint of light coming from something on the creature\'s back.','',0,100,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,1);
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `lang0`, `prob0`, `em0_0`, `em0_1`, `em0_2`, `em0_3`, `em0_4`, `em0_5`, `text1_0`, `text1_1`, `lang1`, `prob1`, `em1_0`, `em1_1`, `em1_2`, `em1_3`, `em1_4`, `em1_5`, `text2_0`, `text2_1`, `lang2`, `prob2`, `em2_0`, `em2_1`, `em2_2`, `em2_3`, `em2_4`, `em2_5`, `text3_0`, `text3_1`, `lang3`, `prob3`, `em3_0`, `em3_1`, `em3_2`, `em3_3`, `em3_4`, `em3_5`, `text4_0`, `text4_1`, `lang4`, `prob4`, `em4_0`, `em4_1`, `em4_2`, `em4_3`, `em4_4`, `em4_5`, `text5_0`, `text5_1`, `lang5`, `prob5`, `em5_0`, `em5_1`, `em5_2`, `em5_3`, `em5_4`, `em5_5`, `text6_0`, `text6_1`, `lang6`, `prob6`, `em6_0`, `em6_1`, `em6_2`, `em6_3`, `em6_4`, `em6_5`, `text7_0`, `text7_1`, `lang7`, `prob7`, `em7_0`, `em7_1`, `em7_2`, `em7_3`, `em7_4`, `em7_5`, `WDBVerified`) VALUES (62023,'The statue appears to be holding something...','',0,100,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,1);
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `lang0`, `prob0`, `em0_0`, `em0_1`, `em0_2`, `em0_3`, `em0_4`, `em0_5`, `text1_0`, `text1_1`, `lang1`, `prob1`, `em1_0`, `em1_1`, `em1_2`, `em1_3`, `em1_4`, `em1_5`, `text2_0`, `text2_1`, `lang2`, `prob2`, `em2_0`, `em2_1`, `em2_2`, `em2_3`, `em2_4`, `em2_5`, `text3_0`, `text3_1`, `lang3`, `prob3`, `em3_0`, `em3_1`, `em3_2`, `em3_3`, `em3_4`, `em3_5`, `text4_0`, `text4_1`, `lang4`, `prob4`, `em4_0`, `em4_1`, `em4_2`, `em4_3`, `em4_4`, `em4_5`, `text5_0`, `text5_1`, `lang5`, `prob5`, `em5_0`, `em5_1`, `em5_2`, `em5_3`, `em5_4`, `em5_5`, `text6_0`, `text6_1`, `lang6`, `prob6`, `em6_0`, `em6_1`, `em6_2`, `em6_3`, `em6_4`, `em6_5`, `text7_0`, `text7_1`, `lang7`, `prob7`, `em7_0`, `em7_1`, `em7_2`, `em7_3`, `em7_4`, `em7_5`, `WDBVerified`) VALUES (62024,'The sherpen has clearly been frozen here for some time, but you see a glint of light from something in his pack.','',0,100,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,1);
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `lang0`, `prob0`, `em0_0`, `em0_1`, `em0_2`, `em0_3`, `em0_4`, `em0_5`, `text1_0`, `text1_1`, `lang1`, `prob1`, `em1_0`, `em1_1`, `em1_2`, `em1_3`, `em1_4`, `em1_5`, `text2_0`, `text2_1`, `lang2`, `prob2`, `em2_0`, `em2_1`, `em2_2`, `em2_3`, `em2_4`, `em2_5`, `text3_0`, `text3_1`, `lang3`, `prob3`, `em3_0`, `em3_1`, `em3_2`, `em3_3`, `em3_4`, `em3_5`, `text4_0`, `text4_1`, `lang4`, `prob4`, `em4_0`, `em4_1`, `em4_2`, `em4_3`, `em4_4`, `em4_5`, `text5_0`, `text5_1`, `lang5`, `prob5`, `em5_0`, `em5_1`, `em5_2`, `em5_3`, `em5_4`, `em5_5`, `text6_0`, `text6_1`, `lang6`, `prob6`, `em6_0`, `em6_1`, `em6_2`, `em6_3`, `em6_4`, `em6_5`, `text7_0`, `text7_1`, `lang7`, `prob7`, `em7_0`, `em7_1`, `em7_2`, `em7_3`, `em7_4`, `em7_5`, `WDBVerified`) VALUES (62026,'The Klaxxi have spoken. The Empress must fall.','',0,100,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,'','',0,0,0,0,0,0,0,0,1);
UPDATE IGNORE `locales_npc_text` SET `ID`=`ID`+2020 WHERE `ID` IN (60000,60001,60002,60003,60004,60006);
DELETE FROM `gossip_menu` WHERE `MenuID` BETWEEN 62020 AND 62035;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(62020,62020,0),
(62021,21880,0),
(62023,20387,0),
(62024,62020,0),
(62025,62021,0),
(62026,62022,0),
(62027,62023,0),
(62028,62024,0),
(62029,62026,0),
(62030,19096,0),
(62031,19097,0),
(62032,19097,0),
(62033,61010,0),
(62034,23010,0),
(62035,18183,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID` BETWEEN 62020 AND 62035;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`, `TrainerSkill`) VALUES (62027,0,0,'Take the item from his hand.',64110,1,1,0,0,0,0,NULL,0,0,0);
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`, `TrainerSkill`) VALUES (62030,0,0,'I challenge you!',62248,1,1,0,0,0,0,NULL,0,0,0);
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`, `TrainerSkill`) VALUES (62031,0,0,'I challenge you!',62248,1,1,0,0,0,0,NULL,0,0,0);
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`, `TrainerSkill`) VALUES (62032,0,0,'I challenge you!',62248,1,1,0,0,0,0,NULL,0,0,0);
UPDATE `creature_template` SET `gossip_menu_id`=62021 WHERE `entry`=68287 AND `gossip_menu_id`=60001;
UPDATE `creature_template` SET `gossip_menu_id`=62023 WHERE `entry`=64391 AND `gossip_menu_id`=60003;
UPDATE `creature_template` SET `gossip_menu_id`=62024 WHERE `entry`=64004 AND `gossip_menu_id`=60004;
UPDATE `creature_template` SET `gossip_menu_id`=62025 WHERE `entry`=64191 AND `gossip_menu_id`=60005;
UPDATE `creature_template` SET `gossip_menu_id`=62026 WHERE `entry`=65552 AND `gossip_menu_id`=60006;
UPDATE `creature_template` SET `gossip_menu_id`=62027 WHERE `entry`=64272 AND `gossip_menu_id`=60007;
UPDATE `creature_template` SET `gossip_menu_id`=62028 WHERE `entry`=64227 AND `gossip_menu_id`=60008;
UPDATE `creature_template` SET `gossip_menu_id`=62029 WHERE `entry`=66776 AND `gossip_menu_id`=60009;
UPDATE `creature_template` SET `gossip_menu_id`=62030 WHERE `entry`=58508 AND `gossip_menu_id`=60010;
UPDATE `creature_template` SET `gossip_menu_id`=62031 WHERE `entry`=58509 AND `gossip_menu_id`=60011;
UPDATE `creature_template` SET `gossip_menu_id`=62032 WHERE `entry`=58510 AND `gossip_menu_id`=60012;
UPDATE `creature_template` SET `gossip_menu_id`=62033 WHERE `entry`=72151 AND `gossip_menu_id`=60013;
UPDATE `creature_template` SET `gossip_menu_id`=62034 WHERE `entry`=71876 AND `gossip_menu_id`=60014;
UPDATE `creature_template` SET `gossip_menu_id`=62035 WHERE `entry`=53764 AND `gossip_menu_id`=60015;
UPDATE `smart_scripts` SET `event_param1`=`event_param1`+2020 WHERE `entryorguid` IN (58508,58509,58510) AND `source_type`=0 AND `event_type`=62 AND `event_param1` BETWEEN 60010 AND 60012;
UPDATE `conditions` SET `SourceGroup`=`SourceGroup`+2020 WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` BETWEEN 60010 AND 60012 AND `ConditionTypeOrReference`=9 AND `ConditionValue1` IN (31718,31719,31720);

-- 2. Brawlpub (map 369): upstream now places these NPCs and chairs; ours would stand there twice.
--    Professor Kilt (68531) is now summoned for the player on the quest.
DELETE FROM `creature_addon` WHERE `guid` IN (9911000,9911430);
DELETE FROM `waypoint_data` WHERE `id` IN (99110000,99114300);
DELETE FROM `creature` WHERE `map`=369 AND `guid` IN (9911000,9695017,9695018,9695031,9911412,9911417,9911419,9911422,9911423,9911426,9911427,9911428,9911429,9911430,9911432,9911433,9911435,9911437,9911438,9911439,9911440,9911441,9911442,9911443,9911492,9911493,9911494);
DELETE FROM `gameobject` WHERE `map`=369 AND `guid` BETWEEN 9789229 AND 9789241 AND `id` BETWEEN 218333 AND 218351;

-- 3. SmartAI rows and menus replaced by upstream's scripts (rat roundup, Professor Kilt, Keith and Twix).
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (12997,13016,13017,68531,68537,68540);
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid`=6853100;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=68531;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (65104,65105);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (65104,65105);

-- 4. Brawler's Guild: Bizmo keeps our script. It runs the fights and flies the same path as upstream's.
UPDATE `creature_template` SET `ScriptName`='npc_brawlers_guild_bizmo',`AIName`='' WHERE `entry`=68323;

-- The bouncers and grunts who sign players up could not be talked to, had no options, and the place-in-line texts were missing.
UPDATE `creature_template` SET `npcflag`=`npcflag`|1,`gossip_menu_id`=62040 WHERE `entry` IN (67267,68408);
DELETE FROM `gossip_menu` WHERE `MenuID`=62040;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (62040,60000,0);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=62040;
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionType`,`OptionNpcflag`) VALUES
(62040,0,0,'Sign me up for a fight.',1,1),
(62040,1,0,'Where am I in line?',1,1),
(62040,2,0,'I have a challenge card.',1,1),
(62040,3,0,'How can I become a brawler?',1,1);
DELETE FROM `npc_text` WHERE `ID` BETWEEN 724006 AND 724016;
INSERT INTO `npc_text` (`ID`,`text0_0`,`text0_1`,`prob0`) VALUES
(724006,'You''re next up! Unless someone cuts in front of you, that is.','You''re next up! Unless someone cuts in front of you, that is.',1),
(724007,'Let''s see... you''re second in line. Won''t be long now.','Let''s see... you''re second in line. Won''t be long now.',1),
(724008,'Looks like you''re third in line, $c.','Looks like you''re third in line, $c.',1),
(724009,'You''re fourth in line, $r.','You''re fourth in line, $r.',1),
(724010,'You are the fifth person in line. Shouldn''t be too much longer.','You are the fifth person in line. Shouldn''t be too much longer.',1),
(724011,'You''re sixth in line.','You''re sixth in line.',1),
(724012,'You''re seventh in the queue.','You''re seventh in the queue.',1),
(724013,'You''re eighth in line, $r.','You''re eighth in line, $r.',1),
(724014,'You''re ninth in line.','You''re ninth in line.',1),
(724015,'You are tenth in line.','You are tenth in line.',1),
(724016,'Busy day today. There''s at least ten people in line in front of you. Not too many more than that, though.','Busy day today. There''s at least ten people in line in front of you. Not too many more than that, though.',1);

-- 5. Brawlpub staff who have goods or menus but no flag for them (upstream lacks it too): Quackenbush, Card Trader Leila,
--    Barkeep Townsley, Professor Kilt.
UPDATE `creature_template` SET `npcflag`=`npcflag`|128 WHERE `entry`=68363;
UPDATE `creature_template` SET `npcflag`=`npcflag`|129 WHERE `entry`=70752;
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (68526,68531);
-- Quackenbush, Lidiya Peyton and one kind of Brawl Enthusiast were hostile to everyone (14) and fought the other guests:
-- the faction upstream captured for the other enthusiasts (68405, 68992, 68994).
UPDATE `creature_template` SET `faction_A`=1078,`faction_H`=1078 WHERE `entry` IN (68363,68406,68792) AND `faction_A`=14;

-- 6. Wandering Isle, The Missing Driver (29419): our 2026_11_11_world_custom_01 unbound these two scripts before upstream's code
--    had them. Upstream's rescue scene needs them; it replaces our SmartAI rows.
UPDATE `creature_template` SET `AIName`='',`ScriptName`='mob_min_dimwind' WHERE `entry`=54855;
UPDATE `creature_template` SET `AIName`='',`ScriptName`='mob_attacker_dimwind' WHERE `entry`=54130;
UPDATE `creature_template` SET `AIName`='' WHERE `entry`=56503;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (54130,54855,56503);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=54855;
-- Our LoA import (2026_11_15_world_custom_06) also gave Min an invisibility aura that nothing in this area lets players see through.
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry`=54855 AND `auras`='82343';
