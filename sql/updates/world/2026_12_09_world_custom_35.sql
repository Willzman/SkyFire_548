-- Creature movement fixes: townlong steppes
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- from LoA: Generic Bunny (59114) guid 8175113, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175113;

-- from LoA: Generic Bunny (59114) guid 8175141, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175141;

-- from LoA: Generic Bunny (59114) guid 8175285, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175285;

-- from LoA: Experienced Guide (60593) guid 8173801, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8173801;

-- generated (replace if real data turns up): Steppebeast (60739) guid 8174580, Townlong Steppes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8174580;

-- generated (replace if real data turns up): Steppebeast (60739) guid 8174598, Townlong Steppes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8174598;

-- generated (replace if real data turns up): Steppebeast (60739) guid 8174599, Townlong Steppes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8174599;

-- generated (replace if real data turns up): Steppebeast (60739) guid 8174601, Townlong Steppes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8174601;

-- from LoA: Palewind Villager (60925) guid 8174976, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174976;

-- from LoA: Palewind Villager (60925) guid 8174978, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174978;

-- from LoA: Palewind Villager (60925) guid 8174979, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174979;

-- from LoA: Palewind Villager (60925) guid 8174982, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174982;

-- from LoA: Palewind Villager (60925) guid 8174987, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174987;

-- from LoA: Palewind Villager (60925) guid 8174991, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174991;

-- from LoA: Palewind Villager (60925) guid 8174992, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174992;

-- from LoA: Palewind Villager (60925) guid 8174993, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174993;

-- from LoA: Palewind Villager (60925) guid 8174996, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174996;

-- from LoA: Palewind Villager (60925) guid 8174997, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8174997;

-- from LoA: Palewind Villager (60925) guid 8175008, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175008;

-- from LoA: Palewind Villager (60925) guid 8175009, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175009;

-- from LoA: Palewind Villager (60925) guid 8175022, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175022;

-- from LoA: Palewind Villager (60925) guid 8175027, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175027;

-- from LoA: Palewind Villager (60925) guid 8175029, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175029;

-- from LoA: Palewind Villager (60925) guid 8175031, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175031;

-- from LoA: Palewind Villager (60925) guid 8175032, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175032;

-- from LoA: Palewind Villager (60925) guid 8175035, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175035;

-- from LoA: Palewind Villager (60925) guid 8175036, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175036;

-- from LoA: Palewind Villager (60925) guid 8175044, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175044;

-- from LoA: Palewind Villager (60925) guid 8175055, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175055;

-- from LoA: Palewind Villager (60925) guid 8175082, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175082;

-- from LoA: Palewind Villager (60925) guid 8175083, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175083;

-- from LoA: Palewind Villager (60925) guid 8175085, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175085;

-- from LoA: Palewind Villager (60925) guid 8175091, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175091;

-- from LoA: Palewind Villager (60925) guid 8175092, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175092;

-- from LoA: Palewind Villager (60925) guid 8175097, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175097;

-- from LoA: Palewind Villager (60925) guid 8175098, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175098;

-- from LoA: Palewind Villager (60925) guid 8175102, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175102;

-- from LoA: Palewind Villager (60925) guid 8175105, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175105;

-- from LoA: Palewind Villager (60925) guid 8175106, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175106;

-- from LoA: Palewind Villager (60925) guid 8175107, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175107;

-- from LoA: Palewind Villager (60925) guid 8175108, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175108;

-- from LoA: Palewind Villager (60925) guid 8175110, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175110;

-- from LoA: Palewind Villager (60925) guid 8175111, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175111;

-- from LoA: Palewind Villager (60925) guid 8175114, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175114;

-- from LoA: Palewind Villager (60925) guid 8175118, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175118;

-- from LoA: Palewind Villager (60925) guid 8175121, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175121;

-- from LoA: Palewind Villager (60925) guid 8175122, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175122;

-- from LoA: Palewind Villager (60925) guid 8175131, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175131;

-- from LoA: Palewind Villager (60925) guid 8175132, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175132;

-- from LoA: Palewind Villager (60925) guid 8175133, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175133;

-- from LoA: Palewind Villager (60925) guid 8175134, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175134;

-- from LoA: Palewind Villager (60925) guid 8175135, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175135;

-- from LoA: Palewind Villager (60925) guid 8175136, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175136;

-- from LoA: Palewind Villager (60925) guid 8175139, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175139;

-- from LoA: Palewind Villager (60925) guid 8175142, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175142;

-- from LoA: Palewind Villager (60925) guid 8175143, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175143;

-- from LoA: Palewind Villager (60925) guid 8175146, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175146;

-- from LoA: Palewind Villager (60925) guid 8175147, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175147;

-- from LoA: Palewind Villager (60925) guid 8175148, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175148;

