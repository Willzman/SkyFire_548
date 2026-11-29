-- Scripts ported from TrinityCore (cata_classic) and Legends of Azeroth for elites that had none (issue #333).

-- Ulduar trash (Legends of Azeroth)
UPDATE `creature_template` SET `ScriptName` = 'npc_ironwork_cannon' WHERE `entry` = 33264 AND `ScriptName` = '' AND `AIName` = '';
UPDATE `creature_template` SET `ScriptName` = 'npc_ulduar_runeforged_sentry' WHERE `entry` = 34234 AND `ScriptName` = '' AND `AIName` = '';
UPDATE `creature_template` SET `ScriptName` = 'npc_ulduar_mechagnome_battletank' WHERE `entry` = 34164 AND `ScriptName` = '' AND `AIName` = '';
UPDATE `creature_template` SET `ScriptName` = 'npc_storm_tempered_keeper' WHERE `entry` IN (33699, 33722) AND `ScriptName` = '' AND `AIName` = '';
UPDATE `creature_template` SET `ScriptName` = 'npc_charged_sphere' WHERE `entry` = 33715 AND `ScriptName` = '' AND `AIName` = '';

-- The Stockade: the two NPCs that walk in when Hogger and Randolph Moloch die (TrinityCore)
UPDATE `creature_template` SET `ScriptName` = 'npc_warden_thelwater' WHERE `entry` = 46409 AND `ScriptName` = '' AND `AIName` = '';
UPDATE `creature_template` SET `ScriptName` = 'npc_mortimer_moloch' WHERE `entry` = 46482 AND `ScriptName` = '' AND `AIName` = '';

-- Lakeshire Inn brawl (TrinityCore)
UPDATE `creature_template` SET `ScriptName` = 'npc_big_earl' WHERE `entry` = 43248 AND `ScriptName` = '' AND `AIName` = '';
UPDATE `creature_template` SET `ScriptName` = 'npc_dumpy_and_keeshan' WHERE `entry` IN (43249, 43184) AND `ScriptName` = '' AND `AIName` = '';

-- Silverpine Forest: Worgen Sentry (TrinityCore)
UPDATE `creature_template` SET `ScriptName` = 'npc_silverpine_worgen_sentry' WHERE `entry` = 44987 AND `ScriptName` = '' AND `AIName` = '';
DELETE FROM `creature_text` WHERE `entry` = 44987;
INSERT INTO `creature_text` (`entry`, `groupid`, `id`, `text`, `type`, `language`, `probability`, `emote`, `duration`, `sound`, `comment`) VALUES
(44987, 0, 0, 'Hurry, my lord! The enemy is upon us!', 14, 0, 100, 0, 0, 0, 'Worgen Sentry - on death'),
(44987, 0, 1, 'They come!', 14, 0, 100, 0, 0, 0, 'Worgen Sentry - on death');

-- The Vortex Pinnacle: Slipstream Landing Zone lets its passengers off (TrinityCore)
UPDATE `creature_template` SET `ScriptName` = 'npc_vp_slipstream_landing_zone' WHERE `entry` = 45504 AND `ScriptName` = '' AND `AIName` = '';
