-- Li Li's Day Off (29950): the Li Li summoned by Li Li's Wishing-Stone (56549) gets the script that makes her
-- follow and gives the three exploration credits (npc_li_li_day_off). Safe to run twice.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_li_li_day_off' WHERE `entry` = 56549;
