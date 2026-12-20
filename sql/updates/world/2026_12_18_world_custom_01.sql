-- Where Kings Walk (13188): Stormwind stays visible while the quest is in progress (#756).
-- Spell 60815 "WGA Phase" (phase aura, phase 176) was applied in Stormwind City (area 1519) during the quest,
-- copied from LoA-Playerbots on 2026-12-11. In SkyFire's phase IDs a character with phase 176 sees only
-- phase-176 objects, and nothing in Stormwind has that phase: King Varian and every other phaseless NPC vanished.
DELETE FROM `spell_area` WHERE `spell` = 60815 AND `area` = 1519 AND `quest_start` = 13188;
