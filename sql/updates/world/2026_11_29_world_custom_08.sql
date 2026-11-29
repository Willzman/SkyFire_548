-- Quest events ported from TrinityCore 3.3.5 (issue #333): Brann Bronzebeard, "Forging the Keystone" (13285),
-- and Thalorien Dawnseeker's Remains, "Thalorien Dawnseeker" (24535 / 24563). Texts and summon groups from TDB 3.3.5.

UPDATE `creature_template` SET `ScriptName` = 'npc_brann_bronzebeard_keystone' WHERE `entry` = 31810 AND `ScriptName` = '' AND `AIName` = '';
UPDATE `creature_template` SET `ScriptName` = 'npc_thalorien_dawnseeker' WHERE `entry` = 37552 AND `ScriptName` = '' AND `AIName` = '';

DELETE FROM `creature_text` WHERE `entry` IN (31810, 31814, 37205, 37542);
INSERT INTO `creature_text` (`entry`, `groupid`, `id`, `text`, `type`, `language`, `probability`, `emote`, `duration`, `sound`, `comment`) VALUES
(31810,0,0,'Right. Let\'s see if we can finish this keystone.',12,0,100,1,0,0,'Brann Bronzebeard'),
(31810,1,0,'The keystone is completed! We\'ve done it, $n!',12,0,100,5,0,0,'Brann Bronzebeard'),
(31810,2,0,'Who knows what secrets await within Ulduar\'s archives? I\'m off to discover them. Thank you again for your help, $n. Without it, I\'d still be searching for that key.',12,0,100,66,0,0,'Brann Bronzebeard'),
(31814,0,0,'Welcome, Brann Bronzebeard. I am all that remains of this temple\'s guardian.',12,0,100,0,0,0,'A Distant Voice'),
(31814,1,0,'You have proven yourself as an explorer and seeker of knowledge.',12,0,100,0,0,0,'A Distant Voice'),
(31814,2,0,'You have been a steadfast ally to the Earthen.',12,0,100,0,0,0,'A Distant Voice'),
(31814,3,0,'You and your companion have proven yourselves in combat and in the pursuit of the keystone.',12,0,100,0,0,0,'A Distant Voice'),
(31814,4,0,'Your motives are pure. The keystone\'s parts shall be reunited. Go to Ulduar and learn the answers to your questions, Brann Bronzebeard.',12,0,100,0,0,0,'A Distant Voice'),
(37205,0,0,'We must defend the Sunwell from the enemy at all costs.',12,0,100,1,0,16769,'Thalorien Dawnseeker'),
(37205,1,0,'I am ordering you to withdraw to the Sunwell proper to help prepare the defenses.',12,0,100,25,0,16770,'Thalorien Dawnseeker'),
(37205,2,0,'I will make my stand here and buy you as much time as I am able. Use it well and make our prince proud.',12,0,100,1,0,16771,'Thalorien Dawnseeker'),
(37205,3,0,'It has been a great honor to fight beside you in defense of our land and our people.',12,0,100,2,0,16772,'Thalorien Dawnseeker'),
(37205,4,0,'You, stranger... you are not one of my soldiers. Will you stay and stand with me to face the enemy?',12,0,100,0,0,16773,'Thalorien Dawnseeker'),
(37205,5,0,'Listen well, Scourge defilers. None of you will reach the Sunwell so long as I stand!',14,0,100,53,0,16774,'Thalorien Dawnseeker'),
(37205,6,0,'I... I wasn\'t meant to survive this attack.',12,0,100,6,0,16775,'Thalorien Dawnseeker'),
(37205,7,0,'Why has this happened? Why have you come here?',12,0,100,1,0,16776,'Thalorien Dawnseeker'),
(37205,8,0,'It\'s Quel\'Delar! You possess the sword!',12,0,100,6,0,16777,'Thalorien Dawnseeker'),
(37205,9,0,'I don\'t know how, but the blade has chosen you to be its new wielder. Take it with my blessing, and wield it against the Scourge as I once did.',12,0,100,0,0,16778,'Thalorien Dawnseeker'),
(37542,0,0,'You will fall as your lands and your city have before you. My lord will win a great victory here, and none will remember your name!',14,0,100,25,0,0,'Morlen Coldgrip'),
(37542,1,0,'Forward!',14,0,100,25,0,0,'Morlen Coldgrip'),
(37542,2,0,'Ghouls, slay this pathetic high elf!',14,0,100,25,0,0,'Morlen Coldgrip'),
(37542,3,0,'You will fall before the might of the Scourge. Crypt raiders, attack!',14,0,100,25,0,0,'Morlen Coldgrip'),
(37542,4,0,'I shall kill you myself!',14,0,100,0,0,0,'Morlen Coldgrip');

DELETE FROM `creature_summon_groups` WHERE `summonerId` = 37552 AND `summonerType` = 0;
INSERT INTO `creature_summon_groups` (`summonerId`, `summonerType`, `groupId`, `entry`, `position_x`, `position_y`, `position_z`, `orientation`, `summonType`, `summonTime`) VALUES
(37552,0,1,37211,11805.9,-7072.61,25.5466,2.42601,3,39000),
(37552,0,1,37211,11802.1,-7077.96,26.1719,2.46091,3,39000),
(37552,0,1,37211,11800.7,-7079.65,26.2917,2.46091,3,39000),
(37552,0,1,37211,11804.6,-7074.42,25.7205,2.44346,3,39000),
(37552,0,1,37211,11801.8,-7075.04,26.1235,2.42601,3,36000),
(37552,0,1,37211,11804.1,-7071.37,25.4553,2.42601,3,36000),
(37552,0,1,37211,11800.5,-7076.83,26.1235,2.44346,3,36000),
(37552,0,1,37211,11799.1,-7078.56,26.1235,2.53073,3,36000),
(37552,0,1,37211,11802.9,-7073.22,25.6455,2.42601,3,36000),
(37552,0,1,37211,11803.4,-7076.2,25.9427,2.49582,3,39000),
(37552,0,2,37538,11768.3,-7068.29,24.5111,6.26573,6,2000),
(37552,0,2,37538,11768,-7059.98,24.8718,6.24828,6,2000),
(37552,0,2,37538,11768.3,-7065.48,24.544,6.23082,6,2000),
(37552,0,2,37538,11768.2,-7057.22,25.0824,6.23082,6,2000),
(37552,0,2,37538,11768.1,-7062.75,24.6553,6.24828,6,2000),
(37552,0,3,37539,11763.4,-7071.17,24.9028,0.0523599,6,2000),
(37552,0,3,37539,11763.4,-7066.9,25.2604,0.0872665,6,2000),
(37552,0,3,37539,11763.6,-7054.38,25.7031,0.122173,6,2000),
(37552,0,3,37539,11763.3,-7062.83,25.1866,0.0174533,6,2000),
(37552,0,3,37539,11763.4,-7058.62,25.3385,0.0523599,6,2000),
(37552,0,4,37541,11758.3,-7062.78,25.1649,6.24828,6,2000),
(37552,0,4,37541,11757.5,-7056.01,26.015,6.24828,6,2000),
(37552,0,4,37541,11758.1,-7069.71,25.3242,6.24828,6,2000);
