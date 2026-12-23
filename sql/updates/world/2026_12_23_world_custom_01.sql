-- Isle of Conquest: the keep teleporters lead somewhere, and the siege engines can be driven
-- (values as in TDB 3.3.5 and Legends of Azeroth Pandaria)
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (66550, 66551);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13, 1, 66550, 0, 0, 31, 0, 3, 22515, 0, 0, 0, 0, '', 'Isle of Conquest - Teleport Fortress Out'),
(13, 1, 66550, 0, 0, 35, 0, 1, 10, 1, 0, 0, 0, '', 'Isle of Conquest - Teleport Fortress Out'),
(13, 1, 66551, 0, 0, 31, 0, 3, 22515, 0, 0, 0, 0, '', 'Isle of Conquest - Teleport Fortress In'),
(13, 1, 66551, 0, 0, 35, 0, 1, 10, 1, 0, 0, 0, '', 'Isle of Conquest - Teleport Fortress In');

UPDATE `creature_template` SET `VehicleId` = 435, `npcflag` = 16777216 WHERE `entry` = 34776;
UPDATE `creature_template` SET `VehicleId` = 514, `npcflag` = 16777216 WHERE `entry` = 35069;

-- 66548 and 66549 force their teleport by themselves: cast twice, it took whoever is moved at once
-- (bots) out and straight back in.
DELETE FROM `spell_linked_spell` WHERE `spell_trigger` IN (66548, 66549) AND `spell_effect` IN (66550, 66551) AND `type` = 0;
