-- Quest gap fill, Kalimdor, Eastern Kingdoms and Cataclysm zones: starters and enders for 52 quests that had none in world_dev.
-- Data only, taken from TrinityCore's world DB (TDB 4.4.2 / 12.1.0) and Questie's MoP data, and checked against
-- world_dev: same quest title, giver exists with the same name and is spawned, gameobjects are quest givers.
-- Rows: 5 from Questie (MoP), 34 from TrinityCore TDB 12.1.0, 15 from TrinityCore TDB 4.4.2. Lists and reasons: reports/quest-gaps*.csv.

-- creature_queststarter (8)
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((37087,3106),(45669,27608),(45665,27609),(45669,27637),(45665,27639),(63061,31572),(63086,31586),(63086,31587));
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(37087,3106), -- Simple Rune: Jona Ironstock (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(45669,27608), -- Four Heads are Better than None: Cassius the White (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(45665,27609), -- Four Heads are Better than None: Lady Cozwynn (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(45669,27637), -- Just You and Mathias: Cassius the White (Questie (MoP))
(45665,27639), -- Just You and Garona: Lady Cozwynn (Questie (MoP))
(63061,31572), -- On The Mend: Narzak (Questie (MoP))
(63086,31586), -- On The Mend: Matty (Questie (MoP))
(63086,31587); -- Got one!: Matty (Questie (MoP))

-- creature_questender (46)
DELETE FROM `creature_questender` WHERE (`id`,`quest`) IN ((3845,1133),(14368,7507),(14368,7508),(14368,7509),(5204,8979),(279,9024),(26221,9319),(16817,9367),(16818,9368),(34335,14018),(37106,24521),(29611,25425),(40916,25631),(40920,25633),(40916,25634),(40920,25961),(42814,26412),(43239,26565),(10118,26756),(3838,26757),(44454,27150),(45796,27637),(45675,27639),(12481,27741),(12481,27749),(12481,27780),(47745,28143),(51733,29041),(51733,29042),(51735,29043),(51735,29044),(51734,29045),(51734,29047),(51750,29050),(51733,29055),(51734,29056),(51733,29058),(51733,29060),(51733,29062),(51750,29064),(51733,29065),(51733,29070),(51733,29072),(51733,29077),(47670,29809),(1661,31148));
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(3845,1133), -- Journey to Astranaar: Shindrell Swiftfire (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(14368,7507), -- Foror's Compendium: Lorekeeper Lydros (TrinityCore TDB 12.1.0)
(14368,7508), -- The Forging of Quel'Serrar: Lorekeeper Lydros (TrinityCore TDB 12.1.0, also Questie (MoP))
(14368,7509), -- The Forging of Quel'Serrar: Lorekeeper Lydros (TrinityCore TDB 12.1.0, also Questie (MoP))
(5204,8979), -- Fenstad's Hunch: Apothecary Zinge (TrinityCore TDB 12.1.0, also Questie (MoP))
(279,9024), -- Aristan's Hunch: Morgan Pestle (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(26221,9319), -- A Light in Dark Places: Earthen Ring Elder (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(16817,9367), -- The Festival of Fire: Festival Loremaster (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(16818,9368), -- The Festival of Fire: Festival Talespinner (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(34335,14018), -- He Who Would Be Forgiven: Avrus Illwhisper (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(37106,24521), -- Report for Tryouts: Coach Crosscheck (TrinityCore TDB 12.1.0, also Questie (MoP))
(29611,25425), -- Warn King Wrynn: King Varian Wrynn (TrinityCore TDB 12.1.0, also Questie (MoP))
(40916,25631), -- Caught Off-Guard: Captain Vilethorn (TrinityCore TDB 12.1.0, also Questie (MoP))
(40920,25633), -- An Occupation of Time: Elendri Goldenbrow (TrinityCore TDB 12.1.0, also Questie (MoP))
(40916,25634), -- A Better Vantage: Captain Vilethorn (TrinityCore TDB 12.1.0, also Questie (MoP))
(40920,25961), -- Curious Distraction: Elendri Goldenbrow (TrinityCore TDB 12.1.0, also Questie (MoP))
(42814,26412), -- The Mosh'Ogg Bounty: Skeezy Whillzap (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(43239,26565), -- A Furious Catch (REMOVED): Razgar (TrinityCore TDB 4.4.2, also TrinityCore TDB 12.1.0)
(10118,26756), -- Nessa Shadowsong: Nessa Shadowsong (TrinityCore TDB 12.1.0, also Questie (MoP))
(3838,26757), -- The Bounty of Teldrassil: Vesprystus (TrinityCore TDB 12.1.0, also Questie (MoP))
(44454,27150), -- The Menders' Stead: Field Agent Kaartish (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(45796,27637), -- Just You and Mathias: Master Mathias Shaw (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(45675,27639), -- Just You and Garona: Garona Halforcen (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(12481,27741), -- Show Me Your Papers: Justine Demalier (TrinityCore TDB 12.1.0, also Questie (MoP))
(12481,27749), -- Arrest the Infiltrators: Justine Demalier (TrinityCore TDB 12.1.0, also Questie (MoP))
(12481,27780), -- I Said the Words...: Justine Demalier (TrinityCore TDB 12.1.0, also Questie (MoP))
(47745,28143), -- To the Withering: Magatha Grimtotem (TrinityCore TDB 4.4.2, also Questie (MoP), TrinityCore TDB 12.1.0)
(51733,29041), -- Welcome to Paradise: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29042), -- Kitchen Clean-Up: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51735,29043), -- Lunch Break: Gott Weedlespan (TrinityCore TDB 12.1.0, also Questie (MoP))
(51735,29044), -- No Child of Mine: Gott Weedlespan (TrinityCore TDB 12.1.0, also Questie (MoP))
(51734,29045), -- Fit for a King: Gordon Tramsay (TrinityCore TDB 12.1.0, also Questie (MoP))
(51734,29047), -- Chef's Challenge: Faewing: Gordon Tramsay (TrinityCore TDB 12.1.0, also Questie (MoP))
(51750,29050), -- Out of Gas: Trip Hullbolt (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29055), -- Float My Boat: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51734,29056), -- Fruit Round-Up: Gordon Tramsay (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29058), -- Roc Collection: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29060), -- At Your Service: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29062), -- Finding the Cultist: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51750,29064), -- We Need a Boat: Trip Hullbolt (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29065), -- Out of This World: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29070), -- Twilight Plight: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29072), -- Last Resort, Literally: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(51733,29077), -- What Hath Dodd Wrought: Lasha Gearwheel (TrinityCore TDB 12.1.0, also Questie (MoP))
(47670,29809), -- Efficient Excavations: Belloc Brightblade (TrinityCore TDB 12.1.0, also Questie (MoP))
(1661,31148); -- Novice Elreth: Novice Elreth (TrinityCore TDB 12.1.0, also Questie (MoP))

-- Quest giver flag (UNIT_NPC_FLAG_QUESTGIVER) on givers that lacked it: 279 Morgan Pestle; 12481 Justine Demalier; 51733 Lasha Gearwheel; 51734 Gordon Tramsay; 51735 Gott Weedlespan; 51750 Trip Hullbolt
UPDATE `creature_template` SET `npcflag` = `npcflag` | 2 WHERE `entry` IN (279,12481,51733,51734,51735,51750);
