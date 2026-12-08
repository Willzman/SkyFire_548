-- Quest gap step 6: Master Liu (Vale of Eternal Blossoms) offers Research Project: The Pandaren Empire (31289) again.
-- He already ends it and starts its sister daily 31288; Warcraft Wiki names him as its starter.
-- Safe to run twice.
DELETE FROM `creature_queststarter` WHERE `id`=63984 AND `quest`=31289;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (63984,31289);
