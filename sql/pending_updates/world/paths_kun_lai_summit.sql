-- Creature movement fixes: kun lai summit
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- from LoA: ELM General Purpose Bunny Hide Body (24288) guid 8169014, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169014;

-- from LoA: ELM General Purpose Bunny Hide Body (24288) guid 8169059, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169059;

-- generated (replace if real data turns up): Zena (30140) guid 8170586, Kun-Lai Summit: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8170586;

-- generated (replace if real data turns up): Dead Mountain Yak (59420) guid 9615545, Kun-Lai Summit: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=9615545;

-- from LoA: Hozen Statue Eye (Right) (59456) guid 8169741, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169741;

-- from LoA: Hozen Statue Eye (Right) (59456) guid 8169743, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169743;

-- from LoA: Hozen Statue Eye (Right) (59456) guid 8169809, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169809;

-- from LoA: Hozen Statue Eye (Right) (59456) guid 8169811, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169811;

-- from LoA: Trail Packer (59527) guid 8169710, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169710;

-- generated (replace if real data turns up): Summit Bonestripper (59672) guid 8169375, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2.2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.2 WHERE `guid`=8169375;

-- generated (replace if real data turns up): Horde Yak (59679) guid 8169973, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8169973;

-- generated (replace if real data turns up): Horde Yak (59679) guid 8169974, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8169974;

-- generated (replace if real data turns up): Horde Yak (59679) guid 8169984, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8169984;

-- generated (replace if real data turns up): Horde Yak (59679) guid 8170040, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8170040;

-- generated (replace if real data turns up): Horde Yak (59679) guid 8170041, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8170041;

-- generated (replace if real data turns up): Horde Yak (59679) guid 8170043, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8170043;

-- generated (replace if real data turns up): Mountain Yak (59699) guid 8171099, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8171099;

-- generated (replace if real data turns up): Mountain Yak (59699) guid 8171100, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8171100;

-- generated (replace if real data turns up): Mountain Yak (59699) guid 8171102, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8171102;

-- from LoA: Terracotta Warrior (59758) guid 8169817, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169817;

-- from LoA: Terracotta Warrior (59758) guid 8169818, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169818;

-- from LoA: Terracotta Warrior (59758) guid 8169821, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169821;

-- from LoA: Terracotta Warrior (59758) guid 8169827, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169827;

-- from LoA: Terracotta Warrior (59758) guid 8169829, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169829;

-- from LoA: Terracotta Warrior (59758) guid 8169840, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169840;

-- from LoA: Terracotta Warrior (59758) guid 8169841, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169841;

-- from LoA: Terracotta Warrior (59758) guid 8169845, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169845;

-- from LoA: Terracotta Warrior (59758) guid 8169853, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169853;

-- from LoA: Terracotta Warrior (59758) guid 8169854, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169854;

-- from LoA: General Purpose Bunny (JLR) (60079) guid 8171561, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171561;

-- from LoA: Dead Ruqin Infantry (60168) guid 8170454, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8170454;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169437, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169437;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169438, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169438;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169446, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169446;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169449, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169449;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169456, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169456;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169457, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169457;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169458, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169458;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169459, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169459;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169461, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169461;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169466, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169466;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169468, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169468;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169469, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169469;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169470, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169470;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169481, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169481;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169483, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169483;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169484, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169484;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169490, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169490;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169491, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169491;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169496, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169496;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169498, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169498;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169501, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169501;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169502, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169502;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169503, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169503;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169504, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169504;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169505, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169505;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169506, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169506;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169507, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169507;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169508, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169508;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169516, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169516;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169517, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169517;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169518, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169518;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169528, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169528;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169529, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169529;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169530, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169530;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169531, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169531;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169534, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169534;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169535, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169535;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169536, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169536;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169539, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169539;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169542, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169542;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169543, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169543;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169545, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169545;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169546, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169546;

-- from LoA: Dead Firebough Nook Villager (60288) guid 8169547, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169547;

