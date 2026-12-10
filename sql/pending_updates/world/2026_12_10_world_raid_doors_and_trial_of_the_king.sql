-- Raid doors that nothing opened (found by tools/pathaudit/doorpath.py: closed, unscripted doors on the navmesh route
-- from an instance entrance to a boss, or between bosses).
--
-- Blackwing Lair: the instance script opened five stand-in doors (Doodad_BOSSGATE01, Doodad_Drake_Rider_portcullis,
-- Alterac Valley Gate, Gate, Vaccuum - Exit Gate) spawned on top of the raid's own portcullises, so the real
-- portcullises stayed shut after Razorgore, Vaelastrasz, Broodlord and the three drakes, and nothing at all opened
-- the one after Chromaggus. The script now opens the real ones (TrinityCore's blackwing_lair.h ids); the stand-ins
-- go. Portcullises 179115 (after the drakes) and 176966 (Nefarian's) were spawned open to work around this: they
-- start closed again, as in TrinityCore's data, and open when their boss is dead. The lever 179148 by Chromaggus's
-- room gets go_chromaggus_lever (TrinityCore): it opens his room and starts the fight.
DELETE FROM `gameobject` WHERE `guid` IN (246, 247, 248, 249, 250) AND `id` IN (175946, 175185, 180424, 185483, 181125) AND `map` = 469;
UPDATE `gameobject` SET `state` = 1 WHERE `map` = 469 AND `id` IN (176966, 179115);
UPDATE `gameobject_template` SET `ScriptName` = 'go_chromaggus_lever' WHERE `entry` = 179148;
-- Ahn'Qiraj Temple: the doors after Skeram (180636) and the Twin Emperors (180635) now open when they die
-- (instance_temple_of_ahnqiraj, TrinityCore's door data). No data change needed.

-- Mogu'shan Palace: Trial of the King (DungeonEncounter 1442) had no encounter credit, so clearing it counted for
-- nothing (dungeon finder, encounter progress). The script casts 126952 "Trial of the King" credit when the trial
-- ends (a dummy aura, like the other spell-cast credits): count it as the encounter, as the other spell credits do.
DELETE FROM `spell_script_names` WHERE `spell_id` = 126952;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (126952, 'spell_gen_dungeon_credit');
DELETE FROM `instance_encounters` WHERE `entry` = 1442;
INSERT INTO `instance_encounters` (`entry`, `creditType`, `creditEntry`, `lastEncounterDungeon`, `comment`) VALUES (1442, 1, 126952, 0, 'Trial of the King');
