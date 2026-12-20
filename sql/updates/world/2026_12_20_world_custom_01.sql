-- Draenei Youngling (17587): Gift of the Naaru makes it offer "A Hearty Thanks!" (9612) again (#724).
-- Its heal rows only set event phase 1, and the questgiver row waited for a "data set 1 1" nothing sends,
-- while respawn and the 60 s out-of-combat timer clear the flag: the quest could never be taken.
-- Now each Gift of the Naaru hit links to the questgiver row; the 60 s timer still closes it again.
UPDATE `smart_scripts` SET `link` = 2 WHERE `entryorguid` = 17587 AND `source_type` = 0 AND `id` IN (1, 5, 6, 7, 8, 9, 10);
UPDATE `smart_scripts` SET `event_type` = 61, `event_phase_mask` = 0, `event_param1` = 0, `event_param2` = 0,
    `comment` = 'Draenei Youngling - Linked - Set Npc Flag Questgiver'
    WHERE `entryorguid` = 17587 AND `source_type` = 0 AND `id` = 2;
-- The monk Gift of the Naaru (121093, new in MoP) was missing.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 17587 AND `source_type` = 0 AND `id` = 17;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
    `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`,
    `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`,
    `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(17587, 0, 17, 2, 8, 0, 100, 0, 121093, 0, 0, 0, 0, 22, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Draenei Youngling - On Spellhit ''Gift of the Naaru'' - Set Event Phase 1');