-- from LoA: Osul Invader (60455) guid 8171341, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8171341;

-- from LoA: Osul Invader (60455) guid 8171342, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171342;

-- from LoA: Osul Invader (60455) guid 8171343, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171343;

-- from LoA: Osul Invader (60455) guid 8171344, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171344;

-- from LoA: Osul Invader (60455) guid 8171345, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171345;

-- from LoA: Osul Invader (60455) guid 8171346, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171346;

-- from LoA: Osul Invader (60455) guid 8171347, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8171347;

-- from LoA: Osul Invader (60455) guid 8171352, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171352;

-- from LoA: Osul Invader (60455) guid 8171353, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8171353;

-- from LoA: Osul Invader (60455) guid 8171354, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171354;

-- from LoA: Osul Invader (60455) guid 8171355, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171355;

-- from LoA: Osul Invader (60455) guid 8171356, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171356;

-- from LoA: Osul Invader (60455) guid 8171357, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171357;

-- from LoA: Osul Invader (60455) guid 8171361, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171361;

-- from LoA: Osul Invader (60455) guid 8171363, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171363;

-- from LoA: Osul Invader (60455) guid 8171364, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171364;

-- from LoA: Osul Invader (60455) guid 8171365, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171365;

-- from LoA: Osul Invader (60455) guid 8171367, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171367;

-- from LoA: Osul Invader (60455) guid 8171368, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171368;

-- from LoA: Osul Invader (60455) guid 8171371, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171371;

-- from LoA: Osul Invader (60455) guid 8171373, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171373;

-- from LoA: Osul Invader (60455) guid 8171374, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171374;

-- from LoA: Osul Invader (60455) guid 8171375, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171375;

-- from LoA: Osul Invader (60455) guid 8171376, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171376;

-- from LoA: Osul Invader (60455) guid 8171377, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171377;

-- from LoA: Osul Invader (60455) guid 8171378, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171378;

-- from LoA: Osul Invader (60455) guid 8171379, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171379;

-- from LoA: Osul Invader (60455) guid 8171380, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171380;

-- from LoA: Osul Invader (60455) guid 8171381, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171381;

-- from LoA: Osul Invader (60455) guid 8171382, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171382;

-- from LoA: Osul Invader (60455) guid 8171384, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171384;

-- from LoA: Osul Invader (60455) guid 8171385, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171385;

-- from LoA: Osul Invader (60455) guid 8171386, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171386;

-- from LoA: Osul Invader (60455) guid 8171387, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171387;

-- from LoA: Osul Invader (60455) guid 8171388, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171388;

-- from LoA: Osul Invader (60455) guid 8171389, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171389;

-- from LoA: Osul Invader (60455) guid 8171390, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171390;

-- from LoA: Osul Invader (60455) guid 8171391, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171391;

-- from LoA: Osul Invader (60455) guid 8171392, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171392;

-- from LoA: Osul Invader (60455) guid 8171393, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171393;

-- from LoA: Osul Invader (60455) guid 8171401, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171401;

-- from LoA: Osul Invader (60455) guid 8171404, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171404;

-- from LoA: Osul Invader (60455) guid 8171405, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171405;

-- from LoA: Osul Invader (60455) guid 8171406, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171406;

-- from LoA: Osul Invader (60455) guid 8171408, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171408;

-- from LoA: Osul Invader (60455) guid 8171409, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171409;

-- from LoA: Osul Invader (60455) guid 8171411, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171411;

-- from LoA: Osul Invader (60455) guid 8171412, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171412;

-- from LoA: Osul Invader (60455) guid 8171414, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171414;

-- from LoA: Osul Invader (60455) guid 8171415, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171415;

-- from LoA: Osul Invader (60455) guid 8171416, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171416;

-- from LoA: Osul Invader (60455) guid 8171417, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171417;

-- from LoA: Osul Invader (60455) guid 8171418, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171418;

-- from LoA: Osul Invader (60455) guid 8171419, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171419;

-- from LoA: Osul Invader (60455) guid 8171420, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171420;

