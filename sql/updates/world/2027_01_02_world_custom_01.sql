-- Enemies that quests ask to kill, but whose templates were recorded from a corpse or a guarded moment:
-- shown dead (UNIT_FLAG2_FEIGN_DEATH), stunned, immune to players or not selectable. Flags as in LoA.

-- shown dead or stunned
UPDATE `creature_template` SET `unit_flags`=`unit_flags` & ~0x22040300 | 0x8000, `unit_flags2`=`unit_flags2` & ~1, `dynamicflags`=`dynamicflags` & ~0x20
WHERE `entry` IN (
25488, -- Wooly Rhino Calf
29469, -- Ice Steppe Rhino
36176, -- Alliance Sailor (quest 14243)
39449, -- Southsea Mercenary (25231)
41466, -- Idra'kess Sentinel (25908)
41467, -- Idra'kess Enchantress (25908)
42916, -- Twilight Soulreaper (26829)
43995, -- Needlerock Mystic (26770)
57257, -- Cave Horror
58455, -- Stillwater Crocolisk (30342)
60455, -- Osul Invader (30991)
60580, -- Amani Skullbreaker
63082, -- Paleblade Flesheater (30292)
63974, -- Krik'thik Locust-Guard (30244, 30246)
65840, -- Strongarm Airman (31775)
65841, -- Strongarm Private (31775)
65842, -- Strongarm Medic (31775)
65905, -- Strongarm Lieutenant (31775)
66290  -- Garrosh'ar Gear-Greaser (30069)
);
-- 119073 and 29266 are "Permanent Feign Death"; 28559 (untrackable) stays
UPDATE `creature_template_addon` SET `auras`='28559', `bytes1`=0 WHERE `entry`=60455;
UPDATE `creature_template_addon` SET `auras`='' WHERE `entry` IN (65841,65842) AND `auras`='29266';
UPDATE `creature_template_addon` SET `bytes1`=0 WHERE `entry`=63082; -- lay dead

-- immune to players
UPDATE `creature_template` SET `unit_flags`=`unit_flags` & ~0x100
WHERE `entry` IN (
4006,  -- Deepmoss Webspinner (26063)
23671, -- Halfdan the Ice-Hearted (11249, 11260)
26452, -- Leviroth (11626)
28416, -- Rhunok (12647)
37513, -- Sabersnout (24534, 25044)
42057, -- Kvaldir Bonesnapper (25860)
42058, -- Kvaldir Sandreaper (25860)
43372, -- Fungalmancer Glop (26583, 28390)
47679, -- Winna Hazzard (28213)
47790, -- Magistrate Burnside (28235)
48156, -- Magma Lord Kolob (28266, 28438)
53366, -- Leyara (29203)
64274, -- Krik'thik War Wagon (30264)
64275, -- Krik'thik Catapult (30264)
64995  -- Adjunct Sek'ot (31510)
);
UPDATE `creature_template` SET `unit_flags`=`unit_flags` & ~0x2000000 WHERE `entry`=63007; -- Kyparite (31079): could not be targeted

-- Gaohun the Soul-Severer (30296): an enemy to kill, not a creature to ride
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=62881;
UPDATE `creature_template` SET `npcflag`=`npcflag` & ~0x1000000 WHERE `entry`=62881;
