-- Upstream SkyFire PRs for this instance (issue #354): remove the doubled spawns.
-- Upstream's files add creatures and objects within 3 yards of ones we already had (same entry, map, phase
-- and spawn mask). One of each pair goes.

-- Everywhere else upstream's copy stays and ours goes.
DELETE FROM `creature` WHERE `guid` IN (9692012, 9692013, 9692014, 9692015, 9692016, 9692017, 9692018, 9692019, 
9692020, 9692021, 9692022, 9692023, 9692024, 9692025);
DELETE FROM `creature_addon` WHERE `guid` IN (9692012, 9692013, 9692014, 9692015, 9692016, 9692017, 9692018, 9692019, 
9692020, 9692021, 9692022, 9692023, 9692024, 9692025);
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND (`guid` IN (9692012, 9692013, 9692014, 9692015, 9692016, 
9692017, 9692018, 9692019, 9692020, 9692021, 9692022, 9692023, 9692024, 9692025) OR `linkedGuid` IN (9692012, 
9692013, 9692014, 9692015, 9692016, 9692017, 9692018, 9692019, 9692020, 9692021, 9692022, 9692023, 9692024, 9692025));