-- from LoA: Osul Invader (60455) guid 8171421, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171421;

-- from LoA: Osul Invader (60455) guid 8171422, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171422;

-- from LoA: Osul Invader (60455) guid 8171423, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171423;

-- from LoA: Osul Invader (60455) guid 8171424, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171424;

-- from LoA: Osul Invader (60455) guid 8171425, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171425;

-- from LoA: Osul Invader (60455) guid 8171426, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171426;

-- from LoA: Osul Invader (60455) guid 8171427, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171427;

-- from LoA: Osul Invader (60455) guid 8171428, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171428;

-- from LoA: Osul Invader (60455) guid 8171429, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171429;

-- from LoA: Osul Invader (60455) guid 8171430, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171430;

-- from LoA: Osul Invader (60455) guid 8171431, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171431;

-- from LoA: Osul Invader (60455) guid 8171432, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171432;

-- from LoA: Osul Invader (60455) guid 8171433, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171433;

-- from LoA: Osul Invader (60455) guid 8171437, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171437;

-- from LoA: Osul Invader (60455) guid 8171438, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171438;

-- from LoA: Osul Invader (60455) guid 8171439, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171439;

-- from LoA: Osul Invader (60455) guid 8171440, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171440;

-- from LoA: Osul Invader (60455) guid 8171441, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171441;

-- from LoA: Osul Invader (60455) guid 8171442, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171442;

-- from LoA: Osul Invader (60455) guid 8171443, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171443;

-- from LoA: Osul Invader (60455) guid 8171447, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171447;

-- from LoA: Osul Invader (60455) guid 8171448, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171448;

-- from LoA: Osul Invader (60455) guid 8171449, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171449;

-- from LoA: Osul Invader (60455) guid 8171450, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171450;

-- from LoA: Osul Invader (60455) guid 8171451, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171451;

-- from LoA: Osul Invader (60455) guid 8171452, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171452;

-- from LoA: Osul Invader (60455) guid 8171453, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171453;

-- from LoA: Osul Invader (60455) guid 8171454, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171454;

-- from LoA: Osul Invader (60455) guid 8171455, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171455;

-- from LoA: Osul Invader (60455) guid 8171456, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171456;

-- from LoA: Osul Invader (60455) guid 8171457, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171457;

-- from LoA: Osul Invader (60455) guid 8171459, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171459;

-- from LoA: Osul Invader (60455) guid 8171460, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171460;

-- from LoA: Osul Invader (60455) guid 8171461, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171461;

-- from LoA: Osul Invader (60455) guid 8171462, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171462;

-- from LoA: Osul Invader (60455) guid 8171463, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171463;

-- from LoA: Osul Invader (60455) guid 8171464, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171464;

-- from LoA: Osul Invader (60455) guid 8171466, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171466;

-- from LoA: Osul Invader (60455) guid 8171467, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171467;

-- from LoA: Osul Invader (60455) guid 8171468, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171468;

-- from LoA: Osul Invader (60455) guid 8171469, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8171469;

-- generated (replace if real data turns up): Wild Spike Sprite (60550) guid 9740833, Kun-Lai Summit: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9740833;

-- generated (replace if real data turns up): Kafa-Crazed Yeti (60564) guid 8169573, Kun-Lai Summit: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8169573;

-- generated (replace if real data turns up): Courrouc (60579) guid 9615927, Kun-Lai Summit: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615927;

-- generated (replace if real data turns up): Courrouc (60579) guid 9615264, Kun-Lai Summit: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615264;

-- generated (replace if real data turns up): Courrouc (60579) guid 9615263, Kun-Lai Summit: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615263;

-- generated (replace if real data turns up): The Ook of Dook (60598) guid 8171230, Kun-Lai Summit: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8171230;

-- generated (replace if real data turns up): Angry Hozen (60667) guid 9615254, Kun-Lai Summit: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615254;

-- from LoA: Ambush Event Bunny (60765) guid 8171608, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171608;

