-- Death Knight starting zone (map 609): phases for the spawns 2026_12_14_world_custom_01 (#666) left out.
-- Fixes #823, fixes #818. Safe to run twice.
--
-- That update only touched rows whose guid AND entry match TrinityCore's 4.4.2 world DB (TDB 442.26081, GPL).
-- 135 spawns whose entry differs from TC's row (or that TC doesn't have) kept no phase, so:
--   * Crusaders of the final battle (phase 175) stood in Death's Breach from the start of the zone and kept
--     Salanar the Horseman (28653) in combat, so he couldn't be talked to.
--   * The Realm of Shadows' Dark Riders and Deathchargers (174) could not be seen by a player in the Realm of
--     Shadows (52693 = phase 174), so Into the Realm of Shadows (12687) could not be done, and they rode around in the
--     normal world instead.
-- TC has each of these entries in one phase only.
UPDATE `creature` SET `phaseId`=171 WHERE `map`=609 AND `id` IN (28610,28940,28941,28946) AND `phaseId`=0 AND `phaseGroup`=0;
UPDATE `creature` SET `phaseId`=174 WHERE `map`=609 AND `id`=28782 AND `phaseId`=0 AND `phaseGroup`=0;
UPDATE `creature` SET `phaseId`=175 WHERE `map`=609 AND `id` IN (29102,29103) AND `phaseId`=0 AND `phaseGroup`=0;
UPDATE `creature` SET `phaseId`=176 WHERE `map`=609 AND `id` IN (29185,29186) AND `phaseId`=0 AND `phaseGroup`=0;

-- The Deathchargers (28782) bring their own Dark Rider (28768, vehicle_template_accessory). These 11 are second ones,
-- on foot next to them; no other core has them.
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `creature` WHERE `map`=609 AND `id`=28768 AND `guid` BETWEEN 128590 AND 128600);
DELETE FROM `creature` WHERE `map`=609 AND `id`=28768 AND `guid` BETWEEN 128590 AND 128600;

-- Realm of Shadows (52693) only while 12687 is incomplete (8). It also stayed while complete, so the player could not
-- see Salanar to hand the quest in ("Return to me in the world of the living for your reward").
UPDATE `spell_area` SET `quest_start_status`=8 WHERE `spell`=52693 AND `area`=4298 AND `quest_start`=12687;

-- "Salanar, I must return to the Realm of Shadows.": only while the quest is incomplete (it showed for everyone).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=9739 AND `SourceEntry`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,9739,0,0,0,47,0,12687,8,0,0,0,0,'','Salanar the Horseman - Realm of Shadows option only while 12687 is incomplete');
