-- Lesser Infernal (35591, Desolace, Mannoroc Coven) attacks players but had UNIT_FLAG_NOT_SELECTABLE (0x02000000),
-- so nobody could target it back and bots stayed in combat with it (#472). TrinityCore 4.4.2, pandaria_5.4.8 and
-- LoA all have unit_flags 0 for it. Safe to run twice.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x02000000 WHERE `entry` = 35591;
