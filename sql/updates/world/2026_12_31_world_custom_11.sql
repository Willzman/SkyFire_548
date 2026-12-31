-- Troggish Troubles (27789): Stonevault Ruffian and Goon hit almost three times as hard as other level 45 creatures
-- (213-380 instead of 76-100), so the eight that come every ten seconds destroyed the Blam Turret in the first wave.
UPDATE `creature_template` SET `mindmg` = 76, `maxdmg` = 100 WHERE `entry` IN (46711, 46712) AND `mindmg` = 213;

-- Foreman Oslow (43194) stood twice at the Lakeshire bridge. Each player who rescued him gets their own (script), and
-- the fixed one answered nobody.
DELETE FROM `creature` WHERE `guid` = 9784248 AND `id` = 43194;
DELETE FROM `creature_addon` WHERE `guid` = 9784248;

-- Summoned out of sight (145 to 440 yards from the player), these creatures never set off: only what is near a player
-- is updated. Veranus hung in the air and Territorial Trespass (13051) gave no credit. Active creatures always are.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 30461 AND `id` = 6) OR (`entryorguid` = 17592 AND `id` = 6)
    OR (`entryorguid` = 26237 AND `id` = 10) OR (`entryorguid` = 14353 AND `id` = 10) OR (`entryorguid` = 3395 AND `id` = 3));
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `action_type`, `action_param1`, `target_type`, `comment`) VALUES
(30461, 0, 6, 0, 54, 100, 48, 1, 1, 'Veranus - On Summoned - Set Active'),
(17592, 0, 6, 0, 54, 100, 48, 1, 1, 'Razormaw - On Summoned - Set Active'),
(26237, 0, 10, 0, 54, 100, 48, 1, 1, 'Keristrasza - On Summoned - Set Active'),
(14353, 0, 10, 0, 54, 100, 48, 1, 1, 'Mizzle the Crafty - On Summoned - Set Active'),
(3395, 0, 3, 0, 54, 100, 48, 1, 1, 'Verog the Dervish - On Summoned - Set Active');

-- Shannox's Crystal Prison (99837) stuns without end and was saved with the character: whoever left Firelands trapped
-- stayed stunned everywhere, and got a new prison at each login. It only holds in Firelands now.
DELETE FROM `spell_area` WHERE `spell` = 99837;
INSERT INTO `spell_area` (`spell`, `area`, `autocast`) VALUES (99837, 5723, 0);
