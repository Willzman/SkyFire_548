-- SmartAI rows that link to a row which is missing or has an event of its own. The server skipped the link and logged
-- it on every run (120,000 lines a day on the Development realm).

-- Ranged fighters: "display melee weapon" at 0-5 yards had an empty range event, so it never ran. It is the link.
UPDATE `smart_scripts` b JOIN `smart_scripts` a ON a.`entryorguid` = b.`entryorguid` AND a.`source_type` = b.`source_type` AND a.`link` = b.`id`
SET b.`event_type` = 61
WHERE b.`source_type` = 0 AND b.`event_type` = 9 AND b.`action_type` = 40
  AND b.`event_param1` = 0 AND b.`event_param2` = 0 AND b.`event_param3` = 0 AND b.`event_param4` = 0;

-- Everywhere else the linked row runs on its own event already, or doesn't exist: drop the link.
UPDATE `smart_scripts` a LEFT JOIN `smart_scripts` b ON b.`entryorguid` = a.`entryorguid` AND b.`source_type` = a.`source_type` AND b.`id` = a.`link`
SET a.`link` = 0
WHERE a.`link` <> 0 AND (b.`id` IS NULL OR b.`event_type` <> 61);
