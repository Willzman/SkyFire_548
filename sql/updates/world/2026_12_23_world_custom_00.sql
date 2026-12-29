-- Deepwind Gorge: the mine carts that roll behind whoever stole them (client cache data of build 18414)
DELETE FROM `creature_template` WHERE `entry` IN (71071, 71073);
INSERT INTO `creature_template` (`entry`, `modelid1`, `name`, `minlevel`, `maxlevel`, `exp`, `faction_A`, `faction_H`, `speed_walk`, `speed_run`, `scale`, `baseattacktime`, `rangeattacktime`, `unit_class`, `unit_flags`, `unit_flags2`, `type`, `type_flags`, `VehicleId`, `InhabitType`, `Health_mod`, `movementId`, `RegenHealth`) VALUES
(71071, 49028, 'Alliance Mine Cart', 90, 90, 4, 35, 35, 1, 1.8, 1, 2000, 2000, 1, 33554562, 2048, 10, 5242882, 2129, 3, 0.02381, 180, 1),
(71073, 49028, 'Horde Mine Cart', 90, 90, 4, 35, 35, 1, 1.8, 1, 2000, 2000, 1, 33554562, 2048, 10, 5242882, 2128, 3, 0.02381, 180, 1);

DELETE FROM `creature_model_info` WHERE `modelid` = 49028;
INSERT INTO `creature_model_info` (`modelid`, `bounding_radius`, `combat_reach`, `gender`, `modelid_other_gender`) VALUES
(49028, 0.3, 1.5, 2, 0);
