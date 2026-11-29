-- Upstream sync 2: upstream casts the Glyph of Remove Curse buff in the core now, so our spell script goes.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_mage_glyph_of_remove_curse';
