-- Quests with a giver but nobody to hand them in to (#336), from LoA 5.4.8:
-- Move the Mountain (Twilight Highlands, both factions: Signal the Attack and the rest of the chain wait for it)
-- and A Kor'kron In Our Midst (Krasarang Wilds).
DELETE FROM `creature_questender` WHERE (`id`=45668 AND `quest`=27494) OR (`id`=45658 AND `quest`=27495) OR (`id`=68375 AND `quest`=32377);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(45668,27494),
(45658,27495),
(68375,32377);

-- Elites and rares without loot that LoA has loot for (#337): two of the six Krasarang war rares and God-Hulk Gulkan.
DELETE FROM `creature_loot_template` WHERE `entry` IN (68318,68319,70400);
INSERT INTO `creature_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`lootmode`,`groupid`,`mincountOrRef`,`maxcount`) VALUES
(68318,-738,15,1,0,9,11),
(68318,87217,17,1,0,1,1),
(68318,91838,100,1,0,9,11),
(68318,92783,29,1,0,1,1),
(68318,93227,15,1,0,1,1),
(68319,-738,15,1,0,9,11),
(68319,87217,16,1,0,1,1),
(68319,91838,100,1,0,9,11),
(68319,92787,26,1,0,1,1),
(68319,93227,15,1,0,1,1),
(70400,-752,10,1,0,1,1);
UPDATE `creature_template` SET `lootid`=`entry` WHERE `entry` IN (68318,68319,70400) AND `lootid`=0;
