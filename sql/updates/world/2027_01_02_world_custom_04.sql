-- Pandaria storylines that shut a player out of their own quests, found by the quest sweep (#1006, #1007).

-- 1. Quests handed out together had a positive ExclusiveGroup, which means "only one of these": taking one refused the
-- others for good. Negative means "all of them before the next quest", which is what these chains need. None of them
-- exclude each other in Questie's data, and each group leads into the same next quest.
UPDATE `quest_template` SET `ExclusiveGroup`=-29628 WHERE `Id` IN (29628,29629,29630); -- A Strong Back, A Steady Hand, And a Heavy Fist
UPDATE `quest_template` SET `ExclusiveGroup`=-29633 WHERE `Id` IN (29633,29634); -- Zhi-Zhi, the Dextrous; Husshun, the Wizened
UPDATE `quest_template` SET `ExclusiveGroup`=-29985 WHERE `Id` IN (29985,29986); -- They Will Be Mist, Fog Wards
UPDATE `quest_template` SET `ExclusiveGroup`=-29999 WHERE `Id` IN (29999,30005); -- The Rider's Bind, Lighting Up the Sky
UPDATE `quest_template` SET `ExclusiveGroup`=-30001 WHERE `Id` IN (30001,30002); -- Moth-Ridden, Pages of History
UPDATE `quest_template` SET `ExclusiveGroup`=-30047 WHERE `Id` IN (30047,30172); -- The Chen Taste Test, Barreling Along
UPDATE `quest_template` SET `ExclusiveGroup`=-30271 WHERE `Id` IN (30271,30272,30695); -- Sha Can Awe, Striking the Rain, Ahead on the Way
UPDATE `quest_template` SET `ExclusiveGroup`=-30354 WHERE `Id` IN (30354,30356); -- No Sister Left Behind, Sever Their Supply Line
UPDATE `quest_template` SET `ExclusiveGroup`=-30496 WHERE `Id` IN (30496,30967); -- The Waterspeaker's Staff, Free the Dissenters
UPDATE `quest_template` SET `ExclusiveGroup`=-30599 WHERE `Id` IN (30599,30600,30604); -- A Monkey Idol, No Pack Left Behind, Breaking Broketooth
UPDATE `quest_template` SET `ExclusiveGroup`=-30602 WHERE `Id` IN (30602,30603); -- The Rabbitsfoot, The Broketooth Ravage
UPDATE `quest_template` SET `ExclusiveGroup`=-30607 WHERE `Id` IN (30607,30608); -- Hozen Love Their Keys, The Snackrifice
UPDATE `quest_template` SET `ExclusiveGroup`=-30788 WHERE `Id` IN (30788,30789); -- Golgoss, Arconiss
UPDATE `quest_template` SET `ExclusiveGroup`=-30888 WHERE `Id` IN (30888,30890); -- Breach in the Defenses, The Restless Watch
UPDATE `quest_template` SET `ExclusiveGroup`=-30981 WHERE `Id` IN (30981,31063,31064); -- Taoshi and Korvexxis, Lao-Chin and Serevex, Nurong and Rothek
UPDATE `quest_template` SET `ExclusiveGroup`=-31088 WHERE `Id` IN (31088,31090); -- Crime and Punishment, Better With Age
UPDATE `quest_template` SET `ExclusiveGroup`=-31680 WHERE `Id` IN (31680,31681); -- the same two, second version
UPDATE `quest_template` SET `ExclusiveGroup`=-31767 WHERE `Id` IN (31767,31768); -- Finish Them!, Fire Is Always the Answer
-- these are separate lines that meet later, or have nothing to do with each other
UPDATE `quest_template` SET `ExclusiveGroup`=0 WHERE `Id` IN (30029,30049, 30032,30051, 30592,30617, 31026,31085,31354,31398);
-- The Broketooth Ravage comes from the grummle The Rabbitsfoot frees, both after the walk to Burlap Waystation
UPDATE `quest_template` SET `PrevQuestId`=30592 WHERE `Id`=30603 AND `PrevQuestId`=30602;

-- 2. Lead-in quests that asked for the quest they lead to, so nobody could ever take them
UPDATE `quest_template` SET `NextQuestId`=0 WHERE (`Id`=30601 AND `NextQuestId`=30999) OR (`Id`=31015 AND `NextQuestId`=31016) OR (`Id`=32128 AND `NextQuestId`=32235);
UPDATE `quest_template` SET `PrevQuestId`=0 WHERE `Id` IN (30999,31016,31254,31255,32235) AND `PrevQuestId`=`NextQuestIdChain`;
-- A Dark Threat Looms (278): the sixth of its chain leads on to 280, not back to 274
UPDATE `quest_template` SET `NextQuestIdChain`=280 WHERE `Id`=278 AND `NextQuestIdChain`=274;

-- 3. Garrosh'ar Point (5853), the Alliance's first hours in the Jade Forest: the camp (phase 1740) only showed while
-- The Mission (29548) was in progress, and after The Right Tool For The Job (31735) everybody but the Sha vanished.
DELETE FROM `phase_area` WHERE `AreaId`=5853 AND `PhaseId` IN (1740,169);
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(5853,1740,'Garrosh\'ar Point - Horde camp: from The Mission until The Right Tool For The Job'),
(5853,169,'Garrosh\'ar Point - default phase next to the Sha (170) after The Right Tool For The Job');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceEntry`=5853 AND `SourceGroup` IN (1740,169);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(26,1740,5853,0,0,47,0,29548,74,0,0,0,0,'','Horde camp - The Mission in the log or done'),
(26,1740,5853,0,0,47,0,31735,64,0,1,0,0,'','Horde camp - and The Right Tool For The Job not done'),
(26,169,5853,0,0,47,0,31735,64,0,0,0,0,'','Default phase - The Right Tool For The Job done');

-- 4. Isle of Thunder: aura 65141 puts players in phase 170 between The Storm Gathers and the first assault, but nothing
-- there uses that phase, so both bases looked empty, quest givers included. Keep the default phase next to it.
DELETE FROM `phase_area` WHERE `AreaId`=6507 AND `PhaseId`=169;
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES (6507,169,'Isle of Thunder - default phase');
