-- Pandaria: remove 22 player pets and class summons that were saved as permanent world spawns (sniffed with a
-- player's summons around). Each entry below is summoned only by a player class spell (client SpellEffect,
-- effect 28/56), and these spawns are lone ones standing where players fought:
--   5925 Grounding Totem (8177), 26125 Risen Ghoul (Raise Dead 46585), 28017 Bloodworm (Blood Parasite 50452),
--   54984 Treant (Force of Nature 102703), 55659 Wild Imp (104317), 58963 Shivarra (112868), 58964 Observer
--   (112869), 59738 Light's Hammer (122773), 61029 Primal Fire Elemental (Fire Elemental Totem 118291),
--   61245 Capacitor Totem (108269), 62982 Mindbender (123040), 64618 Beast (Dire Beast 126214).
-- No pool, formation, linked respawn, game event, addon or SmartAI row uses these GUIDs. Safe to run twice.
DELETE FROM `creature` WHERE `map` = 870 AND `id` IN (5925, 26125, 28017, 54984, 55659, 58963, 58964, 59738, 61029, 61245, 62982, 64618) AND `guid` IN
(9618159, 9618057, 9615853, 9615854, 9618084, 9618085, 9618709, 9618711, 9624359, 9624360, 9624590, 9615948, 8228028,
 9624362, 9615071, 9615824, 9618162, 9615149, 9624019, 9621078, 9624361, 9615183);
DELETE FROM `creature_addon` WHERE `guid` IN
(9618159, 9618057, 9615853, 9615854, 9618084, 9618085, 9618709, 9618711, 9624359, 9624360, 9624590, 9615948, 8228028,
 9624362, 9615071, 9615824, 9618162, 9615149, 9624019, 9621078, 9624361, 9615183);
