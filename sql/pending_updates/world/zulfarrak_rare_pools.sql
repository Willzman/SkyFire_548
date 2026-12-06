-- Zul'Farrak: the rare pools 9257500-9257502 held only the rare with an explicit chance (12 or 20), so the pool system
-- refused them ("explicit chance sum is not 100") and Sandarr Dunereaver, Zerillis and Dustwraith never spawned.
-- As in LoA 5.4.8 (pools 190 and 229), each rare now shares its spot with an ordinary Sandfury mob that spawns the rest
-- of the time (chance 0 = the remaining share):
--   Sandarr Dunereaver 12% / Sandfury Shadowhunter (LoA's spawn), Zerillis 12% / Sandfury Blood Drinker (LoA's spawn),
--   Dustwraith 20% / our Sandfury Blood Drinker 81584 standing 7 yd from it (LoA has no pool for Dustwraith).
DELETE FROM `pool_creature` WHERE `guid` IN (9910000, 9910001, 81584);
DELETE FROM `creature` WHERE `guid` IN (9910000, 9910001);
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9910000,7246,209,2,0,0,0,0,1554.3,1006.74,8.96011,4.41568,7200,0,0,0,0,0,0,0,0),
(9910001,5649,209,2,0,0,0,0,1615.7,965.494,8.8995,2.63978,7200,0,0,0,0,0,0,0,0);
INSERT INTO `pool_creature` (`guid`,`pool_entry`,`chance`,`description`) VALUES
(9910000,9257500,0,'7246 Sandfury Shadowhunter (Sandarr Dunereaver spot)'),
(9910001,9257501,0,'5649 Sandfury Blood Drinker (Zerillis spot)'),
(81584,9257502,0,'5649 Sandfury Blood Drinker (Dustwraith spot)');
