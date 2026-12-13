-- Quest data where every other source (LoA/pandaria/Torghast, TrinityCore 4.4.2, Questie's MoP data)
-- agrees and the fork differed. Report: skyfire_port_plan/quest_verification.md

-- Quest givers
-- 14037 Spice Bread Stuffing: starter c34768 -> c34677
DELETE FROM `creature_queststarter` WHERE `id`=34768 AND `quest`=14037;
DELETE FROM `creature_queststarter` WHERE `id`=34677 AND `quest`=14037;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (34677,14037);
-- 32191 Ancient Guardians: starter - -> c67603
DELETE FROM `creature_queststarter` WHERE `id`=67603 AND `quest`=32191;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67603,32191);
-- 32192 Bloodlines: starter - -> c67581
DELETE FROM `creature_queststarter` WHERE `id`=67581 AND `quest`=32192;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67581,32192);
-- 32194 Bad Blood: starter - -> c67734
DELETE FROM `creature_queststarter` WHERE `id`=67734 AND `quest`=32194;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67734,32194);
-- 32242 Buried Secrets: starter - -> c67840
DELETE FROM `creature_queststarter` WHERE `id`=67840 AND `quest`=32242;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67840,32242);
-- 32243 The Source of Korune Power: starter - -> c67716
DELETE FROM `creature_queststarter` WHERE `id`=67716 AND `quest`=32243;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67716,32243);
-- 32244 The Korune: starter - -> c67603
DELETE FROM `creature_queststarter` WHERE `id`=67603 AND `quest`=32244;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67603,32244);
-- 32257 Voice of the Gods: starter - -> c67834
DELETE FROM `creature_queststarter` WHERE `id`=67834 AND `quest`=32257;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67834,32257);
-- 32316 Heart Of The Alliance: starter - -> c67948
DELETE FROM `creature_queststarter` WHERE `id`=67948 AND `quest`=32316;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67948,32316);
-- 32318 Regeneration Takes Time: starter - -> c67866
DELETE FROM `creature_queststarter` WHERE `id`=67866 AND `quest`=32318;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67866,32318);
-- 32319 Find Thrall!: starter - -> c68023
DELETE FROM `creature_queststarter` WHERE `id`=68023 AND `quest`=32319;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68023,32319);
-- 32332 The First Riddle: Mercy: starter - -> c68003
DELETE FROM `creature_queststarter` WHERE `id`=68003 AND `quest`=32332;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68003,32332);
-- 32333 The Second Riddle: Fellowship: starter - -> c68003
DELETE FROM `creature_queststarter` WHERE `id`=68003 AND `quest`=32333;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68003,32333);
-- 32334 The Third Riddle: Strength: starter - -> c68003
DELETE FROM `creature_queststarter` WHERE `id`=68003 AND `quest`=32334;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68003,32334);
-- 32352 A Gathering Storm: starter - -> c68287
DELETE FROM `creature_queststarter` WHERE `id`=68287 AND `quest`=32352;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68287,32352);
-- 32368 Memory Wine: starter - -> c68287
DELETE FROM `creature_queststarter` WHERE `id`=68287 AND `quest`=32368;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68287,32368);
-- 32371 Memory Wine: starter - -> c68375
DELETE FROM `creature_queststarter` WHERE `id`=68375 AND `quest`=32371;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68375,32371);
-- 32377 A Kor'kron In Our Midst: starter - -> c68375
DELETE FROM `creature_queststarter` WHERE `id`=68375 AND `quest`=32377;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68375,32377);
-- 32378 Clearing a Path: starter - -> c68370
DELETE FROM `creature_queststarter` WHERE `id`=68370 AND `quest`=32378;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68370,32378);
-- 32379 Legacy of the Korune: starter - -> c68370
DELETE FROM `creature_queststarter` WHERE `id`=68370 AND `quest`=32379;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68370,32379);
-- 32384 Trapping the Leader: starter - -> c68370
DELETE FROM `creature_queststarter` WHERE `id`=68370 AND `quest`=32384;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68370,32384);
-- 32394 The Divine Bell: starter - -> c67734
DELETE FROM `creature_queststarter` WHERE `id`=67734 AND `quest`=32394;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67734,32394);
-- 32399 Breath of Darkest Shadow: starter - -> c67844
DELETE FROM `creature_queststarter` WHERE `id`=67844 AND `quest`=32399;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (67844,32399);
-- 32401 Breath of Darkest Shadow: starter - -> c68939
DELETE FROM `creature_queststarter` WHERE `id`=68939 AND `quest`=32401;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68939,32401);
-- 32448 Ties with the Past: starter - -> c68287
DELETE FROM `creature_queststarter` WHERE `id`=68287 AND `quest`=32448;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (68287,32448);

-- Quest enders
-- 11732 Desecrate this Fire!: ender g187559 -> g187914
DELETE FROM `gameobject_questender` WHERE `id`=187559 AND `quest`=11732;
DELETE FROM `gameobject_questender` WHERE `id`=187914 AND `quest`=11732;
INSERT INTO `gameobject_questender` (`id`,`quest`) VALUES (187914,11732);
-- 11745 Desecrate this Fire!: ender g187564 -> g187928
DELETE FROM `gameobject_questender` WHERE `id`=187564 AND `quest`=11745;
DELETE FROM `gameobject_questender` WHERE `id`=187928 AND `quest`=11745;
INSERT INTO `gameobject_questender` (`id`,`quest`) VALUES (187928,11745);
-- 11749 Desecrate this Fire!: ender g187564 -> g187932
DELETE FROM `gameobject_questender` WHERE `id`=187564 AND `quest`=11749;
DELETE FROM `gameobject_questender` WHERE `id`=187932 AND `quest`=11749;
INSERT INTO `gameobject_questender` (`id`,`quest`) VALUES (187932,11749);
-- 11755 Desecrate this Fire!: ender g187559 -> g187938
DELETE FROM `gameobject_questender` WHERE `id`=187559 AND `quest`=11755;
DELETE FROM `gameobject_questender` WHERE `id`=187938 AND `quest`=11755;
INSERT INTO `gameobject_questender` (`id`,`quest`) VALUES (187938,11755);
-- 11766 Desecrate this Fire!: ender g187559 -> g187954
DELETE FROM `gameobject_questender` WHERE `id`=187559 AND `quest`=11766;
DELETE FROM `gameobject_questender` WHERE `id`=187954 AND `quest`=11766;
INSERT INTO `gameobject_questender` (`id`,`quest`) VALUES (187954,11766);
-- 11786 Desecrate this Fire!: ender g187559 -> g187974
DELETE FROM `gameobject_questender` WHERE `id`=187559 AND `quest`=11786;
DELETE FROM `gameobject_questender` WHERE `id`=187974 AND `quest`=11786;
INSERT INTO `gameobject_questender` (`id`,`quest`) VALUES (187974,11786);
-- 11821 Honor the Flame: ender c25937 -> c25903
DELETE FROM `creature_questender` WHERE `id`=25937 AND `quest`=11821;
DELETE FROM `creature_questender` WHERE `id`=25903 AND `quest`=11821;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (25903,11821);
-- 31014 Hellscream's Gift: ender c62092 -> c39605
DELETE FROM `creature_questender` WHERE `id`=62092 AND `quest`=31014;
DELETE FROM `creature_questender` WHERE `id`=39605 AND `quest`=31014;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (39605,31014);
-- 32190 To Mogujia: ender - -> c67581
DELETE FROM `creature_questender` WHERE `id`=67581 AND `quest`=32190;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (67581,32190);
-- 32251 Dagger in the Dark: ender - -> c67414
DELETE FROM `creature_questender` WHERE `id`=67414 AND `quest`=32251;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (67414,32251);
-- 32256 Rise Of An Empire: ender - -> c67840
DELETE FROM `creature_questender` WHERE `id`=67840 AND `quest`=32256;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (67840,32256);
-- 32284 Someone You Should See: ender - -> c67866
DELETE FROM `creature_questender` WHERE `id`=67866 AND `quest`=32284;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (67866,32284);
-- 32321 The Monkey King: ender - -> c68003
DELETE FROM `creature_questender` WHERE `id`=68003 AND `quest`=32321;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (68003,32321);
-- 32351 Echoes of Thunder: ender - -> c68287
DELETE FROM `creature_questender` WHERE `id`=68287 AND `quest`=32351;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (68287,32351);
-- 32363 The Kun-Lai Expedition: ender - -> c68287
DELETE FROM `creature_questender` WHERE `id`=68287 AND `quest`=32363;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (68287,32363);
-- 32376 To the Valley!: ender - -> c68370
DELETE FROM `creature_questender` WHERE `id`=68370 AND `quest`=32376;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (68370,32376);
-- 32398 The Bell Speaks: ender - -> c67844
DELETE FROM `creature_questender` WHERE `id`=67844 AND `quest`=32398;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (67844,32398);