-- from LoA: Tormented Spirit (60825) guid 8171678, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171678;

-- from LoA: Tormented Spirit (60825) guid 8171679, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171679;

-- from LoA: Tormented Spirit (60825) guid 8171680, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171680;

-- from LoA: Tormented Spirit (60825) guid 8171681, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171681;

-- from LoA: Tormented Spirit (60825) guid 8171686, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171686;

-- from LoA: Tormented Spirit (60825) guid 8171717, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171717;

-- from LoA: Tormented Spirit (60825) guid 8171718, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171718;

-- from LoA: Tormented Spirit (60825) guid 8171720, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171720;

-- from LoA: Tormented Spirit (60825) guid 8171721, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8171721;

-- from LoA: Tormented Spirit (60825) guid 8171722, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8171722;

-- from LoA: Tormented Spirit (60825) guid 8171723, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171723;

-- from LoA: Tormented Spirit (60825) guid 8171728, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171728;

-- from LoA: Tormented Spirit (60825) guid 8171729, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171729;

-- from LoA: Tormented Spirit (60825) guid 8171739, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171739;

-- from LoA: Tormented Spirit (60825) guid 8171740, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171740;

-- from LoA: Tormented Spirit (60825) guid 8171741, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171741;

-- from LoA: Dead Mountain Goat (60859) guid 8169603, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169603;

-- from LoA: Dead Mountain Goat (60859) guid 8170441, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8170441;

-- from LoA: Dead Mountain Goat (60859) guid 8171219, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8171219;

-- from LoA: Dead Mountain Goat (60859) guid 8171490, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171490;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171524, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171524;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171526, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171526;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171527, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171527;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171528, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171528;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171529, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171529;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171530, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171530;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171532, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171532;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171533, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171533;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171541, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171541;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171544, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171544;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171545, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171545;

-- from LoA: Snow Boulder Bounce Bunny (61078) guid 8171546, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171546;

-- from LoA: Snow Boulder Generator (61084) guid 8171531, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171531;

-- from LoA: Snow Boulder Generator (61084) guid 8171542, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171542;

-- from LoA: Snow Boulder Generator (61084) guid 8171543, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171543;

-- from LoA: Snow Boulder Generator (61084) guid 8171549, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171549;

-- from LoA: Snow Boulder Generator (61084) guid 8171550, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171550;

-- from LoA: Snow Boulder Generator (61084) guid 8171551, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171551;

-- generated (replace if real data turns up): Kun-Lai Corpsepicker (61843) guid 8171339, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8171339;

-- generated (replace if real data turns up): Kun-Lai Corpsepicker (61843) guid 8171340, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8171340;

-- generated (replace if real data turns up): Kun-Lai Corpsepicker (61843) guid 8171366, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8171366;

-- generated (replace if real data turns up): Kun-Lai Corpsepicker (61843) guid 8171394, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8171394;

-- generated (replace if real data turns up): Kun-Lai Corpsepicker (61843) guid 8171395, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8171395;

-- generated (replace if real data turns up): Kun-Lai Corpsepicker (61843) guid 8171403, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8171403;

-- generated (replace if real data turns up): Kun-Lai Corpsepicker (61843) guid 8171410, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8171410;

-- generated (replace if real data turns up): Kun-Lai Corpsepicker (61843) guid 8171434, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8171434;

-- generated (replace if real data turns up): Raider Mushan (61875) guid 9615999, Kun-Lai Summit: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615999;

-- generated (replace if real data turns up): Raider Mushan (61875) guid 9615992, Kun-Lai Summit: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615992;

-- generated (replace if real data turns up): Raider Mushan (61875) guid 9615977, Kun-Lai Summit: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615977;

-- from LoA: Stone Guardian (63155) guid 8171603, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171603;

-- from LoA: Stone Guardian (63155) guid 8171604, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171604;

-- from LoA: Stone Guardian (63155) guid 8171605, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171605;

-- from LoA: Stone Guardian (63155) guid 8171606, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8171606;

