-- Creature movement fixes: dread wastes
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- from LoA: Generic Bunny (60025) guid 8175806, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175806;

-- from LoA: Generic Bunny (60025) guid 8175807, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175807;

-- from LoA: Generic Bunny (60025) guid 8175842, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175842;

-- from LoA: Generic Bunny (60025) guid 8175857, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175857;

-- from LoA: Generic Bunny (60025) guid 8175884, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175884;

-- from LoA: Generic Bunny (60025) guid 8175890, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175890;

-- from LoA: Generic Bunny (60025) guid 8175891, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175891;

-- from LoA: Generic Bunny (60025) guid 8175897, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175897;

-- from LoA: Generic Bunny (60025) guid 8175911, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175911;

-- from LoA: Generic Bunny (60025) guid 8175912, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175912;

-- from LoA: Generic Bunny (60025) guid 8175913, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175913;

-- from LoA: Generic Bunny (60025) guid 8175914, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175914;

-- generated (replace if real data turns up): Dreadspinner (62000) guid 8176727, Dread Wastes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8176727;

-- generated (replace if real data turns up): Coldbite Crocolisk (62023) guid 8176077, Dread Wastes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8176077;

-- from LoA: Greatback Mushan (62029) guid 8175983, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175983;

-- from LoA: Greatback Mushan (62029) guid 8177544, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8177544;

-- generated (replace if real data turns up): Greatback Mushan (62029) guid 8177545, Dread Wastes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8177545;

-- generated (replace if real data turns up): Greatback Mushan (62029) guid 8177551, Dread Wastes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8177551;

-- from LoA: Greatback Mushan (62029) guid 8177563, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8177563;

-- generated (replace if real data turns up): Greatback Mushan (62029) guid 8177678, Dread Wastes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8177678;

-- generated (replace if real data turns up): Greatback Mushan (62029) guid 8177681, Dread Wastes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8177681;

-- generated (replace if real data turns up): Greatback Mushan (62029) guid 8177683, Dread Wastes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8177683;

-- from LoA: Greatback Mushan (62029) guid 8177684, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8177684;

-- from LoA: Greatback Mushan (62029) guid 8177686, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8177686;

-- from LoA: Greatback Mushan (62029) guid 8177694, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8177694;

-- generated (replace if real data turns up): Mantid Bunny (62090) guid 9618537, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618537;

-- generated (replace if real data turns up): Mantid Bunny (62090) guid 9618530, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618530;

-- generated (replace if real data turns up): Shek'zeer Bladesworn (62563) guid 8178590, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8178590;

-- generated (replace if real data turns up): Shek'zeer Bladesworn (62563) guid 8178602, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8178602;

-- generated (replace if real data turns up): Shek'zeer Bladesworn (62563) guid 8178617, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8178617;

-- generated (replace if real data turns up): Shek'zeer Bladesworn (62563) guid 9741433, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9741433;

-- generated (replace if real data turns up): Shek'zeer Bladesworn (62563) guid 9741428, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9741428;

-- generated (replace if real data turns up): Kil'ruk the Wind-Reaver (62588) guid 9618160, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618160;

-- generated (replace if real data turns up): Kil'ruk the Wind-Reaver (62588) guid 9618093, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618093;

-- generated (replace if real data turns up): Kil'ruk the Wind-Reaver (62588) guid 9618090, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618090;

-- generated (replace if real data turns up): Kil'ruk the Wind-Reaver (62588) guid 9618088, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618088;

-- generated (replace if real data turns up): Kor'thik Resonator (62755) guid 8177720, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8177720;

-- generated (replace if real data turns up): Kor'thik Resonator (62755) guid 9741504, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9741504;

-- generated (replace if real data turns up): Kor'thik Resonator (62755) guid 9741503, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9741503;

-- generated (replace if real data turns up): Rikkitun Villager (62770) guid 8178115, Dread Wastes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8178115;

-- generated (replace if real data turns up): Emperor Crab (63329) guid 8175796, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8175796;

-- generated (replace if real data turns up): Emperor Crab (63329) guid 8175797, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175797;

-- generated (replace if real data turns up): Emperor Crab (63329) guid 8175799, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175799;

-- generated (replace if real data turns up): Emperor Crab (63329) guid 8175800, Dread Wastes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8175800;

-- generated (replace if real data turns up): Emperor Crab (63329) guid 8175804, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8175804;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618406, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618406;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618399, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618399;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618397, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618397;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618395, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618395;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618394, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618394;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618390, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618390;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618389, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618389;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618387, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618387;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618380, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618380;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618379, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618379;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618376, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618376;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618373, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618373;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618366, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618366;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618188, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618188;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618186, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618186;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618031, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618031;

-- generated (replace if real data turns up): Amber Parasite (63865) guid 9618030, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618030;

-- generated (replace if real data turns up): Ringtail Bandit (63871) guid 8178994, Dread Wastes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8178994;

-- generated (replace if real data turns up): Ringtail Bandit (63871) guid 8179171, Dread Wastes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8179171;

-- from LoA: Muckscale Slayer (63999) guid 8179006, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179006;

-- generated (replace if real data turns up): Muckscale Shaman (64008) guid 8179351, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8179351;

-- from LoA: Finding Kovok - Effects Bunny (64253) guid 8179361, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179361;

-- from LoA: Finding Kovok - Effects Bunny (64253) guid 8179365, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179365;

