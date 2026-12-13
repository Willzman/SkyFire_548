-- Quest gap fill: the Pandaren campaign NPCs of 5.1 / 5.3 (all part of 5.4.8)
--   Horde 5.1:      Thrall in the Valley of Trials and on the Echo Isles (Find Thrall!, The Horde Is Family, De-Subjugation)
--   Alliance 5.1:   Fanlyr Silverthorn and Jaina in Teldrassil (The Darnassus Mission), Vereesa in Dalaran (the purge quests)
--   Alliance:       Sky Admiral Rogers aboard the Skyfire, Krasarang Wilds (Domination Point dailies)
--   5.3:            the Darkspear Rebellion in Durotar (Amber Kearnen, Vol'jin x2, Zen'tabra, Ki'ta Arrowtusk)
-- Each chain's first quest already had its giver; the NPCs the rest of the chain needs had no spawn in any
-- emulator database and seven had no creature_template.
--   Templates: pandaria_5.4.8 (alexkulya); faction and quest relations from TrinityCore 12.1.0, the Darkspear
--     Rebellion starters TrinityCore lacks from Questie.
--   Positions: QuestieDB corrections (zone percentages) turned into world coordinates with the client's
--     WorldMapArea / DungeonMap tables, height from the server's map files. Ki'ta at Sen'jin is TrinityCore 12.1.0's
--     spawn; Vereesa stands where the Silver Enclave Vereesa (30115) does, in the 5.1 Dalaran (map 1106).
--   Phases (QuestieDB / Questie Phasing.lua conditions), our own phase ids 2286-2292 (in Phase.dbc, unused here).
--     Only small sub-areas get rows, each with the default phase 169 (left out during Da Perfect Spies, 25444,
--     whose phase aura Durotar already gives), so nothing else there changes.
-- GUIDs 9698000-9698012. Safe to run twice.

-- 1. Templates
DELETE FROM `creature_template` WHERE `entry` IN (67386,68025,68077,70978,71027,71148,71333);
INSERT INTO `creature_template` (`entry`,`modelid1`,`name`,`subname`,`minlevel`,`maxlevel`,`exp`,`faction_A`,`faction_H`,`npcflag`,
`speed_walk`,`speed_run`,`scale`,`npc_rank`,`mindmg`,`maxdmg`,`attackpower`,`dmg_multiplier`,`baseattacktime`,`rangeattacktime`,
`unit_class`,`unit_flags2`,`type`,`type_flags`,`InhabitType`,`HoverHeight`,`Health_mod`,`Mana_mod`,`Mana_mod_extra`,`Armor_mod`,
`RegenHealth`,`WDBVerified`) VALUES
(67386,45220,'Sky Admiral Rogers',NULL,90,90,4,1732,1732,2,1,1.14286,1,1,11839,17339,45299,1,2000,2000,1,2048,7,0,3,1,10,1,1,1,1,18414),
(68025,38689,'Thrall',NULL,93,93,4,1801,1801,2,1,1.14286,1,1,11839,17339,45299,1,2000,2000,1,2048,7,4,3,1,1200,250,1,1,1,18414),
(68077,46339,'Fanlyr Silverthorn',NULL,90,90,4,1735,1735,2,1,1.14286,1,0,9839,14339,42299,1,2000,2000,1,2048,7,0,3,1,1,1,1,1,1,18414),
(70978,31232,'Vol''jin',NULL,93,93,4,2661,2661,2,1,1.14286,1,1,11839,17339,45299,1,2000,2000,1,2048,7,2097224,3,1,400,1,1,1,1,18414),
(71027,38876,'Amber Kearnen','SI:7',90,90,4,1078,1078,2,1,1.14286,1,0,9839,14339,42299,1,2000,2000,1,2048,7,0,3,1,1,1,1,1,1,18414),
(71148,31232,'Vol''jin',NULL,93,93,4,2650,2650,2,1,1.14286,1,1,11839,17339,45299,1,2000,2000,1,2048,7,2097224,3,1,400,1,1,1,1,18414),
(71333,48810,'Ki''ta Arrowtusk',NULL,90,90,4,2663,2663,2,1,1.14286,1,0,9839,14339,42299,1,2000,2000,1,2048,7,0,3,1,1,1,1,1,1,18414);

-- Templates we had, with a hostile faction or no quest giver flag
UPDATE `creature_template` SET `faction_A`=534, `faction_H`=534, `npcflag`=`npcflag`|2 WHERE `entry`=68651; -- Lady Jaina Proudmoore (was 14, hostile)
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (68687,71320); -- Vereesa Windrunner, Zen'tabra

-- 2. Spawns
DELETE FROM `creature` WHERE `guid` BETWEEN 9698000 AND 9698012;
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnMask`,`phaseId`,`phaseGroup`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,
`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`dynamicflags`) VALUES
(9698000,68025,1,1,2286,0,0,0,-600.66,-4244.04,38.96,0,300,0,0,1,0,0,0,0,0),        -- Thrall, Valley of Trials
(9698001,68025,1,1,2287,0,0,0,-1084.58,-5185.27,0.64,0,300,0,0,1,0,0,0,0,0),        -- Thrall, Echo Isles (De-Subjugation)
(9698002,68025,1,1,2288,0,0,0,-1271.94,-5549.95,20.91,0,300,0,0,1,0,0,0,0,0),       -- Thrall, Echo Isles (after it)
(9698003,68077,1,1,0,0,0,0,9872.35,1881.89,1325.38,0,300,0,0,1,0,0,0,0,0),          -- Fanlyr Silverthorn, Teldrassil
(9698004,68651,1,1,0,0,0,0,9870.39,1886.59,1326.44,0,300,0,0,1,0,0,0,0,0),          -- Lady Jaina Proudmoore, Teldrassil
(9698005,68687,1106,1,0,0,0,0,5796.43,799.352,661.953,4.67748,300,0,0,1,0,0,0,0,0), -- Vereesa Windrunner, Dalaran (5.1)
(9698006,70978,1,1,0,0,0,0,395.87,-4589.86,54.72,0,300,0,0,1,0,0,0,0,0),            -- Vol'jin, Razor Hill
(9698007,71148,1,1,0,0,0,0,-779.02,-4944.12,20.11,0,300,0,0,1,0,0,0,0,0),           -- Vol'jin, Sen'jin Village
(9698008,71027,1,1,0,0,0,0,1462.88,-4839.43,29.19,0,300,0,0,1,0,0,0,0,0),           -- Amber Kearnen, Skull Rock
(9698009,71320,1,1,0,0,0,0,423.01,-4700.90,30.56,0,300,0,0,1,0,0,0,0,0),            -- Zen'tabra, Razor Hill
(9698010,71333,1,1,2291,0,0,0,394.81,-4595.67,55.12,0,300,0,0,1,0,0,0,0,0),         -- Ki'ta Arrowtusk, Razor Hill
(9698011,71333,1,1,2292,0,0,0,-775.273,-4872.12,20.1104,1.06947,300,0,0,1,0,0,0,0,0), -- Ki'ta Arrowtusk, Sen'jin Village
(9698012,67386,870,1,0,0,0,0,-2585.42,2175.42,0,0,300,0,0,1,0,0,0,0,0);             -- Sky Admiral Rogers, aboard the Skyfire

