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
