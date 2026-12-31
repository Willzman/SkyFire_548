-- Troggish Troubles (27789): Stonevault Ruffian and Goon hit almost three times as hard as other level 45 creatures
-- (213-380 instead of 76-100), so the eight that come every ten seconds destroyed the Blam Turret in the first wave.
UPDATE `creature_template` SET `mindmg` = 76, `maxdmg` = 100 WHERE `entry` IN (46711, 46712) AND `mindmg` = 213;

-- Foreman Oslow (43194) stood twice at the Lakeshire bridge. Each player who rescued him gets their own (script), and
-- the fixed one answered nobody.
DELETE FROM `creature` WHERE `guid` = 9784248 AND `id` = 43194;
DELETE FROM `creature_addon` WHERE `guid` = 9784248;