-- from LoA: Finding Kovok - Effects Bunny (64253) guid 8179366, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179366;

-- from LoA: Finding Kovok - Effects Bunny (64253) guid 8179367, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179367;

-- from LoA: Finding Kovok - Effects Bunny (64253) guid 8179368, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179368;

-- generated (replace if real data turns up): Zan'thik Manipulator (64973) guid 8179472, Dread Wastes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8179472;

-- generated (replace if real data turns up): Zan'thik Manipulator (64973) guid 8179712, Dread Wastes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8179712;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618832, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618832;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618827, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618827;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618826, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618826;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618806, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618806;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618776, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618776;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618772, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618772;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618760, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618760;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618262, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618262;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618844, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618844;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618846, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618846;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618849, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618849;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618852, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618852;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618860, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618860;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618864, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618864;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618868, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618868;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618869, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618869;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618878, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618878;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618880, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618880;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618881, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618881;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618882, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618882;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618892, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618892;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618893, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618893;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618907, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618907;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618911, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618911;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618914, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618914;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618918, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618918;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618926, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618926;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618951, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618951;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618953, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618953;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618955, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618955;

-- generated (replace if real data turns up): Haunt of Fear (65251) guid 9618957, Dread Wastes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618957;

-- from LoA: A Mysterious Voice (65357) guid 8175988, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175988;

-- generated (replace if real data turns up): Ik'thik Slayer (65584) guid 8176134, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8176134;

-- generated (replace if real data turns up): Ik'thik Slayer (65584) guid 8176148, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8176148;

-- generated (replace if real data turns up): Ik'thik Slayer (65584) guid 8177440, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8177440;

-- generated (replace if real data turns up): Ik'thik Slayer (65584) guid 9742933, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9742933;

-- from LoA: Dead Kyparite Pulverizer (65886) guid 8179217, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179217;

-- from LoA: Dead Kyparite Pulverizer (65886) guid 8179231, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179231;

-- from LoA: Dead Kyparite Pulverizer (65886) guid 8179237, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179237;

-- from LoA: Dead Muckscale (65887) guid 8178996, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8178996;

-- from LoA: Dead Muckscale (65887) guid 8178997, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8178997;

-- from LoA: Dead Muckscale (65887) guid 8179253, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179253;

-- from LoA: Dead Muckscale (65887) guid 8179257, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179257;

-- from LoA: Dead Muckscale (65887) guid 8179258, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179258;

-- from LoA: Dead Muckscale (65887) guid 8179264, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179264;

-- from LoA: Dead Muckscale (65887) guid 8179265, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179265;

-- from LoA: Dead Muckscale (65887) guid 8179266, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179266;

-- from LoA: Dead Muckscale (65887) guid 8179274, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179274;

-- from LoA: Dead Muckscale (65887) guid 8179275, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179275;

-- from LoA: Dead Muckscale (65887) guid 8179276, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179276;

-- from LoA: Dead Muckscale (65887) guid 8179277, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179277;

-- from LoA: Dead Muckscale (65887) guid 8179278, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179278;

-- from LoA: Dead Muckscale (65887) guid 8179285, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179285;

-- from LoA: Dead Muckscale (65887) guid 8179288, Dread Wastes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8179288;

-- generated (replace if real data turns up): Giant Stingray (66852) guid 8179551, Dread Wastes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8179551;

-- generated (replace if real data turns up): Ik'thik Slayer (67035) guid 9618146, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618146;

-- generated (replace if real data turns up): Ik'thik Slayer (67035) guid 9618141, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618141;

-- generated (replace if real data turns up): Ik'thik Slayer (67035) guid 9618139, Dread Wastes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9618139;

-- generated (replace if real data turns up): Brewgarden Defender (63033) guid 8177774, Dread Wastes: patrols its camp (9 guards, none walking): stops by Brewgarden Defender, Brewgarden Defender, Brewgarden Brewer, Brewgarden Brewer, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81777740;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81777740,1,1001.360,3432.480,256.487,0.7748,9000,0,0,100,0),
(81777740,2,1002.670,3434.670,256.630,0.0000,0,0,0,100,0),
(81777740,3,1002.267,3447.336,256.380,1.5098,7000,0,0,100,0),
(81777740,4,1000.800,3452.000,256.360,0.0000,0,0,0,100,0),
(81777740,5,997.330,3451.470,256.630,0.0000,0,0,0,100,0),
(81777740,6,996.036,3447.698,256.710,1.9073,8000,0,0,100,0),
(81777740,7,989.071,3426.850,256.930,3.5712,8000,0,0,100,0),
(81777740,8,1013.330,3409.600,256.900,0.0000,0,0,0,100,0),
(81777740,9,1015.200,3409.600,256.900,0.0000,0,0,0,100,0),
(81777740,10,1014.688,3412.448,256.900,5.2995,5000,0,0,100,0),
(81777740,11,1015.200,3409.600,256.900,0.0000,0,0,0,100,0),
(81777740,12,1013.330,3409.600,256.900,0.0000,0,0,0,100,0),
(81777740,13,999.200,3423.470,256.900,0.0000,0,0,0,100,0),
(81777740,14,999.200,3427.470,256.630,0.0000,0,0,0,100,0),
(81777740,15,1000.000,3430.400,256.630,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8177774,81777740,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63033 ON DUPLICATE KEY UPDATE `path_id`=81777740;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8177774;