-- from LoA: Palewind Villager (60925) guid 8175149, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175149;

-- from LoA: Palewind Villager (60925) guid 8175152, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175152;

-- from LoA: Palewind Villager (60925) guid 8175153, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175153;

-- from LoA: Palewind Villager (60925) guid 8175154, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175154;

-- from LoA: Palewind Villager (60925) guid 8175156, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175156;

-- from LoA: Palewind Villager (60925) guid 8175157, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175157;

-- from LoA: Palewind Villager (60925) guid 8175158, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175158;

-- from LoA: Palewind Villager (60925) guid 8175159, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175159;

-- from LoA: Palewind Villager (60925) guid 8175164, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175164;

-- from LoA: Palewind Villager (60925) guid 8175165, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175165;

-- from LoA: Palewind Villager (60925) guid 8175167, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175167;

-- from LoA: Palewind Villager (60925) guid 8175168, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175168;

-- from LoA: Palewind Villager (60925) guid 8175169, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175169;

-- from LoA: Palewind Villager (60925) guid 8175170, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175170;

-- from LoA: Palewind Villager (60925) guid 8175172, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175172;

-- from LoA: Palewind Villager (60925) guid 8175173, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175173;

-- from LoA: Palewind Villager (60925) guid 8175181, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175181;

-- from LoA: Palewind Villager (60925) guid 8175184, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175184;

-- from LoA: Palewind Villager (60925) guid 8175186, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175186;

-- from LoA: Palewind Villager (60925) guid 8175191, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175191;

-- from LoA: Palewind Villager (60925) guid 8175192, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175192;

-- from LoA: Palewind Villager (60925) guid 8175198, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175198;

-- from LoA: Palewind Villager (60925) guid 8175199, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175199;

-- from LoA: Palewind Villager (60925) guid 8175201, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175201;

-- from LoA: Palewind Villager (60925) guid 8175203, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175203;

-- from LoA: Palewind Villager (60925) guid 8175205, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175205;

-- from LoA: Palewind Villager (60925) guid 8175212, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175212;

-- from LoA: Palewind Villager (60925) guid 8175213, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175213;

-- from LoA: Palewind Villager (60925) guid 8175216, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175216;

-- from LoA: Palewind Villager (60925) guid 8175245, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175245;

-- from LoA: Palewind Villager (60925) guid 8175246, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175246;

-- from LoA: Palewind Villager (60925) guid 8175249, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175249;

-- from LoA: Palewind Villager (60925) guid 8175250, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175250;

-- from LoA: Palewind Villager (60925) guid 8175252, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175252;

-- from LoA: Palewind Villager (60925) guid 8175255, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175255;

-- from LoA: Palewind Villager (60925) guid 8175256, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175256;

-- from LoA: Palewind Villager (60925) guid 8175257, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175257;

-- from LoA: Palewind Villager (60925) guid 8175261, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175261;

-- from LoA: Palewind Villager (60925) guid 8175262, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175262;

-- from LoA: Palewind Villager (60925) guid 8175266, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175266;

-- from LoA: Palewind Villager (60925) guid 8175267, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175267;

-- from LoA: Palewind Villager (60925) guid 8175268, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175268;

-- from LoA: Palewind Villager (60925) guid 8175270, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175270;

-- from LoA: Palewind Villager (60925) guid 8175271, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175271;

-- from LoA: Palewind Villager (60925) guid 8175272, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175272;

-- from LoA: Palewind Villager (60925) guid 8175273, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175273;

-- from LoA: Palewind Villager (60925) guid 8175274, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175274;

-- from LoA: Palewind Villager (60925) guid 8175276, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175276;

-- from LoA: Palewind Villager (60925) guid 8175277, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175277;

-- from LoA: Palewind Villager (60925) guid 8175278, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175278;

-- from LoA: Palewind Villager (60925) guid 8175280, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175280;

-- from LoA: Palewind Villager (60925) guid 8175281, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175281;

-- from LoA: Palewind Villager (60925) guid 8175282, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175282;

-- from LoA: Palewind Villager (60925) guid 8175283, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175283;

-- from LoA: Palewind Villager (60925) guid 8175290, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175290;

-- from LoA: Palewind Villager (60925) guid 8175291, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175291;

-- from LoA: Palewind Villager (60925) guid 8175292, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175292;

-- from LoA: Palewind Villager (60925) guid 8175293, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175293;

-- from LoA: Palewind Villager (60925) guid 8175296, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175296;

-- from LoA: Palewind Villager (60925) guid 8175297, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175297;

-- from LoA: Palewind Villager (60925) guid 8175298, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175298;

-- from LoA: Palewind Villager (60925) guid 8175299, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175299;

-- from LoA: Palewind Villager (60925) guid 8175300, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175300;

