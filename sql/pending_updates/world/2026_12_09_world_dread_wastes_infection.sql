-- Infection (31272, Hisek the Swarmkeeper, Dread Wastes): "Kill 6 infected wildlife. Infected wildlife may include
-- Bonedust Moths, Bluehide Mushan, and Mutating Scorpid." The objective is Kill Credit: Infection (63869), which
-- nothing gave. These are the only templates with those names (all spawned in the Dread Wastes); none had a kill
-- credit. Safe to run twice.
UPDATE `creature_template` SET `KillCredit1` = 63869 WHERE `entry` IN (63725, 63726, 63729, 63833) AND `KillCredit1` IN (0, 63869);
