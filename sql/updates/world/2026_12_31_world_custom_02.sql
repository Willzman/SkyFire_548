-- Skyguard Prisoner (Escape from Skettis, 11085): there is one, and his script moves him to one of the three cages each
-- time he appears. We spawned three, which often ended up in the same cage.
DELETE FROM `creature` WHERE `guid` IN (9724446, 9724447) AND `id` = 23383;
DELETE FROM `creature_addon` WHERE `guid` IN (9724446, 9724447);
UPDATE `creature` SET `position_x` = -3664.54, `position_y` = 3389.79, `position_z` = 312.952, `orientation` = 2.35619, `spawntimesecs` = 300 WHERE `guid` = 9724448 AND `id` = 23383;
