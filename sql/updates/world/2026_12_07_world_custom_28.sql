-- Primal Egg (item 94295, dropped by Primal Devilsaurs and Direhorns): the egg has a 3 day
-- duration and no script, so it expired without giving the Cracked Primal Egg (94296,
-- an openable container with loot). No item_script_names row existed for 94295.
-- From upstream SkyFire PR 1983; its Potion of Illusion row is left out, we already bind it.
DELETE FROM `item_script_names` WHERE `Id` = 94295;
INSERT INTO `item_script_names` (`Id`, `ScriptName`) VALUES
(94295, 'item_primal_egg');
