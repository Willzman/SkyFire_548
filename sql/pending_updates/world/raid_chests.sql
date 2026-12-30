-- Megaera's chests were placed in phase 1, which no player is in: nobody could see or open them
UPDATE `gameobject` SET `phaseId` = 0 WHERE `id` IN (218805, 218806) AND `map` = 1098 AND `phaseId` = 1;
-- Megaera's chest was not placed in raid finder, so she had no loot there (10/25-player normal = 24, raid finder = 128)
UPDATE `gameobject` SET `spawnMask` = `spawnMask` | 128 WHERE `id` = 218805 AND `map` = 1098;
-- Siege of Orgrimmar chests without a name
UPDATE `gameobject_template` SET `name` = 'Tears of the Vale' WHERE `entry` IN (232092, 233028) AND `name` = '';
UPDATE `gameobject_template` SET `name` = 'Vault of Forbidden Treasures' WHERE `entry` = 232164 AND `name` = '';
