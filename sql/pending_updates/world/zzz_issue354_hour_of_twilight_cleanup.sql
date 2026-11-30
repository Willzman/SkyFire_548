-- Hour of Twilight: upstream's spawn file replaces the map's creatures, but our old spawns (guids 9672000 to 9672999)
-- kept their addon and formation rows, which the server then reported as orphans. None of those guids exists any more.
DELETE `a` FROM `creature_addon` `a` LEFT JOIN `creature` `c` ON `c`.`guid` = `a`.`guid` WHERE `c`.`guid` IS NULL AND `a`.`guid` BETWEEN 9672000 AND 9672999;
DELETE `f` FROM `creature_formations` `f` LEFT JOIN `creature` `c` ON `c`.`guid` = `f`.`memberGUID` WHERE `c`.`guid` IS NULL AND `f`.`memberGUID` BETWEEN 9672000 AND 9672999;
DELETE `f` FROM `creature_formations` `f` LEFT JOIN `creature` `c` ON `c`.`guid` = `f`.`leaderGUID` WHERE `c`.`guid` IS NULL AND `f`.`leaderGUID` BETWEEN 9672000 AND 9672999;
