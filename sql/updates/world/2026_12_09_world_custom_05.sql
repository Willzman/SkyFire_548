-- Quest gap fill, Outland and Northrend: starters and enders for 26 quests that had none in world_dev.
-- Data only, taken from TrinityCore's world DB (TDB 4.4.2 / 12.1.0) and Questie's MoP data, and checked against
-- world_dev: same quest title, giver exists with the same name and is spawned, gameobjects are quest givers.
-- Rows: 1 from Questie (MoP), 3 from TrinityCore TDB 12.1.0, 23 from TrinityCore TDB 4.4.2. Lists and reasons: reports/quest-gaps*.csv.

-- creature_queststarter (1)
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((33817,13820));
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(33817,13820); -- The Blastbolt Brothers: Justicar Mariel Trueheart (Questie (MoP))

-- creature_questender (26)
DELETE FROM `creature_questender` WHERE (`id`,`quest`) IN ((16888,9733),(17841,9734),(17076,10960),(24932,11513),(25697,11696),(25710,11955),(20735,13245),(20735,13246),(20735,13247),(20735,13248),(20735,13249),(20735,13250),(20735,13251),(20735,13252),(20735,13253),(20735,13254),(20735,13255),(20735,13256),(30825,13378),(33434,13627),(33435,13681),(25580,13692),(33434,13820),(20735,14199),(29795,14447),(29795,14448));
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(16888,9733), -- Warning the Cenarion Circle: Mahuram Stouthoof (TrinityCore TDB 12.1.0, also Questie (MoP))
(17841,9734), -- Return to the Marsh: Ysiel Windsinger (TrinityCore TDB 12.1.0, also Questie (MoP))
(17076,10960), -- When I Grow Up...: Lady Liadrin (TrinityCore TDB 12.1.0, also Questie (MoP), TrinityCore TDB 3.3.5)
(24932,11513), -- Intercepting the Mana Cells: Exarch Nasuun (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0, TrinityCore TDB 3.3.5)
(25697,11696), -- Ahune is Here!: Luma Skymother (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0, TrinityCore TDB 3.3.5)
(25710,11955), -- Ahune, the Frost Lord: Numa Cloudsister (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0, TrinityCore TDB 3.3.5)
(20735,13245), -- Proof of Demise: Ingvar the Plunderer: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13246), -- Proof of Demise: Keristrasza: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13247), -- Proof of Demise: Ley-Guardian Eregos: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13248), -- Proof of Demise: King Ymiron: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13249), -- Proof of Demise: The Prophet Tharon'ja: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13250), -- Proof of Demise: Gal'darah: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13251), -- Proof of Demise: Mal'Ganis: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13252), -- Proof of Demise: Sjonnir The Ironshaper: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13253), -- Proof of Demise: Loken: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13254), -- Proof of Demise: Anub'arak: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13255), -- Proof of Demise: Herald Volazj: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,13256), -- Proof of Demise: Cyanigosa: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(30825,13378), -- Chief Engineer Copperclaw: Chief Engineer Copperclaw (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(33434,13627), -- Jack Me Some Lumber: Bezzle Blastbolt (TrinityCore TDB 4.4.2, also TrinityCore TDB 12.1.0)
(33435,13681), -- A Chip Off the Ulduar Block: Bozzle Blastbolt (TrinityCore TDB 4.4.2, also TrinityCore TDB 12.1.0)
(25580,13692), -- The Sword and the Sea: Old Man Barlo (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(33434,13820), -- The Blastbolt Brothers: Bezzle Blastbolt (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(20735,14199), -- Proof of Demise: The Black Knight: Archmage Lan'dalock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(29795,14447), -- Takes One to Know One: Koltira Deathweaver (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(29795,14448); -- Takes One to Know One: Koltira Deathweaver (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)

-- Quest giver flag (UNIT_NPC_FLAG_QUESTGIVER) on givers that lacked it: 25710 Numa Cloudsister; 33434 Bezzle Blastbolt; 33435 Bozzle Blastbolt
UPDATE `creature_template` SET `npcflag` = `npcflag` | 2 WHERE `entry` IN (25710,33434,33435);
