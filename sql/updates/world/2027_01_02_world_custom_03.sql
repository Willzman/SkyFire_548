-- Pandaria outdoors: abilities and loot for elites and rares that had none (#937).
-- No open source core or database has data for these. ESTIMATES, unless a line says otherwise:
--   * abilities: spells from the client that fit the creature, or those of its twin here; all timers are guesses
--   * loot: the table of a creature of the same kind, level and area, so only common drops, nothing made up

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (58883,59694,60668,61848,62269,63516,64411,65962,66263,67039,68005,69815,73703);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
-- Fever Bite: named after it in the client
(58883,0,0,0,0,0,100,0,3000,5000,15000,20000,0,11,118043,0,0,0,0,0,2,0,0,0,0,0,0,0,'Feverbite - In Combat - Cast Fever Bite (timing guess)'),
(58883,0,1,0,0,0,100,0,8000,12000,18000,24000,0,11,118204,0,0,0,0,0,2,0,0,0,0,0,0,0,'Feverbite - In Combat - Cast Web Wrap (guess)'),
-- Ground Slam: the client's yeti spell
(59694,0,0,0,0,0,100,0,5000,8000,16000,20000,0,11,125315,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rampaging Yeti - In Combat - Cast Ground Slam (guess)'),
(59694,0,1,0,0,0,100,0,10000,14000,18000,24000,0,11,91335,0,0,0,0,0,2,0,0,0,0,0,0,0,'Rampaging Yeti - In Combat - Cast Slam (guess)'),
(60668,0,0,0,0,0,100,0,3000,6000,12000,16000,0,11,117478,0,0,0,0,0,2,0,0,0,0,0,0,0,'Furious Goat - In Combat - Cast Headbutt (guess)'),
(60668,0,1,0,0,0,100,0,8000,12000,14000,18000,0,11,115848,0,0,0,0,0,1,0,0,0,0,0,0,0,'Furious Goat - In Combat - Cast Trample (guess)'),
-- as Subjugated Serpent 59158
(61848,0,0,0,0,0,100,0,4000,7000,15000,20000,0,11,126491,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wild Onyx Serpent - In Combat - Cast Lightning Breath (guess)'),
(61848,0,1,0,9,0,100,0,0,8,12000,18000,0,11,126522,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wild Onyx Serpent - Within Range - Cast Lightning Whirl (guess)'),
-- as its twin 62270
(62269,0,0,0,4,0,100,0,0,0,0,0,0,11,127479,0,0,0,0,0,1,0,0,0,0,0,0,0,'Voress\'thalik - On Aggro - Cast Armored Front (guess)'),
(62269,0,1,0,0,0,100,0,30000,30000,30000,30000,0,11,127480,0,0,0,0,0,1,0,0,0,0,0,0,0,'Voress\'thalik - In Combat - Cast Crushing Slam (guess)'),
-- as its twin 64203
(63516,0,0,0,0,0,100,0,2000,4000,6000,9000,0,11,48697,0,0,0,0,0,2,0,0,0,0,0,0,0,'Amani Behemoth - In Combat - Cast Mighty Blow (guess)'),
(64411,0,0,0,0,0,100,0,3000,5000,8000,12000,0,11,115132,0,0,0,0,0,2,0,0,0,0,0,0,0,'Zandalari Pterrorwing - In Combat - Cast Dive (guess)'),
(64411,0,1,0,0,0,100,0,8000,11000,15000,20000,0,11,115632,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zandalari Pterrorwing - In Combat - Cast Screech (guess)'),
-- as its twin 65824
(65962,0,0,0,9,0,100,0,0,5,10000,14000,0,11,131046,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shao-Tien Behemoth - Within Range - Cast Crushing Stomp (guess)'),
(65962,0,1,0,0,0,100,0,5000,8000,12000,16000,0,11,127236,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shao-Tien Behemoth - In Combat - Cast Ground Stomp (guess)'),
(65962,0,2,0,9,0,100,0,0,5,10000,14000,0,11,131043,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shao-Tien Behemoth - Within Range - Cast Thundering Slam (guess)'),
-- Face Smash: named after it in the client
(66263,0,0,0,0,0,100,0,4000,7000,10000,14000,0,11,131090,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hozen Face-Smasher - In Combat - Cast Face Smash (timing guess)'),
(67039,0,0,0,0,0,100,0,5000,8000,14000,18000,0,11,117913,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dread Behemoth - In Combat - Cast Ground Stomp (guess)'),
(67039,0,1,0,0,0,100,0,3000,5000,9000,13000,0,11,91335,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dread Behemoth - In Combat - Cast Slam (guess)'),
-- Jade Cleave: Warcraft Wiki lists it, the client has it
(68005,0,0,0,0,0,100,0,5000,8000,12000,16000,0,11,133976,0,0,0,0,0,2,0,0,0,0,0,0,0,'The Jade Warlord - In Combat - Cast Jade Cleave (timing guess)'),
(69815,0,0,0,0,0,100,0,3000,5000,8000,12000,0,11,115132,0,0,0,0,0,2,0,0,0,0,0,0,0,'Silentstrike Pterrorwing - In Combat - Cast Dive (guess)'),
(69815,0,1,0,0,0,100,0,8000,11000,15000,20000,0,11,115632,0,0,0,0,0,1,0,0,0,0,0,0,0,'Silentstrike Pterrorwing - In Combat - Cast Screech (guess)'),
(73703,0,0,0,0,0,100,0,3000,6000,10000,14000,0,11,124678,0,0,0,0,0,2,0,0,0,0,0,0,0,'Southsea Plunderer - In Combat - Cast Hacking Slash (guess)'),
(73703,0,1,0,0,0,100,0,7000,10000,12000,18000,0,11,120471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Southsea Plunderer - In Combat - Cast Eye Gouge (guess)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (58883,59694,60668,61848,62269,63516,64411,65962,66263,67039,68005,69815,73703) AND `ScriptName`='';
-- a spirit beast like Hutia, which uses this script already
UPDATE `creature_template` SET `ScriptName`='npc_hutia' WHERE `entry`=69947 AND `ScriptName`='';

-- Loot: lootid points at the table of a similar creature
UPDATE `creature_template` SET `lootid`=59753 WHERE `entry`=55550 AND `lootid`=0; -- Lurking Tiger: Golden Tiger
UPDATE `creature_template` SET `lootid`=57422 WHERE `entry`=57421 AND `lootid`=0; -- Mothran: Mutated Silkmoth
UPDATE `creature_template` SET `lootid`=60564 WHERE `entry`=59694 AND `lootid`=0; -- Rampaging Yeti: Kafa-Crazed Yeti
UPDATE `creature_template` SET `lootid`=56721 WHERE `entry`=59887 AND `lootid`=0; -- Ik'thik Bloodrager: Ik'thik Infestor
UPDATE `creature_template` SET `lootid`=56721 WHERE `entry`=59888 AND `lootid`=0; -- Ik'thik Tendon-Slicer: Ik'thik Infestor
UPDATE `creature_template` SET `lootid`=56721 WHERE `entry`=59889 AND `lootid`=0; -- Ik'thik Fearmonger: Ik'thik Infestor
UPDATE `creature_template` SET `lootid`=56721 WHERE `entry`=59890 AND `lootid`=0; -- Ik'thik Incubator: Ik'thik Infestor
UPDATE `creature_template` SET `lootid`=66263 WHERE `entry`=60188 AND `lootid`=0; -- The Ook of Dook: Hozen Face-Smasher
UPDATE `creature_template` SET `lootid`=60242 WHERE `entry`=60668 AND `lootid`=0; -- Furious Goat: Wild Mountain Goat
UPDATE `creature_template` SET `lootid`=57119 WHERE `entry`=61546 AND `lootid`=0; -- Chief Gukgut: Hozen Ravager
UPDATE `creature_template` SET `lootid`=62270 WHERE `entry`=62269 AND `lootid`=0; -- Voress'thalik: its twin
UPDATE `creature_template` SET `lootid`=58212 WHERE `entry`=62350 AND `lootid`=0; -- Salyin Skirmisher: Slitherscale Ripper, also saurok
UPDATE `creature_template` SET `lootid`=58212 WHERE `entry`=62351 AND `lootid`=0; -- Salyin Warmonger: Slitherscale Ripper
UPDATE `creature_template` SET `lootid`=58212 WHERE `entry`=62352 AND `lootid`=0; -- Chief Salyis: Slitherscale Ripper
UPDATE `creature_template` SET `lootid`=63976 WHERE `entry`=62602 AND `lootid`=0; -- Kri'thik Screecher: Krik'thik Needler
UPDATE `creature_template` SET `lootid`=61355 WHERE `entry`=62686 AND `lootid`=0; -- Hulking Kor'thik Fleshrender: Kor'thik Timberhusk
UPDATE `creature_template` SET `lootid`=65582 WHERE `entry`=63330 AND `lootid`=0; -- Jiao: Ik'thik Kunchong
UPDATE `creature_template` SET `lootid`=64203 WHERE `entry`=63516 AND `lootid`=0; -- Amani Behemoth: its twin
UPDATE `creature_template` SET `lootid`=65824 WHERE `entry`=65962 AND `lootid`=0; -- Shao-Tien Behemoth: its twin
UPDATE `creature_template` SET `lootid`=65582 WHERE `entry`=66783 AND `lootid`=0; -- Akkolon: Ik'thik Kunchong
UPDATE `creature_template` SET `lootid`=65573 WHERE `entry`=66784 AND `lootid`=0; -- Shox'tik: Ik'thik Warrior
UPDATE `creature_template` SET `lootid`=65496 WHERE `entry`=67039 AND `lootid`=0; -- Dread Behemoth: Dread Fearbringer
UPDATE `creature_template` SET `lootid`=62559 WHERE `entry`=68005 AND `lootid`=0; -- The Jade Warlord: Shan'ze Deathspeaker
-- and humanoids carry the money usual at their level
UPDATE `creature_template` SET `mingold`=3500,`maxgold`=3700 WHERE `entry` IN (59887,59888,59889,59890,60188,61546,62350,62351,62352,62602,62686,63516,66784,68005) AND `maxgold`=0;

-- no relative fits these: common beast drops
DELETE FROM `creature_loot_template` WHERE `entry` IN (61848,64411,69815);
INSERT INTO `creature_loot_template` (`entry`,`item`,`ChanceOrQuestChance`,`lootmode`,`groupid`,`mincountOrRef`,`maxcount`) VALUES
(61848,81194,80,1,0,1,1),
(61848,89112,7,1,0,1,1),
(61848,88567,0.5,1,0,1,1),
(64411,81194,80,1,0,1,1),
(64411,89112,7,1,0,1,1),
(64411,88567,0.5,1,0,1,1),
(69815,81194,80,1,0,1,1),
(69815,89112,7,1,0,1,1),
(69815,88567,0.5,1,0,1,1);
UPDATE `creature_template` SET `lootid`=`entry` WHERE `entry` IN (61848,64411,69815) AND `lootid`=0;