-- Prerequisites
UPDATE `quest_template` SET `PrevQuestId`=25932 WHERE `Id`=314 AND `PrevQuestId`=0; -- Protecting the Herd
UPDATE `quest_template` SET `PrevQuestId`=486 WHERE `Id`=997 AND `PrevQuestId`=0; -- Denalan's Earth
UPDATE `quest_template` SET `PrevQuestId`=7491 WHERE `Id`=7493 AND `PrevQuestId`=0; -- The Journey Has Just Begun
UPDATE `quest_template` SET `PrevQuestId`=10903 WHERE `Id`=10919 AND `PrevQuestId`=0; -- Fei Fei's Treat
UPDATE `quest_template` SET `PrevQuestId`=11075 WHERE `Id`=11081 AND `PrevQuestId`=0; -- The Great Murkblood Revolt
UPDATE `quest_template` SET `PrevQuestId`=11084 WHERE `Id`=11089 AND `PrevQuestId`=0; -- The Soul Cannon of Reth'hedron
UPDATE `quest_template` SET `PrevQuestId`=11409 WHERE `Id`=12194 AND `PrevQuestId`=0; -- Say, There Wouldn't Happen to be a Souvenir This Year, Would There?
UPDATE `quest_template` SET `PrevQuestId`=12206 WHERE `Id`=12211 AND `PrevQuestId`=0; -- Let Them Not Rise!
UPDATE `quest_template` SET `PrevQuestId`=12209 WHERE `Id`=12214 AND `PrevQuestId`=0; -- Fresh Remounts
UPDATE `quest_template` SET `PrevQuestId`=12211 WHERE `Id`=12230 AND `PrevQuestId`=0; -- Stealing from the Siegesmiths
UPDATE `quest_template` SET `PrevQuestId`=12230 WHERE `Id`=12234 AND `PrevQuestId`=0; -- Need to Know
UPDATE `quest_template` SET `PrevQuestId`=12230 WHERE `Id`=12240 AND `PrevQuestId`=0; -- A Means to an End
UPDATE `quest_template` SET `PrevQuestId`=12598 WHERE `Id`=12606 AND `PrevQuestId`=0; -- Cocooned!
UPDATE `quest_template` SET `PrevQuestId`=12863 WHERE `Id`=12865 AND `PrevQuestId`=0; -- Loyal Companions
UPDATE `quest_template` SET `PrevQuestId`=12897 WHERE `Id`=12899 AND `PrevQuestId`=0; -- The Shadow Vault
UPDATE `quest_template` SET `PrevQuestId`=12880 WHERE `Id`=12973 AND `PrevQuestId`=0; -- The Brothers Bronzebeard
UPDATE `quest_template` SET `PrevQuestId`=13057 WHERE `Id`=13005 AND `PrevQuestId`=0; -- The Earthen Oath
UPDATE `quest_template` SET `PrevQuestId`=13057 WHERE `Id`=13035 AND `PrevQuestId`=0; -- Loken's Lackeys
UPDATE `quest_template` SET `PrevQuestId`=13277 WHERE `Id`=13278 AND `PrevQuestId`=0; -- Coprous the Defiled
UPDATE `quest_template` SET `PrevQuestId`=13341 WHERE `Id`=13284 AND `PrevQuestId`=0; -- Assault by Ground
UPDATE `quest_template` SET `PrevQuestId`=13287 WHERE `Id`=13288 AND `PrevQuestId`=0; -- That's Abominable!
UPDATE `quest_template` SET `PrevQuestId`=13288 WHERE `Id`=13289 AND `PrevQuestId`=0; -- That's Abominable!
UPDATE `quest_template` SET `PrevQuestId`=13287 WHERE `Id`=13294 AND `PrevQuestId`=0; -- Against the Giants
UPDATE `quest_template` SET `PrevQuestId`=13295 WHERE `Id`=13297 AND `PrevQuestId`=0; -- Neutralizing the Plague
UPDATE `quest_template` SET `PrevQuestId`=13294 WHERE `Id`=13298 AND `PrevQuestId`=0; -- Coprous the Defiled
UPDATE `quest_template` SET `PrevQuestId`=13341 WHERE `Id`=13309 AND `PrevQuestId`=0; -- Assault by Air
UPDATE `quest_template` SET `PrevQuestId`=13332 WHERE `Id`=13314 AND `PrevQuestId`=0; -- Get the Message
UPDATE `quest_template` SET `PrevQuestId`=13288 WHERE `Id`=13315 AND `PrevQuestId`=0; -- Sneak Preview
UPDATE `quest_template` SET `PrevQuestId`=13315 WHERE `Id`=13318 AND `PrevQuestId`=0; -- Drag and Drop
UPDATE `quest_template` SET `PrevQuestId`=13315 WHERE `Id`=13319 AND `PrevQuestId`=0; -- Chain of Command
UPDATE `quest_template` SET `PrevQuestId`=13315 WHERE `Id`=13320 AND `PrevQuestId`=0; -- Cannot Reproduce
UPDATE `quest_template` SET `PrevQuestId`=13321 WHERE `Id`=13322 AND `PrevQuestId`=0; -- Retest Now
UPDATE `quest_template` SET `PrevQuestId`=13318 WHERE `Id`=13323 AND `PrevQuestId`=0; -- Drag and Drop
UPDATE `quest_template` SET `PrevQuestId`=13345 WHERE `Id`=13332 AND `PrevQuestId`=0; -- Raise the Barricades
UPDATE `quest_template` SET `PrevQuestId`=13335 WHERE `Id`=13338 AND `PrevQuestId`=0; -- The Guardians of Corp'rethar
UPDATE `quest_template` SET `PrevQuestId`=13335 WHERE `Id`=13339 AND `PrevQuestId`=0; -- Shatter the Shards
UPDATE `quest_template` SET `PrevQuestId`=13318 WHERE `Id`=13342 AND `PrevQuestId`=0; -- Not a Bug
UPDATE `quest_template` SET `PrevQuestId`=13342 WHERE `Id`=13344 AND `PrevQuestId`=0; -- Not a Bug
UPDATE `quest_template` SET `PrevQuestId`=13318 WHERE `Id`=13345 AND `PrevQuestId`=0; -- Need More Info
UPDATE `quest_template` SET `PrevQuestId`=13346 WHERE `Id`=13350 AND `PrevQuestId`=0; -- No Rest For The Wicked
UPDATE `quest_template` SET `PrevQuestId`=13351 WHERE `Id`=13355 AND `PrevQuestId`=0; -- Cannot Reproduce
UPDATE `quest_template` SET `PrevQuestId`=13380 WHERE `Id`=13404 AND `PrevQuestId`=0; -- Static Shock Troops: the Bombardment
UPDATE `quest_template` SET `PrevQuestId`=489 WHERE `Id`=13946 AND `PrevQuestId`=0; -- Nature's Reprisal
UPDATE `quest_template` SET `PrevQuestId`=14126 WHERE `Id`=14239 AND `PrevQuestId`=0; -- Don't Go Into the Light!
UPDATE `quest_template` SET `PrevQuestId`=14375 WHERE `Id`=14313 AND `PrevQuestId`=0; -- Among Humans Again
UPDATE `quest_template` SET `PrevQuestId`=14466 WHERE `Id`=14467 AND `PrevQuestId`=0; -- Alas, Gilneas!
UPDATE `quest_template` SET `PrevQuestId`=20440 WHERE `Id`=24440 AND `PrevQuestId`=0; -- Winterhoof Cleansing
UPDATE `quest_template` SET `PrevQuestId`=3098 WHERE `Id`=24965 AND `PrevQuestId`=0; -- Frost Nova
UPDATE `quest_template` SET `PrevQuestId`=3097 WHERE `Id`=24966 AND `PrevQuestId`=0; -- Of Light and Shadows
UPDATE `quest_template` SET `PrevQuestId`=3096 WHERE `Id`=24967 AND `PrevQuestId`=0; -- Stab!
UPDATE `quest_template` SET `PrevQuestId`=3099 WHERE `Id`=24968 AND `PrevQuestId`=0; -- Dark Deeds
UPDATE `quest_template` SET `PrevQuestId`=3095 WHERE `Id`=24969 AND `PrevQuestId`=0; -- Charging into Battle
UPDATE `quest_template` SET `PrevQuestId`=24983 WHERE `Id`=24988 AND `PrevQuestId`=0; -- The Chill of Death
UPDATE `quest_template` SET `PrevQuestId`=24988 WHERE `Id`=24989 AND `PrevQuestId`=0; -- Return to the Magistrate
UPDATE `quest_template` SET `PrevQuestId`=24996 WHERE `Id`=24991 AND `PrevQuestId`=0; -- Garren's Haunt
UPDATE `quest_template` SET `PrevQuestId`=24994 WHERE `Id`=24999 AND `PrevQuestId`=0; -- Planting the Seed of Fear
UPDATE `quest_template` SET `PrevQuestId`=25003 WHERE `Id`=25004 AND `PrevQuestId`=0; -- The Mills Overrun
UPDATE `quest_template` SET `PrevQuestId`=25003 WHERE `Id`=25029 AND `PrevQuestId`=0; -- Deaths in the Family
UPDATE `quest_template` SET `PrevQuestId`=24976 WHERE `Id`=25038 AND `PrevQuestId`=0; -- Gordo's Task
UPDATE `quest_template` SET `PrevQuestId`=25191 WHERE `Id`=25197 AND `PrevQuestId`=0; -- The Admiral Won't Back Down
UPDATE `quest_template` SET `PrevQuestId`=25602 WHERE `Id`=25358 AND `PrevQuestId`=0; -- Nerve Tonic
UPDATE `quest_template` SET `PrevQuestId`=25475 WHERE `Id`=25476 AND `PrevQuestId`=0; -- Rescue OOX-22/FE!
UPDATE `quest_template` SET `PrevQuestId`=24927 WHERE `Id`=25534 AND `PrevQuestId`=0; -- Going Off-Task
UPDATE `quest_template` SET `PrevQuestId`=25922 WHERE `Id`=25535 AND `PrevQuestId`=0; -- A Powerful Need To Eat
UPDATE `quest_template` SET `PrevQuestId`=25922 WHERE `Id`=25536 AND `PrevQuestId`=0; -- Cold Welcome
UPDATE `quest_template` SET `PrevQuestId`=25760 WHERE `Id`=25619 AND `PrevQuestId`=0; -- Reoccupation
UPDATE `quest_template` SET `PrevQuestId`=25911 WHERE `Id`=25626 AND `PrevQuestId`=0; -- Visions of the Past: Rise from the Deep
UPDATE `quest_template` SET `PrevQuestId`=25626 WHERE `Id`=25629 AND `PrevQuestId`=0; -- Her Lady's Hand
UPDATE `quest_template` SET `PrevQuestId`=25602 WHERE `Id`=25651 AND `PrevQuestId`=0; -- Oh, the Insanity!
UPDATE `quest_template` SET `PrevQuestId`=25752 WHERE `Id`=25753 AND `PrevQuestId`=0; -- Fallen But Not Forgotten
UPDATE `quest_template` SET `PrevQuestId`=25839 WHERE `Id`=25840 AND `PrevQuestId`=0; -- Eliminate the Resistance
UPDATE `quest_template` SET `PrevQuestId`=25846 WHERE `Id`=25847 AND `PrevQuestId`=0; -- Grimtotem Supremacy
UPDATE `quest_template` SET `PrevQuestId`=25755 WHERE `Id`=25858 AND `PrevQuestId`=0; -- By Her Lady's Word
UPDATE `quest_template` SET `PrevQuestId`=25887 WHERE `Id`=25884 AND `PrevQuestId`=0; -- Come Hell or High Water
UPDATE `quest_template` SET `PrevQuestId`=25887 WHERE `Id`=25888 AND `PrevQuestId`=0; -- Decompression
UPDATE `quest_template` SET `PrevQuestId`=25626 WHERE `Id`=25896 AND `PrevQuestId`=0; -- Devout Assembly
UPDATE `quest_template` SET `PrevQuestId`=25932 WHERE `Id`=25905 AND `PrevQuestId`=0; -- Rams on the Lam
UPDATE `quest_template` SET `PrevQuestId`=25946 WHERE `Id`=25947 AND `PrevQuestId`=0; -- Finders, Keepers
UPDATE `quest_template` SET `PrevQuestId`=26112 WHERE `Id`=26118 AND `PrevQuestId`=0; -- Seize the Ambassador
UPDATE `quest_template` SET `PrevQuestId`=751 WHERE `Id`=26179 AND `PrevQuestId`=0; -- The Venture Co.
UPDATE `quest_template` SET `PrevQuestId`=751 WHERE `Id`=26180 AND `PrevQuestId`=0; -- Supervisor Fizsprocket
UPDATE `quest_template` SET `PrevQuestId`=26181 WHERE `Id`=26193 AND `PrevQuestId`=0; -- Defending the Rift
UPDATE `quest_template` SET `PrevQuestId`=26005 WHERE `Id`=26219 AND `PrevQuestId`=0; -- Full Circle
UPDATE `quest_template` SET `PrevQuestId`=25052 WHERE `Id`=26886 AND `PrevQuestId`=0; -- Going Off-Task
UPDATE `quest_template` SET `PrevQuestId`=25054 WHERE `Id`=26887 AND `PrevQuestId`=0; -- Filling Our Pockets
UPDATE `quest_template` SET `PrevQuestId`=27041 WHERE `Id`=27059 AND `PrevQuestId`=0; -- The Wrong Sequence
UPDATE `quest_template` SET `PrevQuestId`=27065 WHERE `Id`=27073 AND `PrevQuestId`=0; -- Give 'em Hell!
UPDATE `quest_template` SET `PrevQuestId`=27065 WHERE `Id`=27082 AND `PrevQuestId`=0; -- Playing Dirty
UPDATE `quest_template` SET `PrevQuestId`=27096 WHERE `Id`=27097 AND `PrevQuestId`=0; -- Rise, Forsaken
UPDATE `quest_template` SET `PrevQuestId`=27141 WHERE `Id`=27176 AND `PrevQuestId`=0; -- Just the Tip
UPDATE `quest_template` SET `PrevQuestId`=27141 WHERE `Id`=27179 AND `PrevQuestId`=0; -- Field Work
UPDATE `quest_template` SET `PrevQuestId`=27098 WHERE `Id`=27180 AND `PrevQuestId`=0; -- Honor the Dead
UPDATE `quest_template` SET `PrevQuestId`=27141 WHERE `Id`=27187 AND `PrevQuestId`=0; -- Do the World a Favor
UPDATE `quest_template` SET `PrevQuestId`=27098 WHERE `Id`=27226 AND `PrevQuestId`=0; -- Hair of the Dog
UPDATE `quest_template` SET `PrevQuestId`=27098 WHERE `Id`=27231 AND `PrevQuestId`=0; -- Reinforcements from Fenris
UPDATE `quest_template` SET `PrevQuestId`=27315 WHERE `Id`=27319 AND `PrevQuestId`=0; -- Grimtotem Chiefs: Elder Stormhoof
UPDATE `quest_template` SET `PrevQuestId`=27317 WHERE `Id`=27321 AND `PrevQuestId`=0; -- The Writ of History
UPDATE `quest_template` SET `PrevQuestId`=27319 WHERE `Id`=27324 AND `PrevQuestId`=0; -- Grimtotem Chiefs: Grundig Darkcloud
UPDATE `quest_template` SET `PrevQuestId`=27316 WHERE `Id`=27325 AND `PrevQuestId`=0; -- The Drums of War
UPDATE `quest_template` SET `PrevQuestId`=27317 WHERE `Id`=27326 AND `PrevQuestId`=0; -- The Drums of War
UPDATE `quest_template` SET `PrevQuestId`=27323 WHERE `Id`=27327 AND `PrevQuestId`=0; -- Grimtotem Chiefs: The Chief of Chiefs
UPDATE `quest_template` SET `PrevQuestId`=27324 WHERE `Id`=27328 AND `PrevQuestId`=0; -- Grimtotem Chiefs: The Chief of Chiefs
UPDATE `quest_template` SET `PrevQuestId`=27358 WHERE `Id`=27330 AND `PrevQuestId`=0; -- Invoking the Serpent
UPDATE `quest_template` SET `PrevQuestId`=27290 WHERE `Id`=27333 AND `PrevQuestId`=0; -- Losing Ground
UPDATE `quest_template` SET `PrevQuestId`=27290 WHERE `Id`=27345 AND `PrevQuestId`=0; -- The F.C.D.
UPDATE `quest_template` SET `PrevQuestId`=27405 WHERE `Id`=27423 AND `PrevQuestId`=0; -- Resistance is Futile
UPDATE `quest_template` SET `PrevQuestId`=26005 WHERE `Id`=27443 AND `PrevQuestId`=0; -- The War Has Many Fronts
UPDATE `quest_template` SET `PrevQuestId`=27438 WHERE `Id`=27472 AND `PrevQuestId`=0; -- Rise, Godfrey
UPDATE `quest_template` SET `PrevQuestId`=27472 WHERE `Id`=27474 AND `PrevQuestId`=0; -- Breaking the Barrier
UPDATE `quest_template` SET `PrevQuestId`=27472 WHERE `Id`=27475 AND `PrevQuestId`=0; -- Unyielding Servitors
UPDATE `quest_template` SET `PrevQuestId`=27476 WHERE `Id`=27483 AND `PrevQuestId`=0; -- Practical Vengeance
UPDATE `quest_template` SET `PrevQuestId`=27518 WHERE `Id`=27542 AND `PrevQuestId`=0; -- Taking the Battlefront
UPDATE `quest_template` SET `PrevQuestId`=27542 WHERE `Id`=27547 AND `PrevQuestId`=0; -- Of No Consequence
UPDATE `quest_template` SET `PrevQuestId`=27542 WHERE `Id`=27548 AND `PrevQuestId`=0; -- Lessons in Fear
UPDATE `quest_template` SET `PrevQuestId`=27542 WHERE `Id`=27550 AND `PrevQuestId`=0; -- Pyrewood's Fall
UPDATE `quest_template` SET `PrevQuestId`=27449 WHERE `Id`=27559 AND `PrevQuestId`=0; -- Vex'tul's Armbands
UPDATE `quest_template` SET `PrevQuestId`=27594 WHERE `Id`=27601 AND `PrevQuestId`=0; -- Cities in Dust
UPDATE `quest_template` SET `PrevQuestId`=27645 WHERE `Id`=27648 AND `PrevQuestId`=0; -- Once More Into The Fire
UPDATE `quest_template` SET `PrevQuestId`=27797 WHERE `Id`=27709 AND `PrevQuestId`=0; -- The Sentinel's Game
UPDATE `quest_template` SET `PrevQuestId`=27809 WHERE `Id`=27813 AND `PrevQuestId`=0; -- Death Worthy of a Dragonmaw
UPDATE `quest_template` SET `PrevQuestId`=27884 WHERE `Id`=27886 AND `PrevQuestId`=0; -- The Sentinel's Game
UPDATE `quest_template` SET `PrevQuestId`=27894 WHERE `Id`=27895 AND `PrevQuestId`=0; -- Their Hunt Continues
UPDATE `quest_template` SET `PrevQuestId`=27895 WHERE `Id`=27896 AND `PrevQuestId`=0; -- The Sorrow and the Fury
UPDATE `quest_template` SET `PrevQuestId`=27896 WHERE `Id`=27897 AND `PrevQuestId`=0; -- The Hidden Clutch
UPDATE `quest_template` SET `PrevQuestId`=27897 WHERE `Id`=27898 AND `PrevQuestId`=0; -- Rheastrasza's Gift
UPDATE `quest_template` SET `PrevQuestId`=27669 WHERE `Id`=27899 AND `PrevQuestId`=0; -- That Gleam in his Eye
UPDATE `quest_template` SET `PrevQuestId`=27950 WHERE `Id`=27969 AND `PrevQuestId`=0; -- Make Yourself Useful
UPDATE `quest_template` SET `PrevQuestId`=28666 WHERE `Id`=28174 AND `PrevQuestId`=0; -- Burning Vengeance
UPDATE `quest_template` SET `PrevQuestId`=28239 WHERE `Id`=28245 AND `PrevQuestId`=0; -- Grunt Work
UPDATE `quest_template` SET `PrevQuestId`=28265 WHERE `Id`=28266 AND `PrevQuestId`=0; -- Trial by Magma
UPDATE `quest_template` SET `PrevQuestId`=28266 WHERE `Id`=28278 AND `PrevQuestId`=0; -- I Am the Law and I Am the Lash
UPDATE `quest_template` SET `PrevQuestId`=27314 WHERE `Id`=28283 AND `PrevQuestId`=0; -- What's that Rattle?
UPDATE `quest_template` SET `PrevQuestId`=27315 WHERE `Id`=28284 AND `PrevQuestId`=0; -- What's that Rattle?
UPDATE `quest_template` SET `PrevQuestId`=28279 WHERE `Id`=28286 AND `PrevQuestId`=0; -- Enough Damage For One Day
UPDATE `quest_template` SET `PrevQuestId`=27059 WHERE `Id`=28293 AND `PrevQuestId`=0; -- That's No Pyramid!
UPDATE `quest_template` SET `PrevQuestId`=28293 WHERE `Id`=28296 AND `PrevQuestId`=0; -- Meetup with the Caravan
UPDATE `quest_template` SET `PrevQuestId`=28286 WHERE `Id`=28310 AND `PrevQuestId`=0; -- Morgan's Vigil
UPDATE `quest_template` SET `PrevQuestId`=28320 WHERE `Id`=28321 AND `PrevQuestId`=0; -- Glory Amidst Chaos
UPDATE `quest_template` SET `PrevQuestId`=28321 WHERE `Id`=28322 AND `PrevQuestId`=0; -- The Spoils of War
UPDATE `quest_template` SET `PrevQuestId`=28310 WHERE `Id`=28415 AND `PrevQuestId`=0; -- SEVEN! YUP!
UPDATE `quest_template` SET `PrevQuestId`=28667 WHERE `Id`=28418 AND `PrevQuestId`=0; -- Burning Vengeance
UPDATE `quest_template` SET `PrevQuestId`=28432 WHERE `Id`=28433 AND `PrevQuestId`=0; -- Grunt Work
UPDATE `quest_template` SET `PrevQuestId`=28437 WHERE `Id`=28438 AND `PrevQuestId`=0; -- Trial by Magma
UPDATE `quest_template` SET `PrevQuestId`=28438 WHERE `Id`=28439 AND `PrevQuestId`=0; -- I Am the Law and I Am the Lash
UPDATE `quest_template` SET `PrevQuestId`=28440 WHERE `Id`=28441 AND `PrevQuestId`=0; -- Enough Damage For One Day
UPDATE `quest_template` SET `PrevQuestId`=28441 WHERE `Id`=28442 AND `PrevQuestId`=0; -- Flame Crest
UPDATE `quest_template` SET `PrevQuestId`=28449 WHERE `Id`=28450 AND `PrevQuestId`=0; -- A Delivery for Thorg'izog
UPDATE `quest_template` SET `PrevQuestId`=28449 WHERE `Id`=28451 AND `PrevQuestId`=0; -- A Delivery for Neeralak
UPDATE `quest_template` SET `PrevQuestId`=28449 WHERE `Id`=28452 AND `PrevQuestId`=0; -- A Delivery for Xi'lun
UPDATE `quest_template` SET `PrevQuestId`=28454 WHERE `Id`=28455 AND `PrevQuestId`=0; -- Glory Amidst Chaos
UPDATE `quest_template` SET `PrevQuestId`=28455 WHERE `Id`=28456 AND `PrevQuestId`=0; -- The Spoils of War
UPDATE `quest_template` SET `PrevQuestId`=28404 WHERE `Id`=28482 AND `PrevQuestId`=0; -- Sullah's Gift
UPDATE `quest_template` SET `PrevQuestId`=28442 WHERE `Id`=28491 AND `PrevQuestId`=0; -- Not Fireflies, Flameflies
UPDATE `quest_template` SET `PrevQuestId`=26194 WHERE `Id`=28833 AND `PrevQuestId`=0; -- Rescue the Earthspeaker!
UPDATE `quest_template` SET `PrevQuestId`=26194 WHERE `Id`=28843 AND `PrevQuestId`=0; -- Sins of the Sea Witch
UPDATE `quest_template` SET `PrevQuestId`=29103 WHERE `Id`=29104 AND `PrevQuestId`=0; -- Spirits Are With Us
UPDATE `quest_template` SET `PrevQuestId`=29115 WHERE `Id`=29116 AND `PrevQuestId`=0; -- Follow That Cat
UPDATE `quest_template` SET `PrevQuestId`=29131 WHERE `Id`=29133 AND `PrevQuestId`=0; -- To the Digsite
UPDATE `quest_template` SET `PrevQuestId`=29221 WHERE `Id`=29222 AND `PrevQuestId`=0; -- Spirits Are With Us
UPDATE `quest_template` SET `PrevQuestId`=29227 WHERE `Id`=29228 AND `PrevQuestId`=0; -- Follow That Cat
UPDATE `quest_template` SET `PrevQuestId`=29235 WHERE `Id`=29236 AND `PrevQuestId`=0; -- To Hardwrench Hideaway
UPDATE `quest_template` SET `PrevQuestId`=29239 WHERE `Id`=29240 AND `PrevQuestId`=0; -- Emergency Extraction
UPDATE `quest_template` SET `PrevQuestId`=29232 WHERE `Id`=29268 AND `PrevQuestId`=0; -- Some Good Will Come
UPDATE `quest_template` SET `PrevQuestId`=29285 WHERE `Id`=29307 AND `PrevQuestId`=0; -- Heart of Flame
UPDATE `quest_template` SET `PrevQuestId`=29285 WHERE `Id`=29308 AND `PrevQuestId`=0; -- Heart of Flame
UPDATE `quest_template` SET `PrevQuestId`=29411 WHERE `Id`=29413 AND `PrevQuestId`=0; -- The Creepy Crate
UPDATE `quest_template` SET `PrevQuestId`=29428 WHERE `Id`=29429 AND `PrevQuestId`=0; -- The Creepy Crate
UPDATE `quest_template` SET `PrevQuestId`=30589 WHERE `Id`=29793 AND `PrevQuestId`=0; -- Evil from the Seas
UPDATE `quest_template` SET `PrevQuestId`=30767 WHERE `Id`=29799 AND `PrevQuestId`=0; -- The Healing of Shen-zin Su
UPDATE `quest_template` SET `PrevQuestId`=30080 WHERE `Id`=30082 AND `PrevQuestId`=0; -- Cheer Up, Yi-Mo
UPDATE `quest_template` SET `PrevQuestId`=30082 WHERE `Id`=30091 AND `PrevQuestId`=0; -- Tears of Pandaria
UPDATE `quest_template` SET `PrevQuestId`=30106 WHERE `Id`=30107 AND `PrevQuestId`=0; -- Cluster Clutch
UPDATE `quest_template` SET `PrevQuestId`=30107 WHERE `Id`=30108 AND `PrevQuestId`=0; -- Our Man in Karazhan
UPDATE `quest_template` SET `PrevQuestId`=30109 WHERE `Id`=30113 AND `PrevQuestId`=0; -- Victory in the Depths
UPDATE `quest_template` SET `PrevQuestId`=30113 WHERE `Id`=30116 AND `PrevQuestId`=0; -- Sharpening Your Fangs
UPDATE `quest_template` SET `PrevQuestId`=30116 WHERE `Id`=30118 AND `PrevQuestId`=0; -- Patricide
UPDATE `quest_template` SET `PrevQuestId`=30129 WHERE `Id`=30128 AND `PrevQuestId`=0; -- The Pools of Youth
UPDATE `quest_template` SET `PrevQuestId`=30131 WHERE `Id`=30132 AND `PrevQuestId`=0; -- Going West
UPDATE `quest_template` SET `PrevQuestId`=30273 WHERE `Id`=30376 AND `PrevQuestId`=0; -- Hope Springs Eternal
UPDATE `quest_template` SET `PrevQuestId`=30488 WHERE `Id`=30491 AND `PrevQuestId`=0; -- At the Yak Wash
UPDATE `quest_template` SET `PrevQuestId`=30487 WHERE `Id`=30683 AND `PrevQuestId`=0; -- One Traveler's Misfortune
UPDATE `quest_template` SET `PrevQuestId`=30683 WHERE `Id`=30684 AND `PrevQuestId`=0; -- Seeker's Folly
UPDATE `quest_template` SET `PrevQuestId`=30699 WHERE `Id`=30723 AND `PrevQuestId`=0; -- Honor, Even in Death
UPDATE `quest_template` SET `PrevQuestId`=30744 WHERE `Id`=30746 AND `PrevQuestId`=0; -- A Fair Trade
UPDATE `quest_template` SET `PrevQuestId`=30724 WHERE `Id`=30750 AND `PrevQuestId`=0; -- Off the Wall!
UPDATE `quest_template` SET `PrevQuestId`=30776 WHERE `Id`=30777 AND `PrevQuestId`=0; -- In Search of Suna
UPDATE `quest_template` SET `PrevQuestId`=30784 WHERE `Id`=30785 AND `PrevQuestId`=0; -- Gao-Ran Battlefront
UPDATE `quest_template` SET `PrevQuestId`=30829 WHERE `Id`=30795 AND `PrevQuestId`=0; -- Staying Connected
UPDATE `quest_template` SET `PrevQuestId`=30795 WHERE `Id`=30796 AND `PrevQuestId`=0; -- An End to Everything
UPDATE `quest_template` SET `PrevQuestId`=30799 WHERE `Id`=30798 AND `PrevQuestId`=0; -- Breaking the Emperor's Shield
UPDATE `quest_template` SET `PrevQuestId`=30797 WHERE `Id`=30799 AND `PrevQuestId`=0; -- The Tomb of Shadows
UPDATE `quest_template` SET `PrevQuestId`=30798 WHERE `Id`=30800 AND `PrevQuestId`=0; -- Stealing Their Thunder King
UPDATE `quest_template` SET `PrevQuestId`=30800 WHERE `Id`=30801 AND `PrevQuestId`=0; -- Lessons from History
UPDATE `quest_template` SET `PrevQuestId`=30801 WHERE `Id`=30802 AND `PrevQuestId`=0; -- Chasing the Storm
UPDATE `quest_template` SET `PrevQuestId`=30794 WHERE `Id`=30805 AND `PrevQuestId`=0; -- Justice
UPDATE `quest_template` SET `PrevQuestId`=30828 WHERE `Id`=30855 AND `PrevQuestId`=0; -- The Fall of Shai Hu
UPDATE `quest_template` SET `PrevQuestId`=30884 WHERE `Id`=30887 AND `PrevQuestId`=0; -- Unwelcome Intruders
UPDATE `quest_template` SET `PrevQuestId`=30960 WHERE `Id`=30893 AND `PrevQuestId`=0; -- The Endless Swarm
UPDATE `quest_template` SET `PrevQuestId`=30976 WHERE `Id`=30899 AND `PrevQuestId`=0; -- In Skilled Hands
UPDATE `quest_template` SET `PrevQuestId`=30898 WHERE `Id`=30900 AND `PrevQuestId`=0; -- Terror of the Dread Wastes
UPDATE `quest_template` SET `PrevQuestId`=30900 WHERE `Id`=30901 AND `PrevQuestId`=0; -- Along the Southern Front
UPDATE `quest_template` SET `PrevQuestId`=30924 WHERE `Id`=30925 AND `PrevQuestId`=0; -- Niuzao's Price
UPDATE `quest_template` SET `PrevQuestId`=30802 WHERE `Id`=30935 AND `PrevQuestId`=0; -- Fisherman's Tale
UPDATE `quest_template` SET `PrevQuestId`=31011 WHERE `Id`=30946 AND `PrevQuestId`=0; -- Revelations
UPDATE `quest_template` SET `PrevQuestId`=30901 WHERE `Id`=30970 AND `PrevQuestId`=0; -- Enraged By Hatred
UPDATE `quest_template` SET `PrevQuestId`=30975 WHERE `Id`=30976 AND `PrevQuestId`=0; -- Joining the Hunt
UPDATE `quest_template` SET `PrevQuestId`=30899 WHERE `Id`=30978 AND `PrevQuestId`=0; -- Hostile Skies
UPDATE `quest_template` SET `PrevQuestId`=30979 WHERE `Id`=30980 AND `PrevQuestId`=0; -- Heroes of the Shado-Pan
UPDATE `quest_template` SET `PrevQuestId`=31450 WHERE `Id`=30987 AND `PrevQuestId`=0; -- Joining the Alliance
UPDATE `quest_template` SET `PrevQuestId`=30987 WHERE `Id`=30988 AND `PrevQuestId`=0; -- The Alliance Way
UPDATE `quest_template` SET `PrevQuestId`=30994 WHERE `Id`=30991 AND `PrevQuestId`=0; -- Do a Barrel Roll!
UPDATE `quest_template` SET `PrevQuestId`=31003 WHERE `Id`=31004 AND `PrevQuestId`=0; -- Preserved in Amber
UPDATE `quest_template` SET `PrevQuestId`=31004 WHERE `Id`=31005 AND `PrevQuestId`=0; -- Wakening Sickness
UPDATE `quest_template` SET `PrevQuestId`=31006 WHERE `Id`=31007 AND `PrevQuestId`=0; -- The Dread Clutches
UPDATE `quest_template` SET `PrevQuestId`=31006 WHERE `Id`=31008 AND `PrevQuestId`=0; -- Amber Arms
UPDATE `quest_template` SET `PrevQuestId`=31450 WHERE `Id`=31012 AND `PrevQuestId`=0; -- Joining the Horde
UPDATE `quest_template` SET `PrevQuestId`=31012 WHERE `Id`=31013 AND `PrevQuestId`=0; -- The Horde Way
UPDATE `quest_template` SET `PrevQuestId`=31013 WHERE `Id`=31014 AND `PrevQuestId`=0; -- Hellscream's Gift
UPDATE `quest_template` SET `PrevQuestId`=31022 WHERE `Id`=31026 AND `PrevQuestId`=0; -- The Root of the Problem
UPDATE `quest_template` SET `PrevQuestId`=30752 WHERE `Id`=31030 AND `PrevQuestId`=0; -- Into the Monastery
UPDATE `quest_template` SET `PrevQuestId`=30752 WHERE `Id`=31031 AND `PrevQuestId`=0; -- Into the Monastery
UPDATE `quest_template` SET `PrevQuestId`=30980 WHERE `Id`=31065 AND `PrevQuestId`=0; -- Buried Beneath
UPDATE `quest_template` SET `PrevQuestId`=31088 WHERE `Id`=31089 AND `PrevQuestId`=0; -- By the Sea, Nevermore
UPDATE `quest_template` SET `PrevQuestId`=31820 WHERE `Id`=31337 AND `PrevQuestId`=0; -- A Token of Appreciation
UPDATE `quest_template` SET `PrevQuestId`=31091 WHERE `Id`=31359 AND `PrevQuestId`=0; -- The Kunchong Whisperer
UPDATE `quest_template` SET `PrevQuestId`=31439 WHERE `Id`=31441 AND `PrevQuestId`=0; -- Corruption Runs Deep
UPDATE `quest_template` SET `PrevQuestId`=31441 WHERE `Id`=31458 AND `PrevQuestId`=0; -- Damage Control
UPDATE `quest_template` SET `PrevQuestId`=31395 WHERE `Id`=31511 AND `PrevQuestId`=0; -- A Witness to History
UPDATE `quest_template` SET `PrevQuestId`=31513 WHERE `Id`=31514 AND `PrevQuestId`=0; -- Unto Dust Thou Shalt Return
UPDATE `quest_template` SET `PrevQuestId`=30968 WHERE `Id`=31656 AND `PrevQuestId`=0; -- The Threat in the South
UPDATE `quest_template` SET `PrevQuestId`=31006 WHERE `Id`=31660 AND `PrevQuestId`=0; -- Not Fit to Swarm
UPDATE `quest_template` SET `PrevQuestId`=31006 WHERE `Id`=31661 AND `PrevQuestId`=0; -- A Source of Terrifying Power
UPDATE `quest_template` SET `PrevQuestId`=31004 WHERE `Id`=31676 AND `PrevQuestId`=0; -- Ancient Vengeance
UPDATE `quest_template` SET `PrevQuestId`=31316 WHERE `Id`=31724 AND `PrevQuestId`=0; -- Old MacDonald
UPDATE `quest_template` SET `PrevQuestId`=31724 WHERE `Id`=31725 AND `PrevQuestId`=0; -- Lindsay
UPDATE `quest_template` SET `PrevQuestId`=31725 WHERE `Id`=31726 AND `PrevQuestId`=0; -- Eric Davidson
UPDATE `quest_template` SET `PrevQuestId`=31729 WHERE `Id`=31728 AND `PrevQuestId`=0; -- Bill Buckler
UPDATE `quest_template` SET `PrevQuestId`=31726 WHERE `Id`=31729 AND `PrevQuestId`=0; -- Steven Lisbane
UPDATE `quest_template` SET `PrevQuestId`=31812 WHERE `Id`=31813 AND `PrevQuestId`=0; -- Dagra the Fierce
UPDATE `quest_template` SET `PrevQuestId`=31813 WHERE `Id`=31814 AND `PrevQuestId`=0; -- Analynn
UPDATE `quest_template` SET `PrevQuestId`=31814 WHERE `Id`=31815 AND `PrevQuestId`=0; -- Zonya the Sadist
UPDATE `quest_template` SET `PrevQuestId`=31815 WHERE `Id`=31817 AND `PrevQuestId`=0; -- Merda Stronghoof
UPDATE `quest_template` SET `PrevQuestId`=31817 WHERE `Id`=31870 AND `PrevQuestId`=0; -- Cassandra Kaboom
UPDATE `quest_template` SET `PrevQuestId`=31897 WHERE `Id`=31909 AND `PrevQuestId`=0; -- Grand Master Trixxy
UPDATE `quest_template` SET `PrevQuestId`=31915 WHERE `Id`=31916 AND `PrevQuestId`=0; -- Grand Master Lydia Accoste
UPDATE `quest_template` SET `PrevQuestId`=31728 WHERE `Id`=31917 AND `PrevQuestId`=0; -- A Tamer's Homecoming
UPDATE `quest_template` SET `PrevQuestId`=31870 WHERE `Id`=31918 AND `PrevQuestId`=0; -- A Tamer's Homecoming
UPDATE `quest_template` SET `PrevQuestId`=32246 WHERE `Id`=32247 AND `PrevQuestId`=0; -- A King Among Men
UPDATE `quest_template` SET `PrevQuestId`=32642 WHERE `Id`=32643 AND `PrevQuestId`=0; -- Work Order: Dominance Offensive II
UPDATE `quest_template` SET `PrevQuestId`=32645 WHERE `Id`=32646 AND `PrevQuestId`=0; -- Work Order: Operation: Shieldwall II
UPDATE `quest_template` SET `PrevQuestId`=32647 WHERE `Id`=32648 AND `PrevQuestId`=0; -- Work Order: Golden Lotus II
UPDATE `quest_template` SET `PrevQuestId`=32649 WHERE `Id`=32650 AND `PrevQuestId`=0; -- Work Order: Shado-Pan II
UPDATE `quest_template` SET `PrevQuestId`=32653 WHERE `Id`=32657 AND `PrevQuestId`=0; -- Work Order: The August Celestials II
UPDATE `quest_template` SET `PrevQuestId`=32658 WHERE `Id`=32659 AND `PrevQuestId`=0; -- Work Order: The Klaxxi II
UPDATE `quest_template` SET `PrevQuestId`=32942 WHERE `Id`=32943 AND `PrevQuestId`=0; -- Work Order: Sunreaver Onslaught II
UPDATE `quest_template` SET `PrevQuestId`=32944 WHERE `Id`=32945 AND `PrevQuestId`=0; -- Work Order: Kirin Tor Offensive II
UPDATE `quest_template` SET `NextQuestId`=25933, `ExclusiveGroup`=-314 WHERE `Id`=314 AND `NextQuestId`=0; -- Protecting the Herd leads to 25933
UPDATE `quest_template` SET `NextQuestId`=25986, `ExclusiveGroup`=-432 WHERE `Id`=432 AND `NextQuestId`=0; -- Those Blasted Troggs! leads to 25986
UPDATE `quest_template` SET `NextQuestId`=25986, `ExclusiveGroup`=-432 WHERE `Id`=433 AND `NextQuestId`=0; -- The Public Servant leads to 25986
UPDATE `quest_template` SET `NextQuestId`=9409 WHERE `Id`=9280 AND `NextQuestId`=0; -- Replenishing the Healing Crystals leads to 9409
UPDATE `quest_template` SET `NextQuestId`=9409 WHERE `Id`=9369 AND `NextQuestId`=0; -- Replenishing the Healing Crystals leads to 9409
UPDATE `quest_template` SET `NextQuestId`=10871 WHERE `Id`=10872 AND `NextQuestId`=0; -- Zuluhed the Whacked leads to 10871
UPDATE `quest_template` SET `NextQuestId`=12930 WHERE `Id`=12885 AND `NextQuestId`=0; -- The Exiles of Ulduar leads to 12930
UPDATE `quest_template` SET `NextQuestId`=12930 WHERE `Id`=12929 AND `NextQuestId`=0; -- The Earthen of Ulduar leads to 12930
UPDATE `quest_template` SET `NextQuestId`=13036 WHERE `Id`=13226 AND `NextQuestId`=0; -- Judgment Day Comes! leads to 13036
UPDATE `quest_template` SET `NextQuestId`=13036 WHERE `Id`=13227 AND `NextQuestId`=0; -- Judgment Day Comes! leads to 13036
UPDATE `quest_template` SET `NextQuestId`=13168 WHERE `Id`=13263 AND `NextQuestId`=0; -- A Short Fuse leads to 13168
UPDATE `quest_template` SET `NextQuestId`=13168 WHERE `Id`=13364 AND `NextQuestId`=0; -- Tirion's Gambit leads to 13168
UPDATE `quest_template` SET `NextQuestId`=13168 WHERE `Id`=13389 AND `NextQuestId`=0; -- A Short Fuse leads to 13168
UPDATE `quest_template` SET `NextQuestId`=13168 WHERE `Id`=13403 AND `NextQuestId`=0; -- Tirion's Gambit leads to 13168
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13702 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13732 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13733 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13734 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13735 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13736 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13737 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13738 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13739 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=13794 WHERE `Id`=13740 AND `NextQuestId`=0; -- A Champion Rises leads to 13794
UPDATE `quest_template` SET `NextQuestId`=14157 WHERE `Id`=14285 AND `NextQuestId`=0; -- Safety in Numbers leads to 14157
UPDATE `quest_template` SET `NextQuestId`=14157 WHERE `Id`=14286 AND `NextQuestId`=0; -- Safety in Numbers leads to 14157
UPDATE `quest_template` SET `NextQuestId`=14157 WHERE `Id`=14287 AND `NextQuestId`=0; -- Safety in Numbers leads to 14157
UPDATE `quest_template` SET `NextQuestId`=14157 WHERE `Id`=14288 AND `NextQuestId`=0; -- Safety in Numbers leads to 14157
UPDATE `quest_template` SET `NextQuestId`=14157 WHERE `Id`=14289 AND `NextQuestId`=0; -- Safety in Numbers leads to 14157
UPDATE `quest_template` SET `NextQuestId`=14157 WHERE `Id`=14290 AND `NextQuestId`=0; -- Safety in Numbers leads to 14157
UPDATE `quest_template` SET `NextQuestId`=14157 WHERE `Id`=14291 AND `NextQuestId`=0; -- Safety in Numbers leads to 14157
UPDATE `quest_template` SET `NextQuestId`=24449, `ExclusiveGroup`=-14480 WHERE `Id`=14480 AND `NextQuestId`=0; -- Extermination leads to 24449
UPDATE `quest_template` SET `NextQuestId`=24449, `ExclusiveGroup`=-14480 WHERE `Id`=14484 AND `NextQuestId`=0; -- Head of the Snake leads to 24449
UPDATE `quest_template` SET `NextQuestId`=24449, `ExclusiveGroup`=-14480 WHERE `Id`=14485 AND `NextQuestId`=0; -- Ticker Required leads to 24449
UPDATE `quest_template` SET `NextQuestId`=24449, `ExclusiveGroup`=-14480 WHERE `Id`=14486 AND `NextQuestId`=0; -- Handling the Goods leads to 24449
UPDATE `quest_template` SET `NextQuestId`=24449, `ExclusiveGroup`=-14480 WHERE `Id`=14487 AND `NextQuestId`=0; -- Still Beating Heart leads to 24449
UPDATE `quest_template` SET `NextQuestId`=24814 WHERE `Id`=24812 AND `NextQuestId`=0; -- No More Mercy leads to 24814
UPDATE `quest_template` SET `NextQuestId`=24814 WHERE `Id`=24813 AND `NextQuestId`=0; -- Territorial Fetish leads to 24814
UPDATE `quest_template` SET `NextQuestId`=25031, `ExclusiveGroup`=-24995 WHERE `Id`=24995 AND `NextQuestId`=0; -- Off the Scales leads to 25031
UPDATE `quest_template` SET `NextQuestId`=25031, `ExclusiveGroup`=-24995 WHERE `Id`=24999 AND `NextQuestId`=0; -- Planting the Seed of Fear leads to 25031
UPDATE `quest_template` SET `NextQuestId`=25005, `ExclusiveGroup`=-25004 WHERE `Id`=25004 AND `NextQuestId`=0; -- The Mills Overrun leads to 25005
UPDATE `quest_template` SET `NextQuestId`=25005, `ExclusiveGroup`=-25004 WHERE `Id`=25029 AND `NextQuestId`=0; -- Deaths in the Family leads to 25005
UPDATE `quest_template` SET `NextQuestId`=25477 WHERE `Id`=25558 AND `NextQuestId`=0; -- All or Nothing leads to 25477
UPDATE `quest_template` SET `NextQuestId`=25933, `ExclusiveGroup`=-314 WHERE `Id`=25905 AND `NextQuestId`=0; -- Rams on the Lam leads to 25933
UPDATE `quest_template` SET `NextQuestId`=25986, `ExclusiveGroup`=-432 WHERE `Id`=25937 AND `NextQuestId`=0; -- Priceless Treasures leads to 25986
UPDATE `quest_template` SET `NextQuestId`=25477 WHERE `Id`=25949 AND `NextQuestId`=0; -- Blood and Thunder! leads to 25477
UPDATE `quest_template` SET `NextQuestId`=25997, `ExclusiveGroup`=-25978 WHERE `Id`=25978 AND `NextQuestId`=0; -- Entombed in Ice leads to 25997
UPDATE `quest_template` SET `NextQuestId`=25997, `ExclusiveGroup`=-25978 WHERE `Id`=25979 AND `NextQuestId`=0; -- Dealing with the Surge leads to 25997
UPDATE `quest_template` SET `NextQuestId`=26318 WHERE `Id`=26284 AND `NextQuestId`=0; -- Missing in Action leads to 26318
UPDATE `quest_template` SET `NextQuestId`=26318 WHERE `Id`=26285 AND `NextQuestId`=0; -- Get Me Explosives Back! leads to 26318
UPDATE `quest_template` SET `NextQuestId`=26571 WHERE `Id`=26568 AND `NextQuestId`=0; -- This Ain't My War leads to 26571
UPDATE `quest_template` SET `NextQuestId`=26989 WHERE `Id`=26965 AND `NextQuestId`=0; -- The Warchief Cometh leads to 26989
UPDATE `quest_template` SET `NextQuestId`=27164 WHERE `Id`=27161 AND `NextQuestId`=0; -- The Endless Flow leads to 27164
UPDATE `quest_template` SET `NextQuestId`=27195 WHERE `Id`=27194 AND `NextQuestId`=0; -- Cornered and Crushed! leads to 27195
UPDATE `quest_template` SET `NextQuestId`=27438, `ExclusiveGroup`=-27406 WHERE `Id`=27406 AND `NextQuestId`=0; -- A Man Named Godfrey leads to 27438
UPDATE `quest_template` SET `NextQuestId`=27438, `ExclusiveGroup`=-27406 WHERE `Id`=27423 AND `NextQuestId`=0; -- Resistance is Futile leads to 27438
UPDATE `quest_template` SET `NextQuestId`=28180 WHERE `Id`=28177 AND `NextQuestId`=0; -- Stocking Up leads to 28180
UPDATE `quest_template` SET `NextQuestId`=28180 WHERE `Id`=28178 AND `NextQuestId`=0; -- A Future Project leads to 28180
UPDATE `quest_template` SET `NextQuestId`=28180 WHERE `Id`=28179 AND `NextQuestId`=0; -- Mud Hunter leads to 28180
UPDATE `quest_template` SET `NextQuestId`=28183 WHERE `Id`=28181 AND `NextQuestId`=0; -- Warlocks Have the Neatest Stuff leads to 28183
UPDATE `quest_template` SET `NextQuestId`=28183 WHERE `Id`=28182 AND `NextQuestId`=0; -- Shadow Boxing leads to 28183
UPDATE `quest_template` SET `NextQuestId`=28239 WHERE `Id`=28202 AND `NextQuestId`=0; -- A Perfect Costume leads to 28239
UPDATE `quest_template` SET `NextQuestId`=28239 WHERE `Id`=28203 AND `NextQuestId`=0; -- A Perfect Costume leads to 28239
UPDATE `quest_template` SET `NextQuestId`=28239 WHERE `Id`=28204 AND `NextQuestId`=0; -- A Perfect Costume leads to 28239
UPDATE `quest_template` SET `NextQuestId`=28239 WHERE `Id`=28205 AND `NextQuestId`=0; -- A Perfect Costume leads to 28239
UPDATE `quest_template` SET `NextQuestId`=28227 WHERE `Id`=28225 AND `NextQuestId`=0; -- Prove Yer Allegiance leads to 28227
UPDATE `quest_template` SET `NextQuestId`=28227 WHERE `Id`=28226 AND `NextQuestId`=0; -- Scrapped Golems leads to 28227
UPDATE `quest_template` SET `NextQuestId`=28252 WHERE `Id`=28245 AND `NextQuestId`=0; -- Grunt Work leads to 28252
UPDATE `quest_template` SET `NextQuestId`=28326, `ExclusiveGroup`=-28314 WHERE `Id`=28314 AND `NextQuestId`=0; -- Blood Tour leads to 28326
UPDATE `quest_template` SET `NextQuestId`=28326, `ExclusiveGroup`=-28314 WHERE `Id`=28315 AND `NextQuestId`=0; -- Draconic Vanguard leads to 28326
UPDATE `quest_template` SET `NextQuestId`=28326, `ExclusiveGroup`=-28314 WHERE `Id`=28316 AND `NextQuestId`=0; -- A Deal With a Dragon leads to 28326
UPDATE `quest_template` SET `NextQuestId`=28327, `ExclusiveGroup`=-28317 WHERE `Id`=28317 AND `NextQuestId`=0; -- A Delivery for Thorg'izog leads to 28327
UPDATE `quest_template` SET `NextQuestId`=28327, `ExclusiveGroup`=-28317 WHERE `Id`=28318 AND `NextQuestId`=0; -- A Delivery for Neeralak leads to 28327
UPDATE `quest_template` SET `NextQuestId`=28327, `ExclusiveGroup`=-28317 WHERE `Id`=28319 AND `NextQuestId`=0; -- A Delivery for Xi'lun leads to 28327
UPDATE `quest_template` SET `NextQuestId`=28422 WHERE `Id`=28419 AND `NextQuestId`=0; -- Stocking Up leads to 28422
UPDATE `quest_template` SET `NextQuestId`=28422 WHERE `Id`=28420 AND `NextQuestId`=0; -- A Future Project leads to 28422
UPDATE `quest_template` SET `NextQuestId`=28422 WHERE `Id`=28421 AND `NextQuestId`=0; -- Mud Hunter leads to 28422
UPDATE `quest_template` SET `NextQuestId`=28425 WHERE `Id`=28423 AND `NextQuestId`=0; -- Warlocks Have the Neatest Stuff leads to 28425
UPDATE `quest_template` SET `NextQuestId`=28425 WHERE `Id`=28424 AND `NextQuestId`=0; -- Shadow Boxing leads to 28425
UPDATE `quest_template` SET `NextQuestId`=28432 WHERE `Id`=28428 AND `NextQuestId`=0; -- A Perfect Costume leads to 28432
UPDATE `quest_template` SET `NextQuestId`=28432 WHERE `Id`=28429 AND `NextQuestId`=0; -- A Perfect Costume leads to 28432
UPDATE `quest_template` SET `NextQuestId`=28432 WHERE `Id`=28430 AND `NextQuestId`=0; -- A Perfect Costume leads to 28432
UPDATE `quest_template` SET `NextQuestId`=28432 WHERE `Id`=28431 AND `NextQuestId`=0; -- A Perfect Costume leads to 28432
UPDATE `quest_template` SET `NextQuestId`=28435 WHERE `Id`=28433 AND `NextQuestId`=0; -- Grunt Work leads to 28435
UPDATE `quest_template` SET `NextQuestId`=28453, `ExclusiveGroup`=-28450 WHERE `Id`=28450 AND `NextQuestId`=0; -- A Delivery for Thorg'izog leads to 28453
UPDATE `quest_template` SET `NextQuestId`=28453, `ExclusiveGroup`=-28450 WHERE `Id`=28451 AND `NextQuestId`=0; -- A Delivery for Neeralak leads to 28453
UPDATE `quest_template` SET `NextQuestId`=28453, `ExclusiveGroup`=-28450 WHERE `Id`=28452 AND `NextQuestId`=0; -- A Delivery for Xi'lun leads to 28453
UPDATE `quest_template` SET `NextQuestId`=28827 WHERE `Id`=28826 AND `NextQuestId`=0; -- The Eye of the Storm leads to 28827
UPDATE `quest_template` SET `NextQuestId`=29234 WHERE `Id`=29225 AND `NextQuestId`=0; -- Actionable Intelligence leads to 29234
UPDATE `quest_template` SET `NextQuestId`=29759 WHERE `Id`=29558 AND `NextQuestId`=0; -- The Path of War leads to 29759
UPDATE `quest_template` SET `NextQuestId`=29759 WHERE `Id`=29559 AND `NextQuestId`=0; -- Freeing Our Brothers leads to 29759
UPDATE `quest_template` SET `NextQuestId`=29759 WHERE `Id`=29560 AND `NextQuestId`=0; -- Ancient Power leads to 29759
UPDATE `quest_template` SET `NextQuestId`=29635 WHERE `Id`=29633 AND `NextQuestId`=0; -- Zhi-Zhi, the Dextrous leads to 29635
UPDATE `quest_template` SET `NextQuestId`=29635 WHERE `Id`=29634 AND `NextQuestId`=0; -- Husshun, the Wizened leads to 29635
UPDATE `quest_template` SET `NextQuestId`=29749 WHERE `Id`=29747 AND `NextQuestId`=0; -- Break the Cycle leads to 29749
UPDATE `quest_template` SET `NextQuestId`=29749 WHERE `Id`=29748 AND `NextQuestId`=0; -- Simulacrumble leads to 29749
UPDATE `quest_template` SET `NextQuestId`=29776 WHERE `Id`=29775 AND `NextQuestId`=0; -- The Spirit and Body of Shen-zin Su leads to 29776
UPDATE `quest_template` SET `NextQuestId`=30004 WHERE `Id`=30001 AND `NextQuestId`=0; -- Moth-Ridden leads to 30004
UPDATE `quest_template` SET `NextQuestId`=30004 WHERE `Id`=30002 AND `NextQuestId`=0; -- Pages of History leads to 30004
UPDATE `quest_template` SET `NextQuestId`=30273 WHERE `Id`=30271 AND `NextQuestId`=0; -- Sha Can Awe leads to 30273
UPDATE `quest_template` SET `NextQuestId`=30273 WHERE `Id`=30272 AND `NextQuestId`=0; -- Striking the Rain leads to 30273
UPDATE `quest_template` SET `NextQuestId`=30354 WHERE `Id`=30363 AND `NextQuestId`=0; -- Going on the Offensive leads to 30354
UPDATE `quest_template` SET `NextQuestId`=30354 WHERE `Id`=30465 AND `NextQuestId`=0; -- Going on the Offensive leads to 30354
UPDATE `quest_template` SET `NextQuestId`=30512 WHERE `Id`=30506 AND `NextQuestId`=0; -- Admiral Taylor has Awakened leads to 30512
UPDATE `quest_template` SET `NextQuestId`=30512 WHERE `Id`=30507 AND `NextQuestId`=0; -- Admiral Taylor has Awakened leads to 30512
UPDATE `quest_template` SET `NextQuestId`=30512 WHERE `Id`=30508 AND `NextQuestId`=0; -- Admiral Taylor has Awakened leads to 30512
UPDATE `quest_template` SET `NextQuestId`=30571 WHERE `Id`=30569 AND `NextQuestId`=0; -- Trouble on the Farmstead leads to 30571
UPDATE `quest_template` SET `NextQuestId`=30571 WHERE `Id`=30570 AND `NextQuestId`=0; -- Trouble on the Farmstead leads to 30571
UPDATE `quest_template` SET `NextQuestId`=30599 WHERE `Id`=30602 AND `NextQuestId`=0; -- The Rabbitsfoot leads to 30599
UPDATE `quest_template` SET `NextQuestId`=30599 WHERE `Id`=30603 AND `NextQuestId`=0; -- The Broketooth Ravage leads to 30599
UPDATE `quest_template` SET `NextQuestId`=30610 WHERE `Id`=30607 AND `NextQuestId`=0; -- Hozen Love Their Keys leads to 30610
UPDATE `quest_template` SET `NextQuestId`=30610 WHERE `Id`=30608 AND `NextQuestId`=0; -- The Snackrifice leads to 30610
UPDATE `quest_template` SET `NextQuestId`=30273 WHERE `Id`=30695 AND `NextQuestId`=0; -- Ahead on the Way leads to 30273
UPDATE `quest_template` SET `NextQuestId`=30746 WHERE `Id`=30825 AND `NextQuestId`=0; -- Kota Blend leads to 30746
UPDATE `quest_template` SET `NextQuestId`=30960 WHERE `Id`=30888 AND `NextQuestId`=0; -- Breach in the Defenses leads to 30960
UPDATE `quest_template` SET `NextQuestId`=30960 WHERE `Id`=30890 AND `NextQuestId`=0; -- The Restless Watch leads to 30960
UPDATE `quest_template` SET `NextQuestId`=30924, `ExclusiveGroup`=-30921 WHERE `Id`=30921 AND `NextQuestId`=0; -- The Motives of the Mantid leads to 30924
UPDATE `quest_template` SET `NextQuestId`=30924, `ExclusiveGroup`=-30921 WHERE `Id`=30923 AND `NextQuestId`=0; -- Set the Mantid Back leads to 30924
UPDATE `quest_template` SET `NextQuestId`=30968 WHERE `Id`=30981 AND `NextQuestId`=0; -- Taoshi and Korvexxis leads to 30968
UPDATE `quest_template` SET `NextQuestId`=31006, `ExclusiveGroup`=-31005 WHERE `Id`=31005 AND `NextQuestId`=0; -- Wakening Sickness leads to 31006
UPDATE `quest_template` SET `NextQuestId`=30968 WHERE `Id`=31063 AND `NextQuestId`=0; -- Lao-Chin and Serevex leads to 30968
UPDATE `quest_template` SET `NextQuestId`=30968 WHERE `Id`=31064 AND `NextQuestId`=0; -- Nurong and Rothek leads to 30968
UPDATE `quest_template` SET `NextQuestId`=31089 WHERE `Id`=31090 AND `NextQuestId`=0; -- Better With Age leads to 31089
UPDATE `quest_template` SET `NextQuestId`=31006, `ExclusiveGroup`=-31005 WHERE `Id`=31676 AND `NextQuestId`=0; -- Ancient Vengeance leads to 31006
UPDATE `quest_template` SET `NextQuestId`=31682 WHERE `Id`=31680 AND `NextQuestId`=0; -- Crime and Punishment leads to 31682
UPDATE `quest_template` SET `NextQuestId`=31682 WHERE `Id`=31681 AND `NextQuestId`=0; -- Better With Age leads to 31682
UPDATE `quest_template` SET `NextQuestId`=31769 WHERE `Id`=31767 AND `NextQuestId`=0; -- Finish Them! leads to 31769
UPDATE `quest_template` SET `NextQuestId`=31769 WHERE `Id`=31768 AND `NextQuestId`=0; -- Fire Is Always the Answer leads to 31769
UPDATE `quest_template` SET `NextQuestId`=32590 WHERE `Id`=32390 AND `NextQuestId`=0; -- Call of the Packmaster leads to 32590
UPDATE `quest_template` SET `NextQuestId`=32590 WHERE `Id`=32432 AND `NextQuestId`=0; -- The Soul of the Horde leads to 32590
UPDATE `quest_template` SET `NextQuestId`=32707 WHERE `Id`=32706 AND `NextQuestId`=0; -- Allies in the Shadows leads to 32707
UPDATE `quest_template` SET `NextQuestId`=32707 WHERE `Id`=32709 AND `NextQuestId`=0; -- Allies in the Shadows leads to 32707
UPDATE `quest_template` SET `NextQuestId`=32976 WHERE `Id`=32975 AND `NextQuestId`=0; -- Rolo's Riddle leads to 32976

