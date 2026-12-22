-- characters database
-- Directed quest test results (`.playerbots test quest`), one row per finished test.
-- Apply to the characters DB (not world/auth). Also created automatically on
-- module load via CREATE TABLE IF NOT EXISTS; this file is the reference schema.
--
-- outcome: PASS, FAIL or SKIPPED; step: accept, objectives, turn in (where it
-- ended); objectives: the counts then ("Market Homes Evacuated 0/3; ...");
-- queued and ended are unix timestamps. The newest 20,000 rows are kept.

CREATE TABLE IF NOT EXISTS `playerbots_test_results` (
  `id` INT UNSIGNED NOT NULL,
  `quest` INT UNSIGNED NOT NULL,
  `outcome` VARCHAR(8) NOT NULL,
  `bot` VARCHAR(12) NOT NULL DEFAULT '',
  `step` VARCHAR(16) NOT NULL DEFAULT '',
  `objectives` VARCHAR(255) NOT NULL DEFAULT '',
  `message` VARCHAR(512) NOT NULL DEFAULT '',
  `seconds` INT UNSIGNED NOT NULL DEFAULT 0,
  `queued` INT UNSIGNED NOT NULL DEFAULT 0,
  `ended` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `quest` (`quest`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
