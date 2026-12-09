-- Quest gap fill: Beastmaster's Quarry beasts and Wrathion's "Preparing to Strike"
--
-- 1. Beastmaster's Quarry (Krasarang Wilds, Domination Point / Lion's Landing).
--    The Hunt dailies 32161-32166 start from the snares Jorn Skyseer and the other vendors sell
--    and complete from the quest log. Their reward cast (133132 / 133143 / 133152) summons the
--    stunned beast next to the player (SummonProperties 3053, ally: it takes the player's faction).
--    The player talks to it to take the Quarry quest (32181-32186), which hands over the beast
--    as an item to bring back to Jorn Skyseer. The three beasts had no creature_template, so the
--    summon failed and the six Quarry quests could not be taken.
--    Templates from pandaria_5.4.8 (alexkulya), npcflag (quest giver) and starters from
--    TrinityCore 12.1.0 and Questie. The beast leaves once its quest is taken (our own SmartAI).

DELETE FROM `creature_template` WHERE `entry` IN (67498,67503,67508);
INSERT INTO `creature_template` (`entry`,`modelid1`,`name`,`minlevel`,`maxlevel`,`exp`,`faction_A`,`faction_H`,`npcflag`,
`speed_walk`,`speed_run`,`scale`,`npc_rank`,`mindmg`,`maxdmg`,`attackpower`,`dmg_multiplier`,`baseattacktime`,`rangeattacktime`,
`unit_class`,`unit_flags2`,`family`,`type`,`type_flags`,`AIName`,`InhabitType`,`HoverHeight`,`Health_mod`,`Mana_mod`,
`Mana_mod_extra`,`Armor_mod`,`RegenHealth`,`WDBVerified`) VALUES
(67498,39588,'Krasari Elder',90,90,4,14,14,2,1,1.14286,1,1,11839,17339,45299,1,2000,2000,1,2048,125,1,2097352,'SmartAI',3,1,30,1,1,1,1,18414),
(67503,43243,'Ancient Bloodcrown Crane',90,90,4,14,14,2,1,1.14286,1,1,11839,17339,45299,1,2000,2000,1,2048,125,1,2097352,'SmartAI',3,1,30,1,1,1,1,18414),
(67508,46242,'Colossal Viseclaw',90,90,4,14,14,2,1,1.14286,1,1,11839,17339,45299,1,2000,2000,1,2048,125,1,2097352,'SmartAI',3,1,25,1,1,1,1,18414);

DELETE FROM `creature_queststarter` WHERE `id` IN (67498,67503,67508);
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(67503,32181), -- Beastmaster's Quarry: The Crane (Alliance)
(67498,32182), -- Beastmaster's Quarry: The Tiger (Alliance)
(67508,32183), -- Beastmaster's Quarry: The Crab (Alliance)
(67503,32184), -- Beastmaster's Quarry: The Crane (Horde)
(67498,32185), -- Beastmaster's Quarry: The Tiger (Horde)
(67508,32186); -- Beastmaster's Quarry: The Crab (Horde)

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (67498,67503,67508) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,
`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,
`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(67498,0,0,0,19,0,100,0,0,0,0,0,0,41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Krasari Elder - On Quest Accepted - Despawn'),
(67503,0,0,0,19,0,100,0,0,0,0,0,0,41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Bloodcrown Crane - On Quest Accepted - Despawn'),
(67508,0,0,0,19,0,100,0,0,0,0,0,0,41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Colossal Viseclaw - On Quest Accepted - Despawn');

-- 2. Preparing to Strike (32870): the spawned Wrathion at the Tavern in the Mists (71424) gives it,
--    as in pandaria_5.4.8. The summoned Wrathion (71426) needs the earlier legendary quests first.
DELETE FROM `creature_queststarter` WHERE `id`=71424 AND `quest`=32870;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(71424,32870); -- Preparing to Strike
