-- Upstream Deepholm and Uldum pull requests: remove the spawns they double.
-- Adarrah and 13 spell focus objects stand within 3 yards of ones we already had
-- (same entry, map, phase and spawn mask); upstream's copies go, nothing refers to them.
DELETE FROM `creature` WHERE `guid` = 8311803;
DELETE FROM `creature_addon` WHERE `guid` = 8311803;
DELETE FROM `gameobject` WHERE `guid` IN (1061250, 1061251, 1061252, 1061253,
1064800, 1064801, 1064802, 1064803, 1064804, 1064805, 1064806, 1064807, 1064808);
