-- The Double Hozen Dare (29716, Jade Forest): "Rescue 6 Scared Pandaren Cubs". The cubs' SmartAI gives
-- the credit on gossip select (menu 55267, option 0), but the cubs had no gossip flag and no menu, so
-- nobody could talk to them. LoA and pandaria_5.4.8 have the same hole; LoA has the option, with the
-- text in Chinese ("It's safe now, you can come down"). Give them the flag, the menu and the option.
UPDATE `creature_template` SET `npcflag`=`npcflag`|1, `gossip_menu_id`=55267 WHERE `entry`=55267;

DELETE FROM `gossip_menu_option` WHERE `MenuID`=55267;
INSERT INTO `gossip_menu_option` (`MenuID`,`OptionID`,`OptionIcon`,`OptionText`,`OptionBroadcastTextID`,`OptionType`,`OptionNpcflag`,`ActionMenuID`,`ActionPoiID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`VerifiedBuild`) VALUES
(55267,0,0,'It''s safe now, you can come down.',0,1,1,0,0,0,0,'',0,0);