-- from LoA: Palewind Villager (60925) guid 8175302, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175302;

-- from LoA: Palewind Villager (60925) guid 8175305, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175305;

-- from LoA: Palewind Villager (60925) guid 8175306, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175306;

-- from LoA: Palewind Villager (60925) guid 8175312, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=9.0 WHERE `guid`=8175312;

-- from LoA: Palewind Chief (60929) guid 8175279, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175279;

-- generated (replace if real data turns up): Kri'thik Boneslicer (61376) guid 8173641, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8173641;

-- generated (replace if real data turns up): Kri'thik Screamer (61377) guid 8173639, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8173639;

-- generated (replace if real data turns up): Kri'thik Screamer (61377) guid 8173640, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8173640;

-- from LoA: Krik'thik Scentlayer (61466) guid 8175351, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175351;

-- from LoA: Krik'thik Scentlayer (61466) guid 8175369, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175369;

-- from LoA: Krik'thik Scentlayer (61466) guid 8175370, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175370;

-- from LoA: Krik'thik Scentlayer (61466) guid 8175395, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175395;

-- from LoA: Krik'thik Scentlayer (61466) guid 8175396, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175396;

-- from LoA: Krik'thik Scentlayer (61466) guid 8175397, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175397;

-- from LoA: Krik'thik Scentlayer (61466) guid 8177338, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8177338;

-- from LoA: Krik'thik Limbpincer (61754) guid 8175497, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=8.0 WHERE `guid`=8175497;

-- from LoA: Krik'thik Limbpincer (61754) guid 8175504, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=8.0 WHERE `guid`=8175504;

-- from LoA: Krik'thik Limbpincer (61754) guid 8175517, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=8.0 WHERE `guid`=8175517;

-- from LoA: Krik'thik Limbpincer (61754) guid 8175533, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=8.0 WHERE `guid`=8175533;

-- from LoA: Dusklight Initiate (62204) guid 8175576, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175576;

-- from LoA: Dusklight Initiate (62204) guid 8175590, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175590;

-- from LoA: Dusklight Initiate (62204) guid 8175595, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175595;

-- from LoA: Dusklight Initiate (62204) guid 8175600, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175600;

-- from LoA: Dusklight Initiate (62204) guid 8175604, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175604;

-- from LoA: Dusklight Initiate (62204) guid 8175605, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175605;

-- from LoA: Dusklight Initiate (62204) guid 8175606, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175606;

-- from LoA: Dusklight Initiate (62204) guid 8175613, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175613;

-- from LoA: Dusklight Initiate (62204) guid 8175614, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175614;

-- from LoA: Dusklight Initiate (62204) guid 8175615, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175615;

-- from LoA: Dusklight Initiate (62204) guid 8175616, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175616;

-- from LoA: Dusklight Initiate (62204) guid 8175617, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175617;

-- from LoA: Dusklight Initiate (62204) guid 8175618, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175618;

-- from LoA: Dusklight Initiate (62204) guid 8175631, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175631;

-- from LoA: Dusklight Initiate (62204) guid 8175632, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175632;

-- from LoA: Dusklight Initiate (62204) guid 8175633, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175633;

-- from LoA: Dusklight Initiate (62204) guid 8175639, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175639;

-- from LoA: Dusklight Initiate (62204) guid 8175640, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175640;

-- from LoA: Dusklight Initiate (62204) guid 8175641, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175641;

-- from LoA: Dusklight Initiate (62204) guid 8175645, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175645;

-- generated (replace if real data turns up): Shado-Pan Hawk (62253) guid 8173336, Townlong Steppes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8173336;

-- generated (replace if real data turns up): Shado-Pan Hawk (62253) guid 8173339, Townlong Steppes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8173339;

-- from LoA: Shado-Pan Hawk (62253) guid 8173343, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8173343;

-- generated (replace if real data turns up): Shado-Pan Hawk (62253) guid 8173537, Townlong Steppes: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=8173537;

-- from LoA: Injured Gao-Ran Defender (62439) guid 8175411, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175411;

-- from LoA: Injured Gao-Ran Defender (62439) guid 8175422, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175422;

-- from LoA: Injured Gao-Ran Defender (62439) guid 8175423, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175423;

-- from LoA: Injured Gao-Ran Defender (62439) guid 8175436, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175436;

-- from LoA: Injured Gao-Ran Defender (62439) guid 8175438, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175438;

-- from LoA: Injured Gao-Ran Defender (62439) guid 8175446, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8175446;

-- from LoA: Osul Fire-Warrior (63576) guid 8173837, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8173837;

-- generated (replace if real data turns up): Spiteful Spirit (63840) guid 9624050, Townlong Steppes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9624050;

