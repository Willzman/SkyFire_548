-- Pursuing the Black Harvest (map 1112, the warlock green fire scenario): world DB rows for the instance and
-- event scripts ported from Legends of Azeroth Pandaria 5.4.8 (GPL v2; its world DB of 2024-07-22).
-- world_dev already had the scenario's spawns; this adds the bindings, texts, the 9 creatures the scripts
-- summon (Kanrethad Ebonlocke and his demons, the memories) and 4 spawns it lacked. Safe to run twice.

-- instance_template: the instance script only attaches with a row here
DELETE FROM `instance_template` WHERE `map` = 1112;
INSERT INTO `instance_template` (`map`, `parent`, `script`, `allowMount`) VALUES (1112, 0, 'instance_pursuing_the_black_harvest', 1);

-- creature_template: creatures the scripts summon that world_dev lacks (LoA faction -> faction_A/H, rank -> npc_rank)
DELETE FROM `creature_template` WHERE `entry` IN (68780,68782,68783,69964,70028,70071,70072,70073,70075);
INSERT INTO `creature_template` (`entry`, `difficulty_entry_1`, `difficulty_entry_2`, `difficulty_entry_3`, `KillCredit1`, `KillCredit2`, `modelid1`, `modelid2`, `modelid3`, `modelid4`, `name`, `subname`, `IconName`, `gossip_menu_id`, `minlevel`, `maxlevel`, `exp`, `exp_unk`, `faction_A`, `faction_H`, `npcflag`, `speed_walk`, `speed_run`, `scale`, `npc_rank`, `mindmg`, `maxdmg`, `dmgschool`, `attackpower`, `dmg_multiplier`, `baseattacktime`, `rangeattacktime`, `unit_class`, `unit_flags`, `unit_flags2`, `dynamicflags`, `family`, `trainer_type`, `trainer_class`, `trainer_race`, `minrangedmg`, `maxrangedmg`, `rangedattackpower`, `type`, `type_flags`, `type_flags2`, `lootid`, `pickpocketloot`, `skinloot`, `resistance1`, `resistance2`, `resistance3`, `resistance4`, `resistance5`, `resistance6`, `spell1`, `spell2`, `spell3`, `spell4`, `spell5`, `spell6`, `spell7`, `spell8`, `PetSpellDataId`, `VehicleId`, `mingold`, `maxgold`, `AIName`, `MovementType`, `InhabitType`, `HoverHeight`, `Health_mod`, `Mana_mod`, `Mana_mod_extra`, `Armor_mod`, `RacialLeader`, `questItem1`, `questItem2`, `questItem3`, `questItem4`, `questItem5`, `questItem6`, `movementId`, `RegenHealth`, `mechanic_immune_mask`, `flags_extra`, `ScriptName`) VALUES
(68780, 0, 0, 0, 0, 0, 11686, 0, 0, 0, 'Shadowmoon Memory', '', '', 0, 1, 1, 4, 0, 35, 35, 0, 1, 1.14286, 1, 0, 8, 15, 0, 42299, 1, 2000, 2000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, ''),
(68782, 0, 0, 0, 0, 0, 11686, 0, 0, 0, 'Netherstorm Memory', '', '', 0, 1, 1, 4, 0, 35, 35, 0, 1, 1.14286, 1, 0, 8, 15, 0, 42299, 1, 2000, 2000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, ''),
(68783, 0, 0, 0, 0, 0, 11686, 0, 0, 0, 'Blade''s Edge Memory', '', '', 0, 1, 1, 4, 0, 35, 35, 0, 1, 1.14286, 1, 0, 8, 15, 0, 42299, 1, 2000, 2000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, ''),
(69964, 0, 0, 0, 0, 0, 47903, 0, 0, 0, 'Kanrethad Ebonlocke', 'Leader of the Black Harvest', 'openhandglow', 0, 90, 90, 4, 0, 14, 14, 0, 1, 1.14286, 1, 1, 14666, 24933, 0, 13571, 1, 2000, 2000, 1, 0, 2048, 0, 0, 0, 0, 0, 0, 0, 0, 7, 2097228, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 90, 0.0446309, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 'npc_black_harvest_kanrethad_ebonlocke'),
(70028, 0, 0, 0, 0, 0, 47829, 0, 0, 0, 'Demonic Gateway', NULL, NULL, 0, 90, 90, 4, 0, 35, 35, 0, 1, 1.14286, 1, 0, 14666, 24933, 0, 42299, 1, 2000, 2000, 1, 0, 2048, 0, 0, 0, 0, 0, 0, 0, 0, 11, 1073742848, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, ''),
(70071, 0, 0, 0, 0, 0, 38640, 0, 0, 0, 'Wild Imp', NULL, NULL, 0, 90, 90, 4, 0, 14, 14, 0, 1, 1.14286, 1, 6, 14666, 24933, 0, 5266, 1, 2000, 2000, 1, 0, 2048, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 0.25, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, ''),
(70072, 0, 0, 0, 0, 0, 16313, 0, 0, 0, 'Felhunter', NULL, NULL, 0, 90, 90, 4, 0, 14, 14, 0, 1, 1.14286, 1, 1, 14666, 24933, 0, 5266, 1, 2000, 2000, 1, 0, 2048, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 1.2, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, ''),
(70073, 0, 0, 0, 0, 0, 11586, 0, 0, 0, 'Doom Lord', NULL, NULL, 0, 90, 90, 4, 0, 14, 14, 0, 1, 1.14286, 1, 1, 14666, 24933, 0, 45299, 1, 2000, 2000, 1, 0, 2048, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 25, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, ''),
(70075, 0, 0, 0, 0, 0, 20907, 0, 0, 0, 'Pit Lord', NULL, NULL, 0, 90, 90, 4, 0, 14, 14, 0, 1, 1.14286, 1, 1, 14666, 24933, 0, 9385, 1, 2000, 2000, 1, 0, 2048, 0, 0, 0, 0, 0, 0, 0, 0, 3, 2097160, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 138796, 138813, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0, 3, 1, 50, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, '');

