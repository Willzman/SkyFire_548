-- Invisible triggers that attacked players and couldn't be fought back (#866): the Storm Peaks
-- land mines and other open-world triggers had no trigger flag, so they got a fighting AI.
-- 18729 Infernal Rain (Hellfire), 29397 Land Mine Bunny, 30091 Central Conflict Controller Bunny,
-- 30384 Flying Machine Controller Bunny, 61787 / 63422 Arrow Shooting Bunny (Visual), 61794 Flame Spout,
-- 63393 Lightning Crash, 64297 Sra'vess Amber Channel Target, 64687 Wind Slash, 64692 Corrosive Gas,
-- 66688 Sha Tendrils
UPDATE `creature_template` SET `flags_extra` = `flags_extra` | 128 WHERE `entry` IN
(18729, 29397, 30091, 30384, 61787, 61794, 63393, 63422, 64297, 64687, 64692, 66688);
