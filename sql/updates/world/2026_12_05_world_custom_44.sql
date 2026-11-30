-- Upstream SkyFire PRs for this instance (issue #354): remove the doubled spawns.
-- Upstream's files add creatures and objects within 3 yards of ones we already had (same entry, map, phase
-- and spawn mask). One of each pair goes.

-- Everywhere else upstream's copy stays and ours goes.
DELETE FROM `creature` WHERE `guid` IN (9689016, 9689017, 9689018);
DELETE FROM `creature_addon` WHERE `guid` IN (9689016, 9689017, 9689018);
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND (`guid` IN (9689016, 9689017, 9689018) OR `linkedGuid` IN 
(9689016, 9689017, 9689018));

-- Objects: upstream's copy goes.
DELETE FROM `gameobject` WHERE `guid` IN (910551, 910552, 910553, 910554, 910555);

-- Our Blackbreath Cronies that went had their own SmartAI rows; upstream's copies stay.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (-9689017, -9689018);