DELETE FROM `creature_template_addon` WHERE `entry` IN (69964);
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`) VALUES
(69964, 0, 0, 0, 1, 0, 138555);

-- creature_model_info: LoA has 0 radius and reach for these models; 0.5 / 1.5 are the usual defaults
INSERT IGNORE INTO `creature_model_info` (`modelid`, `bounding_radius`, `combat_reach`, `gender`, `modelid_other_gender`) VALUES
(38640, 0.5, 1.5, 2, 0),
(47829, 0.5, 1.5, 2, 0),
(47903, 0.5, 1.5, 2, 0);

-- script bindings
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_black_temple_top_credit' WHERE `entry` = 68054;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_ashtongue_primalist' WHERE `entry` = 68096;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_ashtongue_shaman' WHERE `entry` = 68129;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_akama' WHERE `entry` = 68137;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_suffering_soul_fragment' WHERE `entry` = 68139;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_essence_of_order' WHERE `entry` = 68151;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_freed_imp' WHERE `entry` = 68173;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_unbound_nightlord' WHERE `entry` = 68174;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_unbound_bonemender' WHERE `entry` = 68175;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_unbound_centurion' WHERE `entry` = 68176;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_unbound_succubus' WHERE `entry` = 68205;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_unbound_shivarra' WHERE `entry` = 68206;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_kanrethad_ebonlocke' WHERE `entry` = 69964;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_demonic_soulwell' WHERE `entry` = 70052;
UPDATE `creature_template` SET `ScriptName` = 'npc_black_harvest_jubeka_shadowbreaker' WHERE `entry` = 70166;
UPDATE `gameobject_template` SET `ScriptName` = 'go_black_harvest_illidari_scroll' WHERE `entry` = 216364;
UPDATE `gameobject_template` SET `ScriptName` = 'go_black_harvest_jubekas_mark' WHERE `entry` = 216481;
DELETE FROM `spell_script_names` WHERE `ScriptName` LIKE 'spell_black_harvest_%';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(134112, 'spell_black_harvest_blackout'),
(134234, 'spell_black_harvest_spellflame'),
(138680, 'spell_black_harvest_place_empowered_soulcore'),
(139141, 'spell_black_harvest_annihilate_demons'),
(139186, 'spell_black_harvest_eternal_banishment'),
(139200, 'spell_black_harvest_drain_fel_energy');

-- creature_text (LoA's rows, matching the scripts' Talk() ids)
DELETE FROM `creature_text` WHERE `entry` IN (68096,68137,68151,69964,70166);
INSERT INTO `creature_text` (`entry`, `groupid`, `id`, `text`, `type`, `language`, `probability`, `emote`, `duration`, `sound`, `comment`) VALUES
(68096, 0, 0, 'This temple is the domain of the Ashtongue Brotherhood. I must ask you to leave - now.', 12, 0, 100, 0, 0, 0, ''),
(68096, 1, 0, 'What did you see, brother?', 12, 0, 100, 0, 0, 0, ''),
(68137, 0, 0, 'Foolish warlocks. I knew you would try again to ransack our temple...!', 12, 0, 100, 0, 0, 0, ''),
(68137, 1, 0, 'Wait... you''re not one of the warlocks that snuck in here before. Why then are you here?', 12, 0, 100, 0, 0, 0, ''),
(68137, 2, 0, 'It has been many months since those two warlocks broke into the temple... but I''m still not sure what they were after.', 12, 0, 100, 0, 0, 0, ''),
(68137, 3, 0, 'Follow me. They visited both the Shrine of Lost Souls and the Temple Summit.', 12, 0, 100, 0, 0, 0, ''),
(68137, 4, 0, 'I have decided to trust this warlock for now. Let $ghim:her; move about the temple freely.', 12, 0, 100, 0, 0, 0, ''),
(68137, 5, 0, 'It will take many years for us to undo the damage that Magtheridon, Illidan and the fel orcs did to this holy place.', 12, 0, 100, 0, 0, 0, ''),
(68137, 6, 0, 'Within lies the Shrine of Lost Souls. The souls of thousands of my fallen brethren remain within this area.', 12, 0, 100, 0, 0, 0, ''),
(68137, 7, 0, 'Use caution, there are many traps still active within. Perhaps one of your demon spells will grant you the ability to scout ahead before advancing forward.', 12, 0, 100, 0, 0, 0, ''),
(68137, 8, 0, '$n! Some of my men are trapped in the basement - there is little time, help me save them!!', 14, 0, 100, 0, 0, 0, ''),
(68151, 0, 0, 'The powers of this place are NOT for your kind, warlock!', 14, 0, 100, 0, 0, 0, ''),
(68151, 1, 0, 'DIE!', 14, 0, 100, 0, 0, 0, ''),
(68151, 2, 0, 'If you love demons so much... then you shall have them!', 14, 0, 100, 0, 0, 0, ''),
(69964, 0, 0, 'BEHOLD! I have truly mastered the fel energies of this world! The demonic power I now command... It is indescribable, unlimited, OMNIPOTENT!', 12, 0, 100, 1, 0, 0, ''),
(69964, 1, 0, 'You think I''ve gone too far? There is no such thing. The Black Harvest will enslave the most powerful demons, draw on their power, and destroy all who oppose us, in this world, and on Azeroth! Do YOU mean to stop me, little one?', 12, 0, 100, 1, 0, 0, ''),
(69964, 2, 0, 'I''d like to see you try.', 12, 0, 100, 1, 0, 0, ''),
(69964, 3, 0, 'Hah. Your feeble attacks are entertaining. Would you like to see one of my new pets?', 12, 0, 100, 1, 0, 0, ''),
(69964, 4, 0, 'The Annihilan are incredibly destructive creatures. Their sheer strength and power is absolutely unrivaled.', 12, 0, 100, 1, 0, 0, ''),
(69964, 5, 0, 'Hah ha ha... You thought you could defeat me? NOTHING can kill me now, puny mortal!', 12, 0, 100, 1, 0, 0, ''),
(69964, 6, 0, 'And now, your sad tale comes to an end.', 12, 0, 100, 1, 0, 0, ''),
(69964, 7, 0, 'Jubeka?! What are you...?!', 12, 0, 100, 1, 0, 0, ''),
(69964, 8, 0, '...AUGHHHHHH!!!', 12, 0, 100, 1, 0, 0, ''),
(70166, 0, 0, 'This is only what you once asked me to do if it came to this, Kanrethad. You brought this on yourself.', 12, 0, 100, 1, 0, 0, ''),
(70166, 1, 0, 'Kanrethad enveloped himself with so much fel energy that it corrupted him totally. But a small taste of his power should not be harmful. Go ahead.', 12, 0, 100, 1, 0, 0, ''),
(70166, 2, 0, 'Now go, and use what you''ve learned. If you ever wish to have the fel energy purged from you, or reabsorb some of Kanrethad''s, talk to me. I''ll be at the Altar of Damnation in Shadowmoon Valley, keeping him banished.', 12, 0, 100, 1, 0, 0, '');

-- conditions: spell targets
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (140116);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 140116, 0, 1, 31, 0, 3, 68054, 0, 0, 0, 0, '', 'Kanrethad Fel Drain- Black Harvest');

-- spawns world_dev lacks (LoA GUID noted per row)
DELETE FROM `creature` WHERE `guid` BETWEEN 9925000 AND 9925009;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`) VALUES
(9925000, 68140, 1112, 4096, 0, 0, 0, 0, 587.71, 83.1054, 110.94, 0.32668, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- LoA 552107
(9925001, 68140, 1112, 4096, 0, 0, 0, 0, 545.945, 56.4759, 112.801, 1.73254, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- LoA 556144
(9925002, 68139, 1112, 4096, 0, 0, 0, 0, 623.136, 65.7307, 113.017, 1.55662, 300, 0, 0, 1, 0, 0, 0, 0, 0), -- LoA 557113
(9925003, 68140, 1112, 4096, 0, 0, 0, 0, 609.557, 58.9272, 111.723, 5.37443, 300, 0, 0, 1, 0, 0, 0, 0, 0); -- LoA 557288
