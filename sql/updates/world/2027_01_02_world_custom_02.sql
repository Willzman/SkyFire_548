-- Four creatures the scripts summon that were missing here, from LoA: Dohaman the Beast Lord (Oondasta's first victim),
-- the 7th Legion Champion (Krasarang), Dread Captain Genest and the Eerie Fog (Timeless Isle).
DELETE FROM `creature_template` WHERE `entry` IN (68960,69926,73547,73557);
INSERT INTO `creature_template` (`entry`,`difficulty_entry_1`,`difficulty_entry_2`,`difficulty_entry_3`,`KillCredit1`,`KillCredit2`,`modelid1`,`modelid2`,`modelid3`,`modelid4`,`name`,`subname`,`IconName`,`gossip_menu_id`,`minlevel`,`maxlevel`,`exp`,`exp_unk`,`faction_A`,`faction_H`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`npc_rank`,`mindmg`,`maxdmg`,`dmgschool`,`attackpower`,`dmg_multiplier`,`baseattacktime`,`rangeattacktime`,`unit_class`,`unit_flags`,`unit_flags2`,`dynamicflags`,`family`,`trainer_type`,`trainer_class`,`trainer_race`,`minrangedmg`,`maxrangedmg`,`rangedattackpower`,`type`,`type_flags`,`type_flags2`,`lootid`,`pickpocketloot`,`skinloot`,`resistance1`,`resistance2`,`resistance3`,`resistance4`,`resistance5`,`resistance6`,`spell1`,`spell2`,`spell3`,`spell4`,`spell5`,`spell6`,`spell7`,`spell8`,`PetSpellDataId`,`VehicleId`,`mingold`,`maxgold`,`AIName`,`MovementType`,`InhabitType`,`HoverHeight`,`Health_mod`,`Mana_mod`,`Mana_mod_extra`,`Armor_mod`,`RacialLeader`,`questItem1`,`questItem2`,`questItem3`,`questItem4`,`questItem5`,`questItem6`,`movementId`,`RegenHealth`,`mechanic_immune_mask`,`flags_extra`,`ScriptName`,`WDBVerified`) VALUES
(68960,0,0,0,0,0,47144,0,0,0,'7th Legion Champion',NULL,NULL,0,90,90,4,0,1732,1732,0,1,1.14286,1,1,14666,24933,0,45299,1,2000,2000,1,0,2048,0,0,0,0,0,0,0,0,7,64,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'',0,3,1,1200,20,1,1,0,0,0,0,0,0,0,144,1,0,0,'',18414),
(69926,0,0,0,0,0,47864,0,0,0,'Dohaman the Beast Lord',NULL,NULL,0,92,92,4,0,14,14,0,1,1.14286,1,1,23895,40623,0,45299,1,2000,2000,1,131586,2048,0,0,0,0,0,0,0,0,7,2097256,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'',1,1,1,100,1,1,1,0,0,0,0,0,0,0,841,1,0,0,'',18414),
(73547,0,0,0,0,0,51432,0,0,0,'Dread Captain Genest',NULL,NULL,0,90,90,4,0,14,14,0,1,1.14286,1,1,14666,24933,0,45299,1,2000,2000,1,0,2048,0,0,0,0,0,0,0,0,6,270532680,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'',0,4,1,400,1,1,1,0,0,0,0,0,0,0,0,1,0,0,'',18414),
(73557,0,0,0,0,0,169,11686,0,0,'Eerie Fog','','',0,90,90,4,0,35,35,0,1,1.14286,1,1,14666,24933,0,45299,1,2000,2000,1,0,0,0,0,0,0,0,0,0,0,10,17826816,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'',0,7,1,1,1,1,1,0,0,0,0,0,0,0,0,1,0,128,'',18414);
INSERT IGNORE INTO `creature_model_info` (`modelid`,`bounding_radius`,`combat_reach`,`gender`,`modelid_other_gender`) VALUES (47144,0,0,2,0),(47864,1.566,4.5,0,0),(51432,1.5,2.25,0,0),(169,0.903,2,2,0);
DELETE FROM `creature_text` WHERE `entry` IN (68960,69926,73547,73557);
INSERT INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(69926,0,0,'How dare you interrupt our preparations! The Zandalari will not be stopped, not this time!',14,0,100,1,0,35737,'Dohaman the Beast Lord'),
(69926,1,0,'Destroy them, I command you! No, stop, stop!',14,0,100,25,0,35736,'Dohaman the Beast Lord'),
(73547,0,0,'Hahahahaha!',14,0,100,0,0,0,'Dread Captain Genest'),
(73547,1,0,'I live again!',14,0,100,0,0,0,'Dread Captain Genest'),
(73547,2,0,'The South Seas are mine to pillage for all eternity!',14,0,100,0,0,0,'Dread Captain Genest'),
(73547,3,0,'Come, Vazuvius, rise from the depths!',14,0,100,0,0,0,'Dread Captain Genest'),
(73547,4,0,'Kill them all! No survivors!',14,0,100,0,0,0,'Dread Captain Genest'),
(73547,5,0,'This cannot be! The Vazuvius could never fall to the likes of you!',14,0,100,0,0,0,'Dread Captain Genest');
