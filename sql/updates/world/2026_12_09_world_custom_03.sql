-- Quest gap fill: the Golden Lotus givers of 5.4.8 that no emulator database spawns (Vale of Eternal Blossoms)
--   Ruins of Guo-Lai camp: Leven Dawnblade 59332, Anji Autumnlight 58503, Sun Tenderheart 59334, Kun Autumnlight 58504,
--     Rook Stonetoe 59333, Sinan the Dreamer 63266.
--   Golden Pagoda: Ren Firetongue 58469, He Softfoot 58470, Zhi the Harmonious 59905.
--   Whitepetal Lake: He Softfoot 59342, Ren Firetongue 59343.   Mistfall Village: Mayor Shiyo 59336.
-- QuestieDB's corrections give all of them a live (post-Siege of Orgrimmar) position; only the Pagoda posts of Leven 58408,
-- Anji 58465, Sun 58468 and Kun 58471 are emptied there as removed, and their quests stay out (reports/quest-gaps-removed.csv).
--   Positions: QuestieDB zone percentages turned into world coordinates (WorldMapArea); height from the server's map files,
--     or from the nearest spawns where the NPC stands on a structure (Mistfall, Whitepetal Lake).
--   Phases as in Questie's Phasing.lua, our own phase ids 2293-2296 on the Ruins of Guo-Lai (6032) and Whitepetal Lake
--     (6034) areas, each with the default phase 169 (neither area had phasing). The hub quests behind them are dailies,
--     so "done" means done today (condition 43) or in the quest log (condition 47).
--     Zhi stands at his first Pagoda spot: his other two need Leaving an Opening (30638), which is removed.
--   Quest relations: Questie (MoP), the enders also TrinityCore 12.1.0. 30200, 30302 and 31136 are left out: their only
--     ender is a removed Pagoda post.
-- GUIDs 9698100-9698113. Safe to run twice.

UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (59333,59336); -- Rook Stonetoe, Mayor Shiyo

DELETE FROM `creature` WHERE `guid` BETWEEN 9698100 AND 9698113;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,
`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9698100,59332,870,1,2293,0,0,0,1298.23,1624.48,345.65,0,300,0,0,1,0,0,0,0,0), -- Leven Dawnblade, Ruins of Guo-Lai (attack)
(9698101,58503,870,1,2294,0,0,0,1304.81,1620.68,345.64,0,300,0,0,1,0,0,0,0,0), -- Anji Autumnlight, Ruins of Guo-Lai (peace)
(9698102,59334,870,1,0,0,0,0,1290.30,1642.21,349.74,0,300,0,0,1,0,0,0,0,0),    -- Sun Tenderheart, Ruins of Guo-Lai
(9698103,58504,870,1,0,0,0,0,1304.81,1618.40,345.64,0,300,0,0,1,0,0,0,0,0),    -- Kun Autumnlight, Ruins of Guo-Lai
(9698104,59333,870,1,0,0,0,0,1306.16,1635.12,346.03,0,300,0,0,1,0,0,0,0,0),    -- Rook Stonetoe, Ruins of Guo-Lai
(9698105,63266,870,1,0,0,0,0,1259.59,1632.84,349.51,0,300,0,0,1,0,0,0,0,0),    -- Sinan the Dreamer, Ruins of Guo-Lai
(9698106,59336,870,1,0,0,0,0,652.25,1587.24,387.8,0,300,0,0,1,0,0,0,0,0),      -- Mayor Shiyo, Mistfall Village
(9698107,58469,870,1,0,0,0,0,1219.76,1045.36,417.41,0,300,0,0,1,0,0,0,0,0),    -- Ren Firetongue, Golden Pagoda
(9698108,58470,870,1,0,0,0,0,1218.58,1048.90,417.29,0,300,0,0,1,0,0,0,0,0),    -- He Softfoot, Golden Pagoda
(9698109,59342,870,1,2295,0,0,0,1118.00,1371.65,347.94,0,300,0,0,1,0,0,0,0,0), -- He Softfoot, Whitepetal Lake (no daily)
(9698110,59342,870,1,2296,0,0,0,1170.65,1374.94,351.4,0,300,0,0,1,0,0,0,0,0),  -- He Softfoot, Whitepetal Lake (Whitepetal daily)
(9698111,59343,870,1,0,0,0,0,1171.50,1409.40,343.1,0,300,0,0,1,0,0,0,0,0),     -- Ren Firetongue, Whitepetal Lake
(9698112,59905,870,1,0,0,0,0,1215.88,1041.56,417.71,0,300,0,0,1,0,0,0,0,0);    -- Zhi the Harmonious, Golden Pagoda

DELETE FROM `phase_area` WHERE `AreaId` IN (6032,6034) AND `PhaseId` IN (169,2293,2294,2295,2296);
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(6032,169,'Ruins of Guo-Lai - default phase'),
(6032,2293,'Ruins of Guo-Lai - Leven Dawnblade: Guo-Lai Encampment (31244) or Mogu within the Ruins (31295) today'),
(6032,2294,'Ruins of Guo-Lai - Anji Autumnlight: Guo-Lai Infestation / The Ruins of Guo-Lai (31240, 31248, 31294, 31296) today'),
(6034,169,'Whitepetal Lake - default phase'),
(6034,2295,'Whitepetal Lake - He Softfoot without the Whitepetal Lake daily (31131)'),
(6034,2296,'Whitepetal Lake - He Softfoot with the Whitepetal Lake daily (31131) today');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceEntry` IN (6032,6034) AND `SourceGroup` IN (2293,2294,2295,2296);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
-- 47 with mask 10: the quest is in the log (complete or not); 43: the daily was handed in today
(26,2293,6032,0,0,43,0,31244,0,0,0,0,0,'','Leven (Ruins attack) - Guo-Lai Encampment done today'),
(26,2293,6032,0,1,47,0,31244,10,0,0,0,0,'','Leven (Ruins attack) - or Guo-Lai Encampment in the log'),
(26,2293,6032,0,2,43,0,31295,0,0,0,0,0,'','Leven (Ruins attack) - or Mogu within the Ruins of Guo-Lai done today'),
(26,2293,6032,0,3,47,0,31295,10,0,0,0,0,'','Leven (Ruins attack) - or Mogu within the Ruins of Guo-Lai in the log'),
(26,2294,6032,0,0,43,0,31240,0,0,0,0,0,'','Anji (Ruins peace) - Guo-Lai Infestation done today'),
(26,2294,6032,0,1,47,0,31240,10,0,0,0,0,'','Anji (Ruins peace) - or Guo-Lai Infestation in the log'),
(26,2294,6032,0,2,43,0,31248,0,0,0,0,0,'','Anji (Ruins peace) - or The Ruins of Guo-Lai (31248) done today'),
(26,2294,6032,0,3,47,0,31248,10,0,0,0,0,'','Anji (Ruins peace) - or The Ruins of Guo-Lai (31248) in the log'),
(26,2294,6032,0,4,43,0,31294,0,0,0,0,0,'','Anji (Ruins peace) - or The Ruins of Guo-Lai (31294) done today'),
(26,2294,6032,0,5,47,0,31294,10,0,0,0,0,'','Anji (Ruins peace) - or The Ruins of Guo-Lai (31294) in the log'),
(26,2294,6032,0,6,43,0,31296,0,0,0,0,0,'','Anji (Ruins peace) - or The Ruins of Guo-Lai (31296) done today'),
(26,2294,6032,0,7,47,0,31296,10,0,0,0,0,'','Anji (Ruins peace) - or The Ruins of Guo-Lai (31296) in the log'),
(26,2295,6034,0,0,43,0,31131,0,0,1,0,0,'','He Softfoot (no daily) - Whitepetal Lake not done today'),
(26,2295,6034,0,0,47,0,31131,10,0,1,0,0,'','He Softfoot (no daily) - Whitepetal Lake not in the log'),
(26,2296,6034,0,0,43,0,31131,0,0,0,0,0,'','He Softfoot (daily) - Whitepetal Lake done today'),
(26,2296,6034,0,1,47,0,31131,10,0,0,0,0,'','He Softfoot (daily) - or Whitepetal Lake in the log');

