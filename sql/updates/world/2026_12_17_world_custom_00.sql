-- Death Knight starting zone (Plaguelands: The Scarlet Enclave, map 609): two quests of the chain that can't be
-- taken. Found by Farsight's generated quest tests. Fixes #748 (B102) and #749 (B103). Safe to run twice.

-- An End To All Things... (12779): its giver, The Lich King (spawn 128738), was in phase group 396 (phases 169,
-- 171), but from Scarlet Armies Approach... (12757) rewarded until 12779 is rewarded, spell_area 53107 puts the
-- player in phase 175 only, so he was invisible exactly while 12779 is available. Phase group 408 (PhaseXPhaseGroup,
-- 5.4.8 client) = 169, 171, 175.
UPDATE `creature` SET `phaseGroup` = 408 WHERE `guid` = 128738 AND `id` = 25462;

-- Behind Scarlet Lines (12723): it was in exclusive group -12716 with The Plaguebringer's Request (12716), How To
-- Win Friends And Influence Enemies (12720) and Lambs To The Slaughter (12722), whose NextQuestId is 12723. A
-- negative group wants every other quest of it rewarded first (Player::SatisfyQuestPreviousQuest), so 12723 waited
-- for itself and could never be taken. Out of the group, it still needs all three (as TrinityCore 3.3.5).
UPDATE `quest_template` SET `ExclusiveGroup` = 0 WHERE `Id` = 12723;
