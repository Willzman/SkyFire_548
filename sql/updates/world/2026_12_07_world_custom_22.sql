-- Zul'Aman: Vol'jin at the entrance makes the Strange Gong usable (it spawns unselectable), so the gate can be opened.
UPDATE `creature_template` SET `ScriptName` = 'npc_voljin_zulaman' WHERE `entry` = 52924;