-- generated (replace if real data turns up): Spiteful Spirit (63840) guid 9624047, Townlong Steppes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9624047;

-- generated (replace if real data turns up): Spiteful Spirit (63840) guid 9624045, Townlong Steppes: wander radius 7 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9624045;

-- generated (replace if real data turns up): Shan'ze Cloudrider (63895) guid 9624403, Townlong Steppes: wander radius 9 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9624403;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172433, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172433;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172434, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172434;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172439, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172439;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172464, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172464;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172468, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172468;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172474, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172474;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172475, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172475;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172476, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172476;

-- from LoA: Townlong Steppes - Sra'vess - Amber Channel Target (64297) guid 8172480, Townlong Steppes: wanders as in LoA
UPDATE `creature` SET `MovementType`=1,`spawndist`=7.8 WHERE `guid`=8172480;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175002, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175002;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175013, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175013;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175014, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175014;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175048, Townlong Steppes: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175048;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175059, Townlong Steppes: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175059;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175060, Townlong Steppes: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175060;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175100, Townlong Steppes: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175100;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175125, Townlong Steppes: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175125;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175130, Townlong Steppes: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175130;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175196, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175196;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175197, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175197;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175204, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175204;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175206, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175206;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175208, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175208;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175237, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175237;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175238, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175238;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175265, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175265;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175269, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175269;

-- generated (replace if real data turns up): Carrion Vulture (66368) guid 8175289, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175289;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8172684, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8172684;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8172806, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8172806;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8172828, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8172828;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8172833, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8172833;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8172834, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8172834;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8172835, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8172835;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8173018, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8173018;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8173123, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8173123;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8173200, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8173200;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8173516, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8173516;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8173518, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=8173518;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8173522, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8173522;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8174881, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8174881;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8174960, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8174960;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175560, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175560;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175583, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8175583;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175661, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175661;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175662, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175662;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175665, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8175665;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175697, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8175697;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175707, Townlong Steppes: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175707;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175724, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=8175724;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175765, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175765;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175783, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175783;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 8175784, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8175784;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743145, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=9743145;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743147, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9743147;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743155, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=9743155;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743156, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=9743156;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743159, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2.8 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.8 WHERE `guid`=9743159;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743179, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=9743179;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743194, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9743194;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743197, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=9743197;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743212, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9743212;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743213, Townlong Steppes: wander radius 8 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9743213;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743227, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=9743227;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743244, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=9743244;

-- generated (replace if real data turns up): Spotted Caterpillar (66418) guid 9743245, Townlong Steppes: wander radius 8 yd reached a drop
UPDATE `creature` SET `MovementType`=1,`spawndist`=4.7 WHERE `guid`=9743245;

