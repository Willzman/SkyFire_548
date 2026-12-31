-- Quests a script completes at the end of their event were complete the moment they were accepted: they lacked the
-- "event" flag. Escape from Skettis (11085) and the Outland Children's Week tours (values of TrinityCore 3.3.5).
UPDATE `quest_template` SET `SpecialFlags` = `SpecialFlags` | 2 WHERE `id` IN (11085,10945,10950,10951,10952,10953,10954,10956,10968);
