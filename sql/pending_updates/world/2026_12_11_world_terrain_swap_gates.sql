-- Krasarang Wilds beach terrain, as pandaria 5.4.8 does it: both the Domination Point (1061) and the
-- Lion's Landing (1062) terrain appear once the player has rewarded Domination Point (32108, Horde) or
-- Lion's Landing (32109, Alliance). Before this, 1061 had no condition, so every player saw the built
-- Horde base from the start, and 1062 was Alliance-only.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 25 AND `SourceGroup` = 0 AND `SourceEntry` IN (1061, 1062);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(25,0,1061,0,0,8,0,32108,0,0,0,0,0,'','Domination Point terrain swap if q32108 rewarded'),
(25,0,1061,0,1,8,0,32109,0,0,0,0,0,'','Domination Point terrain swap if q32109 rewarded'),
(25,0,1062,0,0,8,0,32108,0,0,0,0,0,'','Lion''s Landing terrain swap if q32108 rewarded'),
(25,0,1062,0,1,8,0,32109,0,0,0,0,0,'','Lion''s Landing terrain swap if q32109 rewarded');

-- Gilneas coast (map tiles 35-36 x 26-27, Duskhaven and the shore to the north): the terrain changes in
-- two steps during the worgen starting zone, as in pandaria's phase_definitions. Nothing ever switched
-- them on, so the spawns placed for those stages (e.g. the Drowning Watchmen of phase 183) stood up to
-- 30 yd under the ground. The Gilneas City terrain (638) covers other tiles and is left as it is.
--   655 GilneasPhase1: from Leader of the Pack (14386) until The King's Observatory (14466) - phase 183
--   656 GilneasPhase2: from The King's Observatory (14466) on - phases 186 and later
DELETE FROM `terrain_swap_defaults` WHERE `MapId` = 654 AND `TerrainSwapMap` IN (655, 656);
INSERT INTO `terrain_swap_defaults` (`MapId`,`TerrainSwapMap`,`Comment`) VALUES
(654,655,'Gilneas - Duskhaven after the earthquake (14386 to 14466)'),
(654,656,'Gilneas - Duskhaven after The King''s Observatory (14466)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 25 AND `SourceGroup` = 0 AND `SourceEntry` IN (655, 656);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(25,0,655,0,0,8,0,14386,0,0,0,0,0,'','Gilneas Phase 1 terrain if q14386 rewarded'),
(25,0,655,0,0,8,0,14466,0,0,1,0,0,'','and q14466 not rewarded'),
(25,0,656,0,0,8,0,14466,0,0,0,0,0,'','Gilneas Phase 2 terrain if q14466 rewarded');

-- The Jade Forest landing sites, as in pandaria: the Alliance crash site terrain (971) only for the
-- Alliance, Hellscream's Fist's (1076) only for the Horde. Both were shown to everyone.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 25 AND `SourceGroup` = 0 AND `SourceEntry` IN (971, 1076);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(25,0,971,0,0,6,0,469,0,0,0,0,0,'','Jade Forest Alliance starting terrain for the Alliance only'),
(25,0,1076,0,0,6,0,67,0,0,0,0,0,'','Jade Forest Horde starting terrain for the Horde only');

-- The Wandering Isle (map 860), as in pandaria: the hurt turtle's terrain (975) from Risking It All
-- (30767) until The Healing of Shen-zin Su (29799), then the healed turtle's (976). Neither was ever
-- switched on, so Aysa, the Deepscale Ravager and the injured sailors stood off the ground.
DELETE FROM `terrain_swap_defaults` WHERE `MapId` = 860 AND `TerrainSwapMap` IN (975, 976);
INSERT INTO `terrain_swap_defaults` (`MapId`,`TerrainSwapMap`,`Comment`) VALUES
(860,975,'Wandering Isle - turtle hurt (30767 to 29799)'),
(860,976,'Wandering Isle - turtle healed (29799)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 25 AND `SourceGroup` = 0 AND `SourceEntry` IN (975, 976);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(25,0,975,0,0,8,0,30767,0,0,0,0,0,'','Turtle hurt terrain if q30767 rewarded'),
(25,0,975,0,0,8,0,29799,0,0,1,0,0,'','and q29799 not rewarded'),
(25,0,975,0,1,28,0,30767,0,0,0,0,0,'','or q30767 complete'),
(25,0,976,0,0,8,0,29799,0,0,0,0,0,'','Turtle healed terrain if q29799 rewarded');

-- The Lost Isles (map 648), after pandaria's phase_definitions: Town-in-a-Box (661) from It's a
-- Town-In-A-Box (14245) until Volcanoth! (24958), then the volcano eruption (659). pandaria leaves short
-- gaps while some quests are in progress; here each terrain stays on for its whole stretch.
DELETE FROM `terrain_swap_defaults` WHERE `MapId` = 648 AND `TerrainSwapMap` IN (659, 661);
INSERT INTO `terrain_swap_defaults` (`MapId`,`TerrainSwapMap`,`Comment`) VALUES
(648,661,'Lost Isles - Town in a Box (14245 to 24958)'),
(648,659,'Lost Isles - volcano eruption (24958)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 25 AND `SourceGroup` = 0 AND `SourceEntry` IN (659, 661);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(25,0,661,0,0,8,0,14245,0,0,0,0,0,'','Town in a Box terrain if q14245 rewarded'),
(25,0,661,0,0,8,0,24958,0,0,1,0,0,'','and q24958 not rewarded'),
(25,0,661,0,0,28,0,24958,0,0,1,0,0,'','and q24958 not complete'),
(25,0,661,0,1,28,0,14245,0,0,0,0,0,'','or q14245 complete'),
(25,0,659,0,0,8,0,24958,0,0,0,0,0,'','Volcano eruption terrain if q24958 rewarded'),
(25,0,659,0,1,28,0,24958,0,0,0,0,0,'','or q24958 complete');
