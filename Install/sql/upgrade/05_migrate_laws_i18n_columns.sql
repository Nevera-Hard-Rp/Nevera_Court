-- ============================================================
--  05_migrate_laws_i18n_columns.sql
--  Safe upgrade for EXISTING Nevera Court DBs that were installed
--  before title_hr/de/fr/es existed on doj_laws / doj_law_categories.
--
--  Does NOT wipe data. Does NOT re-seed English laws (02).
--  After this file succeeds, run: 03_seed_laws_i18n.sql
--  Then: ensure Nevera_Court  (WARN should disappear)
-- ============================================================

SET NAMES utf8mb4;

-- ---------- helper: add column only if missing ----------
DROP PROCEDURE IF EXISTS `nevera_add_col_if_missing`;
DELIMITER $$
CREATE PROCEDURE `nevera_add_col_if_missing`(
  IN p_table VARCHAR(64),
  IN p_column VARCHAR(64),
  IN p_definition VARCHAR(512)
)
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = p_table
      AND COLUMN_NAME = p_column
  ) THEN
    SET @ddl = CONCAT('ALTER TABLE `', p_table, '` ADD COLUMN `', p_column, '` ', p_definition);
    PREPARE stmt FROM @ddl;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
  END IF;
END$$
DELIMITER ;

-- Categories
CALL nevera_add_col_if_missing('doj_law_categories', 'title_hr',       'VARCHAR(100) DEFAULT NULL AFTER `title`');
CALL nevera_add_col_if_missing('doj_law_categories', 'title_de',       'VARCHAR(100) DEFAULT NULL AFTER `title_hr`');
CALL nevera_add_col_if_missing('doj_law_categories', 'title_fr',       'VARCHAR(100) DEFAULT NULL AFTER `title_de`');
CALL nevera_add_col_if_missing('doj_law_categories', 'title_es',       'VARCHAR(100) DEFAULT NULL AFTER `title_fr`');
CALL nevera_add_col_if_missing('doj_law_categories', 'description_hr', 'TEXT DEFAULT NULL AFTER `description`');
CALL nevera_add_col_if_missing('doj_law_categories', 'description_de', 'TEXT DEFAULT NULL AFTER `description_hr`');
CALL nevera_add_col_if_missing('doj_law_categories', 'description_fr', 'TEXT DEFAULT NULL AFTER `description_de`');
CALL nevera_add_col_if_missing('doj_law_categories', 'description_es', 'TEXT DEFAULT NULL AFTER `description_fr`');

-- Laws
CALL nevera_add_col_if_missing('doj_laws', 'title_hr',       'VARCHAR(200) DEFAULT NULL AFTER `title`');
CALL nevera_add_col_if_missing('doj_laws', 'title_de',       'VARCHAR(200) DEFAULT NULL AFTER `title_hr`');
CALL nevera_add_col_if_missing('doj_laws', 'title_fr',       'VARCHAR(200) DEFAULT NULL AFTER `title_de`');
CALL nevera_add_col_if_missing('doj_laws', 'title_es',       'VARCHAR(200) DEFAULT NULL AFTER `title_fr`');
CALL nevera_add_col_if_missing('doj_laws', 'description_hr', 'TEXT DEFAULT NULL AFTER `description`');
CALL nevera_add_col_if_missing('doj_laws', 'description_de', 'TEXT DEFAULT NULL AFTER `description_hr`');
CALL nevera_add_col_if_missing('doj_laws', 'description_fr', 'TEXT DEFAULT NULL AFTER `description_de`');
CALL nevera_add_col_if_missing('doj_laws', 'description_es', 'TEXT DEFAULT NULL AFTER `description_fr`');

DROP PROCEDURE IF EXISTS `nevera_add_col_if_missing`;

-- Verify (should return 4+4 title columns present):
-- SELECT COLUMN_NAME FROM information_schema.COLUMNS
-- WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doj_laws'
--   AND COLUMN_NAME LIKE 'title_%';
