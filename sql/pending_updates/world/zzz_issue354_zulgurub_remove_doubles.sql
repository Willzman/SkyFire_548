-- Upstream SkyFire PRs for this instance (issue #354): remove the doubled spawns.
-- Upstream's files add creatures and objects within 3 yards of ones we already had (same entry, map, phase
-- and spawn mask). One of each pair goes.

-- Objects: upstream's copy goes.
DELETE FROM `gameobject` WHERE `guid` IN (911565);
