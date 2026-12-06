-- Freewheelin' Juntz Fitztittle (43376, level 32, Cape of Stranglethorn) threw
-- level-73 Ticking Bombs: his SmartAI cast 54962, which summons the Northrend
-- creature 29684 (level 73, level-73 melee damage). Juntz now summons 900210,
-- a level-32 copy of the bomb with the same model, faction and script.
-- 29684 itself is left alone: Northrend still uses it at level 73.
-- Fixes #443.

DELETE FROM `creature_template` WHERE `entry`=900210;
INSERT INTO `creature_template` (`entry`,`difficulty_entry_1`,`difficulty_entry_2`,`difficulty_entry_3`,`KillCredit1`,`KillCredit2`,`modelid1`,`modelid2`,`modelid3`,`modelid4`,`name`,`subname`,`IconName`,`gossip_menu_id`,`minlevel`,`maxlevel`,`exp`,`exp_unk`,`faction_A`,`faction_H`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`npc_rank`,`mindmg`,`maxdmg`,`dmgschool`,`attackpower`,`dmg_multiplier`,`baseattacktime`,`rangeattacktime`,`unit_class`,`unit_flags`,`unit_flags2`,`dynamicflags`,`family`,`trainer_type`,`trainer_class`,`trainer_race`,`minrangedmg`,`maxrangedmg`,`rangedattackpower`,`type`,`type_flags`,`type_flags2`,`lootid`,`pickpocketloot`,`skinloot`,`resistance1`,`resistance2`,`resistance3`,`resistance4`,`resistance5`,`resistance6`,`spell1`,`spell2`,`spell3`,`spell4`,`spell5`,`spell6`,`spell7`,`spell8`,`PetSpellDataId`,`VehicleId`,`mingold`,`maxgold`,`AIName`,`MovementType`,`InhabitType`,`HoverHeight`,`Health_mod`,`Mana_mod`,`Mana_mod_extra`,`Armor_mod`,`RacialLeader`,`questItem1`,`questItem2`,`questItem3`,`questItem4`,`questItem5`,`questItem6`,`movementId`,`RegenHealth`,`mechanic_immune_mask`,`flags_extra`,`ScriptName`,`ModLevel`,`detection_range`,`WDBVerified`) VALUES
(900210,0,0,0,0,0,15294,0,0,0,'Ticking Bomb','','',0,32,32,0,0,14,14,0,1,0.857143,1,0,45,60,0,108,1,2000,0,1,0,2048,8,0,0,0,0,31,46,10,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'SmartAI',0,3,1,1,1,1,1,0,0,0,0,0,0,0,100,1,0,0,'',0,20,15595);

-- The bomb's own script, as 29684's: on spawn cast Ticking Bomb (54955), despawn 5.5 s into combat.
DELETE FROM `smart_scripts` WHERE `entryorguid`=900210 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(900210,0,0,0,11,0,100,3,0,0,0,0,0,11,54955,1,0,0,0,0,1,0,0,0,0,0,0,0,'Ticking Bomb (Juntz) - On Respawn - Cast Ticking Bomb'),
(900210,0,1,0,0,0,100,3,5500,5500,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ticking Bomb (Juntz) - In Combat - Forced Despawn');

-- Juntz: summon the level-32 bomb at his victim (timed despawn after 90 s, the
-- duration of 54962, and attack the victim) instead of casting 54962.
UPDATE `smart_scripts` SET `action_type`=12, `action_param1`=900210, `action_param2`=3, `action_param3`=90000, `action_param4`=1,
    `comment`='Summon Ticking Bomb (level 32)'
WHERE `entryorguid`=43376 AND `source_type`=0 AND `id`=2;