-- 3. Phases
DELETE FROM `phase_area` WHERE `AreaId` IN (363,6453,6750,367) AND `PhaseId` IN (169,2286,2287,2288,2291,2292);
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(363,169,'Valley of Trials - default phase'),
(363,2286,'Valley of Trials - Thrall until The Horde Is Family (32320) is complete'),
(6453,169,'Echo Isles - default phase'),
(6453,2287,'Echo Isles - Thrall for De-Subjugation: 32320 complete, 32372 not'),
(6453,2288,'Echo Isles - Thrall after De-Subjugation (32372) is complete'),
(6750,169,'Razor Hill watchtower - default phase'),
(6750,2291,'Razor Hill watchtower - Ki''ta Arrowtusk after Battlefield: Barrens (32811) or Battle of Razor Hill (32814)'),
(367,169,'Sen''jin Village - default phase'),
(367,2292,'Sen''jin Village - Ki''ta Arrowtusk (Horde) until Vol''jin of the Darkspear (32867)');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceEntry` IN (363,6453,6750,367) AND `SourceGroup` IN (169,2286,2287,2288,2291,2292);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
-- default phase, except while Da Perfect Spies' phase aura is on
(26,169,363,0,0,9,0,25444,0,0,1,0,0,'','Valley of Trials default phase - not on Da Perfect Spies'),
(26,169,6453,0,0,9,0,25444,0,0,1,0,0,'','Echo Isles default phase - not on Da Perfect Spies'),
(26,169,6750,0,0,9,0,25444,0,0,1,0,0,'','Razor Hill watchtower default phase - not on Da Perfect Spies'),
(26,169,367,0,0,9,0,25444,0,0,1,0,0,'','Sen''jin Village default phase - not on Da Perfect Spies'),
-- Thrall, Valley of Trials: The Horde Is Family neither rewarded nor complete
(26,2286,363,0,0,8,0,32320,0,0,1,0,0,'','Thrall (Valley of Trials) - The Horde Is Family not rewarded'),
(26,2286,363,0,0,28,0,32320,0,0,1,0,0,'','Thrall (Valley of Trials) - The Horde Is Family not complete'),
-- Thrall, Echo Isles 1: 32320 rewarded or complete, 32372 neither
(26,2287,6453,0,0,8,0,32320,0,0,0,0,0,'','Thrall (Echo Isles 1) - The Horde Is Family rewarded'),
(26,2287,6453,0,0,8,0,32372,0,0,1,0,0,'','Thrall (Echo Isles 1) - De-Subjugation not rewarded'),
(26,2287,6453,0,0,28,0,32372,0,0,1,0,0,'','Thrall (Echo Isles 1) - De-Subjugation not complete'),
(26,2287,6453,0,1,28,0,32320,0,0,0,0,0,'','Thrall (Echo Isles 1) - or The Horde Is Family complete'),
(26,2287,6453,0,1,8,0,32372,0,0,1,0,0,'','Thrall (Echo Isles 1) - De-Subjugation not rewarded'),
(26,2287,6453,0,1,28,0,32372,0,0,1,0,0,'','Thrall (Echo Isles 1) - De-Subjugation not complete'),
-- Thrall, Echo Isles 2: 32372 rewarded or complete
(26,2288,6453,0,0,8,0,32372,0,0,0,0,0,'','Thrall (Echo Isles 2) - De-Subjugation rewarded'),
(26,2288,6453,0,1,28,0,32372,0,0,0,0,0,'','Thrall (Echo Isles 2) - or De-Subjugation complete'),
-- Ki'ta, Razor Hill: Battlefield: Barrens (32811) or Battle of Razor Hill (32814) rewarded
(26,2291,6750,0,0,8,0,32811,0,0,0,0,0,'','Ki''ta (Razor Hill) - Battlefield: Barrens rewarded'),
(26,2291,6750,0,1,8,0,32814,0,0,0,0,0,'','Ki''ta (Razor Hill) - or Battle of Razor Hill rewarded'),
-- Ki'ta, Sen'jin: Horde, Vol'jin of the Darkspear (32867) not rewarded
(26,2292,367,0,0,8,0,32867,0,0,1,0,0,'','Ki''ta (Sen''jin) - Vol''jin of the Darkspear not rewarded'),
(26,2292,367,0,0,6,0,67,0,0,0,0,0,'','Ki''ta (Sen''jin) - Horde');

-- 4. Quest relations
DELETE FROM `creature_queststarter` WHERE `id` IN (67386,68025,68077,68651,68687,70978,71027,71148,71320,71333) AND `quest` IN
(32142,32146,32157,32320,32372,32327,32328,32416,32417,32418,32419,32420,32421,32423,32809,32810,32811,32813,32814,32819,32862,32867,32871,32872);
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(67386,32142),(67386,32146),(67386,32157),                    -- Sky Admiral Rogers (TC 12.1.0)
(68025,32320),(68025,32372),                                  -- Thrall (TC 12.1.0)
(68077,32327),(68077,32328),                                  -- Fanlyr Silverthorn (TC 12.1.0)
(68651,32416),                                                -- Jaina (TC 12.1.0)
(68687,32417),(68687,32418),(68687,32419),(68687,32420),(68687,32421),(68687,32423), -- Vereesa (TC 12.1.0)
(71027,32809),(71027,32810),                                  -- Amber Kearnen (Questie)
(70978,32811),                                                -- Vol'jin, Razor Hill (Questie)
(71148,32813),(71148,32814),(71148,32819),                    -- Vol'jin, Sen'jin (Questie)
(71333,32862),(71333,32867),(71333,32872),                    -- Ki'ta Arrowtusk (Questie)
(71320,32871);                                                -- Zen'tabra (Questie)

DELETE FROM `creature_questender` WHERE `id` IN (67386,68025,68077,68687,70978,71027,71148,71320,71333) AND `quest` IN
(32142,32146,32157,32451,32452,32319,32320,32372,32326,32327,32416,32417,32418,32419,32420,32421,32808,32809,32810,32811,32812,
32813,32814,32819,32862,32867,32871,32872,32895,32896);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES   -- all TC 12.1.0
(67386,32142),(67386,32146),(67386,32157),(67386,32451),(67386,32452),
(68025,32319),(68025,32320),(68025,32372),
(68077,32326),(68077,32327),
(68687,32416),(68687,32417),(68687,32418),(68687,32419),(68687,32420),(68687,32421),
(71027,32808),(71027,32809),
(71320,32810),
(70978,32811),(70978,32814),(70978,32871),
(71148,32813),(71148,32819),(71148,32867),
(71333,32812),(71333,32862),(71333,32872),(71333,32895),(71333,32896);
