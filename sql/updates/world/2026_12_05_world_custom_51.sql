-- Scarlet Monastery, normal mode: upstream's Whitemane loot rolls reference 88294 ("which High Commander Durand rolls
-- twice"), but no reference 88294 exists in our database or upstream's, and Durand dropped all ten dungeon items
-- (88294 to 88303) at 100%. The reference is the ten items, one of them per roll; Durand rolls it twice and Whitemane
-- once, as upstream describes.
DELETE FROM `reference_loot_template` WHERE `entry` = 88294;
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(88294, 88294, 0, 1, 1, 1, 1),
(88294, 88295, 0, 1, 1, 1, 1),
(88294, 88296, 0, 1, 1, 1, 1),
(88294, 88297, 0, 1, 1, 1, 1),
(88294, 88298, 0, 1, 1, 1, 1),
(88294, 88299, 0, 1, 1, 1, 1),
(88294, 88300, 0, 1, 1, 1, 1),
(88294, 88301, 0, 1, 1, 1, 1),
(88294, 88302, 0, 1, 1, 1, 1),
(88294, 88303, 0, 1, 1, 1, 1);
DELETE FROM `creature_loot_template` WHERE `entry` = 60040 AND `item` BETWEEN 88294 AND 88303;
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(60040, 88294, 100, 1, 0, -88294, 2);
