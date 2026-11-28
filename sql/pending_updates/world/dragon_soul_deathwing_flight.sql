-- B28 (issue #264): Deathwing (55971) at Wyrmrest Summit stuttered while flying. His template allowed ground and
-- water movement only, so every point of his flight was pathed on the ground. Allow air as well (LoA has 7).
UPDATE `creature_template` SET `InhabitType` = 7 WHERE `entry` = 55971;
