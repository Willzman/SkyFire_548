-- Quest gap step 9: quest givers that are hostile to every player (faction template 14, "Monster"), found by the
-- playerbots play-tester rerun (PR #518: "every quest giver is hostile to this bot"). SkyFire, LoA and pandaria all
-- have 14 for these; the factions below are TrinityCore 12.1.0's, checked against the 5.4.8 FactionTemplate.dbc.
--   Lor'themar Theron 68370 (starts and ends 32378 Clearing a Path, 32379 Legacy of the Korune, 32384 Trapping the
--     Leader; ends 32376) and 68084 (ends 32330): 1602 (Silvermoon City, friendly to the Horde), like the other
--     five Lor'themar entries with 1602 in our DB
--   Whispering Pandaren Spirit 68464 (pet battle spirit tamer, starts and ends 32440): 35 (friendly to all)
--   Card Trader Leila 70752 (Bizmo's Brawlpub; Brawler's Guild card quests 32836-32859; Card Trader Ami 70751 in the Horde
--     Brawl'gar Arena has 83, Horde generic): 84 (Alliance generic)
-- Safe to run twice.

UPDATE `creature_template` SET `faction_A`=1602, `faction_H`=1602 WHERE `entry` IN (68370,68084);
UPDATE `creature_template` SET `faction_A`=35, `faction_H`=35 WHERE `entry`=68464;
UPDATE `creature_template` SET `faction_A`=84, `faction_H`=84 WHERE `entry`=70752;

-- Whispering Pandaren Spirit: quest gap step 5 spawned it a second time (guid 9698305) on top of guid 8228117.
DELETE FROM `creature` WHERE `guid`=9698305;
