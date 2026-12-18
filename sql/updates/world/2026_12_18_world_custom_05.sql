-- #649: 15 class spells used a spell_bonus_data coefficient instead of the 5.4.8 client's (SpellEffect.dbc
-- EffectBonusMultiplier). In this core 0 means "no spell power" and -1 (or no row) means "use the client
-- coefficient"; the LoA core these rows came from reads 0 as "use the client", so Swiftmend, Conflagrate and
-- Judgment got no spell power at all here. Others are WotLK/Cata values (Hammer of Wrath 0.15, Holy Wrath 0.07,
-- Holy Vengeance). None of these spells has a script that adds its own spell power.

-- Use the client coefficient: Wild Growth 0.092, Nourish 0.614, Swiftmend 1.29,
-- Binding Heal 0.899, Mind Sear 0.300, Frost Nova 0.188, Rain of Fire 0.250, Conflagrate 1.725, Mortal Coil,
-- Hammer of Wrath 1.61, Denounce 1.22, Censure 0.094
DELETE FROM `spell_bonus_data` WHERE `entry` IN (48438,50464,18562,32546,49821,122,42223,17962,6789,24275,2812,31803);

-- Judgment: client spell power share 0.546, keeps the 0.328 attack power share (LoA and pandaria; not in the client data)
DELETE FROM `spell_bonus_data` WHERE `entry`=20271;
INSERT INTO `spell_bonus_data` (`entry`,`direct_bonus`,`dot_bonus`,`ap_bonus`,`ap_dot_bonus`,`comments`) VALUES
(20271,-1,-1,0.328,-1,'Paladin - Judgment');

-- Judgment of Truth: client tooltip "${1+0.223*$SPH+0.142*$AP}" (0.223 is the client coefficient)
DELETE FROM `spell_bonus_data` WHERE `entry`=31804;
INSERT INTO `spell_bonus_data` (`entry`,`direct_bonus`,`dot_bonus`,`ap_bonus`,`ap_dot_bonus`,`comments`) VALUES
(31804,-1,-1,0.142,-1,'Paladin - Judgment of Truth');

-- Rejuvenation: the client puts the base heal on effect 0 (coefficient 0) and the spell power share on effect 2
-- (no base heal, 0.392); the core takes the coefficient of the effect that ticks, so the row stays, with 0.392 (was 0.376)
DELETE FROM `spell_bonus_data` WHERE `entry`=774;
INSERT INTO `spell_bonus_data` (`entry`,`direct_bonus`,`dot_bonus`,`ap_bonus`,`ap_dot_bonus`,`comments`) VALUES
(774,-1,0.392,-1,-1,'Druid - Rejuvenation (client coefficient is on effect 2, the heal ticks from effect 0)');
