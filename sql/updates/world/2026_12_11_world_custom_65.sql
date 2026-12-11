-- Creature movement fixes: pandaria instances
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Kargesh Ribcrusher (61947) guid 9502102, Mogu'shan Palace: 2 patrollers that spawn together on the same route walk as a group
DELETE FROM `creature_formations` WHERE `memberGUID` IN (9502102,9502103);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(9502102,9502102,0,0,2,0,0),
(9502102,9502103,4.6,282,2,0,0);
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `guid`=9502103;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=9502103;
DELETE FROM `waypoint_data` WHERE `id`=95021030;
