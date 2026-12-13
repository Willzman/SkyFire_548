-- The King's Command (29547): walking into Stormwind Keep gives the
-- "Stormwind Keep visited" credit (55567). Area trigger 7045 already uses
-- SmartTrigger but had no script: cast spell 130805 (the Alliance intro
-- movie, whose second effect is kill credit 55567) on a player who has the
-- quest. Same rows as alexkulya/pandaria_5.4.8 (GPL v2).
DELETE FROM `areatrigger_scripts` WHERE `entry` = 7045;
INSERT INTO `areatrigger_scripts` (`entry`, `ScriptName`) VALUES (7045, 'SmartTrigger');

DELETE FROM `smart_scripts` WHERE `entryorguid` = 7045 AND `source_type` = 2;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(7045, 2, 0, 0, 46, 0, 100, 0, 7045, 0, 0, 0, 0, 85, 130805, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Stormwind Keep - On trigger - Invoker cast MoP: Alliance Intro Movie (credit for The King''s Command)');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceGroup` = 1 AND `SourceEntry` = 7045 AND `SourceId` = 2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 1, 7045, 2, 0, 9, 0, 29547, 0, 0, 0, 0, 0, '', 'Stormwind Keep trigger only for a player on The King''s Command');
