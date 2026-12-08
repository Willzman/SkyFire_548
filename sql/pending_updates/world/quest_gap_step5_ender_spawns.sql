-- Quest gap step 5: quest enders that exist but are spawned nowhere, found by the playerbots play-tester
-- (finding "ender-no-spawn"). Positions from pandaria (alexkulya/pandaria_5.4.8); TrinityCore 4.4.2 has
-- Horzak and Keeshan at the same places, and LoA spawns all four too.
--   Krokk 33889 (Ashenvale): ends 13808 Mission Improbable
--   Stikwad 34512 (Ashenvale): ends 13879 Thunder Peak
--   Horzak Zignibble 35091 (Azshara): ends 14162 Report to Horzak
--   John J. Keeshan 43184 (Lakeshire Inn, Redridge): ends 26567 John J. Keeshan and 26607 They Drew First Blood
--     (TrinityCore phases him with invisibility auras 80816 / 81201; pandaria and LoA spawn him plainly, as here)
-- Starters with no spawn, found by the directed bot tests (both in pandaria and LoA at the same place):
--   Cassius the White 45669 (Twilight Highlands): starts 27637 Just You and Mathias (TrinityCore 12.1.0 has the same
--     spot in phase 327; pandaria and LoA spawn him plainly, as here)
-- Whispering Pandaren Spirit 68464 was in this list but is already spawned (guid 8228117, 2026_11_12_world_custom_48);
-- guid 9698305 was a duplicate and is only deleted here now (quest gap step 9).
-- Safe to run twice.

DELETE FROM `creature` WHERE `guid` BETWEEN 9698300 AND 9698305;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9698300,33889,1,1,0,0,0,0,2323.65,-2520.54,102.991,4.52771,300,0,0,0,0,0,0,0,0), -- Krokk
(9698301,34512,1,1,0,0,0,0,2501.03,-1303.75,135.117,0.244346,300,0,0,0,0,0,0,0,0), -- Stikwad
(9698302,35091,1,1,0,0,0,0,2945.52,-4980.34,126.031,2.53073,300,0,0,0,0,0,0,0,0), -- Horzak Zignibble
(9698303,43184,0,1,0,0,0,0,-9201.86,-2154.75,57.1866,4.59308,300,0,0,0,0,0,0,0,0), -- John J. Keeshan
(9698304,45669,0,1,0,0,0,0,-4171.3,-4725.37,126.875,0.925025,300,0,0,0,0,0,0,0,0); -- Cassius the White
