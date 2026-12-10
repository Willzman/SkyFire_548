-- The last Pandaria leftovers: Tear It Up's supply drops, the Mist-Hopper Jr. (The Mariner's Revenge) and the kegs of
-- Do a Barrel Roll!. Scripts in pandaria_madeup_quests.cpp (made up where noted there). Safe to run twice.

-- Tear It Up (32126) is a daily for players who finished Domination Point (32108). Those players are no longer in
-- phase 171 (spell 59074 is removed when 32108 is rewarded), so the supply drops added in #556 must be unphased.
UPDATE `creature` SET `phaseId` = 0 WHERE `id` = 67639 AND `guid` BETWEEN 9925100 AND 9925115;

-- The Mariner's Revenge (31190): ride the Mist-Hopper Jr. at Soggy's dock while on the quest; its harpoon cannon
-- (125243 -> 125245) counts hits on Jiao by side. The boat goes back to the dock 15 s after you get off.
UPDATE `creature_template` SET `npcflag` = 16777216, `spell1` = 125243, `ScriptName` = 'npc_madeup_mist_hopper' WHERE `entry` = 64350;
UPDATE `creature` SET `spawntimesecs` = 15 WHERE `guid` = 9618174 AND `id` = 64350;
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` = 64350;
INSERT INTO `npc_spellclick_spells` (`npc_entry`, `spell_id`, `cast_flags`, `user_type`) VALUES (64350, 46598, 1, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 18 AND `SourceGroup` = 64350;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(18, 64350, 46598, 0, 0, 9, 0, 31190, 0, 0, 0, 0, 0, '', 'Mist-Hopper Jr. - spellclick only while on The Mariner''s Revenge');
DELETE FROM `vehicle_template_accessory` WHERE `entry` = 64350;
INSERT INTO `vehicle_template_accessory` (`entry`, `accessory_entry`, `seat_id`, `minion`, `description`, `summontype`, `summontimer`) VALUES
(64350, 64235, 1, 1, 'Mist-Hopper Jr. - Harpoon Cannon', 6, 30000);

-- Do a Barrel Roll! (30991): the keg pile by Lao-Chin gives a Keg Bomb to steer down the hill; Ignite Keg blows it up.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1, `ScriptName` = 'npc_madeup_keg_pile' WHERE `entry` = 60553;
UPDATE `creature_template` SET `spell2` = 0, `ScriptName` = 'npc_madeup_keg_bomb' WHERE `entry` = 60552;

DELETE FROM `spell_script_names` WHERE `spell_id` IN (125245, 120842);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(125245, 'spell_madeup_mist_hopper_harpoon'),
(120842, 'spell_madeup_ignite_keg');
