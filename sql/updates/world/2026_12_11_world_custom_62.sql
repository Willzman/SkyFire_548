-- Creature movement fixes: kun lai summit
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- from LoA: ELM General Purpose Bunny (All Phases) (35114) guid 8169248, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169248;

-- from LoA: ELM General Purpose Bunny (All Phases) (35114) guid 8169394, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169394;

-- from LoA: ELM General Purpose Bunny (All Phases) (35114) guid 8169707, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169707;

-- from LoA: ELM General Purpose Bunny (All Phases) (35114) guid 8169708, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169708;

-- from LoA: ELM General Purpose Bunny (All Phases) (35114) guid 8170069, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8170069;

-- from LoA: ELM General Purpose Bunny (All Phases) (35114) guid 8170104, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8170104;

-- from LoA: ELM General Purpose Bunny (All Phases) (35114) guid 8170342, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8170342;
