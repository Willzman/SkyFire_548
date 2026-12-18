-- Orithos the Sky Darkener (28647, Death's Breach) stays at his post (#759).
-- His patrol turns 47 yd from the permanent Scarlet Crusade vs Death Knight Champion fight; he got pulled
-- into it and chased off down the hill, in combat, where death knights could not take or hand in
-- Tonight We Dine in Havenshire (12679). UNIT_FLAG_IMMUNE_TO_NPC (0x200): NPCs never fight him.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 0x200 WHERE `entry` = 28647;
