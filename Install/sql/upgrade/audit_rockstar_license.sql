-- Rockstar license on every court audit row.
-- Safe to run once. The resource also adds this column on start if it is missing.

ALTER TABLE `doj_audit_log`
  ADD COLUMN `license` VARCHAR(80) NULL DEFAULT NULL;
