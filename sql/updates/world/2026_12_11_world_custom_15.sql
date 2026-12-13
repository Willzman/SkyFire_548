-- Isle of Thunder and Kun-Lai Summit: four quests whose credit nothing gave (reports/script-audit.csv). Safe to run twice.

-- Dark Offerings (32217): "Destroy 6 Zandalari Offerings." Goober 216991 Zandalari Offering (45 spawns); its spell
-- 136405 is server-side only. Same as LoA (smart_scripts 216991: on use -> credit 69160 to the user), with LoA's
-- event 78 replaced by SkyFire's GameObject on-use event 64.
UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI', `ScriptName` = '' WHERE `entry` = 216991;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 216991 AND `source_type` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(216991, 1, 0, 0, 64, 0, 100, 0, 0, 0, 0, 0, 0, 33, 69160, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Zandalari Offering - On Use - Credit Zandalari Cairn Credit');

-- Into the Crypts (32226): "Use the Incantation of Gura in the Hall of the Exalted, then defeat Gura the Reclaimed."
-- The item's spell 136909 sends event 35098, which had no script, so Gura (69241, no spawns) never appeared.
-- Event from LoA (event_scripts 35098): summon Gura in the Hall of the Exalted for 10 minutes.
DELETE FROM `event_scripts` WHERE `id` = 35098;
INSERT INTO `event_scripts` (`id`, `delay`, `command`, `datalong`, `datalong2`, `dataint`, `x`, `y`, `z`, `o`) VALUES
(35098, 0, 10, 69241, 600000, 0, 6589.62, 6132.69, 6.14273, 3.10189);

-- Overpowered (32305): "Destroy 7 Mana Foci around Violet Rise." The Sunreaver Mana Crystal casts 139736 Destroy
-- Kirin Tor Mana Focus: effect 0 dummy on a nearby creature (implicit target 38), effect 1 activate object on a
-- nearby gameobject (target 40). Neither had a target condition, so the spell hit nothing. Effect 0 now hits the
-- Kirin Tor Mana Focus Target (70394, 18 spawns, invisible bunny on each focus) and effect 1 the focus itself
-- (gameobject 216316, LoA's condition). The bunny gives credit 70273 and despawns until its respawn (2 min), so
-- one focus counts once.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 139736;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 139736, 0, 0, 31, 0, 3, 70394, 0, 0, 0, 0, '', 'Destroy Kirin Tor Mana Focus - effect 0 targets Kirin Tor Mana Focus Target'),
(13, 2, 139736, 0, 0, 31, 0, 5, 216316, 0, 0, 0, 0, '', 'Destroy Kirin Tor Mana Focus - effect 1 targets Kirin Tor Mana Focus');
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 70394;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 70394 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(70394, 0, 0, 1, 8, 0, 100, 0, 139736, 0, 0, 0, 0, 33, 70273, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Kirin Tor Mana Focus Target - On Spellhit Destroy Kirin Tor Mana Focus - Credit'),
(70394, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 41, 1000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Kirin Tor Mana Focus Target - Linked - Despawn (respawns)');

-- Staying Connected (30795): "Use the Tongue of Ba-Shon in the Valley of Emperors." The item's spell 118927 summons
-- the Image of Lorewalker Cho (61297), who is also the quest ender, but nothing gave the objective credit 61166
-- (Cho Summon Bunny), and the image vanished after 6 s (LoA's timer), too soon to hand the quest in.
-- On summon the summoner gets the credit; the image stays 60 s.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 61297 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(61297, 0, 0, 1, 54, 0, 100, 0, 0, 0, 0, 0, 0, 33, 61166, 0, 0, 0, 0, 0, 23, 0, 0, 0, 0, 0, 0, 0, 'Image of Lorewalker Cho - Just Summoned - Credit summoner'),
(61297, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 41, 60000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Image of Lorewalker Cho - Linked - Despawn in 60 s');
