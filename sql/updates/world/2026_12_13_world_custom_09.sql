-- Script names in the world DB that had no code behind them. Safe to run twice.

-- Black Temple, Angered Soul Fragment (23398): bound to npc_angered_soul_fragment since 2026-11-29, but the
-- C++ was never ported, so its SmartAI ran instead (Anger every 7-11 s, never despawning). The script is now
-- ported from TrinityCore 3.3.5: it flickers invisible out of combat, casts Anger once in melee range, and
-- Anger (41986) ends it.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=23398;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_angered_soul_fragment' WHERE `entry`=23398;
DELETE FROM `spell_script_names` WHERE `spell_id`=41986 AND `ScriptName`='spell_soul_fragment_anger';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (41986,'spell_soul_fragment_anger');

-- Ulduar, Hookshot (62323): cond_hookshot belonged to LoA's Flame Leviathan, which was replaced by upstream
-- SkyFire's on 2026-11-24. A missing condition script counts as true, so the row already only checked for a
-- Flame Leviathan Seat; drop the dead name.
UPDATE `conditions` SET `ScriptName`='' WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=62323 AND `ScriptName`='cond_hookshot';

-- Uldum, Gobbles! (quest 27950): spell_gobbles_initialize, spell_summon_schnottz, spell_gobbles_phase_player and
-- npc_gobbles_ritual_actor are back in zone_uldum.cpp; their bindings (sql/updates/world/2026_12_02_world_custom_34.sql) are unchanged.
