-- Quest data only Questie's MoP Classic data has (no other database has a value) where the fork had none or
-- differed. Questie taken as the reference (owner, 2026-12-05). Report: skyfire_port_plan/quest_verification.md
-- Generator: skyfire_port_plan/tools/questcheck/make_questie_sql.py

-- Quest givers
-- 6721 The Hunter's Path: starter -> c5116
DELETE FROM `creature_queststarter` WHERE `id`=5116 AND `quest`=6721;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (5116,6721);
-- 7382 Korrak the Everliving: starter -> c13841
DELETE FROM `creature_queststarter` WHERE `id`=13841 AND `quest`=7382;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (13841,7382);
-- 8980 Zinge's Assessment: starter -> c5204
DELETE FROM `creature_queststarter` WHERE `id`=5204 AND `quest`=8980;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (5204,8980);
-- 8983 Tracing the Source: starter -> c6741
DELETE FROM `creature_queststarter` WHERE `id`=6741 AND `quest`=8983;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (6741,8983);
-- 11955 Ahune, the Frost Lord: starter -> c26221
DELETE FROM `creature_queststarter` WHERE `id`=26221 AND `quest`=11955;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (26221,11955);
-- 12346 Candy Bucket: starter -> g190049
DELETE FROM `gameobject_queststarter` WHERE `id`=190049 AND `quest`=12346;
INSERT INTO `gameobject_queststarter` (`id`,`quest`) VALUES (190049,12346);
-- 12434 Always Seeking Solvent: starter -> c27565
DELETE FROM `creature_queststarter` WHERE `id`=27565 AND `quest`=12434;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (27565,12434);
-- 12446 Always Seeking Solvent: starter -> c27495
DELETE FROM `creature_queststarter` WHERE `id`=27495 AND `quest`=12446;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (27495,12446);
-- 14018 He Who Would Be Forgiven: starter -> c3894
DELETE FROM `creature_queststarter` WHERE `id`=3894 AND `quest`=14018;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (3894,14018);
-- 26105 Claim Korthun's End: starter -> c42115
DELETE FROM `creature_queststarter` WHERE `id`=42115 AND `quest`=26105;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (42115,26105);
-- 26124 Secure Seabrush: starter -> c42114
DELETE FROM `creature_queststarter` WHERE `id`=42114 AND `quest`=26124;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (42114,26124);
-- 28064 Welcome to the Brotherhood: starter -> c14625
DELETE FROM `creature_queststarter` WHERE `id`=14625 AND `quest`=28064;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (14625,28064);
-- 28143 To the Withering: starter -> c47580
DELETE FROM `creature_queststarter` WHERE `id`=47580 AND `quest`=28143;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (47580,28143);
-- 28606 The Keys to the Hot Rod: starter -> c34874
DELETE FROM `creature_queststarter` WHERE `id`=34874 AND `quest`=28606;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (34874,28606);
-- 29267 Some Good Will Come: starter -> c52374
DELETE FROM `creature_queststarter` WHERE `id`=52374 AND `quest`=29267;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (52374,29267);
-- 29393 Brew For Brewfest: starter -> c24497
DELETE FROM `creature_queststarter` WHERE `id`=24497 AND `quest`=29393;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (24497,29393);
-- 29394 Brew For Brewfest: starter -> c23558
DELETE FROM `creature_queststarter` WHERE `id`=23558 AND `quest`=29394;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (23558,29394);
-- 29612 The Art of War: starter -> c54870
DELETE FROM `creature_queststarter` WHERE `id`=54870 AND `quest`=29612;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (54870,29612);
-- 29659 Lost Treasure: starter -> c19218,c19710
DELETE FROM `creature_queststarter` WHERE `id`=19218 AND `quest`=29659;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (19218,29659);
DELETE FROM `creature_queststarter` WHERE `id`=19710 AND `quest`=29659;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (19710,29659);
-- 30055 Stormstout's Hops: starter -> c56133
DELETE FROM `creature_queststarter` WHERE `id`=56133 AND `quest`=30055;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (56133,30055);
-- 30190 Sprite Plight: starter -> c58819
DELETE FROM `creature_queststarter` WHERE `id`=58819 AND `quest`=30190;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58819,30190);
-- 30191 Steer Clear of the Beer Here: starter -> c58819
DELETE FROM `creature_queststarter` WHERE `id`=58819 AND `quest`=30191;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58819,30191);
-- 30192 My Town, It's on Fire: starter -> c58819
DELETE FROM `creature_queststarter` WHERE `id`=58819 AND `quest`=30192;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58819,30192);
-- 30193 Meating Expectations: starter -> c58818
DELETE FROM `creature_queststarter` WHERE `id`=58818 AND `quest`=30193;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58818,30193);
-- 30194 Encroaching Storm: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=30194;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,30194);
-- 30195 Blooming Blossoms: starter -> c58820
DELETE FROM `creature_queststarter` WHERE `id`=58820 AND `quest`=30195;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58820,30195);
-- 30196 Lushroom Rush: starter -> c58818
DELETE FROM `creature_queststarter` WHERE `id`=58818 AND `quest`=30196;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58818,30196);
-- 30231 Pomfruit Pickup: starter -> c58818
DELETE FROM `creature_queststarter` WHERE `id`=58818 AND `quest`=30231;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58818,30231);
-- 30232 Ruffling Some Feathers: starter -> c58818
DELETE FROM `creature_queststarter` WHERE `id`=58818 AND `quest`=30232;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58818,30232);
-- 30235 Quid Pro Quo: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=30235;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,30235);
-- 30236 Aetha: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=30236;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,30236);
-- 30237 The Pandaren Uprising Relived: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=30237;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,30237);
-- 30238 Return to Rest: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=30238;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,30238);
-- 30239 Lao-Fe the Slavebinder: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=30239;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,30239);
-- 30244 Along the Serpent's Spine: starter -> c58920
DELETE FROM `creature_queststarter` WHERE `id`=58920 AND `quest`=30244;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58920,30244);
-- 30245 Lost Scouts: starter -> c58920
DELETE FROM `creature_queststarter` WHERE `id`=58920 AND `quest`=30245;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58920,30245);
-- 30246 Upon the Ramparts: starter -> c58919
DELETE FROM `creature_queststarter` WHERE `id`=58919 AND `quest`=30246;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58919,30246);
-- 30248 The Butcher: starter -> c58920
DELETE FROM `creature_queststarter` WHERE `id`=58920 AND `quest`=30248;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58920,30248);
-- 30249 Under the Setting Sun: starter -> c58920
DELETE FROM `creature_queststarter` WHERE `id`=58920 AND `quest`=30249;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58920,30249);
-- 30251 Vyraxxis, the Krik'thik Swarm-Lord: starter -> c58919
DELETE FROM `creature_queststarter` WHERE `id`=58919 AND `quest`=30251;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58919,30251);
-- 30263 Clearing in the Forest: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=30263;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,30263);
-- 30264 Enemy at the Gates: starter -> c58919
DELETE FROM `creature_queststarter` WHERE `id`=58919 AND `quest`=30264;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58919,30264);
-- 30285 Wu Kao Scouting Reports: starter -> c59337
DELETE FROM `creature_queststarter` WHERE `id`=59337 AND `quest`=30285;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59337,30285);
-- 30286 Backed Into a Corner: starter -> c59337
DELETE FROM `creature_queststarter` WHERE `id`=59337 AND `quest`=30286;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59337,30286);
-- 30287 Mogu Make Poor House Guests: starter -> c58911
DELETE FROM `creature_queststarter` WHERE `id`=58911 AND `quest`=30287;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58911,30287);
-- 30289 Freeing Mind and Body: starter -> c58911
DELETE FROM `creature_queststarter` WHERE `id`=58911 AND `quest`=30289;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58911,30289);
-- 30290 Stonebound Killers: starter -> c58911
DELETE FROM `creature_queststarter` WHERE `id`=58911 AND `quest`=30290;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58911,30290);
-- 30296 Gaohun the Soul-Severer: starter -> c58911
DELETE FROM `creature_queststarter` WHERE `id`=58911 AND `quest`=30296;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58911,30296);
-- 30297 Baolai the Immolator: starter -> c58911
DELETE FROM `creature_queststarter` WHERE `id`=58911 AND `quest`=30297;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58911,30297);
-- 30339 Getting your Hands Dirty: starter -> c59341
DELETE FROM `creature_queststarter` WHERE `id`=59341 AND `quest`=30339;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59341,30339);
-- 30340 Stick in the Mud: starter -> c59341
DELETE FROM `creature_queststarter` WHERE `id`=59341 AND `quest`=30340;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59341,30340);
-- 30385 Setting Sun Garrison: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=30385;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,30385);
-- 30444 No Reprieve: starter -> c58919
DELETE FROM `creature_queststarter` WHERE `id`=58919 AND `quest`=30444;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58919,30444);
-- 30639 The Secrets of Guo-Lai: starter -> c59340
DELETE FROM `creature_queststarter` WHERE `id`=59340 AND `quest`=30639;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59340,30639);
-- 30643 The Mogu's Message: starter -> c59340
DELETE FROM `creature_queststarter` WHERE `id`=59340 AND `quest`=30643;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59340,30643);
-- 30662 The Ordo Warbringer: starter -> c59441
DELETE FROM `creature_queststarter` WHERE `id`=59441 AND `quest`=30662;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59441,30662);
-- 31083 Promises of Gold: starter -> c62767
DELETE FROM `creature_queststarter` WHERE `id`=62767 AND `quest`=31083;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (62767,31083);
-- 31148 Novice Elreth: starter -> c63272
DELETE FROM `creature_queststarter` WHERE `id`=63272 AND `quest`=31148;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (63272,31148);
-- 31293 Mogu Make Poor House Guests: starter -> c58911
DELETE FROM `creature_queststarter` WHERE `id`=58911 AND `quest`=31293;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (58911,31293);
-- 31294 The Ruins of Guo-Lai: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=31294;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,31294);
-- 31295 Mogu within the Ruins of Guo-Lai: starter -> c59338
DELETE FROM `creature_queststarter` WHERE `id`=59338 AND `quest`=31295;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59338,31295);
-- 31296 The Ruins of Guo-Lai: starter -> c59337
DELETE FROM `creature_queststarter` WHERE `id`=59337 AND `quest`=31296;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59337,31296);
-- 31297 Setting Sun Garrison: starter -> c59337
DELETE FROM `creature_queststarter` WHERE `id`=59337 AND `quest`=31297;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (59337,31297);
-- 31541 Set in Jade: starter -> c56063
DELETE FROM `creature_queststarter` WHERE `id`=56063 AND `quest`=31541;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (56063,31541);
-- 31543 Portrait of a Lady: starter -> c56064
DELETE FROM `creature_queststarter` WHERE `id`=56064 AND `quest`=31543;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (56064,31543);
-- 31544 A Tribute to the Dead: starter -> c56063
DELETE FROM `creature_queststarter` WHERE `id`=56063 AND `quest`=31544;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (56063,31544);
-- 31552 Learning the Ropes: starter -> c63070
DELETE FROM `creature_queststarter` WHERE `id`=63070 AND `quest`=31552;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (63070,31552);
-- 31553 On The Mend: starter -> c63070
DELETE FROM `creature_queststarter` WHERE `id`=63070 AND `quest`=31553;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (63070,31553);
-- 31555 Got one!: starter -> c63070
DELETE FROM `creature_queststarter` WHERE `id`=63070 AND `quest`=31555;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (63070,31555);
-- 31582 Learning the Ropes: starter -> c63083
DELETE FROM `creature_queststarter` WHERE `id`=63083 AND `quest`=31582;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (63083,31582);
-- 31583 On The Mend: starter -> c63083
DELETE FROM `creature_queststarter` WHERE `id`=63083 AND `quest`=31583;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (63083,31583);
-- 31679 Extending Our Coverage: starter -> c65541
DELETE FROM `creature_queststarter` WHERE `id`=65541 AND `quest`=31679;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (65541,31679);
-- 31826 Level Up!: starter -> c63070
DELETE FROM `creature_queststarter` WHERE `id`=63070 AND `quest`=31826;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (63070,31826);
-- 31951 Grand Master Aki: starter -> c66741
DELETE FROM `creature_queststarter` WHERE `id`=66741 AND `quest`=31951;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (66741,31951);
-- 32116 Priorities, People!: starter -> c67631
DELETE FROM `creature_queststarter` WHERE `id`=67631 AND `quest`=32116;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67631,32116);
-- 32130 Good Luck, Have Fun: starter -> c67402
DELETE FROM `creature_queststarter` WHERE `id`=67402 AND `quest`=32130;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67402,32130);
-- 32131 We Require More Minerals!: starter -> c67402
DELETE FROM `creature_queststarter` WHERE `id`=67402 AND `quest`=32131;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67402,32131);
-- 32132 Worker Harassment: starter -> c67628
DELETE FROM `creature_queststarter` WHERE `id`=67628 AND `quest`=32132;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67628,32132);
-- 32133 Sentry Wards: starter -> c67628
DELETE FROM `creature_queststarter` WHERE `id`=67628 AND `quest`=32133;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67628,32133);
-- 32134 Hard Counter: starter -> c67402
DELETE FROM `creature_queststarter` WHERE `id`=67402 AND `quest`=32134;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67402,32134);
-- 32135 Hero Killer: starter -> c67628
DELETE FROM `creature_queststarter` WHERE `id`=67628 AND `quest`=32135;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67628,32135);
-- 32143 A Kind of Magic: starter -> c67976
DELETE FROM `creature_queststarter` WHERE `id`=67976 AND `quest`=32143;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67976,32143);
-- 32144 Under Pressure: starter -> c67444
DELETE FROM `creature_queststarter` WHERE `id`=67444 AND `quest`=32144;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67444,32144);
-- 32145 Don't Lose Your Head: starter -> c67528
DELETE FROM `creature_queststarter` WHERE `id`=67528 AND `quest`=32145;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67528,32145);
-- 32148 Attack! Move!: starter -> c67631
DELETE FROM `creature_queststarter` WHERE `id`=67631 AND `quest`=32148;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67631,32148);
-- 32149 Resource Gathering: starter -> c67630
DELETE FROM `creature_queststarter` WHERE `id`=67630 AND `quest`=32149;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67630,32149);
-- 32150 Supply Block: starter -> c67630
DELETE FROM `creature_queststarter` WHERE `id`=67630 AND `quest`=32150;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67630,32150);
-- 32151 Tower Defense: starter -> c67631
DELETE FROM `creature_queststarter` WHERE `id`=67631 AND `quest`=32151;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67631,32151);
-- 32152 Siege Damage: starter -> c67631
DELETE FROM `creature_queststarter` WHERE `id`=67631 AND `quest`=32152;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67631,32152);
-- 32153 Hero Killer: starter -> c67631
DELETE FROM `creature_queststarter` WHERE `id`=67631 AND `quest`=32153;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67631,32153);
-- 32154 Burn Out!: starter -> c68166
DELETE FROM `creature_queststarter` WHERE `id`=68166 AND `quest`=32154;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68166,32154);
-- 32156 It's Only Right: starter -> c67444
DELETE FROM `creature_queststarter` WHERE `id`=67444 AND `quest`=32156;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67444,32156);
-- 32158 Two Step Program: starter -> c68182
DELETE FROM `creature_queststarter` WHERE `id`=68182 AND `quest`=32158;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68182,32158);
-- 32167 Ancient's Fall: starter -> c67436
DELETE FROM `creature_queststarter` WHERE `id`=67436 AND `quest`=32167;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67436,32167);
-- 32169 A Colossal Victory: starter -> c67439
DELETE FROM `creature_queststarter` WHERE `id`=67439 AND `quest`=32169;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67439,32169);
-- 32170 Ancient's Fall: starter -> c67555
DELETE FROM `creature_queststarter` WHERE `id`=67555 AND `quest`=32170;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67555,32170);
-- 32172 A Colossal Victory: starter -> c67557
DELETE FROM `creature_queststarter` WHERE `id`=67557 AND `quest`=32172;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67557,32172);
-- 32335 The Greatest Prank: starter -> c68538
DELETE FROM `creature_queststarter` WHERE `id`=68538 AND `quest`=32335;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68538,32335);
-- 32336 The Handle: starter -> c68538
DELETE FROM `creature_queststarter` WHERE `id`=68538 AND `quest`=32336;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68538,32336);
-- 32337 The Head: starter -> c68538
DELETE FROM `creature_queststarter` WHERE `id`=68538 AND `quest`=32337;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68538,32337);
-- 32338 The Harmonic Ointment: starter -> c68538
DELETE FROM `creature_queststarter` WHERE `id`=68538 AND `quest`=32338;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68538,32338);
-- 32440 Whispering Pandaren Spirit: starter -> c68464
DELETE FROM `creature_queststarter` WHERE `id`=68464 AND `quest`=32440;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68464,32440);
-- 32446 Dis-Assembly Required: starter -> c68166
DELETE FROM `creature_queststarter` WHERE `id`=68166 AND `quest`=32446;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68166,32446);
-- 32584 Encroaching Force: starter -> c67998
DELETE FROM `creature_queststarter` WHERE `id`=67998 AND `quest`=32584;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67998,32584);
-- 32585 Encroaching Force: starter -> c67998
DELETE FROM `creature_queststarter` WHERE `id`=67998 AND `quest`=32585;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67998,32585);
-- 32808 A Little Field Work: starter -> c61962
DELETE FROM `creature_queststarter` WHERE `id`=61962 AND `quest`=32808;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (61962,32808);
-- 32812 The Darkspear Rebellion: starter -> c61962
DELETE FROM `creature_queststarter` WHERE `id`=61962 AND `quest`=32812;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (61962,32812);
-- 32815 The Old Seer: starter -> c61962
DELETE FROM `creature_queststarter` WHERE `id`=61962 AND `quest`=32815;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (61962,32815);
-- 32859 Ty'thar: starter -> c70752
DELETE FROM `creature_queststarter` WHERE `id`=70752 AND `quest`=32859;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (70752,32859);
-- 32895 The Road to War: starter -> c71336
DELETE FROM `creature_queststarter` WHERE `id`=71336 AND `quest`=32895;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (71336,32895);
-- 32896 The Road to War: starter -> c71483
DELETE FROM `creature_queststarter` WHERE `id`=71483 AND `quest`=32896;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (71483,32896);

-- Quest enders
-- 29658 The Calculator: ender -> c18481
DELETE FROM `creature_questender` WHERE `id`=18481 AND `quest`=29658;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (18481,29658);
-- 29667 Culling the Herd: ender -> c18481
DELETE FROM `creature_questender` WHERE `id`=18481 AND `quest`=29667;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (18481,29667);
-- 29669 A Most Somber Task: ender -> c18481
DELETE FROM `creature_questender` WHERE `id`=18481 AND `quest`=29669;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (18481,29669);
-- 29853 Champion of the King: ender -> c34990
DELETE FROM `creature_questender` WHERE `id`=34990 AND `quest`=29853;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (34990,29853);
-- 30534 A Second Hand: ender -> g215705
DELETE FROM `gameobject_questender` WHERE `id`=215705 AND `quest`=30534;
INSERT INTO `gameobject_questender` (`id`,`quest`) VALUES (215705,30534);
-- 30766 Profiting off of the Past: ender -> c59821
DELETE FROM `creature_questender` WHERE `id`=59821 AND `quest`=30766;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (59821,30766);
-- 32248 A Little Patience: ender -> c69026
DELETE FROM `creature_questender` WHERE `id`=69026 AND `quest`=32248;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (69026,32248);
-- 32258 Horde Quest Choice: PvP: ender -> c70567
DELETE FROM `creature_questender` WHERE `id`=70567 AND `quest`=32258;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (70567,32258);
-- 32259 Horde Quest Choice: PvE: ender -> c70567
DELETE FROM `creature_questender` WHERE `id`=70567 AND `quest`=32259;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (70567,32259);
-- 32260 Alliance Quest Choice: PvE: ender -> c70561
DELETE FROM `creature_questender` WHERE `id`=70561 AND `quest`=32260;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (70561,32260);
-- 32261 Alliance Quest Choice: PvP: ender -> c70561
DELETE FROM `creature_questender` WHERE `id`=70561 AND `quest`=32261;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (70561,32261);
-- 32450 The Time Is Now!: ender -> c67628
DELETE FROM `creature_questender` WHERE `id`=67628 AND `quest`=32450;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (67628,32450);
-- 32842 Teeth Like Swords: ender -> c70752
DELETE FROM `creature_questender` WHERE `id`=70752 AND `quest`=32842;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (70752,32842);
-- 33354 Den Mother's Demise: ender -> c14829
DELETE FROM `creature_questender` WHERE `id`=14829 AND `quest`=33354;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (14829,33354);

-- Quest giver flag for the NPCs above
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (5116,5204,19218,19710,34990,42114,42115,62767,65541,67436,67439,67444,67528,67555,67557,67628,67630,67631,67976,68166,68182,68464,69026,71336,71483);
UPDATE `creature_template` h JOIN `creature_template` n ON h.`entry` IN (n.`difficulty_entry_1`,n.`difficulty_entry_2`,n.`difficulty_entry_3`) SET h.`npcflag`=h.`npcflag`|2 WHERE n.`entry` IN (5116,5204,19218,19710,34990,42114,42115,62767,65541,67436,67439,67444,67528,67555,67557,67628,67630,67631,67976,68166,68182,68464,69026,71336,71483); -- their heroic/raid copies

-- Prerequisites
UPDATE `quest_template` SET `PrevQuestId`=1432 WHERE `Id`=1434 AND `PrevQuestId`=0; -- Befouled by Satyr needs 1432 Alliance Relations
UPDATE `quest_template` SET `PrevQuestId`=26449 WHERE `Id`=6441 AND `PrevQuestId`=0; -- Satyr Horns needs 26449 Never Again!
UPDATE `quest_template` SET `PrevQuestId`=8321 WHERE `Id`=8284 AND `PrevQuestId`=0; -- The Twilight Mystery needs 8321 Vyral the Vile
UPDATE `quest_template` SET `PrevQuestId`=8321 WHERE `Id`=8304 AND `PrevQuestId`=0; -- Dearest Natalia needs 8321 Vyral the Vile
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8544 AND `PrevQuestId`=0; -- Conqueror's Spaulders needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8559 AND `PrevQuestId`=0; -- Conqueror's Greaves needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8560 AND `PrevQuestId`=0; -- Conqueror's Legguards needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8561 AND `PrevQuestId`=0; -- Conqueror's Crown needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8562 AND `PrevQuestId`=0; -- Conqueror's Breastplate needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8592 AND `PrevQuestId`=0; -- Tiara of the Oracle needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8593 AND `PrevQuestId`=0; -- Trousers of the Oracle needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8594 AND `PrevQuestId`=0; -- Mantle of the Oracle needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8596 AND `PrevQuestId`=0; -- Footwraps of the Oracle needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8602 AND `PrevQuestId`=0; -- Stormcaller's Pauldrons needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8603 AND `PrevQuestId`=0; -- Vestments of the Oracle needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8621 AND `PrevQuestId`=0; -- Stormcaller's Footguards needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8622 AND `PrevQuestId`=0; -- Stormcaller's Hauberk needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8623 AND `PrevQuestId`=0; -- Stormcaller's Diadem needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8624 AND `PrevQuestId`=0; -- Stormcaller's Leggings needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8625 AND `PrevQuestId`=0; -- Enigma Shoulderpads needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8626 AND `PrevQuestId`=0; -- Striker's Footguards needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8627 AND `PrevQuestId`=0; -- Avenger's Breastplate needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8628 AND `PrevQuestId`=0; -- Avenger's Crown needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8629 AND `PrevQuestId`=0; -- Avenger's Legguards needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8630 AND `PrevQuestId`=0; -- Avenger's Pauldrons needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8631 AND `PrevQuestId`=0; -- Enigma Leggings needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8632 AND `PrevQuestId`=0; -- Enigma Circlet needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8633 AND `PrevQuestId`=0; -- Enigma Robes needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8634 AND `PrevQuestId`=0; -- Enigma Boots needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8637 AND `PrevQuestId`=0; -- Deathdealer's Boots needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8638 AND `PrevQuestId`=0; -- Deathdealer's Vest needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8639 AND `PrevQuestId`=0; -- Deathdealer's Helm needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8640 AND `PrevQuestId`=0; -- Deathdealer's Leggings needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8641 AND `PrevQuestId`=0; -- Deathdealer's Spaulders needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8655 AND `PrevQuestId`=0; -- Avenger's Greaves needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8656 AND `PrevQuestId`=0; -- Striker's Hauberk needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8657 AND `PrevQuestId`=0; -- Striker's Diadem needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8658 AND `PrevQuestId`=0; -- Striker's Leggings needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8659 AND `PrevQuestId`=0; -- Striker's Pauldrons needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8660 AND `PrevQuestId`=0; -- Doomcaller's Footwraps needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8661 AND `PrevQuestId`=0; -- Doomcaller's Robes needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8662 AND `PrevQuestId`=0; -- Doomcaller's Circlet needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8663 AND `PrevQuestId`=0; -- Doomcaller's Trousers needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8664 AND `PrevQuestId`=0; -- Doomcaller's Mantle needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8665 AND `PrevQuestId`=0; -- Genesis Boots needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8666 AND `PrevQuestId`=0; -- Genesis Vest needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8667 AND `PrevQuestId`=0; -- Genesis Helm needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8668 AND `PrevQuestId`=0; -- Genesis Trousers needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=8579 WHERE `Id`=8669 AND `PrevQuestId`=0; -- Genesis Shoulderpads needs 8579 Mortal Champions
UPDATE `quest_template` SET `PrevQuestId`=9175 WHERE `Id`=9177 AND `PrevQuestId`=0; -- Journey to Undercity needs 9175 The Lady's Necklace
UPDATE `quest_template` SET `PrevQuestId`=10124 WHERE `Id`=9498 AND `PrevQuestId`=0; -- Falcon Watch needs 10124 Forward Base: Reaver's Fall
UPDATE `quest_template` SET `PrevQuestId`=9506 WHERE `Id`=9514 AND `PrevQuestId`=0; -- Rune Covered Tablet needs 9506 A Small Start
UPDATE `quest_template` SET `PrevQuestId`=9718 WHERE `Id`=9731 AND `PrevQuestId`=0; -- Drain Schematics needs 9718 As the Crow Flies
UPDATE `quest_template` SET `PrevQuestId`=9309 WHERE `Id`=9798 AND `PrevQuestId`=0; -- Blood Elf Plans needs 9309 The Missing Scout
UPDATE `quest_template` SET `PrevQuestId`=9891 WHERE `Id`=9910 AND `PrevQuestId`=0; -- Standards and Practices needs 9891 Because Kilrath is a Coward
UPDATE `quest_template` SET `PrevQuestId`=9998 WHERE `Id`=10012 AND `PrevQuestId`=0; -- Fel Orc Plans needs 9998 Unruly Neighbors
UPDATE `quest_template` SET `PrevQuestId`=10211 WHERE `Id`=10017 AND `PrevQuestId`=0; -- Strained Supplies needs 10211 City of Light
UPDATE `quest_template` SET `PrevQuestId`=10551 WHERE `Id`=10020 AND `PrevQuestId`=0; -- A Cure for Zahlia needs 10551 Allegiance to the Aldor
UPDATE `quest_template` SET `PrevQuestId`=10551 WHERE `Id`=10021 AND `PrevQuestId`=0; -- Restoring the Light needs 10551 Allegiance to the Aldor
UPDATE `quest_template` SET `PrevQuestId`=10211 WHERE `Id`=10024 AND `PrevQuestId`=0; -- Voren'thal's Visions needs 10211 City of Light
UPDATE `quest_template` SET `PrevQuestId`=10143 WHERE `Id`=10047 AND `PrevQuestId`=0; -- The Path of Glory needs 10143 Expedition Point
UPDATE `quest_template` SET `PrevQuestId`=10188 WHERE `Id`=10222 AND `PrevQuestId`=0; -- The Sunfury Garrison needs 10188 The Sigil of Krasus
UPDATE `quest_template` SET `PrevQuestId`=10186 WHERE `Id`=10225 AND `PrevQuestId`=0; -- Report to Engineering needs 10186 You're Hired!
UPDATE `quest_template` SET `PrevQuestId`=10242 WHERE `Id`=10229 AND `PrevQuestId`=0; -- Decipher the Tome needs 10242 Spinebreaker Post
UPDATE `quest_template` SET `PrevQuestId`=10551 WHERE `Id`=10325 AND `PrevQuestId`=0; -- Marks of Kil'jaeden needs 10551 Allegiance to the Aldor
UPDATE `quest_template` SET `PrevQuestId`=10330 WHERE `Id`=10341 AND `PrevQuestId`=0; -- Kick Them While They're Down needs 10330 Shutting Down Manaforge Coruu
UPDATE `quest_template` SET `PrevQuestId`=10381 WHERE `Id`=10407 AND `PrevQuestId`=0; -- Socrethar's Shadow needs 10381 Aldor No More
UPDATE `quest_template` SET `PrevQuestId`=10565 WHERE `Id`=10566 AND `PrevQuestId`=0; -- Trial and Error needs 10565 The Stones of Vekh'nir
UPDATE `quest_template` SET `PrevQuestId`=10552 WHERE `Id`=10683 AND `PrevQuestId`=0; -- Tablets of Baa'ri needs 10552 Allegiance to the Scryers
UPDATE `quest_template` SET `PrevQuestId`=10682 WHERE `Id`=10719 AND `PrevQuestId`=0; -- Did You Get The Note? needs 10682 A Time for Negotiation...
UPDATE `quest_template` SET `PrevQuestId`=10552 WHERE `Id`=10807 AND `PrevQuestId`=0; -- The Ashtongue Broken needs 10552 Allegiance to the Scryers
UPDATE `quest_template` SET `PrevQuestId`=10552 WHERE `Id`=10824 AND `PrevQuestId`=0; -- Sunfury Signets needs 10552 Allegiance to the Scryers
UPDATE `quest_template` SET `PrevQuestId`=10858 WHERE `Id`=10872 AND `PrevQuestId`=0; -- Zuluhed the Whacked needs 10858 Karynaku
UPDATE `quest_template` SET `PrevQuestId`=10971 WHERE `Id`=10973 AND `PrevQuestId`=0; -- A Thousand Worlds needs 10971 Ethereum Secrets
UPDATE `quest_template` SET `PrevQuestId`=11012 WHERE `Id`=11013 AND `PrevQuestId`=0; -- In Service of the Illidari needs 11012 Blood Oath of the Netherwing
UPDATE `quest_template` SET `PrevQuestId`=11004 WHERE `Id`=11021 AND `PrevQuestId`=0; -- Ishaal's Almanac needs 11004 World of Shadows
UPDATE `quest_template` SET `PrevQuestId`=11009 WHERE `Id`=11026 AND `PrevQuestId`=0; -- Banish the Demons needs 11009 Ogre Heaven
UPDATE `quest_template` SET `PrevQuestId`=11025 WHERE `Id`=11030 AND `PrevQuestId`=0; -- Our Boy Wants To Be A Skyguard Ranger needs 11025 The Crystals
UPDATE `quest_template` SET `PrevQuestId`=11053 WHERE `Id`=11054 AND `PrevQuestId`=0; -- Overseeing and You: Making the Right Choices needs 11053 Rise, Overseer!
UPDATE `quest_template` SET `PrevQuestId`=11084 WHERE `Id`=11063 AND `PrevQuestId`=0; -- Earning Your Wings... needs 11084 Stand Tall, Captain!
UPDATE `quest_template` SET `PrevQuestId`=11360 WHERE `Id`=11131 AND `PrevQuestId`=0; -- Stop the Fires! needs 11360 Fire Brigade Practice
UPDATE `quest_template` SET `PrevQuestId`=11188 WHERE `Id`=11218 AND `PrevQuestId`=0; -- Danger! Explosives! needs 11188 Two Wrongs...
UPDATE `quest_template` SET `PrevQuestId`=11361 WHERE `Id`=11219 AND `PrevQuestId`=0; -- Stop the Fires! needs 11361 Fire Training
UPDATE `quest_template` SET `PrevQuestId`=11170 WHERE `Id`=11304 AND `PrevQuestId`=0; -- New Agamand needs 11170 Test at Sea
UPDATE `quest_template` SET `PrevQuestId`=11275 WHERE `Id`=11312 AND `PrevQuestId`=0; -- The Frozen Glade needs 11275 Making the Horn
UPDATE `quest_template` SET `PrevQuestId`=11275 WHERE `Id`=11350 AND `PrevQuestId`=0; -- The Book of Runes needs 11275 Making the Horn
UPDATE `quest_template` SET `PrevQuestId`=11275 WHERE `Id`=11365 AND `PrevQuestId`=0; -- March of the Giants needs 11275 Making the Horn
UPDATE `quest_template` SET `PrevQuestId`=11278 WHERE `Id`=11460 AND `PrevQuestId`=0; -- Trust is Earned needs 11278 Return to Valgarde
UPDATE `quest_template` SET `PrevQuestId`=11571 WHERE `Id`=11569 AND `PrevQuestId`=0; -- Keymaster Urmgrgl needs 11571 Learning to Communicate
UPDATE `quest_template` SET `PrevQuestId`=11585 WHERE `Id`=11596 AND `PrevQuestId`=0; -- The Defense of Warsong Hold needs 11585 Hellscream's Vigil
UPDATE `quest_template` SET `PrevQuestId`=11633 WHERE `Id`=11654 AND `PrevQuestId`=0; -- The Spire of Blood needs 11633 Blending In
UPDATE `quest_template` SET `PrevQuestId`=11703 WHERE `Id`=11705 AND `PrevQuestId`=0; -- Foolish Endeavors needs 11703 Get to Getry
UPDATE `quest_template` SET `PrevQuestId`=11796 WHERE `Id`=11713 AND `PrevQuestId`=0; -- Scouting the Sinkholes needs 11796 Emergency Protocol: Section 8.2, Paragraph D
UPDATE `quest_template` SET `PrevQuestId`=11895 WHERE `Id`=11899 AND `PrevQuestId`=0; -- Souls of the Decursed needs 11895 Master the Storm
UPDATE `quest_template` SET `PrevQuestId`=11895 WHERE `Id`=11906 AND `PrevQuestId`=0; -- Cleaning Up the Pools needs 11895 Master the Storm
UPDATE `quest_template` SET `PrevQuestId`=12000 WHERE `Id`=12055 AND `PrevQuestId`=0; -- A Strange Device needs 12000 Rifle the Bodies
UPDATE `quest_template` SET `PrevQuestId`=11999 WHERE `Id`=12059 AND `PrevQuestId`=0; -- A Strange Device needs 11999 Rifle the Bodies
UPDATE `quest_template` SET `PrevQuestId`=12077 WHERE `Id`=12078 AND `PrevQuestId`=0; -- Worm Wrangler needs 12077 Apply This Twice A Day
UPDATE `quest_template` SET `PrevQuestId`=12075 WHERE `Id`=12079 AND `PrevQuestId`=0; -- Stomping Grounds needs 12075 Slim Pickings
UPDATE `quest_template` SET `PrevQuestId`=12076 WHERE `Id`=12080 AND `PrevQuestId`=0; -- Really Big Worm needs 12076 Messy Business
UPDATE `quest_template` SET `PrevQuestId`=12412 WHERE `Id`=12208 AND `PrevQuestId`=0; -- Good Troll Hunting needs 12412 My Enemy's Friend
UPDATE `quest_template` SET `PrevQuestId`=12212 WHERE `Id`=12210 AND `PrevQuestId`=0; -- Troll Season! needs 12212 Replenishing the Storehouse
UPDATE `quest_template` SET `PrevQuestId`=12205 WHERE `Id`=12245 AND `PrevQuestId`=0; -- No Mercy for the Captured needs 12205 Wanted: The Scarlet Onslaught
UPDATE `quest_template` SET `PrevQuestId`=12468 WHERE `Id`=12256 AND `PrevQuestId`=0; -- The Flamebinders' Secrets needs 12468 The Conqueror's Task
UPDATE `quest_template` SET `PrevQuestId`=12447 WHERE `Id`=12261 AND `PrevQuestId`=0; -- No Place to Run needs 12447 The Obsidian Dragonshrine
UPDATE `quest_template` SET `PrevQuestId`=12245 WHERE `Id`=12271 AND `PrevQuestId`=0; -- The Rod of Compulsion needs 12245 No Mercy for the Captured
UPDATE `quest_template` SET `PrevQuestId`=12309 WHERE `Id`=12312 AND `PrevQuestId`=0; -- Secrets of the Scourge needs 12309 Find Durkon!
UPDATE `quest_template` SET `PrevQuestId`=12259 WHERE `Id`=12451 AND `PrevQuestId`=0; -- Onward to Camp Oneqwah needs 12259 The Thane of Voldrune
UPDATE `quest_template` SET `PrevQuestId`=12412 WHERE `Id`=12453 AND `PrevQuestId`=0; -- Eyes Above needs 12412 My Enemy's Friend
UPDATE `quest_template` SET `PrevQuestId`=12326 WHERE `Id`=12462 AND `PrevQuestId`=0; -- Breaking Off A Piece needs 12326 Steamtank Surprise
UPDATE `quest_template` SET `PrevQuestId`=12472 WHERE `Id`=12473 AND `PrevQuestId`=0; -- An End And A Beginning needs 12472 Finality
UPDATE `quest_template` SET `PrevQuestId`=12484 WHERE `Id`=12483 AND `PrevQuestId`=0; -- Shimmercap Stew needs 12484 Scourgekabob
UPDATE `quest_template` SET `PrevQuestId`=12507 WHERE `Id`=12562 AND `PrevQuestId`=0; -- The Drakkari Do Not Need Water Elementals! needs 12507 Strange Mojo
UPDATE `quest_template` SET `PrevQuestId`=12540 WHERE `Id`=12570 AND `PrevQuestId`=0; -- Fortunate Misunderstandings needs 12540 Just Following Orders
UPDATE `quest_template` SET `PrevQuestId`=12623 WHERE `Id`=12622 AND `PrevQuestId`=0; -- The Leaders at Jin'Alai needs 12623 To the Witch Doctor
UPDATE `quest_template` SET `PrevQuestId`=12627 WHERE `Id`=12635 AND `PrevQuestId`=0; -- Relics of the Snow Leopard Goddess needs 12627 Breaking Through Jin'Alai
UPDATE `quest_template` SET `PrevQuestId`=12520 WHERE `Id`=12804 AND `PrevQuestId`=0; -- A Steak Fit for a Hunter needs 12520 Rhino Mastery: The Test
UPDATE `quest_template` SET `PrevQuestId`=12982 WHERE `Id`=12806 AND `PrevQuestId`=0; -- To the Rise with all Due Haste! needs 12982 Ebon Blade Prisoners
UPDATE `quest_template` SET `PrevQuestId`=12827 WHERE `Id`=12829 AND `PrevQuestId`=0; -- Moving In needs 12827 Reclaimed Rations
UPDATE `quest_template` SET `PrevQuestId`=12827 WHERE `Id`=12830 AND `PrevQuestId`=0; -- Ore Repossession needs 12827 Reclaimed Rations
UPDATE `quest_template` SET `PrevQuestId`=12807 WHERE `Id`=12839 AND `PrevQuestId`=0; -- The Grand (Admiral's) Plan needs 12807 The Story Thus Far...
UPDATE `quest_template` SET `PrevQuestId`=12905 WHERE `Id`=12925 AND `PrevQuestId`=0; -- Aberrations needs 12905 Mildred the Cruel
UPDATE `quest_template` SET `PrevQuestId`=12905 WHERE `Id`=12942 AND `PrevQuestId`=0; -- Off With Their Black Wings needs 12905 Mildred the Cruel
UPDATE `quest_template` SET `PrevQuestId`=12841 WHERE `Id`=12953 AND `PrevQuestId`=0; -- Valkyrion Must Burn needs 12841 The Crone's Bargain
UPDATE `quest_template` SET `PrevQuestId`=12905 WHERE `Id`=12968 AND `PrevQuestId`=0; -- Yulda's Folly needs 12905 Mildred the Cruel
UPDATE `quest_template` SET `PrevQuestId`=12924 WHERE `Id`=12975 AND `PrevQuestId`=0; -- In Memoriam needs 12924 Forging an Alliance
UPDATE `quest_template` SET `PrevQuestId`=13034 WHERE `Id`=13038 AND `PrevQuestId`=0; -- Distortions in Time needs 13034 The Witness and the Hero
UPDATE `quest_template` SET `PrevQuestId`=12982 WHERE `Id`=13069 AND `PrevQuestId`=0; -- Shoot 'Em Up needs 12982 Ebon Blade Prisoners
UPDATE `quest_template` SET `PrevQuestId`=13104 WHERE `Id`=13110 AND `PrevQuestId`=0; -- The Restless Dead needs 13104 Once More Unto The Breach, Hero
UPDATE `quest_template` SET `PrevQuestId`=13104 WHERE `Id`=13118 AND `PrevQuestId`=0; -- The Purging Of Scourgeholme needs 13104 Once More Unto The Breach, Hero
UPDATE `quest_template` SET `PrevQuestId`=13104 WHERE `Id`=13122 AND `PrevQuestId`=0; -- The Scourgestone needs 13104 Once More Unto The Breach, Hero
UPDATE `quest_template` SET `PrevQuestId`=13104 WHERE `Id`=13130 AND `PrevQuestId`=0; -- The Stone That Started A Revolution needs 13104 Once More Unto The Breach, Hero
UPDATE `quest_template` SET `PrevQuestId`=13104 WHERE `Id`=13135 AND `PrevQuestId`=0; -- It Could Kill Us All needs 13104 Once More Unto The Breach, Hero
UPDATE `quest_template` SET `PrevQuestId`=13591 WHERE `Id`=13519 AND `PrevQuestId`=0; -- The Twilight's Hammer needs 13591 Disturbing Connections
UPDATE `quest_template` SET `PrevQuestId`=12924 WHERE `Id`=13559 AND `PrevQuestId`=0; -- Hodir's Tribute needs 12924 Forging an Alliance
UPDATE `quest_template` SET `PrevQuestId`=13544 WHERE `Id`=13572 AND `PrevQuestId`=0; -- Jadefire Braziers needs 13544 The Bear's Blessing
UPDATE `quest_template` SET `PrevQuestId`=13582 WHERE `Id`=13583 AND `PrevQuestId`=0; -- The Wildkin's Oath needs 13582 Elune's Fire
UPDATE `quest_template` SET `PrevQuestId`=13591 WHERE `Id`=13596 AND `PrevQuestId`=0; -- Twilight Plans needs 13591 Disturbing Connections
UPDATE `quest_template` SET `PrevQuestId`=13596 WHERE `Id`=13601 AND `PrevQuestId`=0; -- In Aid of the Refugees needs 13596 Twilight Plans
UPDATE `quest_template` SET `PrevQuestId`=13620 WHERE `Id`=13621 AND `PrevQuestId`=0; -- Gorat's Vengeance needs 13620 To Dinah, at Once!
UPDATE `quest_template` SET `PrevQuestId`=13621 WHERE `Id`=13628 AND `PrevQuestId`=0; -- Got Wood? needs 13621 Gorat's Vengeance
UPDATE `quest_template` SET `PrevQuestId`=26868 WHERE `Id`=13639 AND `PrevQuestId`=0; -- Resupplying the Excavation needs 26868 Axis of Awful
UPDATE `quest_template` SET `PrevQuestId`=13623 WHERE `Id`=13642 AND `PrevQuestId`=0; -- Bathed in Light needs 13623 Delivery for Orendil
UPDATE `quest_template` SET `PrevQuestId`=26464 WHERE `Id`=13646 AND `PrevQuestId`=0; -- Astranaar Bound needs 26464 The Lost Gem
UPDATE `quest_template` SET `PrevQuestId`=26468 WHERE `Id`=13683 AND `PrevQuestId`=0; -- Stopping the Rituals needs 26468 The Branch of Cenarius
UPDATE `quest_template` SET `PrevQuestId`=13803 WHERE `Id`=13730 AND `PrevQuestId`=0; -- Playing With Felfire needs 13803 Blood of the Weak
UPDATE `quest_template` SET `PrevQuestId`=13792 WHERE `Id`=13796 AND `PrevQuestId`=0; -- The Forest Heart needs 13792 The Shadewalker
UPDATE `quest_template` SET `PrevQuestId`=13803 WHERE `Id`=13801 AND `PrevQuestId`=0; -- Dead Elves Walking needs 13803 Blood of the Weak
UPDATE `quest_template` SET `PrevQuestId`=26449 WHERE `Id`=13806 AND `PrevQuestId`=0; -- Demon Duty needs 26449 Never Again!
UPDATE `quest_template` SET `PrevQuestId`=13805 WHERE `Id`=13808 AND `PrevQuestId`=0; -- Mission Improbable needs 13805 Pierce Their Heart!
UPDATE `quest_template` SET `PrevQuestId`=13528 WHERE `Id`=13831 AND `PrevQuestId`=0; -- A Troubling Prescription needs 13528 Buzzbox 723
UPDATE `quest_template` SET `PrevQuestId`=13798 WHERE `Id`=13841 AND `PrevQuestId`=0; -- All Apologies needs 13798 Rain of Destruction
UPDATE `quest_template` SET `PrevQuestId`=13509 WHERE `Id`=13844 AND `PrevQuestId`=0; -- The Looting of Althalaxx needs 13509 War Supplies
UPDATE `quest_template` SET `PrevQuestId`=13805 WHERE `Id`=13848 AND `PrevQuestId`=0; -- Bad News Bear-er needs 13805 Pierce Their Heart!
UPDATE `quest_template` SET `PrevQuestId`=13808 WHERE `Id`=13865 AND `PrevQuestId`=0; -- Wet Work needs 13808 Mission Improbable
UPDATE `quest_template` SET `PrevQuestId`=26454 WHERE `Id`=13869 AND `PrevQuestId`=0; -- Recover the Remains needs 26454 A Shameful Waste
UPDATE `quest_template` SET `PrevQuestId`=13870 WHERE `Id`=13871 AND `PrevQuestId`=0; -- Security! needs 13870 As Good as it Gets
UPDATE `quest_template` SET `PrevQuestId`=13871 WHERE `Id`=13873 AND `PrevQuestId`=0; -- Sheelah's Last Wish needs 13871 Security!
UPDATE `quest_template` SET `PrevQuestId`=13868 WHERE `Id`=13876 AND `PrevQuestId`=0; -- Too Far Gone needs 13868 Corrupting Influence?
UPDATE `quest_template` SET `PrevQuestId`=13947 WHERE `Id`=13879 AND `PrevQuestId`=0; -- Thunder Peak needs 13947 Blastranaar!
UPDATE `quest_template` SET `PrevQuestId`=13877 WHERE `Id`=13880 AND `PrevQuestId`=0; -- Hot Lava needs 13877 Go With The Flow
UPDATE `quest_template` SET `PrevQuestId`=13900 WHERE `Id`=13897 AND `PrevQuestId`=0; -- The Battle for Darkshore needs 13900 The Offering to Azshara
UPDATE `quest_template` SET `PrevQuestId`=13588 WHERE `Id`=13902 AND `PrevQuestId`=0; -- Mounting the Offensive needs 13588 The Eye of All Storms
UPDATE `quest_template` SET `PrevQuestId`=26475 WHERE `Id`=13919 AND `PrevQuestId`=0; -- A Trip to the Moonwell needs 26475 Elune's Tear
UPDATE `quest_template` SET `PrevQuestId`=13922 WHERE `Id`=13924 AND `PrevQuestId`=0; -- All's Well needs 13922 In the Hands of the Perverse
UPDATE `quest_template` SET `PrevQuestId`=13936 WHERE `Id`=13943 AND `PrevQuestId`=0; -- Breathing Room needs 13936 Tweedle's Dumb
UPDATE `quest_template` SET `PrevQuestId`=13895 WHERE `Id`=13953 AND `PrevQuestId`=0; -- Naga In Our Midst needs 13895 The Slumbering Ancients
UPDATE `quest_template` SET `PrevQuestId`=13947 WHERE `Id`=13958 AND `PrevQuestId`=0; -- Condition Critical! needs 13947 Blastranaar!
UPDATE `quest_template` SET `PrevQuestId`=26478 WHERE `Id`=13964 AND `PrevQuestId`=0; -- To the Spire needs 26478 Playing Possum
UPDATE `quest_template` SET `PrevQuestId`=26478 WHERE `Id`=13965 AND `PrevQuestId`=0; -- Check in on the Edunes needs 26478 Playing Possum
UPDATE `quest_template` SET `PrevQuestId`=13963 WHERE `Id`=13969 AND `PrevQuestId`=0; -- Grol'dom's Missing Kodo needs 13963 By Hook Or By Crook
UPDATE `quest_template` SET `PrevQuestId`=13947 WHERE `Id`=13974 AND `PrevQuestId`=0; -- Tweedle's Tiny Package needs 13947 Blastranaar!
UPDATE `quest_template` SET `PrevQuestId`=13949 WHERE `Id`=13975 AND `PrevQuestId`=0; -- Crossroads Caravan Delivery needs 13949 Crossroads Caravan Pickup
UPDATE `quest_template` SET `PrevQuestId`=13974 WHERE `Id`=13977 AND `PrevQuestId`=0; -- Mass Production needs 13974 Tweedle's Tiny Package
UPDATE `quest_template` SET `PrevQuestId`=13977 WHERE `Id`=13983 AND `PrevQuestId`=0; -- Building Your Own Coffin needs 13977 Mass Production
UPDATE `quest_template` SET `PrevQuestId`=13982 WHERE `Id`=13985 AND `PrevQuestId`=0; -- Clear the Shrine needs 13982 In a Bind
UPDATE `quest_template` SET `PrevQuestId`=29027 WHERE `Id`=14004 AND `PrevQuestId`=0; -- Return to Samophlanger needs 29027 Nugget Slugs
UPDATE `quest_template` SET `PrevQuestId`=14049 WHERE `Id`=14050 AND `PrevQuestId`=0; -- Gazlowe's Fortune needs 14049 A Most Unusual Map
UPDATE `quest_template` SET `PrevQuestId`=851 WHERE `Id`=14073 AND `PrevQuestId`=0; -- Deathgate's Reinforcements needs 851 Verog the Dervish
UPDATE `quest_template` SET `PrevQuestId`=14155 WHERE `Id`=14162 AND `PrevQuestId`=0; -- Report to Horzak needs 14155 Arborcide
UPDATE `quest_template` SET `PrevQuestId`=24453 WHERE `Id`=14201 AND `PrevQuestId`=0; -- A Thousand Stories in the Sand needs 24453 Private Chat
UPDATE `quest_template` SET `PrevQuestId`=24453 WHERE `Id`=14202 AND `PrevQuestId`=0; -- Survey the Lakeshore needs 24453 Private Chat
UPDATE `quest_template` SET `PrevQuestId`=14189 WHERE `Id`=14213 AND `PrevQuestId`=0; -- Ten Pounds of Flesh needs 14189 Translation
UPDATE `quest_template` SET `PrevQuestId`=14213 WHERE `Id`=14217 AND `PrevQuestId`=0; -- Satyrical Offerings needs 14213 Ten Pounds of Flesh
UPDATE `quest_template` SET `PrevQuestId`=14189 WHERE `Id`=14219 AND `PrevQuestId`=0; -- To the Hilt! needs 14189 Translation
UPDATE `quest_template` SET `PrevQuestId`=14189 WHERE `Id`=14223 AND `PrevQuestId`=0; -- Peace of Mind needs 14189 Translation
UPDATE `quest_template` SET `PrevQuestId`=14340 WHERE `Id`=14249 AND `PrevQuestId`=0; -- Shear Will needs 14340 Dressed to Impress
UPDATE `quest_template` SET `PrevQuestId`=14340 WHERE `Id`=14250 AND `PrevQuestId`=0; -- Renewable Resource needs 14340 Dressed to Impress
UPDATE `quest_template` SET `PrevQuestId`=14189 WHERE `Id`=14255 AND `PrevQuestId`=0; -- Ethel Rethor needs 14189 Translation
UPDATE `quest_template` SET `PrevQuestId`=14391 WHERE `Id`=14261 AND `PrevQuestId`=0; -- Ice Cold needs 14391 Turning the Tables
UPDATE `quest_template` SET `PrevQuestId`=14258 WHERE `Id`=14262 AND `PrevQuestId`=0; -- To Gut a Fish needs 14258 Mortar the Point
UPDATE `quest_template` SET `PrevQuestId`=14340 WHERE `Id`=14263 AND `PrevQuestId`=0; -- Waste of Thyme needs 14340 Dressed to Impress
UPDATE `quest_template` SET `PrevQuestId`=14258 WHERE `Id`=14267 AND `PrevQuestId`=0; -- Investigating the Sea Shrine needs 14258 Mortar the Point
UPDATE `quest_template` SET `PrevQuestId`=14391 WHERE `Id`=14297 AND `PrevQuestId`=0; -- Pro-liberation needs 14391 Turning the Tables
UPDATE `quest_template` SET `PrevQuestId`=14296 WHERE `Id`=14300 AND `PrevQuestId`=0; -- The Trial of Fire needs 14296 Watch Your Step
UPDATE `quest_template` SET `PrevQuestId`=14305 WHERE `Id`=14311 AND `PrevQuestId`=0; -- Taking Part needs 14305 A Time to Reap
UPDATE `quest_template` SET `PrevQuestId`=14311 WHERE `Id`=14312 AND `PrevQuestId`=0; -- An Introduction Is In Order needs 14311 Taking Part
UPDATE `quest_template` SET `PrevQuestId`=14312 WHERE `Id`=14316 AND `PrevQuestId`=0; -- Cenarion Property needs 14312 An Introduction Is In Order
UPDATE `quest_template` SET `PrevQuestId`=14328 WHERE `Id`=14330 AND `PrevQuestId`=0; -- Behind Closed Doors needs 14328 Three Princes
UPDATE `quest_template` SET `PrevQuestId`=14328 WHERE `Id`=14333 AND `PrevQuestId`=0; -- While You're Here needs 14328 Three Princes
UPDATE `quest_template` SET `PrevQuestId`=14325 WHERE `Id`=14337 AND `PrevQuestId`=0; -- Shadowprey Village needs 14325 Will Work For Food
UPDATE `quest_template` SET `PrevQuestId`=14311 WHERE `Id`=14338 AND `PrevQuestId`=0; -- Ghost Walker Post needs 14311 Taking Part
UPDATE `quest_template` SET `PrevQuestId`=14358 WHERE `Id`=14359 AND `PrevQuestId`=0; -- Blessings From Above needs 14358 Ten Pounds of Flesh
UPDATE `quest_template` SET `PrevQuestId`=14354 WHERE `Id`=14361 AND `PrevQuestId`=0; -- Peace of Mind needs 14354 Elune's Gifts
UPDATE `quest_template` SET `PrevQuestId`=14354 WHERE `Id`=14365 AND `PrevQuestId`=0; -- Ethel Rethor needs 14354 Elune's Gifts
UPDATE `quest_template` SET `PrevQuestId`=14310 WHERE `Id`=14370 AND `PrevQuestId`=0; -- Mysterious Azsharite needs 14310 Segmentation Fault: Core Dumped
UPDATE `quest_template` SET `PrevQuestId`=14310 WHERE `Id`=14371 AND `PrevQuestId`=0; -- A Gigantic Snack needs 14310 Segmentation Fault: Core Dumped
UPDATE `quest_template` SET `PrevQuestId`=14327 WHERE `Id`=14372 AND `PrevQuestId`=0; -- Thargad's Camp needs 14327 My Word is My Bond
UPDATE `quest_template` SET `PrevQuestId`=14377 WHERE `Id`=14383 AND `PrevQuestId`=0; -- The Terrible Tinkers of the Ruined Reaches needs 14377 Befriending Giants
UPDATE `quest_template` SET `PrevQuestId`=14384 WHERE `Id`=14387 AND `PrevQuestId`=0; -- Lay of the Land needs 14384 Rerouted!
UPDATE `quest_template` SET `PrevQuestId`=14423 WHERE `Id`=14424 AND `PrevQuestId`=0; -- Need More Science needs 14423 Dozercism
UPDATE `quest_template` SET `PrevQuestId`=14431 WHERE `Id`=14432 AND `PrevQuestId`=0; -- A Pale Brew needs 14431 The Blackmaw Scar
UPDATE `quest_template` SET `PrevQuestId`=14431 WHERE `Id`=14433 AND `PrevQuestId`=0; -- Diplomacy by Another Means needs 14431 The Blackmaw Scar
UPDATE `quest_template` SET `PrevQuestId`=14322 WHERE `Id`=14442 AND `PrevQuestId`=0; -- My Favorite Subject needs 14322 Bad Science! Bad!
UPDATE `quest_template` SET `PrevQuestId`=14468 WHERE `Id`=14469 AND `PrevQuestId`=0; -- Hand-me-downs needs 14468 Another Warm Body
UPDATE `quest_template` SET `PrevQuestId`=14468 WHERE `Id`=14470 AND `PrevQuestId`=0; -- Military Breakthrough needs 14468 Another Warm Body
UPDATE `quest_template` SET `PrevQuestId`=14468 WHERE `Id`=14471 AND `PrevQuestId`=0; -- First Degree Mortar needs 14468 Another Warm Body
UPDATE `quest_template` SET `PrevQuestId`=24452 WHERE `Id`=14478 AND `PrevQuestId`=0; -- Operation Fishgut needs 24452 Profitability Scouting
UPDATE `quest_template` SET `PrevQuestId`=24448 WHERE `Id`=14480 AND `PrevQuestId`=0; -- Extermination needs 24448 Field Promotion
UPDATE `quest_template` SET `PrevQuestId`=24448 WHERE `Id`=14484 AND `PrevQuestId`=0; -- Head of the Snake needs 24448 Field Promotion
UPDATE `quest_template` SET `PrevQuestId`=24448 WHERE `Id`=14485 AND `PrevQuestId`=0; -- Ticker Required needs 24448 Field Promotion
UPDATE `quest_template` SET `PrevQuestId`=24448 WHERE `Id`=14486 AND `PrevQuestId`=0; -- Handling the Goods needs 24448 Field Promotion
UPDATE `quest_template` SET `PrevQuestId`=24448 WHERE `Id`=14487 AND `PrevQuestId`=0; -- Still Beating Heart needs 24448 Field Promotion
UPDATE `quest_template` SET `PrevQuestId`=14477 WHERE `Id`=24430 AND `PrevQuestId`=0; -- Blacken the Skies needs 14477 Push the Button!
UPDATE `quest_template` SET `PrevQuestId`=14479 WHERE `Id`=24436 AND `PrevQuestId`=0; -- Halo Drops needs 14479 There Are Many Like It
UPDATE `quest_template` SET `PrevQuestId`=24430 WHERE `Id`=24439 AND `PrevQuestId`=0; -- The Conquest of Azshara needs 24430 Blacken the Skies
UPDATE `quest_template` SET `PrevQuestId`=14472 WHERE `Id`=24452 AND `PrevQuestId`=0; -- Profitability Scouting needs 14472 In The Face!
UPDATE `quest_template` SET `PrevQuestId`=14388 WHERE `Id`=24458 AND `PrevQuestId`=0; -- A Hello to Arms needs 14388 Azsharite Experiment Number Two
UPDATE `quest_template` SET `PrevQuestId`=24439 WHERE `Id`=24463 AND `PrevQuestId`=0; -- Probing into Ashenvale needs 24439 The Conquest of Azshara
UPDATE `quest_template` SET `PrevQuestId`=14391 WHERE `Id`=24467 AND `PrevQuestId`=0; -- Fade to Black needs 14391 Turning the Tables
UPDATE `quest_template` SET `PrevQuestId`=14296 WHERE `Id`=24478 AND `PrevQuestId`=0; -- The Trial of Frost needs 14296 Watch Your Step
UPDATE `quest_template` SET `PrevQuestId`=14296 WHERE `Id`=24479 AND `PrevQuestId`=0; -- The Trial of Shadow needs 14296 Watch Your Step
UPDATE `quest_template` SET `PrevQuestId`=24529 WHERE `Id`=24543 AND `PrevQuestId`=0; -- A Family Divided needs 24529 Bad to Worse
UPDATE `quest_template` SET `PrevQuestId`=24591 WHERE `Id`=24618 AND `PrevQuestId`=0; -- Claim the Battle Scar needs 24591 Changing of the Gar'dul
UPDATE `quest_template` SET `PrevQuestId`=24653 WHERE `Id`=24633 AND `PrevQuestId`=0; -- Mahka's Plea needs 24653 Echoes of Agamaggan
UPDATE `quest_template` SET `PrevQuestId`=24591 WHERE `Id`=24634 AND `PrevQuestId`=0; -- Intelligence Warfare needs 24591 Changing of the Gar'dul
UPDATE `quest_template` SET `PrevQuestId`=24690 WHERE `Id`=24691 AND `PrevQuestId`=0; -- Peculiar Delicacies needs 24690 Blazerunner
UPDATE `quest_template` SET `PrevQuestId`=24693 WHERE `Id`=24698 AND `PrevQuestId`=0; -- Adventures in Archaeology needs 24693 Mossy Pile
UPDATE `quest_template` SET `PrevQuestId`=24693 WHERE `Id`=24700 AND `PrevQuestId`=0; -- Hard to Harvest needs 24693 Mossy Pile
UPDATE `quest_template` SET `PrevQuestId`=24693 WHERE `Id`=24701 AND `PrevQuestId`=0; -- Marshal's Refuse needs 24693 Mossy Pile
UPDATE `quest_template` SET `PrevQuestId`=24703 WHERE `Id`=24704 AND `PrevQuestId`=0; -- The Evil Dragons of Un'Goro Crater needs 24703 An Important Lesson
UPDATE `quest_template` SET `PrevQuestId`=24703 WHERE `Id`=24705 AND `PrevQuestId`=0; -- Damsels Were Made to be Saved needs 24703 An Important Lesson
UPDATE `quest_template` SET `PrevQuestId`=24706 WHERE `Id`=24707 AND `PrevQuestId`=0; -- The Ballad of Maximillian needs 24706 The Spirits of Golakka Hot Springs
UPDATE `quest_template` SET `PrevQuestId`=24701 WHERE `Id`=24714 AND `PrevQuestId`=0; -- Chasing A-Me 01 needs 24701 Marshal's Refuse
UPDATE `quest_template` SET `PrevQuestId`=24701 WHERE `Id`=24717 AND `PrevQuestId`=0; -- The Apes of Un'Goro needs 24701 Marshal's Refuse
UPDATE `quest_template` SET `PrevQuestId`=24717 WHERE `Id`=24722 AND `PrevQuestId`=0; -- The Northern Pylon needs 24717 The Apes of Un'Goro
UPDATE `quest_template` SET `PrevQuestId`=24695 WHERE `Id`=24724 AND `PrevQuestId`=0; -- Crystal Restore needs 24695 Ever Watching From Above
UPDATE `quest_template` SET `PrevQuestId`=24695 WHERE `Id`=24725 AND `PrevQuestId`=0; -- Crystal Charge needs 24695 Ever Watching From Above
UPDATE `quest_template` SET `PrevQuestId`=24695 WHERE `Id`=24726 AND `PrevQuestId`=0; -- Crystal Force needs 24695 Ever Watching From Above
UPDATE `quest_template` SET `PrevQuestId`=24695 WHERE `Id`=24727 AND `PrevQuestId`=0; -- Crystal Spire needs 24695 Ever Watching From Above
UPDATE `quest_template` SET `PrevQuestId`=24695 WHERE `Id`=24728 AND `PrevQuestId`=0; -- Crystal Ward needs 24695 Ever Watching From Above
UPDATE `quest_template` SET `PrevQuestId`=24695 WHERE `Id`=24729 AND `PrevQuestId`=0; -- Crystal Yield needs 24695 Ever Watching From Above
UPDATE `quest_template` SET `PrevQuestId`=24734 WHERE `Id`=24735 AND `PrevQuestId`=0; -- A Little Help From My Friends needs 24734 Lost!
UPDATE `quest_template` SET `PrevQuestId`=24693 WHERE `Id`=24737 AND `PrevQuestId`=0; -- Super Sticky needs 24693 Mossy Pile
UPDATE `quest_template` SET `PrevQuestId`=24953 WHERE `Id`=24905 AND `PrevQuestId`=0; -- Returning a Favor needs 24953 Just Trying to Kill Some Bugs
UPDATE `quest_template` SET `PrevQuestId`=27902 WHERE `Id`=24913 AND `PrevQuestId`=0; -- Remember the Light needs 27902 The Purespring
UPDATE `quest_template` SET `PrevQuestId`=24549 WHERE `Id`=24914 AND `PrevQuestId`=0; -- Personal Property needs 24549 Shadowmourne...
UPDATE `quest_template` SET `PrevQuestId`=24947 WHERE `Id`=24927 AND `PrevQuestId`=0; -- Dead Man's Chest needs 24947 Momentum
UPDATE `quest_template` SET `PrevQuestId`=24932 WHERE `Id`=24931 AND `PrevQuestId`=0; -- Gazer Tag needs 24932 Cutting Losses
UPDATE `quest_template` SET `PrevQuestId`=25103 WHERE `Id`=24932 AND `PrevQuestId`=0; -- Cutting Losses needs 25103 Bootlegger Outpost
UPDATE `quest_template` SET `PrevQuestId`=24955 WHERE `Id`=24957 AND `PrevQuestId`=0; -- Get The Centipaarty Started needs 24955 Un-Chartered
UPDATE `quest_template` SET `PrevQuestId`=24643 WHERE `Id`=25037 AND `PrevQuestId`=0; -- Crab Fishin' needs 24643 More Than Expected
UPDATE `quest_template` SET `PrevQuestId`=25027 WHERE `Id`=25044 AND `PrevQuestId`=0; -- Diplomacy By Another Means needs 25027 You Flicked a Fine Vine to Leaf Me
UPDATE `quest_template` SET `PrevQuestId`=25050 WHERE `Id`=25052 AND `PrevQuestId`=0; -- Dead Man's Chest needs 25050 Rocket Rescue
UPDATE `quest_template` SET `PrevQuestId`=25050 WHERE `Id`=25054 AND `PrevQuestId`=0; -- Lootin' Plunder needs 25050 Rocket Rescue
UPDATE `quest_template` SET `PrevQuestId`=24953 WHERE `Id`=25060 AND `PrevQuestId`=0; -- Define "Crazy" needs 24953 Just Trying to Kill Some Bugs
UPDATE `quest_template` SET `PrevQuestId`=24953 WHERE `Id`=25061 AND `PrevQuestId`=0; -- Land's End needs 24953 Just Trying to Kill Some Bugs
UPDATE `quest_template` SET `PrevQuestId`=24953 WHERE `Id`=25062 AND `PrevQuestId`=0; -- What We Came For needs 24953 Just Trying to Kill Some Bugs
UPDATE `quest_template` SET `PrevQuestId`=25017 WHERE `Id`=25068 AND `PrevQuestId`=0; -- The Crumbling Past needs 25017 Ancient Obstacles
UPDATE `quest_template` SET `PrevQuestId`=25017 WHERE `Id`=25069 AND `PrevQuestId`=0; -- The Secrets of Uldum needs 25017 Ancient Obstacles
UPDATE `quest_template` SET `PrevQuestId`=25057 WHERE `Id`=25074 AND `PrevQuestId`=0; -- Meet Me at Triumph needs 25057 Clap 'Em In Irons
UPDATE `quest_template` SET `PrevQuestId`=25082 WHERE `Id`=25086 AND `PrevQuestId`=0; -- Firestone Point needs 25082 Working the Bugs Out
UPDATE `quest_template` SET `PrevQuestId`=25081 WHERE `Id`=25087 AND `PrevQuestId`=0; -- Report to Twinbraid needs 25081 Claim the Battlescar
UPDATE `quest_template` SET `PrevQuestId`=25104 WHERE `Id`=25106 AND `PrevQuestId`=0; -- Hands Off Me Dig! needs 25104 Digsite Status
UPDATE `quest_template` SET `PrevQuestId`=25070 WHERE `Id`=25107 AND `PrevQuestId`=0; -- The Grand Tablet needs 25070 What Lies Within
UPDATE `quest_template` SET `PrevQuestId`=25104 WHERE `Id`=25108 AND `PrevQuestId`=0; -- Feegly the Exiled needs 25104 Digsite Status
UPDATE `quest_template` SET `PrevQuestId`=25174 WHERE `Id`=25183 AND `PrevQuestId`=0; -- ...And Bury the Rest needs 25174 Twinbraid Needs to Know
UPDATE `quest_template` SET `PrevQuestId`=25403 WHERE `Id`=25208 AND `PrevQuestId`=0; -- Tell Silvia needs 25403 Ogre Abduction
UPDATE `quest_template` SET `PrevQuestId`=25230 WHERE `Id`=25237 AND `PrevQuestId`=0; -- Tears of Stone needs 25230 More Than Illness
UPDATE `quest_template` SET `PrevQuestId`=25230 WHERE `Id`=25241 AND `PrevQuestId`=0; -- The Land, Corrupted needs 25230 More Than Illness
UPDATE `quest_template` SET `PrevQuestId`=24747 WHERE `Id`=25292 AND `PrevQuestId`=0; -- Next of Kin needs 24747 Sabotage!
UPDATE `quest_template` SET `PrevQuestId`=25344 WHERE `Id`=25329 AND `PrevQuestId`=0; -- Might of the Stonemaul needs 25344 Ogre Abduction
UPDATE `quest_template` SET `PrevQuestId`=25338 WHERE `Id`=25361 AND `PrevQuestId`=0; -- A New Cloak's Sheen needs 25338 Treant Muisek
UPDATE `quest_template` SET `PrevQuestId`=25363 WHERE `Id`=25364 AND `PrevQuestId`=0; -- Alpha Strike needs 25363 War on the Woodpaw
UPDATE `quest_template` SET `PrevQuestId`=25366 WHERE `Id`=25367 AND `PrevQuestId`=0; -- Zukk'ash Infestation needs 25366 The Battle Plans
UPDATE `quest_template` SET `PrevQuestId`=25427 WHERE `Id`=25369 AND `PrevQuestId`=0; -- Stinglasher needs 25427 Alpha Strike
UPDATE `quest_template` SET `PrevQuestId`=25373 WHERE `Id`=25374 AND `PrevQuestId`=0; -- Sasquatch Sighting needs 25373 The Hilltop Threat
UPDATE `quest_template` SET `PrevQuestId`=25373 WHERE `Id`=25375 AND `PrevQuestId`=0; -- Taming The Tamers needs 25373 The Hilltop Threat
UPDATE `quest_template` SET `PrevQuestId`=25394 WHERE `Id`=25396 AND `PrevQuestId`=0; -- Tears of Stone needs 25394 More Than Illness
UPDATE `quest_template` SET `PrevQuestId`=25394 WHERE `Id`=25397 AND `PrevQuestId`=0; -- The Land, Corrupted needs 25394 More Than Illness
UPDATE `quest_template` SET `PrevQuestId`=25427 WHERE `Id`=25429 AND `PrevQuestId`=0; -- Zukk'ash Infestation needs 25427 Alpha Strike
UPDATE `quest_template` SET `PrevQuestId`=25427 WHERE `Id`=25431 AND `PrevQuestId`=0; -- Stinglasher needs 25427 Alpha Strike
UPDATE `quest_template` SET `PrevQuestId`=25432 WHERE `Id`=25433 AND `PrevQuestId`=0; -- Sasquatch Sighting needs 25432 It's Not "Ogre" Yet
UPDATE `quest_template` SET `PrevQuestId`=25432 WHERE `Id`=25434 AND `PrevQuestId`=0; -- Taming The Tamers needs 25432 It's Not "Ogre" Yet
UPDATE `quest_template` SET `PrevQuestId`=25411 WHERE `Id`=25443 AND `PrevQuestId`=0; -- The Name Never Spoken needs 25411 A New Master
UPDATE `quest_template` SET `PrevQuestId`=25449 WHERE `Id`=25451 AND `PrevQuestId`=0; -- Pristine Yeti Hide needs 25449 The Mark of Quality
UPDATE `quest_template` SET `PrevQuestId`=25452 WHERE `Id`=25454 AND `PrevQuestId`=0; -- Perfect Yeti Hide needs 25452 The Mark of Quality
UPDATE `quest_template` SET `PrevQuestId`=25458 WHERE `Id`=25463 AND `PrevQuestId`=0; -- Report to Silvia needs 25458 General Skessesh
UPDATE `quest_template` SET `PrevQuestId`=25410 WHERE `Id`=25468 AND `PrevQuestId`=0; -- Forces of Nature: Faerie Dragons needs 25410 Forces of Nature: Treants
UPDATE `quest_template` SET `PrevQuestId`=25488 WHERE `Id`=25517 AND `PrevQuestId`=0; -- Bar Fight! needs 25488 Two If By Boat
UPDATE `quest_template` SET `PrevQuestId`=25489 WHERE `Id`=25518 AND `PrevQuestId`=0; -- Bar Fight! needs 25489 Two If By Boat
UPDATE `quest_template` SET `PrevQuestId`=25521 WHERE `Id`=25522 AND `PrevQuestId`=0; -- Gargantapid needs 25521 I'm With Scorpid
UPDATE `quest_template` SET `PrevQuestId`=25504 WHERE `Id`=25524 AND `PrevQuestId`=0; -- In the Outhouse needs 25504 Do Me a Favor?
UPDATE `quest_template` SET `PrevQuestId`=25505 WHERE `Id`=25526 AND `PrevQuestId`=0; -- In the Outhouse needs 25505 Do Me a Favor?
UPDATE `quest_template` SET `PrevQuestId`=25420 WHERE `Id`=25566 AND `PrevQuestId`=0; -- The Secrets of Uldum needs 25420 Ancient Obstacles
UPDATE `quest_template` SET `PrevQuestId`=25996 WHERE `Id`=25592 AND `PrevQuestId`=0; -- Deep Attraction needs 25996 Waking the Beast
UPDATE `quest_template` SET `PrevQuestId`=25996 WHERE `Id`=25593 AND `PrevQuestId`=0; -- Shelled Salvation needs 25996 Waking the Beast
UPDATE `quest_template` SET `PrevQuestId`=25996 WHERE `Id`=25594 AND `PrevQuestId`=0; -- Crafty Crabs needs 25996 Waking the Beast
UPDATE `quest_template` SET `PrevQuestId`=25996 WHERE `Id`=25595 AND `PrevQuestId`=0; -- Something Edible needs 25996 Waking the Beast
UPDATE `quest_template` SET `PrevQuestId`=25368 WHERE `Id`=25645 AND `PrevQuestId`=0; -- Return to Sage Palerunner needs 25368 Verinias the Twisted
UPDATE `quest_template` SET `PrevQuestId`=25627 WHERE `Id`=25660 AND `PrevQuestId`=0; -- Haunted needs 25627 Two-Tusk Takedown
UPDATE `quest_template` SET `PrevQuestId`=25674 WHERE `Id`=25675 AND `PrevQuestId`=0; -- Ogre Combat needs 25674 Futile Pride
UPDATE `quest_template` SET `PrevQuestId`=25684 WHERE `Id`=25690 AND `PrevQuestId`=0; -- A Bloodmage's Gotta Eat Too needs 25684 Attune the Bloodstone
UPDATE `quest_template` SET `PrevQuestId`=25689 WHERE `Id`=25691 AND `PrevQuestId`=0; -- The Charred Granite of the Dark Portal needs 25689 Time is Short
UPDATE `quest_template` SET `PrevQuestId`=25689 WHERE `Id`=25692 AND `PrevQuestId`=0; -- The Vile Blood of Demons needs 25689 Time is Short
UPDATE `quest_template` SET `PrevQuestId`=25695 WHERE `Id`=25696 AND `PrevQuestId`=0; -- The Sunveil Excursion needs 25695 Watching Our Back
UPDATE `quest_template` SET `PrevQuestId`=25693 WHERE `Id`=25697 AND `PrevQuestId`=0; -- The Amulet of Allistarj needs 25693 Enhancing the Stone
UPDATE `quest_template` SET `PrevQuestId`=25693 WHERE `Id`=25698 AND `PrevQuestId`=0; -- The Amulet of Sevine needs 25693 Enhancing the Stone
UPDATE `quest_template` SET `PrevQuestId`=25693 WHERE `Id`=25699 AND `PrevQuestId`=0; -- The Amulet of Grol needs 25693 Enhancing the Stone
UPDATE `quest_template` SET `PrevQuestId`=25703 WHERE `Id`=25705 AND `PrevQuestId`=0; -- False Idols needs 25703 Atrocities
UPDATE `quest_template` SET `PrevQuestId`=25703 WHERE `Id`=25706 AND `PrevQuestId`=0; -- Neptool's Revenge needs 25703 Atrocities
UPDATE `quest_template` SET `PrevQuestId`=25703 WHERE `Id`=25707 AND `PrevQuestId`=0; -- The Future of the Rockpool needs 25703 Atrocities
UPDATE `quest_template` SET `PrevQuestId`=25715 WHERE `Id`=25708 AND `PrevQuestId`=0; -- Our Fallen Friends needs 25715 A Closer Look
UPDATE `quest_template` SET `PrevQuestId`=25715 WHERE `Id`=25709 AND `PrevQuestId`=0; -- Curtail the Darktail needs 25715 A Closer Look
UPDATE `quest_template` SET `PrevQuestId`=25710 WHERE `Id`=25712 AND `PrevQuestId`=0; -- Nethergarde Reigns needs 25710 Minor Distractions
UPDATE `quest_template` SET `PrevQuestId`=25710 WHERE `Id`=25713 AND `PrevQuestId`=0; -- Remove Their Arms needs 25710 Minor Distractions
UPDATE `quest_template` SET `PrevQuestId`=25726 WHERE `Id`=25736 AND `PrevQuestId`=0; -- The Floodsurge Core needs 25726 A Dumpy Job
UPDATE `quest_template` SET `PrevQuestId`=25744 WHERE `Id`=25762 AND `PrevQuestId`=0; -- The Ancient Brazier needs 25744 Negotiations
UPDATE `quest_template` SET `PrevQuestId`=25790 WHERE `Id`=25796 AND `PrevQuestId`=0; -- Eminent Domain needs 25790 Back to Crazzle
UPDATE `quest_template` SET `PrevQuestId`=25791 WHERE `Id`=25797 AND `PrevQuestId`=0; -- Eminent Domain needs 25791 Back to Riznek
UPDATE `quest_template` SET `PrevQuestId`=25790 WHERE `Id`=25798 AND `PrevQuestId`=0; -- Defend the Drill needs 25790 Back to Crazzle
UPDATE `quest_template` SET `PrevQuestId`=25791 WHERE `Id`=25799 AND `PrevQuestId`=0; -- Defend the Drill needs 25791 Back to Riznek
UPDATE `quest_template` SET `PrevQuestId`=25800 WHERE `Id`=25801 AND `PrevQuestId`=0; -- Claws from the Deep needs 25800 When Life Gives You Crabs
UPDATE `quest_template` SET `PrevQuestId`=25800 WHERE `Id`=25802 AND `PrevQuestId`=0; -- Reclaiming Goods needs 25800 When Life Gives You Crabs
UPDATE `quest_template` SET `PrevQuestId`=25839 WHERE `Id`=25841 AND `PrevQuestId`=0; -- Strike From Above needs 25839 The Ultrasafe Personnel Launcher
UPDATE `quest_template` SET `PrevQuestId`=25865 WHERE `Id`=25866 AND `PrevQuestId`=0; -- Dark Iron Trappers needs 25865 The Mosshide Job
UPDATE `quest_template` SET `PrevQuestId`=25865 WHERE `Id`=25867 AND `PrevQuestId`=0; -- Gnoll Escape needs 25865 The Mosshide Job
UPDATE `quest_template` SET `PrevQuestId`=25835 WHERE `Id`=25871 AND `PrevQuestId`=0; -- Save the Sentinel needs 25835 Free Freewind Post
UPDATE `quest_template` SET `PrevQuestId`=25836 WHERE `Id`=25872 AND `PrevQuestId`=0; -- The Brave and the Bold needs 25836 Free Freewind Post
UPDATE `quest_template` SET `PrevQuestId`=25835 WHERE `Id`=25873 AND `PrevQuestId`=0; -- Horn of the Traitor needs 25835 Free Freewind Post
UPDATE `quest_template` SET `PrevQuestId`=25836 WHERE `Id`=25874 AND `PrevQuestId`=0; -- Horn of the Traitor needs 25836 Free Freewind Post
UPDATE `quest_template` SET `PrevQuestId`=25926 WHERE `Id`=25939 AND `PrevQuestId`=0; -- For Peat's Sake needs 25926 Mired in Hatred
UPDATE `quest_template` SET `PrevQuestId`=25958 WHERE `Id`=25960 AND `PrevQuestId`=0; -- Not Entirely Unprepared needs 25958 Looking Forward
UPDATE `quest_template` SET `PrevQuestId`=25958 WHERE `Id`=25962 AND `PrevQuestId`=0; -- Properly Inspired needs 25958 Looking Forward
UPDATE `quest_template` SET `PrevQuestId`=25963 WHERE `Id`=25964 AND `PrevQuestId`=0; -- Fallen But Not Forgotten needs 25963 Swift Action
UPDATE `quest_template` SET `PrevQuestId`=25968 WHERE `Id`=25969 AND `PrevQuestId`=0; -- Hostile Waters needs 25968 Desperate Plan
UPDATE `quest_template` SET `PrevQuestId`=25968 WHERE `Id`=25970 AND `PrevQuestId`=0; -- Come Prepared needs 25968 Desperate Plan
UPDATE `quest_template` SET `PrevQuestId`=25968 WHERE `Id`=25971 AND `PrevQuestId`=0; -- Unfurling Plan needs 25968 Desperate Plan
UPDATE `quest_template` SET `PrevQuestId`=26092 WHERE `Id`=25974 AND `PrevQuestId`=0; -- Sira'kess Slaying needs 26092 Orako's Report
UPDATE `quest_template` SET `PrevQuestId`=26092 WHERE `Id`=25976 AND `PrevQuestId`=0; -- Treasure Reclamation needs 26092 Orako's Report
UPDATE `quest_template` SET `PrevQuestId`=26092 WHERE `Id`=25980 AND `PrevQuestId`=0; -- A Standard Day for Azrajar needs 26092 Orako's Report
UPDATE `quest_template` SET `PrevQuestId`=26092 WHERE `Id`=25982 AND `PrevQuestId`=0; -- Those Aren't Masks needs 26092 Orako's Report
UPDATE `quest_template` SET `PrevQuestId`=25991 WHERE `Id`=25992 AND `PrevQuestId`=0; -- Hopelessly Gearless needs 25991 We Are Not Alone
UPDATE `quest_template` SET `PrevQuestId`=25991 WHERE `Id`=25994 AND `PrevQuestId`=0; -- Still Valuable needs 25991 We Are Not Alone
UPDATE `quest_template` SET `PrevQuestId`=25999 WHERE `Id`=26003 AND `PrevQuestId`=0; -- Lessons from the Lost Isles needs 25999 Barrier to Entry
UPDATE `quest_template` SET `PrevQuestId`=26004 WHERE `Id`=26011 AND `PrevQuestId`=0; -- Enemy of the Horde: Marshal Paltrow needs 26004 Krom'gar Fortress
UPDATE `quest_template` SET `PrevQuestId`=26022 WHERE `Id`=26023 AND `PrevQuestId`=0; -- The Forsaken Trollbane needs 26022 First Blood
UPDATE `quest_template` SET `PrevQuestId`=26022 WHERE `Id`=26025 AND `PrevQuestId`=0; -- The Traitor Orc needs 26022 First Blood
UPDATE `quest_template` SET `PrevQuestId`=26004 WHERE `Id`=26026 AND `PrevQuestId`=0; -- Dream of a Better Tomorrow needs 26004 Krom'gar Fortress
UPDATE `quest_template` SET `PrevQuestId`=26027 WHERE `Id`=26029 AND `PrevQuestId`=0; -- The Real Threat needs 26027 Call to Arms
UPDATE `quest_template` SET `PrevQuestId`=26004 WHERE `Id`=26043 AND `PrevQuestId`=0; -- BEWARE OF CRAGJAW! needs 26004 Krom'gar Fortress
UPDATE `quest_template` SET `PrevQuestId`=25988 WHERE `Id`=26057 AND `PrevQuestId`=0; -- The Wavespeaker needs 25988 Put It On
UPDATE `quest_template` SET `PrevQuestId`=26059 WHERE `Id`=26064 AND `PrevQuestId`=0; -- Fight On Their Stomachs needs 26059 Eyes and Ears: Malaka'jin
UPDATE `quest_template` SET `PrevQuestId`=25987 WHERE `Id`=26072 AND `PrevQuestId`=0; -- Into the Totem needs 25987 Put It On
UPDATE `quest_template` SET `PrevQuestId`=26081 WHERE `Id`=26083 AND `PrevQuestId`=0; -- Hello Lolo needs 26081 Alina's Reward
UPDATE `quest_template` SET `PrevQuestId`=26126 WHERE `Id`=26086 AND `PrevQuestId`=0; -- Orako needs 26126 The Perfect Fuel
UPDATE `quest_template` SET `PrevQuestId`=26087 WHERE `Id`=26088 AND `PrevQuestId`=0; -- Here Fishie Fishie needs 26087 "Glow-Juice"
UPDATE `quest_template` SET `PrevQuestId`=26087 WHERE `Id`=26089 AND `PrevQuestId`=0; -- Die Fishman Die needs 26087 "Glow-Juice"
UPDATE `quest_template` SET `PrevQuestId`=26087 WHERE `Id`=26090 AND `PrevQuestId`=0; -- I Brought You This Egg needs 26087 "Glow-Juice"
UPDATE `quest_template` SET `PrevQuestId`=26114 WHERE `Id`=26116 AND `PrevQuestId`=0; -- Kinelory Strikes needs 26114 Quae Trusts You
UPDATE `quest_template` SET `PrevQuestId`=26221 WHERE `Id`=26122 AND `PrevQuestId`=0; -- Environmental Awareness needs 26221 Full Circle
UPDATE `quest_template` SET `PrevQuestId`=26111 WHERE `Id`=26133 AND `PrevQuestId`=0; -- Fiends from the Netherworld needs 26111 ... It Will Come
UPDATE `quest_template` SET `PrevQuestId`=26115 WHERE `Id`=26134 AND `PrevQuestId`=0; -- Nothing Left for You Here needs 26115 To Be Horde...
UPDATE `quest_template` SET `PrevQuestId`=25973 WHERE `Id`=26135 AND `PrevQuestId`=0; -- Visions of the Past: Rise from the Deep needs 25973 Welcome News
UPDATE `quest_template` SET `PrevQuestId`=26140 WHERE `Id`=26144 AND `PrevQuestId`=0; -- Prisoners needs 26140 Communing with the Ancient
UPDATE `quest_template` SET `PrevQuestId`=26146 WHERE `Id`=26147 AND `PrevQuestId`=0; -- Bigger and Uglier needs 26146 In Defense of the King's Lands
UPDATE `quest_template` SET `PrevQuestId`=26140 WHERE `Id`=26149 AND `PrevQuestId`=0; -- Prisoners needs 26140 Communing with the Ancient
UPDATE `quest_template` SET `PrevQuestId`=26158 WHERE `Id`=26159 AND `PrevQuestId`=0; -- The First Step needs 26158 Attune the Bloodstone
UPDATE `quest_template` SET `PrevQuestId`=26163 WHERE `Id`=26164 AND `PrevQuestId`=0; -- The Charred Granite of the Dark Portal needs 26163 Time is Short
UPDATE `quest_template` SET `PrevQuestId`=26163 WHERE `Id`=26165 AND `PrevQuestId`=0; -- The Vile Blood of Demons needs 26163 Time is Short
UPDATE `quest_template` SET `PrevQuestId`=26160 WHERE `Id`=26167 AND `PrevQuestId`=0; -- The Amulet of Allistarj needs 26160 Blood Ritual
UPDATE `quest_template` SET `PrevQuestId`=26160 WHERE `Id`=26168 AND `PrevQuestId`=0; -- The Amulet of Sevine needs 26160 Blood Ritual
UPDATE `quest_template` SET `PrevQuestId`=26160 WHERE `Id`=26169 AND `PrevQuestId`=0; -- The Amulet of Grol needs 26160 Blood Ritual
UPDATE `quest_template` SET `PrevQuestId`=26162 WHERE `Id`=26170 AND `PrevQuestId`=0; -- The Final Ritual needs 26162 The Altar of Storms
UPDATE `quest_template` SET `PrevQuestId`=26158 WHERE `Id`=26172 AND `PrevQuestId`=0; -- A Bloodmage's Gotta Eat Too needs 26158 Attune the Bloodstone
UPDATE `quest_template` SET `PrevQuestId`=26174 WHERE `Id`=26175 AND `PrevQuestId`=0; -- Surwich needs 26174 Watching Our Back
UPDATE `quest_template` SET `PrevQuestId`=26143 WHERE `Id`=26182 AND `PrevQuestId`=0; -- Back to the Tenebrous Cavern needs 26143 All that Rises
UPDATE `quest_template` SET `PrevQuestId`=26182 WHERE `Id`=26194 AND `PrevQuestId`=0; -- Defending the Rift needs 26182 Back to the Tenebrous Cavern
UPDATE `quest_template` SET `PrevQuestId`=26006 WHERE `Id`=26221 AND `PrevQuestId`=0; -- Full Circle needs 26006 A Breath of Fresh Air
UPDATE `quest_template` SET `PrevQuestId`=26236 WHERE `Id`=26252 AND `PrevQuestId`=0; -- Heart of the Watcher needs 26236 Shakedown at the Saldean's
UPDATE `quest_template` SET `PrevQuestId`=26263 WHERE `Id`=26267 AND `PrevQuestId`=0; -- Skulk Rock Clean-Up needs 26263 Thornar Thunderclash
UPDATE `quest_template` SET `PrevQuestId`=26263 WHERE `Id`=26268 AND `PrevQuestId`=0; -- Skulk Rock Supplies needs 26263 Thornar Thunderclash
UPDATE `quest_template` SET `PrevQuestId`=583 WHERE `Id`=26269 AND `PrevQuestId`=0; -- The Green Hills of Stranglethorn needs 583 Welcome to the Jungle
UPDATE `quest_template` SET `PrevQuestId`=26278 WHERE `Id`=26279 AND `PrevQuestId`=0; -- The Defense of Grom'gol: Ogre Oppression needs 26278 The Defense of Grom'gol: Raptor Risk
UPDATE `quest_template` SET `PrevQuestId`=26278 WHERE `Id`=26280 AND `PrevQuestId`=0; -- The Defense of Grom'gol: Murloc Menace needs 26278 The Defense of Grom'gol: Raptor Risk
UPDATE `quest_template` SET `PrevQuestId`=26263 WHERE `Id`=26283 AND `PrevQuestId`=0; -- Prime Slime needs 26263 Thornar Thunderclash
UPDATE `quest_template` SET `PrevQuestId`=26292 WHERE `Id`=26296 AND `PrevQuestId`=0; -- Evidence Collection needs 26292 To Moonbrook!
UPDATE `quest_template` SET `PrevQuestId`=26280 WHERE `Id`=26298 AND `PrevQuestId`=0; -- Hunt for Yenniku needs 26280 The Defense of Grom'gol: Murloc Menace
UPDATE `quest_template` SET `PrevQuestId`=26299 WHERE `Id`=26300 AND `PrevQuestId`=0; -- Nezzliok Will Know needs 26299 Headhunting
UPDATE `quest_template` SET `PrevQuestId`=26300 WHERE `Id`=26301 AND `PrevQuestId`=0; -- Speaking with Nezzliok needs 26300 Nezzliok Will Know
UPDATE `quest_template` SET `PrevQuestId`=26359 WHERE `Id`=26304 AND `PrevQuestId`=0; -- Nighttime in the Jungle needs 26359 See Raptor
UPDATE `quest_template` SET `PrevQuestId`=26323 WHERE `Id`=26325 AND `PrevQuestId`=0; -- A Nose for This Sort of Thing needs 26323 Favored Skull
UPDATE `quest_template` SET `PrevQuestId`=26332 WHERE `Id`=26334 AND `PrevQuestId`=0; -- Bloodlord Mandokir needs 26332 Skullsplitter Mojo
UPDATE `quest_template` SET `PrevQuestId`=26324 WHERE `Id`=26335 AND `PrevQuestId`=0; -- Ready the Navy needs 26324 Where Is My Warfleet?
UPDATE `quest_template` SET `PrevQuestId`=26299 WHERE `Id`=26338 AND `PrevQuestId`=0; -- Population Con-Troll needs 26299 Headhunting
UPDATE `quest_template` SET `PrevQuestId`=9457 WHERE `Id`=26340 AND `PrevQuestId`=0; -- The Hunt needs 9457 An Unusual Patron
UPDATE `quest_template` SET `PrevQuestId`=26042 WHERE `Id`=26346 AND `PrevQuestId`=0; -- Myzrael's Tale needs 26042 Breaking the Keystone
UPDATE `quest_template` SET `PrevQuestId`=26334 WHERE `Id`=26350 AND `PrevQuestId`=0; -- Priestess Hu'rala needs 26334 Bloodlord Mandokir
UPDATE `quest_template` SET `PrevQuestId`=26399 WHERE `Id`=26352 AND `PrevQuestId`=0; -- Cozzle's Plan needs 26399 The Mosh'Ogg Bounty
UPDATE `quest_template` SET `PrevQuestId`=26369 WHERE `Id`=26384 AND `PrevQuestId`=0; -- Darkcleric Marnal needs 26369 Hunt the Keeper
UPDATE `quest_template` SET `PrevQuestId`=24540 WHERE `Id`=26397 AND `PrevQuestId`=0; -- Walk With The Earth Mother needs 24540 War Dance
UPDATE `quest_template` SET `PrevQuestId`=25368 WHERE `Id`=26401 AND `PrevQuestId`=0; -- Return to Vestia needs 25368 Verinias the Twisted
UPDATE `quest_template` SET `PrevQuestId`=26399 WHERE `Id`=26403 AND `PrevQuestId`=0; -- Venture Company Mining needs 26399 The Mosh'Ogg Bounty
UPDATE `quest_template` SET `PrevQuestId`=26359 WHERE `Id`=26405 AND `PrevQuestId`=0; -- Zul'Mamwe Mambo needs 26359 See Raptor
UPDATE `quest_template` SET `PrevQuestId`=26433 WHERE `Id`=26434 AND `PrevQuestId`=0; -- Primal Reagents of Power needs 26433 The Holy Water of Clarity
UPDATE `quest_template` SET `PrevQuestId`=26451 WHERE `Id`=26452 AND `PrevQuestId`=0; -- Gurubashi Challenge needs 26451 Gurubashi Challenge: Free-For-All Arena Combat
UPDATE `quest_template` SET `PrevQuestId`=13623 WHERE `Id`=26463 AND `PrevQuestId`=0; -- Finding Teronis needs 13623 Delivery for Orendil
UPDATE `quest_template` SET `PrevQuestId`=26465 WHERE `Id`=26466 AND `PrevQuestId`=0; -- Ruuzel needs 26465 The Ancient Statuettes
UPDATE `quest_template` SET `PrevQuestId`=26468 WHERE `Id`=26469 AND `PrevQuestId`=0; -- Satyr Slaying! needs 26468 The Branch of Cenarius
UPDATE `quest_template` SET `PrevQuestId`=13792 WHERE `Id`=26472 AND `PrevQuestId`=0; -- Insane Druids needs 13792 The Shadewalker
UPDATE `quest_template` SET `PrevQuestId`=26474 WHERE `Id`=26475 AND `PrevQuestId`=0; -- Elune's Tear needs 26474 Orendil's Cure
UPDATE `quest_template` SET `PrevQuestId`=26475 WHERE `Id`=26476 AND `PrevQuestId`=0; -- Dryad Delivery needs 26475 Elune's Tear
UPDATE `quest_template` SET `PrevQuestId`=26483 WHERE `Id`=26490 AND `PrevQuestId`=0; -- Prime Slime needs 26483 Gan'dranda
UPDATE `quest_template` SET `PrevQuestId`=26483 WHERE `Id`=26491 AND `PrevQuestId`=0; -- Skulk Rock Clean-Up needs 26483 Gan'dranda
UPDATE `quest_template` SET `PrevQuestId`=26483 WHERE `Id`=26492 AND `PrevQuestId`=0; -- Skulk Rock Supplies needs 26483 Gan'dranda
UPDATE `quest_template` SET `PrevQuestId`=26493 WHERE `Id`=26494 AND `PrevQuestId`=0; -- Mixmaster Jasper needs 26493 There's Somebody Out There Who Wants It
UPDATE `quest_template` SET `PrevQuestId`=26493 WHERE `Id`=26495 AND `PrevQuestId`=0; -- Chabal needs 26493 There's Somebody Out There Who Wants It
UPDATE `quest_template` SET `PrevQuestId`=26497 WHERE `Id`=26498 AND `PrevQuestId`=0; -- Death to the Vilebranch needs 26497 Vilebranch Scum
UPDATE `quest_template` SET `PrevQuestId`=26510 WHERE `Id`=26513 AND `PrevQuestId`=0; -- Like a Fart in the Wind needs 26510 We Must Prepare!
UPDATE `quest_template` SET `PrevQuestId`=26515 WHERE `Id`=26517 AND `PrevQuestId`=0; -- Summit of Fate needs 26515 Ongo'longo's Revenge
UPDATE `quest_template` SET `PrevQuestId`=26512 WHERE `Id`=26519 AND `PrevQuestId`=0; -- He Who Controls the Ettins needs 26512 Tuning the Gnomecorder
UPDATE `quest_template` SET `PrevQuestId`=26517 WHERE `Id`=26525 AND `PrevQuestId`=0; -- Venomous Secrets needs 26517 Summit of Fate
UPDATE `quest_template` SET `PrevQuestId`=26517 WHERE `Id`=26526 AND `PrevQuestId`=0; -- Hunt the Keeper needs 26517 Summit of Fate
UPDATE `quest_template` SET `PrevQuestId`=26388 WHERE `Id`=26538 AND `PrevQuestId`=0; -- Emergency Aid needs 26388 Twilight Skies
UPDATE `quest_template` SET `PrevQuestId`=26587 WHERE `Id`=26560 AND `PrevQuestId`=0; -- Jorgensen needs 26587 Breaking Out is Hard to Do
UPDATE `quest_template` SET `PrevQuestId`=26560 WHERE `Id`=26561 AND `PrevQuestId`=0; -- Krakauer needs 26560 Jorgensen
UPDATE `quest_template` SET `PrevQuestId`=26561 WHERE `Id`=26562 AND `PrevQuestId`=0; -- And Last But Not Least... Danforth needs 26561 Krakauer
UPDATE `quest_template` SET `PrevQuestId`=26568 WHERE `Id`=26569 AND `PrevQuestId`=0; -- Surveying Equipment needs 26568 This Ain't My War
UPDATE `quest_template` SET `PrevQuestId`=26568 WHERE `Id`=26570 AND `PrevQuestId`=0; -- Render's Army needs 26568 This Ain't My War
UPDATE `quest_template` SET `PrevQuestId`=26568 WHERE `Id`=26586 AND `PrevQuestId`=0; -- In Search of Bravo Company needs 26568 This Ain't My War
UPDATE `quest_template` SET `PrevQuestId`=26433 WHERE `Id`=26592 AND `PrevQuestId`=0; -- Diffractory Chromascope needs 26433 The Holy Water of Clarity
UPDATE `quest_template` SET `PrevQuestId`=26595 WHERE `Id`=26609 AND `PrevQuestId`=0; -- The Bloodsail Buccaneers needs 26595 Kill-Collect
UPDATE `quest_template` SET `PrevQuestId`=26611 WHERE `Id`=26613 AND `PrevQuestId`=0; -- Up to Snuff needs 26611 The Baron Must Be Told
UPDATE `quest_template` SET `PrevQuestId`=26611 WHERE `Id`=26614 AND `PrevQuestId`=0; -- Keep An Eye Out needs 26611 The Baron Must Be Told
UPDATE `quest_template` SET `PrevQuestId`=26607 WHERE `Id`=26616 AND `PrevQuestId`=0; -- It's Never Over needs 26607 They Drew First Blood
UPDATE `quest_template` SET `PrevQuestId`=26618 WHERE `Id`=26627 AND `PrevQuestId`=0; -- The Hermit needs 26618 Wolves at Our Heels
UPDATE `quest_template` SET `PrevQuestId`=26631 WHERE `Id`=26634 AND `PrevQuestId`=0; -- The Bane of Many A Pirate needs 26631 Your First Day as a Pirate
UPDATE `quest_template` SET `PrevQuestId`=26631 WHERE `Id`=26635 AND `PrevQuestId`=0; -- Cannonball Swim needs 26631 Your First Day as a Pirate
UPDATE `quest_template` SET `PrevQuestId`=26616 WHERE `Id`=26636 AND `PrevQuestId`=0; -- Bravo Company Field Kit: Camouflage needs 26616 It's Never Over
UPDATE `quest_template` SET `PrevQuestId`=26616 WHERE `Id`=26637 AND `PrevQuestId`=0; -- Bravo Company Field Kit: Chloroform needs 26616 It's Never Over
UPDATE `quest_template` SET `PrevQuestId`=26616 WHERE `Id`=26638 AND `PrevQuestId`=0; -- Hunting the Hunters needs 26616 It's Never Over
UPDATE `quest_template` SET `PrevQuestId`=26618 WHERE `Id`=26645 AND `PrevQuestId`=0; -- The Night Watch needs 26618 Wolves at Our Heels
UPDATE `quest_template` SET `PrevQuestId`=26644 WHERE `Id`=26647 AND `PrevQuestId`=0; -- Ol' Blasty needs 26644 Attracting Attention
UPDATE `quest_template` SET `PrevQuestId`=26644 WHERE `Id`=26648 AND `PrevQuestId`=0; -- Our Mortal Enemies needs 26644 Attracting Attention
UPDATE `quest_template` SET `PrevQuestId`=26649 WHERE `Id`=26650 AND `PrevQuestId`=0; -- The Damsel's Luck needs 26649 Drive-By Piracy
UPDATE `quest_template` SET `PrevQuestId`=26650 WHERE `Id`=26662 AND `PrevQuestId`=0; -- The Brashtide Crew needs 26650 The Damsel's Luck
UPDATE `quest_template` SET `PrevQuestId`=26650 WHERE `Id`=26663 AND `PrevQuestId`=0; -- Sinking From Within needs 26650 The Damsel's Luck
UPDATE `quest_template` SET `PrevQuestId`=26650 WHERE `Id`=26664 AND `PrevQuestId`=0; -- Making Mutiny needs 26650 The Damsel's Luck
UPDATE `quest_template` SET `PrevQuestId`=26651 WHERE `Id`=26668 AND `PrevQuestId`=0; -- Detonation needs 26651 To Win a War, You Gotta Become War
UPDATE `quest_template` SET `PrevQuestId`=26618 WHERE `Id`=26683 AND `PrevQuestId`=0; -- Look To The Stars needs 26618 Wolves at Our Heels
UPDATE `quest_template` SET `PrevQuestId`=26668 WHERE `Id`=26692 AND `PrevQuestId`=0; -- Shadowhide Extinction needs 26668 Detonation
UPDATE `quest_template` SET `PrevQuestId`=26668 WHERE `Id`=26693 AND `PrevQuestId`=0; -- The Dark Tower needs 26668 Detonation
UPDATE `quest_template` SET `PrevQuestId`=26679 WHERE `Id`=26695 AND `PrevQuestId`=0; -- Prepare for Takeoff needs 26679 Return to Revilgaz
UPDATE `quest_template` SET `PrevQuestId`=26695 WHERE `Id`=26697 AND `PrevQuestId`=0; -- The Final Voyage of the Brashtide needs 26695 Prepare for Takeoff
UPDATE `quest_template` SET `PrevQuestId`=26679 WHERE `Id`=26698 AND `PrevQuestId`=0; -- Seeking Seahorn needs 26679 Return to Revilgaz
UPDATE `quest_template` SET `PrevQuestId`=26698 WHERE `Id`=26699 AND `PrevQuestId`=0; -- Turning the Brashtide needs 26698 Seeking Seahorn
UPDATE `quest_template` SET `PrevQuestId`=26698 WHERE `Id`=26700 AND `PrevQuestId`=0; -- The Damsel's (Bad) Luck needs 26698 Seeking Seahorn
UPDATE `quest_template` SET `PrevQuestId`=26694 WHERE `Id`=26708 AND `PrevQuestId`=0; -- AHHHHHHHHHHHH! AHHHHHHHHH!!! needs 26694 The Grand Magus Doane
UPDATE `quest_template` SET `PrevQuestId`=26720 WHERE `Id`=26723 AND `PrevQuestId`=0; -- The Fate of Morbent Fel needs 26720 A Curse We Cannot Lift
UPDATE `quest_template` SET `PrevQuestId`=26736 WHERE `Id`=26729 AND `PrevQuestId`=0; -- Water Elementals needs 26736 Spared from Madness
UPDATE `quest_template` SET `PrevQuestId`=26733 WHERE `Id`=26734 AND `PrevQuestId`=0; -- The Source of the Madness needs 26733 Control Sample
UPDATE `quest_template` SET `PrevQuestId`=26736 WHERE `Id`=26742 AND `PrevQuestId`=0; -- Bloodscalp Insight needs 26736 Spared from Madness
UPDATE `quest_template` SET `PrevQuestId`=26739 WHERE `Id`=26744 AND `PrevQuestId`=0; -- Deep Roots needs 26739 I Think She's Hungry
UPDATE `quest_template` SET `PrevQuestId`=26747 WHERE `Id`=26748 AND `PrevQuestId`=0; -- Bloodlord Mandokir needs 26747 A Physical Specimen
UPDATE `quest_template` SET `PrevQuestId`=26748 WHERE `Id`=26749 AND `PrevQuestId`=0; -- Priestess Thaalia needs 26748 Bloodlord Mandokir
UPDATE `quest_template` SET `PrevQuestId`=26746 WHERE `Id`=26751 AND `PrevQuestId`=0; -- Population Con-Troll needs 26746 A Nose for This Sort of Thing
UPDATE `quest_template` SET `PrevQuestId`=26760 WHERE `Id`=26778 AND `PrevQuestId`=0; -- The Cries of the Dead needs 26760 Cry For The Moon
UPDATE `quest_template` SET `PrevQuestId`=26773 WHERE `Id`=26779 AND `PrevQuestId`=0; -- Zul'Mamwe Mambo needs 26773 See Raptor
UPDATE `quest_template` SET `PrevQuestId`=26773 WHERE `Id`=26780 AND `PrevQuestId`=0; -- Nighttime in the Jungle needs 26773 See Raptor
UPDATE `quest_template` SET `PrevQuestId`=26622 WHERE `Id`=26788 AND `PrevQuestId`=0; -- Cementing Our Victory needs 26622 Death to Mor'ghor
UPDATE `quest_template` SET `PrevQuestId`=26817 WHERE `Id`=26815 AND `PrevQuestId`=0; -- Zanzil's Secret needs 26817 Perfectly Pure
UPDATE `quest_template` SET `PrevQuestId`=26815 WHERE `Id`=26816 AND `PrevQuestId`=0; -- Recipe for Disaster needs 26815 Zanzil's Secret
UPDATE `quest_template` SET `PrevQuestId`=26823 WHERE `Id`=26818 AND `PrevQuestId`=0; -- Plush Pelts needs 26823 Too Big For His Britches
UPDATE `quest_template` SET `PrevQuestId`=26823 WHERE `Id`=26819 AND `PrevQuestId`=0; -- Akiris by the Bundle needs 26823 Too Big For His Britches
UPDATE `quest_template` SET `PrevQuestId`=26823 WHERE `Id`=26820 AND `PrevQuestId`=0; -- If They're Just Going to Leave Them Lying Around... needs 26823 Too Big For His Britches
UPDATE `quest_template` SET `PrevQuestId`=26815 WHERE `Id`=26824 AND `PrevQuestId`=0; -- Results: Inconclusive needs 26815 Zanzil's Secret
UPDATE `quest_template` SET `PrevQuestId`=26844 WHERE `Id`=26845 AND `PrevQuestId`=0; -- Who's In Charge Here? needs 26844 Kobold and Kobolder
UPDATE `quest_template` SET `PrevQuestId`=26844 WHERE `Id`=26846 AND `PrevQuestId`=0; -- A Nasty Exploit needs 26844 Kobold and Kobolder
UPDATE `quest_template` SET `PrevQuestId`=26844 WHERE `Id`=26863 AND `PrevQuestId`=0; -- Filthy Paws needs 26844 Kobold and Kobolder
UPDATE `quest_template` SET `PrevQuestId`=26042 WHERE `Id`=26911 AND `PrevQuestId`=0; -- Myzrael's Tale needs 26042 Breaking the Keystone
UPDATE `quest_template` SET `PrevQuestId`=26927 WHERE `Id`=26929 AND `PrevQuestId`=0; -- A Load of Croc needs 26927 Suddenly, Murlocs!
UPDATE `quest_template` SET `PrevQuestId`=26927 WHERE `Id`=26932 AND `PrevQuestId`=0; -- Buzz Off needs 26927 Suddenly, Murlocs!
UPDATE `quest_template` SET `PrevQuestId`=26960 WHERE `Id`=26975 AND `PrevQuestId`=0; -- Rallying the Fleet needs 26960 My Son, the Prince
UPDATE `quest_template` SET `PrevQuestId`=26960 WHERE `Id`=26977 AND `PrevQuestId`=0; -- Twilight Investigation needs 26960 My Son, the Prince
UPDATE `quest_template` SET `PrevQuestId`=26936 WHERE `Id`=26979 AND `PrevQuestId`=0; -- Strange New Faces needs 26936 Lower the Boom
UPDATE `quest_template` SET `PrevQuestId`=25868 WHERE `Id`=26981 AND `PrevQuestId`=0; -- Whelgar's Retreat needs 25868 Yorla Darksnare
UPDATE `quest_template` SET `PrevQuestId`=26965 WHERE `Id`=26992 AND `PrevQuestId`=0; -- Agony Abounds needs 26965 The Warchief Cometh
UPDATE `quest_template` SET `PrevQuestId`=26965 WHERE `Id`=26995 AND `PrevQuestId`=0; -- Guts and Gore needs 26965 The Warchief Cometh
UPDATE `quest_template` SET `PrevQuestId`=27013 WHERE `Id`=27011 AND `PrevQuestId`=0; -- Redpine Thievery needs 27013 Too Close for Comfort
UPDATE `quest_template` SET `PrevQuestId`=27013 WHERE `Id`=27012 AND `PrevQuestId`=0; -- A Gnoll's Resolve needs 27013 Too Close for Comfort
UPDATE `quest_template` SET `PrevQuestId`=27016 WHERE `Id`=27036 AND `PrevQuestId`=0; -- Vyrin's Revenge needs 27016 The Joy of Boar Hunting
UPDATE `quest_template` SET `PrevQuestId`=27002 WHERE `Id`=27053 AND `PrevQuestId`=0; -- Gahrron's Withering Cauldron needs 27002 An Audience with the Highlord
UPDATE `quest_template` SET `PrevQuestId`=27074 WHERE `Id`=27075 AND `PrevQuestId`=0; -- Servants of Cho'gall needs 27074 Fight the Hammer
UPDATE `quest_template` SET `PrevQuestId`=27074 WHERE `Id`=27077 AND `PrevQuestId`=0; -- Clutching at Chaos needs 27074 Fight the Hammer
UPDATE `quest_template` SET `PrevQuestId`=26938 WHERE `Id`=27083 AND `PrevQuestId`=0; -- The Battle Resumes! needs 26938 Combat Training
UPDATE `quest_template` SET `PrevQuestId`=27083 WHERE `Id`=27084 AND `PrevQuestId`=0; -- The Farmers' Militia needs 27083 The Battle Resumes!
UPDATE `quest_template` SET `PrevQuestId`=27083 WHERE `Id`=27085 AND `PrevQuestId`=0; -- Supporting the Troops needs 27083 The Battle Resumes!
UPDATE `quest_template` SET `PrevQuestId`=27083 WHERE `Id`=27086 AND `PrevQuestId`=0; -- Ashes to Ashes needs 27083 The Battle Resumes!
UPDATE `quest_template` SET `PrevQuestId`=27087 WHERE `Id`=27089 AND `PrevQuestId`=0; -- Ace in the Hole needs 27087 Lindsay Ravensun, Revealed
UPDATE `quest_template` SET `PrevQuestId`=27110 WHERE `Id`=27111 AND `PrevQuestId`=0; -- The Treasure of the Shen'dralar needs 27110 The Madness Within
UPDATE `quest_template` SET `PrevQuestId`=27119 WHERE `Id`=27120 AND `PrevQuestId`=0; -- The Gordok Ogre Suit needs 27119 The Gordok Ogre Suit
UPDATE `quest_template` SET `PrevQuestId`=27090 WHERE `Id`=27144 AND `PrevQuestId`=0; -- The Reckoning needs 27090 Andorhal, Once and For All
UPDATE `quest_template` SET `PrevQuestId`=27002 WHERE `Id`=27151 AND `PrevQuestId`=0; -- Taelan Fordring's Legacy needs 27002 An Audience with the Highlord
UPDATE `quest_template` SET `PrevQuestId`=27168 WHERE `Id`=27175 AND `PrevQuestId`=0; -- The Menders' Stead needs 27168 Those That Couldn't Let Go
UPDATE `quest_template` SET `PrevQuestId`=28599 WHERE `Id`=27177 AND `PrevQuestId`=0; -- Salvage Operation needs 28599 Kurdran's Waitin'
UPDATE `quest_template` SET `PrevQuestId`=28599 WHERE `Id`=27178 AND `PrevQuestId`=0; -- Naga Reinforcements needs 28599 Kurdran's Waitin'
UPDATE `quest_template` SET `PrevQuestId`=27184 WHERE `Id`=27186 AND `PrevQuestId`=0; -- Jarl Needs a Blade needs 27184 Jarl Needs Eyes
UPDATE `quest_template` SET `PrevQuestId`=27184 WHERE `Id`=27191 AND `PrevQuestId`=0; -- Hungry as an Ogre! needs 27184 Jarl Needs Eyes
UPDATE `quest_template` SET `PrevQuestId`=27174 WHERE `Id`=27197 AND `PrevQuestId`=0; -- The Battle Resumes! needs 27174 Combat Training
UPDATE `quest_template` SET `PrevQuestId`=27197 WHERE `Id`=27198 AND `PrevQuestId`=0; -- Supporting the Troops needs 27197 The Battle Resumes!
UPDATE `quest_template` SET `PrevQuestId`=27197 WHERE `Id`=27199 AND `PrevQuestId`=0; -- Ashes to Ashes needs 27197 The Battle Resumes!
UPDATE `quest_template` SET `PrevQuestId`=28597 WHERE `Id`=27200 AND `PrevQuestId`=0; -- Siren's Song needs 28597 Burnin' at Both Ends
UPDATE `quest_template` SET `PrevQuestId`=27205 WHERE `Id`=27202 AND `PrevQuestId`=0; -- Brother Against Brother needs 27205 The Depravity of the Forsaken
UPDATE `quest_template` SET `PrevQuestId`=27211 WHERE `Id`=27212 AND `PrevQuestId`=0; -- Discrediting the Deserters needs 27211 Propaganda War
UPDATE `quest_template` SET `PrevQuestId`=27213 WHERE `Id`=27214 AND `PrevQuestId`=0; -- A Disturbing Development needs 27213 The End of the Deserters
UPDATE `quest_template` SET `PrevQuestId`=27213 WHERE `Id`=27215 AND `PrevQuestId`=0; -- The Hermit of Swamplight Manor needs 27213 The End of the Deserters
UPDATE `quest_template` SET `PrevQuestId`=27174 WHERE `Id`=27233 AND `PrevQuestId`=0; -- The Menders' Stead needs 27174 Combat Training
UPDATE `quest_template` SET `PrevQuestId`=27237 WHERE `Id`=27238 AND `PrevQuestId`=0; -- Jaina Must Know needs 27237 Recover the Cargo!
UPDATE `quest_template` SET `PrevQuestId`=27239 WHERE `Id`=27240 AND `PrevQuestId`=0; -- Proof of Treachery needs 27239 Survey Alcaz Island
UPDATE `quest_template` SET `PrevQuestId`=27242 WHERE `Id`=27243 AND `PrevQuestId`=0; -- Unleash the Raptors needs 27242 Raptor Captor
UPDATE `quest_template` SET `PrevQuestId`=27242 WHERE `Id`=27245 AND `PrevQuestId`=0; -- Prisoners of the Grimtotems needs 27242 Raptor Captor
UPDATE `quest_template` SET `PrevQuestId`=27249 WHERE `Id`=27252 AND `PrevQuestId`=0; -- The Black Shield needs 27249 Inspecting the Ruins
UPDATE `quest_template` SET `PrevQuestId`=27249 WHERE `Id`=27262 AND `PrevQuestId`=0; -- Suspicious Hoofprints needs 27249 Inspecting the Ruins
UPDATE `quest_template` SET `PrevQuestId`=27249 WHERE `Id`=27263 AND `PrevQuestId`=0; -- Lieutenant Paval Reethe needs 27249 Inspecting the Ruins
UPDATE `quest_template` SET `PrevQuestId`=27252 WHERE `Id`=27284 AND `PrevQuestId`=0; -- The Black Shield needs 27252 The Black Shield
UPDATE `quest_template` SET `PrevQuestId`=27292 WHERE `Id`=27293 AND `PrevQuestId`=0; -- The Grimtotem Plot needs 27292 Return to Krog
UPDATE `quest_template` SET `PrevQuestId`=27292 WHERE `Id`=27294 AND `PrevQuestId`=0; -- More than Coincidence needs 27292 Return to Krog
UPDATE `quest_template` SET `PrevQuestId`=27299 WHERE `Id`=27301 AND `PrevQuestId`=0; -- Unbroken needs 27299 Torn Ground
UPDATE `quest_template` SET `PrevQuestId`=27299 WHERE `Id`=27302 AND `PrevQuestId`=0; -- Simple Solutions needs 27299 Torn Ground
UPDATE `quest_template` SET `PrevQuestId`=27260 WHERE `Id`=27306 AND `PrevQuestId`=0; -- Talk to Ogron needs 27260 Lieutenant Paval Reethe
UPDATE `quest_template` SET `PrevQuestId`=27275 WHERE `Id`=27310 AND `PrevQuestId`=0; -- No Weapons For You! needs 27275 Together Again
UPDATE `quest_template` SET `PrevQuestId`=27276 WHERE `Id`=27311 AND `PrevQuestId`=0; -- No Weapons For You! needs 27276 Together Again
UPDATE `quest_template` SET `PrevQuestId`=27275 WHERE `Id`=27312 AND `PrevQuestId`=0; -- Darkcloud Grimtotem needs 27275 Together Again
UPDATE `quest_template` SET `PrevQuestId`=27276 WHERE `Id`=27313 AND `PrevQuestId`=0; -- Darkcloud Grimtotem needs 27276 Together Again
UPDATE `quest_template` SET `PrevQuestId`=27275 WHERE `Id`=27314 AND `PrevQuestId`=0; -- Grimtotem Chiefs: Isha Gloomaxe needs 27275 Together Again
UPDATE `quest_template` SET `PrevQuestId`=27275 WHERE `Id`=27315 AND `PrevQuestId`=0; -- Grimtotem Chiefs: Isha Gloomaxe needs 27275 Together Again
UPDATE `quest_template` SET `PrevQuestId`=27290 WHERE `Id`=27322 AND `PrevQuestId`=0; -- Korok the Colossus needs 27290 To Forsaken Forward Command
UPDATE `quest_template` SET `PrevQuestId`=27338 WHERE `Id`=27341 AND `PrevQuestId`=0; -- Scouting the Shore needs 27338 Our Boys on the Shore
UPDATE `quest_template` SET `PrevQuestId`=27350 WHERE `Id`=27364 AND `PrevQuestId`=0; -- On Whose Orders? needs 27350 Break in Communications: Rutsak's Guard
UPDATE `quest_template` SET `PrevQuestId`=27338 WHERE `Id`=27366 AND `PrevQuestId`=0; -- Landgrab needs 27338 Our Boys on the Shore
UPDATE `quest_template` SET `PrevQuestId`=27383 WHERE `Id`=27384 AND `PrevQuestId`=0; -- Pamela's Doll needs 27383 Little Pamela
UPDATE `quest_template` SET `PrevQuestId`=27386 WHERE `Id`=27387 AND `PrevQuestId`=0; -- Villains of Darrowshire needs 27386 A Strange Historian
UPDATE `quest_template` SET `PrevQuestId`=27386 WHERE `Id`=27388 AND `PrevQuestId`=0; -- Heroes of Darrowshire needs 27386 A Strange Historian
UPDATE `quest_template` SET `PrevQuestId`=27386 WHERE `Id`=27389 AND `PrevQuestId`=0; -- Marauders of Darrowshire needs 27386 A Strange Historian
UPDATE `quest_template` SET `PrevQuestId`=27383 WHERE `Id`=27392 AND `PrevQuestId`=0; -- I'm Not Supposed to Tell You This needs 27383 Little Pamela
UPDATE `quest_template` SET `PrevQuestId`=27407 WHERE `Id`=27408 AND `PrevQuestId`=0; -- Banner of the Stonemaul needs 27407 Bloodfen Feathers
UPDATE `quest_template` SET `PrevQuestId`=27407 WHERE `Id`=27409 AND `PrevQuestId`=0; -- The Essence of Enmity needs 27407 Bloodfen Feathers
UPDATE `quest_template` SET `PrevQuestId`=27414 WHERE `Id`=27416 AND `PrevQuestId`=0; -- The Brood of Onyxia needs 27414 Identifying the Brood
UPDATE `quest_template` SET `PrevQuestId`=27415 WHERE `Id`=27418 AND `PrevQuestId`=0; -- Challenge Overlord Mok'Morokk needs 27415 The Brood of Onyxia
UPDATE `quest_template` SET `PrevQuestId`=27425 WHERE `Id`=27426 AND `PrevQuestId`=0; -- Confirming the Suspicion needs 27425 A Grim Connection
UPDATE `quest_template` SET `PrevQuestId`=27425 WHERE `Id`=27427 AND `PrevQuestId`=0; -- Arms of the Grimtotems needs 27425 A Grim Connection
UPDATE `quest_template` SET `PrevQuestId`=27338 WHERE `Id`=27433 AND `PrevQuestId`=0; -- Shredderectomy needs 27338 Our Boys on the Shore
UPDATE `quest_template` SET `PrevQuestId`=26006 WHERE `Id`=27442 AND `PrevQuestId`=0; -- The War Has Many Fronts needs 26006 A Breath of Fresh Air
UPDATE `quest_template` SET `PrevQuestId`=27432 WHERE `Id`=27449 AND `PrevQuestId`=0; -- Honor and Strength needs 27432 Zaeldarr the Outcast
UPDATE `quest_template` SET `PrevQuestId`=27460 WHERE `Id`=27461 AND `PrevQuestId`=0; -- To Take the Abbey needs 27460 Soft Landing
UPDATE `quest_template` SET `PrevQuestId`=27460 WHERE `Id`=27462 AND `PrevQuestId`=0; -- To Take the Barracks needs 27460 Soft Landing
UPDATE `quest_template` SET `PrevQuestId`=27465 WHERE `Id`=27466 AND `PrevQuestId`=0; -- Argent Call: Northdale needs 27465 Argent Call: The Noxious Glade
UPDATE `quest_template` SET `PrevQuestId`=27464 WHERE `Id`=27467 AND `PrevQuestId`=0; -- Buried Blades needs 27464 Argent Call: The Trial of the Crypt
UPDATE `quest_template` SET `PrevQuestId`=27476 WHERE `Id`=27480 AND `PrevQuestId`=0; -- Ley Energies needs 27476 Dalar Dawnweaver
UPDATE `quest_template` SET `PrevQuestId`=27380 WHERE `Id`=27485 AND `PrevQuestId`=0; -- Warm Welcome needs 27380 Nightmare
UPDATE `quest_template` SET `PrevQuestId`=27466 WHERE `Id`=27487 AND `PrevQuestId`=0; -- Ix'lar the Underlord needs 27466 Argent Call: Northdale
UPDATE `quest_template` SET `PrevQuestId`=27487 WHERE `Id`=27488 AND `PrevQuestId`=0; -- Impatience needs 27487 Ix'lar the Underlord
UPDATE `quest_template` SET `PrevQuestId`=28248 WHERE `Id`=27490 AND `PrevQuestId`=0; -- SI:7 Drop needs 28248 Victors' Point
UPDATE `quest_template` SET `PrevQuestId`=28249 WHERE `Id`=27491 AND `PrevQuestId`=0; -- Kor'kron Drop needs 28249 Crushblow
UPDATE `quest_template` SET `PrevQuestId`=28248 WHERE `Id`=27496 AND `PrevQuestId`=0; -- Call in the Artillery needs 28248 Victors' Point
UPDATE `quest_template` SET `PrevQuestId`=28249 WHERE `Id`=27497 AND `PrevQuestId`=0; -- Call in the Artillery needs 28249 Crushblow
UPDATE `quest_template` SET `PrevQuestId`=27484 WHERE `Id`=27510 AND `PrevQuestId`=0; -- A Wolf in Bear's Clothing needs 27484 Only One May Enter
UPDATE `quest_template` SET `PrevQuestId`=27522 WHERE `Id`=27532 AND `PrevQuestId`=0; -- The Plaguewood Tower needs 27522 Beat it Out of Them
UPDATE `quest_template` SET `PrevQuestId`=27587 WHERE `Id`=27536 AND `PrevQuestId`=0; -- Mostly Harmless needs 27587 Maliciously Delicious
UPDATE `quest_template` SET `PrevQuestId`=27516 WHERE `Id`=27538 AND `PrevQuestId`=0; -- The Perfect Poultice needs 27516 Wings Over Highbank
UPDATE `quest_template` SET `PrevQuestId`=27386 WHERE `Id`=27544 AND `PrevQuestId`=0; -- Cenarion Tenacity needs 27386 A Strange Historian
UPDATE `quest_template` SET `PrevQuestId`=27537 WHERE `Id`=27545 AND `PrevQuestId`=0; -- The Way is Open needs 27537 Any Portal in a Storm
UPDATE `quest_template` SET `PrevQuestId`=27524 WHERE `Id`=27551 AND `PrevQuestId`=0; -- The Baroness' Missive needs 27524 Blind Fury
UPDATE `quest_template` SET `PrevQuestId`=27542 WHERE `Id`=27574 AND `PrevQuestId`=0; -- I Never Forget a Face needs 27542 Taking the Battlefront
UPDATE `quest_template` SET `PrevQuestId`=26840 WHERE `Id`=27583 AND `PrevQuestId`=0; -- The Northern Flank needs 26840 Return to the Highlands
UPDATE `quest_template` SET `PrevQuestId`=27583 WHERE `Id`=27586 AND `PrevQuestId`=0; -- Shells on the Sea Shore needs 27583 The Northern Flank
UPDATE `quest_template` SET `PrevQuestId`=27494 WHERE `Id`=27588 AND `PrevQuestId`=0; -- Signal the Attack needs 27494 Move the Mountain
UPDATE `quest_template` SET `PrevQuestId`=27495 WHERE `Id`=27590 AND `PrevQuestId`=0; -- Signal the Attack needs 27495 Move the Mountain
UPDATE `quest_template` SET `PrevQuestId`=27597 WHERE `Id`=27598 AND `PrevQuestId`=0; -- Kill Gil needs 27597 Crazy Larry
UPDATE `quest_template` SET `PrevQuestId`=27597 WHERE `Id`=27599 AND `PrevQuestId`=0; -- Can't Take It With Them needs 27597 Crazy Larry
UPDATE `quest_template` SET `PrevQuestId`=27461 WHERE `Id`=27612 AND `PrevQuestId`=0; -- Victory From Within needs 27461 To Take the Abbey
UPDATE `quest_template` SET `PrevQuestId`=27461 WHERE `Id`=27613 AND `PrevQuestId`=0; -- The Assassin needs 27461 To Take the Abbey
UPDATE `quest_template` SET `PrevQuestId`=27462 WHERE `Id`=27614 AND `PrevQuestId`=0; -- Scarlet Salvage needs 27462 To Take the Barracks
UPDATE `quest_template` SET `PrevQuestId`=27462 WHERE `Id`=27615 AND `PrevQuestId`=0; -- The Wrathcaster needs 27462 To Take the Barracks
UPDATE `quest_template` SET `PrevQuestId`=27462 WHERE `Id`=27616 AND `PrevQuestId`=0; -- The Huntsman needs 27462 To Take the Barracks
UPDATE `quest_template` SET `PrevQuestId`=27462 WHERE `Id`=27619 AND `PrevQuestId`=0; -- The Commander needs 27462 To Take the Barracks
UPDATE `quest_template` SET `PrevQuestId`=27545 WHERE `Id`=27621 AND `PrevQuestId`=0; -- Firebeard's Patrol needs 27545 The Way is Open
UPDATE `quest_template` SET `PrevQuestId`=27817 WHERE `Id`=27640 AND `PrevQuestId`=0; -- Dunwalds Don't Die needs 27817 Dropping the Hammer
UPDATE `quest_template` SET `PrevQuestId`=27640 WHERE `Id`=27641 AND `PrevQuestId`=0; -- While Meeting The Family needs 27640 Dunwalds Don't Die
UPDATE `quest_template` SET `PrevQuestId`=27640 WHERE `Id`=27642 AND `PrevQuestId`=0; -- Sifting Through The Wreckage needs 27640 Dunwalds Don't Die
UPDATE `quest_template` SET `PrevQuestId`=27640 WHERE `Id`=27643 AND `PrevQuestId`=0; -- Donnelly Dunwald needs 27640 Dunwalds Don't Die
UPDATE `quest_template` SET `PrevQuestId`=27640 WHERE `Id`=27644 AND `PrevQuestId`=0; -- Eoin Dunwald needs 27640 Dunwalds Don't Die
UPDATE `quest_template` SET `PrevQuestId`=27640 WHERE `Id`=27645 AND `PrevQuestId`=0; -- Cayden Dunwald needs 27640 Dunwalds Don't Die
UPDATE `quest_template` SET `PrevQuestId`=27587 WHERE `Id`=27656 AND `PrevQuestId`=0; -- Croc-Out needs 27587 Maliciously Delicious
UPDATE `quest_template` SET `PrevQuestId`=27587 WHERE `Id`=27663 AND `PrevQuestId`=0; -- Tastes Like Strider needs 27587 Maliciously Delicious
UPDATE `quest_template` SET `PrevQuestId`=27606 WHERE `Id`=27690 AND `PrevQuestId`=0; -- Narkrall, the Drake-Tamer needs 27606 Blast Him!
UPDATE `quest_template` SET `PrevQuestId`=27713 WHERE `Id`=27714 AND `PrevQuestId`=0; -- The Day that Deathwing Came: The Real Story needs 27713 The Day that Deathwing Came
UPDATE `quest_template` SET `PrevQuestId`=27714 WHERE `Id`=27715 AND `PrevQuestId`=0; -- The Day that Deathwing Came: What Really Happened needs 27714 The Day that Deathwing Came: The Real Story
UPDATE `quest_template` SET `PrevQuestId`=25922 WHERE `Id`=27716 AND `PrevQuestId`=0; -- Piece of the Past needs 25922 Waking the Beast
UPDATE `quest_template` SET `PrevQuestId`=25996 WHERE `Id`=27717 AND `PrevQuestId`=0; -- Piece of the Past needs 25996 Waking the Beast
UPDATE `quest_template` SET `PrevQuestId`=26526 WHERE `Id`=27725 AND `PrevQuestId`=0; -- Quel'Danil Lodge needs 26526 Hunt the Keeper
UPDATE `quest_template` SET `PrevQuestId`=14482 WHERE `Id`=27729 AND `PrevQuestId`=0; -- Once More, With Eeling needs 14482 Call of Duty
UPDATE `quest_template` SET `PrevQuestId`=27720 WHERE `Id`=27742 AND `PrevQuestId`=0; -- A Little on the Side needs 27720 Mr. Goldmine's Wild Ride
UPDATE `quest_template` SET `PrevQuestId`=27690 WHERE `Id`=27747 AND `PrevQuestId`=0; -- Total War needs 27690 Narkrall, the Drake-Tamer
UPDATE `quest_template` SET `PrevQuestId`=27690 WHERE `Id`=27750 AND `PrevQuestId`=0; -- War Forage needs 27690 Narkrall, the Drake-Tamer
UPDATE `quest_template` SET `PrevQuestId`=27690 WHERE `Id`=27751 AND `PrevQuestId`=0; -- Crushing the Wildhammer needs 27690 Narkrall, the Drake-Tamer
UPDATE `quest_template` SET `PrevQuestId`=27764 WHERE `Id`=27765 AND `PrevQuestId`=0; -- First Sample: Wild Eggs needs 27764 A Strange Request
UPDATE `quest_template` SET `PrevQuestId`=27764 WHERE `Id`=27766 AND `PrevQuestId`=0; -- Second Sample: Whelps needs 27764 A Strange Request
UPDATE `quest_template` SET `PrevQuestId`=27745 WHERE `Id`=27782 AND `PrevQuestId`=0; -- Mathias Needs You needs 27745 A Fiery Reunion
UPDATE `quest_template` SET `PrevQuestId`=27745 WHERE `Id`=27783 AND `PrevQuestId`=0; -- Garona Needs You needs 27745 A Fiery Reunion
UPDATE `quest_template` SET `PrevQuestId`=27789 WHERE `Id`=27791 AND `PrevQuestId`=0; -- Dustwind Dig needs 27789 Troggish Troubles
UPDATE `quest_template` SET `PrevQuestId`=27792 WHERE `Id`=27796 AND `PrevQuestId`=0; -- The Warden's Pawn needs 27792 All's Fair in Love, War, and Archaeology
UPDATE `quest_template` SET `PrevQuestId`=27792 WHERE `Id`=27797 AND `PrevQuestId`=0; -- The Sentinel's Pawn needs 27792 All's Fair in Love, War, and Archaeology
UPDATE `quest_template` SET `PrevQuestId`=27621 WHERE `Id`=27803 AND `PrevQuestId`=0; -- Welcome Relief needs 27621 Firebeard's Patrol
UPDATE `quest_template` SET `PrevQuestId`=27621 WHERE `Id`=27804 AND `PrevQuestId`=0; -- The Only Homes We Have needs 27621 Firebeard's Patrol
UPDATE `quest_template` SET `PrevQuestId`=27621 WHERE `Id`=27805 AND `PrevQuestId`=0; -- Small Comforts needs 27621 Firebeard's Patrol
UPDATE `quest_template` SET `PrevQuestId`=27806 WHERE `Id`=27807 AND `PrevQuestId`=0; -- Clan Mullan needs 27806 Honorable Bearing
UPDATE `quest_template` SET `PrevQuestId`=27806 WHERE `Id`=27808 AND `PrevQuestId`=0; -- Stubborn as a Doyle needs 27806 Honorable Bearing
UPDATE `quest_template` SET `PrevQuestId`=27806 WHERE `Id`=27809 AND `PrevQuestId`=0; -- Firebeard Bellows needs 27806 Honorable Bearing
UPDATE `quest_template` SET `PrevQuestId`=27807 WHERE `Id`=27811 AND `PrevQuestId`=0; -- The Scent of Battle needs 27807 Clan Mullan
UPDATE `quest_template` SET `PrevQuestId`=27809 WHERE `Id`=27814 AND `PrevQuestId`=0; -- Anything We Can Get needs 27809 Firebeard Bellows
UPDATE `quest_template` SET `PrevQuestId`=27794 WHERE `Id`=27826 AND `PrevQuestId`=0; -- Into the Dragon's Mouth needs 27794 Return to Blam
UPDATE `quest_template` SET `PrevQuestId`=27827 WHERE `Id`=27828 AND `PrevQuestId`=0; -- Eric, the Utility Dwarf needs 27827 The Swift, the Fierce, and the Stout
UPDATE `quest_template` SET `PrevQuestId`=27827 WHERE `Id`=27834 AND `PrevQuestId`=0; -- Baelog, the Glass Cannon needs 27827 The Swift, the Fierce, and the Stout
UPDATE `quest_template` SET `PrevQuestId`=27827 WHERE `Id`=27835 AND `PrevQuestId`=0; -- Olaf, the Big Fella' needs 27827 The Swift, the Fierce, and the Stout
UPDATE `quest_template` SET `PrevQuestId`=27930 WHERE `Id`=27859 AND `PrevQuestId`=0; -- The Egg Lives On needs 27930 Devastation
UPDATE `quest_template` SET `PrevQuestId`=27914 WHERE `Id`=27870 AND `PrevQuestId`=0; -- To Marshtide Watch needs 27914 Blessing of the Green Dragonflight
UPDATE `quest_template` SET `PrevQuestId`=27914 WHERE `Id`=27871 AND `PrevQuestId`=0; -- To Stonard needs 27914 Blessing of the Green Dragonflight
UPDATE `quest_template` SET `PrevQuestId`=27789 WHERE `Id`=27881 AND `PrevQuestId`=0; -- Bloodwatcher Point needs 27789 Troggish Troubles
UPDATE `quest_template` SET `PrevQuestId`=27882 WHERE `Id`=27883 AND `PrevQuestId`=0; -- The Warden's Pawn needs 27882 It's Not About History, It's About Power
UPDATE `quest_template` SET `PrevQuestId`=27882 WHERE `Id`=27884 AND `PrevQuestId`=0; -- The Sentinel's Pawn needs 27882 It's Not About History, It's About Power
UPDATE `quest_template` SET `PrevQuestId`=27888 WHERE `Id`=27889 AND `PrevQuestId`=0; -- New Kargath needs 27888 Return to Blam
UPDATE `quest_template` SET `PrevQuestId`=27890 WHERE `Id`=27891 AND `PrevQuestId`=0; -- Amakkar, Jack of All Trades needs 27890 The Bad Dogs
UPDATE `quest_template` SET `PrevQuestId`=27890 WHERE `Id`=27892 AND `PrevQuestId`=0; -- Jurrix the Striker needs 27890 The Bad Dogs
UPDATE `quest_template` SET `PrevQuestId`=27890 WHERE `Id`=27893 AND `PrevQuestId`=0; -- Gargal, the Behemoth needs 27890 The Bad Dogs
UPDATE `quest_template` SET `PrevQuestId`=27857 WHERE `Id`=27906 AND `PrevQuestId`=0; -- Neeka Bloodscar needs 27857 We're Under Attack!
UPDATE `quest_template` SET `PrevQuestId`=27914 WHERE `Id`=27915 AND `PrevQuestId`=0; -- The Heart of the Temple needs 27914 Blessing of the Green Dragonflight
UPDATE `quest_template` SET `PrevQuestId`=27690 WHERE `Id`=27929 AND `PrevQuestId`=0; -- Drag 'em Down needs 27690 Narkrall, the Drake-Tamer
UPDATE `quest_template` SET `PrevQuestId`=27957 WHERE `Id`=27959 AND `PrevQuestId`=0; -- Lunk's Adventure: Spider Rider needs 27957 Lunk No Kill
UPDATE `quest_template` SET `PrevQuestId`=27965 WHERE `Id`=27976 AND `PrevQuestId`=0; -- Curse These Fat Fingers needs 27965 Thorium Point: The Seat of the Brotherhood
UPDATE `quest_template` SET `PrevQuestId`=27965 WHERE `Id`=27977 AND `PrevQuestId`=0; -- Recon Essentials needs 27965 Thorium Point: The Seat of the Brotherhood
UPDATE `quest_template` SET `PrevQuestId`=27965 WHERE `Id`=27981 AND `PrevQuestId`=0; -- Heat That Just Don't Quit needs 27965 Thorium Point: The Seat of the Brotherhood
UPDATE `quest_template` SET `PrevQuestId`=27965 WHERE `Id`=27983 AND `PrevQuestId`=0; -- Lunk's Adventure: Cranky Little Dwarfs needs 27965 Thorium Point: The Seat of the Brotherhood
UPDATE `quest_template` SET `PrevQuestId`=27808 WHERE `Id`=27999 AND `PrevQuestId`=0; -- The Fate of the Doyles needs 27808 Stubborn as a Doyle
UPDATE `quest_template` SET `PrevQuestId`=27817 WHERE `Id`=28001 AND `PrevQuestId`=0; -- A Coward's Due needs 27817 Dropping the Hammer
UPDATE `quest_template` SET `PrevQuestId`=27986 WHERE `Id`=28028 AND `PrevQuestId`=0; -- Siege! needs 27986 In the Hall of the Mountain-Lord
UPDATE `quest_template` SET `PrevQuestId`=27986 WHERE `Id`=28029 AND `PrevQuestId`=0; -- Set Them Ablaze! needs 27986 In the Hall of the Mountain-Lord
UPDATE `quest_template` SET `PrevQuestId`=27986 WHERE `Id`=28030 AND `PrevQuestId`=0; -- They Build a Better Bullet needs 27986 In the Hall of the Mountain-Lord
UPDATE `quest_template` SET `PrevQuestId`=27986 WHERE `Id`=28032 AND `PrevQuestId`=0; -- The Mysteries of the Fire-Gizzard needs 27986 In the Hall of the Mountain-Lord
UPDATE `quest_template` SET `PrevQuestId`=28000 WHERE `Id`=28049 AND `PrevQuestId`=0; -- See the Invisible needs 28000 Do the Imp-Possible
UPDATE `quest_template` SET `PrevQuestId`=28062 WHERE `Id`=28053 AND `PrevQuestId`=0; -- Lunk Like Your Style needs 28062 From Whence He Came
UPDATE `quest_template` SET `PrevQuestId`=28052 WHERE `Id`=28054 AND `PrevQuestId`=0; -- Slavery is Bad needs 28052 Operation: Stir the Cauldron
UPDATE `quest_template` SET `PrevQuestId`=28052 WHERE `Id`=28055 AND `PrevQuestId`=0; -- Sweet, Horrible Freedom needs 28052 Operation: Stir the Cauldron
UPDATE `quest_template` SET `PrevQuestId`=28052 WHERE `Id`=28056 AND `PrevQuestId`=0; -- Rise, Obsidion needs 28052 Operation: Stir the Cauldron
UPDATE `quest_template` SET `PrevQuestId`=28060 WHERE `Id`=28061 AND `PrevQuestId`=0; -- Minions of Calcinder needs 28060 Twisted Twilight Ties
UPDATE `quest_template` SET `PrevQuestId`=26004 WHERE `Id`=28084 AND `PrevQuestId`=0; -- Might of the Krom'gar needs 26004 Krom'gar Fortress
UPDATE `quest_template` SET `PrevQuestId`=28085 WHERE `Id`=28086 AND `PrevQuestId`=0; -- Free the Pridelings needs 28085 Trouble at Highperch
UPDATE `quest_template` SET `PrevQuestId`=28085 WHERE `Id`=28087 AND `PrevQuestId`=0; -- Death to all Trappers! needs 28085 Trouble at Highperch
UPDATE `quest_template` SET `PrevQuestId`=26965 WHERE `Id`=28089 AND `PrevQuestId`=0; -- Warchief's Command: Hillsbrad Foothills! needs 26965 The Warchief Cometh
UPDATE `quest_template` SET `PrevQuestId`=28097 WHERE `Id`=28094 AND `PrevQuestId`=0; -- Paving the Way needs 28097 The Gates of Grim Batol
UPDATE `quest_template` SET `PrevQuestId`=27965 WHERE `Id`=28099 AND `PrevQuestId`=0; -- Rasha'krak needs 27965 Thorium Point: The Seat of the Brotherhood
UPDATE `quest_template` SET `PrevQuestId`=28101 WHERE `Id`=28103 AND `PrevQuestId`=0; -- Easy Pickings needs 28101 Mathias' Command
UPDATE `quest_template` SET `PrevQuestId`=28101 WHERE `Id`=28104 AND `PrevQuestId`=0; -- Precious Goods needs 28101 Mathias' Command
UPDATE `quest_template` SET `PrevQuestId`=28096 WHERE `Id`=28114 AND `PrevQuestId`=0; -- Glorious Harvest needs 28096 Welcome to the Machine
UPDATE `quest_template` SET `PrevQuestId`=28096 WHERE `Id`=28115 AND `PrevQuestId`=0; -- Past Their Prime needs 28096 Welcome to the Machine
UPDATE `quest_template` SET `PrevQuestId`=28124 WHERE `Id`=28125 AND `PrevQuestId`=0; -- Something to Wear needs 28124 On to the Bulwark
UPDATE `quest_template` SET `PrevQuestId`=28124 WHERE `Id`=28127 AND `PrevQuestId`=0; -- Break Them Out needs 28124 On to the Bulwark
UPDATE `quest_template` SET `PrevQuestId`=27669 WHERE `Id`=28132 AND `PrevQuestId`=0; -- Efficient Excavations needs 27669 Do the Honors
UPDATE `quest_template` SET `PrevQuestId`=28133 WHERE `Id`=28147 AND `PrevQuestId`=0; -- Purple is Your Color needs 28133 Fury Unbound
UPDATE `quest_template` SET `PrevQuestId`=28133 WHERE `Id`=28149 AND `PrevQuestId`=0; -- Whispers in the Wind needs 28133 Fury Unbound
UPDATE `quest_template` SET `PrevQuestId`=28096 WHERE `Id`=28156 AND `PrevQuestId`=0; -- Deep Mine Rescue needs 28096 Welcome to the Machine
UPDATE `quest_template` SET `PrevQuestId`=28142 WHERE `Id`=28157 AND `PrevQuestId`=0; -- Four Twilight Elements needs 28142 To the Withering
UPDATE `quest_template` SET `PrevQuestId`=28159 WHERE `Id`=28160 AND `PrevQuestId`=0; -- Spread the Word needs 28159 The Doomstone
UPDATE `quest_template` SET `PrevQuestId`=28159 WHERE `Id`=28161 AND `PrevQuestId`=0; -- Spread the Word needs 28159 The Doomstone
UPDATE `quest_template` SET `PrevQuestId`=28174 WHERE `Id`=28177 AND `PrevQuestId`=0; -- Stocking Up needs 28174 Burning Vengeance
UPDATE `quest_template` SET `PrevQuestId`=28180 WHERE `Id`=28181 AND `PrevQuestId`=0; -- Warlocks Have the Neatest Stuff needs 28180 The Sand, the Cider, and the Orb
UPDATE `quest_template` SET `PrevQuestId`=28180 WHERE `Id`=28182 AND `PrevQuestId`=0; -- Shadow Boxing needs 28180 The Sand, the Cider, and the Orb
UPDATE `quest_template` SET `PrevQuestId`=28192 WHERE `Id`=28189 AND `PrevQuestId`=0; -- Do the Right Thing needs 28192 No One Here Gets Out Alive
UPDATE `quest_template` SET `PrevQuestId`=28171 WHERE `Id`=28191 AND `PrevQuestId`=0; -- A Fitting End needs 28171 And the Sky Streaked Red
UPDATE `quest_template` SET `PrevQuestId`=28192 WHERE `Id`=28199 AND `PrevQuestId`=0; -- For Science! needs 28192 No One Here Gets Out Alive
UPDATE `quest_template` SET `PrevQuestId`=28254 WHERE `Id`=28202 AND `PrevQuestId`=0; -- A Perfect Costume needs 28254 A Needle in a Hellhole
UPDATE `quest_template` SET `PrevQuestId`=28254 WHERE `Id`=28203 AND `PrevQuestId`=0; -- A Perfect Costume needs 28254 A Needle in a Hellhole
UPDATE `quest_template` SET `PrevQuestId`=28254 WHERE `Id`=28204 AND `PrevQuestId`=0; -- A Perfect Costume needs 28254 A Needle in a Hellhole
UPDATE `quest_template` SET `PrevQuestId`=28254 WHERE `Id`=28205 AND `PrevQuestId`=0; -- A Perfect Costume needs 28254 A Needle in a Hellhole
UPDATE `quest_template` SET `PrevQuestId`=28206 WHERE `Id`=28209 AND `PrevQuestId`=0; -- Freedom for Lydon needs 28206 Little Girl Lost
UPDATE `quest_template` SET `PrevQuestId`=28374 WHERE `Id`=28217 AND `PrevQuestId`=0; -- Wanted: The Demon Hunter needs 28374 Weeding the Lawn
UPDATE `quest_template` SET `PrevQuestId`=28217 WHERE `Id`=28218 AND `PrevQuestId`=0; -- A Destiny of Flame and Sorrow needs 28217 Wanted: The Demon Hunter
UPDATE `quest_template` SET `PrevQuestId`=28184 WHERE `Id`=28225 AND `PrevQuestId`=0; -- Prove Yer Allegiance needs 28184 Chiselgrip, the Heart of the Steppes
UPDATE `quest_template` SET `PrevQuestId`=28374 WHERE `Id`=28229 AND `PrevQuestId`=0; -- Nature and Nurture needs 28374 Weeding the Lawn
UPDATE `quest_template` SET `PrevQuestId`=28209 WHERE `Id`=28230 AND `PrevQuestId`=0; -- Protocol needs 28209 Freedom for Lydon
UPDATE `quest_template` SET `PrevQuestId`=28209 WHERE `Id`=28231 AND `PrevQuestId`=0; -- Do it for Twinkles needs 28209 Freedom for Lydon
UPDATE `quest_template` SET `PrevQuestId`=27809 WHERE `Id`=28233 AND `PrevQuestId`=0; -- The Lost Brother needs 27809 Firebeard Bellows
UPDATE `quest_template` SET `PrevQuestId`=28247 WHERE `Id`=28248 AND `PrevQuestId`=0; -- Victors' Point needs 28247 Last of Her Kind
UPDATE `quest_template` SET `PrevQuestId`=28184 WHERE `Id`=28254 AND `PrevQuestId`=0; -- A Needle in a Hellhole needs 28184 Chiselgrip, the Heart of the Steppes
UPDATE `quest_template` SET `PrevQuestId`=28218 WHERE `Id`=28256 AND `PrevQuestId`=0; -- The Skull of Gul'dan needs 28218 A Destiny of Flame and Sorrow
UPDATE `quest_template` SET `PrevQuestId`=28256 WHERE `Id`=28257 AND `PrevQuestId`=0; -- The Fall of Tichondrius needs 28256 The Skull of Gul'dan
UPDATE `quest_template` SET `PrevQuestId`=28257 WHERE `Id`=28261 AND `PrevQuestId`=0; -- Deceivers In Our Midst needs 28257 The Fall of Tichondrius
UPDATE `quest_template` SET `PrevQuestId`=28266 WHERE `Id`=28279 AND `PrevQuestId`=0; -- Abuse of Power needs 28266 Trial by Magma
UPDATE `quest_template` SET `PrevQuestId`=28310 WHERE `Id`=28311 AND `PrevQuestId`=0; -- Blackened Ashes needs 28310 Morgan's Vigil
UPDATE `quest_template` SET `PrevQuestId`=28310 WHERE `Id`=28312 AND `PrevQuestId`=0; -- Latent Demons of the Land needs 28310 Morgan's Vigil
UPDATE `quest_template` SET `PrevQuestId`=28310 WHERE `Id`=28313 AND `PrevQuestId`=0; -- A Heap of Delicious Worg needs 28310 Morgan's Vigil
UPDATE `quest_template` SET `PrevQuestId`=28380 WHERE `Id`=28335 AND `PrevQuestId`=0; -- Turn It Off! Turn It Off! needs 28380 Pikwik in Peril
UPDATE `quest_template` SET `PrevQuestId`=28380 WHERE `Id`=28340 AND `PrevQuestId`=0; -- A Bomb Deal needs 28380 Pikwik in Peril
UPDATE `quest_template` SET `PrevQuestId`=28264 WHERE `Id`=28372 AND `PrevQuestId`=0; -- Back to Business needs 28264 Navarax's Gambit
UPDATE `quest_template` SET `PrevQuestId`=28354 WHERE `Id`=28375 AND `PrevQuestId`=0; -- The Road to Purgation needs 28354 Kasha Will Fly Again
UPDATE `quest_template` SET `PrevQuestId`=28367 WHERE `Id`=28376 AND `PrevQuestId`=0; -- Myzerian's Head needs 28367 Shroud of the Makers
UPDATE `quest_template` SET `PrevQuestId`=28377 WHERE `Id`=28378 AND `PrevQuestId`=0; -- Find Fanny needs 28377 Rescue at Glopgut's Hollow
UPDATE `quest_template` SET `PrevQuestId`=28377 WHERE `Id`=28379 AND `PrevQuestId`=0; -- Ogre Bashin' needs 28377 Rescue at Glopgut's Hollow
UPDATE `quest_template` SET `PrevQuestId`=28337 WHERE `Id`=28385 AND `PrevQuestId`=0; -- Oil and Irony needs 28337 The Shredders of Irontree
UPDATE `quest_template` SET `PrevQuestId`=28337 WHERE `Id`=28386 AND `PrevQuestId`=0; -- Borrowed Bombs needs 28337 The Shredders of Irontree
UPDATE `quest_template` SET `PrevQuestId`=28397 WHERE `Id`=28400 AND `PrevQuestId`=0; -- Heroes of the Horde! needs 28397 They Will Never Expect This...
UPDATE `quest_template` SET `PrevQuestId`=26726 WHERE `Id`=28416 AND `PrevQuestId`=0; -- Burning Vengeance needs 26726 Triumphant Return
UPDATE `quest_template` SET `PrevQuestId`=28418 WHERE `Id`=28419 AND `PrevQuestId`=0; -- Stocking Up needs 28418 Burning Vengeance
UPDATE `quest_template` SET `PrevQuestId`=28418 WHERE `Id`=28420 AND `PrevQuestId`=0; -- A Future Project needs 28418 Burning Vengeance
UPDATE `quest_template` SET `PrevQuestId`=28418 WHERE `Id`=28421 AND `PrevQuestId`=0; -- Mud Hunter needs 28418 Burning Vengeance
UPDATE `quest_template` SET `PrevQuestId`=28422 WHERE `Id`=28423 AND `PrevQuestId`=0; -- Warlocks Have the Neatest Stuff needs 28422 The Sand, the Cider, and the Orb
UPDATE `quest_template` SET `PrevQuestId`=28422 WHERE `Id`=28424 AND `PrevQuestId`=0; -- Shadow Boxing needs 28422 The Sand, the Cider, and the Orb
UPDATE `quest_template` SET `PrevQuestId`=28426 WHERE `Id`=28427 AND `PrevQuestId`=0; -- A Needle in a Hellhole needs 28426 Chiselgrip, the Heart of the Steppes
UPDATE `quest_template` SET `PrevQuestId`=28427 WHERE `Id`=28428 AND `PrevQuestId`=0; -- A Perfect Costume needs 28427 A Needle in a Hellhole
UPDATE `quest_template` SET `PrevQuestId`=28427 WHERE `Id`=28429 AND `PrevQuestId`=0; -- A Perfect Costume needs 28427 A Needle in a Hellhole
UPDATE `quest_template` SET `PrevQuestId`=28427 WHERE `Id`=28430 AND `PrevQuestId`=0; -- A Perfect Costume needs 28427 A Needle in a Hellhole
UPDATE `quest_template` SET `PrevQuestId`=28427 WHERE `Id`=28431 AND `PrevQuestId`=0; -- A Perfect Costume needs 28427 A Needle in a Hellhole
UPDATE `quest_template` SET `PrevQuestId`=28438 WHERE `Id`=28440 AND `PrevQuestId`=0; -- Abuse of Power needs 28438 Trial by Magma
UPDATE `quest_template` SET `PrevQuestId`=28442 WHERE `Id`=28443 AND `PrevQuestId`=0; -- Blackened Ashes needs 28442 Flame Crest
UPDATE `quest_template` SET `PrevQuestId`=28442 WHERE `Id`=28444 AND `PrevQuestId`=0; -- Latent Demons of the Land needs 28442 Flame Crest
UPDATE `quest_template` SET `PrevQuestId`=28442 WHERE `Id`=28445 AND `PrevQuestId`=0; -- A Heap of Delicious Worg needs 28442 Flame Crest
UPDATE `quest_template` SET `PrevQuestId`=28453 WHERE `Id`=28454 AND `PrevQuestId`=0; -- Assault on Dreadmaul Rock needs 28453 Locked and Loaded
UPDATE `quest_template` SET `PrevQuestId`=28469 WHERE `Id`=28471 AND `PrevQuestId`=0; -- The Final Piece needs 28469 Winterfall Runners
UPDATE `quest_template` SET `PrevQuestId`=28522 WHERE `Id`=28523 AND `PrevQuestId`=0; -- More Beads for Salfa needs 28522 Winterfall Activity
UPDATE `quest_template` SET `PrevQuestId`=28467 WHERE `Id`=28530 AND `PrevQuestId`=0; -- Scalding Signs needs 28467 Mystery Goo
UPDATE `quest_template` SET `PrevQuestId`=28506 WHERE `Id`=28538 AND `PrevQuestId`=0; -- Cry of the Banshee needs 28506 March of the Stormpike
UPDATE `quest_template` SET `PrevQuestId`=28400 WHERE `Id`=28587 AND `PrevQuestId`=0; -- Aid of the Frostwolf needs 28400 Heroes of the Horde!
UPDATE `quest_template` SET `PrevQuestId`=28591 WHERE `Id`=28592 AND `PrevQuestId`=0; -- Parting Packages needs 28591 Off The Wall
UPDATE `quest_template` SET `PrevQuestId`=28596 WHERE `Id`=28597 AND `PrevQuestId`=0; -- Burnin' at Both Ends needs 28596 Welcome to Highbank!
UPDATE `quest_template` SET `PrevQuestId`=28618 WHERE `Id`=28624 AND `PrevQuestId`=0; -- Kilram's Boast needs 28618 Boulder Delivery
UPDATE `quest_template` SET `PrevQuestId`=28626 WHERE `Id`=28627 AND `PrevQuestId`=0; -- Seril's Boast needs 28626 Tree Delivery
UPDATE `quest_template` SET `PrevQuestId`=28627 WHERE `Id`=28629 AND `PrevQuestId`=0; -- Are We There, Yeti? needs 28627 Seril's Boast
UPDATE `quest_template` SET `PrevQuestId`=28627 WHERE `Id`=28630 AND `PrevQuestId`=0; -- Echo Three needs 28627 Seril's Boast
UPDATE `quest_template` SET `PrevQuestId`=28627 WHERE `Id`=28631 AND `PrevQuestId`=0; -- The Perfect Horns needs 28627 Seril's Boast
UPDATE `quest_template` SET `PrevQuestId`=12738 WHERE `Id`=28649 AND `PrevQuestId`=0; -- A Special Surprise needs 12738 A Cry For Vengeance!
UPDATE `quest_template` SET `PrevQuestId`=12738 WHERE `Id`=28650 AND `PrevQuestId`=0; -- A Special Surprise needs 12738 A Cry For Vengeance!
UPDATE `quest_template` SET `PrevQuestId`=27464 WHERE `Id`=28755 AND `PrevQuestId`=0; -- Annals of the Silver Hand needs 27464 Argent Call: The Trial of the Crypt
UPDATE `quest_template` SET `PrevQuestId`=27464 WHERE `Id`=28756 AND `PrevQuestId`=0; -- Aberrations of Bone needs 27464 Argent Call: The Trial of the Crypt
UPDATE `quest_template` SET `PrevQuestId`=28829 WHERE `Id`=28830 AND `PrevQuestId`=0; -- Chips off the Old Block needs 28829 Razor Beak and Antlers Pointy
UPDATE `quest_template` SET `PrevQuestId`=28829 WHERE `Id`=28831 AND `PrevQuestId`=0; -- Damn You, Frostilicus needs 28829 Razor Beak and Antlers Pointy
UPDATE `quest_template` SET `PrevQuestId`=28837 WHERE `Id`=28838 AND `PrevQuestId`=0; -- The Owlbeasts' Defense needs 28837 Altered Beasts
UPDATE `quest_template` SET `PrevQuestId`=28840 WHERE `Id`=28841 AND `PrevQuestId`=0; -- The Arcane Storm Within needs 28840 Winterwater
UPDATE `quest_template` SET `PrevQuestId`=28840 WHERE `Id`=28842 AND `PrevQuestId`=0; -- Umbranse's Deliverance needs 28840 Winterwater
UPDATE `quest_template` SET `PrevQuestId`=28655 WHERE `Id`=28863 AND `PrevQuestId`=0; -- Warlord Halthar is Back needs 28655 Wild, Wild, Wildhammer Wedding
UPDATE `quest_template` SET `PrevQuestId`=25839 WHERE `Id`=28868 AND `PrevQuestId`=0; -- The View from Down Here needs 25839 The Ultrasafe Personnel Launcher
UPDATE `quest_template` SET `PrevQuestId`=28520 WHERE `Id`=28870 AND `PrevQuestId`=0; -- Return to the Lost City needs 28520 The Fall of Neferset City
UPDATE `quest_template` SET `PrevQuestId`=28133 WHERE `Id`=28875 AND `PrevQuestId`=0; -- Bring Down the High Shaman needs 28133 Fury Unbound
UPDATE `quest_template` SET `PrevQuestId`=26294 WHERE `Id`=28909 AND `PrevQuestId`=0; -- Sauranok Will Point the Way needs 26294 Weapons of Mass Dysfunction
UPDATE `quest_template` SET `PrevQuestId`=14004 WHERE `Id`=29015 AND `PrevQuestId`=0; -- Miner's Fortune needs 14004 Return to Samophlanger
UPDATE `quest_template` SET `PrevQuestId`=14003 WHERE `Id`=29026 AND `PrevQuestId`=0; -- Wenikee Boltbucket needs 14003 Samophlange Repair
UPDATE `quest_template` SET `PrevQuestId`=25428 WHERE `Id`=29066 AND `PrevQuestId`=0; -- Good News... and Bad News needs 25428 Black Heart of Flame
UPDATE `quest_template` SET `PrevQuestId`=11891 WHERE `Id`=29092 AND `PrevQuestId`=0; -- Inform the Elder needs 11891 An Innocent Disguise
UPDATE `quest_template` SET `PrevQuestId`=1468 WHERE `Id`=29093 AND `PrevQuestId`=0; -- Cruisin' the Chasm needs 1468 Children's Week
UPDATE `quest_template` SET `PrevQuestId`=1468 WHERE `Id`=29106 AND `PrevQuestId`=0; -- The Biggest Diamond Ever! needs 1468 Children's Week
UPDATE `quest_template` SET `PrevQuestId`=1468 WHERE `Id`=29107 AND `PrevQuestId`=0; -- Malfurion Has Returned! needs 1468 Children's Week
UPDATE `quest_template` SET `PrevQuestId`=29115 WHERE `Id`=29118 AND `PrevQuestId`=0; -- Follow That Cat needs 29115 The Hunter's Revenge
UPDATE `quest_template` SET `PrevQuestId`=172 WHERE `Id`=29146 AND `PrevQuestId`=0; -- Ridin' the Rocketway needs 172 Children's Week
UPDATE `quest_template` SET `PrevQuestId`=29152 WHERE `Id`=29153 AND `PrevQuestId`=0; -- Booty Bay's Interests needs 29152 Making Contact
UPDATE `quest_template` SET `PrevQuestId`=172 WHERE `Id`=29167 AND `PrevQuestId`=0; -- The Banshee Queen needs 172 Children's Week
UPDATE `quest_template` SET `PrevQuestId`=172 WHERE `Id`=29176 AND `PrevQuestId`=0; -- The Fallen Chieftain needs 172 Children's Week
UPDATE `quest_template` SET `PrevQuestId`=25560 WHERE `Id`=29177 AND `PrevQuestId`=0; -- Vigilance on Wings needs 25560 Egg Wave
UPDATE `quest_template` SET `PrevQuestId`=29200 WHERE `Id`=29202 AND `PrevQuestId`=0; -- The Fate of Runetotem needs 29200 Leyara
UPDATE `quest_template` SET `PrevQuestId`=26386 WHERE `Id`=29208 AND `PrevQuestId`=0; -- An Old Friend needs 26386 Surkhan
UPDATE `quest_template` SET `PrevQuestId`=29227 WHERE `Id`=29229 AND `PrevQuestId`=0; -- Follow That Cat needs 29227 The Hunter's Revenge
UPDATE `quest_template` SET `PrevQuestId`=29250 WHERE `Id`=29251 AND `PrevQuestId`=0; -- Booty Bay's Interests needs 29250 Making Contact
UPDATE `quest_template` SET `PrevQuestId`=29281 WHERE `Id`=29263 AND `PrevQuestId`=0; -- A Bitter Pill needs 29281 Additional Armaments
UPDATE `quest_template` SET `PrevQuestId`=29279 WHERE `Id`=29280 AND `PrevQuestId`=0; -- Nourishing Waters needs 29279 Filling the Moonwell
UPDATE `quest_template` SET `PrevQuestId`=29281 WHERE `Id`=29282 AND `PrevQuestId`=0; -- Well Armed needs 29281 Additional Armaments
UPDATE `quest_template` SET `PrevQuestId`=29283 WHERE `Id`=29284 AND `PrevQuestId`=0; -- Aid of the Ancients needs 29283 Calling the Ancients
UPDATE `quest_template` SET `PrevQuestId`=29203 WHERE `Id`=29298 AND `PrevQuestId`=0; -- A Smoke-Stained Locket needs 29203 Into the Depths
UPDATE `quest_template` SET `PrevQuestId`=29336 WHERE `Id`=29328 AND `PrevQuestId`=0; -- Elemental Bonds: Desire needs 29336 Into Coaxing Tides
UPDATE `quest_template` SET `PrevQuestId`=29337 WHERE `Id`=29329 AND `PrevQuestId`=0; -- Elemental Bonds: Patience needs 29337 Into Constant Earth
UPDATE `quest_template` SET `PrevQuestId`=29327 WHERE `Id`=29336 AND `PrevQuestId`=0; -- Into Coaxing Tides needs 29327 Elemental Bonds: Doubt
UPDATE `quest_template` SET `PrevQuestId`=11409 WHERE `Id`=29396 AND `PrevQuestId`=0; -- A New Supplier of Souvenirs needs 11409 Now This is Ram Racing... Almost.
UPDATE `quest_template` SET `PrevQuestId`=11318 WHERE `Id`=29397 AND `PrevQuestId`=0; -- A New Supplier of Souvenirs needs 11318 Now This is Ram Racing... Almost.
UPDATE `quest_template` SET `PrevQuestId`=10253 WHERE `Id`=29595 AND `PrevQuestId`=0; -- Everything Will Be Alright needs 10253 Levixus the Soul Caller
UPDATE `quest_template` SET `PrevQuestId`=29618 WHERE `Id`=29619 AND `PrevQuestId`=0; -- A Courteous Guest needs 29618 The High Elder
UPDATE `quest_template` SET `PrevQuestId`=29620 WHERE `Id`=29622 AND `PrevQuestId`=0; -- Your Training Starts Now needs 29620 The Great Banquet
UPDATE `quest_template` SET `PrevQuestId`=29620 WHERE `Id`=29626 AND `PrevQuestId`=0; -- Groundskeeper Wu needs 29620 The Great Banquet
UPDATE `quest_template` SET `PrevQuestId`=29627 WHERE `Id`=29628 AND `PrevQuestId`=0; -- A Strong Back needs 29627 A Proper Weapon
UPDATE `quest_template` SET `PrevQuestId`=29627 WHERE `Id`=29629 AND `PrevQuestId`=0; -- A Steady Hand needs 29627 A Proper Weapon
UPDATE `quest_template` SET `PrevQuestId`=29627 WHERE `Id`=29630 AND `PrevQuestId`=0; -- And a Heavy Fist needs 29627 A Proper Weapon
UPDATE `quest_template` SET `PrevQuestId`=29627 WHERE `Id`=29631 AND `PrevQuestId`=0; -- Burning Bright needs 29627 A Proper Weapon
UPDATE `quest_template` SET `PrevQuestId`=29620 WHERE `Id`=29632 AND `PrevQuestId`=0; -- Becoming Battle-Ready needs 29620 The Great Banquet
UPDATE `quest_template` SET `PrevQuestId`=29632 WHERE `Id`=29633 AND `PrevQuestId`=0; -- Zhi-Zhi, the Dextrous needs 29632 Becoming Battle-Ready
UPDATE `quest_template` SET `PrevQuestId`=29632 WHERE `Id`=29634 AND `PrevQuestId`=0; -- Husshun, the Wizened needs 29632 Becoming Battle-Ready
UPDATE `quest_template` SET `PrevQuestId`=29586 WHERE `Id`=29670 AND `PrevQuestId`=0; -- Maul Gormal needs 29586 The Splintered Path
UPDATE `quest_template` SET `PrevQuestId`=29691 WHERE `Id`=29692 AND `PrevQuestId`=0; -- Bring Me Another Shrubbery! needs 29691 Bring Me A Shrubbery!
UPDATE `quest_template` SET `PrevQuestId`=31769 WHERE `Id`=29694 AND `PrevQuestId`=0; -- Regroup! needs 31769 The Final Blow!
UPDATE `quest_template` SET `PrevQuestId`=31230 WHERE `Id`=29716 AND `PrevQuestId`=0; -- The Double Hozen Dare needs 31230 Welcome to Dawn's Blossom
UPDATE `quest_template` SET `PrevQuestId`=31230 WHERE `Id`=29717 AND `PrevQuestId`=0; -- Down Kitty! needs 31230 Welcome to Dawn's Blossom
UPDATE `quest_template` SET `PrevQuestId`=29733 WHERE `Id`=29725 AND `PrevQuestId`=0; -- SI:7 Report: Fire From the Sky needs 29733 SI:7 Report: Lost in the Woods
UPDATE `quest_template` SET `PrevQuestId`=29725 WHERE `Id`=29726 AND `PrevQuestId`=0; -- SI:7 Report: Hostile Natives needs 29725 SI:7 Report: Fire From the Sky
UPDATE `quest_template` SET `PrevQuestId`=29726 WHERE `Id`=29727 AND `PrevQuestId`=0; -- SI:7 Report: Take No Prisoners needs 29726 SI:7 Report: Hostile Natives
UPDATE `quest_template` SET `PrevQuestId`=29971 WHERE `Id`=29730 AND `PrevQuestId`=0; -- Scouting Report: Hostile Natives needs 29971 The Scouts Return
UPDATE `quest_template` SET `PrevQuestId`=29730 WHERE `Id`=29731 AND `PrevQuestId`=0; -- Scouting Report: On the Right Track needs 29730 Scouting Report: Hostile Natives
UPDATE `quest_template` SET `PrevQuestId`=29894 WHERE `Id`=29733 AND `PrevQuestId`=0; -- SI:7 Report: Lost in the Woods needs 29894 Spirits of the Water
UPDATE `quest_template` SET `PrevQuestId`=31774 WHERE `Id`=29743 AND `PrevQuestId`=0; -- Monstrosity needs 31774 Seeking Zin'jun
UPDATE `quest_template` SET `PrevQuestId`=29749 WHERE `Id`=29750 AND `PrevQuestId`=0; -- Vessels of the Spirit needs 29749 An Urgent Plea
UPDATE `quest_template` SET `PrevQuestId`=29749 WHERE `Id`=29752 AND `PrevQuestId`=0; -- The Wayward Dead needs 29749 An Urgent Plea
UPDATE `quest_template` SET `PrevQuestId`=29750 WHERE `Id`=29753 AND `PrevQuestId`=0; -- Back to Nature needs 29750 Vessels of the Spirit
UPDATE `quest_template` SET `PrevQuestId`=31999 WHERE `Id`=29815 AND `PrevQuestId`=0; -- Forensic Science needs 31999 Nazgrim's Command
UPDATE `quest_template` SET `PrevQuestId`=31999 WHERE `Id`=29821 AND `PrevQuestId`=0; -- Missed Me By... That Much! needs 31999 Nazgrim's Command
UPDATE `quest_template` SET `PrevQuestId`=29731 WHERE `Id`=29823 AND `PrevQuestId`=0; -- Scouting Report: The Friend of My Enemy needs 29731 Scouting Report: On the Right Track
UPDATE `quest_template` SET `PrevQuestId`=29823 WHERE `Id`=29824 AND `PrevQuestId`=0; -- Scouting Report: Like Jinyu in a Barrel needs 29823 Scouting Report: The Friend of My Enemy
UPDATE `quest_template` SET `PrevQuestId`=12730 WHERE `Id`=29833 AND `PrevQuestId`=0; -- Unfinished Business needs 12730 Convocation at Zol'Heb
UPDATE `quest_template` SET `PrevQuestId`=31230 WHERE `Id`=29865 AND `PrevQuestId`=0; -- The Silkwood Road needs 31230 Welcome to Dawn's Blossom
UPDATE `quest_template` SET `PrevQuestId`=31230 WHERE `Id`=29866 AND `PrevQuestId`=0; -- The Threads that Stick needs 31230 Welcome to Dawn's Blossom
UPDATE `quest_template` SET `PrevQuestId`=29907 WHERE `Id`=29877 AND `PrevQuestId`=0; -- A Poor Grasp of the Basics needs 29907 Chen and Li Li
UPDATE `quest_template` SET `PrevQuestId`=29562 WHERE `Id`=29883 AND `PrevQuestId`=0; -- The Pearlfin Situation needs 29562 Jailbreak
UPDATE `quest_template` SET `PrevQuestId`=29727 WHERE `Id`=29888 AND `PrevQuestId`=0; -- Seek Out the Lorewalker needs 29727 SI:7 Report: Take No Prisoners
UPDATE `quest_template` SET `PrevQuestId`=31130 WHERE `Id`=29891 AND `PrevQuestId`=0; -- Potency needs 31130 A Visit with Lorewalker Cho
UPDATE `quest_template` SET `PrevQuestId`=31130 WHERE `Id`=29892 AND `PrevQuestId`=0; -- Body needs 31130 A Visit with Lorewalker Cho
UPDATE `quest_template` SET `PrevQuestId`=31130 WHERE `Id`=29893 AND `PrevQuestId`=0; -- Hue needs 31130 A Visit with Lorewalker Cho
UPDATE `quest_template` SET `PrevQuestId`=29890 WHERE `Id`=29898 AND `PrevQuestId`=0; -- Sacred Waters needs 29890 Finding Your Center
UPDATE `quest_template` SET `PrevQuestId`=29890 WHERE `Id`=29899 AND `PrevQuestId`=0; -- Rest in Peace needs 29890 Finding Your Center
UPDATE `quest_template` SET `PrevQuestId`=29890 WHERE `Id`=29900 AND `PrevQuestId`=0; -- An Ancient Legend needs 29890 Finding Your Center
UPDATE `quest_template` SET `PrevQuestId`=29904 WHERE `Id`=29906 AND `PrevQuestId`=0; -- Carp Diem needs 29904 Bigger Fish to Fry
UPDATE `quest_template` SET `PrevQuestId`=29909 WHERE `Id`=29910 AND `PrevQuestId`=0; -- Rampaging Rodents needs 29909 Low Turnip Turnout
UPDATE `quest_template` SET `PrevQuestId`=29912 WHERE `Id`=29913 AND `PrevQuestId`=0; -- The Meat They'll Eat needs 29912 The Fabulous Miss Fanny
UPDATE `quest_template` SET `PrevQuestId`=29912 WHERE `Id`=29914 AND `PrevQuestId`=0; -- Back to the Sty needs 29912 The Fabulous Miss Fanny
UPDATE `quest_template` SET `PrevQuestId`=29915 WHERE `Id`=29916 AND `PrevQuestId`=0; -- Piercing Talons and Slavering Jaws needs 29915 A Neighbor's Duty
UPDATE `quest_template` SET `PrevQuestId`=29915 WHERE `Id`=29917 AND `PrevQuestId`=0; -- Lupello needs 29915 A Neighbor's Duty
UPDATE `quest_template` SET `PrevQuestId`=29918 WHERE `Id`=29919 AND `PrevQuestId`=0; -- Great Minds Drink Alike needs 29918 A Lesson in Bravery
UPDATE `quest_template` SET `PrevQuestId`=31167 WHERE `Id`=29924 AND `PrevQuestId`=0; -- Kill Kher Shan needs 31167 Family Tree
UPDATE `quest_template` SET `PrevQuestId`=29928 WHERE `Id`=29926 AND `PrevQuestId`=0; -- Calamity Jade needs 29928 I Have No Jade And I Must Scream
UPDATE `quest_template` SET `PrevQuestId`=29928 WHERE `Id`=29927 AND `PrevQuestId`=0; -- Mann's Man needs 29928 I Have No Jade And I Must Scream
UPDATE `quest_template` SET `PrevQuestId`=29925 WHERE `Id`=29928 AND `PrevQuestId`=0; -- I Have No Jade And I Must Scream needs 29925 All We Can Spare
UPDATE `quest_template` SET `PrevQuestId`=29930 WHERE `Id`=29931 AND `PrevQuestId`=0; -- The Serpent's Heart needs 29930 What's Mined Is Yours
UPDATE `quest_template` SET `PrevQuestId`=31167 WHERE `Id`=29933 AND `PrevQuestId`=0; -- The Bees' Knees needs 31167 Family Tree
UPDATE `quest_template` SET `PrevQuestId`=29941 WHERE `Id`=29937 AND `PrevQuestId`=0; -- Furious Fowl needs 29941 Beyond the Horizon
UPDATE `quest_template` SET `PrevQuestId`=29937 WHERE `Id`=29942 AND `PrevQuestId`=0; -- Silly Wikket, Slickies are for Hozen needs 29937 Furious Fowl
UPDATE `quest_template` SET `PrevQuestId`=29824 WHERE `Id`=29943 AND `PrevQuestId`=0; -- Guerrillas in our Midst needs 29824 Scouting Report: Like Jinyu in a Barrel
UPDATE `quest_template` SET `PrevQuestId`=29919 WHERE `Id`=29944 AND `PrevQuestId`=0; -- Leaders Among Breeders needs 29919 Great Minds Drink Alike
UPDATE `quest_template` SET `PrevQuestId`=29919 WHERE `Id`=29945 AND `PrevQuestId`=0; -- Yellow and Red Make Orange needs 29919 Great Minds Drink Alike
UPDATE `quest_template` SET `PrevQuestId`=29944 WHERE `Id`=29948 AND `PrevQuestId`=0; -- Thieves to the Core needs 29944 Leaders Among Breeders
UPDATE `quest_template` SET `PrevQuestId`=29949 WHERE `Id`=29951 AND `PrevQuestId`=0; -- Muddy Water needs 29949 Legacy
UPDATE `quest_template` SET `PrevQuestId`=29950 WHERE `Id`=29952 AND `PrevQuestId`=0; -- Broken Dreams needs 29950 Li Li's Day Off
UPDATE `quest_template` SET `PrevQuestId`=29984 WHERE `Id`=29985 AND `PrevQuestId`=0; -- They Will Be Mist needs 29984 Unyielding Fists: Trial of Bamboo
UPDATE `quest_template` SET `PrevQuestId`=29984 WHERE `Id`=29986 AND `PrevQuestId`=0; -- Fog Wards needs 29984 Unyielding Fists: Trial of Bamboo
UPDATE `quest_template` SET `PrevQuestId`=29989 WHERE `Id`=29990 AND `PrevQuestId`=0; -- Training and Discipline needs 29989 Unyielding Fists: Trial of Stone
UPDATE `quest_template` SET `PrevQuestId`=29984 WHERE `Id`=29992 AND `PrevQuestId`=0; -- Tenderpaw By Name, Tender Paw By Reputation needs 29984 Unyielding Fists: Trial of Bamboo
UPDATE `quest_template` SET `PrevQuestId`=29866 WHERE `Id`=29993 AND `PrevQuestId`=0; -- Find the Boy needs 29866 The Threads that Stick
UPDATE `quest_template` SET `PrevQuestId`=29932 WHERE `Id`=29998 AND `PrevQuestId`=0; -- The Librarian's Quandary needs 29932 The Temple of the Jade Serpent
UPDATE `quest_template` SET `PrevQuestId`=29932 WHERE `Id`=29999 AND `PrevQuestId`=0; -- The Rider's Bind needs 29932 The Temple of the Jade Serpent
UPDATE `quest_template` SET `PrevQuestId`=31511 WHERE `Id`=30006 AND `PrevQuestId`=0; -- The Darkness Around Us needs 31511 A Witness to History
UPDATE `quest_template` SET `PrevQuestId`=30048 WHERE `Id`=30029 AND `PrevQuestId`=0; -- Wee Little Shenanigans needs 30048 Li Li and the Grain
UPDATE `quest_template` SET `PrevQuestId`=30048 WHERE `Id`=30030 AND `PrevQuestId`=0; -- Out of Sprite needs 30048 Li Li and the Grain
UPDATE `quest_template` SET `PrevQuestId`=30046 WHERE `Id`=30049 AND `PrevQuestId`=0; -- Doesn't Hold Water needs 30046 Chen's Resolution
UPDATE `quest_template` SET `PrevQuestId`=30046 WHERE `Id`=30050 AND `PrevQuestId`=0; -- Gardener Fran and the Watering Can needs 30046 Chen's Resolution
UPDATE `quest_template` SET `PrevQuestId`=30049 WHERE `Id`=30051 AND `PrevQuestId`=0; -- The Great Water Hunt needs 30049 Doesn't Hold Water
UPDATE `quest_template` SET `PrevQuestId`=30046 WHERE `Id`=30052 AND `PrevQuestId`=0; -- Weed War needs 30046 Chen's Resolution
UPDATE `quest_template` SET `PrevQuestId`=30046 WHERE `Id`=30053 AND `PrevQuestId`=0; -- Hop Hunting needs 30046 Chen's Resolution
UPDATE `quest_template` SET `PrevQuestId`=30046 WHERE `Id`=30054 AND `PrevQuestId`=0; -- Enough is Ookin' Enough needs 30046 Chen's Resolution
UPDATE `quest_template` SET `PrevQuestId`=30046 WHERE `Id`=30056 AND `PrevQuestId`=0; -- The Farmer's Daughter needs 30046 Chen's Resolution
UPDATE `quest_template` SET `PrevQuestId`=30059 WHERE `Id`=30058 AND `PrevQuestId`=0; -- Mothallus! needs 30059 The Moth Rebellion
UPDATE `quest_template` SET `PrevQuestId`=30074 WHERE `Id`=30075 AND `PrevQuestId`=0; -- Clear the Way needs 30074 Knocking on the Door
UPDATE `quest_template` SET `PrevQuestId`=30074 WHERE `Id`=30076 AND `PrevQuestId`=0; -- The Fanciest Water needs 30074 Knocking on the Door
UPDATE `quest_template` SET `PrevQuestId`=30074 WHERE `Id`=30077 AND `PrevQuestId`=0; -- Barrels, Man needs 30074 Knocking on the Door
UPDATE `quest_template` SET `PrevQuestId`=30091 WHERE `Id`=30083 AND `PrevQuestId`=0; -- Securing the Province needs 30091 Tears of Pandaria
UPDATE `quest_template` SET `PrevQuestId`=30091 WHERE `Id`=30084 AND `PrevQuestId`=0; -- Borderlands needs 30091 Tears of Pandaria
UPDATE `quest_template` SET `PrevQuestId`=30081 WHERE `Id`=30088 AND `PrevQuestId`=0; -- Why So Serious? needs 30081 Materia Medica
UPDATE `quest_template` SET `PrevQuestId`=30088 WHERE `Id`=30089 AND `PrevQuestId`=0; -- Apply Directly to the Forehead needs 30088 Why So Serious?
UPDATE `quest_template` SET `PrevQuestId`=30089 WHERE `Id`=30090 AND `PrevQuestId`=0; -- Zhu's Despair needs 30089 Apply Directly to the Forehead
UPDATE `quest_template` SET `PrevQuestId`=30101 WHERE `Id`=30102 AND `PrevQuestId`=0; -- The Hour of Twilight needs 30101 The Path to the Dragon Soul
UPDATE `quest_template` SET `PrevQuestId`=30096 WHERE `Id`=30104 AND `PrevQuestId`=0; -- Documenting the Timeways needs 30096 Murozond
UPDATE `quest_template` SET `PrevQuestId`=30101 WHERE `Id`=30105 AND `PrevQuestId`=0; -- The Twilight Prophet needs 30101 The Path to the Dragon Soul
UPDATE `quest_template` SET `PrevQuestId`=30078 WHERE `Id`=30117 AND `PrevQuestId`=0; -- Stoneplow Thirsts needs 30078 Cleaning House
UPDATE `quest_template` SET `PrevQuestId`=30179 WHERE `Id`=30123 AND `PrevQuestId`=0; -- Skitterer Stew needs 30179 Poisoned!
UPDATE `quest_template` SET `PrevQuestId`=30179 WHERE `Id`=30124 AND `PrevQuestId`=0; -- Blind Them! needs 30179 Poisoned!
UPDATE `quest_template` SET `PrevQuestId`=30090 WHERE `Id`=30133 AND `PrevQuestId`=0; -- Into the Wilds needs 30090 Zhu's Despair
UPDATE `quest_template` SET `PrevQuestId`=30142 WHERE `Id`=30143 AND `PrevQuestId`=0; -- They Grow Like Weeds needs 30142 It's A...
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30160 AND `PrevQuestId`=0; -- A Ruby Shard for Ella needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30051 WHERE `Id`=30172 AND `PrevQuestId`=0; -- Barreling Along needs 30051 The Great Water Hunt
UPDATE `quest_template` SET `PrevQuestId`=30090 WHERE `Id`=30178 AND `PrevQuestId`=0; -- Into the Wilds needs 30090 Zhu's Despair
UPDATE `quest_template` SET `PrevQuestId`=30181 WHERE `Id`=30184 AND `PrevQuestId`=0; -- Mushan Mastery: Darkhide needs 30181 Mushan Mastery
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30189 AND `PrevQuestId`=0; -- A Lovely Apple for Ella needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30132 WHERE `Id`=30229 AND `PrevQuestId`=0; -- The Greater Danger needs 30132 Going West
UPDATE `quest_template` SET `PrevQuestId`=30132 WHERE `Id`=30230 AND `PrevQuestId`=0; -- Re-Reclaim needs 30132 Going West
UPDATE `quest_template` SET `PrevQuestId`=31945 WHERE `Id`=30258 AND `PrevQuestId`=0; -- Mung-Mung's Vote I: A Hozen's Problem needs 31945 Learn and Grow VI: Gina's Vote
UPDATE `quest_template` SET `PrevQuestId`=30269 WHERE `Id`=30268 AND `PrevQuestId`=0; -- The Murksweats needs 30269 Unsafe Passage
UPDATE `quest_template` SET `PrevQuestId`=30133 WHERE `Id`=30269 AND `PrevQuestId`=0; -- Unsafe Passage needs 30133 Into the Wilds
UPDATE `quest_template` SET `PrevQuestId`=30269 WHERE `Id`=30270 AND `PrevQuestId`=0; -- Blinding the Riverblades needs 30269 Unsafe Passage
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30317 AND `PrevQuestId`=0; -- Water, Water Everywhere needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30318 AND `PrevQuestId`=0; -- Chasing the Chicken needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30319 AND `PrevQuestId`=0; -- Pest Problems needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30321 AND `PrevQuestId`=0; -- Weed War II needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30322 AND `PrevQuestId`=0; -- Money Matters needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30323 AND `PrevQuestId`=0; -- They Don't Even Wear Them needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30324 AND `PrevQuestId`=0; -- Not in Chee-Chee's Backyard needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30325 AND `PrevQuestId`=0; -- Where It Counts needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30326 AND `PrevQuestId`=0; -- The Kunzen Legend-Chief needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30327 AND `PrevQuestId`=0; -- You Have to Burn the Ropes needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30333 AND `PrevQuestId`=0; -- The Lesser of Two Evils needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30334 AND `PrevQuestId`=0; -- Stealing is Bad... Re-Stealing is OK needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30335 AND `PrevQuestId`=0; -- Stalling the Ravage needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30336 AND `PrevQuestId`=0; -- The Kunzen Hunter-Chief needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30337 AND `PrevQuestId`=0; -- Simian Sabotage needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30274 WHERE `Id`=30344 AND `PrevQuestId`=0; -- The Lost Dynasty needs 30274 The Arcanic Oubliette
UPDATE `quest_template` SET `PrevQuestId`=30274 WHERE `Id`=30350 AND `PrevQuestId`=0; -- Squirmy Delight needs 30274 The Arcanic Oubliette
UPDATE `quest_template` SET `PrevQuestId`=30348 WHERE `Id`=30363 AND `PrevQuestId`=0; -- Going on the Offensive needs 30348 Immortality?
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30379 AND `PrevQuestId`=0; -- A Ruby Shard for Gina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30380 AND `PrevQuestId`=0; -- A Lovely Apple for Gina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30381 AND `PrevQuestId`=0; -- A Jade Cat for Ella needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30382 AND `PrevQuestId`=0; -- A Blue Feather for Ella needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30383 AND `PrevQuestId`=0; -- A Marsh Lily for Ella needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30274 WHERE `Id`=30384 AND `PrevQuestId`=0; -- Blind Them! needs 30274 The Arcanic Oubliette
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30386 AND `PrevQuestId`=0; -- A Dish for Ella needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30387 AND `PrevQuestId`=0; -- A Jade Cat for Gina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30388 AND `PrevQuestId`=0; -- A Blue Feather for Gina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30389 AND `PrevQuestId`=0; -- A Marsh Lily for Gina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30390 AND `PrevQuestId`=0; -- A Dish for Gina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30391 AND `PrevQuestId`=0; -- A Ruby Shard for Old Hillpaw needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30392 AND `PrevQuestId`=0; -- A Lovely Apple for Old Hillpaw needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30393 AND `PrevQuestId`=0; -- A Jade Cat for Old Hillpaw needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30394 AND `PrevQuestId`=0; -- A Blue Feather for Old Hillpaw needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30395 AND `PrevQuestId`=0; -- A Marsh Lily for Old Hillpaw needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30396 AND `PrevQuestId`=0; -- A Dish for Old Hillpaw needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30397 AND `PrevQuestId`=0; -- A Ruby Shard for Chee Chee needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30398 AND `PrevQuestId`=0; -- A Lovely Apple for Chee Chee needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30399 AND `PrevQuestId`=0; -- A Jade Cat for Chee Chee needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30400 AND `PrevQuestId`=0; -- A Blue Feather for Chee Chee needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30401 AND `PrevQuestId`=0; -- A Marsh Lily for Chee Chee needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30402 AND `PrevQuestId`=0; -- A Dish for Chee Chee needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30403 AND `PrevQuestId`=0; -- A Ruby Shard for Sho needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30404 AND `PrevQuestId`=0; -- A Lovely Apple for Sho needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30405 AND `PrevQuestId`=0; -- A Jade Cat for Sho needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30406 AND `PrevQuestId`=0; -- A Blue Feather for Sho needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30407 AND `PrevQuestId`=0; -- A Marsh Lily for Sho needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30408 AND `PrevQuestId`=0; -- A Dish for Sho needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30409 AND `PrevQuestId`=0; -- A Ruby Shard for Haohan needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30410 AND `PrevQuestId`=0; -- A Lovely Apple for Haohan needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30411 AND `PrevQuestId`=0; -- A Jade Cat for Haohan needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30412 AND `PrevQuestId`=0; -- A Blue Feather for Haohan needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30413 AND `PrevQuestId`=0; -- A Marsh Lily for Haohan needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30414 AND `PrevQuestId`=0; -- A Dish for Haohan needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30416 AND `PrevQuestId`=0; -- A Ruby Shard for Farmer Fung needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30417 AND `PrevQuestId`=0; -- A Lovely Apple for Farmer Fung needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30418 AND `PrevQuestId`=0; -- A Jade Cat for Farmer Fung needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30419 AND `PrevQuestId`=0; -- A Blue Feather for Farmer Fung needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30420 AND `PrevQuestId`=0; -- A Marsh Lily for Farmer Fung needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30421 AND `PrevQuestId`=0; -- A Dish for Farmer Fung needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30422 AND `PrevQuestId`=0; -- A Ruby Shard for Fish needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30423 AND `PrevQuestId`=0; -- A Lovely Apple for Fish needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30424 AND `PrevQuestId`=0; -- A Jade Cat for Fish needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30425 AND `PrevQuestId`=0; -- A Blue Feather for Fish needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30426 AND `PrevQuestId`=0; -- A Marsh Lily for Fish needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30427 AND `PrevQuestId`=0; -- A Dish for Fish needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30428 AND `PrevQuestId`=0; -- A Ruby Shard for Tina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30429 AND `PrevQuestId`=0; -- A Lovely Apple for Tina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30430 AND `PrevQuestId`=0; -- A Jade Cat for Tina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30431 AND `PrevQuestId`=0; -- A Blue Feather for Tina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30432 AND `PrevQuestId`=0; -- A Marsh Lily for Tina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30433 AND `PrevQuestId`=0; -- A Dish for Tina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30439 AND `PrevQuestId`=0; -- A Dish for Jogu needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30470 AND `PrevQuestId`=0; -- A Gift For Tina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30471 AND `PrevQuestId`=0; -- A Gift For Chee Chee needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30472 AND `PrevQuestId`=0; -- A Gift For Sho needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30473 AND `PrevQuestId`=0; -- A Gift For Fish needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30474 AND `PrevQuestId`=0; -- A Gift For Ella needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30475 AND `PrevQuestId`=0; -- A Gift For Fung needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30476 AND `PrevQuestId`=0; -- A Gift For Old Hillpaw needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30477 AND `PrevQuestId`=0; -- A Gift For Haohan needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30478 AND `PrevQuestId`=0; -- A Gift For Jogu needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=30479 AND `PrevQuestId`=0; -- A Gift For Gina needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30000 WHERE `Id`=30498 AND `PrevQuestId`=0; -- Get Back Here! needs 30000 The Jade Serpent
UPDATE `quest_template` SET `PrevQuestId`=31303 WHERE `Id`=30502 AND `PrevQuestId`=0; -- Jaded Heart needs 31303 The Seal is Broken
UPDATE `quest_template` SET `PrevQuestId`=31303 WHERE `Id`=30504 AND `PrevQuestId`=0; -- Emergency Response needs 31303 The Seal is Broken
UPDATE `quest_template` SET `PrevQuestId`=31946 WHERE `Id`=30517 AND `PrevQuestId`=0; -- Farmer Fung's Vote I: Yak Attack needs 31946 Mung-Mung's Vote III: The Great Carrot Caper
UPDATE `quest_template` SET `PrevQuestId`=31947 WHERE `Id`=30519 AND `PrevQuestId`=0; -- Nana's Vote I: Nana's Secret Recipe needs 31947 Farmer Fung's Vote III: Crazy For Cabbage
UPDATE `quest_template` SET `PrevQuestId`=31949 WHERE `Id`=30521 AND `PrevQuestId`=0; -- Haohan's Vote I: Bungalow Break-In needs 31949 Nana's Vote III: Witchberry Julep
UPDATE `quest_template` SET `PrevQuestId`=30522 WHERE `Id`=30525 AND `PrevQuestId`=0; -- Haohan's Vote III: Pure Poison needs 30522 Haohan's Vote II: The Real Culprits
UPDATE `quest_template` SET `PrevQuestId`=30525 WHERE `Id`=30527 AND `PrevQuestId`=0; -- Haohan's Vote IV: Melons For Felons needs 30525 Haohan's Vote III: Pure Poison
UPDATE `quest_template` SET `PrevQuestId`=30527 WHERE `Id`=30528 AND `PrevQuestId`=0; -- Haohan's Vote V: Chief Yip-Yip needs 30527 Haohan's Vote IV: Melons For Felons
UPDATE `quest_template` SET `PrevQuestId`=30528 WHERE `Id`=30529 AND `PrevQuestId`=0; -- Growing the Farm III: The Mossy Boulder needs 30528 Haohan's Vote V: Chief Yip-Yip
UPDATE `quest_template` SET `PrevQuestId`=30529 WHERE `Id`=30534 AND `PrevQuestId`=0; -- A Second Hand needs 30529 Growing the Farm III: The Mossy Boulder
UPDATE `quest_template` SET `PrevQuestId`=30252 WHERE `Id`=30535 AND `PrevQuestId`=0; -- Learn and Grow I: Seeds needs 30252 A Helping Hand
UPDATE `quest_template` SET `PrevQuestId`=30514 WHERE `Id`=30569 AND `PrevQuestId`=0; -- Trouble on the Farmstead needs 30514 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30515 WHERE `Id`=30570 AND `PrevQuestId`=0; -- Trouble on the Farmstead needs 30515 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30514 WHERE `Id`=30575 AND `PrevQuestId`=0; -- Round 'Em Up needs 30514 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30514 WHERE `Id`=30583 AND `PrevQuestId`=0; -- Blue Dwarf Needs Food Badly needs 30514 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30514 WHERE `Id`=30593 AND `PrevQuestId`=0; -- Deanimate the Reanimated needs 30514 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30515 WHERE `Id`=30594 AND `PrevQuestId`=0; -- Deanimate the Reanimated needs 30515 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30514 WHERE `Id`=30595 AND `PrevQuestId`=0; -- Profiting off of the Past needs 30514 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30603 WHERE `Id`=30600 AND `PrevQuestId`=0; -- No Pack Left Behind needs 30603 The Broketooth Ravage
UPDATE `quest_template` SET `PrevQuestId`=30603 WHERE `Id`=30604 AND `PrevQuestId`=0; -- Breaking Broketooth needs 30603 The Broketooth Ravage
UPDATE `quest_template` SET `PrevQuestId`=30605 WHERE `Id`=30606 AND `PrevQuestId`=0; -- Thumping Knucklethump needs 30605 Bros Before Hozen
UPDATE `quest_template` SET `PrevQuestId`=30999 WHERE `Id`=30618 AND `PrevQuestId`=0; -- Resupplying One Keg needs 30999 Path Less Traveled
UPDATE `quest_template` SET `PrevQuestId`=30514 WHERE `Id`=30619 AND `PrevQuestId`=0; -- Mogu?! Oh No-gu! needs 30514 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30515 WHERE `Id`=30620 AND `PrevQuestId`=0; -- Mogu?! Oh No-gu! needs 30515 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30999 WHERE `Id`=30621 AND `PrevQuestId`=0; -- They Stole My Luck! needs 30999 Path Less Traveled
UPDATE `quest_template` SET `PrevQuestId`=30241 WHERE `Id`=30622 AND `PrevQuestId`=0; -- The Swarm Begins needs 30241 Warn Stoneplow
UPDATE `quest_template` SET `PrevQuestId`=30626 WHERE `Id`=30627 AND `PrevQuestId`=0; -- The Savior of Stoneplow needs 30626 Retreat!
UPDATE `quest_template` SET `PrevQuestId`=30671 WHERE `Id`=30672 AND `PrevQuestId`=0; -- Balance needs 30671 Wisdom Has A Price
UPDATE `quest_template` SET `PrevQuestId`=30671 WHERE `Id`=30674 AND `PrevQuestId`=0; -- Balance Without Violence needs 30671 Wisdom Has A Price
UPDATE `quest_template` SET `PrevQuestId`=30669 WHERE `Id`=30691 AND `PrevQuestId`=0; -- Misery needs 30669 The Lorewalker on the Lake
UPDATE `quest_template` SET `PrevQuestId`=30612 WHERE `Id`=30692 AND `PrevQuestId`=0; -- The Burlap Trail: To Kota Basecamp needs 30612 The Leader Hozen
UPDATE `quest_template` SET `PrevQuestId`=30269 WHERE `Id`=30694 AND `PrevQuestId`=0; -- Tread Lightly needs 30269 Unsafe Passage
UPDATE `quest_template` SET `PrevQuestId`=30699 WHERE `Id`=30715 AND `PrevQuestId`=0; -- A Line Unbroken needs 30699 To Winter's Blossom
UPDATE `quest_template` SET `PrevQuestId`=30746 WHERE `Id`=30747 AND `PrevQuestId`=0; -- The Burlap Grind needs 30746 A Fair Trade
UPDATE `quest_template` SET `PrevQuestId`=30993 WHERE `Id`=30752 AND `PrevQuestId`=0; -- Unbelievable! needs 30993 Where are My Reinforcements?
UPDATE `quest_template` SET `PrevQuestId`=30992 WHERE `Id`=30768 AND `PrevQuestId`=0; -- My Husband... needs 30992 Finish This!
UPDATE `quest_template` SET `PrevQuestId`=30814 WHERE `Id`=30769 AND `PrevQuestId`=0; -- First Assault needs 30814 A Foot in the Door
UPDATE `quest_template` SET `PrevQuestId`=30814 WHERE `Id`=30770 AND `PrevQuestId`=0; -- Running Rampant needs 30814 A Foot in the Door
UPDATE `quest_template` SET `PrevQuestId`=30814 WHERE `Id`=30771 AND `PrevQuestId`=0; -- Perfect Pitch needs 30814 A Foot in the Door
UPDATE `quest_template` SET `PrevQuestId`=30777 WHERE `Id`=30778 AND `PrevQuestId`=0; -- Dust to Dust needs 30777 In Search of Suna
UPDATE `quest_template` SET `PrevQuestId`=30777 WHERE `Id`=30779 AND `PrevQuestId`=0; -- Slaying the Scavengers needs 30777 In Search of Suna
UPDATE `quest_template` SET `PrevQuestId`=30777 WHERE `Id`=30780 AND `PrevQuestId`=0; -- Totemic Research needs 30777 In Search of Suna
UPDATE `quest_template` SET `PrevQuestId`=30777 WHERE `Id`=30781 AND `PrevQuestId`=0; -- Last Toll of the Yaungol needs 30777 In Search of Suna
UPDATE `quest_template` SET `PrevQuestId`=30827 WHERE `Id`=30782 AND `PrevQuestId`=0; -- Spiteful Spirits needs 30827 What Lies Beneath
UPDATE `quest_template` SET `PrevQuestId`=30827 WHERE `Id`=30783 AND `PrevQuestId`=0; -- Hatred Becomes Us needs 30827 What Lies Beneath
UPDATE `quest_template` SET `PrevQuestId`=30787 WHERE `Id`=30788 AND `PrevQuestId`=0; -- Golgoss needs 30787 The Torches
UPDATE `quest_template` SET `PrevQuestId`=30787 WHERE `Id`=30789 AND `PrevQuestId`=0; -- Arconiss needs 30787 The Torches
UPDATE `quest_template` SET `PrevQuestId`=30815 WHERE `Id`=30790 AND `PrevQuestId`=0; -- Golgoss Hungers needs 30815 The Death of Me
UPDATE `quest_template` SET `PrevQuestId`=30815 WHERE `Id`=30791 AND `PrevQuestId`=0; -- Arconiss Thirsts needs 30815 The Death of Me
UPDATE `quest_template` SET `PrevQuestId`=30815 WHERE `Id`=30792 AND `PrevQuestId`=0; -- Orbiss Fades needs 30815 The Death of Me
UPDATE `quest_template` SET `PrevQuestId`=30684 WHERE `Id`=30797 AND `PrevQuestId`=0; -- It Was Almost Alive needs 30684 Seeker's Folly
UPDATE `quest_template` SET `PrevQuestId`=30794 WHERE `Id`=30806 AND `PrevQuestId`=0; -- The Scent of Life needs 30794 Emergency Care
UPDATE `quest_template` SET `PrevQuestId`=30794 WHERE `Id`=30807 AND `PrevQuestId`=0; -- By the Falls, For the Fallen needs 30794 Emergency Care
UPDATE `quest_template` SET `PrevQuestId`=30935 WHERE `Id`=30816 AND `PrevQuestId`=0; -- Checking In needs 30935 Fisherman's Tale
UPDATE `quest_template` SET `PrevQuestId`=30819 WHERE `Id`=30820 AND `PrevQuestId`=0; -- A Funeral needs 30819 Preparing the Remains
UPDATE `quest_template` SET `PrevQuestId`=30747 WHERE `Id`=30821 AND `PrevQuestId`=0; -- The Burlap Grind needs 30747 The Burlap Grind
UPDATE `quest_template` SET `PrevQuestId`=30467 WHERE `Id`=30834 AND `PrevQuestId`=0; -- Father and Child Reunion needs 30467 My Son...
UPDATE `quest_template` SET `PrevQuestId`=30887 WHERE `Id`=30888 AND `PrevQuestId`=0; -- Breach in the Defenses needs 30887 Unwelcome Intruders
UPDATE `quest_template` SET `PrevQuestId`=30887 WHERE `Id`=30889 AND `PrevQuestId`=0; -- Trap Setting needs 30887 Unwelcome Intruders
UPDATE `quest_template` SET `PrevQuestId`=30887 WHERE `Id`=30890 AND `PrevQuestId`=0; -- The Restless Watch needs 30887 Unwelcome Intruders
UPDATE `quest_template` SET `PrevQuestId`=30925 WHERE `Id`=30926 AND `PrevQuestId`=0; -- The Terrible Truth needs 30925 Niuzao's Price
UPDATE `quest_template` SET `PrevQuestId`=30925 WHERE `Id`=30927 AND `PrevQuestId`=0; -- Give Them Peace needs 30925 Niuzao's Price
UPDATE `quest_template` SET `PrevQuestId`=30925 WHERE `Id`=30928 AND `PrevQuestId`=0; -- A Trail of Fear needs 30925 Niuzao's Price
UPDATE `quest_template` SET `PrevQuestId`=30929 WHERE `Id`=30930 AND `PrevQuestId`=0; -- Pick a Yak needs 30929 Bad Yak
UPDATE `quest_template` SET `PrevQuestId`=30931 WHERE `Id`=30932 AND `PrevQuestId`=0; -- Father's Footsteps needs 30931 My Father's Crossbow
UPDATE `quest_template` SET `PrevQuestId`=30932 WHERE `Id`=30933 AND `PrevQuestId`=0; -- Seeking Father needs 30932 Father's Footsteps
UPDATE `quest_template` SET `PrevQuestId`=30935 WHERE `Id`=30942 AND `PrevQuestId`=0; -- Make A Fighter Out of Me needs 30935 Fisherman's Tale
UPDATE `quest_template` SET `PrevQuestId`=30935 WHERE `Id`=30943 AND `PrevQuestId`=0; -- Handle With Care needs 30935 Fisherman's Tale
UPDATE `quest_template` SET `PrevQuestId`=30935 WHERE `Id`=30944 AND `PrevQuestId`=0; -- It Takes A Village needs 30935 Fisherman's Tale
UPDATE `quest_template` SET `PrevQuestId`=30935 WHERE `Id`=30945 AND `PrevQuestId`=0; -- What's Yours Is Mine needs 30935 Fisherman's Tale
UPDATE `quest_template` SET `PrevQuestId`=30901 WHERE `Id`=30971 AND `PrevQuestId`=0; -- Taking Stock needs 30901 Along the Southern Front
UPDATE `quest_template` SET `PrevQuestId`=30972 WHERE `Id`=30973 AND `PrevQuestId`=0; -- Up In Flames needs 30972 Joining the Fight
UPDATE `quest_template` SET `PrevQuestId`=30973 WHERE `Id`=30975 AND `PrevQuestId`=0; -- The Taking of Dusklight Bridge needs 30973 Up In Flames
UPDATE `quest_template` SET `PrevQuestId`=30976 WHERE `Id`=30977 AND `PrevQuestId`=0; -- Grounded Welcome needs 30976 Joining the Hunt
UPDATE `quest_template` SET `PrevQuestId`=31065 WHERE `Id`=30981 AND `PrevQuestId`=0; -- Taoshi and Korvexxis needs 31065 Buried Beneath
UPDATE `quest_template` SET `PrevQuestId`=30991 WHERE `Id`=30992 AND `PrevQuestId`=0; -- Finish This! needs 30991 Do a Barrel Roll!
UPDATE `quest_template` SET `PrevQuestId`=30992 WHERE `Id`=30993 AND `PrevQuestId`=0; -- Where are My Reinforcements? needs 30992 Finish This!
UPDATE `quest_template` SET `PrevQuestId`=31006 WHERE `Id`=31009 AND `PrevQuestId`=0; -- Dead Zone needs 31006 The Klaxxi Council
UPDATE `quest_template` SET `PrevQuestId`=31066 WHERE `Id`=31018 AND `PrevQuestId`=0; -- Beneath the Heart of Fear needs 31066 A Cry From Darkness
UPDATE `quest_template` SET `PrevQuestId`=31066 WHERE `Id`=31019 AND `PrevQuestId`=0; -- Amber Is Life needs 31066 A Cry From Darkness
UPDATE `quest_template` SET `PrevQuestId`=31019 WHERE `Id`=31020 AND `PrevQuestId`=0; -- Feeding the Beast needs 31019 Amber Is Life
UPDATE `quest_template` SET `PrevQuestId`=31019 WHERE `Id`=31021 AND `PrevQuestId`=0; -- Living Amber needs 31019 Amber Is Life
UPDATE `quest_template` SET `PrevQuestId`=30976 WHERE `Id`=31032 AND `PrevQuestId`=0; -- Choking the Skies needs 30976 Joining the Hunt
UPDATE `quest_template` SET `PrevQuestId`=31065 WHERE `Id`=31063 AND `PrevQuestId`=0; -- Lao-Chin and Serevex needs 31065 Buried Beneath
UPDATE `quest_template` SET `PrevQuestId`=31065 WHERE `Id`=31064 AND `PrevQuestId`=0; -- Nurong and Rothek needs 31065 Buried Beneath
UPDATE `quest_template` SET `PrevQuestId`=31066 WHERE `Id`=31068 AND `PrevQuestId`=0; -- Sacred Recipe needs 31066 A Cry From Darkness
UPDATE `quest_template` SET `PrevQuestId`=31068 WHERE `Id`=31070 AND `PrevQuestId`=0; -- Daggers of the Great Ones needs 31068 Sacred Recipe
UPDATE `quest_template` SET `PrevQuestId`=31068 WHERE `Id`=31071 AND `PrevQuestId`=0; -- I Bring Us Great Shame needs 31068 Sacred Recipe
UPDATE `quest_template` SET `PrevQuestId`=31068 WHERE `Id`=31072 AND `PrevQuestId`=0; -- Rending Daggers needs 31068 Sacred Recipe
UPDATE `quest_template` SET `PrevQuestId`=31068 WHERE `Id`=31076 AND `PrevQuestId`=0; -- Fate of the Stormstouts needs 31068 Sacred Recipe
UPDATE `quest_template` SET `PrevQuestId`=31076 WHERE `Id`=31077 AND `PrevQuestId`=0; -- Evie Stormstout needs 31076 Fate of the Stormstouts
UPDATE `quest_template` SET `PrevQuestId`=31075 WHERE `Id`=31079 AND `PrevQuestId`=0; -- The Horror Comes A-Rising needs 31075 Sunset Kings
UPDATE `quest_template` SET `PrevQuestId`=31075 WHERE `Id`=31080 AND `PrevQuestId`=0; -- Fiery Wings needs 31075 Sunset Kings
UPDATE `quest_template` SET `PrevQuestId`=31075 WHERE `Id`=31081 AND `PrevQuestId`=0; -- Incantations Fae and Primal needs 31075 Sunset Kings
UPDATE `quest_template` SET `PrevQuestId`=31075 WHERE `Id`=31082 AND `PrevQuestId`=0; -- Great Vessel of Salvation needs 31075 Sunset Kings
UPDATE `quest_template` SET `PrevQuestId`=31084 WHERE `Id`=31086 AND `PrevQuestId`=0; -- Blood of Ancients needs 31084 Bind the Glamour
UPDATE `quest_template` SET `PrevQuestId`=31066 WHERE `Id`=31087 AND `PrevQuestId`=0; -- Extending Our Coverage needs 31066 A Cry From Darkness
UPDATE `quest_template` SET `PrevQuestId`=31087 WHERE `Id`=31088 AND `PrevQuestId`=0; -- Crime and Punishment needs 31087 Extending Our Coverage
UPDATE `quest_template` SET `PrevQuestId`=31087 WHERE `Id`=31090 AND `PrevQuestId`=0; -- Better With Age needs 31087 Extending Our Coverage
UPDATE `quest_template` SET `PrevQuestId`=31089 WHERE `Id`=31091 AND `PrevQuestId`=0; -- Reunited needs 31089 By the Sea, Nevermore
UPDATE `quest_template` SET `PrevQuestId`=31091 WHERE `Id`=31092 AND `PrevQuestId`=0; -- Feed or Be Eaten needs 31091 Reunited
UPDATE `quest_template` SET `PrevQuestId`=26801 WHERE `Id`=31146 AND `PrevQuestId`=0; -- Scribbled Scroll needs 26801 Scourge on our Perimeter
UPDATE `quest_template` SET `PrevQuestId`=31146 WHERE `Id`=31147 AND `PrevQuestId`=0; -- Tiger Palm needs 31146 Scribbled Scroll
UPDATE `quest_template` SET `PrevQuestId`=8325 WHERE `Id`=31170 AND `PrevQuestId`=0; -- Monk Training needs 8325 Reclaiming Sunstrider Isle
UPDATE `quest_template` SET `PrevQuestId`=31066 WHERE `Id`=31175 AND `PrevQuestId`=0; -- Skeer the Bloodseeker needs 31066 A Cry From Darkness
UPDATE `quest_template` SET `PrevQuestId`=31175 WHERE `Id`=31176 AND `PrevQuestId`=0; -- A Strange Appetite needs 31175 Skeer the Bloodseeker
UPDATE `quest_template` SET `PrevQuestId`=31175 WHERE `Id`=31177 AND `PrevQuestId`=0; -- Fine Dining needs 31175 Skeer the Bloodseeker
UPDATE `quest_template` SET `PrevQuestId`=31175 WHERE `Id`=31178 AND `PrevQuestId`=0; -- A Bloody Delight needs 31175 Skeer the Bloodseeker
UPDATE `quest_template` SET `PrevQuestId`=31265 WHERE `Id`=31182 AND `PrevQuestId`=0; -- You Otter Know needs 31265 Mazu's Breath
UPDATE `quest_template` SET `PrevQuestId`=31183 WHERE `Id`=31184 AND `PrevQuestId`=0; -- Old Age and Treachery needs 31183 Meet the Cap'n
UPDATE `quest_template` SET `PrevQuestId`=31183 WHERE `Id`=31185 AND `PrevQuestId`=0; -- Walking Dog needs 31183 Meet the Cap'n
UPDATE `quest_template` SET `PrevQuestId`=31183 WHERE `Id`=31186 AND `PrevQuestId`=0; -- Dog Food needs 31183 Meet the Cap'n
UPDATE `quest_template` SET `PrevQuestId`=31183 WHERE `Id`=31187 AND `PrevQuestId`=0; -- On the Crab needs 31183 Meet the Cap'n
UPDATE `quest_template` SET `PrevQuestId`=31183 WHERE `Id`=31188 AND `PrevQuestId`=0; -- Shark Week needs 31183 Meet the Cap'n
UPDATE `quest_template` SET `PrevQuestId`=31189 WHERE `Id`=31190 AND `PrevQuestId`=0; -- The Mariner's Revenge needs 31189 Reeltime Strategy
UPDATE `quest_template` SET `PrevQuestId`=31018 WHERE `Id`=31208 AND `PrevQuestId`=0; -- Venomous Intent needs 31018 Beneath the Heart of Fear
UPDATE `quest_template` SET `PrevQuestId`=31018 WHERE `Id`=31209 AND `PrevQuestId`=0; -- Dark Wings, Dark Things needs 31018 Beneath the Heart of Fear
UPDATE `quest_template` SET `PrevQuestId`=31018 WHERE `Id`=31210 AND `PrevQuestId`=0; -- A Shade of Dread needs 31018 Beneath the Heart of Fear
UPDATE `quest_template` SET `PrevQuestId`=29922 WHERE `Id`=31230 AND `PrevQuestId`=0; -- Welcome to Dawn's Blossom needs 29922 In Search of Wisdom
UPDATE `quest_template` SET `PrevQuestId`=29941 WHERE `Id`=31239 AND `PrevQuestId`=0; -- What's in a Name Name? needs 29941 Beyond the Horizon
UPDATE `quest_template` SET `PrevQuestId`=29879 WHERE `Id`=31241 AND `PrevQuestId`=0; -- Wicked Wikkets needs 29879 Swallowed Whole
UPDATE `quest_template` SET `PrevQuestId`=30515 WHERE `Id`=31251 AND `PrevQuestId`=0; -- Best Meals Anywhere! needs 30515 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=30515 WHERE `Id`=31256 AND `PrevQuestId`=0; -- Round 'Em Up needs 30515 Challenge Accepted
UPDATE `quest_template` SET `PrevQuestId`=31066 WHERE `Id`=31265 AND `PrevQuestId`=0; -- Mazu's Breath needs 31066 A Cry From Darkness
UPDATE `quest_template` SET `PrevQuestId`=31281 WHERE `Id`=31302 AND `PrevQuestId`=0; -- Ready for Greatness needs 31281 So You Want to Be a Chef...
UPDATE `quest_template` SET `PrevQuestId`=31312 WHERE `Id`=31313 AND `PrevQuestId`=0; -- Just A Folk Story needs 31312 The Old Map
UPDATE `quest_template` SET `PrevQuestId`=31303 WHERE `Id`=31319 AND `PrevQuestId`=0; -- Emergency Response needs 31303 The Seal is Broken
UPDATE `quest_template` SET `PrevQuestId`=31066 WHERE `Id`=31439 AND `PrevQuestId`=0; -- Dropping Our Signal needs 31066 A Cry From Darkness
UPDATE `quest_template` SET `PrevQuestId`=31441 WHERE `Id`=31465 AND `PrevQuestId`=0; -- Extracting Answers needs 31441 Corruption Runs Deep
UPDATE `quest_template` SET `PrevQuestId`=30118 WHERE `Id`=31489 AND `PrevQuestId`=0; -- Stranger in a Strange Land needs 30118 Patricide
UPDATE `quest_template` SET `PrevQuestId`=31536 WHERE `Id`=31535 AND `PrevQuestId`=0; -- Replenishing the Pantry needs 31536 Preserving Freshness
UPDATE `quest_template` SET `PrevQuestId`=31066 WHERE `Id`=31605 AND `PrevQuestId`=0; -- The Zan'thik Dig needs 31066 A Cry From Darkness
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31669 AND `PrevQuestId`=0; -- The Cabbage Test needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31670 AND `PrevQuestId`=0; -- That Dangling Carrot needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31671 AND `PrevQuestId`=0; -- Why Not Scallions? needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31672 AND `PrevQuestId`=0; -- A Pumpkin-y Perfume needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31673 AND `PrevQuestId`=0; -- Red Blossom Leeks, You Make the Croc-in' World Go Down needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31674 AND `PrevQuestId`=0; -- The Pink Turnip Challenge needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31675 AND `PrevQuestId`=0; -- The White Turnip Treatment needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=31065 WHERE `Id`=31687 AND `PrevQuestId`=0; -- Thinning the Sik'thik needs 31065 Buried Beneath
UPDATE `quest_template` SET `PrevQuestId`=31065 WHERE `Id`=31688 AND `PrevQuestId`=0; -- The Search for Restless Leng needs 31065 Buried Beneath
UPDATE `quest_template` SET `PrevQuestId`=31661 WHERE `Id`=31689 AND `PrevQuestId`=0; -- The Dreadsworn needs 31661 A Source of Terrifying Power
UPDATE `quest_template` SET `PrevQuestId`=30142 WHERE `Id`=31717 AND `PrevQuestId`=0; -- The Trainer's Challenge: Ace Longpaw needs 30142 It's A...
UPDATE `quest_template` SET `PrevQuestId`=30142 WHERE `Id`=31718 AND `PrevQuestId`=0; -- The Trainer's Challenge: Big Bao needs 30142 It's A...
UPDATE `quest_template` SET `PrevQuestId`=30142 WHERE `Id`=31719 AND `PrevQuestId`=0; -- The Trainer's Challenge: Ningna Darkwheel needs 30142 It's A...
UPDATE `quest_template` SET `PrevQuestId`=30142 WHERE `Id`=31720 AND `PrevQuestId`=0; -- The Trainer's Challenge: Suchi the Sweet needs 30142 It's A...
UPDATE `quest_template` SET `PrevQuestId`=30142 WHERE `Id`=31721 AND `PrevQuestId`=0; -- The Trainer's Challenge: Qua-Ro Whitebrow needs 30142 It's A...
UPDATE `quest_template` SET `PrevQuestId`=32030 WHERE `Id`=31782 AND `PrevQuestId`=0; -- Overthrone needs 32030 Once in a Hundred Lifetimes
UPDATE `quest_template` SET `PrevQuestId`=31728 WHERE `Id`=31889 AND `PrevQuestId`=0; -- Battle Pet Tamers: Kalimdor needs 31728 Bill Buckler
UPDATE `quest_template` SET `PrevQuestId`=31870 WHERE `Id`=31891 AND `PrevQuestId`=0; -- Battle Pet Tamers: Kalimdor needs 31870 Cassandra Kaboom
UPDATE `quest_template` SET `PrevQuestId`=30784 WHERE `Id`=31894 AND `PrevQuestId`=0; -- A Delicate Balance needs 30784 The Point of No Return
UPDATE `quest_template` SET `PrevQuestId`=31728 WHERE `Id`=31902 AND `PrevQuestId`=0; -- Battle Pet Tamers: Eastern Kingdoms needs 31728 Bill Buckler
UPDATE `quest_template` SET `PrevQuestId`=31870 WHERE `Id`=31903 AND `PrevQuestId`=0; -- Battle Pet Tamers: Eastern Kingdoms needs 31870 Cassandra Kaboom
UPDATE `quest_template` SET `PrevQuestId`=30516 WHERE `Id`=31936 AND `PrevQuestId`=0; -- The "Jinyu Princess" Irrigation System needs 30516 Growing the Farm I: A Little Problem
UPDATE `quest_template` SET `PrevQuestId`=30524 WHERE `Id`=31937 AND `PrevQuestId`=0; -- "Thunder King" Pest Repellers needs 30524 Growing the Farm II: Knock on Wood
UPDATE `quest_template` SET `PrevQuestId`=30529 WHERE `Id`=31938 AND `PrevQuestId`=0; -- The "Earth-Slasher" Master Plow needs 30529 Growing the Farm III: The Mossy Boulder
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31941 AND `PrevQuestId`=0; -- Squash Those Foul Odors needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31942 AND `PrevQuestId`=0; -- It's Melon Time needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30257 WHERE `Id`=31943 AND `PrevQuestId`=0; -- Which Berries? Witchberries. needs 30257 Learn and Grow V: Halfhill Market
UPDATE `quest_template` SET `PrevQuestId`=30259 WHERE `Id`=31946 AND `PrevQuestId`=0; -- Mung-Mung's Vote III: The Great Carrot Caper needs 30259 Mung-Mung's Vote II: Rotten to the Core
UPDATE `quest_template` SET `PrevQuestId`=31948 WHERE `Id`=31949 AND `PrevQuestId`=0; -- Nana's Vote III: Witchberry Julep needs 31948 Nana's Vote II: The Sacred Springs
UPDATE `quest_template` SET `PrevQuestId`=31897 WHERE `Id`=31977 AND `PrevQuestId`=0; -- The Returning Champion needs 31897 Grand Master Trixxy
UPDATE `quest_template` SET `PrevQuestId`=31769 WHERE `Id`=31978 AND `PrevQuestId`=0; -- Priorities! needs 31769 The Final Blow!
UPDATE `quest_template` SET `PrevQuestId`=31920 WHERE `Id`=31981 AND `PrevQuestId`=0; -- Exceeding Expectations needs 31920 Grand Master Antari
UPDATE `quest_template` SET `PrevQuestId`=31920 WHERE `Id`=31982 AND `PrevQuestId`=0; -- Exceeding Expectations needs 31920 Grand Master Antari
UPDATE `quest_template` SET `PrevQuestId`=31928 WHERE `Id`=31983 AND `PrevQuestId`=0; -- A Brief Reprieve needs 31928 Grand Master Payne
UPDATE `quest_template` SET `PrevQuestId`=31928 WHERE `Id`=31984 AND `PrevQuestId`=0; -- A Brief Reprieve needs 31928 Grand Master Payne
UPDATE `quest_template` SET `PrevQuestId`=30495 WHERE `Id`=32019 AND `PrevQuestId`=0; -- They Call Him... Stormstout needs 30495 Love's Labor
UPDATE `quest_template` SET `PrevQuestId`=30181 WHERE `Id`=32038 AND `PrevQuestId`=0; -- Stag Mastery needs 30181 Mushan Mastery
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32115 AND `PrevQuestId`=0; -- Shackles of the Past needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32118 AND `PrevQuestId`=0; -- Taking Advantage needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32119 AND `PrevQuestId`=0; -- It Is A Mystery needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32120 AND `PrevQuestId`=0; -- Legacy of Ogudei needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32121 AND `PrevQuestId`=0; -- The Spirit Trap needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32122 AND `PrevQuestId`=0; -- Ogudei's Lieutenants needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32123 AND `PrevQuestId`=0; -- Death on Two Legs needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32126 AND `PrevQuestId`=0; -- Tear It Up needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32136 AND `PrevQuestId`=0; -- Work Order: Fuel needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32138 AND `PrevQuestId`=0; -- Work Order: Lumber needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32140 AND `PrevQuestId`=0; -- Work Order: Iron needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32161 AND `PrevQuestId`=0; -- Beastmaster's Hunt: The Crane needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32162 AND `PrevQuestId`=0; -- Beastmaster's Hunt: The Tiger needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32163 AND `PrevQuestId`=0; -- Beastmaster's Hunt: The Crab needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32164 AND `PrevQuestId`=0; -- Beastmaster's Hunt: The Crane needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32165 AND `PrevQuestId`=0; -- Beastmaster's Hunt: The Tiger needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32166 AND `PrevQuestId`=0; -- Beastmaster's Hunt: The Crab needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32190 WHERE `Id`=32191 AND `PrevQuestId`=0; -- Ancient Guardians needs 32190 To Mogujia
UPDATE `quest_template` SET `PrevQuestId`=32190 WHERE `Id`=32192 AND `PrevQuestId`=0; -- Bloodlines needs 32190 To Mogujia
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32197 AND `PrevQuestId`=0; -- Mystery Meatloaf needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32189 WHERE `Id`=32198 AND `PrevQuestId`=0; -- One Magical, Flying Kingdom's Trash... needs 32189 A Shabby New Face
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32199 AND `PrevQuestId`=0; -- Krasarang Steampot needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32213 AND `PrevQuestId`=0; -- Old Enemies needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32214 AND `PrevQuestId`=0; -- Bilgewater Infiltrators needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32215 AND `PrevQuestId`=0; -- Heinous Sacrifice needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32216 AND `PrevQuestId`=0; -- Pterrible Ptorment needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32217 AND `PrevQuestId`=0; -- Dark Offerings needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32218 AND `PrevQuestId`=0; -- Ashes of the Enemy needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32219 AND `PrevQuestId`=0; -- Stone Cold needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32220 AND `PrevQuestId`=0; -- Soul Surrender needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32221 AND `PrevQuestId`=0; -- Storming the Beach needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32222 AND `PrevQuestId`=0; -- Wanted: Chief Engineer Cogwrench needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32223 AND `PrevQuestId`=0; -- Wanted: Lieutenant Ethan Jacobson needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32224 AND `PrevQuestId`=0; -- Rise No More! needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32225 AND `PrevQuestId`=0; -- The Call of Thunder needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32226 AND `PrevQuestId`=0; -- Into the Crypts needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32227 AND `PrevQuestId`=0; -- Preventing a Future Threat needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32236 AND `PrevQuestId`=0; -- Bug Off! needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32237 AND `PrevQuestId`=0; -- Precious Resource needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32238 AND `PrevQuestId`=0; -- Universal Remote-Explode needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32256 WHERE `Id`=32242 AND `PrevQuestId`=0; -- Buried Secrets needs 32256 Rise Of An Empire
UPDATE `quest_template` SET `PrevQuestId`=32190 WHERE `Id`=32244 AND `PrevQuestId`=0; -- The Korune needs 32190 To Mogujia
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32248 AND `PrevQuestId`=0; -- A Little Patience needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32251 AND `PrevQuestId`=0; -- Dagger in the Dark needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32252 AND `PrevQuestId`=0; -- Harbingers of the Loa needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32254 AND `PrevQuestId`=0; -- Manipulating the Saurok needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32255 AND `PrevQuestId`=0; -- De-Constructed needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32251 WHERE `Id`=32256 AND `PrevQuestId`=0; -- Rise Of An Empire needs 32251 Dagger in the Dark
UPDATE `quest_template` SET `PrevQuestId`=32242 WHERE `Id`=32257 AND `PrevQuestId`=0; -- Voice of the Gods needs 32242 Buried Secrets
UPDATE `quest_template` SET `PrevQuestId`=32212 WHERE `Id`=32258 AND `PrevQuestId`=0; -- Horde Quest Choice: PvP needs 32212 The Assault on Zeb'tula
UPDATE `quest_template` SET `PrevQuestId`=32644 WHERE `Id`=32260 AND `PrevQuestId`=0; -- Alliance Quest Choice: PvE needs 32644 The Assault on Shaol'mara
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32262 AND `PrevQuestId`=0; -- Captive Audience needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32264 AND `PrevQuestId`=0; -- Spellbound needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32265 AND `PrevQuestId`=0; -- Charged Moganite needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32266 AND `PrevQuestId`=0; -- Mana Manifestations needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32268 AND `PrevQuestId`=0; -- Tactical Mana Bombs needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32269 AND `PrevQuestId`=0; -- Breaking Down the Defenses needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32274 AND `PrevQuestId`=0; -- The Residents of Ihgaluk needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32275 AND `PrevQuestId`=0; -- Surgical Death needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32257 WHERE `Id`=32284 AND `PrevQuestId`=0; -- Someone You Should See needs 32257 Voice of the Gods
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32288 AND `PrevQuestId`=0; -- Bolstering the Defenses needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32293 AND `PrevQuestId`=0; -- Among the Bones needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32294 AND `PrevQuestId`=0; -- Raining Bones needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32299 AND `PrevQuestId`=0; -- Just Some Light Clean-Up Work needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32300 AND `PrevQuestId`=0; -- Disarming Irony needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32301 AND `PrevQuestId`=0; -- Old Enemies needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32302 AND `PrevQuestId`=0; -- Desconstruction needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32303 AND `PrevQuestId`=0; -- Made for War needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32304 AND `PrevQuestId`=0; -- High Recognition needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32258 WHERE `Id`=32305 AND `PrevQuestId`=0; -- Overpowered needs 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32318 WHERE `Id`=32319 AND `PrevQuestId`=0; -- Find Thrall! needs 32318 Regeneration Takes Time
UPDATE `quest_template` SET `PrevQuestId`=32355 WHERE `Id`=32321 AND `PrevQuestId`=0; -- The Monkey King needs 32355 The Harmonic Mallet
UPDATE `quest_template` SET `PrevQuestId`=32392 WHERE `Id`=32326 AND `PrevQuestId`=0; -- Insertion needs 32392 The Divine Bell
UPDATE `quest_template` SET `PrevQuestId`=32352 WHERE `Id`=32329 AND `PrevQuestId`=0; -- Get My Results! needs 32352 A Gathering Storm
UPDATE `quest_template` SET `PrevQuestId`=32321 WHERE `Id`=32332 AND `PrevQuestId`=0; -- The First Riddle: Mercy needs 32321 The Monkey King
UPDATE `quest_template` SET `PrevQuestId`=32321 WHERE `Id`=32333 AND `PrevQuestId`=0; -- The Second Riddle: Fellowship needs 32321 The Monkey King
UPDATE `quest_template` SET `PrevQuestId`=32321 WHERE `Id`=32334 AND `PrevQuestId`=0; -- The Third Riddle: Strength needs 32321 The Monkey King
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32342 AND `PrevQuestId`=0; -- The Spirit Trap needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32343 AND `PrevQuestId`=0; -- Ogudei's Lieutenants needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32344 AND `PrevQuestId`=0; -- It Is A Mystery needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32345 AND `PrevQuestId`=0; -- We're Not Monsters! needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32346 AND `PrevQuestId`=0; -- Oi Ain't Afraid o' No Ghosts! needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32109 WHERE `Id`=32347 AND `PrevQuestId`=0; -- Eviction Notice needs 32109 Lion's Landing
UPDATE `quest_template` SET `PrevQuestId`=32108 WHERE `Id`=32348 AND `PrevQuestId`=0; -- Kick 'em While They're Down needs 32108 Domination Point
UPDATE `quest_template` SET `PrevQuestId`=32384 WHERE `Id`=32351 AND `PrevQuestId`=0; -- Echoes of Thunder needs 32384 Trapping the Leader
UPDATE `quest_template` SET `PrevQuestId`=32330 WHERE `Id`=32363 AND `PrevQuestId`=0; -- The Kun-Lai Expedition needs 32330 What's in the Box?
UPDATE `quest_template` SET `PrevQuestId`=32448 WHERE `Id`=32368 AND `PrevQuestId`=0; -- Memory Wine needs 32448 Ties with the Past
UPDATE `quest_template` SET `PrevQuestId`=32376 WHERE `Id`=32378 AND `PrevQuestId`=0; -- Clearing a Path needs 32376 To the Valley!
UPDATE `quest_template` SET `PrevQuestId`=32376 WHERE `Id`=32379 AND `PrevQuestId`=0; -- Legacy of the Korune needs 32376 To the Valley!
UPDATE `quest_template` SET `PrevQuestId`=32248 WHERE `Id`=32380 AND `PrevQuestId`=0; -- The Best Around needs 32248 A Little Patience
UPDATE `quest_template` SET `PrevQuestId`=32368 WHERE `Id`=32391 AND `PrevQuestId`=0; -- The Ruins of Korune needs 32368 Memory Wine
UPDATE `quest_template` SET `PrevQuestId`=32412 WHERE `Id`=32398 AND `PrevQuestId`=0; -- The Bell Speaks needs 32412 One Last Grasp
UPDATE `quest_template` SET `PrevQuestId`=31951 WHERE `Id`=32428 AND `PrevQuestId`=0; -- Pandaren Spirit Tamer needs 31951 Grand Master Aki
UPDATE `quest_template` SET `PrevQuestId`=32363 WHERE `Id`=32448 AND `PrevQuestId`=0; -- Ties with the Past needs 32363 The Kun-Lai Expedition
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32485 AND `PrevQuestId`=0; -- Bolstering the Defenses needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32489 AND `PrevQuestId`=0; -- The Creeping Carpet of Ihgaluk needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32491 AND `PrevQuestId`=0; -- Left To Rot needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32495 AND `PrevQuestId`=0; -- The Bloodletter needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32507 AND `PrevQuestId`=0; -- Skin of the Saurok needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32517 AND `PrevQuestId`=0; -- The Conquest of Stone needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32523 AND `PrevQuestId`=0; -- The Beast Pens needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32524 AND `PrevQuestId`=0; -- The Beating of Troll Drums needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32525 AND `PrevQuestId`=0; -- Ashes of the Enemy needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32526 AND `PrevQuestId`=0; -- Soul Surrender needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32528 AND `PrevQuestId`=0; -- Into the Crypts needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32529 AND `PrevQuestId`=0; -- The Call of Thunder needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32530 AND `PrevQuestId`=0; -- The Bloodletter needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32531 AND `PrevQuestId`=0; -- The Conquest of Stone needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32532 AND `PrevQuestId`=0; -- Rise No More! needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32533 AND `PrevQuestId`=0; -- Stone Cold needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32536 AND `PrevQuestId`=0; -- Manipulating the Saurok needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32537 AND `PrevQuestId`=0; -- De-Constructed needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32538 AND `PrevQuestId`=0; -- Heinous Sacrifice needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32539 AND `PrevQuestId`=0; -- Dark Offerings needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32540 AND `PrevQuestId`=0; -- Harbingers of the Loa needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32541 AND `PrevQuestId`=0; -- Preventing a Future Threat needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32542 AND `PrevQuestId`=0; -- Surgical Strike needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32544 AND `PrevQuestId`=0; -- Pterrible Ptorment needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32545 AND `PrevQuestId`=0; -- The Residents of Ihgaluk needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32546 AND `PrevQuestId`=0; -- Just Some Light Clean-Up Work needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32547 AND `PrevQuestId`=0; -- The Creeping Carpet of Ihgaluk needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32548 AND `PrevQuestId`=0; -- Left To Rot needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32549 AND `PrevQuestId`=0; -- Skin of the Saurok needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32561 AND `PrevQuestId`=0; -- Competing Magic needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32562 AND `PrevQuestId`=0; -- Imposing Threat needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32564 AND `PrevQuestId`=0; -- Zandalari on the Rise needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32567 AND `PrevQuestId`=0; -- The Beast Pens needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32568 AND `PrevQuestId`=0; -- No Time To Rest needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32681 WHERE `Id`=32576 AND `PrevQuestId`=0; -- Competing Magic needs 32681 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32681 WHERE `Id`=32577 AND `PrevQuestId`=0; -- Imposing Threat needs 32681 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32681 WHERE `Id`=32578 AND `PrevQuestId`=0; -- Among the Bones needs 32681 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32681 WHERE `Id`=32579 AND `PrevQuestId`=0; -- Competing Magic needs 32681 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32681 WHERE `Id`=32580 AND `PrevQuestId`=0; -- Encroaching Force needs 32681 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32644 WHERE `Id`=32581 AND `PrevQuestId`=0; -- Imposing Threat needs 32644 The Assault on Shaol'mara
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32582 AND `PrevQuestId`=0; -- Raining Bones needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32583 AND `PrevQuestId`=0; -- Zandalari on the Rise needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32680 WHERE `Id`=32589 AND `PrevQuestId`=0; -- Life Blood needs 32680 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32681 WHERE `Id`=32599 AND `PrevQuestId`=0; -- Securing A Future needs 32681 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32605 AND `PrevQuestId`=0; -- Subtle Encouragement needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32606 AND `PrevQuestId`=0; -- Subtle Encouragement needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32627 AND `PrevQuestId`=0; -- Charged Moganite needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32628 AND `PrevQuestId`=0; -- Tactical Mana Bombs needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32631 AND `PrevQuestId`=0; -- High Recognition needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32632 AND `PrevQuestId`=0; -- Made for War needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32633 AND `PrevQuestId`=0; -- Spellbound needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32634 AND `PrevQuestId`=0; -- Breaking Down the Defenses needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32635 AND `PrevQuestId`=0; -- Enough with the Bombs! needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32636 AND `PrevQuestId`=0; -- Captive Audience needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32637 AND `PrevQuestId`=0; -- Overpowered needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32638 AND `PrevQuestId`=0; -- Mana Scavengers needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32261 WHERE `Id`=32639 AND `PrevQuestId`=0; -- Deconstruction needs 32261 Alliance Quest Choice: PvP
UPDATE `quest_template` SET `PrevQuestId`=32682 WHERE `Id`=32649 AND `PrevQuestId`=0; -- Work Order: Shado-Pan I needs 32682 Inherit the Earth
UPDATE `quest_template` SET `PrevQuestId`=32682 WHERE `Id`=32653 AND `PrevQuestId`=0; -- Work Order: The August Celestials I needs 32682 Inherit the Earth
UPDATE `quest_template` SET `PrevQuestId`=30529 WHERE `Id`=32682 AND `PrevQuestId`=0; -- Inherit the Earth needs 30529 Growing the Farm III: The Mossy Boulder
UPDATE `quest_template` SET `PrevQuestId`=32681 WHERE `Id`=32706 AND `PrevQuestId`=0; -- Allies in the Shadows needs 32681 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32680 WHERE `Id`=32709 AND `PrevQuestId`=0; -- Allies in the Shadows needs 32680 The Storm Gathers
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32728 AND `PrevQuestId`=0; -- The Court of Bones needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32729 AND `PrevQuestId`=0; -- Za'Tual needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32259 WHERE `Id`=32730 AND `PrevQuestId`=0; -- Ihgaluk Crag needs 32259 Horde Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32731 AND `PrevQuestId`=0; -- The Court of Bones needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32732 AND `PrevQuestId`=0; -- Ihgaluk Crag needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32260 WHERE `Id`=32733 AND `PrevQuestId`=0; -- Za'Tual needs 32260 Alliance Quest Choice: PvE
UPDATE `quest_template` SET `PrevQuestId`=32836 WHERE `Id`=32837 AND `PrevQuestId`=0; -- Grandpa Grumplefloot needs 32836 A Knockoff Grumplefloot
UPDATE `quest_template` SET `PrevQuestId`=32838 WHERE `Id`=32839 AND `PrevQuestId`=0; -- The Bear and the Lady Fair needs 32838 A Tale of Romance and Chivalry
UPDATE `quest_template` SET `PrevQuestId`=32840 WHERE `Id`=32841 AND `PrevQuestId`=0; -- Master Boom Boom needs 32840 Boom Boom's Fuse
UPDATE `quest_template` SET `PrevQuestId`=32842 WHERE `Id`=32843 AND `PrevQuestId`=0; -- Razorgrin needs 32842 Teeth Like Swords
UPDATE `quest_template` SET `PrevQuestId`=32844 WHERE `Id`=32845 AND `PrevQuestId`=0; -- Splat needs 32844 Secret of the Ooze
UPDATE `quest_template` SET `PrevQuestId`=32846 WHERE `Id`=32847 AND `PrevQuestId`=0; -- Mecha-Bruce needs 32846 Modified Chomping Apparatus
UPDATE `quest_template` SET `PrevQuestId`=32848 WHERE `Id`=32849 AND `PrevQuestId`=0; -- Dippy and Doopy needs 32848 Frost-Tipped Eggshell
UPDATE `quest_template` SET `PrevQuestId`=32850 WHERE `Id`=32851 AND `PrevQuestId`=0; -- Blingtron 3000 needs 32850 Last Year's Model
UPDATE `quest_template` SET `PrevQuestId`=32852 WHERE `Id`=32853 AND `PrevQuestId`=0; -- Mingus Diggs needs 32852 The Digmaster's Earthblade
UPDATE `quest_template` SET `PrevQuestId`=32854 WHERE `Id`=32855 AND `PrevQuestId`=0; -- The Blind Hero needs 32854 Well-Worn Blindfold
UPDATE `quest_template` SET `PrevQuestId`=32856 WHERE `Id`=32857 AND `PrevQuestId`=0; -- Ro-Shambo needs 32856 Paper-Covered Rock
UPDATE `quest_template` SET `PrevQuestId`=33147 WHERE `Id`=33138 AND `PrevQuestId`=0; -- Why Do We Fight? needs 33147 The Last Gasp of Y'Shaarj
UPDATE `quest_template` SET `PrevQuestId`=33027 WHERE `Id`=33146 AND `PrevQuestId`=0; -- Noodle Time needs 33027 The Secret Ingredient Is...
UPDATE `quest_template` SET `PrevQuestId`=33232 WHERE `Id`=33156 AND `PrevQuestId`=0; -- Time Keeper Kairoz needs 33232 Journey to the Timeless Isle
UPDATE `quest_template` SET `PrevQuestId`=33231 WHERE `Id`=33160 AND `PrevQuestId`=0; -- Time Keeper Kairoz needs 33231 Journey to the Timeless Isle
UPDATE `quest_template` SET `PrevQuestId`=33333 WHERE `Id`=33334 AND `PrevQuestId`=0; -- Strong Enough To Survive needs 33333 Timeless Treasures
UPDATE `quest_template` SET `PrevQuestId`=33338 WHERE `Id`=33337 AND `PrevQuestId`=0; -- A Vision in Time needs 33338 Empowering the Hourglass
UPDATE `quest_template` SET `PrevQuestId`=33336 WHERE `Id`=33338 AND `PrevQuestId`=0; -- Empowering the Hourglass needs 33336 The Essence of Time
UPDATE `quest_template` SET `PrevQuestId`=33027 WHERE `Id`=33358 AND `PrevQuestId`=0; -- Noodle Time: Bonus needs 33027 The Secret Ingredient Is...
UPDATE `quest_template` SET `PrevQuestId`=33341 WHERE `Id`=33374 AND `PrevQuestId`=0; -- Path of the Mistwalker needs 33341 Wayshrines Of The Celestials
UPDATE `quest_template` SET `NextQuestId`=13949, `ExclusiveGroup`=-13949 WHERE `Id`=872 AND `NextQuestId` IN (0,13949) AND `ExclusiveGroup` IN (0,-13949); -- The Far Watch Offensive: needed (with the rest of group -13949) for 13949 Crossroads Caravan Pickup
UPDATE `quest_template` SET `NextQuestId`=13949, `ExclusiveGroup`=-13949 WHERE `Id`=5041 AND `NextQuestId` IN (0,13949) AND `ExclusiveGroup` IN (0,-13949); -- Supplies for the Crossroads: needed (with the rest of group -13949) for 13949 Crossroads Caravan Pickup
UPDATE `quest_template` SET `NextQuestId`=14335, `ExclusiveGroup`=-14335 WHERE `Id`=5421 AND `NextQuestId` IN (0,14335) AND `ExclusiveGroup` IN (0,-14335); -- Fish in a Bucket: needed (with the rest of group -14335) for 14335 Chipping In
UPDATE `quest_template` SET `NextQuestId`=10012 WHERE `Id`=10000 AND `NextQuestId` IN (0,10012); -- An Unwelcome Presence: one way into 10012 Fel Orc Plans
UPDATE `quest_template` SET `NextQuestId`=9498 WHERE `Id`=10449 AND `NextQuestId` IN (0,9498); -- Apothecary Zelana: one way into 9498 Falcon Watch
UPDATE `quest_template` SET `NextQuestId`=10047 WHERE `Id`=10483 AND `NextQuestId` IN (0,10047); -- Ill Omens: one way into 10047 The Path of Glory
UPDATE `quest_template` SET `NextQuestId`=10325 WHERE `Id`=10552 AND `NextQuestId` IN (0,10325); -- Allegiance to the Scryers: one way into 10325 Marks of Kil'jaeden
UPDATE `quest_template` SET `NextQuestId`=11131 WHERE `Id`=11439 AND `NextQuestId` IN (0,11131); -- Fire Brigade Practice: one way into 11131 Stop the Fires!
UPDATE `quest_template` SET `NextQuestId`=11131 WHERE `Id`=11440 AND `NextQuestId` IN (0,11131); -- Fire Brigade Practice: one way into 11131 Stop the Fires!
UPDATE `quest_template` SET `NextQuestId`=11219 WHERE `Id`=11449 AND `NextQuestId` IN (0,11219); -- Fire Training: one way into 11219 Stop the Fires!
UPDATE `quest_template` SET `NextQuestId`=11219 WHERE `Id`=11450 AND `NextQuestId` IN (0,11219); -- Fire Training: one way into 11219 Stop the Fires!
UPDATE `quest_template` SET `NextQuestId`=11596 WHERE `Id`=11586 AND `NextQuestId` IN (0,11596); -- Hellscream's Vigil: one way into 11596 The Defense of Warsong Hold
UPDATE `quest_template` SET `NextQuestId`=12112, `ExclusiveGroup`=-12112 WHERE `Id`=12050 AND `NextQuestId` IN (0,12112) AND `ExclusiveGroup` IN (0,-12112); -- Lumber Hack: needed (with the rest of group -12112) for 12112 Stiff Negotiations
UPDATE `quest_template` SET `NextQuestId`=12112, `ExclusiveGroup`=-12112 WHERE `Id`=12052 AND `NextQuestId` IN (0,12112) AND `ExclusiveGroup` IN (0,-12112); -- Harp on This!: needed (with the rest of group -12112) for 12112 Stiff Negotiations
UPDATE `quest_template` SET `NextQuestId`=12229, `ExclusiveGroup`=-12229 WHERE `Id`=12207 AND `NextQuestId` IN (0,12229) AND `ExclusiveGroup` IN (0,-12229); -- Vordrassil's Fall: needed (with the rest of group -12229) for 12229 A Possible Link
UPDATE `quest_template` SET `NextQuestId`=12229, `ExclusiveGroup`=-12229 WHERE `Id`=12213 AND `NextQuestId` IN (0,12229) AND `ExclusiveGroup` IN (0,-12229); -- The Darkness Beneath: needed (with the rest of group -12229) for 12229 A Possible Link
UPDATE `quest_template` SET `NextQuestId`=12242, `ExclusiveGroup`=-12242 WHERE `Id`=12229 AND `NextQuestId` IN (0,12242) AND `ExclusiveGroup` IN (0,-12242); -- A Possible Link: needed (with the rest of group -12242) for 12242 Vordrassil's Seeds
UPDATE `quest_template` SET `NextQuestId`=12242, `ExclusiveGroup`=-12242 WHERE `Id`=12231 AND `NextQuestId` IN (0,12242) AND `ExclusiveGroup` IN (0,-12242); -- The Bear God's Offspring: needed (with the rest of group -12242) for 12242 Vordrassil's Seeds
UPDATE `quest_template` SET `NextQuestId`=13048, `ExclusiveGroup`=-13048 WHERE `Id`=13037 AND `NextQuestId` IN (0,13048) AND `ExclusiveGroup` IN (0,-13048); -- Memories of Stormhoof: needed (with the rest of group -13048) for 13048 Where Time Went Wrong
UPDATE `quest_template` SET `NextQuestId`=13048, `ExclusiveGroup`=-13048 WHERE `Id`=13038 AND `NextQuestId` IN (0,13048) AND `ExclusiveGroup` IN (0,-13048); -- Distortions in Time: needed (with the rest of group -13048) for 13048 Where Time Went Wrong
UPDATE `quest_template` SET `NextQuestId`=13058, `ExclusiveGroup`=-13058 WHERE `Id`=13048 AND `NextQuestId` IN (0,13058) AND `ExclusiveGroup` IN (0,-13058); -- Where Time Went Wrong: needed (with the rest of group -13058) for 13058 Changing the Wind's Course
UPDATE `quest_template` SET `NextQuestId`=13058, `ExclusiveGroup`=-13058 WHERE `Id`=13049 AND `NextQuestId` IN (0,13058) AND `ExclusiveGroup` IN (0,-13058); -- The Hero's Arms: needed (with the rest of group -13058) for 13058 Changing the Wind's Course
UPDATE `quest_template` SET `NextQuestId`=13661, `ExclusiveGroup`=-13661 WHERE `Id`=13655 AND `NextQuestId` IN (0,13661) AND `ExclusiveGroup` IN (0,-13661); -- Explorers' League Document (2 of 6): needed (with the rest of group -13661) for 13661 Heartfelt Appreciation
UPDATE `quest_template` SET `NextQuestId`=13661, `ExclusiveGroup`=-13661 WHERE `Id`=13656 AND `NextQuestId` IN (0,13661) AND `ExclusiveGroup` IN (0,-13661); -- Explorers' League Document (1 of 6): needed (with the rest of group -13661) for 13661 Heartfelt Appreciation
UPDATE `quest_template` SET `NextQuestId`=13661, `ExclusiveGroup`=-13661 WHERE `Id`=13657 AND `NextQuestId` IN (0,13661) AND `ExclusiveGroup` IN (0,-13661); -- Explorers' League Document (3 of 6): needed (with the rest of group -13661) for 13661 Heartfelt Appreciation
UPDATE `quest_template` SET `NextQuestId`=13661, `ExclusiveGroup`=-13661 WHERE `Id`=13658 AND `NextQuestId` IN (0,13661) AND `ExclusiveGroup` IN (0,-13661); -- Explorers' League Document (4 of 6): needed (with the rest of group -13661) for 13661 Heartfelt Appreciation
UPDATE `quest_template` SET `NextQuestId`=13661, `ExclusiveGroup`=-13661 WHERE `Id`=13659 AND `NextQuestId` IN (0,13661) AND `ExclusiveGroup` IN (0,-13661); -- Explorers' League Document (6 of 6): needed (with the rest of group -13661) for 13661 Heartfelt Appreciation
UPDATE `quest_template` SET `NextQuestId`=13661, `ExclusiveGroup`=-13661 WHERE `Id`=13660 AND `NextQuestId` IN (0,13661) AND `ExclusiveGroup` IN (0,-13661); -- Explorers' League Document (5 of 6): needed (with the rest of group -13661) for 13661 Heartfelt Appreciation
UPDATE `quest_template` SET `NextQuestId`=13870, `ExclusiveGroup`=-13870 WHERE `Id`=13815 AND `NextQuestId` IN (0,13870) AND `ExclusiveGroup` IN (0,-13870); -- Making Stumps: needed (with the rest of group -13870) for 13870 As Good as it Gets
UPDATE `quest_template` SET `NextQuestId`=13870, `ExclusiveGroup`=-13870 WHERE `Id`=13865 AND `NextQuestId` IN (0,13870) AND `ExclusiveGroup` IN (0,-13870); -- Wet Work: needed (with the rest of group -13870) for 13870 As Good as it Gets
UPDATE `quest_template` SET `NextQuestId`=13880 WHERE `Id`=13879 AND `NextQuestId` IN (0,13880); -- Thunder Peak: one way into 13880 Hot Lava
UPDATE `quest_template` SET `NextQuestId`=13886, `ExclusiveGroup`=-13886 WHERE `Id`=13880 AND `NextQuestId` IN (0,13886) AND `ExclusiveGroup` IN (0,-13886); -- Hot Lava: needed (with the rest of group -13886) for 13886 Vortex
UPDATE `quest_template` SET `NextQuestId`=13886, `ExclusiveGroup`=-13886 WHERE `Id`=13884 AND `NextQuestId` IN (0,13886) AND `ExclusiveGroup` IN (0,-13886); -- Put Out The Fire: needed (with the rest of group -13886) for 13886 Vortex
UPDATE `quest_template` SET `NextQuestId`=14468, `ExclusiveGroup`=-14468 WHERE `Id`=14161 AND `NextQuestId` IN (0,14468) AND `ExclusiveGroup` IN (0,-14468); -- Basilisk Bashin': needed (with the rest of group -14468) for 14468 Another Warm Body
UPDATE `quest_template` SET `NextQuestId`=14468, `ExclusiveGroup`=-14468 WHERE `Id`=14194 AND `NextQuestId` IN (0,14468) AND `ExclusiveGroup` IN (0,-14468); -- Refleshification: needed (with the rest of group -14468) for 14468 Another Warm Body
UPDATE `quest_template` SET `NextQuestId`=14468, `ExclusiveGroup`=-14468 WHERE `Id`=14197 AND `NextQuestId` IN (0,14468) AND `ExclusiveGroup` IN (0,-14468); -- A Quota to Meet: needed (with the rest of group -14468) for 14468 Another Warm Body
UPDATE `quest_template` SET `NextQuestId`=14413, `ExclusiveGroup`=-14413 WHERE `Id`=14226 AND `NextQuestId` IN (0,14413) AND `ExclusiveGroup` IN (0,-14413); -- Trouble Under Foot: needed (with the rest of group -14413) for 14413 The Pinnacle of Learning
UPDATE `quest_template` SET `NextQuestId`=14413, `ExclusiveGroup`=-14413 WHERE `Id`=14230 AND `NextQuestId` IN (0,14413) AND `ExclusiveGroup` IN (0,-14413); -- Manual Labor: needed (with the rest of group -14413) for 14413 The Pinnacle of Learning
UPDATE `quest_template` SET `NextQuestId`=14226, `ExclusiveGroup`=-14226 WHERE `Id`=14249 AND `NextQuestId` IN (0,14226) AND `ExclusiveGroup` IN (0,-14226); -- Shear Will: needed (with the rest of group -14226) for 14226 Trouble Under Foot
UPDATE `quest_template` SET `NextQuestId`=14226, `ExclusiveGroup`=-14226 WHERE `Id`=14250 AND `NextQuestId` IN (0,14226) AND `ExclusiveGroup` IN (0,-14226); -- Renewable Resource: needed (with the rest of group -14226) for 14226 Trouble Under Foot
UPDATE `quest_template` SET `NextQuestId`=14392, `ExclusiveGroup`=-14392 WHERE `Id`=14261 AND `NextQuestId` IN (0,14392) AND `ExclusiveGroup` IN (0,-14392); -- Ice Cold: needed (with the rest of group -14392) for 14392 Farewell, Minnow
UPDATE `quest_template` SET `NextQuestId`=14226, `ExclusiveGroup`=-14226 WHERE `Id`=14263 AND `NextQuestId` IN (0,14226) AND `ExclusiveGroup` IN (0,-14226); -- Waste of Thyme: needed (with the rest of group -14226) for 14226 Trouble Under Foot
UPDATE `quest_template` SET `NextQuestId`=14392, `ExclusiveGroup`=-14392 WHERE `Id`=14297 AND `NextQuestId` IN (0,14392) AND `ExclusiveGroup` IN (0,-14392); -- Pro-liberation: needed (with the rest of group -14392) for 14392 Farewell, Minnow
UPDATE `quest_template` SET `NextQuestId`=14299, `ExclusiveGroup`=-14299 WHERE `Id`=14300 AND `NextQuestId` IN (0,14299) AND `ExclusiveGroup` IN (0,-14299); -- The Trial of Fire: needed (with the rest of group -14299) for 14299 Xylem's Asylum
UPDATE `quest_template` SET `NextQuestId`=14335, `ExclusiveGroup`=-14335 WHERE `Id`=14334 AND `NextQuestId` IN (0,14335) AND `ExclusiveGroup` IN (0,-14335); -- Blubbergut: needed (with the rest of group -14335) for 14335 Chipping In
UPDATE `quest_template` SET `NextQuestId`=14377, `ExclusiveGroup`=-14377 WHERE `Id`=14370 AND `NextQuestId` IN (0,14377) AND `ExclusiveGroup` IN (0,-14377); -- Mysterious Azsharite: needed (with the rest of group -14377) for 14377 Befriending Giants
UPDATE `quest_template` SET `NextQuestId`=14377, `ExclusiveGroup`=-14377 WHERE `Id`=14371 AND `NextQuestId` IN (0,14377) AND `ExclusiveGroup` IN (0,-14377); -- A Gigantic Snack: needed (with the rest of group -14377) for 14377 Befriending Giants
UPDATE `quest_template` SET `NextQuestId`=14378, `ExclusiveGroup`=-14378 WHERE `Id`=14373 AND `NextQuestId` IN (0,14378) AND `ExclusiveGroup` IN (0,-14378); -- Infernal Encroachment: needed (with the rest of group -14378) for 14378 Hunting Brendol
UPDATE `quest_template` SET `NextQuestId`=14378, `ExclusiveGroup`=-14378 WHERE `Id`=14374 AND `NextQuestId` IN (0,14378) AND `ExclusiveGroup` IN (0,-14378); -- Portals of the Legion: needed (with the rest of group -14378) for 14378 Hunting Brendol
UPDATE `quest_template` SET `NextQuestId`=14410, `ExclusiveGroup`=-14410 WHERE `Id`=14381 AND `NextQuestId` IN (0,14410) AND `ExclusiveGroup` IN (0,-14410); -- Cleansing Our Crevasse: needed (with the rest of group -14410) for 14410 The Wilds of Feralas
UPDATE `quest_template` SET `NextQuestId`=24497, `ExclusiveGroup`=-24497 WHERE `Id`=14392 AND `NextQuestId` IN (0,24497) AND `ExclusiveGroup` IN (0,-24497); -- Farewell, Minnow: needed (with the rest of group -24497) for 24497 Airborne Again
UPDATE `quest_template` SET `NextQuestId`=14410, `ExclusiveGroup`=-14410 WHERE `Id`=14394 AND `NextQuestId` IN (0,14410) AND `ExclusiveGroup` IN (0,-14410); -- Death to Agogridon: needed (with the rest of group -14410) for 14410 The Wilds of Feralas
UPDATE `quest_template` SET `NextQuestId`=14435, `ExclusiveGroup`=-14435 WHERE `Id`=14432 AND `NextQuestId` IN (0,14435) AND `ExclusiveGroup` IN (0,-14435); -- A Pale Brew: needed (with the rest of group -14435) for 14435 The Blackmaw Doublecross
UPDATE `quest_template` SET `NextQuestId`=14435, `ExclusiveGroup`=-14435 WHERE `Id`=14433 AND `NextQuestId` IN (0,14435) AND `ExclusiveGroup` IN (0,-14435); -- Diplomacy by Another Means: needed (with the rest of group -14435) for 14435 The Blackmaw Doublecross
UPDATE `quest_template` SET `NextQuestId`=14472, `ExclusiveGroup`=-14472 WHERE `Id`=14469 AND `NextQuestId` IN (0,14472) AND `ExclusiveGroup` IN (0,-14472); -- Hand-me-downs: needed (with the rest of group -14472) for 14472 In The Face!
UPDATE `quest_template` SET `NextQuestId`=14472, `ExclusiveGroup`=-14472 WHERE `Id`=14470 AND `NextQuestId` IN (0,14472) AND `ExclusiveGroup` IN (0,-14472); -- Military Breakthrough: needed (with the rest of group -14472) for 14472 In The Face!
UPDATE `quest_template` SET `NextQuestId`=14472, `ExclusiveGroup`=-14472 WHERE `Id`=14471 AND `NextQuestId` IN (0,14472) AND `ExclusiveGroup` IN (0,-14472); -- First Degree Mortar: needed (with the rest of group -14472) for 14472 In The Face!
UPDATE `quest_template` SET `NextQuestId`=24448, `ExclusiveGroup`=-24448 WHERE `Id`=24435 AND `NextQuestId` IN (0,24448) AND `ExclusiveGroup` IN (0,-24448); -- Mop Up: needed (with the rest of group -24448) for 24448 Field Promotion
UPDATE `quest_template` SET `NextQuestId`=24448, `ExclusiveGroup`=-24448 WHERE `Id`=24436 AND `NextQuestId` IN (0,24448) AND `ExclusiveGroup` IN (0,-24448); -- Halo Drops: needed (with the rest of group -24448) for 24448 Field Promotion
UPDATE `quest_template` SET `NextQuestId`=24497, `ExclusiveGroup`=-24497 WHERE `Id`=24449 AND `NextQuestId` IN (0,24497) AND `ExclusiveGroup` IN (0,-24497); -- Shore Leave: needed (with the rest of group -24497) for 24497 Airborne Again
UPDATE `quest_template` SET `NextQuestId`=14392, `ExclusiveGroup`=-14392 WHERE `Id`=24467 AND `NextQuestId` IN (0,14392) AND `ExclusiveGroup` IN (0,-14392); -- Fade to Black: needed (with the rest of group -14392) for 14392 Farewell, Minnow
UPDATE `quest_template` SET `NextQuestId`=14299, `ExclusiveGroup`=-14299 WHERE `Id`=24478 AND `NextQuestId` IN (0,14299) AND `ExclusiveGroup` IN (0,-14299); -- The Trial of Frost: needed (with the rest of group -14299) for 14299 Xylem's Asylum
UPDATE `quest_template` SET `NextQuestId`=14299, `ExclusiveGroup`=-14299 WHERE `Id`=24479 AND `NextQuestId` IN (0,14299) AND `ExclusiveGroup` IN (0,-14299); -- The Trial of Shadow: needed (with the rest of group -14299) for 14299 Xylem's Asylum
UPDATE `quest_template` SET `NextQuestId`=24569, `ExclusiveGroup`=-24569 WHERE `Id`=24546 AND `NextQuestId` IN (0,24569) AND `ExclusiveGroup` IN (0,-24569); -- A Line in the Dirt: needed (with the rest of group -24569) for 24569 Siegebreaker
UPDATE `quest_template` SET `NextQuestId`=24569, `ExclusiveGroup`=-24569 WHERE `Id`=24551 AND `NextQuestId` IN (0,24569) AND `ExclusiveGroup` IN (0,-24569); -- Meet the New Boss: needed (with the rest of group -24569) for 24569 Siegebreaker
UPDATE `quest_template` SET `NextQuestId`=24566, `ExclusiveGroup`=-24566 WHERE `Id`=24570 AND `NextQuestId` IN (0,24566) AND `ExclusiveGroup` IN (0,-24566); -- Adder Subtraction: needed (with the rest of group -24566) for 24566 Sowing a Solution
UPDATE `quest_template` SET `NextQuestId`=24566, `ExclusiveGroup`=-24566 WHERE `Id`=24571 AND `NextQuestId` IN (0,24566) AND `ExclusiveGroup` IN (0,-24566); -- Lashvine Seeds: needed (with the rest of group -24566) for 24566 Sowing a Solution
UPDATE `quest_template` SET `NextQuestId`=24706, `ExclusiveGroup`=-24706 WHERE `Id`=24704 AND `NextQuestId` IN (0,24706) AND `ExclusiveGroup` IN (0,-24706); -- The Evil Dragons of Un'Goro Crater: needed (with the rest of group -24706) for 24706 The Spirits of Golakka Hot Springs
UPDATE `quest_template` SET `NextQuestId`=24706, `ExclusiveGroup`=-24706 WHERE `Id`=24705 AND `NextQuestId` IN (0,24706) AND `ExclusiveGroup` IN (0,-24706); -- Damsels Were Made to be Saved: needed (with the rest of group -24706) for 24706 The Spirits of Golakka Hot Springs
UPDATE `quest_template` SET `NextQuestId`=24694, `ExclusiveGroup`=-24694 WHERE `Id`=24720 AND `NextQuestId` IN (0,24694) AND `ExclusiveGroup` IN (0,-24694); -- Crystals of Power: needed (with the rest of group -24694) for 24694 The Shaper's Terrace
UPDATE `quest_template` SET `NextQuestId`=24694, `ExclusiveGroup`=-24694 WHERE `Id`=24721 AND `NextQuestId` IN (0,24694) AND `ExclusiveGroup` IN (0,-24694); -- The Eastern Pylon: needed (with the rest of group -24694) for 24694 The Shaper's Terrace
UPDATE `quest_template` SET `NextQuestId`=24694, `ExclusiveGroup`=-24694 WHERE `Id`=24722 AND `NextQuestId` IN (0,24694) AND `ExclusiveGroup` IN (0,-24694); -- The Northern Pylon: needed (with the rest of group -24694) for 24694 The Shaper's Terrace
UPDATE `quest_template` SET `NextQuestId`=24694, `ExclusiveGroup`=-24694 WHERE `Id`=24723 AND `NextQuestId` IN (0,24694) AND `ExclusiveGroup` IN (0,-24694); -- The Western Pylon: needed (with the rest of group -24694) for 24694 The Shaper's Terrace
UPDATE `quest_template` SET `NextQuestId`=24691 WHERE `Id`=24735 AND `NextQuestId` IN (0,24691); -- A Little Help From My Friends: one way into 24691 Peculiar Delicacies
UPDATE `quest_template` SET `NextQuestId`=25037 WHERE `Id`=24755 AND `NextQuestId` IN (0,25037); -- More Than Expected: one way into 25037 Crab Fishin'
UPDATE `quest_template` SET `NextQuestId`=25037 WHERE `Id`=24763 AND `NextQuestId` IN (0,25037); -- More Than Expected: one way into 25037 Crab Fishin'
UPDATE `quest_template` SET `NextQuestId`=25037 WHERE `Id`=24769 AND `NextQuestId` IN (0,25037); -- More Than Expected: one way into 25037 Crab Fishin'
UPDATE `quest_template` SET `NextQuestId`=25037 WHERE `Id`=24775 AND `NextQuestId` IN (0,25037); -- More Than Expected: one way into 25037 Crab Fishin'
UPDATE `quest_template` SET `NextQuestId`=25037 WHERE `Id`=24781 AND `NextQuestId` IN (0,25037); -- More Than Expected: one way into 25037 Crab Fishin'
UPDATE `quest_template` SET `NextQuestId`=25037 WHERE `Id`=24787 AND `NextQuestId` IN (0,25037); -- More Than Expected: one way into 25037 Crab Fishin'
UPDATE `quest_template` SET `NextQuestId`=25186, `ExclusiveGroup`=-25186 WHERE `Id`=24862 AND `NextQuestId` IN (0,25186) AND `ExclusiveGroup` IN (0,-25186); -- Running the Gauntlet: needed (with the rest of group -25186) for 25186 Futile Resistance
UPDATE `quest_template` SET `NextQuestId`=25186, `ExclusiveGroup`=-25186 WHERE `Id`=24863 AND `NextQuestId` IN (0,25186) AND `ExclusiveGroup` IN (0,-25186); -- Breaking the Siege: needed (with the rest of group -25186) for 25186 Futile Resistance
UPDATE `quest_template` SET `NextQuestId`=24910, `ExclusiveGroup`=-24910 WHERE `Id`=24906 AND `NextQuestId` IN (0,24910) AND `ExclusiveGroup` IN (0,-24910); -- Seaside Salvage: needed (with the rest of group -24910) for 24910 Rocket Rescue
UPDATE `quest_template` SET `NextQuestId`=24910, `ExclusiveGroup`=-24910 WHERE `Id`=24907 AND `NextQuestId` IN (0,24910) AND `ExclusiveGroup` IN (0,-24910); -- Puddle Stomping: needed (with the rest of group -24910) for 24910 Rocket Rescue
UPDATE `quest_template` SET `NextQuestId`=25036, `ExclusiveGroup`=-25036 WHERE `Id`=24948 AND `NextQuestId` IN (0,25036) AND `ExclusiveGroup` IN (0,-25036); -- Lifting the Siege: needed (with the rest of group -25036) for 25036 Teegan's Troubles
UPDATE `quest_template` SET `NextQuestId`=25036, `ExclusiveGroup`=-25036 WHERE `Id`=24956 AND `NextQuestId` IN (0,25036) AND `ExclusiveGroup` IN (0,-25036); -- Silencing Rageroar: needed (with the rest of group -25036) for 25036 Teegan's Troubles
UPDATE `quest_template` SET `NextQuestId`=25057, `ExclusiveGroup`=-25057 WHERE `Id`=25043 AND `NextQuestId` IN (0,25057) AND `ExclusiveGroup` IN (0,-25057); -- Fields of Blood: needed (with the rest of group -25057) for 25057 Clap 'Em In Irons
UPDATE `quest_template` SET `NextQuestId`=25057, `ExclusiveGroup`=-25057 WHERE `Id`=25044 AND `NextQuestId` IN (0,25057) AND `ExclusiveGroup` IN (0,-25057); -- Diplomacy By Another Means: needed (with the rest of group -25057) for 25057 Clap 'Em In Irons
UPDATE `quest_template` SET `NextQuestId`=25057, `ExclusiveGroup`=-25057 WHERE `Id`=25045 AND `NextQuestId` IN (0,25057) AND `ExclusiveGroup` IN (0,-25057); -- A Line in the Dirt: needed (with the rest of group -25057) for 25057 Clap 'Em In Irons
UPDATE `quest_template` SET `NextQuestId`=25050, `ExclusiveGroup`=-25050 WHERE `Id`=25048 AND `NextQuestId` IN (0,25050) AND `ExclusiveGroup` IN (0,-25050); -- Seaside Salvage: needed (with the rest of group -25050) for 25050 Rocket Rescue
UPDATE `quest_template` SET `NextQuestId`=25050, `ExclusiveGroup`=-25050 WHERE `Id`=25049 AND `NextQuestId` IN (0,25050) AND `ExclusiveGroup` IN (0,-25050); -- Puddle Stomping: needed (with the rest of group -25050) for 25050 Rocket Rescue
UPDATE `quest_template` SET `NextQuestId`=25063, `ExclusiveGroup`=-25063 WHERE `Id`=25060 AND `NextQuestId` IN (0,25063) AND `ExclusiveGroup` IN (0,-25063); -- Define "Crazy": needed (with the rest of group -25063) for 25063 Terrapination
UPDATE `quest_template` SET `NextQuestId`=25063, `ExclusiveGroup`=-25063 WHERE `Id`=25062 AND `NextQuestId` IN (0,25063) AND `ExclusiveGroup` IN (0,-25063); -- What We Came For: needed (with the rest of group -25063) for 25063 Terrapination
UPDATE `quest_template` SET `NextQuestId`=25120, `ExclusiveGroup`=-25120 WHERE `Id`=25106 AND `NextQuestId` IN (0,25120) AND `ExclusiveGroup` IN (0,-25120); -- Hands Off Me Dig!: needed (with the rest of group -25120) for 25120 Marley's Final Flight
UPDATE `quest_template` SET `NextQuestId`=25120, `ExclusiveGroup`=-25120 WHERE `Id`=25108 AND `NextQuestId` IN (0,25120) AND `ExclusiveGroup` IN (0,-25120); -- Feegly the Exiled: needed (with the rest of group -25120) for 25120 Marley's Final Flight
UPDATE `quest_template` SET `NextQuestId`=26687, `ExclusiveGroup`=-26687 WHERE `Id`=25182 AND `NextQuestId` IN (0,26687) AND `ExclusiveGroup` IN (0,-26687); -- Kill 'em All!: needed (with the rest of group -26687) for 26687 Reinforcements From Theramore
UPDATE `quest_template` SET `NextQuestId`=26687, `ExclusiveGroup`=-26687 WHERE `Id`=25185 AND `NextQuestId` IN (0,26687) AND `ExclusiveGroup` IN (0,-26687); -- The Deed Is Done: needed (with the rest of group -26687) for 26687 Reinforcements From Theramore
UPDATE `quest_template` SET `NextQuestId`=25436, `ExclusiveGroup`=-25436 WHERE `Id`=25429 AND `NextQuestId` IN (0,25436) AND `ExclusiveGroup` IN (0,-25436); -- Zukk'ash Infestation: needed (with the rest of group -25436) for 25436 Spiteful Sisters
UPDATE `quest_template` SET `NextQuestId`=25436, `ExclusiveGroup`=-25436 WHERE `Id`=25431 AND `NextQuestId` IN (0,25436) AND `ExclusiveGroup` IN (0,-25436); -- Stinglasher: needed (with the rest of group -25436) for 25436 Spiteful Sisters
UPDATE `quest_template` SET `NextQuestId`=25436, `ExclusiveGroup`=-25436 WHERE `Id`=25433 AND `NextQuestId` IN (0,25436) AND `ExclusiveGroup` IN (0,-25436); -- Sasquatch Sighting: needed (with the rest of group -25436) for 25436 Spiteful Sisters
UPDATE `quest_template` SET `NextQuestId`=25436, `ExclusiveGroup`=-25436 WHERE `Id`=25434 AND `NextQuestId` IN (0,25436) AND `ExclusiveGroup` IN (0,-25436); -- Taming The Tamers: needed (with the rest of group -25436) for 25436 Spiteful Sisters
UPDATE `quest_template` SET `NextQuestId`=25952, `ExclusiveGroup`=-25952 WHERE `Id`=25592 AND `NextQuestId` IN (0,25952) AND `ExclusiveGroup` IN (0,-25952); -- Deep Attraction: needed (with the rest of group -25952) for 25952 Caught Off-Guard
UPDATE `quest_template` SET `NextQuestId`=25952, `ExclusiveGroup`=-25952 WHERE `Id`=25593 AND `NextQuestId` IN (0,25952) AND `ExclusiveGroup` IN (0,-25952); -- Shelled Salvation: needed (with the rest of group -25952) for 25952 Caught Off-Guard
UPDATE `quest_template` SET `NextQuestId`=25952, `ExclusiveGroup`=-25952 WHERE `Id`=25594 AND `NextQuestId` IN (0,25952) AND `ExclusiveGroup` IN (0,-25952); -- Crafty Crabs: needed (with the rest of group -25952) for 25952 Caught Off-Guard
UPDATE `quest_template` SET `NextQuestId`=25952, `ExclusiveGroup`=-25952 WHERE `Id`=25595 AND `NextQuestId` IN (0,25952) AND `ExclusiveGroup` IN (0,-25952); -- Something Edible: needed (with the rest of group -25952) for 25952 Caught Off-Guard
UPDATE `quest_template` SET `NextQuestId`=25660 WHERE `Id`=25628 AND `NextQuestId` IN (0,25660); -- Two-Tusk Takedown: one way into 25660 Haunted
UPDATE `quest_template` SET `NextQuestId`=25679, `ExclusiveGroup`=-25679 WHERE `Id`=25677 AND `NextQuestId` IN (0,25679) AND `ExclusiveGroup` IN (0,-25679); -- It's All Mine: needed (with the rest of group -25679) for 25679 Into the Mountain
UPDATE `quest_template` SET `NextQuestId`=25679, `ExclusiveGroup`=-25679 WHERE `Id`=25678 AND `NextQuestId` IN (0,25679) AND `ExclusiveGroup` IN (0,-25679); -- Pick Your Fate: needed (with the rest of group -25679) for 25679 Into the Mountain
UPDATE `quest_template` SET `NextQuestId`=25693, `ExclusiveGroup`=-25693 WHERE `Id`=25691 AND `NextQuestId` IN (0,25693) AND `ExclusiveGroup` IN (0,-25693); -- The Charred Granite of the Dark Portal: needed (with the rest of group -25693) for 25693 Enhancing the Stone
UPDATE `quest_template` SET `NextQuestId`=25693, `ExclusiveGroup`=-25693 WHERE `Id`=25692 AND `NextQuestId` IN (0,25693) AND `ExclusiveGroup` IN (0,-25693); -- The Vile Blood of Demons: needed (with the rest of group -25693) for 25693 Enhancing the Stone
UPDATE `quest_template` SET `NextQuestId`=25700, `ExclusiveGroup`=-25700 WHERE `Id`=25697 AND `NextQuestId` IN (0,25700) AND `ExclusiveGroup` IN (0,-25700); -- The Amulet of Allistarj: needed (with the rest of group -25700) for 25700 Loramus Thalipedes Awaits
UPDATE `quest_template` SET `NextQuestId`=25700, `ExclusiveGroup`=-25700 WHERE `Id`=25698 AND `NextQuestId` IN (0,25700) AND `ExclusiveGroup` IN (0,-25700); -- The Amulet of Sevine: needed (with the rest of group -25700) for 25700 Loramus Thalipedes Awaits
UPDATE `quest_template` SET `NextQuestId`=25700, `ExclusiveGroup`=-25700 WHERE `Id`=25699 AND `NextQuestId` IN (0,25700) AND `ExclusiveGroup` IN (0,-25700); -- The Amulet of Grol: needed (with the rest of group -25700) for 25700 Loramus Thalipedes Awaits
UPDATE `quest_template` SET `NextQuestId`=25714, `ExclusiveGroup`=-25714 WHERE `Id`=25708 AND `NextQuestId` IN (0,25714) AND `ExclusiveGroup` IN (0,-25714); -- Our Fallen Friends: needed (with the rest of group -25714) for 25714 Watcher Mahar Ba
UPDATE `quest_template` SET `NextQuestId`=25714, `ExclusiveGroup`=-25714 WHERE `Id`=25709 AND `NextQuestId` IN (0,25714) AND `ExclusiveGroup` IN (0,-25714); -- Curtail the Darktail: needed (with the rest of group -25714) for 25714 Watcher Mahar Ba
UPDATE `quest_template` SET `NextQuestId`=25714, `ExclusiveGroup`=-25714 WHERE `Id`=25711 AND `NextQuestId` IN (0,25714) AND `ExclusiveGroup` IN (0,-25714); -- Eliminate the Okril'lon: needed (with the rest of group -25714) for 25714 Watcher Mahar Ba
UPDATE `quest_template` SET `NextQuestId`=25762 WHERE `Id`=25745 AND `NextQuestId` IN (0,25762); -- Negotiations: one way into 25762 The Ancient Brazier
UPDATE `quest_template` SET `NextQuestId`=26980, `ExclusiveGroup`=-26980 WHERE `Id`=25805 AND `NextQuestId` IN (0,26980) AND `ExclusiveGroup` IN (0,-26980); -- Return the Statuette: needed (with the rest of group -26980) for 26980 Swiftgear Station
UPDATE `quest_template` SET `NextQuestId`=26980, `ExclusiveGroup`=-26980 WHERE `Id`=25819 AND `NextQuestId` IN (0,26980) AND `ExclusiveGroup` IN (0,-26980); -- The Eye of Paleth: needed (with the rest of group -26980) for 26980 Swiftgear Station
UPDATE `quest_template` SET `NextQuestId`=26980, `ExclusiveGroup`=-26980 WHERE `Id`=25820 AND `NextQuestId` IN (0,26980) AND `ExclusiveGroup` IN (0,-26980); -- A Mother's Worries: needed (with the rest of group -26980) for 26980 Swiftgear Station
UPDATE `quest_template` SET `NextQuestId`=27729 WHERE `Id`=25924 AND `NextQuestId` IN (0,27729); -- Call of Duty: one way into 27729 Once More, With Eeling
UPDATE `quest_template` SET `NextQuestId`=25957, `ExclusiveGroup`=-25957 WHERE `Id`=25952 AND `NextQuestId` IN (0,25957) AND `ExclusiveGroup` IN (0,-25957); -- Caught Off-Guard: needed (with the rest of group -25957) for 25957 Visions of the Past: The Invasion of Vashj'ir
UPDATE `quest_template` SET `NextQuestId`=25957, `ExclusiveGroup`=-25957 WHERE `Id`=25953 AND `NextQuestId` IN (0,25957) AND `ExclusiveGroup` IN (0,-25957); -- Swift Approach: needed (with the rest of group -25957) for 25957 Visions of the Past: The Invasion of Vashj'ir
UPDATE `quest_template` SET `NextQuestId`=25957, `ExclusiveGroup`=-25957 WHERE `Id`=25954 AND `NextQuestId` IN (0,25957) AND `ExclusiveGroup` IN (0,-25957); -- An Occupation of Time: needed (with the rest of group -25957) for 25957 Visions of the Past: The Invasion of Vashj'ir
UPDATE `quest_template` SET `NextQuestId`=25957, `ExclusiveGroup`=-25957 WHERE `Id`=25955 AND `NextQuestId` IN (0,25957) AND `ExclusiveGroup` IN (0,-25957); -- A Better Vantage: needed (with the rest of group -25957) for 25957 Visions of the Past: The Invasion of Vashj'ir
UPDATE `quest_template` SET `NextQuestId`=25957, `ExclusiveGroup`=-25957 WHERE `Id`=25956 AND `NextQuestId` IN (0,25957) AND `ExclusiveGroup` IN (0,-25957); -- Upon the Scene of Battle: needed (with the rest of group -25957) for 25957 Visions of the Past: The Invasion of Vashj'ir
UPDATE `quest_template` SET `NextQuestId`=25963, `ExclusiveGroup`=-25963 WHERE `Id`=25959 AND `NextQuestId` IN (0,25963) AND `ExclusiveGroup` IN (0,-25963); -- Clear Goals: needed (with the rest of group -25963) for 25963 Swift Action
UPDATE `quest_template` SET `NextQuestId`=25963, `ExclusiveGroup`=-25963 WHERE `Id`=25960 AND `NextQuestId` IN (0,25963) AND `ExclusiveGroup` IN (0,-25963); -- Not Entirely Unprepared: needed (with the rest of group -25963) for 25963 Swift Action
UPDATE `quest_template` SET `NextQuestId`=25963, `ExclusiveGroup`=-25963 WHERE `Id`=25962 AND `NextQuestId` IN (0,25963) AND `ExclusiveGroup` IN (0,-25963); -- Properly Inspired: needed (with the rest of group -25963) for 25963 Swift Action
UPDATE `quest_template` SET `NextQuestId`=25966, `ExclusiveGroup`=-25966 WHERE `Id`=25964 AND `NextQuestId` IN (0,25966) AND `ExclusiveGroup` IN (0,-25966); -- Fallen But Not Forgotten: needed (with the rest of group -25966) for 25966 Visions of the Past: The Slaughter of Biel'aran Ridge
UPDATE `quest_template` SET `NextQuestId`=25966, `ExclusiveGroup`=-25966 WHERE `Id`=25965 AND `NextQuestId` IN (0,25966) AND `ExclusiveGroup` IN (0,-25966); -- Gauging Success: needed (with the rest of group -25966) for 25966 Visions of the Past: The Slaughter of Biel'aran Ridge
UPDATE `quest_template` SET `NextQuestId`=25972, `ExclusiveGroup`=-25972 WHERE `Id`=25969 AND `NextQuestId` IN (0,25972) AND `ExclusiveGroup` IN (0,-25972); -- Hostile Waters: needed (with the rest of group -25972) for 25972 Honor and Privilege
UPDATE `quest_template` SET `NextQuestId`=25972, `ExclusiveGroup`=-25972 WHERE `Id`=25970 AND `NextQuestId` IN (0,25972) AND `ExclusiveGroup` IN (0,-25972); -- Come Prepared: needed (with the rest of group -25972) for 25972 Honor and Privilege
UPDATE `quest_template` SET `NextQuestId`=25972, `ExclusiveGroup`=-25972 WHERE `Id`=25971 AND `NextQuestId` IN (0,25972) AND `ExclusiveGroup` IN (0,-25972); -- Unfurling Plan: needed (with the rest of group -25972) for 25972 Honor and Privilege
UPDATE `quest_template` SET `NextQuestId`=26072 WHERE `Id`=25988 AND `NextQuestId` IN (0,26072); -- Put It On: one way into 26072 Into the Totem
UPDATE `quest_template` SET `NextQuestId`=25995, `ExclusiveGroup`=-25995 WHERE `Id`=25992 AND `NextQuestId` IN (0,25995) AND `ExclusiveGroup` IN (0,-25995); -- Hopelessly Gearless: needed (with the rest of group -25995) for 25995 Overseer Idra'kess
UPDATE `quest_template` SET `NextQuestId`=25995, `ExclusiveGroup`=-25995 WHERE `Id`=25993 AND `NextQuestId` IN (0,25995) AND `ExclusiveGroup` IN (0,-25995); -- Body Blows: needed (with the rest of group -25995) for 25995 Overseer Idra'kess
UPDATE `quest_template` SET `NextQuestId`=25995, `ExclusiveGroup`=-25995 WHERE `Id`=25994 AND `NextQuestId` IN (0,25995) AND `ExclusiveGroup` IN (0,-25995); -- Still Valuable: needed (with the rest of group -25995) for 25995 Overseer Idra'kess
UPDATE `quest_template` SET `NextQuestId`=26092, `ExclusiveGroup`=-26092 WHERE `Id`=26088 AND `NextQuestId` IN (0,26092) AND `ExclusiveGroup` IN (0,-26092); -- Here Fishie Fishie: needed (with the rest of group -26092) for 26092 Orako's Report
UPDATE `quest_template` SET `NextQuestId`=26092, `ExclusiveGroup`=-26092 WHERE `Id`=26089 AND `NextQuestId` IN (0,26092) AND `ExclusiveGroup` IN (0,-26092); -- Die Fishman Die: needed (with the rest of group -26092) for 26092 Orako's Report
UPDATE `quest_template` SET `NextQuestId`=26166, `ExclusiveGroup`=-26166 WHERE `Id`=26164 AND `NextQuestId` IN (0,26166) AND `ExclusiveGroup` IN (0,-26166); -- The Charred Granite of the Dark Portal: needed (with the rest of group -26166) for 26166 Enhancing the Stone
UPDATE `quest_template` SET `NextQuestId`=26166, `ExclusiveGroup`=-26166 WHERE `Id`=26165 AND `NextQuestId` IN (0,26166) AND `ExclusiveGroup` IN (0,-26166); -- The Vile Blood of Demons: needed (with the rest of group -26166) for 26166 Enhancing the Stone
UPDATE `quest_template` SET `NextQuestId`=26163, `ExclusiveGroup`=-26163 WHERE `Id`=26167 AND `NextQuestId` IN (0,26163) AND `ExclusiveGroup` IN (0,-26163); -- The Amulet of Allistarj: needed (with the rest of group -26163) for 26163 Time is Short
UPDATE `quest_template` SET `NextQuestId`=26163, `ExclusiveGroup`=-26163 WHERE `Id`=26168 AND `NextQuestId` IN (0,26163) AND `ExclusiveGroup` IN (0,-26163); -- The Amulet of Sevine: needed (with the rest of group -26163) for 26163 Time is Short
UPDATE `quest_template` SET `NextQuestId`=26163, `ExclusiveGroup`=-26163 WHERE `Id`=26169 AND `NextQuestId` IN (0,26163) AND `ExclusiveGroup` IN (0,-26163); -- The Amulet of Grol: needed (with the rest of group -26163) for 26163 Time is Short
UPDATE `quest_template` SET `NextQuestId`=25037 WHERE `Id`=26277 AND `NextQuestId` IN (0,25037); -- More Than Expected: one way into 25037 Crab Fishin'
UPDATE `quest_template` SET `NextQuestId`=26493, `ExclusiveGroup`=-26493 WHERE `Id`=26450 AND `NextQuestId` IN (0,26493) AND `ExclusiveGroup` IN (0,-26493); -- If They're Just Going to Leave Them Lying Around...: needed (with the rest of group -26493) for 26493 There's Somebody Out There Who Wants It
UPDATE `quest_template` SET `NextQuestId`=26493, `ExclusiveGroup`=-26493 WHERE `Id`=26487 AND `NextQuestId` IN (0,26493) AND `ExclusiveGroup` IN (0,-26493); -- Akiris by the Bundle: needed (with the rest of group -26493) for 26493 There's Somebody Out There Who Wants It
UPDATE `quest_template` SET `NextQuestId`=26567, `ExclusiveGroup`=-26567 WHERE `Id`=26520 AND `NextQuestId` IN (0,26567) AND `ExclusiveGroup` IN (0,-26567); -- Saving Foreman Oslow: needed (with the rest of group -26567) for 26567 John J. Keeshan
UPDATE `quest_template` SET `NextQuestId`=26567, `ExclusiveGroup`=-26567 WHERE `Id`=26545 AND `NextQuestId` IN (0,26567) AND `ExclusiveGroup` IN (0,-26567); -- Yowler Must Die!: needed (with the rest of group -26567) for 26567 John J. Keeshan
UPDATE `quest_template` SET `NextQuestId`=26609 WHERE `Id`=26601 AND `NextQuestId` IN (0,26609); -- Mok'rash the Cleaver: one way into 26609 The Bloodsail Buccaneers
UPDATE `quest_template` SET `NextQuestId`=26609 WHERE `Id`=26606 AND `NextQuestId` IN (0,26609); -- Mukla's Demise: one way into 26609 The Bloodsail Buccaneers
UPDATE `quest_template` SET `NextQuestId`=29208 WHERE `Id`=26776 AND `NextQuestId` IN (0,29208); -- Ghaliri: one way into 29208 An Old Friend
UPDATE `quest_template` SET `NextQuestId`=24932 WHERE `Id`=26889 AND `NextQuestId` IN (0,24932); -- All Cheered Out: one way into 24932 Cutting Losses
UPDATE `quest_template` SET `NextQuestId`=26936, `ExclusiveGroup`=-26936 WHERE `Id`=26933 AND `NextQuestId` IN (0,26936) AND `ExclusiveGroup` IN (0,-26936); -- Foes Before Hoes: needed (with the rest of group -26936) for 26936 Lower the Boom
UPDATE `quest_template` SET `NextQuestId`=26936, `ExclusiveGroup`=-26936 WHERE `Id`=26978 AND `NextQuestId` IN (0,26936) AND `ExclusiveGroup` IN (0,-26936); -- Who Needs Cauldrons?: needed (with the rest of group -26936) for 26936 Lower the Boom
UPDATE `quest_template` SET `NextQuestId`=27168, `ExclusiveGroup`=-27168 WHERE `Id`=27166 AND `NextQuestId` IN (0,27168) AND `ExclusiveGroup` IN (0,-27168); -- Go Fletch!: needed (with the rest of group -27168) for 27168 Those That Couldn't Let Go
UPDATE `quest_template` SET `NextQuestId`=27168, `ExclusiveGroup`=-27168 WHERE `Id`=27167 AND `NextQuestId` IN (0,27168) AND `ExclusiveGroup` IN (0,-27168); -- A Mighty Hunger: needed (with the rest of group -27168) for 27168 Those That Couldn't Let Go
UPDATE `quest_template` SET `NextQuestId`=27205, `ExclusiveGroup`=-27205 WHERE `Id`=27198 AND `NextQuestId` IN (0,27205) AND `ExclusiveGroup` IN (0,-27205); -- Supporting the Troops: needed (with the rest of group -27205) for 27205 The Depravity of the Forsaken
UPDATE `quest_template` SET `NextQuestId`=27205, `ExclusiveGroup`=-27205 WHERE `Id`=27199 AND `NextQuestId` IN (0,27205) AND `ExclusiveGroup` IN (0,-27205); -- Ashes to Ashes: needed (with the rest of group -27205) for 27205 The Depravity of the Forsaken
UPDATE `quest_template` SET `NextQuestId`=27258, `ExclusiveGroup`=-27258 WHERE `Id`=27257 AND `NextQuestId` IN (0,27258) AND `ExclusiveGroup` IN (0,-27258); -- The Black Shield: needed (with the rest of group -27258) for 27258 The Black Shield
UPDATE `quest_template` SET `NextQuestId`=27258, `ExclusiveGroup`=-27258 WHERE `Id`=27259 AND `NextQuestId` IN (0,27258) AND `ExclusiveGroup` IN (0,-27258); -- Suspicious Hoofprints: needed (with the rest of group -27258) for 27258 The Black Shield
UPDATE `quest_template` SET `NextQuestId`=27258, `ExclusiveGroup`=-27258 WHERE `Id`=27261 AND `NextQuestId` IN (0,27258) AND `ExclusiveGroup` IN (0,-27258); -- Questioning Reethe: needed (with the rest of group -27258) for 27258 The Black Shield
UPDATE `quest_template` SET `NextQuestId`=27425, `ExclusiveGroup`=-27425 WHERE `Id`=27262 AND `NextQuestId` IN (0,27425) AND `ExclusiveGroup` IN (0,-27425); -- Suspicious Hoofprints: needed (with the rest of group -27425) for 27425 A Grim Connection
UPDATE `quest_template` SET `NextQuestId`=27425, `ExclusiveGroup`=-27425 WHERE `Id`=27285 AND `NextQuestId` IN (0,27425) AND `ExclusiveGroup` IN (0,-27425); -- The Black Shield: needed (with the rest of group -27425) for 27425 A Grim Connection
UPDATE `quest_template` SET `NextQuestId`=27425, `ExclusiveGroup`=-27425 WHERE `Id`=27288 AND `NextQuestId` IN (0,27425) AND `ExclusiveGroup` IN (0,-27425); -- The Deserters: needed (with the rest of group -27425) for 27425 A Grim Connection
UPDATE `quest_template` SET `NextQuestId`=27295, `ExclusiveGroup`=-27295 WHERE `Id`=27293 AND `NextQuestId` IN (0,27295) AND `ExclusiveGroup` IN (0,-27295); -- The Grimtotem Plot: needed (with the rest of group -27295) for 27295 Seek Out Tabetha
UPDATE `quest_template` SET `NextQuestId`=27295, `ExclusiveGroup`=-27295 WHERE `Id`=27294 AND `NextQuestId` IN (0,27295) AND `ExclusiveGroup` IN (0,-27295); -- More than Coincidence: needed (with the rest of group -27295) for 27295 Seek Out Tabetha
UPDATE `quest_template` SET `NextQuestId`=27428, `ExclusiveGroup`=-27428 WHERE `Id`=27426 AND `NextQuestId` IN (0,27428) AND `ExclusiveGroup` IN (0,-27428); -- Confirming the Suspicion: needed (with the rest of group -27428) for 27428 Tabetha's Assistance
UPDATE `quest_template` SET `NextQuestId`=27428, `ExclusiveGroup`=-27428 WHERE `Id`=27427 AND `NextQuestId` IN (0,27428) AND `ExclusiveGroup` IN (0,-27428); -- Arms of the Grimtotems: needed (with the rest of group -27428) for 27428 Tabetha's Assistance
UPDATE `quest_template` SET `NextQuestId`=27606, `ExclusiveGroup`=-27606 WHERE `Id`=27584 AND `NextQuestId` IN (0,27606) AND `ExclusiveGroup` IN (0,-27606); -- Blood in the Surf: needed (with the rest of group -27606) for 27606 Blast Him!
UPDATE `quest_template` SET `NextQuestId`=27606, `ExclusiveGroup`=-27606 WHERE `Id`=27586 AND `NextQuestId` IN (0,27606) AND `ExclusiveGroup` IN (0,-27606); -- Shells on the Sea Shore: needed (with the rest of group -27606) for 27606 Blast Him!
UPDATE `quest_template` SET `NextQuestId`=26528, `ExclusiveGroup`=-26528 WHERE `Id`=27625 AND `NextQuestId` IN (0,26528) AND `ExclusiveGroup` IN (0,-26528); -- In Defense of Quel'Danil: needed (with the rest of group -26528) for 26528 The Eye of Shadra
UPDATE `quest_template` SET `NextQuestId`=26528, `ExclusiveGroup`=-26528 WHERE `Id`=27626 AND `NextQuestId` IN (0,26528) AND `ExclusiveGroup` IN (0,-26528); -- The Highvale Documents: needed (with the rest of group -26528) for 26528 The Eye of Shadra
UPDATE `quest_template` SET `NextQuestId`=27688, `ExclusiveGroup`=-27688 WHERE `Id`=27652 AND `NextQuestId` IN (0,27688) AND `ExclusiveGroup` IN (0,-27688); -- Dark Assassins: needed (with the rest of group -27688) for 27688 Distract Them for Me
UPDATE `quest_template` SET `NextQuestId`=27689, `ExclusiveGroup`=-27689 WHERE `Id`=27653 AND `NextQuestId` IN (0,27689) AND `ExclusiveGroup` IN (0,-27689); -- Dark Assassins: needed (with the rest of group -27689) for 27689 Distract Them for Me
UPDATE `quest_template` SET `NextQuestId`=27688, `ExclusiveGroup`=-27688 WHERE `Id`=27654 AND `NextQuestId` IN (0,27688) AND `ExclusiveGroup` IN (0,-27688); -- Bring the Hammer Down: needed (with the rest of group -27688) for 27688 Distract Them for Me
UPDATE `quest_template` SET `NextQuestId`=27689, `ExclusiveGroup`=-27689 WHERE `Id`=27655 AND `NextQuestId` IN (0,27689) AND `ExclusiveGroup` IN (0,-27689); -- Bring the Hammer Down: needed (with the rest of group -27689) for 27689 Distract Them for Me
UPDATE `quest_template` SET `NextQuestId`=27849, `ExclusiveGroup`=-27849 WHERE `Id`=27795 AND `NextQuestId` IN (0,27849) AND `ExclusiveGroup` IN (0,-27849); -- Tides of Darkness: needed (with the rest of group -27849) for 27849 Assault on Stonard
UPDATE `quest_template` SET `NextQuestId`=27795, `ExclusiveGroup`=-27795 WHERE `Id`=27821 AND `NextQuestId` IN (0,27795) AND `ExclusiveGroup` IN (0,-27795); -- Orcs and Humans: needed (with the rest of group -27795) for 27795 Tides of Darkness
UPDATE `quest_template` SET `NextQuestId`=27795, `ExclusiveGroup`=-27795 WHERE `Id`=27822 AND `NextQuestId` IN (0,27795) AND `ExclusiveGroup` IN (0,-27795); -- Lumbering Oafs: needed (with the rest of group -27795) for 27795 Tides of Darkness
UPDATE `quest_template` SET `NextQuestId`=27918, `ExclusiveGroup`=-27918 WHERE `Id`=27840 AND `NextQuestId` IN (0,27918) AND `ExclusiveGroup` IN (0,-27918); -- Draenethyst Crystals: needed (with the rest of group -27918) for 27918 The Harborage
UPDATE `quest_template` SET `NextQuestId`=27849, `ExclusiveGroup`=-27849 WHERE `Id`=27843 AND `NextQuestId` IN (0,27849) AND `ExclusiveGroup` IN (0,-27849); -- Reinforcements Denied: needed (with the rest of group -27849) for 27849 Assault on Stonard
UPDATE `quest_template` SET `NextQuestId`=27849, `ExclusiveGroup`=-27849 WHERE `Id`=27845 AND `NextQuestId` IN (0,27849) AND `ExclusiveGroup` IN (0,-27849); -- Marking the Fallen: needed (with the rest of group -27849) for 27849 Assault on Stonard
UPDATE `quest_template` SET `NextQuestId`=27854, `ExclusiveGroup`=-27854 WHERE `Id`=27852 AND `NextQuestId` IN (0,27854) AND `ExclusiveGroup` IN (0,-27854); -- Orcs and Humans: needed (with the rest of group -27854) for 27854 Tides of Darkness
UPDATE `quest_template` SET `NextQuestId`=27854, `ExclusiveGroup`=-27854 WHERE `Id`=27853 AND `NextQuestId` IN (0,27854) AND `ExclusiveGroup` IN (0,-27854); -- Lumbering Oafs: needed (with the rest of group -27854) for 27854 Tides of Darkness
UPDATE `quest_template` SET `NextQuestId`=27857, `ExclusiveGroup`=-27857 WHERE `Id`=27854 AND `NextQuestId` IN (0,27857) AND `ExclusiveGroup` IN (0,-27857); -- Tides of Darkness: needed (with the rest of group -27857) for 27857 We're Under Attack!
UPDATE `quest_template` SET `NextQuestId`=27857, `ExclusiveGroup`=-27857 WHERE `Id`=27855 AND `NextQuestId` IN (0,27857) AND `ExclusiveGroup` IN (0,-27857); -- Reinforcements Denied: needed (with the rest of group -27857) for 27857 We're Under Attack!
UPDATE `quest_template` SET `NextQuestId`=27857, `ExclusiveGroup`=-27857 WHERE `Id`=27856 AND `NextQuestId` IN (0,27857) AND `ExclusiveGroup` IN (0,-27857); -- Marking the Fallen: needed (with the rest of group -27857) for 27857 We're Under Attack!
UPDATE `quest_template` SET `NextQuestId`=27918, `ExclusiveGroup`=-27918 WHERE `Id`=27860 AND `NextQuestId` IN (0,27918) AND `ExclusiveGroup` IN (0,-27918); -- The Lost Ones: needed (with the rest of group -27918) for 27918 The Harborage
UPDATE `quest_template` SET `NextQuestId`=27902, `ExclusiveGroup`=-27902 WHERE `Id`=27875 AND `NextQuestId` IN (0,27902) AND `ExclusiveGroup` IN (0,-27902); -- Prayerblossom: needed (with the rest of group -27902) for 27902 The Purespring
UPDATE `quest_template` SET `NextQuestId`=27902, `ExclusiveGroup`=-27902 WHERE `Id`=27876 AND `NextQuestId` IN (0,27902) AND `ExclusiveGroup` IN (0,-27902); -- Secrets of the Mire: needed (with the rest of group -27902) for 27902 The Purespring
UPDATE `quest_template` SET `NextQuestId`=27909, `ExclusiveGroup`=-27909 WHERE `Id`=27907 AND `NextQuestId` IN (0,27909) AND `ExclusiveGroup` IN (0,-27909); -- Prayerblossom: needed (with the rest of group -27909) for 27909 The Purespring
UPDATE `quest_template` SET `NextQuestId`=27909, `ExclusiveGroup`=-27909 WHERE `Id`=27908 AND `NextQuestId` IN (0,27909) AND `ExclusiveGroup` IN (0,-27909); -- Secrets of the Mire: needed (with the rest of group -27909) for 27909 The Purespring
UPDATE `quest_template` SET `NextQuestId`=27911, `ExclusiveGroup`=-27911 WHERE `Id`=27909 AND `NextQuestId` IN (0,27911) AND `ExclusiveGroup` IN (0,-27911); -- The Purespring: needed (with the rest of group -27911) for 27911 With Dying Breath
UPDATE `quest_template` SET `NextQuestId`=27911, `ExclusiveGroup`=-27911 WHERE `Id`=27910 AND `NextQuestId` IN (0,27911) AND `ExclusiveGroup` IN (0,-27911); -- Last Regrets: needed (with the rest of group -27911) for 27911 With Dying Breath
UPDATE `quest_template` SET `NextQuestId`=27979, `ExclusiveGroup`=-27979 WHERE `Id`=27976 AND `NextQuestId` IN (0,27979) AND `ExclusiveGroup` IN (0,-27979); -- Curse These Fat Fingers: needed (with the rest of group -27979) for 27979 Dark Ministry
UPDATE `quest_template` SET `NextQuestId`=27979, `ExclusiveGroup`=-27979 WHERE `Id`=27977 AND `NextQuestId` IN (0,27979) AND `ExclusiveGroup` IN (0,-27979); -- Recon Essentials: needed (with the rest of group -27979) for 27979 Dark Ministry
UPDATE `quest_template` SET `NextQuestId`=28047, `ExclusiveGroup`=-28047 WHERE `Id`=28045 AND `NextQuestId` IN (0,28047) AND `ExclusiveGroup` IN (0,-28047); -- The Greatest Flavor in the World!: needed (with the rest of group -28047) for 28047 Freezing the Pipes
UPDATE `quest_template` SET `NextQuestId`=28047, `ExclusiveGroup`=-28047 WHERE `Id`=28051 AND `NextQuestId` IN (0,28047) AND `ExclusiveGroup` IN (0,-28047); -- We All Scream for Ice Cream... and then Die!: needed (with the rest of group -28047) for 28047 Freezing the Pipes
UPDATE `quest_template` SET `NextQuestId`=28157 WHERE `Id`=28143 AND `NextQuestId` IN (0,28157); -- To the Withering: one way into 28157 Four Twilight Elements
UPDATE `quest_template` SET `NextQuestId`=28315, `ExclusiveGroup`=-28315 WHERE `Id`=28311 AND `NextQuestId` IN (0,28315) AND `ExclusiveGroup` IN (0,-28315); -- Blackened Ashes: needed (with the rest of group -28315) for 28315 Draconic Vanguard
UPDATE `quest_template` SET `NextQuestId`=28315, `ExclusiveGroup`=-28315 WHERE `Id`=28312 AND `NextQuestId` IN (0,28315) AND `ExclusiveGroup` IN (0,-28315); -- Latent Demons of the Land: needed (with the rest of group -28315) for 28315 Draconic Vanguard
UPDATE `quest_template` SET `NextQuestId`=28315, `ExclusiveGroup`=-28315 WHERE `Id`=28313 AND `NextQuestId` IN (0,28315) AND `ExclusiveGroup` IN (0,-28315); -- A Heap of Delicious Worg: needed (with the rest of group -28315) for 28315 Draconic Vanguard
UPDATE `quest_template` SET `NextQuestId`=28357, `ExclusiveGroup`=-28357 WHERE `Id`=28333 AND `NextQuestId` IN (0,28357) AND `ExclusiveGroup` IN (0,-28357); -- It's Time to Oil Up: needed (with the rest of group -28357) for 28357 Take it to the Tree
UPDATE `quest_template` SET `NextQuestId`=28357, `ExclusiveGroup`=-28357 WHERE `Id`=28334 AND `NextQuestId` IN (0,28357) AND `ExclusiveGroup` IN (0,-28357); -- A Flare Fight: needed (with the rest of group -28357) for 28357 Take it to the Tree
UPDATE `quest_template` SET `NextQuestId`=28395, `ExclusiveGroup`=-28395 WHERE `Id`=28338 AND `NextQuestId` IN (0,28395) AND `ExclusiveGroup` IN (0,-28395); -- Deadwood of the North: needed (with the rest of group -28395) for 28395 Feathers for Nafien
UPDATE `quest_template` SET `NextQuestId`=28395, `ExclusiveGroup`=-28395 WHERE `Id`=28364 AND `NextQuestId` IN (0,28395) AND `ExclusiveGroup` IN (0,-28395); -- The Chieftain's Key: needed (with the rest of group -28395) for 28395 Feathers for Nafien
UPDATE `quest_template` SET `NextQuestId`=28395, `ExclusiveGroup`=-28395 WHERE `Id`=28366 AND `NextQuestId` IN (0,28395) AND `ExclusiveGroup` IN (0,-28395); -- Disarming Bears: needed (with the rest of group -28395) for 28395 Feathers for Nafien
UPDATE `quest_template` SET `NextQuestId`=28407, `ExclusiveGroup`=-28407 WHERE `Id`=28378 AND `NextQuestId` IN (0,28407) AND `ExclusiveGroup` IN (0,-28407); -- Find Fanny: needed (with the rest of group -28407) for 28407 The Bachelorette
UPDATE `quest_template` SET `NextQuestId`=28407, `ExclusiveGroup`=-28407 WHERE `Id`=28379 AND `NextQuestId` IN (0,28407) AND `ExclusiveGroup` IN (0,-28407); -- Ogre Bashin': needed (with the rest of group -28407) for 28407 The Bachelorette
UPDATE `quest_template` SET `NextQuestId`=28387, `ExclusiveGroup`=-28387 WHERE `Id`=28385 AND `NextQuestId` IN (0,28387) AND `ExclusiveGroup` IN (0,-28387); -- Oil and Irony: needed (with the rest of group -28387) for 28387 Burnout
UPDATE `quest_template` SET `NextQuestId`=28387, `ExclusiveGroup`=-28387 WHERE `Id`=28386 AND `NextQuestId` IN (0,28387) AND `ExclusiveGroup` IN (0,-28387); -- Borrowed Bombs: needed (with the rest of group -28387) for 28387 Burnout
UPDATE `quest_template` SET `NextQuestId`=28177 WHERE `Id`=28416 AND `NextQuestId` IN (0,28177); -- Burning Vengeance: one way into 28177 Stocking Up
UPDATE `quest_template` SET `NextQuestId`=28225 WHERE `Id`=28426 AND `NextQuestId` IN (0,28225); -- Chiselgrip, the Heart of the Steppes: one way into 28225 Prove Yer Allegiance
UPDATE `quest_template` SET `NextQuestId`=28446, `ExclusiveGroup`=-28446 WHERE `Id`=28443 AND `NextQuestId` IN (0,28446) AND `ExclusiveGroup` IN (0,-28446); -- Blackened Ashes: needed (with the rest of group -28446) for 28446 Blood Tour
UPDATE `quest_template` SET `NextQuestId`=28446, `ExclusiveGroup`=-28446 WHERE `Id`=28444 AND `NextQuestId` IN (0,28446) AND `ExclusiveGroup` IN (0,-28446); -- Latent Demons of the Land: needed (with the rest of group -28446) for 28446 Blood Tour
UPDATE `quest_template` SET `NextQuestId`=28446, `ExclusiveGroup`=-28446 WHERE `Id`=28445 AND `NextQuestId` IN (0,28446) AND `ExclusiveGroup` IN (0,-28446); -- A Heap of Delicious Worg: needed (with the rest of group -28446) for 28446 Blood Tour
UPDATE `quest_template` SET `NextQuestId`=28674, `ExclusiveGroup`=-28674 WHERE `Id`=28628 AND `NextQuestId` IN (0,28674) AND `ExclusiveGroup` IN (0,-28674); -- Ice Delivery: needed (with the rest of group -28674) for 28674 Starfall Village
UPDATE `quest_template` SET `NextQuestId`=28674, `ExclusiveGroup`=-28674 WHERE `Id`=28722 AND `NextQuestId` IN (0,28674) AND `ExclusiveGroup` IN (0,-28674); -- Yetiphobia: needed (with the rest of group -28674) for 28674 Starfall Village
UPDATE `quest_template` SET `NextQuestId`=27742 WHERE `Id`=28885 AND `NextQuestId` IN (0,27742); -- Mr. Goldmine's Wild Ride: one way into 27742 A Little on the Side
UPDATE `quest_template` SET `NextQuestId`=29117, `ExclusiveGroup`=-29117 WHERE `Id`=29093 AND `NextQuestId` IN (0,29117) AND `ExclusiveGroup` IN (0,-29117); -- Cruisin' the Chasm: needed (with the rest of group -29117) for 29117 Let's Go Fly a Kite
UPDATE `quest_template` SET `NextQuestId`=29117, `ExclusiveGroup`=-29117 WHERE `Id`=29106 AND `NextQuestId` IN (0,29117) AND `ExclusiveGroup` IN (0,-29117); -- The Biggest Diamond Ever!: needed (with the rest of group -29117) for 29117 Let's Go Fly a Kite
UPDATE `quest_template` SET `NextQuestId`=29117, `ExclusiveGroup`=-29117 WHERE `Id`=29107 AND `NextQuestId` IN (0,29117) AND `ExclusiveGroup` IN (0,-29117); -- Malfurion Has Returned!: needed (with the rest of group -29117) for 29117 Let's Go Fly a Kite
UPDATE `quest_template` SET `NextQuestId`=29190, `ExclusiveGroup`=-29190 WHERE `Id`=29146 AND `NextQuestId` IN (0,29190) AND `ExclusiveGroup` IN (0,-29190); -- Ridin' the Rocketway: needed (with the rest of group -29190) for 29190 Let's Go Fly a Kite
UPDATE `quest_template` SET `NextQuestId`=29190, `ExclusiveGroup`=-29190 WHERE `Id`=29167 AND `NextQuestId` IN (0,29190) AND `ExclusiveGroup` IN (0,-29190); -- The Banshee Queen: needed (with the rest of group -29190) for 29190 Let's Go Fly a Kite
UPDATE `quest_template` SET `NextQuestId`=29190, `ExclusiveGroup`=-29190 WHERE `Id`=29176 AND `NextQuestId` IN (0,29190) AND `ExclusiveGroup` IN (0,-29190); -- The Fallen Chieftain: needed (with the rest of group -29190) for 29190 Let's Go Fly a Kite
UPDATE `quest_template` SET `NextQuestId`=29586, `ExclusiveGroup`=-29586 WHERE `Id`=29578 AND `NextQuestId` IN (0,29586) AND `ExclusiveGroup` IN (0,-29586); -- Defiance: needed (with the rest of group -29586) for 29586 The Splintered Path
UPDATE `quest_template` SET `NextQuestId`=29586, `ExclusiveGroup`=-29586 WHERE `Id`=29579 AND `NextQuestId` IN (0,29586) AND `ExclusiveGroup` IN (0,-29586); -- Rally the Survivors: needed (with the rest of group -29586) for 29586 The Splintered Path
UPDATE `quest_template` SET `NextQuestId`=29586, `ExclusiveGroup`=-29586 WHERE `Id`=29580 AND `NextQuestId` IN (0,29586) AND `ExclusiveGroup` IN (0,-29586); -- Orchard-Supplied Hardware: needed (with the rest of group -29586) for 29586 The Splintered Path
UPDATE `quest_template` SET `NextQuestId`=29754, `ExclusiveGroup`=-29754 WHERE `Id`=29753 AND `NextQuestId` IN (0,29754) AND `ExclusiveGroup` IN (0,-29754); -- Back to Nature: needed (with the rest of group -29754) for 29754 To Bridge Earth and Sky
UPDATE `quest_template` SET `NextQuestId`=29754, `ExclusiveGroup`=-29754 WHERE `Id`=29756 AND `NextQuestId` IN (0,29754) AND `ExclusiveGroup` IN (0,-29754); -- A Humble Offering: needed (with the rest of group -29754) for 29754 To Bridge Earth and Sky
UPDATE `quest_template` SET `NextQuestId`=29894, `ExclusiveGroup`=-29894 WHERE `Id`=29762 AND `NextQuestId` IN (0,29894) AND `ExclusiveGroup` IN (0,-29894); -- Family Heirlooms: needed (with the rest of group -29894) for 29894 Spirits of the Water
UPDATE `quest_template` SET `NextQuestId`=29762, `ExclusiveGroup`=-29762 WHERE `Id`=29883 AND `NextQuestId` IN (0,29762) AND `ExclusiveGroup` IN (0,-29762); -- The Pearlfin Situation: needed (with the rest of group -29762) for 29762 Family Heirlooms
UPDATE `quest_template` SET `NextQuestId`=29762, `ExclusiveGroup`=-29762 WHERE `Id`=29885 AND `NextQuestId` IN (0,29762) AND `ExclusiveGroup` IN (0,-29762); -- Road Rations: needed (with the rest of group -29762) for 29762 Family Heirlooms
UPDATE `quest_template` SET `NextQuestId`=29894, `ExclusiveGroup`=-29894 WHERE `Id`=29887 AND `NextQuestId` IN (0,29894) AND `ExclusiveGroup` IN (0,-29894); -- The Elder's Instruments: needed (with the rest of group -29894) for 29894 Spirits of the Water
UPDATE `quest_template` SET `NextQuestId`=29890, `ExclusiveGroup`=-29890 WHERE `Id`=29891 AND `NextQuestId` IN (0,29890) AND `ExclusiveGroup` IN (0,-29890); -- Potency: needed (with the rest of group -29890) for 29890 Finding Your Center
UPDATE `quest_template` SET `NextQuestId`=29890, `ExclusiveGroup`=-29890 WHERE `Id`=29892 AND `NextQuestId` IN (0,29890) AND `ExclusiveGroup` IN (0,-29890); -- Body: needed (with the rest of group -29890) for 29890 Finding Your Center
UPDATE `quest_template` SET `NextQuestId`=29890, `ExclusiveGroup`=-29890 WHERE `Id`=29893 AND `NextQuestId` IN (0,29890) AND `ExclusiveGroup` IN (0,-29890); -- Hue: needed (with the rest of group -29890) for 29890 Finding Your Center
UPDATE `quest_template` SET `NextQuestId`=29901, `ExclusiveGroup`=-29901 WHERE `Id`=29898 AND `NextQuestId` IN (0,29901) AND `ExclusiveGroup` IN (0,-29901); -- Sacred Waters: needed (with the rest of group -29901) for 29901 Anduin's Decision
UPDATE `quest_template` SET `NextQuestId`=29901, `ExclusiveGroup`=-29901 WHERE `Id`=29899 AND `NextQuestId` IN (0,29901) AND `ExclusiveGroup` IN (0,-29901); -- Rest in Peace: needed (with the rest of group -29901) for 29901 Anduin's Decision
UPDATE `quest_template` SET `NextQuestId`=29901, `ExclusiveGroup`=-29901 WHERE `Id`=29900 AND `NextQuestId` IN (0,29901) AND `ExclusiveGroup` IN (0,-29901); -- An Ancient Legend: needed (with the rest of group -29901) for 29901 Anduin's Decision
UPDATE `quest_template` SET `NextQuestId`=29918, `ExclusiveGroup`=-29918 WHERE `Id`=29916 AND `NextQuestId` IN (0,29918) AND `ExclusiveGroup` IN (0,-29918); -- Piercing Talons and Slavering Jaws: needed (with the rest of group -29918) for 29918 A Lesson in Bravery
UPDATE `quest_template` SET `NextQuestId`=29918, `ExclusiveGroup`=-29918 WHERE `Id`=29917 AND `NextQuestId` IN (0,29918) AND `ExclusiveGroup` IN (0,-29918); -- Lupello: needed (with the rest of group -29918) for 29918 A Lesson in Bravery
UPDATE `quest_template` SET `NextQuestId`=29971, `ExclusiveGroup`=-29971 WHERE `Id`=29939 AND `NextQuestId` IN (0,29971) AND `ExclusiveGroup` IN (0,-29971); -- Boom Bait: needed (with the rest of group -29971) for 29971 The Scouts Return
UPDATE `quest_template` SET `NextQuestId`=29971, `ExclusiveGroup`=-29971 WHERE `Id`=29942 AND `NextQuestId` IN (0,29971) AND `ExclusiveGroup` IN (0,-29971); -- Silly Wikket, Slickies are for Hozen: needed (with the rest of group -29971) for 29971 The Scouts Return
UPDATE `quest_template` SET `NextQuestId`=30046, `ExclusiveGroup`=-30046 WHERE `Id`=29951 AND `NextQuestId` IN (0,30046) AND `ExclusiveGroup` IN (0,-30046); -- Muddy Water: needed (with the rest of group -30046) for 30046 Chen's Resolution
UPDATE `quest_template` SET `NextQuestId`=30046, `ExclusiveGroup`=-30046 WHERE `Id`=29952 AND `NextQuestId` IN (0,30046) AND `ExclusiveGroup` IN (0,-30046); -- Broken Dreams: needed (with the rest of group -30046) for 30046 Chen's Resolution
UPDATE `quest_template` SET `NextQuestId`=31230 WHERE `Id`=30015 AND `NextQuestId` IN (0,31230); -- Dawn's Blossom: one way into 31230 Welcome to Dawn's Blossom
UPDATE `quest_template` SET `NextQuestId`=30127, `ExclusiveGroup`=-30127 WHERE `Id`=30123 AND `NextQuestId` IN (0,30127) AND `ExclusiveGroup` IN (0,-30127); -- Skitterer Stew: needed (with the rest of group -30127) for 30127 Threat from Dojan
UPDATE `quest_template` SET `NextQuestId`=30127, `ExclusiveGroup`=-30127 WHERE `Id`=30124 AND `NextQuestId` IN (0,30127) AND `ExclusiveGroup` IN (0,-30127); -- Blind Them!: needed (with the rest of group -30127) for 30127 Threat from Dojan
UPDATE `quest_template` SET `NextQuestId`=30164, `ExclusiveGroup`=-30164 WHERE `Id`=30163 AND `NextQuestId` IN (0,30164) AND `ExclusiveGroup` IN (0,-30164); -- For the Tribe: needed (with the rest of group -30164) for 30164 The Stoneplow Convoy
UPDATE `quest_template` SET `NextQuestId`=30269 WHERE `Id`=30178 AND `NextQuestId` IN (0,30269); -- Into the Wilds: one way into 30269 Unsafe Passage
UPDATE `quest_template` SET `NextQuestId`=30185, `ExclusiveGroup`=-30185 WHERE `Id`=30182 AND `NextQuestId` IN (0,30185) AND `ExclusiveGroup` IN (0,-30185); -- Fox Mastery: needed (with the rest of group -30185) for 30185 Tortoise Mastery
UPDATE `quest_template` SET `NextQuestId`=30185, `ExclusiveGroup`=-30185 WHERE `Id`=30184 AND `NextQuestId` IN (0,30185) AND `ExclusiveGroup` IN (0,-30185); -- Mushan Mastery: Darkhide: needed (with the rest of group -30185) for 30185 Tortoise Mastery
UPDATE `quest_template` SET `NextQuestId`=30164, `ExclusiveGroup`=-30164 WHERE `Id`=30229 AND `NextQuestId` IN (0,30164) AND `ExclusiveGroup` IN (0,-30164); -- The Greater Danger: needed (with the rest of group -30164) for 30164 The Stoneplow Convoy
UPDATE `quest_template` SET `NextQuestId`=30164, `ExclusiveGroup`=-30164 WHERE `Id`=30230 AND `NextQuestId` IN (0,30164) AND `ExclusiveGroup` IN (0,-30164); -- Re-Reclaim: needed (with the rest of group -30164) for 30164 The Stoneplow Convoy
UPDATE `quest_template` SET `NextQuestId`=30243, `ExclusiveGroup`=-30243 WHERE `Id`=30240 AND `NextQuestId` IN (0,30243) AND `ExclusiveGroup` IN (0,-30243); -- Survival Ring: Flame: needed (with the rest of group -30243) for 30243 Mantid Under Fire
UPDATE `quest_template` SET `NextQuestId`=30271, `ExclusiveGroup`=-30271 WHERE `Id`=30268 AND `NextQuestId` IN (0,30271) AND `ExclusiveGroup` IN (0,-30271); -- The Murksweats: needed (with the rest of group -30271) for 30271 Sha Can Awe
UPDATE `quest_template` SET `NextQuestId`=30271, `ExclusiveGroup`=-30271 WHERE `Id`=30270 AND `NextQuestId` IN (0,30271) AND `ExclusiveGroup` IN (0,-30271); -- Blinding the Riverblades: needed (with the rest of group -30271) for 30271 Sha Can Awe
UPDATE `quest_template` SET `NextQuestId`=30243, `ExclusiveGroup`=-30243 WHERE `Id`=30306 AND `NextQuestId` IN (0,30243) AND `ExclusiveGroup` IN (0,-30243); -- The Battle Ring: needed (with the rest of group -30243) for 30243 Mantid Under Fire
UPDATE `quest_template` SET `NextQuestId`=30622 WHERE `Id`=30360 AND `NextQuestId` IN (0,30622); -- Warn Stoneplow: one way into 30622 The Swarm Begins
UPDATE `quest_template` SET `NextQuestId`=30622 WHERE `Id`=30376 AND `NextQuestId` IN (0,30622); -- Hope Springs Eternal: one way into 30622 The Swarm Begins
UPDATE `quest_template` SET `NextQuestId`=30595 WHERE `Id`=30515 AND `NextQuestId` IN (0,30595); -- Challenge Accepted: one way into 30595 Profiting off of the Past
UPDATE `quest_template` SET `NextQuestId`=31252, `ExclusiveGroup`=-31252 WHERE `Id`=30571 AND `NextQuestId` IN (0,31252) AND `ExclusiveGroup` IN (0,-31252); -- Farmhand Freedom: needed (with the rest of group -31252) for 31252 Back to Westwind Rest
UPDATE `quest_template` SET `NextQuestId`=31252, `ExclusiveGroup`=-31252 WHERE `Id`=30581 AND `NextQuestId` IN (0,31252) AND `ExclusiveGroup` IN (0,-31252); -- ... and the Pot, Too!: needed (with the rest of group -31252) for 31252 Back to Westwind Rest
UPDATE `quest_template` SET `NextQuestId`=30651, `ExclusiveGroup`=-30651 WHERE `Id`=30619 AND `NextQuestId` IN (0,30651) AND `ExclusiveGroup` IN (0,-30651); -- Mogu?! Oh No-gu!: needed (with the rest of group -30651) for 30651 Barrels of Fun
UPDATE `quest_template` SET `NextQuestId`=30656, `ExclusiveGroup`=-30656 WHERE `Id`=30620 AND `NextQuestId` IN (0,30656) AND `ExclusiveGroup` IN (0,-30656); -- Mogu?! Oh No-gu!: needed (with the rest of group -30656) for 30656 Barrels of Fun
UPDATE `quest_template` SET `NextQuestId`=30271, `ExclusiveGroup`=-30271 WHERE `Id`=30694 AND `NextQuestId` IN (0,30271) AND `ExclusiveGroup` IN (0,-30271); -- Tread Lightly: needed (with the rest of group -30271) for 30271 Sha Can Awe
UPDATE `quest_template` SET `NextQuestId`=30774, `ExclusiveGroup`=-30774 WHERE `Id`=30769 AND `NextQuestId` IN (0,30774) AND `ExclusiveGroup` IN (0,-30774); -- First Assault: needed (with the rest of group -30774) for 30774 Ranger Rescue
UPDATE `quest_template` SET `NextQuestId`=30774, `ExclusiveGroup`=-30774 WHERE `Id`=30770 AND `NextQuestId` IN (0,30774) AND `ExclusiveGroup` IN (0,-30774); -- Running Rampant: needed (with the rest of group -30774) for 30774 Ranger Rescue
UPDATE `quest_template` SET `NextQuestId`=30774, `ExclusiveGroup`=-30774 WHERE `Id`=30771 AND `NextQuestId` IN (0,30774) AND `ExclusiveGroup` IN (0,-30774); -- Perfect Pitch: needed (with the rest of group -30774) for 30774 Ranger Rescue
UPDATE `quest_template` SET `NextQuestId`=30776, `ExclusiveGroup`=-30776 WHERE `Id`=30772 AND `NextQuestId` IN (0,30776) AND `ExclusiveGroup` IN (0,-30776); -- Seeing Red: needed (with the rest of group -30776) for 30776 Jung Duk
UPDATE `quest_template` SET `NextQuestId`=30776, `ExclusiveGroup`=-30776 WHERE `Id`=30773 AND `NextQuestId` IN (0,30776) AND `ExclusiveGroup` IN (0,-30776); -- Pitching In: needed (with the rest of group -30776) for 30776 Jung Duk
UPDATE `quest_template` SET `NextQuestId`=30776, `ExclusiveGroup`=-30776 WHERE `Id`=30774 AND `NextQuestId` IN (0,30776) AND `ExclusiveGroup` IN (0,-30776); -- Ranger Rescue: needed (with the rest of group -30776) for 30776 Jung Duk
UPDATE `quest_template` SET `NextQuestId`=30784, `ExclusiveGroup`=-30784 WHERE `Id`=30782 AND `NextQuestId` IN (0,30784) AND `ExclusiveGroup` IN (0,-30784); -- Spiteful Spirits: needed (with the rest of group -30784) for 30784 The Point of No Return
UPDATE `quest_template` SET `NextQuestId`=30784, `ExclusiveGroup`=-30784 WHERE `Id`=30783 AND `NextQuestId` IN (0,30784) AND `ExclusiveGroup` IN (0,-30784); -- Hatred Becomes Us: needed (with the rest of group -30784) for 30784 The Point of No Return
UPDATE `quest_template` SET `NextQuestId`=30793, `ExclusiveGroup`=-30793 WHERE `Id`=30790 AND `NextQuestId` IN (0,30793) AND `ExclusiveGroup` IN (0,-30793); -- Golgoss Hungers: needed (with the rest of group -30793) for 30793 Mists' Opportunity
UPDATE `quest_template` SET `NextQuestId`=30793, `ExclusiveGroup`=-30793 WHERE `Id`=30791 AND `NextQuestId` IN (0,30793) AND `ExclusiveGroup` IN (0,-30793); -- Arconiss Thirsts: needed (with the rest of group -30793) for 30793 Mists' Opportunity
UPDATE `quest_template` SET `NextQuestId`=30793, `ExclusiveGroup`=-30793 WHERE `Id`=30792 AND `NextQuestId` IN (0,30793) AND `ExclusiveGroup` IN (0,-30793); -- Orbiss Fades: needed (with the rest of group -30793) for 30793 Mists' Opportunity
UPDATE `quest_template` SET `NextQuestId`=30819, `ExclusiveGroup`=-30819 WHERE `Id`=30805 AND `NextQuestId` IN (0,30819) AND `ExclusiveGroup` IN (0,-30819); -- Justice: needed (with the rest of group -30819) for 30819 Preparing the Remains
UPDATE `quest_template` SET `NextQuestId`=30819, `ExclusiveGroup`=-30819 WHERE `Id`=30806 AND `NextQuestId` IN (0,30819) AND `ExclusiveGroup` IN (0,-30819); -- The Scent of Life: needed (with the rest of group -30819) for 30819 Preparing the Remains
UPDATE `quest_template` SET `NextQuestId`=30819, `ExclusiveGroup`=-30819 WHERE `Id`=30807 AND `NextQuestId` IN (0,30819) AND `ExclusiveGroup` IN (0,-30819); -- By the Falls, For the Fallen: needed (with the rest of group -30819) for 30819 Preparing the Remains
UPDATE `quest_template` SET `NextQuestId`=31895, `ExclusiveGroup`=-31895 WHERE `Id`=30926 AND `NextQuestId` IN (0,31895) AND `ExclusiveGroup` IN (0,-31895); -- The Terrible Truth: needed (with the rest of group -31895) for 31895 Better Off Dread
UPDATE `quest_template` SET `NextQuestId`=31895, `ExclusiveGroup`=-31895 WHERE `Id`=30927 AND `NextQuestId` IN (0,31895) AND `ExclusiveGroup` IN (0,-31895); -- Give Them Peace: needed (with the rest of group -31895) for 31895 Better Off Dread
UPDATE `quest_template` SET `NextQuestId`=31895, `ExclusiveGroup`=-31895 WHERE `Id`=30928 AND `NextQuestId` IN (0,31895) AND `ExclusiveGroup` IN (0,-31895); -- A Trail of Fear: needed (with the rest of group -31895) for 31895 Better Off Dread
UPDATE `quest_template` SET `NextQuestId`=31011, `ExclusiveGroup`=-31011 WHERE `Id`=30942 AND `NextQuestId` IN (0,31011) AND `ExclusiveGroup` IN (0,-31011); -- Make A Fighter Out of Me: needed (with the rest of group -31011) for 31011 Enemies At Our Door
UPDATE `quest_template` SET `NextQuestId`=31011, `ExclusiveGroup`=-31011 WHERE `Id`=30943 AND `NextQuestId` IN (0,31011) AND `ExclusiveGroup` IN (0,-31011); -- Handle With Care: needed (with the rest of group -31011) for 31011 Enemies At Our Door
UPDATE `quest_template` SET `NextQuestId`=31011, `ExclusiveGroup`=-31011 WHERE `Id`=30944 AND `NextQuestId` IN (0,31011) AND `ExclusiveGroup` IN (0,-31011); -- It Takes A Village: needed (with the rest of group -31011) for 31011 Enemies At Our Door
UPDATE `quest_template` SET `NextQuestId`=31011, `ExclusiveGroup`=-31011 WHERE `Id`=30945 AND `NextQuestId` IN (0,31011) AND `ExclusiveGroup` IN (0,-31011); -- What's Yours Is Mine: needed (with the rest of group -31011) for 31011 Enemies At Our Door
UPDATE `quest_template` SET `NextQuestId`=31003, `ExclusiveGroup`=-31003 WHERE `Id`=31001 AND `NextQuestId` IN (0,31003) AND `ExclusiveGroup` IN (0,-31003); -- Falling Down: needed (with the rest of group -31003) for 31003 Psycho Mantid
UPDATE `quest_template` SET `NextQuestId`=31003, `ExclusiveGroup`=-31003 WHERE `Id`=31002 AND `NextQuestId` IN (0,31003) AND `ExclusiveGroup` IN (0,-31003); -- Nope: needed (with the rest of group -31003) for 31003 Psycho Mantid
UPDATE `quest_template` SET `NextQuestId`=31022, `ExclusiveGroup`=-31022 WHERE `Id`=31020 AND `NextQuestId` IN (0,31022) AND `ExclusiveGroup` IN (0,-31022); -- Feeding the Beast: needed (with the rest of group -31022) for 31022 Kypari Zar
UPDATE `quest_template` SET `NextQuestId`=31022, `ExclusiveGroup`=-31022 WHERE `Id`=31021 AND `NextQuestId` IN (0,31022) AND `ExclusiveGroup` IN (0,-31022); -- Living Amber: needed (with the rest of group -31022) for 31022 Kypari Zar
UPDATE `quest_template` SET `NextQuestId`=31073, `ExclusiveGroup`=-31073 WHERE `Id`=31069 AND `NextQuestId` IN (0,31073) AND `ExclusiveGroup` IN (0,-31073); -- Bound With Shade: needed (with the rest of group -31073) for 31073 Bound With Wood
UPDATE `quest_template` SET `NextQuestId`=31073, `ExclusiveGroup`=-31073 WHERE `Id`=31070 AND `NextQuestId` IN (0,31073) AND `ExclusiveGroup` IN (0,-31073); -- Daggers of the Great Ones: needed (with the rest of group -31073) for 31073 Bound With Wood
UPDATE `quest_template` SET `NextQuestId`=31075, `ExclusiveGroup`=-31075 WHERE `Id`=31071 AND `NextQuestId` IN (0,31075) AND `ExclusiveGroup` IN (0,-31075); -- I Bring Us Great Shame: needed (with the rest of group -31075) for 31075 Sunset Kings
UPDATE `quest_template` SET `NextQuestId`=31075, `ExclusiveGroup`=-31075 WHERE `Id`=31073 AND `NextQuestId` IN (0,31075) AND `ExclusiveGroup` IN (0,-31075); -- Bound With Wood: needed (with the rest of group -31075) for 31075 Sunset Kings
UPDATE `quest_template` SET `NextQuestId`=31075, `ExclusiveGroup`=-31075 WHERE `Id`=31074 AND `NextQuestId` IN (0,31075) AND `ExclusiveGroup` IN (0,-31075); -- Wood and Shade: needed (with the rest of group -31075) for 31075 Sunset Kings
UPDATE `quest_template` SET `NextQuestId`=31075, `ExclusiveGroup`=-31075 WHERE `Id`=31078 AND `NextQuestId` IN (0,31075) AND `ExclusiveGroup` IN (0,-31075); -- Han Stormstout: needed (with the rest of group -31075) for 31075 Sunset Kings
UPDATE `quest_template` SET `NextQuestId`=31077 WHERE `Id`=31129 AND `NextQuestId` IN (0,31077); -- Fate of the Stormstouts: one way into 31077 Evie Stormstout
UPDATE `quest_template` SET `NextQuestId`=25037 WHERE `Id`=31163 AND `NextQuestId` IN (0,25037); -- More Than Expected: one way into 25037 Crab Fishin'
UPDATE `quest_template` SET `NextQuestId`=31179, `ExclusiveGroup`=-31179 WHERE `Id`=31176 AND `NextQuestId` IN (0,31179) AND `ExclusiveGroup` IN (0,-31179); -- A Strange Appetite: needed (with the rest of group -31179) for 31179 The Scent of Blood
UPDATE `quest_template` SET `NextQuestId`=31179, `ExclusiveGroup`=-31179 WHERE `Id`=31177 AND `NextQuestId` IN (0,31179) AND `ExclusiveGroup` IN (0,-31179); -- Fine Dining: needed (with the rest of group -31179) for 31179 The Scent of Blood
UPDATE `quest_template` SET `NextQuestId`=31179, `ExclusiveGroup`=-31179 WHERE `Id`=31178 AND `NextQuestId` IN (0,31179) AND `ExclusiveGroup` IN (0,-31179); -- A Bloody Delight: needed (with the rest of group -31179) for 31179 The Scent of Blood
UPDATE `quest_template` SET `NextQuestId`=31183, `ExclusiveGroup`=-31183 WHERE `Id`=31181 AND `NextQuestId` IN (0,31183) AND `ExclusiveGroup` IN (0,-31183); -- Fresh Pots: needed (with the rest of group -31183) for 31183 Meet the Cap'n
UPDATE `quest_template` SET `NextQuestId`=31183, `ExclusiveGroup`=-31183 WHERE `Id`=31182 AND `NextQuestId` IN (0,31183) AND `ExclusiveGroup` IN (0,-31183); -- You Otter Know: needed (with the rest of group -31183) for 31183 Meet the Cap'n
UPDATE `quest_template` SET `NextQuestId`=31189, `ExclusiveGroup`=-31189 WHERE `Id`=31184 AND `NextQuestId` IN (0,31189) AND `ExclusiveGroup` IN (0,-31189); -- Old Age and Treachery: needed (with the rest of group -31189) for 31189 Reeltime Strategy
UPDATE `quest_template` SET `NextQuestId`=31189, `ExclusiveGroup`=-31189 WHERE `Id`=31187 AND `NextQuestId` IN (0,31189) AND `ExclusiveGroup` IN (0,-31189); -- On the Crab: needed (with the rest of group -31189) for 31189 Reeltime Strategy
UPDATE `quest_template` SET `NextQuestId`=31189, `ExclusiveGroup`=-31189 WHERE `Id`=31188 AND `NextQuestId` IN (0,31189) AND `ExclusiveGroup` IN (0,-31189); -- Shark Week: needed (with the rest of group -31189) for 31189 Reeltime Strategy
UPDATE `quest_template` SET `NextQuestId`=31211, `ExclusiveGroup`=-31211 WHERE `Id`=31208 AND `NextQuestId` IN (0,31211) AND `ExclusiveGroup` IN (0,-31211); -- Venomous Intent: needed (with the rest of group -31211) for 31211 The Poisoned Mind
UPDATE `quest_template` SET `NextQuestId`=31211, `ExclusiveGroup`=-31211 WHERE `Id`=31209 AND `NextQuestId` IN (0,31211) AND `ExclusiveGroup` IN (0,-31211); -- Dark Wings, Dark Things: needed (with the rest of group -31211) for 31211 The Poisoned Mind
UPDATE `quest_template` SET `NextQuestId`=31211, `ExclusiveGroup`=-31211 WHERE `Id`=31210 AND `NextQuestId` IN (0,31211) AND `ExclusiveGroup` IN (0,-31211); -- A Shade of Dread: needed (with the rest of group -31211) for 31211 The Poisoned Mind
UPDATE `quest_template` SET `NextQuestId`=29971, `ExclusiveGroup`=-29971 WHERE `Id`=31239 AND `NextQuestId` IN (0,29971) AND `ExclusiveGroup` IN (0,-29971); -- What's in a Name Name?: needed (with the rest of group -29971) for 29971 The Scouts Return
UPDATE `quest_template` SET `NextQuestId`=30651, `ExclusiveGroup`=-30651 WHERE `Id`=31252 AND `NextQuestId` IN (0,30651) AND `ExclusiveGroup` IN (0,-30651); -- Back to Westwind Rest: needed (with the rest of group -30651) for 30651 Barrels of Fun
UPDATE `quest_template` SET `NextQuestId`=30656, `ExclusiveGroup`=-30656 WHERE `Id`=31253 AND `NextQuestId` IN (0,30656) AND `ExclusiveGroup` IN (0,-30656); -- Back to Eastwind Rest: needed (with the rest of group -30656) for 30656 Barrels of Fun
UPDATE `quest_template` SET `NextQuestId`=31536, `ExclusiveGroup`=-31536 WHERE `Id`=31467 AND `NextQuestId` IN (0,31536) AND `ExclusiveGroup` IN (0,-31536); -- Strong as a Tiger: needed (with the rest of group -31536) for 31536 Preserving Freshness
UPDATE `quest_template` SET `NextQuestId`=31536, `ExclusiveGroup`=-31536 WHERE `Id`=31471 AND `NextQuestId` IN (0,31536) AND `ExclusiveGroup` IN (0,-31536); -- Agile as a Tiger: needed (with the rest of group -31536) for 31536 Preserving Freshness
UPDATE `quest_template` SET `NextQuestId`=31536, `ExclusiveGroup`=-31536 WHERE `Id`=31474 AND `NextQuestId` IN (0,31536) AND `ExclusiveGroup` IN (0,-31536); -- The Soup of Contemplation: needed (with the rest of group -31536) for 31536 Preserving Freshness
UPDATE `quest_template` SET `NextQuestId`=31536, `ExclusiveGroup`=-31536 WHERE `Id`=31476 AND `NextQuestId` IN (0,31536) AND `ExclusiveGroup` IN (0,-31536); -- The Spirit of Cooking: needed (with the rest of group -31536) for 31536 Preserving Freshness
UPDATE `quest_template` SET `NextQuestId`=31536, `ExclusiveGroup`=-31536 WHERE `Id`=31477 AND `NextQuestId` IN (0,31536) AND `ExclusiveGroup` IN (0,-31536); -- Endurance: needed (with the rest of group -31536) for 31536 Preserving Freshness
UPDATE `quest_template` SET `NextQuestId`=31536, `ExclusiveGroup`=-31536 WHERE `Id`=31480 AND `NextQuestId` IN (0,31536) AND `ExclusiveGroup` IN (0,-31536); -- Have a Drink: needed (with the rest of group -31536) for 31536 Preserving Freshness
UPDATE `quest_template` SET `NextQuestId`=30006 WHERE `Id`=31512 AND `NextQuestId` IN (0,30006); -- A Witness to History: one way into 30006 The Darkness Around Us
UPDATE `quest_template` SET `NextQuestId`=31091 WHERE `Id`=31682 AND `NextQuestId` IN (0,31091); -- By the Sea, Nevermore: one way into 31091 Reunited
UPDATE `quest_template` SET `NextQuestId`=31977 WHERE `Id`=31915 AND `NextQuestId` IN (0,31977); -- Grand Master Lydia Accoste: one way into 31977 The Returning Champion
UPDATE `quest_template` SET `NextQuestId`=32127, `ExclusiveGroup`=-32127 WHERE `Id`=32126 AND `NextQuestId` IN (0,32127) AND `ExclusiveGroup` IN (0,-32127); -- Tear It Up: needed (with the rest of group -32127) for 32127 All Dead, All Dead
UPDATE `quest_template` SET `NextQuestId`=32376, `ExclusiveGroup`=-32376 WHERE `Id`=32191 AND `NextQuestId` IN (0,32376) AND `ExclusiveGroup` IN (0,-32376); -- Ancient Guardians: needed (with the rest of group -32376) for 32376 To the Valley!
UPDATE `quest_template` SET `NextQuestId`=32376, `ExclusiveGroup`=-32376 WHERE `Id`=32192 AND `NextQuestId` IN (0,32376) AND `ExclusiveGroup` IN (0,-32376); -- Bloodlines: needed (with the rest of group -32376) for 32376 To the Valley!
UPDATE `quest_template` SET `NextQuestId`=32127, `ExclusiveGroup`=-32127 WHERE `Id`=32235 AND `NextQuestId` IN (0,32127) AND `ExclusiveGroup` IN (0,-32127); -- Flash! Aaaaaahhhh!: needed (with the rest of group -32127) for 32127 All Dead, All Dead
UPDATE `quest_template` SET `NextQuestId`=32376, `ExclusiveGroup`=-32376 WHERE `Id`=32244 AND `NextQuestId` IN (0,32376) AND `ExclusiveGroup` IN (0,-32376); -- The Korune: needed (with the rest of group -32376) for 32376 To the Valley!
UPDATE `quest_template` SET `NextQuestId`=32258 WHERE `Id`=32279 AND `NextQuestId` IN (0,32258); -- The Fall of Shan Bu: one way into 32258 Horde Quest Choice: PvP
UPDATE `quest_template` SET `NextQuestId`=32400, `ExclusiveGroup`=-32400 WHERE `Id`=32336 AND `NextQuestId` IN (0,32400) AND `ExclusiveGroup` IN (0,-32400); -- The Handle: needed (with the rest of group -32400) for 32400 The Bell Speaks
UPDATE `quest_template` SET `NextQuestId`=32400, `ExclusiveGroup`=-32400 WHERE `Id`=32337 AND `NextQuestId` IN (0,32400) AND `ExclusiveGroup` IN (0,-32400); -- The Head: needed (with the rest of group -32400) for 32400 The Bell Speaks
UPDATE `quest_template` SET `NextQuestId`=32400, `ExclusiveGroup`=-32400 WHERE `Id`=32338 AND `NextQuestId` IN (0,32400) AND `ExclusiveGroup` IN (0,-32400); -- The Harmonic Ointment: needed (with the rest of group -32400) for 32400 The Bell Speaks
UPDATE `quest_template` SET `NextQuestId`=32384, `ExclusiveGroup`=-32384 WHERE `Id`=32378 AND `NextQuestId` IN (0,32384) AND `ExclusiveGroup` IN (0,-32384); -- Clearing a Path: needed (with the rest of group -32384) for 32384 Trapping the Leader
UPDATE `quest_template` SET `NextQuestId`=32384, `ExclusiveGroup`=-32384 WHERE `Id`=32379 AND `NextQuestId` IN (0,32384) AND `ExclusiveGroup` IN (0,-32384); -- Legacy of the Korune: needed (with the rest of group -32384) for 32384 Trapping the Leader
UPDATE `quest_template` SET `NextQuestId`=32260 WHERE `Id`=32656 AND `NextQuestId` IN (0,32260); -- The Fall of Shan Bu: one way into 32260 Alliance Quest Choice: PvE

-- Required levels
UPDATE `quest_template` SET `MinLevel`=2 WHERE `Id`=29417 AND `MinLevel`=0; -- The Way of the Huojin: 0 -> 2
UPDATE `quest_template` SET `MinLevel`=2 WHERE `Id`=29418 AND `MinLevel`=0; -- Kindling the Fire: 0 -> 2
UPDATE `quest_template` SET `MinLevel`=2 WHERE `Id`=29420 AND `MinLevel`=0; -- The Spirit's Guardian: 0 -> 2
UPDATE `quest_template` SET `MinLevel`=2 WHERE `Id`=29421 AND `MinLevel`=0; -- Only the Worthy Shall Pass: 0 -> 2
UPDATE `quest_template` SET `MinLevel`=2 WHERE `Id`=29422 AND `MinLevel`=0; -- Huo, the Spirit of Fire: 0 -> 2
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29423 AND `MinLevel`=0; -- The Passion of Shen-zin Su: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29521 AND `MinLevel`=0; -- The Singing Pools: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=2 WHERE `Id`=29523 AND `MinLevel`=0; -- Fanning the Flames: 0 -> 2
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29661 AND `MinLevel`=0; -- The Lesson of Dry Fur: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29663 AND `MinLevel`=0; -- The Lesson of the Balanced Rock: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=2 WHERE `Id`=29664 AND `MinLevel`=0; -- The Challenger's Fires: 0 -> 2
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29665 AND `MinLevel`=0; -- From Bad to Worse: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29666 AND `MinLevel`=0; -- The Sting of Learning: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29676 AND `MinLevel`=0; -- Finding an Old Friend: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29677 AND `MinLevel`=0; -- The Sun Pearl: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29678 AND `MinLevel`=0; -- Shu, the Spirit of Water: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29679 AND `MinLevel`=0; -- A New Friend: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=3 WHERE `Id`=29680 AND `MinLevel`=0; -- The Source of Our Livelihood: 0 -> 3
UPDATE `quest_template` SET `MinLevel`=4 WHERE `Id`=29768 AND `MinLevel`=0; -- Missing Mallet: 0 -> 4
UPDATE `quest_template` SET `MinLevel`=4 WHERE `Id`=29769 AND `MinLevel`=0; -- Rascals: 0 -> 4
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29770 AND `MinLevel`=0; -- Still Good!: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=4 WHERE `Id`=29771 AND `MinLevel`=0; -- Stronger Than Wood: 0 -> 4
UPDATE `quest_template` SET `MinLevel`=4 WHERE `Id`=29772 AND `MinLevel`=0; -- Raucous Rousing: 0 -> 4
UPDATE `quest_template` SET `MinLevel`=4 WHERE `Id`=29774 AND `MinLevel`=0; -- Not In the Face!: 0 -> 4
UPDATE `quest_template` SET `MinLevel`=4 WHERE `Id`=29775 AND `MinLevel`=0; -- The Spirit and Body of Shen-zin Su: 0 -> 4
UPDATE `quest_template` SET `MinLevel`=4 WHERE `Id`=29776 AND `MinLevel`=0; -- Morning Breeze Village: 0 -> 4
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29777 AND `MinLevel`=0; -- Tools of the Enemy: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29778 AND `MinLevel`=0; -- Rewritten Wisdoms: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29779 AND `MinLevel`=0; -- The Direct Solution: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29780 AND `MinLevel`=0; -- Do No Evil: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29781 AND `MinLevel`=0; -- Monkey Advisory Warning: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29782 AND `MinLevel`=0; -- Stronger Than Bone: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29783 AND `MinLevel`=0; -- Stronger Than Stone: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29784 AND `MinLevel`=0; -- Balanced Perspective: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29785 AND `MinLevel`=0; -- Dafeng, the Spirit of Air: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29786 AND `MinLevel`=0; -- Battle for the Skies: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29787 AND `MinLevel`=0; -- Worthy of Passing: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29788 AND `MinLevel`=0; -- Unwelcome Nature: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29789 AND `MinLevel`=0; -- Small, But Significant: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29790 AND `MinLevel`=0; -- Passing Wisdom: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29791 AND `MinLevel`=0; -- The Suffering of Shen-zin Su: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29792 AND `MinLevel`=0; -- Bidden to Greatness: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29793 AND `MinLevel`=0; -- Evil from the Seas: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29794 AND `MinLevel`=0; -- None Left Behind: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29795 AND `MinLevel`=0; -- Stocking Stalks: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29796 AND `MinLevel`=0; -- Urgent News: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29797 AND `MinLevel`=0; -- Medical Supplies: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29798 AND `MinLevel`=0; -- An Ancient Evil: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29799 AND `MinLevel`=0; -- The Healing of Shen-zin Su: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=29800 AND `MinLevel`=0; -- New Allies: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=30589 AND `MinLevel`=0; -- Wrecking the Wreck: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=30590 AND `MinLevel`=0; -- Handle With Care: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=30591 AND `MinLevel`=0; -- Preying on the Predators: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=30767 AND `MinLevel`=0; -- Risking It All: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=30987 AND `MinLevel`=0; -- Joining the Alliance: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=30988 AND `MinLevel`=0; -- The Alliance Way: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=30989 AND `MinLevel`=0; -- An Old Pit Fighter: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=31013 AND `MinLevel`=0; -- The Horde Way: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=31014 AND `MinLevel`=0; -- Hellscream's Gift: 0 -> 5
UPDATE `quest_template` SET `MinLevel`=5 WHERE `Id`=31450 AND `MinLevel`=0; -- A New Fate: 0 -> 5
