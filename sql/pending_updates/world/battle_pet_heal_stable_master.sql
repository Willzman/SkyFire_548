-- Stable masters: "I'd like to heal and revive my battle pets." (5.4.8 broadcast text 64115, as in LoA).
-- New gossip option type 21 (GOSSIP_OPTION_BATTLE_PET_HEAL): the player casts Heal Battle Pets (125801), which heals
-- every battle pet to full and gives the "On The Mend" kill credits (31549, 31568, 31574, 31577, 31580, 31586 and
-- the other zones' versions). The core shows it only on creatures with the stable master flag, to players who have
-- learned Battle Pet Training. Added to every gossip menu a spawned stable master uses, except 15055 (no options).
-- Safe to run twice.

DELETE FROM `gossip_menu_option` WHERE `OptionID`=10 AND `OptionType`=21;
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcflag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`VerifiedBuild`,`TrainerSkill`) VALUES
(6791,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(7451,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(7889,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(8805,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(9212,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(9437,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(9499,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(9572,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(9576,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(9821,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(9864,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(11971,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(62000,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(62001,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(62002,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(62003,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(62004,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(62005,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0),
(62006,10,0,'I''d like to heal and revive my battle pets.',64115,21,4194304,0,0,0,0,NULL,0,0,0);
