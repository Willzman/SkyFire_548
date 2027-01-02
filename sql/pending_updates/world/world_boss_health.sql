-- World boss fixes (#1008)
-- Oondasta killed himself seven seconds into the fight: his "Kill Dohaman" had no condition, so it hit him instead
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=138859;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,138859,0,0,31,0,3,69926,0,0,0,0,'','Kill Dohaman - only Dohaman the Beast Lord');
-- World bosses with the health of an ordinary creature (436,137). Values from LoA; Sha of Anger, Nalak and Ordos had theirs.
UPDATE `creature_template` SET `Health_mod`=735 WHERE `entry`=62346 AND `Health_mod`=1; -- Galleon
UPDATE `creature_template` SET `Health_mod`=1000 WHERE `entry`=69161 AND `Health_mod`=1; -- Oondasta
UPDATE `creature_template` SET `Health_mod`=200 WHERE `entry`=71952 AND `Health_mod`=1; -- Chi-Ji
UPDATE `creature_template` SET `Health_mod`=206.25 WHERE `entry`=71953 AND `Health_mod`=1; -- Xuen
UPDATE `creature_template` SET `Health_mod`=225 WHERE `entry`=71954 AND `Health_mod`=1; -- Niuzao
UPDATE `creature_template` SET `Health_mod`=212.5 WHERE `entry`=71955 AND `Health_mod`=1; -- Yu'lon
