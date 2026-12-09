-- Creature movement fixes: timeless isle
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Allie (72006) guid 8183763, Timeless Isle: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8183763;

-- generated (replace if real data turns up): Fledgling Chick (73083) guid 8184284, Timeless Isle: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8184284;
