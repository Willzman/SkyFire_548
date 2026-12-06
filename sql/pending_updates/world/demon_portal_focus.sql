-- Portals of the Legion (5581 Horde, 14374 Alliance), Desolace: the Hand of Iruxos (spell 18762)
-- needs spell focus 1471 ("Demon Portal") within reach, and nothing in the world had one.
-- Spawn the [DND] Spell Focus (186624) at each of the 10 Demon Portals, with a 6 yd reach
-- (data1 is the diameter) so a player clicking the portal is inside it.
UPDATE `gameobject_template` SET `data1`=12 WHERE `entry`=186624;

-- Six of the portals needed a quest condition (flag 4) with no quest set, so the client
-- would not let anyone use them; the other four have no flag. Drop it.
UPDATE `gameobject_template` SET `flags`=`flags`&~4 WHERE `entry` IN (177243,177365,177366,177367,177368,177369);

DELETE FROM `gameobject` WHERE `guid` BETWEEN 9696110 AND 9696119;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`) VALUES
(9696110,186624,1,1,0,0,-1703.56,1747.92,60.5614,0,0,0,0,1,300,255,1),
(9696111,186624,1,1,0,0,-2002.06,1866.33,52.4633,0,0,0,0,1,300,255,1),
(9696112,186624,1,1,0,0,-2067.9,1844.89,60.4518,0,0,0,0,1,300,255,1),
(9696113,186624,1,1,0,0,-1985.62,1944.33,62.1731,0,0,0,0,1,300,255,1),
(9696114,186624,1,1,0,0,-1865.29,1990.25,62.8822,0,0,0,0,1,300,255,1),
(9696115,186624,1,1,0,0,-1774.85,1975.78,61.1707,0,0,0,0,1,300,255,1),
(9696116,186624,1,1,0,0,-1669.82,1956.21,61.4355,0,0,0,0,1,300,255,1),
(9696117,186624,1,1,0,0,-1922.37,1808.77,66.7608,0,0,0,0,1,300,255,1),
(9696118,186624,1,1,0,0,-1944.78,1844.43,65.9396,0,0,0,0,1,300,255,1),
(9696119,186624,1,1,0,0,-1928.12,1757.31,74.2315,0,0,0,0,1,300,255,1);
