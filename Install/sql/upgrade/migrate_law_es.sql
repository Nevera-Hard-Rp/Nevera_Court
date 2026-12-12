-- ============================================================
--  Install/sql/upgrade/migrate_law_es.sql
--  Add title_es / description_es if missing
--  ONLY for existing installs that predate Spanish i18n columns.
--  Fresh 01_nevera_court.sql will get these columns separately — skip.
-- ============================================================
--  Add ES title + description columns to law tables (AFTER FR).
--
--  Prerequisites:
--    - Tables doj_law_categories, doj_laws exist
--    - Prefer title_fr / description_fr already present (migrate_law_i18n.sql)
--
--  Run once. Ignore errors if columns already exist.
-- ============================================================

SET NAMES utf8mb4;

-- Run once. Ignore errors if columns already exist.
ALTER TABLE `doj_law_categories`
  ADD COLUMN `title_es` VARCHAR(100) NULL AFTER `title_fr`,
  ADD COLUMN `description_es` TEXT NULL AFTER `description_fr`;

-- Run once. Ignore errors if columns already exist.
ALTER TABLE `doj_laws`
  ADD COLUMN `title_es` VARCHAR(200) NULL AFTER `title_fr`,
  ADD COLUMN `description_es` TEXT NULL AFTER `description_fr`;
