-- Quest gap step 7: Wrathion 71426 at Mason's Folly (The Veiled Stair; not the Tavern in the Mists) offers Meet Me Back at the Inn (33087).
--   Starter: QuestieDB (startedBy 71426, after Cloak of Virtue 32861, exclusive with Preparing to Strike 32870).
--   Position: QuestieDB 75.3, 76.27 on The Veiled Stair (Wowhead lists the same point), turned into world coordinates
--     with WorldMapArea; height and facing from Wrathion 64822, who stands on the same spot.
--   Quest giver flag: every source has npcflag 0 on 71426; he needs 2 to offer the quest.
--   Phase: he stands where Wrathion 64822 and 70476 already stand, so he is shown only between Cloak of Virtue and this
--     quest: our own phase 2297 on The Veiled Stair (6006), with the default phase 169 (the zone had no phasing).
-- Safe to run twice.
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=71426;

DELETE FROM `creature_queststarter` WHERE `id`=71426 AND `quest`=33087;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (71426,33087);

DELETE FROM `creature` WHERE `guid`=9698306;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9698306,71426,870,1,2297,0,0,0,777.5,-538.1,454.07,2.29014,300,0,0,0,0,0,0,0,0); -- Wrathion, Mason's Folly

DELETE FROM `phase_area` WHERE `AreaId`=6006 AND `PhaseId` IN (169,2297);
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(6006,169,'The Veiled Stair - default phase'),
(6006,2297,'The Veiled Stair - Wrathion 71426: Cloak of Virtue (32861) done, Meet Me Back at the Inn (33087) not');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceEntry`=6006 AND `SourceGroup`=2297;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(26,2297,6006,0,0,8,0,32861,0,0,0,0,0,'','Wrathion 71426 - Cloak of Virtue handed in'),
(26,2297,6006,0,0,8,0,33087,0,0,1,0,0,'','Wrathion 71426 - and Meet Me Back at the Inn not handed in'),
(26,2297,6006,0,0,8,0,32870,0,0,1,0,0,'','Wrathion 71426 - and Preparing to Strike (exclusive) not handed in');
