-- Zul'Farrak: upstream's files now spawn Chief Engineer Bilgewhizzle (7407), Tran'rek (44929) and the rare
-- Dustwraith (10081, pooled). Remove our earlier spawns of the same three at the same spots.
DELETE FROM `creature_addon` WHERE `guid` IN (9692057, 9692066, 9692069);
DELETE FROM `creature` WHERE `guid` IN (9692057, 9692066, 9692069) AND `id` IN (7407, 10081, 44929) AND `map` = 209;
