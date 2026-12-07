-- Instance chests and devices that spawned with GO_FLAG_NOT_SELECTABLE (16) while nothing in their
-- script clears it, so players could never click them. The flags come from the stock SkyFire DB
-- (TrinityCore's values); our instance scripts follow Legends of Azeroth, which spawns them without it.

-- Chests spawned despawned and respawned by the instance when the boss dies: never needed the flag.
-- Reinforced Fel Iron Chest (Hellfire Ramparts), Dust Covered Chest (Karazhan chess),
-- Neptulon's Cache (Throne of the Tides normal), Cache of Eregos (The Oculus).
UPDATE `gameobject_template` SET `flags` = `flags` & ~16 WHERE `entry` IN (185168, 185169, 185119, 205216, 191349, 193603);

-- Devices the scripts gate with GO_FLAG_IN_USE (32) or not at all: Scourge Transporters at Light's Hammer,
-- the Oratory, the Rampart and Deathbringer's Rise (Icecrown Citadel), the Halls of Origination Transit
-- Device, the Hourglass of Time (Murozond, End Time).
UPDATE `gameobject_template` SET `flags` = `flags` & ~16 WHERE `entry` IN (202242, 202243, 202244, 202245, 204972, 209249);

-- Objects the scripts gate with GO_FLAG_INTERACT_COND (4): Tribunal Chest (Halls of Stone, opened when
-- the Tribunal of Ages ends), Beacons of Light (Temple Guardian Anhuur's shield phase).
UPDATE `gameobject_template` SET `flags` = (`flags` & ~16) | 4 WHERE `entry` IN (190586, 193996, 203133, 203136);