DELETE FROM `creature_queststarter` WHERE `id` IN (58469,58470,58503,58504,59332,59333,59334,59336,59342,59343,59905,63266) AND `quest` IN
(30204,30205,30206,30225,30226,30227,30228,30233,30234,30265,30283,30284,30288,30291,30298,30299,30300,30301,30304,30305,30313,30314,
30338,30341,30342,30481,30482,30640,30641,30642,30643,31240,31244,31245,31246,31247,31294,31295,31296);
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(58504,30204),(63266,30205),(63266,30206),(58503,30225),(58503,30226),(58503,30227),(58503,30228),(59343,30233),(59343,30234),
(59343,30265),(58469,30283),(59343,30284),(59336,30288),(59343,30291),(59332,30298),(59334,30299),(59334,30300),(59332,30301),
(58504,30304),(59333,30305),(59342,30313),(59342,30314),(59343,30338),(59342,30341),(59343,30342),(59333,30481),(58470,30482),
(59905,30640),(59905,30641),(59905,30642),(59343,31240),(59343,31244),(59343,31245),(59343,31246),(59343,31247);

DELETE FROM `creature_questender` WHERE `id` IN (58469,58470,58503,58504,59332,59333,59334,59336,59342,59343,59905,63266) AND `quest` IN
(30204,30205,30206,30225,30226,30227,30228,30233,30234,30265,30283,30284,30288,30291,30298,30299,30300,30301,30304,30305,30313,30314,
30338,30341,30342,30481,30482,30640,30641,30642,30643,31240,31244,31245,31246,31247,31294,31295,31296);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(58504,30204),(63266,30205),(63266,30206),(58503,30225),(58503,30226),(58503,30227),(58503,30228),(58469,30283),(59343,30284),
(59336,30288),(59343,30291),(59332,30298),(59334,30299),(59334,30300),(59332,30301),(58504,30304),(59333,30305),(59342,30313),
(59342,30314),(59343,30338),(59342,30341),(59333,30481),(58470,30482),(59905,30640),(59905,30641),(59905,30642),(59905,30643),
(58503,31240),(59332,31244),(58503,31294),(59332,31295),(58503,31296),
(59343,30233),(59343,30234),(59343,30265),(59343,30342); -- these four were already there (the DELETE above takes them too)
