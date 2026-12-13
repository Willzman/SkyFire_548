-- Upstream SkyFire PRs for this instance (issue #354): remove the doubled spawns.
-- Upstream's files add creatures and objects within 3 yards of ones we already had (same entry, map, phase
-- and spawn mask). One of each pair goes.

-- Everywhere else upstream's copy stays and ours goes.
DELETE FROM `creature` WHERE `guid` IN (9692790, 9692791, 9692792, 9692793, 9692806, 9692819, 9692820, 9692821);
DELETE FROM `creature_addon` WHERE `guid` IN (9692790, 9692791, 9692792, 9692793, 9692806, 9692819, 9692820, 9692821);
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND (`guid` IN (9692790, 9692791, 9692792, 9692793, 9692806, 
9692819, 9692820, 9692821) OR `linkedGuid` IN (9692790, 9692791, 9692792, 9692793, 9692806, 9692819, 9692820, 
9692821));

-- Objects: upstream's copy goes.
DELETE FROM `gameobject` WHERE `guid` IN (1062202, 1062203);
