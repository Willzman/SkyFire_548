-- Upstream SkyFire PRs for this instance (issue #354): remove the doubled spawns.
-- Upstream's files add creatures and objects within 3 yards of ones we already had (same entry, map, phase
-- and spawn mask). One of each pair goes.

-- Ours had a path, an addon row or a linked respawn and upstream's copy had nothing: upstream's copy goes.
DELETE FROM `creature` WHERE `guid` IN (9240100, 9240101, 9240102, 9240103, 9240104, 9240105, 9240106);
DELETE FROM `creature_addon` WHERE `guid` IN (9240100, 9240101, 9240102, 9240103, 9240104, 9240105, 9240106);

-- Everywhere else upstream's copy stays and ours goes.
DELETE FROM `creature` WHERE `guid` IN (9678008, 9678009, 9678010, 9678011, 9678012, 9678013, 9678014, 9678015);
DELETE FROM `creature_addon` WHERE `guid` IN (9678008, 9678009, 9678010, 9678011, 9678012, 9678013, 9678014, 9678015);
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND (`guid` IN (9678008, 9678009, 9678010, 9678011, 9678012, 
9678013, 9678014, 9678015) OR `linkedGuid` IN (9678008, 9678009, 9678010, 9678011, 9678012, 9678013, 9678014, 
9678015));

-- Objects: upstream's copy goes.
DELETE FROM `gameobject` WHERE `guid` IN (1060100, 1060101, 1060102, 1060103);
