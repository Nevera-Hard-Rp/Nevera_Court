-- ============================================================
--  06_migrate_forms_sig_image.sql
--  Add sig_hash + image_url to doj_forms (document truth).
--  Item metadata keeps only a reference (doc_id); image lives here.
--  Safe on existing DBs. Does NOT wipe data.
-- ============================================================

SET NAMES utf8mb4;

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

CALL nevera_add_col_if_missing('doj_forms', 'sig_hash',  'VARCHAR(64)  DEFAULT NULL AFTER `form_data`');
CALL nevera_add_col_if_missing('doj_forms', 'image_url', 'VARCHAR(500) DEFAULT NULL AFTER `sig_hash`');

-- Index for seal verify / revoke-by-hash (ignore if already exists)
SET @idx := (
  SELECT COUNT(1) FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doj_forms' AND INDEX_NAME = 'idx_sig_hash'
);
SET @sql := IF(@idx = 0,
  'ALTER TABLE `doj_forms` ADD KEY `idx_sig_hash` (`sig_hash`)',
  'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

DROP PROCEDURE IF EXISTS `nevera_add_col_if_missing`;

-- Verify:
-- SHOW COLUMNS FROM doj_forms LIKE 'sig_hash';
-- SHOW COLUMNS FROM doj_forms LIKE 'image_url';
