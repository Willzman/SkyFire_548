-- NPC lines with $n / $c / $r / $g tokens spoken with no player target (#599): a timed (event 1, 60) or in-combat
-- (event 0) TALK aimed at the speaker itself (target 1) or nothing (0) has no player to fill the tokens in, so they show
-- as "$c" (Edna Mullby 1286: "Let me know if you need help finding anything, $c."). Aim them at the closest player in
-- /say range (target 21, 25 yards): the talker stays the creature itself (a creature target would speak instead).
UPDATE `smart_scripts` SET `target_type` = 21, `target_param1` = 25, `target_param2` = 0, `target_param3` = 0
WHERE `source_type` = 0 AND `action_type` = 1 AND `target_type` IN (0, 1) AND (`entryorguid`, `id`) IN (
  (1179, 0),
  (1180, 0),
  (1286, 0),
  (1287, 0),
  (2567, 2),
  (2720, 1),
  (2793, 0),
  (5974, 0),
  (5976, 0),
  (19227, 2),
  (20242, 0),
  (22993, 5),
  (27482, 1));
