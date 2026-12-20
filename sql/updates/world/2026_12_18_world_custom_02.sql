-- Battle for the Skies (29786): accepting it puts the player in phase 524 (npc_aysa_in_wind_temple), where the
-- six Firework Launchers (64507) are, but Zhao-Ren (55786, spawn 225854) had no phase: the player never saw
-- the boss to shoot down. Put him in 524 with the launchers (his JustDied returns the player to 169).
UPDATE `creature` SET `phaseId` = 524, `phaseGroup` = 0 WHERE `guid` = 225854 AND `id` = 55786;
