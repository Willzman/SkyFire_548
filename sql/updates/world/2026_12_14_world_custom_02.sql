-- Gilneas: phases 182 and 184 were never applied (issue #668).
-- Each step of the Gilneas story is a spell_area aura "Phase - Quest Zone-Specific NN" (aura 261) on
-- zones 4714 and 4755: 181 (68481) 14375-14386, 183 (68483) 14386-14466, 186 (69484) 14466-24676 ...
-- 182 (68482) and 184 (69077) had no row and nothing else casts them, so Prince Liam Greymane (36140),
-- Lord Godfrey (36606) and the other spawns that are only in those phases could never be seen.
-- 182: from accepting 14336 Kill or Be Killed (incomplete, complete or rewarded) until 14386 Leader of the Pack is rewarded.
-- 184: from accepting 14465 To Greymane Manor until 14466 The King's Observatory is rewarded.
DELETE FROM `spell_area` WHERE `spell` IN (68482, 69077) AND `area` IN (4714, 4755);
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_end`, `aura_spell`, `racemask`, `gender`, `autocast`, `quest_start_status`, `quest_end_status`) VALUES
(68482, 4714, 14336, 14386, 0, 0, 2, 1, 74, 11),
(68482, 4755, 14336, 14386, 0, 0, 2, 1, 74, 11),
(69077, 4714, 14465, 14466, 0, 0, 2, 1, 74, 11),
(69077, 4755, 14465, 14466, 0, 0, 2, 1, 74, 11);

-- Handovers: each phase ended when a quest was rewarded, but the giver or ender of the next quest
-- still stands in that phase, so the story stalled at every step (the next NPC was gone). Each phase
-- now lasts until the quest whose NPC stands in it is handed in (the next phase still starts as before):
-- 171 (72870) to 14294 Time to Regroup (giver Lord Darius Crowley, 35906)
-- 172 (72872) to 14222 Last Stand (ender 35566)
-- 183 (68483) to 24438 Exodus (giver King Genn Greymane, 36743)
-- 186 (69484) to 24904 The Battle for Gilneas City (giver 37783)
-- 187 (69485) to 24903 Vengeance or Survival (giver 38611)
-- 190 (70696) to 24678 Knee-Deep (giver 38539)
-- 188 (69486) to 24680 Keel Harbor (giver 38144)
-- 189 (70695) to 26706 Endgame (giver and ender 43727)
UPDATE `spell_area` SET `quest_end`=14294 WHERE `spell`=72870 AND `area` IN (4714, 4755) AND `quest_start`=14159;
UPDATE `spell_area` SET `quest_end`=14222 WHERE `spell`=72872 AND `area` IN (4714, 4755) AND `quest_start`=14293;
UPDATE `spell_area` SET `quest_end`=24438 WHERE `spell`=68483 AND `area` IN (4714, 4755) AND `quest_start`=14386;
UPDATE `spell_area` SET `quest_end`=24904 WHERE `spell`=69484 AND `area` IN (4714, 4755) AND `quest_start`=14466;
UPDATE `spell_area` SET `quest_end`=24903 WHERE `spell`=69485 AND `area` IN (4714, 4755) AND `quest_start`=24676;
UPDATE `spell_area` SET `quest_end`=24678 WHERE `spell`=70696 AND `area` IN (4714, 4755) AND `quest_start`=24904;
UPDATE `spell_area` SET `quest_end`=24680 WHERE `spell`=69486 AND `area` IN (4714, 4755) AND `quest_start`=24902;
UPDATE `spell_area` SET `quest_end`=26706 WHERE `spell`=70695 AND `area` IN (4714, 4755) AND `quest_start`=24679;
