-- C++ scripts that were registered but bound to nothing (gap list step 6: 23 "does not have a script name
-- assigned" lines at startup). Five are bound here, one is left unbound on purpose (Glubtok); the 17 superseded by working SmartAI or another bound script
-- are removed from the core in the same PR. Safe to run twice.

-- Deadmines: the Door Lever stays shut until the cannon has fired (its SmartAI still opens the door afterwards)
UPDATE `gameobject_template` SET `ScriptName` = 'go_door_lever_dm' WHERE `entry` = 101833;

-- Gilneas: the crows take off when a player comes near (upstream SkyFire's binding). npc_gilneas_crow only reacted
-- to spell 93275, which nothing casts, so the crows did nothing.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_flee_from_player' WHERE `entry` = 50260;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 50260 AND `source_type` = 0;

-- Durumu's Life Drain (Throne of Thunder): the full scripts (beam blocked by a player stepping in between, stun
-- hand-off, remaining duration kept) instead of the damage-only one
DELETE FROM `spell_script_names` WHERE `spell_id` = 133798;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(133798, 'spell_durumu_life_drain_eff'),
(133798, 'spell_durumu_life_drain_eff_aura');

-- Glubtok's Fire and Frost Blossom (Deadmines): spell_glubtok_blossom (upstream SkyFire) stays unbound. The add summon
-- is effect 1, which only the heroic SpellEffect rows have; this core doesn't give it to the normal-difficulty spell,
-- so normal never summons the adds and the script's hook can't attach (it logs a mismatch at startup if bound).
DELETE FROM `spell_script_names` WHERE `spell_id` IN (88129, 88169) AND `ScriptName` = 'spell_glubtok_blossom';

-- He Softfoot's Instant Poison (Siege of Orgrimmar, Fallen Protectors): the core zeroes the trigger spell, so the
-- poison only hurt through this aura script's proc; spell_he_instant_poison (Noxious removal) stays as well
DELETE FROM `spell_script_names` WHERE `spell_id` = 143210 AND `ScriptName` = 'spell_he_instance_poison';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (143210, 'spell_he_instance_poison');

-- Sha of Anger (Kun-Lai): Overcome by Anger near the world boss. 35114 is a shared bunny; the script now acts only
-- while a live Sha of Anger is within 60 yd, so the other spawns stay plain bunnies.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_sha_of_anger_bunny' WHERE `entry` = 35114;
