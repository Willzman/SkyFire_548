-- The Jade Forest: two quests whose credit nothing gave (reports/script-audit.csv). New SmartAI, no source
-- had any (LoA, pandaria, TrinityCore). Safe to run twice.

-- Sacred Waters (29898): "Collect healing waters from the four Sacred Bowls in the Den of Sorrow."
-- The bowls are goobers 209885 Restorative Body, 209888 Mind, 209889 Spirit, 209890 Heart (one spawn each); their
-- spells (data10 106063-106066) are server-side and absent from the client, so the use itself gives the credit
-- for its objective: 56457 Body, 56458 Mind, 56459 Spirit, 56460 Heart (quest_objective).
UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI', `ScriptName` = '' WHERE `entry` IN (209885, 209888, 209889, 209890);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (209885, 209888, 209889, 209890) AND `source_type` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(209885, 1, 0, 0, 64, 0, 100, 0, 0, 0, 0, 0, 0, 33, 56457, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Restorative Body - On Use - Credit Waters of Restorative Body'),
(209888, 1, 0, 0, 64, 0, 100, 0, 0, 0, 0, 0, 0, 33, 56458, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Restorative Mind - On Use - Credit Waters of Restorative Mind'),
(209889, 1, 0, 0, 64, 0, 100, 0, 0, 0, 0, 0, 0, 33, 56459, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Restorative Spirit - On Use - Credit Waters of Restorative Spirit'),
(209890, 1, 0, 0, 64, 0, 100, 0, 0, 0, 0, 0, 0, 33, 56460, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Restorative Heart - On Use - Credit Waters of Restorative Heart');

-- Just a Flesh Wound (30148): "Use Windwool Bandages or Heavy Windwool Bandages to heal 8 Injured Hatchlings at
-- Windward Isle." Injured Hatchling 58416 (31 spawns, friendly). The bandages cast First Aid 102694 (Windwool) and
-- 102695 (Heavy Windwool): aura 8 periodic heal on an ally. On the hit the bandager gets credit 58417 (x8), the
-- hatchling stands up and flies off, and respawns after its spawn time so the next player finds it again.
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 58416;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 58416 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(58416, 0, 0, 2, 8, 0, 100, 0, 102694, 0, 0, 0, 0, 33, 58417, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Injured Hatchling - On Spellhit Windwool Bandage - Credit Bandage Quest'),
(58416, 0, 1, 2, 8, 0, 100, 0, 102695, 0, 0, 0, 0, 33, 58417, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Injured Hatchling - On Spellhit Heavy Windwool Bandage - Credit Bandage Quest'),
(58416, 0, 2, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 41, 4000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Injured Hatchling - Linked - Despawn in 4 s (respawns)');
