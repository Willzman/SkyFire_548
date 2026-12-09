-- Creature movement fixes: pandaria instances
-- From reports/path-audit.csv (tools/pathaudit). "from <source>" rows come from TrinityCore TDB 4.4.2 / 12.1
-- or LoA world data at the same spot and passed the navmesh checks; "generated" rows were built by
-- tools/pathaudit/pathfix.py on our navmesh and can be replaced when real data turns up.
-- Path ids are spawn guid * 10 (+1..9 when taken). Safe to run twice.

-- generated (replace if real data turns up): Kargesh Highguard (61389) guid 9502251, Mogu'shan Palace: pauses 7 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95022510;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95022510,1,-4636.920,-2614.300,21.900,3.1416,6000,0,0,100,0),
(95022510,2,-4602.950,-2614.300,21.900,0.0000,7000,0,0,100,0);

-- generated (replace if real data turns up): Harthak Flameseeker (61392) guid 9502023, Mogu'shan Palace: pauses 6 s / 5 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95020230;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95020230,1,-4431.100,-2629.200,22.326,1.5708,5000,0,0,100,0),
(95020230,2,-4431.100,-2656.220,22.326,0.0000,0,0,0,100,0),
(95020230,3,-4404.200,-2656.220,22.326,0.0000,6000,0,0,100,0),
(95020230,4,-4431.100,-2656.220,22.326,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gurthan Iron Maw (61945) guid 9502103, Mogu'shan Palace: pauses 5 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95021030;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95021030,1,-3966.060,-2657.870,22.340,4.7056,8000,0,0,100,0),
(95021030,2,-3965.920,-2637.365,22.365,1.5640,5000,0,0,100,0),
(95021030,3,-3965.780,-2616.860,22.340,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Kargesh Ribcrusher (61947) guid 9502102, Mogu'shan Palace: pauses 8 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95021020;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95021020,1,-3971.090,-2657.870,22.340,4.6937,8000,0,0,100,0),
(95021020,2,-3970.715,-2637.795,22.365,1.5521,8000,0,0,100,0),
(95021020,3,-3970.340,-2617.720,22.340,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gurthan Swiftblade (65402) guid 9502024, Mogu'shan Palace: pauses 8 s / 3 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95020240;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95020240,1,-4427.350,-2629.200,22.326,1.5574,3000,0,0,100,0),
(95020240,2,-4427.590,-2647.130,22.326,0.0000,0,0,0,100,0),
(95020240,3,-4404.200,-2646.370,22.326,0.0325,8000,0,0,100,0),
(95020240,4,-4427.300,-2647.210,22.326,0.0000,0,0,0,100,0);

-- generated (replace if real data turns up): Gurthan Swiftblade (65402) guid 9502255, Mogu'shan Palace: pauses 4 s / 8 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95022550;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95022550,1,-4636.920,-2622.320,21.900,3.1416,8000,0,0,100,0),
(95022550,2,-4601.430,-2622.320,21.900,0.0000,4000,0,0,100,0);

-- generated (replace if real data turns up): Gurthan Swiftblade (65402) guid 9502256, Mogu'shan Palace: pauses 7 s / 4 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=95022560;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(95022560,1,-4636.920,-2606.320,21.900,3.1416,4000,0,0,100,0),
(95022560,2,-4601.270,-2606.320,21.900,0.0000,7000,0,0,100,0);

-- generated (replace if real data turns up): Ashtongue Primalist (68096) guid 9911457, Black Temple: pauses 8 s / 6 s at the turning points
DELETE FROM `waypoint_data` WHERE `id`=99114570;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_flag`,`action`,`action_chance`,`wpguid`) VALUES
(99114570,1,787.490,793.470,65.320,1.6196,6000,0,0,100,0),
(99114570,2,789.240,757.640,69.640,4.7612,8000,0,0,100,0);

-- generated (replace if real data turns up): Black Rat (2110) guid 9587058, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587058;

-- generated (replace if real data turns up): Black Rat (2110) guid 9587119, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587119;

-- generated (replace if real data turns up): Black Rat (2110) guid 9587020, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587020;

-- generated (replace if real data turns up): Black Rat (2110) guid 9587189, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587189;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583039, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583039;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583102, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583102;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583149, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583149;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583160, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583160;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583222, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583222;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583234, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583234;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583235, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583235;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583031, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583031;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583016, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583016;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583297, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583297;

-- generated (replace if real data turns up): Grove Viper (59312) guid 9583299, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583299;

-- generated (replace if real data turns up): Bucktooth Flapper (59357) guid 9583201, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583201;

-- generated (replace if real data turns up): Bucktooth Flapper (59357) guid 9583202, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583202;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587036, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587036;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587040, Crypt of Forgotten Kings: critter wanders (radius cut to 3.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9587040;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587044, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587044;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587050, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587050;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587053, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587053;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587055, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587055;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587056, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587056;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587059, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587059;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587060, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587060;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587065, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587065;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587066, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587066;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587068, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587068;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587070, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587070;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587074, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587074;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587076, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587076;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587083, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587083;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587093, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587093;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587102, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587102;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587108, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587108;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587109, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587109;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587115, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587115;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587116, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587116;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587117, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587117;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587118, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587118;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587121, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587121;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587122, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587122;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587123, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587123;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587125, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587125;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587126, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587126;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587130, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587130;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587131, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587131;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587132, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587132;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587137, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587137;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587139, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587139;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587140, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587140;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587141, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587141;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587147, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587147;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587149, Crypt of Forgotten Kings: critter wanders (radius cut to 3.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9587149;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587152, Crypt of Forgotten Kings: critter wanders (radius cut to 3.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9587152;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587161, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587161;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587163, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587163;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587169, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587169;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587031, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587031;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587030, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587030;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587026, Crypt of Forgotten Kings: critter wanders (radius cut to 3.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9587026;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587025, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587025;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587022, Crypt of Forgotten Kings: critter wanders (radius cut to 3.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9587022;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587018, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587018;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587014, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587014;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587012, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587012;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587011, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587011;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587010, Crypt of Forgotten Kings: critter wanders (radius cut to 3.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9587010;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587008, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587008;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587183, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587183;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587186, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587186;

-- generated (replace if real data turns up): Crypt Scarab (62230) guid 9587188, Crypt of Forgotten Kings: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9587188;

-- generated (replace if real data turns up): Jumping Spider (64761) guid 9583159, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583159;

-- generated (replace if real data turns up): Jumping Spider (64761) guid 9583017, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583017;

-- generated (replace if real data turns up): Jumping Spider (64761) guid 9583263, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583263;

-- generated (replace if real data turns up): Jumping Spider (64761) guid 9583291, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583291;

-- generated (replace if real data turns up): Leopard Tree Frog (64774) guid 9583200, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583200;

-- generated (replace if real data turns up): Leopard Tree Frog (64774) guid 9583289, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583289;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583048, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583048;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583088, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583088;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583089, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583089;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583095, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583095;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583101, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583101;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583107, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583107;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583147, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583147;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583167, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583167;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583189, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583189;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583196, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583196;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583198, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583198;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583203, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583203;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583226, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583226;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583241, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583241;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583244, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583244;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583264, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583264;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583272, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583272;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583285, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583285;

-- generated (replace if real data turns up): Masked Tanuki (64775) guid 9583295, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583295;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583091, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583091;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583092, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583092;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583105, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583105;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583146, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583146;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583184, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583184;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583185, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583185;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583205, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583205;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583228, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583228;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583245, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583245;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583246, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583246;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583260, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583260;

-- generated (replace if real data turns up): Masked Tanuki Pup (64776) guid 9583276, The Jade Forest: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9583276;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591147, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591147;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591148, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591148;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591149, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591149;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591159, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591159;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591160, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591160;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591161, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591161;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591166, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591166;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591168, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591168;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591169, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591169;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591173, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591173;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591174, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591174;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591216, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591216;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591217, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591217;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591218, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591218;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591221, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591221;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591237, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591237;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591238, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591238;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591240, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591240;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591243, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591243;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591244, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591244;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591245, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591245;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591251, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591251;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591252, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591252;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591253, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591253;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591255, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591255;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591256, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591256;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591257, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591257;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591258, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591258;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591259, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591259;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591260, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591260;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591281, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591281;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591282, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591282;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591284, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591284;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591286, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591286;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591287, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591287;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591288, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591288;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591303, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591303;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591304, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591304;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591306, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591306;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591308, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591308;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591309, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591309;

-- generated (replace if real data turns up): Plains Monitor (64792) guid 9591310, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591310;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591064, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591064;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591117, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591117;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591171, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591171;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591184, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591184;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591192, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591192;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591195, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591195;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591201, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591201;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591202, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591202;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591204, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591204;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591211, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591211;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591262, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591262;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591039, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591039;

-- generated (replace if real data turns up): Prairie Mouse (64793) guid 9591015, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591015;

-- generated (replace if real data turns up): Tolai Hare (64795) guid 9591198, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591198;

-- generated (replace if real data turns up): Tolai Hare (64795) guid 9591223, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591223;

-- generated (replace if real data turns up): Tolai Hare (64795) guid 9591246, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591246;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591150, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591150;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591151, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591151;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591165, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591165;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591172, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591172;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591214, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591214;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591219, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591219;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591241, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591241;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591242, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591242;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591249, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591249;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591254, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591254;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591261, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591261;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591285, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591285;

-- generated (replace if real data turns up): Zooey Snake (64797) guid 9591307, Brewmoon Festival: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9591307;

-- generated (replace if real data turns up): Amethyst Spiderling (64798) guid 9585026, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585026;

-- generated (replace if real data turns up): Amethyst Spiderling (64798) guid 9585116, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585116;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585037, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585037;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585082, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585082;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585083, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585083;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585084, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585084;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585090, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585090;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585091, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585091;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585092, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585092;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585096, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585096;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585099, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585099;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585100, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585100;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585119, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585119;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585122, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585122;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585123, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585123;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585125, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585125;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585146, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585146;

-- generated (replace if real data turns up): Savory Beetle (64799) guid 9585022, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585022;

-- generated (replace if real data turns up): Spiny Terrapin (64800) guid 9585049, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585049;

-- generated (replace if real data turns up): Spiny Terrapin (64800) guid 9585118, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585118;

-- generated (replace if real data turns up): Spiny Terrapin (64800) guid 9585120, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585120;

-- generated (replace if real data turns up): Spiny Terrapin (64800) guid 9585121, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585121;

-- generated (replace if real data turns up): Spiny Terrapin (64800) guid 9585133, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585133;

-- generated (replace if real data turns up): Spiny Terrapin (64800) guid 9585149, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585149;

-- generated (replace if real data turns up): Spiny Terrapin (64800) guid 9585150, Unga Ingoo: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9585150;

-- generated (replace if real data turns up): Araign (65343) guid 9501027, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501027;

-- generated (replace if real data turns up): Araign (65343) guid 9501047, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501047;

-- generated (replace if real data turns up): Araign (65343) guid 9501048, Mogu'shan Vaults: critter wanders (radius cut to 3.0 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9501048;

-- generated (replace if real data turns up): Araign (65343) guid 9501049, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501049;

-- generated (replace if real data turns up): Araign (65343) guid 9501050, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501050;

-- generated (replace if real data turns up): Araign (65343) guid 9501111, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501111;

-- generated (replace if real data turns up): Araign (65343) guid 9501112, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501112;

-- generated (replace if real data turns up): Araign (65343) guid 9501114, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501114;

-- generated (replace if real data turns up): Araign (65343) guid 9501115, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501115;

-- generated (replace if real data turns up): Araign (65343) guid 9501123, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501123;

-- generated (replace if real data turns up): Araign (65343) guid 9501125, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501125;

-- generated (replace if real data turns up): Araign (65343) guid 9501127, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501127;

-- generated (replace if real data turns up): Araign (65343) guid 9501130, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501130;

-- generated (replace if real data turns up): Araign (65343) guid 9501131, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501131;

-- generated (replace if real data turns up): Araign (65343) guid 9501134, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501134;

-- generated (replace if real data turns up): Araign (65343) guid 9501135, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501135;

-- generated (replace if real data turns up): Araign (65343) guid 9501154, Mogu'shan Vaults: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9501154;

-- generated (replace if real data turns up): Swamp Hopper (67768) guid 8225906, Isle of Thunder: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=8225906;

-- generated (replace if real data turns up): Sunreaver Dragonhawk (68762) guid 9922561, Dalaran: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9922561;

-- generated (replace if real data turns up): Sunreaver Dragonhawk (68762) guid 9922556, Dalaran: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9922556;

-- generated (replace if real data turns up): Sunreaver Dragonhawk (68762) guid 9922557, Dalaran: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9922557;

-- generated (replace if real data turns up): Sunreaver Dragonhawk (68762) guid 9922558, Dalaran: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9922558;

-- generated (replace if real data turns up): Sunreaver Dragonhawk (68762) guid 9922559, Dalaran: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9922559;

-- generated (replace if real data turns up): Sunreaver Dragonhawk (68762) guid 9922560, Dalaran: animal wanders a little
UPDATE `creature` SET `MovementType`=1,`spawndist`=3.0 WHERE `guid`=9922560;

-- generated (replace if real data turns up): Sunreaver Lieutenant (69488) guid 8225233, Isle of Thunder: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=8225233;

-- generated (replace if real data turns up): Ashen Weaver (70402) guid 9503163, Mogu Island Loot Room: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9503163;

-- generated (replace if real data turns up): Ashen Weaver (70402) guid 9503164, Mogu Island Loot Room: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9503164;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603444, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603444;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603445, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603445;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603446, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603446;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603821, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603821;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603824, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603824;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603913, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603913;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603935, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603935;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603937, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603937;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603940, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603940;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603944, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603944;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603956, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603956;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603957, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603957;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603962, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603962;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603976, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603976;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603989, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603989;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603991, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603991;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603992, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603992;

-- generated (replace if real data turns up): Oily Serpent (67941) guid 9603993, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603993;

-- generated (replace if real data turns up): Volatile Firefly (68327) guid 9603191, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603191;

-- generated (replace if real data turns up): Volatile Firefly (68327) guid 9603469, A Little Patience: critter wanders
UPDATE `creature` SET `MovementType`=1,`spawndist`=5.0 WHERE `guid`=9603469;

-- generated (replace if real data turns up): Night Elf Laborer (68596) guid 9603756, A Little Patience: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9603756;

-- generated (replace if real data turns up): Night Elf Laborer (68597) guid 9603757, A Little Patience: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9603757;

-- generated (replace if real data turns up): A.C.E. Medic (69007) guid 9911258, Krasarang Wilds: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9911258;

-- generated (replace if real data turns up): A.C.E. Medic (69007) guid 9911254, Krasarang Wilds: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9911254;

-- generated (replace if real data turns up): A.C.E. Medic (69007) guid 9911188, Krasarang Wilds: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9911188;

-- generated (replace if real data turns up): A.C.E. Beamgunner (69008) guid 9911227, Krasarang Wilds: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9911227;

-- generated (replace if real data turns up): A.C.E. Beamgunner (69008) guid 9911180, Krasarang Wilds: wander radius 5 yd reached a drop (radius cut to 2 yd: drop or wall nearby)
UPDATE `creature` SET `MovementType`=1,`spawndist`=2.0 WHERE `guid`=9911180;