-- Quest levels
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3091 AND `Level`=2; -- Simple Note
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3092 AND `Level`=2; -- Etched Note
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3093 AND `Level`=2; -- Rune-Inscribed Note
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3094 AND `Level`=2; -- Verdant Note
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3100 AND `Level`=2; -- Simple Letter
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3101 AND `Level`=2; -- Consecrated Letter
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3102 AND `Level`=2; -- Encrypted Letter
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3103 AND `Level`=2; -- Hallowed Letter
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3104 AND `Level`=2; -- Glyphic Letter
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3105 AND `Level`=2; -- Tainted Letter
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3107 AND `Level`=2; -- Consecrated Rune
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3108 AND `Level`=2; -- Etched Rune
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3109 AND `Level`=2; -- Encrypted Rune
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3110 AND `Level`=2; -- Hallowed Rune
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3115 AND `Level`=2; -- Tainted Rune
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3117 AND `Level`=2; -- Etched Sigil
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3118 AND `Level`=2; -- Encrypted Sigil
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3119 AND `Level`=2; -- Hallowed Sigil
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=3120 AND `Level`=2; -- Verdant Sigil
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=8328 AND `Level`=2; -- Mage Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=8329 AND `Level`=2; -- Warrior Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=8563 AND `Level`=2; -- Warlock Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=8564 AND `Level`=2; -- Priest Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=9392 AND `Level`=2; -- Rogue Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=9393 AND `Level`=2; -- Hunter Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=9676 AND `Level`=2; -- Paladin Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=10068 AND `Level`=2; -- Frost Nova
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=10069 AND `Level`=2; -- Ways of the Light
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=10070 AND `Level`=2; -- Steady Shot
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=10071 AND `Level`=2; -- Evisceration
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=10072 AND `Level`=2; -- Learning the Word
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=10073 AND `Level`=2; -- Corruption
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24494 AND `Level`=2; -- Empowered Rune
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24496 AND `Level`=2; -- Arcane Rune
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24526 AND `Level`=2; -- Filling Up the Spellbook
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24527 AND `Level`=2; -- Your Path Begins Here
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24528 AND `Level`=2; -- The Power of the Light
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24530 AND `Level`=2; -- Oh, A Hunter's Life For Me
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24531 AND `Level`=2; -- Getting Battle-Ready
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24532 AND `Level`=2; -- Evisceratin' the Enemy
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=24533 AND `Level`=2; -- Words of Power
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26841 AND `Level`=2; -- Forbidden Sigil
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26904 AND `Level`=2; -- Corruption
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26910 AND `Level`=2; -- Etched Letter
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26913 AND `Level`=2; -- Charging into Battle
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26914 AND `Level`=2; -- Corruption
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26915 AND `Level`=2; -- The Deepest Cut
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26916 AND `Level`=2; -- Mastering the Arcane
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26917 AND `Level`=2; -- The Hunter's Path
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26918 AND `Level`=2; -- The Power of the Light
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26919 AND `Level`=2; -- Learning the Word
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26940 AND `Level`=2; -- Frost Nova
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26945 AND `Level`=2; -- Learning New Techniques
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26946 AND `Level`=2; -- A Rogue's Advantage
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26947 AND `Level`=2; -- A Woodsman's Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26948 AND `Level`=2; -- Moonfire
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26949 AND `Level`=2; -- Learning the Word
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26958 AND `Level`=2; -- Your First Lesson
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26963 AND `Level`=2; -- Steadying Your Shot
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26966 AND `Level`=2; -- The Light's Power
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26968 AND `Level`=2; -- Frost Nova
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26969 AND `Level`=2; -- Primal Strike
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=26970 AND `Level`=2; -- Learning the Word
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27014 AND `Level`=2; -- Hallowed Note
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27015 AND `Level`=2; -- Consecrated Note
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27020 AND `Level`=2; -- The First Lesson
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27021 AND `Level`=2; -- The Hunter's Path
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27023 AND `Level`=2; -- The Way of the Sunwalkers
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27027 AND `Level`=2; -- Primal Strike
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27066 AND `Level`=2; -- Learning the Word
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27067 AND `Level`=2; -- Moonfire
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=27091 AND `Level`=2; -- Charge!
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31141 AND `Level`=2; -- Calligraphed Letter
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31142 AND `Level`=2; -- Palm of the Tiger
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31150 AND `Level`=2; -- Elegant Rune
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31151 AND `Level`=2; -- Kick, Punch, It's All in the Mind
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31165 AND `Level`=2; -- Calligraphed Note
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31166 AND `Level`=2; -- Tiger Palm
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31168 AND `Level`=2; -- Calligraphed Sigil
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31169 AND `Level`=2; -- The Art of the Monk
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31170 AND `Level`=2; -- Monk Training
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31171 AND `Level`=2; -- Tiger Palm
UPDATE `quest_template` SET `Level`=3 WHERE `Id`=31173 AND `Level`=2; -- The Tiger Palm
