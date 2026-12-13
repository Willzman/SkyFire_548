-- Emberstone Cannon 38424 (Gilneas, 234493 and 234495): 2026_12_11_world_custom_27 set them to stand, but the later
-- Gilneas port (2026_12_11_world_custom_37, from LoA-Playerbots) set them back to waypoint movement. They have no path
-- (no creature_addon, no waypoint_data, here or in LoA), so the core logs them and they stand anyway. Safe to run twice.
UPDATE `creature` SET `MovementType` = 0 WHERE `guid` IN (234493, 234495) AND `id` = 38424;
