-- Quest gap fill follow-up (owner's answers of 2026-12-08 to QUEST_GAP_QUESTIONS.md)
--
-- Wrath heroic dailies: a one-a-day rotation, as in 3.3.5, then their starters.
--    The enders were added by quest_gap_fill_outland_northrend.sql. Starters from Questie (MoP);
--    TrinityCore 4.4.2 / 12.1.0 have no starter and no pool for them, so the two pools are our own.
--    Pool 9909: Archmage Timear (31439), one "Timear Foresees" (normal) daily a day.
--    Pool 9910: Archmage Lan'dalock (20735), one "Proof of Demise" (heroic) daily a day.

DELETE FROM `pool_quest` WHERE `entry` IN (13240,13241,13243,13244,13245,13246,13247,13248,13249,13250,13251,13252,13253,13254,13255,13256,14199);
DELETE FROM `pool_template` WHERE `entry` IN (9909,9910);
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES
(9909,1,'Archmage Timear - Daily Quests'),
(9910,1,'Archmage Lan''dalock - Daily Quests');

DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((31439,13240),(31439,13241),(31439,13243),(31439,13244),
(20735,13245),(20735,13246),(20735,13247),(20735,13248),(20735,13249),(20735,13250),(20735,13251),(20735,13252),
(20735,13253),(20735,13254),(20735,13255),(20735,13256),(20735,14199));
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(31439,13240), -- Timear Foresees Centrifuge Constructs in your Future!
(31439,13241), -- Timear Foresees Ymirjar Berserkers in your Future!
(31439,13243), -- Timear Foresees Infinite Agents in your Future!
(31439,13244), -- Timear Foresees Titanium Vanguards in your Future!
(20735,13245), -- Proof of Demise: Ingvar the Plunderer
(20735,13246), -- Proof of Demise: Keristrasza
(20735,13247), -- Proof of Demise: Ley-Guardian Eregos
(20735,13248), -- Proof of Demise: King Ymiron
(20735,13249), -- Proof of Demise: The Prophet Tharon'ja
(20735,13250), -- Proof of Demise: Gal'darah
(20735,13251), -- Proof of Demise: Mal'Ganis
(20735,13252), -- Proof of Demise: Sjonnir The Ironshaper
(20735,13253), -- Proof of Demise: Loken
(20735,13254), -- Proof of Demise: Anub'arak
(20735,13255), -- Proof of Demise: Herald Volazj
(20735,13256), -- Proof of Demise: Cyanigosa
(20735,14199); -- Proof of Demise: The Black Knight

INSERT INTO `pool_quest` (`entry`,`pool_entry`,`description`) VALUES
(13240,9909,'Timear Foresees Centrifuge Constructs in your Future!'),
(13241,9909,'Timear Foresees Ymirjar Berserkers in your Future!'),
(13243,9909,'Timear Foresees Infinite Agents in your Future!'),
(13244,9909,'Timear Foresees Titanium Vanguards in your Future!'),
(13245,9910,'Proof of Demise: Ingvar the Plunderer'),
(13246,9910,'Proof of Demise: Keristrasza'),
(13247,9910,'Proof of Demise: Ley-Guardian Eregos'),
(13248,9910,'Proof of Demise: King Ymiron'),
(13249,9910,'Proof of Demise: The Prophet Tharon''ja'),
(13250,9910,'Proof of Demise: Gal''darah'),
(13251,9910,'Proof of Demise: Mal''Ganis'),
(13252,9910,'Proof of Demise: Sjonnir The Ironshaper'),
(13253,9910,'Proof of Demise: Loken'),
(13254,9910,'Proof of Demise: Anub''arak'),
(13255,9910,'Proof of Demise: Herald Volazj'),
(13256,9910,'Proof of Demise: Cyanigosa'),
(14199,9910,'Proof of Demise: The Black Knight');
