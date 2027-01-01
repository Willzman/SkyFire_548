-- Elites and rares that fought with plain attacks only or dropped nothing (#938, #939, #940, #941).
-- No open source core or database has data for them: EVERYTHING IN THIS FILE IS A GUESS.
--   * abilities: those of a similar creature here, or client spells that fit its looks. Each row's comment ends in "(guess)".
--   * loot and gold: those of a creature of the same kind, level and area. So only its common drops, nothing made up.
-- A creature that already has a script, loot or gold keeps it. Real data, once someone has it, should replace these guesses.

-- ===== #938 Molten Front, Hyjal and the other level 80+ Cataclysm zones =====

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `comment` LIKE '%(guess)' AND `entryorguid` IN (71131,71292,71293,68048,68342,54253,54254,54255,54256,54252,54257,48334,42215,53478,53479,53718,53477,53308,53469,50959,53310,50815,54324,54321,41261,48560,47658,45706,47546,48374,48720,50672,42320,42516,49683,46587,48263,43476,40974,42837,42834,42838,42825,42821,42848,42370,42847,40434,40794,42549);
-- High Overseer Bloodmane: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(71131,0,0,0,100,3000,6000,10000,15000,11,126365,2,'High Overseer Bloodmane - In Combat - Cast Cleave (guess)'),
(71131,0,1,0,100,7000,11000,15000,20000,11,91335,2,'High Overseer Bloodmane - In Combat - Cast Slam (guess)');
-- Augur Narali: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(71292,0,0,0,100,3000,6000,10000,15000,11,136828,2,'Augur Narali - In Combat - Cast Lightning Lance (guess)');
-- Deadeye Kail: as 65864 Kor'kron Defender
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(71293,0,0,0,100,0,0,2300,3900,11,95826,2,'Deadeye Kail - In Combat - Cast Shoot (guess)');
-- Gul'tar the Subjugator: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(68048,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Gul\'tar the Subjugator - In Combat - Cast Cleave (guess)'),
(68048,0,1,0,100,7000,11000,15000,20000,11,123647,2,'Gul\'tar the Subjugator - In Combat - Cast Demoralizing Roar (guess)');
-- Kor'kron Soulbreaker: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(68342,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Kor\'kron Soulbreaker - In Combat - Cast Cleave (guess)'),
(68342,0,1,0,100,7000,11000,15000,20000,11,90075,2,'Kor\'kron Soulbreaker - In Combat - Cast Black Cleave (guess)');
-- Blazefury: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54253,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Blazefury - In Combat - Cast Fireball (guess)'),
(54253,0,1,0,100,2000,5000,4500,7500,11,98036,2,'Blazefury - In Combat - Cast Shower of Flame (guess)');
-- Flashfire: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54254,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Flashfire - In Combat - Cast Fireball (guess)'),
(54254,0,1,0,100,2000,5000,4500,7500,11,98036,2,'Flashfire - In Combat - Cast Shower of Flame (guess)');
-- Hatespark: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54255,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Hatespark - In Combat - Cast Fireball (guess)'),
(54255,0,1,0,100,2000,5000,4500,7500,11,98036,2,'Hatespark - In Combat - Cast Shower of Flame (guess)');
-- Heatflayer: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54256,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Heatflayer - In Combat - Cast Fireball (guess)'),
(54256,0,1,0,100,2000,5000,4500,7500,11,98036,2,'Heatflayer - In Combat - Cast Shower of Flame (guess)');
-- Ragepyre: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54252,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Ragepyre - In Combat - Cast Fireball (guess)'),
(54252,0,1,0,100,2000,5000,4500,7500,11,98036,2,'Ragepyre - In Combat - Cast Shower of Flame (guess)');
-- Singeslayer: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54257,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Singeslayer - In Combat - Cast Fireball (guess)'),
(54257,0,1,0,100,2000,5000,4500,7500,11,98036,2,'Singeslayer - In Combat - Cast Shower of Flame (guess)');
-- Dust Devil: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(48334,0,0,0,100,3000,6000,10000,15000,11,128123,2,'Dust Devil - In Combat - Cast Chain Lightning (guess)');
-- Kolorath: as 40728 Whale Shark
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42215,0,0,0,100,5000,8000,12000,15000,11,79490,2,'Kolorath - In Combat - Cast Diseased Bite (guess)');
-- Cinderweb Clutchkeeper: as its twin 53656
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53478,0,0,0,100,6000,9000,15000,20000,11,100700,2,'Cinderweb Clutchkeeper - In Combat - Cast Parasitic Injection (guess)');
-- Cinderweb Matriarch: as 53642 Cinderweb Spinner
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53479,0,0,0,100,4000,9000,6000,7800,11,99647,2,'Cinderweb Matriarch - In Combat - Cast Burning Acid (guess)');
-- Cinderweb Matriarch: as 53642 Cinderweb Spinner
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53718,0,0,0,100,4000,9000,6000,7800,11,99647,2,'Cinderweb Matriarch - In Combat - Cast Burning Acid (guess)');
-- Cinderweb Skitterer: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53477,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Cinderweb Skitterer - In Combat - Cast Savage Bite (guess)');
-- Flamewaker Centurion: as 53222 Flamewaker Centurion
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53308,0,0,0,100,3000,7000,8000,12000,11,16856,2,'Flamewaker Centurion - In Combat - Cast Mortal Strike (guess)');
-- Flamewaker Incinerator: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53469,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Flamewaker Incinerator - In Combat - Cast Fireball (guess)');
-- Karkin: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(50959,0,0,0,100,3000,6000,10000,15000,11,117372,2,'Karkin - In Combat - Cast Vise Claw (guess)');
-- Molten Lord: as 40464 Magma Giant, and a slam
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53310,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Molten Lord - In Combat - Cast Slam (guess)'),
(53310,0,1,0,100,8000,8000,16000,18000,11,80600,1,'Molten Lord - In Combat - Cast Flame Stomp (guess)');
-- Skarr: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(50815,0,0,0,100,3000,6000,10000,15000,11,115083,2,'Skarr - In Combat - Cast Ferocious Claw (guess)');
-- Skitterflame: as 53642 Cinderweb Spinner
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54324,0,0,0,100,4000,9000,6000,7800,11,99647,2,'Skitterflame - In Combat - Cast Burning Acid (guess)');
-- Solix: as 53642 Cinderweb Spinner
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54321,0,0,0,100,4000,9000,6000,7800,11,99647,2,'Solix - In Combat - Cast Burning Acid (guess)');
-- Sethria: as 42577 Twilight Drake Swarmer
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(41261,0,0,9,100,0,5,10000,14000,11,78143,2,'Sethria - Within Range - Cast Twilight Breath (guess)');
-- Emberscar the Devourer: as 40464 Magma Giant
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(48560,0,0,0,100,8000,8000,16000,18000,11,80600,1,'Emberscar the Devourer - In Combat - Cast Flame Stomp (guess)');
-- Torth: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(47658,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Torth - In Combat - Cast Bite (guess)'),
(47658,0,1,0,100,7000,11000,15000,20000,11,90074,2,'Torth - In Combat - Cast Tail Sweep (guess)');
-- Vermillion Sentinel: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(45706,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Vermillion Sentinel - In Combat - Cast Bite (guess)'),
(45706,0,1,0,100,7000,11000,15000,20000,11,90074,2,'Vermillion Sentinel - In Combat - Cast Tail Sweep (guess)');
-- Decrepit Watcher: as 47385 Decrepit Watcher
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(47546,0,0,0,100,8000,8000,16000,19000,11,87753,1,'Decrepit Watcher - In Combat - Cast Blazing Eruption (guess)');
-- Myzerian: as 48444 Myzerian
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(48374,0,0,0,100,6000,8000,12000,14000,11,90075,2,'Myzerian - In Combat - Cast Black Cleave (guess)'),
(48374,0,1,0,100,4000,4000,15000,17500,11,90076,2,'Myzerian - In Combat - Cast Fire Spit (guess)'),
(48374,0,2,0,100,5000,14000,17500,21500,11,90074,2,'Myzerian - In Combat - Cast Tail Sweep (guess)');
-- Schnottz Elite Infantryman: as 48631 Schnottz Elite Infantryman
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(48720,0,0,0,100,0,0,2300,3900,11,6660,2,'Schnottz Elite Infantryman - In Combat - Cast Shoot (guess)');
-- Schnottz Elite Trooper: as 48668 Schnottz Elite Trooper
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(50672,0,0,0,100,0,0,2300,3900,11,6660,2,'Schnottz Elite Trooper - In Combat - Cast Shoot (guess)'),
(50672,0,1,0,100,5000,5000,12000,13000,11,88844,2,'Schnottz Elite Trooper - In Combat - Cast Cauterizing Strike (guess)');
-- Twilight Sky Terror: as 42577 Twilight Drake Swarmer
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42320,0,0,9,100,0,5,10000,14000,11,78143,2,'Twilight Sky Terror - Within Range - Cast Twilight Breath (guess)');
-- Twilight Swarmer: as 42577 Twilight Drake Swarmer
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42516,0,0,9,100,0,5,10000,14000,11,78143,2,'Twilight Swarmer - Within Range - Cast Twilight Breath (guess)');
-- Wildhammer Stormtalon: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(49683,0,0,0,100,3000,6000,10000,15000,11,115083,2,'Wildhammer Stormtalon - In Combat - Cast Ferocious Claw (guess)'),
(49683,0,1,0,100,7000,11000,15000,20000,11,115632,1,'Wildhammer Stormtalon - In Combat - Cast Screech (guess)');
-- Twizzleflux the Insane: as 46098 Deathblade Shredder
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(46587,0,0,0,100,0,0,2300,3900,11,22426,2,'Twizzleflux the Insane - In Combat - Cast Crush Armor (guess)');
-- Neferset High Guard: as 48627 Neferset Looter
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(48263,0,0,0,100,9000,9000,21000,22000,11,36250,2,'Neferset High Guard - In Combat - Cast Steal Armor (guess)'),
(48263,0,1,0,100,3500,5500,12000,13000,11,6595,2,'Neferset High Guard - In Combat - Cast Exploit Weakness (guess)');
-- Faceless Mauler: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(43476,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Faceless Mauler - In Combat - Cast Slam (guess)'),
(43476,0,1,0,100,7000,11000,15000,20000,11,117913,1,'Faceless Mauler - In Combat - Cast Ground Stomp (guess)');
-- Desperiona: as 41008 Druid of the Talon
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(40974,0,0,0,100,0,0,3400,4700,11,9739,2,'Desperiona - In Combat - Cast Wrath (guess)'),
(40974,0,1,0,100,3000,6000,17800,19200,11,6950,2,'Desperiona - In Combat - Cast Faerie Fire (guess)');
-- Gurubashi Bat Rider: as 66349 Gurubashi Bat Rider
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42837,0,0,0,100,0,0,3400,4700,11,24024,2,'Gurubashi Bat Rider - In Combat - Cast Unstable Concoction (guess)');
-- Gurubashi Behemoth: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42834,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Gurubashi Behemoth - In Combat - Cast Slam (guess)'),
(42834,0,1,0,100,7000,11000,15000,20000,11,117913,1,'Gurubashi Behemoth - In Combat - Cast Ground Stomp (guess)');
-- Gurubashi Raptor: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42838,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Gurubashi Raptor - In Combat - Cast Savage Bite (guess)');
-- Gurubashi Worker: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42825,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Gurubashi Worker - In Combat - Cast Slam (guess)');
-- Faceless Mauler: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42821,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Faceless Mauler - In Combat - Cast Slam (guess)'),
(42821,0,1,0,100,7000,11000,15000,20000,11,117913,1,'Faceless Mauler - In Combat - Cast Ground Stomp (guess)');
-- Faceless Mauler: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42848,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Faceless Mauler - In Combat - Cast Slam (guess)'),
(42848,0,1,0,100,7000,11000,15000,20000,11,117913,1,'Faceless Mauler - In Combat - Cast Ground Stomp (guess)');
-- Faceless Shadoweaver: Shadow Bolt, as 27018
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42370,0,0,0,100,2000,3000,2000,3000,11,53086,2,'Faceless Shadoweaver - In Combat - Cast Shadow Bolt (guess)');
-- Faceless Shadoweaver: Shadow Bolt, as 27018
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42847,0,0,0,100,2000,3000,2000,3000,11,53086,2,'Faceless Shadoweaver - In Combat - Cast Shadow Bolt (guess)');
-- Blazing Trainer: as 40464 Magma Giant
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(40434,0,0,0,100,8000,8000,16000,18000,11,80600,1,'Blazing Trainer - In Combat - Cast Flame Stomp (guess)');
-- Son of Flame: as 40709 Flame Ascendant
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(40794,0,0,9,100,0,8,15800,18300,11,87481,1,'Son of Flame - Within Range - Cast Hellfire (guess)'),
(40794,0,1,0,100,8000,8000,15700,18900,11,87487,2,'Son of Flame - In Combat - Cast Flame Blast (guess)');
-- Azsh'ir Archaean: as 43843 Azsh'ir Assailant
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42549,0,0,0,100,2000,4000,8000,12000,11,13445,2,'Azsh\'ir Archaean - In Combat - Cast Rend (guess)'),
(42549,0,1,9,100,8,25,15000,20000,11,76892,2,'Azsh\'ir Archaean - Within Range - Cast Serpentine Lunge (guess)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (71131,71292,71293,68048,68342,54253,54254,54255,54256,54252,54257,48334,42215,53478,53479,53718,53477,53308,53469,50959,53310,50815,54324,54321,41261,48560,47658,45706,47546,48374,48720,50672,42320,42516,49683,46587,48263,43476,40974,42837,42834,42838,42825,42821,42848,42370,42847,40434,40794,42549);

UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=71131 AND `lootid`=0; -- High Overseer Bloodmane: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=71292 AND `lootid`=0; -- Augur Narali: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=71293 AND `lootid`=0; -- Deadeye Kail: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=68048 AND `lootid`=0; -- Gul'tar the Subjugator: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=68342 AND `lootid`=0; -- Kor'kron Soulbreaker: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=53245 WHERE `entry`=54253 AND `lootid`=0; -- Blazefury: guess, as 53245 Fire Hawk
UPDATE `creature_template` SET `lootid`=53245 WHERE `entry`=54254 AND `lootid`=0; -- Flashfire: guess, as 53245 Fire Hawk
UPDATE `creature_template` SET `lootid`=53245 WHERE `entry`=54255 AND `lootid`=0; -- Hatespark: guess, as 53245 Fire Hawk
UPDATE `creature_template` SET `lootid`=53245 WHERE `entry`=54256 AND `lootid`=0; -- Heatflayer: guess, as 53245 Fire Hawk
UPDATE `creature_template` SET `lootid`=53245 WHERE `entry`=54252 AND `lootid`=0; -- Ragepyre: guess, as 53245 Fire Hawk
UPDATE `creature_template` SET `lootid`=53245 WHERE `entry`=54257 AND `lootid`=0; -- Singeslayer: guess, as 53245 Fire Hawk
UPDATE `creature_template` SET `lootid`=45915 WHERE `entry`=48334 AND `lootid`=0; -- Dust Devil: guess, as 45915 Armored Mistral
UPDATE `creature_template` SET `lootid`=47769 WHERE `entry`=42215 AND `lootid`=0; -- Kolorath: guess, as 47769 Barkmutt
UPDATE `creature_template` SET `lootid`=53656 WHERE `entry`=53479 AND `lootid`=0; -- Cinderweb Matriarch: guess, as 53656 Cinderweb Clutchkeeper
UPDATE `creature_template` SET `lootid`=53656 WHERE `entry`=53718 AND `lootid`=0; -- Cinderweb Matriarch: guess, as 53656 Cinderweb Clutchkeeper
UPDATE `creature_template` SET `lootid`=53656 WHERE `entry`=53477 AND `lootid`=0; -- Cinderweb Skitterer: guess, as 53656 Cinderweb Clutchkeeper
UPDATE `creature_template` SET `lootid`=53143 WHERE `entry`=53469 AND `lootid`=0; -- Flamewaker Incinerator: guess, as 53143 Flamewaker Hunter
UPDATE `creature_template` SET `lootid`=41226 WHERE `entry`=41261 AND `lootid`=0; -- Sethria: guess, as 41226 Sethria's Hatchling
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=48560 AND `lootid`=0; -- Emberscar the Devourer: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=46141 WHERE `entry`=47658 AND `lootid`=0; -- Torth: guess, as 46141 Obsidian Pyrewing
UPDATE `creature_template` SET `lootid`=46141 WHERE `entry`=45706 AND `lootid`=0; -- Vermillion Sentinel: guess, as 46141 Obsidian Pyrewing
UPDATE `creature_template` SET `lootid`=48668 WHERE `entry`=47546 AND `lootid`=0; -- Decrepit Watcher: guess, as 48668 Schnottz Elite Trooper
UPDATE `creature_template` SET `lootid`=48394 WHERE `entry`=42320 AND `lootid`=0; -- Twilight Sky Terror: guess, as 48394 Obsidian Whelp
UPDATE `creature_template` SET `lootid`=48394 WHERE `entry`=42516 AND `lootid`=0; -- Twilight Swarmer: guess, as 48394 Obsidian Whelp
UPDATE `creature_template` SET `lootid`=47769 WHERE `entry`=49683 AND `lootid`=0; -- Wildhammer Stormtalon: guess, as 47769 Barkmutt
UPDATE `creature_template` SET `lootid`=45395 WHERE `entry`=43476 AND `lootid`=0; -- Faceless Mauler: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `lootid`=41590 WHERE `entry`=42834 AND `lootid`=0; -- Gurubashi Behemoth: guess, as 41590 Fathom-Caller Azrajar
UPDATE `creature_template` SET `lootid`=47769 WHERE `entry`=42838 AND `lootid`=0; -- Gurubashi Raptor: guess, as 47769 Barkmutt
UPDATE `creature_template` SET `lootid`=45395 WHERE `entry`=42821 AND `lootid`=0; -- Faceless Mauler: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `lootid`=45395 WHERE `entry`=42848 AND `lootid`=0; -- Faceless Mauler: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `lootid`=45395 WHERE `entry`=42370 AND `lootid`=0; -- Faceless Shadoweaver: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `lootid`=45395 WHERE `entry`=42847 AND `lootid`=0; -- Faceless Shadoweaver: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `lootid`=41565 WHERE `entry`=40434 AND `lootid`=0; -- Blazing Trainer: guess, as 41565 Molten Tormentor
UPDATE `creature_template` SET `lootid`=41565 WHERE `entry`=40794 AND `lootid`=0; -- Son of Flame: guess, as 41565 Molten Tormentor
UPDATE `creature_template` SET `lootid`=41249 WHERE `entry`=42549 AND `lootid`=0; -- Azsh'ir Archaean: guess, as 41249 Azsh'ir Soldier
UPDATE `creature_template` SET `lootid`=52771 WHERE `entry`=53112 AND `lootid`=0; -- Subterranean Magma Worm: guess, as 52771 Lava Burster
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=52863 AND `lootid`=0; -- Leyara: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=45915 WHERE `entry`=46258 AND `lootid`=0; -- Apexar: guess, as 45915 Armored Mistral
UPDATE `creature_template` SET `lootid`=45915 WHERE `entry`=46256 AND `lootid`=0; -- Edemantus: guess, as 45915 Armored Mistral
UPDATE `creature_template` SET `lootid`=48668 WHERE `entry`=47385 AND `lootid`=0; -- Decrepit Watcher: guess, as 48668 Schnottz Elite Trooper
UPDATE `creature_template` SET `lootid`=42210 WHERE `entry`=41658 AND `lootid`=0; -- Ascendant of the Deeps: guess, as 42210 Compelled Elemental
UPDATE `creature_template` SET `lootid`=42210 WHERE `entry`=47969 AND `lootid`=0; -- Bound Torrent: guess, as 42210 Compelled Elemental
UPDATE `creature_template` SET `lootid`=42210 WHERE `entry`=41659 AND `lootid`=0; -- Hallazeal the Ascended: guess, as 42210 Compelled Elemental
UPDATE `creature_template` SET `lootid`=42210 WHERE `entry`=42361 AND `lootid`=0; -- Ascended Zealot: guess, as 42210 Compelled Elemental
UPDATE `creature_template` SET `lootid`=41249 WHERE `entry`=43843 AND `lootid`=0; -- Azsh'ir Assailant: guess, as 41249 Azsh'ir Soldier
UPDATE `creature_template` SET `lootid`=39437 WHERE `entry`=40573 AND `lootid`=0; -- Twilight Stormwaker: guess, as 39437 Twilight Hunter
UPDATE `creature_template` SET `lootid`=41606 WHERE `entry`=41537 AND `lootid`=0; -- Kvaldir High-Shaman: guess, as 41606 Kvaldir Seahorror
UPDATE `creature_template` SET `lootid`=41565 WHERE `entry`=30617 AND `lootid`=0; -- Nightmare Aberration: guess, as 41565 Molten Tormentor
UPDATE `creature_template` SET `lootid`=46141 WHERE `entry`=57802 AND `lootid`=0; -- Lord Hiram Creed: guess, as 46141 Obsidian Pyrewing
UPDATE `creature_template` SET `lootid`=45915 WHERE `entry`=46259 AND `lootid`=0; -- Aetharon: guess, as 45915 Armored Mistral
UPDATE `creature_template` SET `lootid`=40787 WHERE `entry`=46947 AND `lootid`=0; -- Cadaver Collage: guess, as 40787 Dustbone Horror
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=46341 AND `lootid`=0; -- Dame Alys Finnsson: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=45915 WHERE `entry`=46949 AND `lootid`=0; -- Emberscar the Devourer: guess, as 45915 Armored Mistral
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=46948 AND `lootid`=0; -- Lord Geoffery Tulvan: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=46342 AND `lootid`=0; -- Master Klem: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=46343 AND `lootid`=0; -- Mia the Rose: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=45915 WHERE `entry`=46839 AND `lootid`=0; -- Servias Windterror: guess, as 45915 Armored Mistral
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=46946 AND `lootid`=0; -- Sully Kneecapper: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=46945 AND `lootid`=0; -- Torg Drakeflayer: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=46141 WHERE `entry`=47669 AND `lootid`=0; -- Torth: guess, as 46141 Obsidian Pyrewing
UPDATE `creature_template` SET `lootid`=48394 WHERE `entry`=42577 AND `lootid`=0; -- Twilight Drake Swarmer: guess, as 48394 Obsidian Whelp
UPDATE `creature_template` SET `lootid`=48194 WHERE `entry`=43678 AND `lootid`=0; -- Dragonmaw Felblade: guess, as 48194 Dragonmaw Skyclaw
UPDATE `creature_template` SET `lootid`=40510 WHERE `entry`=46009 AND `lootid`=0; -- Fathom-Lord Heth'Jatar: guess, as 40510 Fathom-Lord Zin'jatar
UPDATE `creature_template` SET `lootid`=46851 WHERE `entry`=43189 AND `lootid`=0; -- Warchief Mor'ghor: guess, as 46851 Dragonmaw Straggler
UPDATE `creature_template` SET `lootid`=48725 WHERE `entry`=39726 AND `lootid`=0; -- Garnoth, Fist of the Legion: guess, as 48725 Horrorguard
UPDATE `creature_template` SET `lootid`=41226 WHERE `entry`=41255 AND `lootid`=0; -- Sethria: guess, as 41226 Sethria's Hatchling
UPDATE `creature_template` SET `lootid`=41606 WHERE `entry`=42063 AND `lootid`=0; -- Hagrim Hopebreaker: guess, as 41606 Kvaldir Seahorror

UPDATE `creature_template` SET `mingold`=2764,`maxgold`=2764 WHERE `entry`=53469 AND `maxgold`=0; -- Flamewaker Incinerator: guess, as 53143 Flamewaker Hunter
UPDATE `creature_template` SET `mingold`=8285,`maxgold`=8285 WHERE `entry`=47546 AND `maxgold`=0; -- Decrepit Watcher: guess, as 48668 Schnottz Elite Trooper
UPDATE `creature_template` SET `mingold`=2735,`maxgold`=2735 WHERE `entry`=43476 AND `maxgold`=0; -- Faceless Mauler: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `mingold`=2370,`maxgold`=2370 WHERE `entry`=42834 AND `maxgold`=0; -- Gurubashi Behemoth: guess, as 41590 Fathom-Caller Azrajar
UPDATE `creature_template` SET `mingold`=2735,`maxgold`=2735 WHERE `entry`=42821 AND `maxgold`=0; -- Faceless Mauler: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `mingold`=2735,`maxgold`=2735 WHERE `entry`=42848 AND `maxgold`=0; -- Faceless Mauler: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `mingold`=2735,`maxgold`=2735 WHERE `entry`=42370 AND `maxgold`=0; -- Faceless Shadoweaver: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `mingold`=2735,`maxgold`=2735 WHERE `entry`=42847 AND `maxgold`=0; -- Faceless Shadoweaver: guess, as 45395 Faceless Soulclaimer
UPDATE `creature_template` SET `mingold`=8285,`maxgold`=8285 WHERE `entry`=47385 AND `maxgold`=0; -- Decrepit Watcher: guess, as 48668 Schnottz Elite Trooper
UPDATE `creature_template` SET `mingold`=2222,`maxgold`=2222 WHERE `entry`=40573 AND `maxgold`=0; -- Twilight Stormwaker: guess, as 39437 Twilight Hunter
UPDATE `creature_template` SET `mingold`=2231,`maxgold`=2231 WHERE `entry`=41537 AND `maxgold`=0; -- Kvaldir High-Shaman: guess, as 41606 Kvaldir Seahorror
UPDATE `creature_template` SET `mingold`=2648,`maxgold`=2648 WHERE `entry`=43678 AND `maxgold`=0; -- Dragonmaw Felblade: guess, as 48194 Dragonmaw Skyclaw
UPDATE `creature_template` SET `mingold`=2288,`maxgold`=2288 WHERE `entry`=46009 AND `maxgold`=0; -- Fathom-Lord Heth'Jatar: guess, as 40510 Fathom-Lord Zin'jatar
UPDATE `creature_template` SET `mingold`=2639,`maxgold`=2639 WHERE `entry`=43189 AND `maxgold`=0; -- Warchief Mor'ghor: guess, as 46851 Dragonmaw Straggler
UPDATE `creature_template` SET `mingold`=2231,`maxgold`=2231 WHERE `entry`=42063 AND `maxgold`=0; -- Hagrim Hopebreaker: guess, as 41606 Kvaldir Seahorror

-- ===== #939 Level 85+ dungeons, raids and scenarios =====

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `comment` LIKE '%(guess)' AND `entryorguid` IN (64355,73539,73538,72351,73012,68351,67688,68739,67708,68477,68352,67749,70684,59892,70421,70419,70263,70591,73660,73659,72411,73541,73667,71097,70241,70219,69370,69352,56763,54701,56143,56862,55426,52732,50062,54489,54512,53635,53102,53648,53129,53116,53901,53630,47079,55739,55465,56073,52331,52332);
-- Kor'thik Silentwing: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(64355,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Kor\'thik Silentwing - In Combat - Cast Cleave (guess)'),
(64355,0,1,0,100,7000,11000,15000,20000,11,115132,2,'Kor\'thik Silentwing - In Combat - Cast Dive (guess)');
-- Kor'kron Den Mother: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(73539,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Kor\'kron Den Mother - In Combat - Cast Savage Bite (guess)'),
(73539,0,1,0,100,7000,11000,15000,20000,11,115083,2,'Kor\'kron Den Mother - In Combat - Cast Ferocious Claw (guess)');
-- Kor'kron War Wolf: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(73538,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Kor\'kron War Wolf - In Combat - Cast Savage Bite (guess)'),
(73538,0,1,0,100,7000,11000,15000,20000,11,115083,2,'Kor\'kron War Wolf - In Combat - Cast Ferocious Claw (guess)');
-- Dragonmaw Flagbearer: as 51773 Dragonmaw Guard
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(72351,0,0,0,100,4000,7000,12000,16000,11,95826,2,'Dragonmaw Flagbearer - In Combat - Cast Shoot (guess)'),
(72351,0,1,0,100,2000,4000,8000,12000,11,40505,2,'Dragonmaw Flagbearer - In Combat - Cast Cleave (guess)');
-- Klaxxi Skirmisher: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(73012,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Klaxxi Skirmisher - In Combat - Cast Cleave (guess)');
-- Jungle Stomper: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(68351,0,0,0,100,3000,6000,10000,15000,11,115848,1,'Jungle Stomper - In Combat - Cast Trample (guess)'),
(68351,0,1,0,100,7000,11000,15000,20000,11,117913,1,'Jungle Stomper - In Combat - Cast Ground Stomp (guess)');
-- Kor'kron Commando: as 65864 Kor'kron Defender, and a cleave
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(67688,0,0,0,100,0,0,2300,3900,11,95826,2,'Kor\'kron Commando - In Combat - Cast Shoot (guess)'),
(67688,0,1,0,100,3000,6000,10000,15000,11,126365,2,'Kor\'kron Commando - In Combat - Cast Cleave (guess)');
-- Kor'kron Elite: as 14304 Kor'kron Elite
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(68739,0,0,0,100,0,0,2000,4000,11,6660,2,'Kor\'kron Elite - In Combat - Cast Shoot (guess)'),
(68739,0,1,0,100,5000,9000,8000,13000,11,40505,2,'Kor\'kron Elite - In Combat - Cast Cleave (guess)');
-- Kor'kron Paratrooper: as 65864 Kor'kron Defender
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(67708,0,0,0,100,0,0,2300,3900,11,95826,2,'Kor\'kron Paratrooper - In Combat - Cast Shoot (guess)');
-- Kor'kron Sentry: as 65864 Kor'kron Defender, and a cleave
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(68477,0,0,0,100,0,0,2300,3900,11,95826,2,'Kor\'kron Sentry - In Combat - Cast Shoot (guess)'),
(68477,0,1,0,100,3000,6000,10000,15000,11,126365,2,'Kor\'kron Sentry - In Combat - Cast Cleave (guess)');
-- Nove Rainpaw: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(68352,0,0,0,100,3000,6000,10000,15000,11,128787,1,'Nove Rainpaw - In Combat - Cast Leg Sweep (guess)');
-- Researcher Morian: as 68609 Jaina
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(67749,0,0,0,100,0,0,8000,8000,11,20692,2,'Researcher Morian - In Combat - Cast Fireball (guess)'),
(67749,0,1,0,100,2000,2000,8000,8000,11,20680,2,'Researcher Morian - In Combat - Cast Blizzard (guess)');
-- Frostmane Mauler: as 66633 Ruukti
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(70684,0,0,0,100,3000,7000,8000,12000,11,131145,2,'Frostmane Mauler - In Combat - Cast Bloody Prey (guess)');
-- Krik'thik Invader: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(59892,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Krik\'thik Invader - In Combat - Cast Cleave (guess)');
-- Zandalari Firespear: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(70421,0,0,0,100,3000,6000,10000,15000,11,99695,2,'Zandalari Firespear - In Combat - Cast Flaming Spear (guess)');
-- Zandalari Frostspear: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(70419,0,0,0,100,3000,6000,10000,15000,11,120775,2,'Zandalari Frostspear - In Combat - Cast Spear Thrust (guess)');
-- Elder Pterrorwing: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(70263,0,0,0,100,3000,6000,10000,15000,11,115132,2,'Elder Pterrorwing - In Combat - Cast Dive (guess)'),
(70263,0,1,0,100,7000,11000,15000,20000,11,115632,1,'Elder Pterrorwing - In Combat - Cast Screech (guess)');
-- Mighty Devilsaur: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(70591,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Mighty Devilsaur - In Combat - Cast Savage Bite (guess)'),
(70591,0,1,0,100,7000,11000,15000,20000,11,117913,1,'Mighty Devilsaur - In Combat - Cast Ground Stomp (guess)');
-- Kor'kron Blood Axe: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(73660,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Kor\'kron Blood Axe - In Combat - Cast Cleave (guess)'),
(73660,0,1,0,100,7000,11000,15000,20000,11,91335,2,'Kor\'kron Blood Axe - In Combat - Cast Slam (guess)');
-- Kor'kron Gunner: as 65864 Kor'kron Defender
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(73659,0,0,0,100,0,0,2300,3900,11,95826,2,'Kor\'kron Gunner - In Combat - Cast Shoot (guess)');
-- Kor'kron Provisioner: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(72411,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Kor\'kron Provisioner - In Combat - Cast Cleave (guess)');
-- Kor'kron Wolf Pup: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(73541,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Kor\'kron Wolf Pup - In Combat - Cast Savage Bite (guess)');
-- Windreaver Tar'rath: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(73667,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Windreaver Tar\'rath - In Combat - Cast Cleave (guess)');
-- Ragefire Peon: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(71097,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Ragefire Peon - In Combat - Cast Slam (guess)');
-- Celestial Construct: as 62448 Onyx Stormclaw
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(70241,0,0,9,100,0,30,12000,15000,11,126620,2,'Celestial Construct - Within Range - Cast Stormclaw Spin (guess)');
-- Putrid Waste: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(70219,0,0,0,100,3000,6000,10000,15000,11,102063,2,'Putrid Waste - In Combat - Cast Putrid Spit (guess)');
-- Sewer Shark: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(69370,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Sewer Shark - In Combat - Cast Bite (guess)');
-- Vampiric Cave Bat: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(69352,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Vampiric Cave Bat - In Combat - Cast Savage Bite (guess)'),
(69352,0,1,0,100,7000,11000,15000,20000,11,115632,1,'Vampiric Cave Bat - In Combat - Cast Screech (guess)');
-- Regenerating Sha: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(56763,0,0,0,100,3000,6000,10000,15000,11,115530,2,'Regenerating Sha - In Combat - Cast Spirit Cleave (guess)');
-- Time-Twisted Huntress: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54701,0,0,0,100,3000,6000,10000,15000,11,131091,2,'Time-Twisted Huntress - In Combat - Cast Shoot (guess)');
-- Force of Destruction: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(56143,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Force of Destruction - In Combat - Cast Cleave (guess)'),
(56143,0,1,0,100,7000,11000,15000,20000,11,90074,2,'Force of Destruction - In Combat - Cast Tail Sweep (guess)');
-- Drunken Hozen Brawler: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(56862,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Drunken Hozen Brawler - In Combat - Cast Slam (guess)'),
(56862,0,1,0,100,7000,11000,15000,20000,11,117478,2,'Drunken Hozen Brawler - In Combat - Cast Headbutt (guess)');
-- Highguard Elite: as 61389 Kargesh Highguard
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(55426,0,0,0,100,5000,10000,5000,10000,11,121185,2,'Highguard Elite - In Combat - Cast Crunch Armor (guess)');
-- Gurubashi Shadow: as 52327 Gurubashi Shadow Hunter
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(52732,0,0,0,100,0,0,2300,3900,11,97239,2,'Gurubashi Shadow - In Combat - Cast Shoot (guess)'),
(52732,0,1,0,100,5000,7000,14000,17500,11,96767,2,'Gurubashi Shadow - In Combat - Cast Shadowed Shot (guess)');
-- Aeonaxx: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(50062,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Aeonaxx - In Combat - Cast Bite (guess)'),
(50062,0,1,0,100,7000,11000,15000,20000,11,90074,2,'Aeonaxx - In Combat - Cast Tail Sweep (guess)');
-- Abomination: as 37546 Frenzied Abomination, and a cleave
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54489,0,0,0,100,30000,30000,60000,60000,11,70371,1,'Abomination - In Combat - Cast Enrage (guess)'),
(54489,0,1,0,100,3000,6000,10000,15000,11,126365,2,'Abomination - In Combat - Cast Cleave (guess)');
-- Time-Twisted Sentinel: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(54512,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Time-Twisted Sentinel - In Combat - Cast Cleave (guess)'),
(54512,0,1,0,100,7000,11000,15000,20000,11,131091,2,'Time-Twisted Sentinel - In Combat - Cast Shoot (guess)');
-- Cinderweb Drone: as 53642 Cinderweb Spinner
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53635,0,0,0,100,4000,9000,6000,7800,11,99647,2,'Cinderweb Drone - In Combat - Cast Burning Acid (guess)');
-- Inferno Hawk: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53102,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Inferno Hawk - In Combat - Cast Fireball (guess)');
-- Inferno Hawk: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53648,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Inferno Hawk - In Combat - Cast Fireball (guess)');
-- Lava Dweller: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53129,0,0,0,100,3000,6000,10000,15000,11,97306,2,'Lava Dweller - In Combat - Cast Lava Spit (guess)');
-- Unbound Blazing Elemental: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53116,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Unbound Blazing Elemental - In Combat - Cast Fireball (guess)');
-- Unstable Magma: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53901,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Unstable Magma - In Combat - Cast Fireball (guess)');
-- Unstable Pyrelord: as 53929 Flames of Fury
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(53630,0,0,0,100,2000,5000,6000,9000,11,32414,2,'Unstable Pyrelord - In Combat - Cast Fireball (guess)');
-- Lava Scarab: as 40310 Blistering Scarab
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(47079,0,0,9,100,0,8,10000,15000,11,74122,1,'Lava Scarab - Within Range - Cast Corrosive Spray (guess)'),
(47079,0,1,0,100,3000,7000,8000,12000,11,74542,2,'Lava Scarab - In Combat - Cast Serrated Slash (guess)');
-- Doomguard Devastator: as 56350 Disciple of Hate
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(55739,0,0,0,100,25000,25000,25000,25000,11,105855,1,'Doomguard Devastator - In Combat - Cast Whirl of Blades (guess)'),
(55739,0,1,0,100,15000,15000,15000,15000,11,105859,2,'Doomguard Devastator - In Combat - Cast Run Through (guess)');
-- Shadowbat: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(55465,0,0,0,100,3000,6000,10000,15000,11,115632,1,'Shadowbat - In Combat - Cast Screech (guess)');
-- Voracious Felhound: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(56073,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Voracious Felhound - In Combat - Cast Savage Bite (guess)');
-- Mutated Overgrowth: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(52331,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Mutated Overgrowth - In Combat - Cast Slam (guess)'),
(52331,0,1,0,100,7000,11000,15000,20000,11,102063,2,'Mutated Overgrowth - In Combat - Cast Putrid Spit (guess)');
-- Toxic Venomspitter: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(52332,0,0,0,100,3000,6000,10000,15000,11,102063,2,'Toxic Venomspitter - In Combat - Cast Putrid Spit (guess)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (64355,73539,73538,72351,73012,68351,67688,68739,67708,68477,68352,67749,70684,59892,70421,70419,70263,70591,73660,73659,72411,73541,73667,71097,70241,70219,69370,69352,56763,54701,56143,56862,55426,52732,50062,54489,54512,53635,53102,53648,53129,53116,53901,53630,47079,55739,55465,56073,52331,52332);

UPDATE `creature_template` SET `lootid`=56106 WHERE `entry`=73539 AND `lootid`=0; -- Kor'kron Den Mother: guess, as 56106 Thieving Wolf
UPDATE `creature_template` SET `lootid`=56106 WHERE `entry`=73538 AND `lootid`=0; -- Kor'kron War Wolf: guess, as 56106 Thieving Wolf
UPDATE `creature_template` SET `lootid`=59801 WHERE `entry`=59892 AND `lootid`=0; -- Krik'thik Invader: guess, as 59801 Krik'thik Wind Shaper
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=72411 AND `lootid`=0; -- Kor'kron Provisioner: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=56106 WHERE `entry`=73541 AND `lootid`=0; -- Kor'kron Wolf Pup: guess, as 56106 Thieving Wolf
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=54701 AND `lootid`=0; -- Time-Twisted Huntress: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=41095 WHERE `entry`=56143 AND `lootid`=0; -- Force of Destruction: guess, as 41095 Twilight Drake
UPDATE `creature_template` SET `lootid`=53085 WHERE `entry`=54512 AND `lootid`=0; -- Time-Twisted Sentinel: guess, as 53085 Flamewaker Sentinel
UPDATE `creature_template` SET `lootid`=52771 WHERE `entry`=53129 AND `lootid`=0; -- Lava Dweller: guess, as 52771 Lava Burster
UPDATE `creature_template` SET `lootid`=53116 WHERE `entry`=53630 AND `lootid`=0; -- Unstable Pyrelord: guess, as 53116 Unbound Blazing Elemental
UPDATE `creature_template` SET `lootid`=40310 WHERE `entry`=47079 AND `lootid`=0; -- Lava Scarab: guess, as 40310 Blistering Scarab
UPDATE `creature_template` SET `lootid`=55656 WHERE `entry`=55739 AND `lootid`=0; -- Doomguard Devastator: guess, as 55656 Dreadlord Defender
UPDATE `creature_template` SET `lootid`=55656 WHERE `entry`=56073 AND `lootid`=0; -- Voracious Felhound: guess, as 55656 Dreadlord Defender
UPDATE `creature_template` SET `lootid`=53116 WHERE `entry`=52331 AND `lootid`=0; -- Mutated Overgrowth: guess, as 53116 Unbound Blazing Elemental
UPDATE `creature_template` SET `lootid`=53116 WHERE `entry`=52332 AND `lootid`=0; -- Toxic Venomspitter: guess, as 53116 Unbound Blazing Elemental
UPDATE `creature_template` SET `lootid`=59801 WHERE `entry`=61213 AND `lootid`=0; -- Krik'thik Conscript: guess, as 59801 Krik'thik Wind Shaper
UPDATE `creature_template` SET `lootid`=64902 WHERE `entry`=64916 AND `lootid`=0; -- Kor'thik Swarmguard: guess, as 64902 Kor'thik Fleshrender
UPDATE `creature_template` SET `lootid`=64358 WHERE `entry`=64917 AND `lootid`=0; -- Sra'thik Ambercaller: guess, as 64358 Set'thik Tempest
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=72770 AND `lootid`=0; -- Kor'kron Dark Farseer: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=73745 AND `lootid`=0; -- Kor'kron Iron Sentinel: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=73904 AND `lootid`=0; -- Kor'kron Iron Sentinel: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=70587 WHERE `entry`=69177 AND `lootid`=0; -- Amani Warbear: guess, as 70587 Shale Stalker
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=73095 AND `lootid`=0; -- Blackfuse Engineer: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=73091 AND `lootid`=0; -- Blackfuse Sellsword: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=56106 WHERE `entry`=72452 AND `lootid`=0; -- Kor'kron Dire Wolf: guess, as 56106 Thieving Wolf
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=72434 AND `lootid`=0; -- Treasury Guard: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=63495 WHERE `entry`=71715 AND `lootid`=0; -- Orgrimmar Faithful: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `lootid`=70587 WHERE `entry`=70294 AND `lootid`=0; -- Bow Fly: guess, as 70587 Shale Stalker
UPDATE `creature_template` SET `lootid`=70587 WHERE `entry`=70232 AND `lootid`=0; -- Muckbat: guess, as 70587 Shale Stalker
UPDATE `creature_template` SET `lootid`=59808 WHERE `entry`=59752 AND `lootid`=0; -- Shado-Pan Ambusher: guess, as 59808 Shado-Pan Stormbringer
UPDATE `creature_template` SET `lootid`=59808 WHERE `entry`=58198 AND `lootid`=0; -- Shado-Pan Disciple: guess, as 59808 Shado-Pan Stormbringer
UPDATE `creature_template` SET `lootid`=52872 WHERE `entry`=53793 AND `lootid`=0; -- Harbinger of Flame: guess, as 52872 Druid of the Flame
UPDATE `creature_template` SET `lootid`=56862 WHERE `entry`=56924 AND `lootid`=0; -- Inflamed Hozen Brawler: guess, as 56862 Drunken Hozen Brawler
UPDATE `creature_template` SET `lootid`=56862 WHERE `entry`=59605 AND `lootid`=0; -- Sodden Hozen Brawler: guess, as 56862 Drunken Hozen Brawler
UPDATE `creature_template` SET `lootid`=40270 WHERE `entry`=39954 AND `lootid`=0; -- Twilight Shadow Weaver: guess, as 40270 Twilight Thundercaller
UPDATE `creature_template` SET `lootid`=39373 WHERE `entry`=39366 AND `lootid`=0; -- Sun-Touched Servant: guess, as 39373 Sun-Touched Speaker
UPDATE `creature_template` SET `lootid`=62358 WHERE `entry`=59873 AND `lootid`=0; -- Corrupt Living Water: guess, as 62358 Corrupt Droplet
UPDATE `creature_template` SET `lootid`=62358 WHERE `entry`=59555 AND `lootid`=0; -- Haunting Sha: guess, as 62358 Corrupt Droplet
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=46952 AND `lootid`=0; -- Chosen Seer: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=46944 WHERE `entry`=46951 AND `lootid`=0; -- Chosen Warrior: guess, as 46944 Hurp'derp
UPDATE `creature_template` SET `lootid`=55656 WHERE `entry`=55519 AND `lootid`=0; -- Doomguard Annihilator: guess, as 55656 Dreadlord Defender

UPDATE `creature_template` SET `mingold`=10000,`maxgold`=11000 WHERE `entry`=59892 AND `maxgold`=0; -- Krik'thik Invader: guess, as 59801 Krik'thik Wind Shaper
UPDATE `creature_template` SET `mingold`=2766,`maxgold`=2766 WHERE `entry`=54512 AND `maxgold`=0; -- Time-Twisted Sentinel: guess, as 53085 Flamewaker Sentinel
UPDATE `creature_template` SET `mingold`=10000,`maxgold`=11000 WHERE `entry`=61213 AND `maxgold`=0; -- Krik'thik Conscript: guess, as 59801 Krik'thik Wind Shaper
UPDATE `creature_template` SET `mingold`=3500,`maxgold`=3600 WHERE `entry`=73745 AND `maxgold`=0; -- Kor'kron Iron Sentinel: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `mingold`=3500,`maxgold`=3600 WHERE `entry`=73095 AND `maxgold`=0; -- Blackfuse Engineer: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `mingold`=3500,`maxgold`=3600 WHERE `entry`=73091 AND `maxgold`=0; -- Blackfuse Sellsword: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `mingold`=3500,`maxgold`=3600 WHERE `entry`=71715 AND `maxgold`=0; -- Orgrimmar Faithful: guess, as 63495 Hatescale Ironface
UPDATE `creature_template` SET `mingold`=10000,`maxgold`=11000 WHERE `entry`=59752 AND `maxgold`=0; -- Shado-Pan Ambusher: guess, as 59808 Shado-Pan Stormbringer
UPDATE `creature_template` SET `mingold`=10000,`maxgold`=11000 WHERE `entry`=58198 AND `maxgold`=0; -- Shado-Pan Disciple: guess, as 59808 Shado-Pan Stormbringer
UPDATE `creature_template` SET `mingold`=2784,`maxgold`=2784 WHERE `entry`=53793 AND `maxgold`=0; -- Harbinger of Flame: guess, as 52872 Druid of the Flame
UPDATE `creature_template` SET `mingold`=9700,`maxgold`=9800 WHERE `entry`=56924 AND `maxgold`=0; -- Inflamed Hozen Brawler: guess, as 56862 Drunken Hozen Brawler
UPDATE `creature_template` SET `mingold`=9700,`maxgold`=9800 WHERE `entry`=59605 AND `maxgold`=0; -- Sodden Hozen Brawler: guess, as 56862 Drunken Hozen Brawler
UPDATE `creature_template` SET `mingold`=12150,`maxgold`=12150 WHERE `entry`=39954 AND `maxgold`=0; -- Twilight Shadow Weaver: guess, as 40270 Twilight Thundercaller

-- ===== #940 Old world, Outland and Northrend outdoors =====

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `comment` LIKE '%(guess)' AND `entryorguid` IN (31221,32770,30989,31163,30697,32772,32771,28242,30502,28243,28207,28211,29935,29934,27268,23146,22325,32386,18886,21961,22385,18885,20772,15591,38346,6499,9602,8924,3581,42044,14490,40958,35453,36413,36068,5185,14222,14279,14276,43787,52146,43340,33497,5837,16854,2162,3535);
-- Bloodsunder: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(31221,0,0,0,100,3000,6000,10000,15000,11,115848,1,'Bloodsunder - In Combat - Cast Trample (guess)');
-- Enraged Fleshrender: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(32770,0,0,0,100,3000,6000,10000,15000,11,115083,2,'Enraged Fleshrender - In Combat - Cast Ferocious Claw (guess)');
-- Halof the Deathbringer: as 32278 Harbinger of Horror
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(30989,0,0,0,100,15000,20000,20000,20000,11,18099,1,'Halof the Deathbringer - In Combat - Cast Chill Nova (guess)'),
(30989,0,1,0,100,0,6000,6000,10000,11,61747,2,'Halof the Deathbringer - In Combat - Cast Frostbolt (guess)'),
(30989,0,2,0,100,8000,10000,20000,20000,11,60924,2,'Halof the Deathbringer - In Combat - Cast Lich Slap (guess)');
-- Icefury: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(31163,0,0,0,100,3000,6000,10000,15000,11,115848,1,'Icefury - In Combat - Cast Trample (guess)');
-- Putrid Colossus: as 32482 Pustulent Colossus
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(30697,0,0,0,100,10000,15000,10000,15000,11,28405,2,'Putrid Colossus - In Combat - Cast Knockback (guess)'),
(30697,0,1,0,100,5000,10000,10000,15000,11,63546,1,'Putrid Colossus - In Combat - Cast Stomp (guess)');
-- Skeletal Footsoldier: as 30921 Skeletal Runesmith
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(32772,0,0,0,100,0,1000,45000,45000,11,46202,2,'Skeletal Footsoldier - In Combat - Cast Pierce Armor (guess)');
-- Stitched Brute: as 30922 Umbral Brute
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(32771,0,0,0,100,0,0,60000,60000,11,50420,1,'Stitched Brute - In Combat - Cast Enrage (guess)'),
(32771,0,1,0,100,3000,5000,7000,9000,11,13446,2,'Stitched Brute - In Combat - Cast Strike (guess)');
-- Risen Reaver: as 32479 Bone Guard
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(28242,0,0,0,100,7000,9000,9000,11000,11,32736,2,'Risen Reaver - In Combat - Cast Mortal Strike (guess)');
-- Iron Behemoth: as 30064 Iron Behemoth
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(30502,0,0,0,100,9000,15000,20000,26000,11,56062,2,'Iron Behemoth - In Combat - Cast Thunderous Stomp (guess)');
-- Thrym: as 32479 Bone Guard
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(28243,0,0,0,100,7000,9000,9000,11000,11,32736,2,'Thrym - In Combat - Cast Mortal Strike (guess)');
-- Cerberon: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(28207,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Cerberon - In Combat - Cast Savage Bite (guess)');
-- Glonn: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(28211,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Glonn - In Combat - Cast Slam (guess)');
-- Acolyte of Pain: as 30205 Forgotten Depths Acolyte
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(29935,0,0,0,100,2000,5000,7000,14000,11,16583,2,'Acolyte of Pain - In Combat - Cast Shadow Shock (guess)'),
(29935,0,1,0,100,4000,9000,18000,25000,11,60781,2,'Acolyte of Pain - In Combat - Cast Curse of Mending (guess)');
-- Acolyte of Agony: as 27018 Shade of Arugal
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(29934,0,0,0,100,2000,3000,2000,3000,11,53086,2,'Acolyte of Agony - In Combat - Cast Shadow Bolt (guess)');
-- Risen Gryphon Rider: as 27401 Risen Wintergarde Miner
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(27268,0,0,9,100,0,5,9000,12000,11,48374,2,'Risen Gryphon Rider - Within Range - Cast Puncture Wound (guess)');
-- Dragonmaw Enforcer: as 23168 Or'kaos the Insane
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(23146,0,0,0,100,7000,9000,6000,10000,11,17547,2,'Dragonmaw Enforcer - In Combat - Cast Mortal Strike (guess)'),
(23146,0,1,0,100,3000,5000,6000,10000,11,15496,2,'Dragonmaw Enforcer - In Combat - Cast Cleave (guess)'),
(23146,0,2,0,100,5000,9000,10000,12000,11,10966,2,'Dragonmaw Enforcer - In Combat - Cast Uppercut (guess)');
-- Nightmare Weaver: Shadow Bolt, as 27018
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(22325,0,0,0,100,2000,3000,2000,3000,11,53086,2,'Nightmare Weaver - In Combat - Cast Shadow Bolt (guess)');
-- Vigdis the War Maiden: as 25880 Minion of Kaw
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(32386,0,0,0,100,1500,6700,10700,15100,11,51430,2,'Vigdis the War Maiden - In Combat - Cast Destructive Strike (guess)');
-- Farahlon Breaker: as 22011 Corok the Mighty
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(18886,0,0,0,100,5000,10000,15000,20000,11,12612,2,'Farahlon Breaker - In Combat - Cast Stomp (guess)');
-- Cataclysm Overseer: as 19397 Mo'arg Overseer
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(21961,0,0,0,100,6000,8000,12000,16000,11,29711,2,'Cataclysm Overseer - In Combat - Cast Knockdown (guess)');
-- Terrordar the Tormentor: as 21506 Azaloth
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(22385,0,0,0,100,8000,8000,8000,12000,11,11443,2,'Terrordar the Tormentor - In Combat - Cast Cripple (guess)'),
(22385,0,1,0,100,5000,10000,12000,15000,11,38741,2,'Terrordar the Tormentor - In Combat - Cast Rain of Fire (guess)');
-- Farahlon Giant: as 19940 Apex
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(18885,0,0,0,100,11900,11900,21200,21200,11,8078,1,'Farahlon Giant - In Combat - Cast Thunderclap (guess)');
-- Netherock: as 19940 Apex
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(20772,0,0,0,100,11900,11900,21200,21200,11,8078,1,'Netherock - In Combat - Cast Thunderclap (guess)');
-- Minion of Weavil: as 4368 Strashaz Myrmidon
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(15591,0,0,0,100,5000,7000,11000,14000,11,15284,2,'Minion of Weavil - In Combat - Cast Cleave (guess)');
-- Devilsaur Queen: as 6500 Tyrant Devilsaur, and a bite
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(38346,0,0,0,100,10000,10000,8000,8008,11,14100,1,'Devilsaur Queen - In Combat - Cast Terrifying Roar (guess)'),
(38346,0,1,0,100,3000,6000,10000,15000,11,117844,2,'Devilsaur Queen - In Combat - Cast Savage Bite (guess)');
-- Ironhide Devilsaur: as 6500 Tyrant Devilsaur, and a bite
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(6499,0,0,0,100,10000,10000,8000,8008,11,14100,1,'Ironhide Devilsaur - In Combat - Cast Terrifying Roar (guess)'),
(6499,0,1,0,100,3000,6000,10000,15000,11,117844,2,'Ironhide Devilsaur - In Combat - Cast Savage Bite (guess)');
-- Hahk'Zor: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(9602,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Hahk\'Zor - In Combat - Cast Slam (guess)'),
(9602,0,1,0,100,7000,11000,15000,20000,11,117913,1,'Hahk\'Zor - In Combat - Cast Ground Stomp (guess)');
-- The Behemoth: fitting spells
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(8924,0,0,0,100,3000,6000,10000,15000,11,91335,2,'The Behemoth - In Combat - Cast Slam (guess)'),
(8924,0,1,0,100,7000,11000,15000,20000,11,117913,1,'The Behemoth - In Combat - Cast Ground Stomp (guess)');
-- Sewer Beast: as 45807 Sawtooth Crocolisk
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(3581,0,0,0,100,5000,5000,15000,15000,11,48287,2,'Sewer Beast - In Combat - Cast Powerful Bite (guess)');
-- Pyrricion: as 7040 Black Dragonspawn
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(42044,0,0,0,100,8700,12700,18400,34200,11,12054,2,'Pyrricion - In Combat - Cast Rend (guess)'),
(42044,0,1,0,100,11000,11300,8400,17000,11,15284,2,'Pyrricion - In Combat - Cast Cleave (guess)');
-- Rippa: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(14490,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Rippa - In Combat - Cast Bite (guess)');
-- Tony Two-Tusk: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(40958,0,0,0,100,3000,6000,10000,15000,11,117478,2,'Tony Two-Tusk - In Combat - Cast Headbutt (guess)');
-- Priestess Than'darissa: as 4677 Doomwarder
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(35453,0,0,0,100,4000,7000,14000,16000,11,22859,2,'Priestess Than\'darissa - In Combat - Cast Mortal Cleave (guess)'),
(35453,0,1,0,100,2000,3000,60000,65000,11,77645,2,'Priestess Than\'darissa - In Combat - Cast Felblood (guess)'),
(35453,0,2,0,100,7000,9000,25000,28000,11,13730,1,'Priestess Than\'darissa - In Combat - Cast Demoralizing Shout (guess)');
-- Priestess Than'darissa: as 4677 Doomwarder
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(36413,0,0,0,100,4000,7000,14000,16000,11,22859,2,'Priestess Than\'darissa - In Combat - Cast Mortal Cleave (guess)'),
(36413,0,1,0,100,2000,3000,60000,65000,11,77645,2,'Priestess Than\'darissa - In Combat - Cast Felblood (guess)'),
(36413,0,2,0,100,7000,9000,25000,28000,11,13730,1,'Priestess Than\'darissa - In Combat - Cast Demoralizing Shout (guess)');
-- Sar'theris Hammerhead: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(36068,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Sar\'theris Hammerhead - In Combat - Cast Bite (guess)');
-- Hammerhead Shark: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(5185,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Hammerhead Shark - In Combat - Cast Bite (guess)');
-- Araga: as 976 Kurzen War Tiger
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(14222,0,0,0,100,2300,2700,9700,12700,11,51772,2,'Araga - In Combat - Cast Claw (guess)');
-- Creepthess: as 574 Naraxis
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(14279,0,0,0,100,4700,20500,60200,134800,11,3542,2,'Creepthess - In Combat - Cast Naraxis Web (guess)'),
(14279,0,1,0,100,11500,15000,124800,146300,11,3583,2,'Creepthess - In Combat - Cast Deadly Poison (guess)');
-- Scargil: as 7015 Flagglemurk the Cruel
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(14276,0,0,9,100,0,5,7000,10000,11,11976,2,'Scargil - Within Range - Cast Strike (guess)'),
(14276,0,1,0,100,8000,12000,9000,12000,11,11428,2,'Scargil - In Combat - Cast Knockdown (guess)');
-- Blackrock Drake Rider: as 43533 Blackrock Drake Rider
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(43787,0,0,0,100,4000,7000,10000,19000,11,79880,2,'Blackrock Drake Rider - In Combat - Cast Slow (guess)'),
(43787,0,1,9,100,0,10,15000,25000,11,22938,1,'Blackrock Drake Rider - Within Range - Cast Arcane Explosion (guess)');
-- Chitter: as 505 Greater Tarantula
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(52146,0,0,0,100,1000,13500,10000,18100,11,744,2,'Chitter - In Combat - Cast Poison (guess)');
-- Blackrock Battle Worg: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(43340,0,0,0,100,3000,6000,10000,15000,11,117844,2,'Blackrock Battle Worg - In Combat - Cast Savage Bite (guess)');
-- Modan Monster: as 12123 Reef Shark
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(33497,0,0,0,100,2000,4500,12000,15000,11,12787,1,'Modan Monster - In Combat - Cast Thrash (guess)');
-- Stonearm: as 7015 Flagglemurk the Cruel
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(5837,0,0,9,100,0,5,7000,10000,11,11976,2,'Stonearm - Within Range - Cast Strike (guess)'),
(5837,0,1,0,100,8000,12000,9000,12000,11,11428,2,'Stonearm - In Combat - Cast Knockdown (guess)');
-- Eldinarcus: as 15637 Withered Green Keeper
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(16854,0,0,0,100,10200,11900,14100,25800,11,13584,2,'Eldinarcus - In Combat - Cast Strike (guess)');
-- Agal: as 5808 Warlord Kolkanis
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(2162,0,0,0,100,1000,6000,8000,20000,11,12555,2,'Agal - In Combat - Cast Pummel (guess)'),
(2162,0,1,0,100,8000,25000,21000,44000,11,8078,2,'Agal - In Combat - Cast Thunderclap (guess)');
-- Blackmoss the Fetid: as 2025 Timberling Bark Ripper
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(3535,0,0,0,50,4000,4000,46000,46000,11,6016,2,'Blackmoss the Fetid - In Combat - Cast Pierce Armor (guess)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (31221,32770,30989,31163,30697,32772,32771,28242,30502,28243,28207,28211,29935,29934,27268,23146,22325,32386,18886,21961,22385,18885,20772,15591,38346,6499,9602,8924,3581,42044,14490,40958,35453,36413,36068,5185,14222,14279,14276,43787,52146,43340,33497,5837,16854,2162,3535);

UPDATE `creature_template` SET `lootid`=31787 WHERE `entry`=30989 AND `lootid`=0; -- Halof the Deathbringer: guess, as 31787 Citadel Watcher
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=28242 AND `lootid`=0; -- Risen Reaver: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=30502 AND `lootid`=0; -- Iron Behemoth: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=28207 AND `lootid`=0; -- Cerberon: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=28211 AND `lootid`=0; -- Glonn: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=29451 WHERE `entry`=29935 AND `lootid`=0; -- Acolyte of Pain: guess, as 29451 Vargul Slayer
UPDATE `creature_template` SET `lootid`=27285 WHERE `entry`=29934 AND `lootid`=0; -- Acolyte of Agony: guess, as 27285 Reconstructed Frost Wyrm
UPDATE `creature_template` SET `lootid`=27285 WHERE `entry`=27268 AND `lootid`=0; -- Risen Gryphon Rider: guess, as 27285 Reconstructed Frost Wyrm
UPDATE `creature_template` SET `lootid`=21717 WHERE `entry`=23146 AND `lootid`=0; -- Dragonmaw Enforcer: guess, as 21717 Dragonmaw Wrangler
UPDATE `creature_template` SET `lootid`=21808 WHERE `entry`=21961 AND `lootid`=0; -- Cataclysm Overseer: guess, as 21808 Illidari Overseer
UPDATE `creature_template` SET `lootid`=21808 WHERE `entry`=22385 AND `lootid`=0; -- Terrordar the Tormentor: guess, as 21808 Illidari Overseer
UPDATE `creature_template` SET `lootid`=43535 WHERE `entry`=43787 AND `lootid`=0; -- Blackrock Drake Rider: guess, as 43535 Blackrock Warden
UPDATE `creature_template` SET `lootid`=51972 WHERE `entry`=33497 AND `lootid`=0; -- Modan Monster: guess, as 51972 Black Bear
UPDATE `creature_template` SET `lootid`=29753 WHERE `entry`=24770 AND `lootid`=0; -- Nexus Watcher: guess, as 29753 Stormpeak Wyrm
UPDATE `creature_template` SET `lootid`=29753 WHERE `entry`=32534 AND `lootid`=0; -- Scalesworn Elite: guess, as 29753 Stormpeak Wyrm
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=27951 AND `lootid`=0; -- Admiral Barean Westwind: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=31030 AND `lootid`=0; -- Balargarde Elite: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=31815 AND `lootid`=0; -- Bone Giant: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=32479 AND `lootid`=0; -- Bone Guard: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=32299 AND `lootid`=0; -- Bone Sentinel: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=34127 AND `lootid`=0; -- Boneguard Commander: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=33429 AND `lootid`=0; -- Boneguard Lieutenant: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=33550 AND `lootid`=0; -- Boneguard Scout: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=29794 WHERE `entry`=33695 AND `lootid`=0; -- Cultist Bombardier: guess, as 29794 Sirana Iceshriek
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=29621 AND `lootid`=0; -- Grand Admiral Westwind: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=30987 AND `lootid`=0; -- Hideous Plaguebringer: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=29753 WHERE `entry`=30330 AND `lootid`=0; -- Jotunheim Proto-Drake: guess, as 29753 Stormpeak Wyrm
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=28212 AND `lootid`=0; -- Bythius the Flesh-Shaper: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=31787 WHERE `entry`=28208 AND `lootid`=0; -- Hailscorn: guess, as 31787 Citadel Watcher
UPDATE `creature_template` SET `lootid`=31787 WHERE `entry`=28103 AND `lootid`=0; -- Urgreth of the Thousand Tombs: guess, as 31787 Citadel Watcher
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=30064 AND `lootid`=0; -- Iron Behemoth: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=24812 WHERE `entry`=30300 AND `lootid`=0; -- Iron Colossus: guess, as 24812 Storm Giant
UPDATE `creature_template` SET `lootid`=24812 WHERE `entry`=29984 AND `lootid`=0; -- Iron Sentinel: guess, as 24812 Storm Giant
UPDATE `creature_template` SET `lootid`=28835 WHERE `entry`=30063 AND `lootid`=0; -- Stormforged Decimator: guess, as 28835 Stormforged Construct
UPDATE `creature_template` SET `lootid`=29753 WHERE `entry`=30275 AND `lootid`=0; -- Wild Wyrm: guess, as 29753 Stormpeak Wyrm
UPDATE `creature_template` SET `lootid`=31787 WHERE `entry`=30986 AND `lootid`=0; -- Reanimated Captain: guess, as 31787 Citadel Watcher
UPDATE `creature_template` SET `lootid`=29451 WHERE `entry`=29887 AND `lootid`=0; -- Vargul Doombringer: guess, as 29451 Vargul Slayer
UPDATE `creature_template` SET `lootid`=26734 WHERE `entry`=27608 AND `lootid`=0; -- Azure Dragon: guess, as 26734 Azure Enforcer
UPDATE `creature_template` SET `lootid`=27285 WHERE `entry`=27531 AND `lootid`=0; -- Frigid Abomination Attacker: guess, as 27285 Reconstructed Frost Wyrm
UPDATE `creature_template` SET `lootid`=26734 WHERE `entry`=27682 AND `lootid`=0; -- Azure Drake: guess, as 26734 Azure Enforcer
UPDATE `creature_template` SET `lootid`=22304 WHERE `entry`=19397 AND `lootid`=0; -- Mo'arg Overseer: guess, as 22304 Mo'arg Extractor
UPDATE `creature_template` SET `lootid`=20557 WHERE `entry`=19005 AND `lootid`=0; -- Wrath Master: guess, as 20557 Wrath Hound
UPDATE `creature_template` SET `lootid`=22289 WHERE `entry`=25031 AND `lootid`=0; -- Pit Overlord: guess, as 22289 Darkflame Infernal
UPDATE `creature_template` SET `lootid`=23022 WHERE `entry`=19797 AND `lootid`=0; -- Illidari Highlord: guess, as 23022 Gordunni Soulreaper
UPDATE `creature_template` SET `lootid`=21520 WHERE `entry`=22988 AND `lootid`=0; -- Illidari Shadowlord: guess, as 21520 Illidari Jailor
UPDATE `creature_template` SET `lootid`=23386 WHERE `entry`=18944 AND `lootid`=0; -- Fel Soldier: guess, as 23386 Gan'arg Analyzer
UPDATE `creature_template` SET `lootid`=23386 WHERE `entry`=19398 AND `lootid`=0; -- Gan'arg Peon: guess, as 23386 Gan'arg Analyzer
UPDATE `creature_template` SET `lootid`=23386 WHERE `entry`=25033 AND `lootid`=0; -- Eredar Sorcerer: guess, as 23386 Gan'arg Analyzer
UPDATE `creature_template` SET `lootid`=21808 WHERE `entry`=22857 AND `lootid`=0; -- Illidari Ravager: guess, as 21808 Illidari Overseer
UPDATE `creature_template` SET `lootid`=23022 WHERE `entry`=21639 AND `lootid`=0; -- Illidari Slayer: guess, as 23022 Gordunni Soulreaper
UPDATE `creature_template` SET `lootid`=21520 WHERE `entry`=22075 AND `lootid`=0; -- Illidari Soldier: guess, as 21520 Illidari Jailor
UPDATE `creature_template` SET `lootid`=22822 WHERE `entry`=22061 AND `lootid`=0; -- Shadowmoon Soulstealer: guess, as 22822 Ethereum Nullifier
UPDATE `creature_template` SET `lootid`=20334 WHERE `entry`=21975 AND `lootid`=0; -- Bladespire Sober Defender: guess, as 20334 Bladespire Cook
UPDATE `creature_template` SET `lootid`=49565 WHERE `entry`=38305 AND `lootid`=0; -- Gorishi Fledgling Colossus: guess, as 49565 Snowfrolic Fox
UPDATE `creature_template` SET `lootid`=35454 WHERE `entry`=36441 AND `lootid`=0; -- Doomguard Defender: guess, as 35454 Doomguard Invader
UPDATE `creature_template` SET `lootid`=42610 WHERE `entry`=42872 AND `lootid`=0; -- Gurubashi Crusher: guess, as 42610 Thornar Thunderclash
UPDATE `creature_template` SET `lootid`=46263 WHERE `entry`=34314 AND `lootid`=0; -- Lava Rager: guess, as 46263 Slag Fury
UPDATE `creature_template` SET `lootid`=43535 WHERE `entry`=43533 AND `lootid`=0; -- Blackrock Drake Rider: guess, as 43535 Blackrock Warden
UPDATE `creature_template` SET `lootid`=34399 WHERE `entry`=34282 AND `lootid`=0; -- Twilight Rider: guess, as 34399 Nightmare Spawn
UPDATE `creature_template` SET `lootid`=45535 WHERE `entry`=42656 AND `lootid`=0; -- Mercenary: guess, as 45535 Worgen Rusher
UPDATE `creature_template` SET `lootid`=47003 WHERE `entry`=44367 AND `lootid`=0; -- Forest Ettin: guess, as 47003 Bolgaff
UPDATE `creature_template` SET `lootid`=31787 WHERE `entry`=33687 AND `lootid`=0; -- Chillmaw: guess, as 31787 Citadel Watcher
UPDATE `creature_template` SET `lootid`=29794 WHERE `entry`=29542 AND `lootid`=0; -- Archbishop Landgren: guess, as 29794 Sirana Iceshriek
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=31271 AND `lootid`=0; -- Carnage: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=31787 WHERE `entry`=30992 AND `lootid`=0; -- Doctor Sabnok: guess, as 31787 Citadel Watcher
UPDATE `creature_template` SET `lootid`=32771 WHERE `entry`=31222 AND `lootid`=0; -- Khit'rix the Dark Master: guess, as 32771 Stitched Brute
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=31242 AND `lootid`=0; -- Sigrid Iceborn: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=30848 WHERE `entry`=30376 AND `lootid`=0; -- Halefnir the Windborn: guess, as 30848 Whispering Wind
UPDATE `creature_template` SET `lootid`=40838 WHERE `entry`=30142 AND `lootid`=0; -- The Iron Watcher: guess, as 40838 Dark Iron Laborer
UPDATE `creature_template` SET `lootid`=31787 WHERE `entry`=29872 AND `lootid`=0; -- Algar the Chosen: guess, as 31787 Citadel Watcher
UPDATE `creature_template` SET `lootid`=29236 WHERE `entry`=30022 AND `lootid`=0; -- Vladof the Butcher: guess, as 29236 Gundrak Brute
UPDATE `creature_template` SET `lootid`=29451 WHERE `entry`=29821 AND `lootid`=0; -- Prince Navarius: guess, as 29451 Vargul Slayer
UPDATE `creature_template` SET `lootid`=27285 WHERE `entry`=25453 AND `lootid`=0; -- Ith'rix the Harvester: guess, as 27285 Reconstructed Frost Wyrm
UPDATE `creature_template` SET `lootid`=26734 WHERE `entry`=32352 AND `lootid`=0; -- Infinite Timerender: guess, as 26734 Azure Enforcer
UPDATE `creature_template` SET `lootid`=26456 WHERE `entry`=27377 AND `lootid`=0; -- Thane Torvald Eriksson: guess, as 26456 Winter's Sister
UPDATE `creature_template` SET `lootid`=21808 WHERE `entry`=18945 AND `lootid`=0; -- Pit Commander: guess, as 21808 Illidari Overseer
UPDATE `creature_template` SET `lootid`=20334 WHERE `entry`=20555 AND `lootid`=0; -- Goc: guess, as 20334 Bladespire Cook
UPDATE `creature_template` SET `lootid`=21907 WHERE `entry`=18197 AND `lootid`=0; -- Elder Kuruti: guess, as 21907 Cabal Initiate
UPDATE `creature_template` SET `lootid`=7031 WHERE `entry`=47462 AND `lootid`=0; -- Archduke Calcinder: guess, as 7031 Obsidian Elemental
UPDATE `creature_template` SET `lootid`=35454 WHERE `entry`=36442 AND `lootid`=0; -- Agogridon: guess, as 35454 Doomguard Invader
UPDATE `creature_template` SET `lootid`=38884 WHERE `entry`=38941 AND `lootid`=0; -- Three-Tooth: guess, as 38884 Deviate Thornweaver
UPDATE `creature_template` SET `lootid`=41993 WHERE `entry`=34295 AND `lootid`=0; -- Lord Magmathar: guess, as 41993 Raging Earth Elemental
UPDATE `creature_template` SET `lootid`=52196 WHERE `entry`=36822 AND `lootid`=0; -- Lord Kassarus: guess, as 52196 Burning Blade Bruiser

UPDATE `creature_template` SET `mingold`=199,`maxgold`=265 WHERE `entry`=23146 AND `maxgold`=0; -- Dragonmaw Enforcer: guess, as 21717 Dragonmaw Wrangler
UPDATE `creature_template` SET `mingold`=105,`maxgold`=105 WHERE `entry`=43787 AND `maxgold`=0; -- Blackrock Drake Rider: guess, as 43535 Blackrock Warden
UPDATE `creature_template` SET `mingold`=2264,`maxgold`=2264 WHERE `entry`=33695 AND `maxgold`=0; -- Cultist Bombardier: guess, as 29794 Sirana Iceshriek
UPDATE `creature_template` SET `mingold`=3500,`maxgold`=5600 WHERE `entry`=19797 AND `maxgold`=0; -- Illidari Highlord: guess, as 23022 Gordunni Soulreaper
UPDATE `creature_template` SET `mingold`=3500,`maxgold`=5600 WHERE `entry`=21639 AND `maxgold`=0; -- Illidari Slayer: guess, as 23022 Gordunni Soulreaper
UPDATE `creature_template` SET `mingold`=1000,`maxgold`=1500 WHERE `entry`=22061 AND `maxgold`=0; -- Shadowmoon Soulstealer: guess, as 22822 Ethereum Nullifier
UPDATE `creature_template` SET `mingold`=184,`maxgold`=245 WHERE `entry`=21975 AND `maxgold`=0; -- Bladespire Sober Defender: guess, as 20334 Bladespire Cook
UPDATE `creature_template` SET `mingold`=126,`maxgold`=126 WHERE `entry`=42872 AND `maxgold`=0; -- Gurubashi Crusher: guess, as 42610 Thornar Thunderclash
UPDATE `creature_template` SET `mingold`=105,`maxgold`=105 WHERE `entry`=43533 AND `maxgold`=0; -- Blackrock Drake Rider: guess, as 43535 Blackrock Warden
UPDATE `creature_template` SET `mingold`=30,`maxgold`=30 WHERE `entry`=34282 AND `maxgold`=0; -- Twilight Rider: guess, as 34399 Nightmare Spawn
UPDATE `creature_template` SET `mingold`=54,`maxgold`=54 WHERE `entry`=42656 AND `maxgold`=0; -- Mercenary: guess, as 45535 Worgen Rusher
UPDATE `creature_template` SET `mingold`=51,`maxgold`=51 WHERE `entry`=44367 AND `maxgold`=0; -- Forest Ettin: guess, as 47003 Bolgaff
UPDATE `creature_template` SET `mingold`=2264,`maxgold`=2264 WHERE `entry`=29542 AND `maxgold`=0; -- Archbishop Landgren: guess, as 29794 Sirana Iceshriek
UPDATE `creature_template` SET `mingold`=2225,`maxgold`=2225 WHERE `entry`=30142 AND `maxgold`=0; -- The Iron Watcher: guess, as 40838 Dark Iron Laborer
UPDATE `creature_template` SET `mingold`=1437,`maxgold`=2395 WHERE `entry`=30022 AND `maxgold`=0; -- Vladof the Butcher: guess, as 29236 Gundrak Brute
UPDATE `creature_template` SET `mingold`=1155,`maxgold`=1925 WHERE `entry`=27377 AND `maxgold`=0; -- Thane Torvald Eriksson: guess, as 26456 Winter's Sister
UPDATE `creature_template` SET `mingold`=145,`maxgold`=195 WHERE `entry`=18197 AND `maxgold`=0; -- Elder Kuruti: guess, as 21907 Cabal Initiate
UPDATE `creature_template` SET `mingold`=123,`maxgold`=123 WHERE `entry`=38941 AND `maxgold`=0; -- Three-Tooth: guess, as 38884 Deviate Thornweaver
UPDATE `creature_template` SET `mingold`=13,`maxgold`=13 WHERE `entry`=36822 AND `maxgold`=0; -- Lord Kassarus: guess, as 52196 Burning Blade Bruiser

-- ===== #941 Older dungeons and raids =====

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `comment` LIKE '%(guess)' AND `entryorguid` IN (16056,16419,16057,36877,45620,45672,30288,28558,29078,21260,17461,24777,28194,18521,15934,15327,15622,10762,10742,5186,59299,59302,58898,58783,3869,5912,3637);
-- Diseased Maggot: as 16037 Plagued Bat
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(16056,0,0,0,100,3000,6000,9000,13000,11,30113,2,'Diseased Maggot - In Combat - Cast Putrid Bite (guess)');
-- Ghost of Naxxramas: Shadow Bolt, as 27018
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(16419,0,0,0,100,2000,3000,2000,3000,11,53086,2,'Ghost of Naxxramas - In Combat - Cast Shadow Bolt (guess)');
-- Rotting Maggot: as 16037 Plagued Bat
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(16057,0,0,0,100,3000,6000,9000,13000,11,30113,2,'Rotting Maggot - In Combat - Cast Putrid Bite (guess)');
-- Wrathbone Skeleton: as 36830 Wrathbone Laborer
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(36877,0,0,0,100,8000,9000,9000,10000,11,70278,2,'Wrathbone Skeleton - In Combat - Cast Puncture Wound (guess)');
-- Naz'jar Soldier: as 40584 Naz'jar Invader
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(45620,0,0,0,100,2000,4000,8000,12000,11,76807,2,'Naz\'jar Soldier - In Combat - Cast Lacerate (guess)'),
(45620,0,1,0,100,3000,6000,15000,20000,11,76790,1,'Naz\'jar Soldier - In Combat - Cast Bubble Shield (guess)');
-- Naz'jar Soldier: as 40584 Naz'jar Invader
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(45672,0,0,0,100,2000,4000,8000,12000,11,76807,2,'Naz\'jar Soldier - In Combat - Cast Lacerate (guess)'),
(45672,0,1,0,100,3000,6000,15000,20000,11,76790,1,'Naz\'jar Soldier - In Combat - Cast Bubble Shield (guess)');
-- Ahn'kahar Channeler: Shadow Bolt, as 27018
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(30288,0,0,0,100,2000,3000,2000,3000,11,53086,2,'Ahn\'kahar Channeler - In Combat - Cast Shadow Bolt (guess)');
-- High Abbot Landgren: Shadow Bolt, as 27018
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(28558,0,0,0,100,2000,3000,2000,3000,11,53086,2,'High Abbot Landgren - In Combat - Cast Shadow Bolt (guess)');
-- High Abbot Landgren: Shadow Bolt, as 27018
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(29078,0,0,0,100,2000,3000,2000,3000,11,53086,2,'High Abbot Landgren - In Combat - Cast Shadow Bolt (guess)');
-- Purified Water Elemental: as 21428 Corrupted Water Elemental
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(21260,0,0,0,100,0,0,3400,4700,11,9672,2,'Purified Water Elemental - In Combat - Cast Frostbolt (guess)');
-- Shattered Hand Blood Guard: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(17461,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Shattered Hand Blood Guard - In Combat - Cast Cleave (guess)');
-- Sunblade Sentinel: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(24777,0,0,0,100,3000,6000,10000,15000,11,91335,2,'Sunblade Sentinel - In Combat - Cast Slam (guess)');
-- Prince Tenris Mirkblood: Shadow Bolt, as 27018
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(28194,0,0,0,100,2000,3000,2000,3000,11,53086,2,'Prince Tenris Mirkblood - In Combat - Cast Shadow Bolt (guess)');
-- Raging Skeleton: as 18700 Reanimated Bones
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(18521,0,0,0,100,1000,4000,9000,12000,11,13444,2,'Raging Skeleton - In Combat - Cast Sunder Armor (guess)'),
(18521,0,1,0,100,3000,5000,7000,8000,11,13584,2,'Raging Skeleton - In Combat - Cast Strike (guess)');
-- Hive'Zara Hornet: as 15336 Hive'Zara Tail Lasher
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(15934,0,0,0,100,3000,7000,8000,12000,11,25645,2,'Hive\'Zara Hornet - In Combat - Cast Poison (guess)');
-- Hive'Zara Stinger: as 15336 Hive'Zara Tail Lasher
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(15327,0,0,0,100,3000,7000,8000,12000,11,25645,2,'Hive\'Zara Stinger - In Combat - Cast Poison (guess)');
-- Vekniss Borer: as 15233 Vekniss Guardian
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(15622,0,0,0,100,500,500,5000,5000,11,26025,2,'Vekniss Borer - In Combat - Cast Impale (guess)');
-- Blackhand Thug: as 10319 Blackhand Iron Guard
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(10762,0,0,0,100,5000,22800,6600,18200,11,15655,2,'Blackhand Thug - In Combat - Cast Shield Slam (guess)');
-- Blackhand Dragon Handler: as 10319 Blackhand Iron Guard
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(10742,0,0,0,100,5000,22800,6600,18200,11,15655,2,'Blackhand Dragon Handler - In Combat - Cast Shield Slam (guess)');
-- Basking Shark: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(5186,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Basking Shark - In Combat - Cast Bite (guess)');
-- Scarlet Guardian: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(59299,0,0,0,100,3000,6000,10000,15000,11,126365,2,'Scarlet Guardian - In Combat - Cast Cleave (guess)');
-- Sergeant Verdone: as 42050 General Grebo
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(59302,0,0,9,100,0,5,12000,14000,11,15496,2,'Sergeant Verdone - Within Range - Cast Cleave (guess)'),
(59302,0,1,0,100,5000,9000,15000,25000,11,78828,1,'Sergeant Verdone - In Combat - Cast Bladestorm (guess)'),
(59302,0,2,0,100,2000,4500,19000,20000,11,81378,2,'Sergeant Verdone - In Combat - Cast Jump Strike (guess)');
-- Vigilant Watchman: as 4281 Scarlet Scout
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(58898,0,0,0,100,1700,2300,6800,7900,11,6660,2,'Vigilant Watchman - In Combat - Cast Shoot (guess)');
-- Scarlet Initiate: as 1507 Scarlet Initiate
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(58783,0,0,0,100,3000,6000,10000,15000,11,20793,2,'Scarlet Initiate - In Combat - Cast Fireball (guess)');
-- Lesser Gargoyle: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(3869,0,0,0,100,3000,6000,10000,15000,11,115083,2,'Lesser Gargoyle - In Combat - Cast Ferocious Claw (guess)');
-- Deviate Faerie Dragon: fitting spell
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(5912,0,0,0,100,3000,6000,10000,15000,11,131103,2,'Deviate Faerie Dragon - In Combat - Cast Bite (guess)');
-- Deviate Guardian: as 5756 Deviate Venomwing
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
VALUES
(3637,0,0,0,100,10000,10000,8000,10049,11,7951,2,'Deviate Guardian - In Combat - Cast Toxic Spit (guess)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `AIName`='' AND `ScriptName`='' AND `entry` IN (16056,16419,16057,36877,45620,45672,30288,28558,29078,21260,17461,24777,28194,18521,15934,15327,15622,10762,10742,5186,59299,59302,58898,58783,3869,5912,3637);

UPDATE `creature_template` SET `lootid`=36881 WHERE `entry`=36877 AND `lootid`=0; -- Wrathbone Skeleton: guess, as 36881 Skeletal Slave
UPDATE `creature_template` SET `lootid`=40584 WHERE `entry`=45620 AND `lootid`=0; -- Naz'jar Soldier: guess, as 40584 Naz'jar Invader
UPDATE `creature_template` SET `lootid`=40584 WHERE `entry`=45672 AND `lootid`=0; -- Naz'jar Soldier: guess, as 40584 Naz'jar Invader
UPDATE `creature_template` SET `lootid`=15233 WHERE `entry`=15622 AND `lootid`=0; -- Vekniss Borer: guess, as 15233 Vekniss Guardian
UPDATE `creature_template` SET `lootid`=59240 WHERE `entry`=59299 AND `lootid`=0; -- Scarlet Guardian: guess, as 59240 Scarlet Hall Guardian
UPDATE `creature_template` SET `lootid`=58898 WHERE `entry`=59302 AND `lootid`=0; -- Sergeant Verdone: guess, as 58898 Vigilant Watchman
UPDATE `creature_template` SET `lootid`=43586 WHERE `entry`=43954 AND `lootid`=0; -- Fungal Terror: guess, as 43586 Opal Stonethrower
UPDATE `creature_template` SET `lootid`=45915 WHERE `entry`=45704 AND `lootid`=0; -- Lurking Tempest: guess, as 45915 Armored Mistral
UPDATE `creature_template` SET `lootid`=42210 WHERE `entry`=34234 AND `lootid`=0; -- Runeforged Sentry: guess, as 42210 Compelled Elemental
UPDATE `creature_template` SET `lootid`=42210 WHERE `entry`=38482 AND `lootid`=0; -- Frost Warder: guess, as 42210 Compelled Elemental
UPDATE `creature_template` SET `lootid`=40838 WHERE `entry`=16156 AND `lootid`=0; -- Dark Touched Warrior: guess, as 40838 Dark Iron Laborer
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=37132 AND `lootid`=0; -- Ymirjar Battle-Maiden: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=37127 AND `lootid`=0; -- Ymirjar Frostbinder: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=37134 AND `lootid`=0; -- Ymirjar Huntress: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=30469 WHERE `entry`=37133 AND `lootid`=0; -- Ymirjar Warlord: guess, as 30469 Tracker Val'zij
UPDATE `creature_template` SET `lootid`=36881 WHERE `entry`=36841 AND `lootid`=0; -- Fallen Warrior: guess, as 36881 Skeletal Slave
UPDATE `creature_template` SET `lootid`=36881 WHERE `entry`=37728 AND `lootid`=0; -- Wrathbone Sorcerer: guess, as 36881 Skeletal Slave
UPDATE `creature_template` SET `lootid`=27635 WHERE `entry`=27638 AND `lootid`=0; -- Azure Ring Guardian: guess, as 27635 Azure Spellbinder
UPDATE `creature_template` SET `lootid`=27633 WHERE `entry`=28276 AND `lootid`=0; -- Greater Ley-Whelp: guess, as 27633 Azure Inquisitor
UPDATE `creature_template` SET `lootid`=27641 WHERE `entry`=34192 AND `lootid`=0; -- Boomer XP-500: guess, as 27641 Centrifuge Construct
UPDATE `creature_template` SET `lootid`=27641 WHERE `entry`=34184 AND `lootid`=0; -- Clockwork Mechanic: guess, as 27641 Centrifuge Construct
UPDATE `creature_template` SET `lootid`=30329 WHERE `entry`=30418 AND `lootid`=0; -- Bound Air Elemental: guess, as 30329 Savage Cave Beast
UPDATE `creature_template` SET `lootid`=30329 WHERE `entry`=30416 AND `lootid`=0; -- Bound Fire Elemental: guess, as 30329 Savage Cave Beast
UPDATE `creature_template` SET `lootid`=30329 WHERE `entry`=30419 AND `lootid`=0; -- Bound Water Elemental: guess, as 30329 Savage Cave Beast
UPDATE `creature_template` SET `lootid`=17803 WHERE `entry`=18829 AND `lootid`=0; -- Hellfire Warder: guess, as 17803 Coilfang Oracle
UPDATE `creature_template` SET `lootid`=17803 WHERE `entry`=25373 AND `lootid`=0; -- Shadowsword Soulbinder: guess, as 17803 Coilfang Oracle
UPDATE `creature_template` SET `lootid`=21263 WHERE `entry`=21873 AND `lootid`=0; -- Coilfang Guardian: guess, as 21263 Greyheart Technician
UPDATE `creature_template` SET `lootid`=24633 WHERE `entry`=24217 AND `lootid`=0; -- Amani Bear Mount: guess, as 24633 Rabid Brown Bear
UPDATE `creature_template` SET `lootid`=17731 WHERE `entry`=21128 AND `lootid`=0; -- Coilfang Ray: guess, as 17731 Fen Ray
UPDATE `creature_template` SET `lootid`=16115 WHERE `entry`=12458 AND `lootid`=0; -- Blackwing Taskmaster: guess, as 16115 Crusade Commander Eligor Dawnbringer
UPDATE `creature_template` SET `lootid`=12101 WHERE `entry`=12265 AND `lootid`=0; -- Lava Spawn: guess, as 12101 Lava Surger
UPDATE `creature_template` SET `lootid`=59241 WHERE `entry`=59705 AND `lootid`=0; -- Scarlet Flamethrower: guess, as 59241 Scarlet Treasurer
UPDATE `creature_template` SET `lootid`=58876 WHERE `entry`=59309 AND `lootid`=0; -- Obedient Hound: guess, as 58876 Starving Hound
UPDATE `creature_template` SET `lootid`=61672 WHERE `entry`=61644 AND `lootid`=0; -- Dark Shaman Researcher: guess, as 61672 Dark Shaman Acolyte
UPDATE `creature_template` SET `lootid`=38845 WHERE `entry`=38855 AND `lootid`=0; -- Volcanoth: guess, as 38845 Child of Volcanoth
UPDATE `creature_template` SET `lootid`=35904 WHERE `entry`=36682 AND `lootid`=0; -- The Hammer: guess, as 35904 Jungle Cat

UPDATE `creature_template` SET `mingold`=12204,`maxgold`=12204 WHERE `entry`=45620 AND `maxgold`=0; -- Naz'jar Soldier: guess, as 40584 Naz'jar Invader
UPDATE `creature_template` SET `mingold`=12204,`maxgold`=12204 WHERE `entry`=45672 AND `maxgold`=0; -- Naz'jar Soldier: guess, as 40584 Naz'jar Invader
UPDATE `creature_template` SET `mingold`=9000,`maxgold`=9100 WHERE `entry`=59299 AND `maxgold`=0; -- Scarlet Guardian: guess, as 59240 Scarlet Hall Guardian
UPDATE `creature_template` SET `mingold`=7300,`maxgold`=7400 WHERE `entry`=59302 AND `maxgold`=0; -- Sergeant Verdone: guess, as 58898 Vigilant Watchman
UPDATE `creature_template` SET `mingold`=2225,`maxgold`=2225 WHERE `entry`=16156 AND `maxgold`=0; -- Dark Touched Warrior: guess, as 40838 Dark Iron Laborer
UPDATE `creature_template` SET `mingold`=839,`maxgold`=1100 WHERE `entry`=18829 AND `maxgold`=0; -- Hellfire Warder: guess, as 17803 Coilfang Oracle
UPDATE `creature_template` SET `mingold`=839,`maxgold`=1100 WHERE `entry`=25373 AND `maxgold`=0; -- Shadowsword Soulbinder: guess, as 17803 Coilfang Oracle
UPDATE `creature_template` SET `mingold`=3558,`maxgold`=18009 WHERE `entry`=21873 AND `maxgold`=0; -- Coilfang Guardian: guess, as 21263 Greyheart Technician
UPDATE `creature_template` SET `mingold`=30,`maxgold`=40 WHERE `entry`=61644 AND `maxgold`=0; -- Dark Shaman Researcher: guess, as 61672 Dark Shaman Acolyte