-- generated (replace if real data turns up): Longying Defender (60689) guid 8174690, Townlong Steppes: patrols its camp (41 guards, none walking): stops by Longying Defender, Longying Defender, Longying Defender, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81746900;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81746900,1,2424.580,3007.360,417.455,6.1992,10000,0,0,100,0),
(81746900,2,2409.070,3006.400,417.600,0.0000,0,0,0,100,0),
(81746900,3,2408.530,3008.000,417.600,0.0000,0,0,0,100,0),
(81746900,4,2410.433,3016.085,417.600,2.5889,7000,0,0,100,0),
(81746900,5,2408.530,3008.000,417.600,0.0000,0,0,0,100,0),
(81746900,6,2411.303,2996.391,418.230,3.8321,8000,0,0,100,0),
(81746900,7,2437.070,3004.000,415.730,0.0000,0,0,0,100,0),
(81746900,8,2438.130,3004.270,414.670,0.0000,0,0,0,100,0),
(81746900,9,2453.746,3005.564,409.200,6.2217,5000,0,0,100,0),
(81746900,10,2430.670,3013.330,417.600,0.0000,0,0,0,100,0),
(81746900,11,2428.000,3013.600,417.600,0.0000,0,0,0,100,0),
(81746900,12,2425.070,3009.330,418.400,0.0000,0,0,0,100,0),
(81746900,13,2424.530,3008.000,417.600,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8174690,81746900,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60689 ON DUPLICATE KEY UPDATE `path_id`=81746900;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8174690;

-- generated (replace if real data turns up): Longying Defender (60689) guid 8174636, Townlong Steppes: patrols its camp (41 guards, none walking): stops by Longying Defender, Longying Defender, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81746360;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81746360,1,2576.450,2990.600,390.484,1.6116,8000,0,0,100,0),
(81746360,2,2547.459,3023.053,389.650,2.2999,4000,0,0,100,0),
(81746360,3,2559.015,2977.143,393.300,3.7989,5000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8174636,81746360,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60689 ON DUPLICATE KEY UPDATE `path_id`=81746360;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8174636;

-- generated (replace if real data turns up): Longying Defender (60689) guid 8174728, Townlong Steppes: patrols its camp (41 guards, none walking): stops by Longying Defender, Injured Longying Defender, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81747280;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81747280,1,2348.670,3004.770,421.410,0.0471,8000,0,0,100,0),
(81747280,2,2351.601,3025.539,419.470,1.4306,6000,0,0,100,0),
(81747280,3,2350.670,3022.670,419.470,0.0000,0,0,0,100,0),
(81747280,4,2342.522,3015.497,420.330,2.0912,4000,0,0,100,0),
(81747280,5,2346.670,3008.000,421.330,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8174728,81747280,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60689 ON DUPLICATE KEY UPDATE `path_id`=81747280;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8174728;

-- generated (replace if real data turns up): Longying Defender (60689) guid 8174678, Townlong Steppes: patrols its camp (41 guards, none walking): stops by Longying Defender, Longying Defender, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81746780;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81746780,1,2495.490,3008.710,397.843,1.4119,9000,0,0,100,0),
(81746780,2,2492.270,3013.070,392.530,0.0000,0,0,0,100,0),
(81746780,3,2476.896,3017.427,397.140,2.7032,7000,0,0,100,0),
(81746780,4,2496.000,3012.530,392.270,0.0000,0,0,0,100,0),
(81746780,5,2508.800,3004.270,392.800,0.0000,0,0,0,100,0),
(81746780,6,2517.330,2995.730,396.270,0.0000,0,0,0,100,0),
(81746780,7,2518.307,2992.049,396.270,5.6525,5000,0,0,100,0),
(81746780,8,2508.800,3004.270,392.800,0.0000,0,0,0,100,0),
(81746780,9,2496.000,3012.530,392.270,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8174678,81746780,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60689 ON DUPLICATE KEY UPDATE `path_id`=81746780;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8174678;

-- generated (replace if real data turns up): Longying Defender (60689) guid 8174670, Townlong Steppes: patrols its camp (41 guards, none walking): stops by Longying Defender, Longying Defender, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81746700;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81746700,1,2518.450,2956.450,405.079,3.3650,10000,0,0,100,0),
(81746700,2,2530.944,2959.466,401.670,0.2369,4000,0,0,100,0),
(81746700,3,2517.330,2965.330,401.070,0.0000,0,0,0,100,0),
(81746700,4,2511.070,2971.506,403.570,2.0265,5000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8174670,81746700,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=60689 ON DUPLICATE KEY UPDATE `path_id`=81746700;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8174670;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8172950, Townlong Steppes: patrols its camp (50 guards, none walking): stops by Niuzao Sentinel, Niuzao Sentinel, Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81729500;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81729500,1,2230.470,4771.880,146.670,5.5458,10000,0,0,100,0),
(81729500,2,2235.730,4771.730,146.720,0.0000,0,0,0,100,0),
(81729500,3,2237.070,4771.730,146.450,0.0000,0,0,0,100,0),
(81729500,4,2248.581,4772.300,146.810,0.0232,8000,0,0,100,0),
(81729500,5,2220.358,4762.114,147.200,3.9096,4000,0,0,100,0),
(81729500,6,2252.136,4761.877,146.750,5.8507,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8172950,81729500,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81729500;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8172950;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8172988, Townlong Steppes: patrols its camp (50 guards, none walking): stops by Niuzao Sentinel, Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81729880;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81729880,1,2196.750,4644.790,155.169,4.7884,9000,0,0,100,0),
(81729880,2,2186.461,4612.488,154.990,4.4040,5000,0,0,100,0),
(81729880,3,2231.004,4617.183,155.530,5.6048,8000,0,0,100,0),
(81729880,4,2218.670,4629.330,155.250,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8172988,81729880,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81729880;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8172988;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8172954, Townlong Steppes: patrols its camp (50 guards, none walking): stops by Niuzao Sentinel, Niuzao Sentinel, Wounded Niuzao Sentinel, Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81729540;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81729540,1,2227.790,4692.400,147.160,4.9250,9000,0,0,100,0),
(81729540,2,2257.456,4728.522,147.100,0.8832,7000,0,0,100,0),
(81729540,3,2218.038,4730.832,146.970,1.8193,4000,0,0,100,0),
(81729540,4,2219.470,4693.330,146.720,0.0000,0,0,0,100,0),
(81729540,5,2219.470,4692.000,146.720,0.0000,0,0,0,100,0),
(81729540,6,2213.162,4678.469,147.040,3.9026,5000,0,0,100,0),
(81729540,7,2249.499,4687.669,147.450,6.0686,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8172954,81729540,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81729540;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8172954;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8172989, Townlong Steppes: patrols its camp (50 guards, none walking): stops by Niuzao Sentinel, Wounded Niuzao Sentinel, Wounded Niuzao Sentinel, Wounded Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81729890;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81729890,1,2228.090,4604.220,155.166,3.3076,6000,0,0,100,0),
(81729890,2,2251.531,4626.198,155.420,0.7532,8000,0,0,100,0),
(81729890,3,2234.130,4625.870,155.790,0.0000,0,0,0,100,0),
(81729890,4,2233.070,4625.870,155.790,0.0000,0,0,0,100,0),
(81729890,5,2198.654,4630.608,155.280,2.4108,4000,0,0,100,0),
(81729890,6,2197.330,4608.000,155.790,0.0000,0,0,0,100,0),
(81729890,7,2192.937,4593.812,155.800,3.4295,8000,0,0,100,0),
(81729890,8,2213.330,4599.730,155.250,0.0000,0,0,0,100,0),
(81729890,9,2215.200,4600.000,155.250,0.0000,0,0,0,100,0),
(81729890,10,2242.928,4599.039,155.250,5.9472,5000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8172989,81729890,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81729890;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8172989;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8172982, Townlong Steppes: patrols its camp (50 guards, none walking): stops by Niuzao Sentinel, Niuzao Sentinel, Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81729820;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81729820,1,2200.560,4736.060,146.891,5.2925,10000,0,0,100,0),
(81729820,2,2209.418,4748.478,146.770,0.9512,8000,0,0,100,0),
(81729820,3,2179.997,4742.654,146.950,2.8313,5000,0,0,100,0),
(81729820,4,2214.328,4734.152,146.880,6.1455,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8172982,81729820,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81729820;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8172982;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8172907, Townlong Steppes: patrols its camp (50 guards, none walking): stops by Niuzao Sentinel, Wounded Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81729070;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81729070,1,2323.980,4715.360,146.919,1.5708,10000,0,0,100,0),
(81729070,2,2294.806,4721.502,147.320,2.9341,4000,0,0,100,0),
(81729070,3,2310.730,4712.453,147.290,3.3576,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8172907,81729070,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81729070;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8172907;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8172980, Townlong Steppes: patrols its camp (50 guards, none walking): stops by Niuzao Sentinel, Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81729800;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81729800,1,2206.400,4740.550,146.519,5.2925,6000,0,0,100,0),
(81729800,2,2214.834,4750.620,146.900,0.8736,8000,0,0,100,0),
(81729800,3,2180.124,4743.262,146.950,3.0387,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8172980,81729800,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81729800;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8172980;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8172993, Townlong Steppes: patrols its camp (50 guards, none walking): stops by Wounded Niuzao Sentinel, Wounded Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81729930;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81729930,1,2185.550,4609.630,154.999,3.5029,10000,0,0,100,0),
(81729930,2,2195.137,4629.898,155.010,1.1290,7000,0,0,100,0),
(81729930,3,2189.277,4595.856,155.640,4.9766,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8172993,81729930,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81729930;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8172993;

-- generated (replace if real data turns up): Niuzao Sentinel (61311) guid 8173069, Townlong Steppes: patrols its camp (4 guards, none walking): stops by Niuzao Sentinel, Niuzao Sentinel, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81730690;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81730690,1,2020.860,4858.640,156.296,3.5482,6000,0,0,100,0),
(81730690,2,2035.411,4859.918,155.690,0.0876,8000,0,0,100,0),
(81730690,3,2021.321,4830.190,158.390,4.7286,5000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173069,81730690,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=61311 ON DUPLICATE KEY UPDATE `path_id`=81730690;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173069;

-- generated (replace if real data turns up): Farwatch Hawkmaster (62126) guid 8173345, Townlong Steppes: patrols its camp (25 guards, none walking): stops by Farwatch Marksman, Farwatch Hawkmaster, Farwatch Marksman, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81733450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81733450,1,1358.020,4212.080,161.849,3.8620,7000,0,0,100,0),
(81733450,2,1334.670,4225.870,165.640,0.0000,0,0,0,100,0),
(81733450,3,1329.870,4226.400,165.910,0.0000,0,0,0,100,0),
(81733450,4,1328.473,4224.266,165.590,2.7504,6000,0,0,100,0),
(81733450,5,1327.200,4217.330,162.710,0.0000,0,0,0,100,0),
(81733450,6,1327.730,4214.130,161.110,0.0000,0,0,0,100,0),
(81733450,7,1344.711,4184.433,163.990,4.2637,8000,0,0,100,0),
(81733450,8,1350.400,4186.670,164.040,0.0000,0,0,0,100,0),
(81733450,9,1358.364,4189.890,163.330,4.7279,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173345,81733450,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=62126 ON DUPLICATE KEY UPDATE `path_id`=81733450;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173345;

-- generated (replace if real data turns up): Farwatch Hawkmaster (62126) guid 8173307, Townlong Steppes: patrols its camp (25 guards, none walking): stops by Farwatch Hawkmaster, Farwatch Hawkmaster, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81733070;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81733070,1,1267.530,4155.270,170.325,5.3480,8000,0,0,100,0),
(81733070,2,1257.070,4147.470,170.440,0.0000,0,0,0,100,0),
(81733070,3,1251.342,4144.420,170.390,3.7321,6000,0,0,100,0),
(81733070,4,1289.281,4140.644,171.120,5.6912,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173307,81733070,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=62126 ON DUPLICATE KEY UPDATE `path_id`=81733070;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173307;

-- generated (replace if real data turns up): Farwatch Hawkmaster (62126) guid 8173346, Townlong Steppes: patrols its camp (25 guards, none walking): stops by Farwatch Marksman, Farwatch Hawkmaster, Farwatch Hawkmaster, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81733460;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81733460,1,1330.460,4082.020,166.703,3.9985,10000,0,0,100,0),
(81733460,2,1333.270,4094.691,168.910,1.3525,7000,0,0,100,0),
(81733460,3,1330.231,4098.870,167.690,1.5844,4000,0,0,100,0),
(81733460,4,1334.400,4094.670,169.380,0.0000,0,0,0,100,0),
(81733460,5,1336.000,4091.730,168.580,0.0000,0,0,0,100,0),
(81733460,6,1343.663,4078.652,166.200,6.0334,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173346,81733460,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=62126 ON DUPLICATE KEY UPDATE `path_id`=81733460;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173346;

-- generated (replace if real data turns up): Farwatch Hawkmaster (62126) guid 8173322, Townlong Steppes: patrols its camp (25 guards, none walking): stops by Farwatch Marksman, Farwatch Hawkmaster, Farwatch Marksman, Farwatch Hawkmaster, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81733220;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81733220,1,1350.730,4167.580,164.979,3.5880,10000,0,0,100,0),
(81733220,2,1357.301,4184.102,163.430,1.1923,7000,0,0,100,0),
(81733220,3,1344.788,4179.065,165.080,2.0482,6000,0,0,100,0),
(81733220,4,1316.613,4140.582,167.340,3.8110,7000,0,0,100,0),
(81733220,5,1360.622,4144.409,162.550,5.1159,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173322,81733220,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=62126 ON DUPLICATE KEY UPDATE `path_id`=81733220;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173322;

-- generated (replace if real data turns up): Farwatch Hawkmaster (62126) guid 8173524, Townlong Steppes: patrols its camp (3 guards, none walking): stops by Farwatch Hawkmaster, Farwatch Marksman, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81735240;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81735240,1,1625.910,3956.860,223.919,6.0071,8000,0,0,100,0),
(81735240,2,1621.821,3993.678,223.180,1.6814,5000,0,0,100,0),
(81735240,3,1642.670,3968.000,227.290,0.0000,0,0,0,100,0),
(81735240,4,1657.036,3944.702,227.130,5.9108,6000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173524,81735240,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=62126 ON DUPLICATE KEY UPDATE `path_id`=81735240;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173524;

-- generated (replace if real data turns up): Farwatch Hawkmaster (62126) guid 8173514, Townlong Steppes: patrols its camp (3 guards, none walking): stops by Farwatch Hawkmaster, Farwatch Marksman, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81735140;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81735140,1,1635.940,4011.670,215.649,4.1534,6000,0,0,100,0),
(81735140,2,1623.571,3998.821,222.450,3.9460,8000,0,0,100,0),
(81735140,3,1664.000,4010.670,217.690,0.0000,0,0,0,100,0),
(81735140,4,1670.131,4010.668,217.800,6.2539,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173514,81735140,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=62126 ON DUPLICATE KEY UPDATE `path_id`=81735140;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173514;

-- generated (replace if real data turns up): Farwatch Hawkmaster (62126) guid 8173545, Townlong Steppes: patrols its camp (3 guards, none walking): stops by Farwatch Hawkmaster, Farwatch Marksman, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81735450;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81735450,1,1533.570,4003.040,222.787,1.9086,8000,0,0,100,0),
(81735450,2,1514.576,3984.666,229.180,3.9104,5000,0,0,100,0),
(81735450,3,1545.600,3987.470,224.310,0.0000,0,0,0,100,0),
(81735450,4,1548.270,3993.330,226.180,0.0000,0,0,0,100,0),
(81735450,5,1549.902,3999.965,226.610,6.0971,5000,0,0,100,0),
(81735450,6,1548.270,3993.330,226.180,0.0000,0,0,0,100,0),
(81735450,7,1545.600,3987.470,224.310,0.0000,0,0,0,100,0),
(81735450,8,1544.270,3987.470,224.580,0.0000,0,0,0,100,0),
(81735450,9,1534.400,3998.930,223.510,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173545,81735450,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=62126 ON DUPLICATE KEY UPDATE `path_id`=81735450;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173545;

-- generated (replace if real data turns up): Blackguard Disciple (62308) guid 8173472, Townlong Steppes: patrols its camp (3 guards, none walking): stops by Ban Bearheart, Rushi the Fox, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=81734720;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(81734720,1,1860.680,4238.130,148.848,0.6630,8000,0,0,100,0),
(81734720,2,1861.070,4243.730,148.890,0.0000,0,0,0,100,0),
(81734720,3,1865.070,4252.000,149.420,0.0000,0,0,0,100,0),
(81734720,4,1866.130,4255.470,148.360,0.0000,0,0,0,100,0),
(81734720,5,1860.689,4260.850,149.270,1.5704,4000,0,0,100,0),
(81734720,6,1855.832,4269.226,148.950,1.7255,8000,0,0,100,0),
(81734720,7,1861.070,4261.600,149.420,0.0000,0,0,0,100,0),
(81734720,8,1861.870,4260.530,150.490,0.0000,0,0,0,100,0),
(81734720,9,1866.130,4255.470,148.360,0.0000,0,0,0,100,0),
(81734720,10,1865.070,4252.000,149.420,0.0000,0,0,0,100,0),
(81734720,11,1861.070,4243.730,148.890,0.0000,0,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 8173472,81734720,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=62308 ON DUPLICATE KEY UPDATE `path_id`=81734720;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=8173472;

-- generated (replace if real data turns up): Shado-Pan Blackguard (63845) guid 9624410, Townlong Steppes: patrols its camp (20 guards, none walking): stops by Tenwu of the Red Smoke, Shan'ze Invader, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96244100;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96244100,1,1996.850,4505.130,133.231,4.1452,8000,0,0,100,0),
(96244100,2,2012.303,4518.654,133.480,0.7189,8000,0,0,100,0),
(96244100,3,1992.224,4491.648,133.480,4.3818,8000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9624410,96244100,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63845 ON DUPLICATE KEY UPDATE `path_id`=96244100;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9624410;

-- generated (replace if real data turns up): Shado-Pan Blackguard (63845) guid 9624321, Townlong Steppes: patrols its camp (20 guards, none walking): stops by Shado-Pan Blackguard, Shan'ze Invader, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96243210;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96243210,1,1941.660,4391.860,133.232,4.4759,8000,0,0,100,0),
(96243210,2,1946.017,4419.746,133.480,1.4158,5000,0,0,100,0),
(96243210,3,1941.330,4373.330,133.480,0.0000,0,0,0,100,0),
(96243210,4,1931.452,4368.980,133.480,4.2928,4000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9624321,96243210,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63845 ON DUPLICATE KEY UPDATE `path_id`=96243210;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9624321;

-- generated (replace if real data turns up): Shado-Pan Blackguard (63845) guid 9624430, Townlong Steppes: patrols its camp (20 guards, none walking): stops by Shan'ze Invader, Shado-Pan Blackguard, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96244300;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96244300,1,1954.510,4451.120,133.232,0.7649,10000,0,0,100,0),
(96244300,2,1964.454,4464.192,133.480,0.9205,7000,0,0,100,0),
(96244300,3,1943.017,4427.586,133.480,4.2581,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9624430,96244300,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63845 ON DUPLICATE KEY UPDATE `path_id`=96244300;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9624430;

-- generated (replace if real data turns up): Shado-Pan Blackguard (63845) guid 9624411, Townlong Steppes: patrols its camp (20 guards, none walking): stops by Shan'ze Invader, Shan'ze Invader, then back to its post
DELETE FROM `waypoint_data` WHERE `id`=96244110;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(96244110,1,1983.220,4472.400,133.231,0.9259,7000,0,0,100,0),
(96244110,2,1989.931,4486.115,133.480,1.1157,7000,0,0,100,0),
(96244110,3,1984.000,4480.000,133.480,0.0000,0,0,0,100,0),
(96244110,4,1969.107,4467.554,133.480,3.4723,7000,0,0,100,0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) SELECT 9624411,96244110,IFNULL(t.`mount`,0),IFNULL(t.`bytes1`,0),IFNULL(t.`bytes2`,0),IFNULL(t.`emote`,0),t.`auras` FROM (SELECT 1) d LEFT JOIN `creature_template_addon` t ON t.`entry`=63845 ON DUPLICATE KEY UPDATE `path_id`=96244110;
UPDATE `creature` SET `MovementType`=2,`spawndist`=0 WHERE `guid`=9624411;
