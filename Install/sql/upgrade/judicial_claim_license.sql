-- Rockstar license of the officer who claims a judicial request.
-- Safe to run once. The resource also adds this column on start if it is missing.

ALTER TABLE `doj_judicial_requests`
  ADD COLUMN `acknowledged_by_license` VARCHAR(80) NULL DEFAULT NULL;
