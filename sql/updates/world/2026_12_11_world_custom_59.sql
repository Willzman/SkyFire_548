-- Creature movement fixes: isle of thunder
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Mighty Devilsaur (69406) guid 8205200, Isle of Thunder: spawn moved 34 yd onto its own path (point 1)
UPDATE `creature` SET `position_x`=6803.890,`position_y`=5726.280,`position_z`=6.612 WHERE `guid`=8205200;
