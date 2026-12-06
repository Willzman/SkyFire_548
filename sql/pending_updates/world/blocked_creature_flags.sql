-- Creatures players are meant to fight whose template carries flags that block it: not selectable,
-- immune to players, non-attackable, or the "dead, stunned" look (0x20000000, 0x40000) of a sniffed
-- corpse on every spawn. Neither Legends of Azeroth nor TrinityCore 4.4.2 (TDB 442.26081) has these
-- flags on them, and no script of ours clears them. Corpse spawns keep their look through the
-- Permanent Feign Death aura (29266) in their creature_addon, as in TrinityCore.

UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 5649; -- Sandfury Blood Drinker (56 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 7271; -- Witch Doctor Zum'rah (1 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 11448; -- Gordok Warlock (19 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 11450; -- Gordok Reaver (18 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040000 WHERE `entry` = 11682; -- Warsong Grunt (47 spawns): STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 14386; -- Wandering Eye of Kilrogg (4 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x20040100 WHERE `entry` = 17133; -- Aged Clefthoof (28 spawns): IMMUNE_TO_PC, STUNNED, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22000100 WHERE `entry` = 17731; -- Fen Ray (32 spawns): IMMUNE_TO_PC, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 21315; -- Ruul the Darkener (2 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x20040100 WHERE `entry` = 23674; -- Iron Rune Sage (18 spawns): IMMUNE_TO_PC, STUNNED, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x2000100 WHERE `entry` = 25387; -- En'kilah Gargoyle (13 spawns): IMMUNE_TO_PC, NOT_SELECTABLE
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x2000000 WHERE `entry` = 25760; -- Kvaldir Raider (62 spawns): NOT_SELECTABLE
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 26425; -- Drakkari Warrior (8 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 26447; -- Drakkari Shaman (12 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x100 WHERE `entry` = 26510; -- Tu'u'gwar (1 spawns): IMMUNE_TO_PC
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x20040100 WHERE `entry` = 26772; -- Icemist Warrior (12 spawns): IMMUNE_TO_PC, STUNNED, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x2000000 WHERE `entry` = 28221; -- Trapdoor Crawler (41 spawns): NOT_SELECTABLE
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x20040100 WHERE `entry` = 33071; -- Shatterspear Raider (37 spawns): IMMUNE_TO_PC, STUNNED, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040000 WHERE `entry` = 37082; -- Dusthoof Giraffe (11 spawns): STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040100 WHERE `entry` = 39951; -- Summit Defender (42 spawns): IMMUNE_TO_PC, STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040100 WHERE `entry` = 39972; -- Feralas Sentinel (69 spawns): IMMUNE_TO_PC, STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040100 WHERE `entry` = 43250; -- Needlerock Rider (33 spawns): IMMUNE_TO_PC, STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040100 WHERE `entry` = 46204; -- Corrupted Elementalist (32 spawns): IMMUNE_TO_PC, STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040100 WHERE `entry` = 46205; -- Citadel Veteran (27 spawns): IMMUNE_TO_PC, STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040100 WHERE `entry` = 46578; -- Twilight Miner (11 spawns): IMMUNE_TO_PC, STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040100 WHERE `entry` = 46579; -- Depths Overseer (3 spawns): IMMUNE_TO_PC, STUNNED, NOT_SELECTABLE, dead look
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x22040100 WHERE `entry` = 46610; -- Twilight Miner (10 spawns): IMMUNE_TO_PC, STUNNED, NOT_SELECTABLE, dead look
