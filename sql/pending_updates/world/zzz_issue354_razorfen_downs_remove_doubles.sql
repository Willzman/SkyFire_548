-- Upstream SkyFire PRs for this instance (issue #354): remove the doubled spawns.
-- Upstream's files add creatures and objects within 3 yards of ones we already had (same entry, map, phase
-- and spawn mask). One of each pair goes.

-- Everywhere else upstream's copy stays and ours goes.
DELETE FROM `creature` WHERE `guid` IN (9692052);
DELETE FROM `creature_addon` WHERE `guid` IN (9692052);
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND (`guid` IN (9692052) OR `linkedGuid` IN (9692052));