-- from LoA: Kafa-Crazed Mountain Goat (63503) guid 8169577, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169577;

-- from LoA: Kafa-Crazed Mountain Goat (63503) guid 8169579, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169579;

-- from LoA: Kafa-Crazed Mountain Goat (63503) guid 8169585, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169585;

-- from LoA: Kafa-Crazed Mountain Goat (63503) guid 8169589, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8169589;

-- from LoA: Osul Fire-Warrior (63576) guid 8173833, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8173833;

-- from LoA: Osul Fire-Warrior (63576) guid 8173838, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8173838;

-- generated (replace if real data turns up): Stonebound Watcher (63605) guid 8169427, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8169427;

-- generated (replace if real data turns up): Stonebound Watcher (63605) guid 8169429, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8169429;

-- from LoA: Fire Bunny (63672) guid 8170698, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8170698;

-- from LoA: Fire Bunny (63672) guid 8170699, Kun-Lai Summit: wanders as in LoA (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8170699;

-- from LoA: Fire Bunny (63672) guid 8170700, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8170700;

-- from LoA: Fire Bunny (63672) guid 8170705, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8170705;

-- from LoA: Fire Bunny (63672) guid 8170706, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8170706;

-- from LoA: Fire Bunny (63672) guid 8170707, Kun-Lai Summit: wanders as in LoA (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8170707;

-- generated (replace if real data turns up): Alliance Yak (63770) guid 8169886, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8169886;

-- generated (replace if real data turns up): Alliance Yak (63770) guid 8169903, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8169903;

-- generated (replace if real data turns up): Alliance Yak (63770) guid 8169906, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8169906;

-- generated (replace if real data turns up): Zandalari Terror Rider (64412) guid 9742478, Kun-Lai Summit: wander radius 12 yd reached a drop (radius cut to 4.3 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.3 WHERE `guid`=9742478;

-- generated (replace if real data turns up): Zandalari Terror Rider (64412) guid 9742480, Kun-Lai Summit: wander radius 12 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9742480;

-- generated (replace if real data turns up): Zandalari Terror Rider (64412) guid 9742481, Kun-Lai Summit: wander radius 12 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9742481;

-- generated (replace if real data turns up): Duskwing Crow (64551) guid 8170946, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 3.6 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.6 WHERE `guid`=8170946;

-- generated (replace if real data turns up): Duskwing Crow (64551) guid 8170947, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8170947;

-- generated (replace if real data turns up): Duskwing Crow (64551) guid 8170948, Kun-Lai Summit: wander radius 10 yd reached a drop (radius cut to 3.6 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.6 WHERE `guid`=8170948;

-- generated (replace if real data turns up): Duskwing Crow (64551) guid 8170955, Kun-Lai Summit: wander radius 13 yd reached a drop (radius cut to 4.7 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8170955;

-- generated (replace if real data turns up): Jungle Toad (64630) guid 9615895, Kun-Lai Summit: wander radius 11 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615895;

-- generated (replace if real data turns up): Jungle Toad (64630) guid 9615886, Kun-Lai Summit: wander radius 11 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615886;

-- generated (replace if real data turns up): Elder Shoreshell Snapper (64726) guid 8170767, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8170767;

-- from LoA: Stew Bunny (65884) guid 8170639, Kun-Lai Summit: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8170639;

-- generated (replace if real data turns up): Farraki Nomad (66174) guid 9615647, Kun-Lai Summit: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615647;

-- generated (replace if real data turns up): Farraki Nomad (66174) guid 9615635, Kun-Lai Summit: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615635;

-- generated (replace if real data turns up): Gurubashi Stalker (66182) guid 9615652, Kun-Lai Summit: wander radius 6 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9615652;

-- generated (replace if real data turns up): Jade-Trapped Quilen (68770) guid 8171613, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8171613;

-- generated (replace if real data turns up): Jade-Trapped Quilen (68770) guid 8171623, Kun-Lai Summit: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8171623;

-- generated (replace if real data turns up): Imperial Guard (60826) guid 9615035, Kun-Lai Summit: patrols its camp (19 guards, none walking): stops by Imperial Guard, Imperial Guard, Imperial Guard, Imperial Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96150350;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96150350,1,3464.100,1539.510,815.047,5.9268,6000,0,0,100,0),
(96150350,2,3489.521,1554.617,815.130,0.5362,5000,0,0,100,0),
(96150350,3,3456.000,1557.330,815.130,0.0000,0,0,0,100,0),
(96150350,4,3453.474,1557.218,815.130,2.1113,8000,0,0,100,0),
(96150350,5,3454.670,1549.600,815.130,0.0000,0,0,0,100,0),
(96150350,6,3456.000,1536.000,815.130,0.0000,0,0,0,100,0),
(96150350,7,3456.244,1528.706,815.130,4.0837,4000,0,0,100,0),
(96150350,8,3474.672,1493.962,815.130,4.9405,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615035,96150350,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60826 ON DUPLICATE KEY UPDATE `path_id`=96150350;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615035;

-- generated (replace if real data turns up): Imperial Guard (60826) guid 9615047, Kun-Lai Summit: patrols its camp (19 guards, none walking): stops by Imperial Guard, Imperial Guard, Imperial Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96150470;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96150470,1,3463.630,1572.580,815.047,5.1441,9000,0,0,100,0),
(96150470,2,3477.896,1575.632,815.130,0.2108,7000,0,0,100,0),
(96150470,3,3453.955,1562.004,815.130,3.9715,5000,0,0,100,0),
(96150470,4,3456.000,1557.330,815.130,0.0000,0,0,0,100,0),
(96150470,5,3466.239,1551.637,815.130,4.8363,8000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615047,96150470,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60826 ON DUPLICATE KEY UPDATE `path_id`=96150470;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615047;

-- generated (replace if real data turns up): Imperial Guard (60826) guid 9615036, Kun-Lai Summit: patrols its camp (19 guards, none walking): stops by Imperial Guard, Imperial Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96150360;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96150360,1,3475.350,1491.040,815.047,2.7494,6000,0,0,100,0),
(96150360,2,3457.878,1507.597,815.130,2.3831,7000,0,0,100,0),
(96150360,3,3457.375,1478.570,815.130,3.7481,8000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615036,96150360,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60826 ON DUPLICATE KEY UPDATE `path_id`=96150360;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615036;

-- generated (replace if real data turns up): Imperial Guard (60826) guid 9615827, Kun-Lai Summit: patrols its camp (19 guards, none walking): stops by Imperial Guard, Imperial Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96158270;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96158270,1,3492.100,1556.150,815.047,2.9184,9000,0,0,100,0),
(96158270,2,3482.297,1573.643,815.130,2.0816,7000,0,0,100,0),
(96158270,3,3469.488,1549.506,815.130,3.4274,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615827,96158270,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60826 ON DUPLICATE KEY UPDATE `path_id`=96158270;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615827;

-- generated (replace if real data turns up): Shado-Pan Guard (61252) guid 9741016, Kun-Lai Summit: patrols its camp (6 guards, none walking): stops by Shado-Pan Guard, Shado-Master Chong, Wu Kao Lee, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=97410160;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97410160,1,1907.040,2051.170,453.807,5.7686,10000,0,0,100,0),
(97410160,2,1912.000,2055.470,453.820,0.0000,0,0,0,100,0),
(97410160,3,1915.657,2060.867,452.800,0.8443,8000,0,0,100,0),
(97410160,4,1912.000,2055.470,453.820,0.0000,0,0,0,100,0),
(97410160,5,1910.130,2054.670,453.280,0.0000,0,0,0,100,0),
(97410160,6,1869.180,2055.518,455.680,3.0273,8000,0,0,100,0),
(97410160,7,1871.917,2049.733,455.680,3.1825,4000,0,0,100,0),
(97410160,8,1889.870,2052.000,455.950,0.0000,0,0,0,100,0),
(97410160,9,1898.670,2051.730,455.680,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9741016,97410160,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61252 ON DUPLICATE KEY UPDATE `path_id`=97410160;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9741016;

-- generated (replace if real data turns up): Shado-Pan Guard (61252) guid 9741013, Kun-Lai Summit: patrols its camp (6 guards, none walking): stops by Wu Kao Lee, Shado-Pan Guard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=97410130;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(97410130,1,1871.340,2015.310,454.157,4.5512,8000,0,0,100,0),
(97410130,2,1867.470,2017.070,454.880,0.0000,0,0,0,100,0),
(97410130,3,1866.930,2017.600,454.350,0.0000,0,0,0,100,0),
(97410130,4,1866.930,2019.730,455.680,0.0000,0,0,0,100,0),
(97410130,5,1867.200,2026.670,455.680,0.0000,0,0,0,100,0),
(97410130,6,1867.470,2032.000,455.950,0.0000,0,0,0,100,0),
(97410130,7,1869.131,2046.617,455.680,1.6412,8000,0,0,100,0),
(97410130,8,1861.070,2017.330,454.350,0.0000,0,0,0,100,0),
(97410130,9,1858.800,2012.995,455.340,3.3242,8000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9741013,97410130,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61252 ON DUPLICATE KEY UPDATE `path_id`=97410130;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9741013;

-- generated (replace if real data turns up): Zouchin Heavy Defender (64519) guid 9615683, Kun-Lai Summit: patrols its camp (9 guards, none walking): stops by Zouchin Defender, Amani Berserker, Koa, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96156830;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96156830,1,4367.020,921.804,108.874,3.1450,6000,0,0,100,0),
(96156830,2,4381.182,932.568,107.360,0.6499,5000,0,0,100,0),
(96156830,3,4355.725,907.824,109.190,4.0329,8000,0,0,100,0),
(96156830,4,4381.173,911.154,106.790,5.6381,4000,0,0,100,0),
(96156830,5,4373.330,917.330,108.320,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615683,96156830,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=64519 ON DUPLICATE KEY UPDATE `path_id`=96156830;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615683;

-- generated (replace if real data turns up): Guardian of the Peak (63373) guid 9615196, Kun-Lai Summit: patrols its camp (4 guards, none walking): stops by Guardian of the Peak, Lucky Bluestring, Brother Lintpocket, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96151960;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96151960,1,3048.180,1234.620,654.338,6.1925,6000,0,0,100,0),
(96151960,2,3054.923,1244.799,655.120,0.9857,8000,0,0,100,0),
(96151960,3,3043.953,1256.723,655.210,1.7597,4000,0,0,100,0),
(96151960,4,3050.670,1223.200,654.510,0.0000,0,0,0,100,0),
(96151960,5,3053.259,1206.921,652.760,4.8937,7000,0,0,100,0),
(96151960,6,3050.670,1223.200,654.510,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615196,96151960,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63373 ON DUPLICATE KEY UPDATE `path_id`=96151960;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615196;

-- generated (replace if real data turns up): Guardian of the Peak (63373) guid 9615197, Kun-Lai Summit: patrols its camp (4 guards, none walking): stops by Spirit Healer, Lucky Bluestring, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96151970;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96151970,1,3031.540,1284.850,648.328,6.0449,6000,0,0,100,0),
(96151970,2,3036.000,1295.200,649.180,0.0000,0,0,0,100,0),
(96151970,3,3036.000,1296.800,649.180,0.0000,0,0,0,100,0),
(96151970,4,3035.200,1297.870,648.910,0.0000,0,0,0,100,0),
(96151970,5,3031.730,1298.930,648.380,0.0000,0,0,0,100,0),
(96151970,6,3026.989,1301.556,648.340,1.8368,4000,0,0,100,0),
(96151970,7,3029.330,1301.330,648.380,0.0000,0,0,0,100,0),
(96151970,8,3031.730,1298.930,648.380,0.0000,0,0,0,100,0),
(96151970,9,3035.200,1297.870,648.910,0.0000,0,0,0,100,0),
(96151970,10,3036.000,1296.800,649.180,0.0000,0,0,0,100,0),
(96151970,11,3042.113,1262.384,655.200,5.1523,8000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615197,96151970,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63373 ON DUPLICATE KEY UPDATE `path_id`=96151970;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615197;

-- generated (replace if real data turns up): Guardian of the Peak (63373) guid 9615175, Kun-Lai Summit: patrols its camp (7 guards, none walking): stops by Slimy Inkstain, Guardian of the Peak, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96151750;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96151750,1,3057.400,726.294,528.551,4.1551,7000,0,0,100,0),
(96151750,2,3060.530,725.870,528.460,0.0000,0,0,0,100,0),
(96151750,3,3062.930,731.730,527.930,0.0000,0,0,0,100,0),
(96151750,4,3078.117,739.440,528.270,0.5654,8000,0,0,100,0),
(96151750,5,3056.701,743.635,527.760,1.6111,4000,0,0,100,0),
(96151750,6,3061.070,727.470,528.460,0.0000,0,0,0,100,0),
(96151750,7,3060.530,725.870,528.460,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615175,96151750,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63373 ON DUPLICATE KEY UPDATE `path_id`=96151750;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615175;

-- generated (replace if real data turns up): Guardian of the Peak (63373) guid 9615169, Kun-Lai Summit: patrols its camp (7 guards, none walking): stops by Grummle Packer, Madam Lani, Wishbone, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96151690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96151690,1,3048.230,784.183,528.209,5.6223,8000,0,0,100,0),
(96151690,2,3047.470,789.330,528.990,0.0000,0,0,0,100,0),
(96151690,3,3049.070,792.000,529.260,0.0000,0,0,0,100,0),
(96151690,4,3054.220,799.533,529.700,1.1988,5000,0,0,100,0),
(96151690,5,3051.200,751.200,527.660,0.0000,0,0,0,100,0),
(96151690,6,3050.670,750.670,527.660,0.0000,0,0,0,100,0),
(96151690,7,3049.330,750.670,527.660,0.0000,0,0,0,100,0),
(96151690,8,3043.033,752.966,527.660,4.5474,4000,0,0,100,0),
(96151690,9,3049.330,750.670,527.660,0.0000,0,0,0,100,0),
(96151690,10,3050.670,750.670,527.660,0.0000,0,0,0,100,0),
(96151690,11,3051.200,751.200,527.660,0.0000,0,0,0,100,0),
(96151690,12,3068.964,777.264,527.760,5.9611,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9615169,96151690,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63373 ON DUPLICATE KEY UPDATE `path_id`=96151690;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9615169;

-- generated (replace if real data turns up): Shado-Pan Gatewatcher (63564) guid 8171327, Kun-Lai Summit: patrols its camp (5 guards, none walking): stops by Shado-Pan Gatewatcher, Shado-Pan Gatewatcher, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81713270;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81713270,1,3144.960,2630.770,576.721,3.7501,7000,0,0,100,0),
(81713270,2,3151.629,2650.262,578.340,1.2411,4000,0,0,100,0),
(81713270,3,3125.233,2627.631,575.420,3.2994,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8171327,81713270,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63564 ON DUPLICATE KEY UPDATE `path_id`=81713270;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8171327;

-- generated (replace if real data turns up): Kor'kron Scout (68368) guid 9616206, Kun-Lai Summit: patrols its camp (3 guards, none walking): stops by Kor'kron Honor Guard, Kor'kron Scout, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96162060;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96162060,1,3302.340,988.135,626.451,5.8777,6000,0,0,100,0),
(96162060,2,3280.020,987.999,625.590,3.1477,5000,0,0,100,0),
(96162060,3,3306.670,981.330,622.300,0.0000,0,0,0,100,0),
(96162060,4,3326.176,963.911,617.490,5.4897,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9616206,96162060,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=68368 ON DUPLICATE KEY UPDATE `path_id`=96162060;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9616206;
