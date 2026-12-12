-- ============================================================
--  Nevera Court — DATABASE (all tables)
--  Run this ONE file on a new install.
--  Safe to run again on an existing database: it only creates
--  what is missing and never deletes rows.
--  Then run nevera_court_laws.sql ONCE (penal code texts).
-- ============================================================

-- ############################################################
-- ##  01_nevera_court.sql
-- ############################################################

-- ============================================================
--  nevera_court / sql / nevera_court.sql
--  Run ONCE on installation
--  v3 — full English schema (tables + columns renamed from Croatian)
-- ============================================================

-- ============================================================
--  1. ROLES (doj_roles)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_roles` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `citizenid`       VARCHAR(100)  NOT NULL,
  `player_name`     VARCHAR(100) NOT NULL,
  `role`            ENUM(
                      'supreme_court',
                      'judge',
                      'prosecutor',
                      'defense_attorney',
                      'public_defender',
                      'police'
                    ) NOT NULL,
  `bar_number`      VARCHAR(20)  DEFAULT NULL,
  `office`          VARCHAR(100) DEFAULT NULL,
  `discord`         VARCHAR(100) DEFAULT NULL,
  `active`          TINYINT(1)   DEFAULT 1,
  `assigned_by`     VARCHAR(100)  DEFAULT NULL,
  `assigned_at`     TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `unique_citizen_role` (`citizenid`, `role`),
  -- Fast lookup: all active roles for citizenid
  INDEX `idx_citizen_active` (`citizenid`, `active`),
  INDEX `idx_role_active`    (`role`, `active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  2. CASES (doj_cases)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_cases` (
  `id`                        INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`               VARCHAR(30)  UNIQUE NOT NULL,
  `vrsta`                     ENUM('criminal','civil') NOT NULL,
  `status`                    ENUM(
                                'open',
                                'investigation',
                                'pending_indictment',
                                'probable_cause',
                                'pre_hearing',
                                'pre_trial',
                                'trial',
                                'awaiting_verdict',
                                'dismissed',
                                'closed',
                                'pending'
                              ) DEFAULT 'open',
  -- Parties
  `plaintiff_citizenid`       VARCHAR(100)  DEFAULT NULL,
  `plaintiff_name`            VARCHAR(100) DEFAULT NULL,
  `defendant_citizenid`       VARCHAR(100)  DEFAULT NULL,
  `defendant_name`            VARCHAR(100) DEFAULT NULL,
  -- Legal representatives
  `prosecutor_citizenid`      VARCHAR(100)  DEFAULT NULL,
  `defense_attorney_citizenid` VARCHAR(100) DEFAULT NULL,
  `judge_citizenid`           VARCHAR(100)  DEFAULT NULL,
  -- Details
  `mdt_incident_id`           VARCHAR(50)  DEFAULT NULL,
  `charges`                   JSON         DEFAULT NULL,
  `facts`                     TEXT         DEFAULT NULL,
  `porota`                    TINYINT(1)   DEFAULT 0,
  `verdict`                   ENUM('guilty','not_guilty','mistrial') DEFAULT NULL,
  `kazna`                     TEXT         DEFAULT NULL,
  `fine_amount`               INT          DEFAULT 0,
  `fine_paid`                 TINYINT(1)   DEFAULT 0,
  -- Dates
  `incident_date`             DATE         DEFAULT NULL,
  `filed_at`                  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `indictment_deadline`       DATETIME    NULL DEFAULT NULL,
  `updated_at`                TIMESTAMP    DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `closed_at`                 DATETIME    NULL DEFAULT NULL,

  -- ── Single-column (fast lookup on one field) ──────────
  INDEX `idx_status`      (`status`),
  INDEX `idx_vrsta`       (`vrsta`),
  INDEX `idx_deadline`    (`indictment_deadline`),

  -- ── Composite (most common queries in code) ────────────────────
  -- "Get all open cases, sorted by date"
  INDEX `idx_status_date` (`status`, `filed_at`),

  -- "Get all cases for defendant where status is not closed"
  INDEX `idx_defendant_status` (`defendant_citizenid`, `status`),

  -- "Get all cases for prosecutor/attorney"
  INDEX `idx_prosecutor`  (`prosecutor_citizenid`, `status`),
  INDEX `idx_defense`     (`defense_attorney_citizenid`, `status`),

  -- "Get all cases for judge"
  INDEX `idx_judge`       (`judge_citizenid`, `status`),

  -- "Criminal vs civil — active"
  INDEX `idx_vrsta_status` (`vrsta`, `status`),

  -- Archive job: closed + older than 30 days
  INDEX `idx_closed_at` (`closed_at`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  3. FORMS (doj_forms)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_forms` (
  `id`                INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`       VARCHAR(30)  DEFAULT NULL,
  `form_type`         VARCHAR(60)  NOT NULL,  -- English key: criminal_complaint, civil_complaint, etc.
  `status`            ENUM('draft','filed','approved','denied','signed') DEFAULT 'draft',
  `filed_by_citizenid` VARCHAR(100) NOT NULL,
  `filed_by_name`     VARCHAR(100) NOT NULL,
  `filed_by_role`     VARCHAR(50)  NOT NULL,
  `form_data`         JSON         NOT NULL,
  `sig_hash`          VARCHAR(64)  DEFAULT NULL,  -- seal hash when sealed; NULL = unsigned
  `image_url`         VARCHAR(500) DEFAULT NULL,  -- Discord/imgbb audit image (not in item meta)
  `signatories`       JSON         DEFAULT NULL,
  `arhiviran`         TINYINT(1)   NOT NULL DEFAULT 0,  -- set by server/sv_archive.lua when moved into the archive stash
  `arhivirao_citizenid` VARCHAR(100) DEFAULT NULL,
  `arhivirao_ime`     VARCHAR(100) DEFAULT NULL,
  `datum_arhiviranja` DATETIME     NULL DEFAULT NULL,
  `filed_at`          TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `updated_at`        TIMESTAMP    DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  -- Single
  INDEX `idx_form_type` (`form_type`),
  INDEX `idx_status`    (`status`),
  INDEX `idx_sig_hash`  (`sig_hash`),
  INDEX `idx_arhiviran` (`arhiviran`),

  -- Composite
  -- "Get all forms for case X with given status"
  INDEX `idx_case_status`   (`case_number`, `status`),
  -- "Get all forms submitted by that citizen"
  INDEX `idx_filed_by_status` (`filed_by_citizenid`, `status`),
  -- Form queue: pending by date
  INDEX `idx_type_date`     (`form_type`, `filed_at`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  4. WARRANTS (doj_warrants)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_warrants` (
  `id`                    INT AUTO_INCREMENT PRIMARY KEY,
  `warrant_number`        VARCHAR(30)  UNIQUE NOT NULL,
  `warrant_type`          ENUM('arrest','search') NOT NULL,
  `case_number`           VARCHAR(30)  DEFAULT NULL,
  `status`                ENUM('pending','active','executed','denied','expired','revoked') DEFAULT 'pending',
  `target_citizenid`      VARCHAR(100)  DEFAULT NULL,
  `target_name`           VARCHAR(100) DEFAULT NULL,
  `target_description`    TEXT         DEFAULT NULL,
  `offense_description`   TEXT         DEFAULT NULL,
  `charges`               JSON         DEFAULT NULL,
  `search_location`       TEXT         DEFAULT NULL,
  `items_to_seize`        TEXT         DEFAULT NULL,
  `legal_basis`           TEXT         DEFAULT NULL,
  `judge_citizenid`       VARCHAR(100)  DEFAULT NULL,
  `judge_name`            VARCHAR(100) DEFAULT NULL,
  `denial_reason`         TEXT         DEFAULT NULL,
  `issued_at`             DATETIME    NULL DEFAULT NULL,
  `expires_at`            DATETIME    NULL DEFAULT NULL,
  `executed_at`           DATETIME    NULL DEFAULT NULL,
  `requested_at`          TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `requested_by`          VARCHAR(100)  NOT NULL,

  -- Single
  INDEX `idx_status`    (`status`),

  -- Composite
  -- "All active arrest warrants for citizenid"
  INDEX `idx_target_status`  (`target_citizenid`, `status`),
  -- "Cron job: active + expired"
  INDEX `idx_status_expires` (`status`, `expires_at`),
  -- "All warrants for case"
  INDEX `idx_case`           (`case_number`),
  -- "All warrants requested by judge"
  INDEX `idx_judge_status`   (`judge_citizenid`, `status`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  5. BAIL (doj_bail)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_bail` (
  `id`                    INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`           VARCHAR(30)  NOT NULL,
  `defendant_citizenid`   VARCHAR(100)  NOT NULL,
  `defendant_name`        VARCHAR(100) NOT NULL,
  `status`                ENUM(
                            'pending',
                            'set',
                            'paid',
                            'forfeited',
                            'denied',
                            'revoked',
                            'returned'
                          ) DEFAULT 'pending',
  `bail_type`             ENUM('cash','personal_surety','property') DEFAULT 'cash',
  `amount`                INT          DEFAULT 0,
  `fine_amount`           INT          DEFAULT 0,
  `paid_by_citizenid`     VARCHAR(100)  DEFAULT NULL,
  `approved_by_citizenid` VARCHAR(100)  DEFAULT NULL,
  `approved_by_role`      VARCHAR(50)  DEFAULT NULL,
  `billing_id`            VARCHAR(50)  DEFAULT NULL,
  `agreement_signed`      TINYINT(1)   DEFAULT 0,
  `forfeiture_reason`     TEXT         DEFAULT NULL,
  `strike_count`          TINYINT      DEFAULT 0,
  `missed_hearing`        TINYINT(1)   DEFAULT 0,
  `bail_ban_until`        DATETIME    NULL DEFAULT NULL,
  `set_at`                DATETIME    NULL DEFAULT NULL,
  `paid_at`               DATETIME    NULL DEFAULT NULL,
  `created_at`            TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,

  -- Composite
  INDEX `idx_defendant_status` (`defendant_citizenid`, `status`),
  INDEX `idx_case_status`      (`case_number`, `status`),
  -- 3-Strike cron: citizen + strike_count
  INDEX `idx_citizen_strikes`  (`defendant_citizenid`, `strike_count`),
  -- Ban check: citizen + date
  INDEX `idx_ban`              (`defendant_citizenid`, `bail_ban_until`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  6. HEARINGS (doj_hearings)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_hearings` (
  `id`                INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`       VARCHAR(30)  NOT NULL,
  `hearing_type`      ENUM(
                        'bail_hearing',
                        'probable_cause',
                        'motion_hearing',
                        'pre_trial',
                        'trial_jury',
                        'trial_bench',
                        'sentencing',
                        'civil_pre_trial',
                        'civil_trial'
                      ) NOT NULL,
  `status`            ENUM('scheduled','in_progress','completed','cancelled','postponed') DEFAULT 'scheduled',
  `judge_citizenid`   VARCHAR(100)  DEFAULT NULL,
  `hearing_date`      DATETIME     NOT NULL,
  `location`          VARCHAR(100) DEFAULT 'Courtroom 1',
  `discord_link`      VARCHAR(200) DEFAULT NULL,
  `notes`             TEXT         DEFAULT NULL,
  `notification_sent` TINYINT(1)   DEFAULT 0,
  `created_by`        VARCHAR(100)  NOT NULL,
  `created_at`        TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,

  -- Composite
  -- "Judge schedule: all scheduled hearings from today"
  INDEX `idx_judge_date`   (`judge_citizenid`, `hearing_date`, `status`),
  -- "Hearings for case — chronological"
  INDEX `idx_case_date`    (`case_number`, `hearing_date`),
  -- "Upcoming hearings (dashboard)"
  INDEX `idx_status_date`  (`status`, `hearing_date`),
  -- Notification cron: notification_sent = 0
  INDEX `idx_notification` (`notification_sent`, `hearing_date`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  7. JURY POOL (doj_jury)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_jury` (
  `id`            INT AUTO_INCREMENT PRIMARY KEY,
  `citizenid`     VARCHAR(100)  NOT NULL,
  `player_name`   VARCHAR(100) NOT NULL,
  `discord`       VARCHAR(100) DEFAULT NULL,
  `status`        ENUM('available','selected','dismissed','excused') DEFAULT 'available',
  `case_number`   VARCHAR(30)  DEFAULT NULL,
  `registered_at` TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `unique_citizen` (`citizenid`),
  -- "Available jurors for selection"
  INDEX `idx_status_date`  (`status`, `registered_at`),
  INDEX `idx_case_status`  (`case_number`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  8. PENDING FINES (doj_pending_fines)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_pending_fines` (
  `id`           INT AUTO_INCREMENT PRIMARY KEY,
  `citizenid`    VARCHAR(100)  NOT NULL,
  `amount`       INT          NOT NULL,
  `reason`       TEXT         NOT NULL,
  `case_number`  VARCHAR(30)  DEFAULT NULL,
  `issued_by`    VARCHAR(100)  NOT NULL,
  `issued_at`    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `paid`         TINYINT(1)   DEFAULT 0,

  -- "Unpaid fines for citizenid (login check)"
  INDEX `idx_citizen_paid` (`citizenid`, `paid`),
  INDEX `idx_paid_date`    (`paid`, `issued_at`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  9. AUDIT LOG (doj_audit_log)
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_audit_log` (
  `id`           INT AUTO_INCREMENT PRIMARY KEY,
  `citizenid`    VARCHAR(100)  NOT NULL,
  `player_name`  VARCHAR(100) DEFAULT NULL,
  `action`       VARCHAR(100) NOT NULL,
  `details`      TEXT         DEFAULT NULL,
  `case_number`  VARCHAR(30)  DEFAULT NULL,
  `license`      VARCHAR(80)  DEFAULT NULL,
  `created_at`   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,

  -- "Audit for case — chronological (most common query)"
  INDEX `idx_case_date`     (`case_number`, `created_at`),
  -- "All actions by citizen"
  INDEX `idx_citizen_date`  (`citizenid`, `created_at`),
  -- "Filter by action (admin view)"
  INDEX `idx_action_date`   (`action`, `created_at`),
  -- Old audit log cleanup (cron)
  INDEX `idx_date`          (`created_at`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  10. ARCHIVE (doj_archive)
--  Same structure + indexes as doj_cases (copied via LIKE).
--  Do NOT re-ADD indexes here — LIKE already includes them
--  (would cause #1061 Duplicate key name).
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_archive`
  LIKE `doj_cases`;

-- ============================================================
--  AUTO-ARCHIVING — MySQL Event
--  NOTE: event_scheduler must be enabled on the server:
--    SET GLOBAL event_scheduler = ON;
-- ============================================================

DELIMITER $$

DROP EVENT IF EXISTS `nevera_doj_archiving`$$

CREATE EVENT `nevera_doj_archiving`
ON SCHEDULE EVERY 1 WEEK
STARTS CURRENT_TIMESTAMP
DO
BEGIN
  -- Move closed cases older than 30 days to the archive
  INSERT IGNORE INTO `doj_archive`
    SELECT * FROM `doj_cases`
    WHERE `status` IN ('closed','dismissed')
    AND `closed_at` < DATE_SUB(NOW(), INTERVAL 30 DAY);

  -- Optional: delete archived rows from the main table
  -- DELETE FROM `doj_cases`
  -- WHERE `status` IN ('closed','dismissed')
  -- AND `closed_at` < DATE_SUB(NOW(), INTERVAL 30 DAY);
END$$

DELIMITER ;

-- ============================================================
--  AUDIT LOG CLEANUP EVENT (optional)
--  Deletes audit log entries older than 90 days — saves space
-- ============================================================

DELIMITER $$

DROP EVENT IF EXISTS `nevera_doj_audit_cleanup`$$

CREATE EVENT `nevera_doj_audit_cleanup`
ON SCHEDULE EVERY 1 WEEK
STARTS CURRENT_TIMESTAMP
DO
BEGIN
  DELETE FROM `doj_audit_log`
  WHERE `created_at` < DATE_SUB(NOW(), INTERVAL 90 DAY);
END$$

DELIMITER ;

-- ============================================================
--  11. FORM COUNTERS (doj_counters) — English form_type keys
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_counters` (
  `id`           INT AUTO_INCREMENT PRIMARY KEY,
  `form_type`    VARCHAR(60) NOT NULL UNIQUE,
  `prefix`       VARCHAR(10) NOT NULL,
  `year`         INT         NOT NULL DEFAULT 2026,
  `last_number`  INT         NOT NULL DEFAULT 0,
  INDEX `idx_form_type` (`form_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `doj_counters` (`form_type`, `prefix`, `year`, `last_number`) VALUES
  ('affidavit', 'AFF', YEAR(CURDATE()), 0),
  ('answer_to_complaint', 'ATC', YEAR(CURDATE()), 0),
  ('appearance_of_counsel', 'AOC', YEAR(CURDATE()), 0),
  ('appointment_of_counsel', 'APC', YEAR(CURDATE()), 0),
  ('arrest_warrant', 'AW', YEAR(CURDATE()), 0),
  ('arrest_warrant_denied', 'AWD', YEAR(CURDATE()), 0),
  ('bail_agreement', 'BA', YEAR(CURDATE()), 0),
  ('bond_order', 'BO', YEAR(CURDATE()), 0),
  ('civil_complaint', 'CV', YEAR(CURDATE()), 0),
  ('criminal_complaint', 'CC', YEAR(CURDATE()), 0),
  ('criminal_pre_filing', 'CPF', YEAR(CURDATE()), 0),
  ('judgment_civil', 'JC', YEAR(CURDATE()), 0),
  ('motion_contempt', 'MC', YEAR(CURDATE()), 0),
  ('motion_default_judgment', 'MDJ', YEAR(CURDATE()), 0),
  ('motion_enlargement_time', 'MET', YEAR(CURDATE()), 0),
  ('motion_pre_trial_conference', 'MPT', YEAR(CURDATE()), 0),
  ('motion_stipulated_dismissal', 'MSD', YEAR(CURDATE()), 0),
  ('motion_to_dismiss', 'MTD', YEAR(CURDATE()), 0),
  ('motion_to_reconsider', 'MTR', YEAR(CURDATE()), 0),
  ('name_change_request', 'NCR', YEAR(CURDATE()), 0),
  ('notice_of_hearing', 'NOH', YEAR(CURDATE()), 0),
  ('notice_of_suit', 'NOS', YEAR(CURDATE()), 0),
  ('order_denying_motion', 'ODM', YEAR(CURDATE()), 0),
  ('order_granting_motion', 'OGM', YEAR(CURDATE()), 0),
  ('order_of_dismissal', 'OOD', YEAR(CURDATE()), 0),
  ('proof_of_service', 'POS', YEAR(CURDATE()), 0),
  ('request_arrest_warrant', 'RAW', YEAR(CURDATE()), 0),
  ('request_search_seizure', 'RSS', YEAR(CURDATE()), 0),
  ('response_to_motion', 'RTM', YEAR(CURDATE()), 0),
  ('search_warrant', 'SW', YEAR(CURDATE()), 0),
  ('subpoena_duces_tecum', 'SDT', YEAR(CURDATE()), 0),
  ('subpoena_testify_civil', 'STC', YEAR(CURDATE()), 0),
  ('subpoena_testify_criminal', 'STK', YEAR(CURDATE()), 0),
  ('substitution_of_attorney', 'SOA', YEAR(CURDATE()), 0),
  ('supreme_court_order', 'SCO', YEAR(CURDATE()), 0)
ON DUPLICATE KEY UPDATE `prefix` = VALUES(`prefix`);

-- ============================================================
--  12. PENAL CODE — CATEGORIES (doj_law_categories)
--  Lookup table for NKZ penal code categories (1xx-9xx).
--  Used by server/sv_laws.lua.
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_law_categories` (
  `id`          INT AUTO_INCREMENT PRIMARY KEY,
  `title`       VARCHAR(100) NOT NULL,
  `title_hr`    VARCHAR(100) DEFAULT NULL,
  `title_de`    VARCHAR(100) DEFAULT NULL,
  `title_fr`    VARCHAR(100) DEFAULT NULL,
  `title_es`    VARCHAR(100) DEFAULT NULL,
  `description` TEXT         DEFAULT NULL,
  `description_hr` TEXT      DEFAULT NULL,
  `description_de` TEXT      DEFAULT NULL,
  `description_fr` TEXT      DEFAULT NULL,
  `description_es` TEXT      DEFAULT NULL,
  `color`       VARCHAR(20)  DEFAULT NULL,
  `icon`        VARCHAR(50)  DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  13. PENAL CODE — LAWS (doj_laws)
--  NKZ penal code articles. Used by server/sv_laws.lua.
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_laws` (
  `id`          INT AUTO_INCREMENT PRIMARY KEY,
  `code`        VARCHAR(20)  NOT NULL,
  `title`       VARCHAR(200) NOT NULL,
  `title_hr`    VARCHAR(200) DEFAULT NULL,
  `title_de`    VARCHAR(200) DEFAULT NULL,
  `title_fr`    VARCHAR(200) DEFAULT NULL,
  `title_es`    VARCHAR(200) DEFAULT NULL,
  `description` TEXT         DEFAULT NULL,
  `description_hr` TEXT      DEFAULT NULL,
  `description_de` TEXT      DEFAULT NULL,
  `description_fr` TEXT      DEFAULT NULL,
  `description_es` TEXT      DEFAULT NULL,
  `category_id` INT          DEFAULT NULL,
  `severity`    VARCHAR(30)  DEFAULT NULL,
  `min_fine`    INT          DEFAULT 0,
  `max_fine`    INT          DEFAULT 0,
  `min_jail`    INT          DEFAULT 0,
  `max_jail`    INT          DEFAULT 0,
  `points`      INT          DEFAULT 0,
  `active`      TINYINT(1)   DEFAULT 1,
  INDEX `idx_code`     (`code`),
  INDEX `idx_category` (`category_id`),
  CONSTRAINT `fk_laws_category` FOREIGN KEY (`category_id`)
    REFERENCES `doj_law_categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  14. CHARGES / PENAL CODE LINK (doj_charges)
--  Links charges on a case to a penal code article (doj_laws).
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_charges` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `case_id`         INT NOT NULL,
  `law_id`          INT NOT NULL,
  `fine_imposed`    INT DEFAULT 0,
  `jail_imposed`    INT DEFAULT 0,
  `status`          VARCHAR(30) DEFAULT 'charge',
  `note`            TEXT DEFAULT NULL,
  `created_by`      VARCHAR(100) DEFAULT NULL,
  `created_at`      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_case` (`case_id`),
  INDEX `idx_law`  (`law_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
--  15. COMMITMENT ORDERS (doj_commitment_orders)
--  Hard-RP: judge issues order on Guilty; custody executes → prison
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_commitment_orders` (
  `id`                    INT AUTO_INCREMENT PRIMARY KEY,
  `order_number`          VARCHAR(30)  UNIQUE NOT NULL,
  `case_number`           VARCHAR(30)  NOT NULL,
  `defendant_citizenid`   VARCHAR(100)  NOT NULL,
  `defendant_name`        VARCHAR(100) DEFAULT NULL,
  `minutes`               INT          NOT NULL DEFAULT 0,
  `status`                ENUM('pending','executed','cancelled') DEFAULT 'pending',
  `issued_by_citizenid`   VARCHAR(100)  NOT NULL,
  `issued_by_name`        VARCHAR(100) DEFAULT NULL,
  `executed_by_citizenid` VARCHAR(100)  DEFAULT NULL,
  `executed_by_name`      VARCHAR(100) DEFAULT NULL,
  `notes`                 TEXT         DEFAULT NULL,
  `issued_at`             TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `executed_at`           DATETIME    NULL DEFAULT NULL,
  INDEX `idx_status`            (`status`),
  INDEX `idx_defendant_status`  (`defendant_citizenid`, `status`),
  INDEX `idx_case`              (`case_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ############################################################
-- ##  07_judicial_police.sql
-- ############################################################

-- ============================================================
--  07_judicial_police.sql
--  Judicial Police module: court protection requests (optional,
--  high-risk trials only) + prisoner transport orders (prison ->
--  hearing). Safe on existing DBs — CREATE TABLE IF NOT EXISTS,
--  does NOT wipe data. Run after 01-06.
-- ============================================================

SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `doj_judicial_requests` (
  `id`                        INT AUTO_INCREMENT PRIMARY KEY,
  `request_number`            VARCHAR(30)  UNIQUE NOT NULL,
  `request_type`              VARCHAR(40) NOT NULL,
  `case_number`                VARCHAR(30)  DEFAULT NULL,
  `hearing_id`                  INT          DEFAULT NULL,
  `defendant_citizenid`        VARCHAR(100) DEFAULT NULL,
  `defendant_name`             VARCHAR(100) DEFAULT NULL,
  `scheduled_at`                DATETIME     NULL DEFAULT NULL,
  `location`                    VARCHAR(100) DEFAULT NULL,
  `loc_x`                       DOUBLE       DEFAULT NULL,
  `loc_y`                       DOUBLE       DEFAULT NULL,
  `loc_z`                       DOUBLE       DEFAULT NULL,
  `loc_label`                   VARCHAR(80)  DEFAULT NULL,
  `notes`                        TEXT         DEFAULT NULL,
  `units_json`                   TEXT         DEFAULT NULL,
  `escort`                       VARCHAR(20)  DEFAULT NULL,
  `high_risk`                    TINYINT(1)   NOT NULL DEFAULT 0,
  `status`                      ENUM('pending','acknowledged','assigned','completed','cancelled','expired') DEFAULT 'pending',

  `requested_by_citizenid`     VARCHAR(100) NOT NULL,
  `requested_by_name`          VARCHAR(100) DEFAULT NULL,

  `acknowledged_by_citizenid`  VARCHAR(100) DEFAULT NULL,
  `acknowledged_by_name`       VARCHAR(100) DEFAULT NULL,
  `acknowledged_by_license`    VARCHAR(80)  DEFAULT NULL,
  `acknowledged_at`             DATETIME     NULL DEFAULT NULL,

  `assigned_to`                 JSON         DEFAULT NULL,
  `assigned_by_citizenid`       VARCHAR(100) DEFAULT NULL,
  `assigned_by_name`            VARCHAR(100) DEFAULT NULL,
  `assigned_at`                  DATETIME     NULL DEFAULT NULL,

  `completed_by_citizenid`      VARCHAR(100) DEFAULT NULL,
  `completed_by_name`           VARCHAR(100) DEFAULT NULL,
  `completion_note`              TEXT         DEFAULT NULL,
  `completed_at`                  DATETIME     NULL DEFAULT NULL,

  `cancel_reason`                 TEXT         DEFAULT NULL,
  `requested_at`                   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,

  -- Single
  INDEX `idx_status`       (`status`),
  INDEX `idx_case`         (`case_number`),
  INDEX `idx_hearing`      (`hearing_id`),

  -- Composite
  -- "All pending/acknowledged requests of a type, newest first"
  INDEX `idx_type_status`  (`request_type`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Verify:
-- SHOW TABLES LIKE 'doj_judicial_requests';
-- DESCRIBE doj_judicial_requests;

-- ############################################################
-- ##  08_court_extras.sql
-- ############################################################

-- ============================================================
--  Nevera Court — Court services
--  Bar exam / licences · attorney appointments · DOJ treasury
--  appeals · expungement · plea deals · case evidence · hearing minutes
--
--  Run after 01–07. Safe to re-run.
-- ============================================================

-- 1) Bar exam / professional licences --------------------------------------
CREATE TABLE IF NOT EXISTS `doj_licenses` (
  `id`            INT AUTO_INCREMENT PRIMARY KEY,
  `citizenid`     VARCHAR(100) NOT NULL,
  `player_name`   VARCHAR(100) NOT NULL,
  `license_type`  VARCHAR(40)  NOT NULL,            -- key from Config.Exams.types (attorney, judge, …)
  `status`        ENUM('pending','active','denied','revoked') NOT NULL DEFAULT 'pending',
  `score`         INT          DEFAULT NULL,         -- exam score in %
  `license_number` VARCHAR(30) DEFAULT NULL,
  `decided_by`    VARCHAR(100) DEFAULT NULL,
  `decision_note` TEXT         DEFAULT NULL,
  `created_at`    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `decided_at`    DATETIME     NULL DEFAULT NULL,
  INDEX `idx_lic_cid_type` (`citizenid`, `license_type`),
  INDEX `idx_lic_status`   (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `doj_exam_attempts` (
  `id`            INT AUTO_INCREMENT PRIMARY KEY,
  `citizenid`     VARCHAR(100) NOT NULL,
  `license_type`  VARCHAR(40)  NOT NULL,
  `score`         INT          NOT NULL,
  `passed`        TINYINT(1)   NOT NULL DEFAULT 0,
  `created_at`    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_exam_cid` (`citizenid`, `license_type`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2) Attorney appointments ---------------------------------------------------
CREATE TABLE IF NOT EXISTS `doj_appointments` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `client_citizenid` VARCHAR(100) NOT NULL,
  `client_name`     VARCHAR(100) NOT NULL,
  `lawyer_citizenid` VARCHAR(100) NOT NULL,
  `lawyer_name`     VARCHAR(100) NOT NULL,
  `requested_time`  VARCHAR(60)  NOT NULL,           -- free text (e.g. "Friday 20:00")
  `reason`          TEXT         DEFAULT NULL,
  `status`          ENUM('pending','accepted','declined','rescheduled','cancelled','done') NOT NULL DEFAULT 'pending',
  `lawyer_note`     TEXT         DEFAULT NULL,
  `created_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `updated_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX `idx_appt_lawyer` (`lawyer_citizenid`, `status`),
  INDEX `idx_appt_client` (`client_citizenid`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3) DOJ treasury ledger (fines, fees, forfeited bail) -----------------------
CREATE TABLE IF NOT EXISTS `doj_treasury` (
  `id`           INT AUTO_INCREMENT PRIMARY KEY,
  `amount`       INT          NOT NULL,              -- + deposit / - withdrawal
  `source_type`  VARCHAR(30)  NOT NULL,              -- fine | fee | bail_forfeit | withdrawal | manual
  `reference`    VARCHAR(60)  DEFAULT NULL,          -- case number / form type / …
  `note`         VARCHAR(255) DEFAULT NULL,
  `by_citizenid` VARCHAR(100) DEFAULT NULL,
  `created_at`   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_treasury_date` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4) Appeals to the Supreme Court -------------------------------------------
CREATE TABLE IF NOT EXISTS `doj_appeals` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`     VARCHAR(30)  NOT NULL,
  `filed_by_citizenid` VARCHAR(100) NOT NULL,
  `filed_by_name`   VARCHAR(100) NOT NULL,
  `filed_by_role`   VARCHAR(30)  NOT NULL,
  `grounds`         TEXT         NOT NULL,
  `status`          ENUM('pending','granted','denied','withdrawn') NOT NULL DEFAULT 'pending',
  `decided_by`      VARCHAR(100) DEFAULT NULL,
  `decision_note`   TEXT         DEFAULT NULL,
  `created_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `decided_at`      DATETIME     NULL DEFAULT NULL,
  INDEX `idx_appeal_case`   (`case_number`),
  INDEX `idx_appeal_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5) Expungement (clearing a conviction from the record) --------------------
CREATE TABLE IF NOT EXISTS `doj_expungements` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`     VARCHAR(30)  NOT NULL,
  `citizenid`       VARCHAR(100) NOT NULL,
  `player_name`     VARCHAR(100) NOT NULL,
  `reason`          TEXT         NOT NULL,
  `status`          ENUM('pending','granted','denied') NOT NULL DEFAULT 'pending',
  `decided_by`      VARCHAR(100) DEFAULT NULL,
  `decision_note`   TEXT         DEFAULT NULL,
  `created_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `decided_at`      DATETIME     NULL DEFAULT NULL,
  INDEX `idx_exp_cid`    (`citizenid`),
  INDEX `idx_exp_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- expunged flag on cases (works on MySQL 5.7/8 and MariaDB; skipped if it already exists)
SET @nc_col := (SELECT COUNT(*) FROM information_schema.COLUMNS
                WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doj_cases' AND COLUMN_NAME = 'expunged');
SET @nc_sql := IF(@nc_col = 0,
    'ALTER TABLE `doj_cases` ADD COLUMN `expunged` TINYINT(1) NOT NULL DEFAULT 0',
    'SELECT 1');
PREPARE nc_stmt FROM @nc_sql;
EXECUTE nc_stmt;
DEALLOCATE PREPARE nc_stmt;

-- 6) Plea deals --------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `doj_plea_deals` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`     VARCHAR(30)  NOT NULL,
  `offered_by_citizenid` VARCHAR(100) NOT NULL,
  `offered_by_name` VARCHAR(100) NOT NULL,
  `charges_text`    TEXT         NOT NULL,           -- reduced charges agreed on
  `fine_amount`     INT          NOT NULL DEFAULT 0,
  `prison_minutes`  INT          NOT NULL DEFAULT 0,
  `terms`           TEXT         DEFAULT NULL,
  `status`          ENUM('offered','accepted','rejected','approved','denied','withdrawn') NOT NULL DEFAULT 'offered',
  `answered_by`     VARCHAR(100) DEFAULT NULL,
  `decided_by`      VARCHAR(100) DEFAULT NULL,
  `decision_note`   TEXT         DEFAULT NULL,
  `created_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `updated_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX `idx_plea_case`   (`case_number`),
  INDEX `idx_plea_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 7) Evidence linked to a case ----------------------------------------------
CREATE TABLE IF NOT EXISTS `doj_case_evidence` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`     VARCHAR(30)  NOT NULL,
  `kind`            ENUM('image','video','link','note') NOT NULL DEFAULT 'image',
  `url`             VARCHAR(600) DEFAULT NULL,
  `title`           VARCHAR(120) NOT NULL,
  `description`     TEXT         DEFAULT NULL,
  `added_by_citizenid` VARCHAR(100) NOT NULL,
  `added_by_name`   VARCHAR(100) NOT NULL,
  `added_by_role`   VARCHAR(30)  NOT NULL,
  `removed`         TINYINT(1)   NOT NULL DEFAULT 0,
  `created_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_ev_case` (`case_number`, `removed`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 8) Courtroom sessions + minutes (transcript) ------------------------------
CREATE TABLE IF NOT EXISTS `doj_court_sessions` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`     VARCHAR(30)  DEFAULT NULL,
  `judge_citizenid` VARCHAR(100) NOT NULL,
  `judge_name`      VARCHAR(100) NOT NULL,
  `started_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `ended_at`        DATETIME     NULL DEFAULT NULL,
  INDEX `idx_sess_case` (`case_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `doj_court_minutes` (
  `id`              INT AUTO_INCREMENT PRIMARY KEY,
  `session_id`      INT          NOT NULL,
  `kind`            VARCHAR(20)  NOT NULL DEFAULT 'entry',  -- entry | event | chat
  `speaker`         VARCHAR(100) DEFAULT NULL,
  `text`            TEXT         NOT NULL,
  `created_at`      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_min_session` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ############################################################
-- ##  09_court_procedure.sql
-- ############################################################

-- ============================================================
--  Nevera Court — Court procedure
--  Arraignment / plea · public defender · bench warrants
--  probation & community service · restraining orders
--  pre-trial detention limits · contempt of court
--
--  Run after 01–08. Safe to re-run.
-- ============================================================

-- plea entered at the arraignment (works on MySQL 5.7/8 and MariaDB)
SET @nc_col := (SELECT COUNT(*) FROM information_schema.COLUMNS
                WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doj_cases' AND COLUMN_NAME = 'plea');
SET @nc_sql := IF(@nc_col = 0,
    'ALTER TABLE `doj_cases` ADD COLUMN `plea` VARCHAR(20) DEFAULT NULL, ADD COLUMN `plea_at` DATETIME NULL DEFAULT NULL',
    'SELECT 1');
PREPARE nc_stmt FROM @nc_sql;
EXECUTE nc_stmt;
DEALLOCATE PREPARE nc_stmt;

-- Probation / community service (alternative sentences)
CREATE TABLE IF NOT EXISTS `doj_alt_sentences` (
  `id`                 INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`        VARCHAR(30)  DEFAULT NULL,
  `citizenid`          VARCHAR(100) NOT NULL,
  `player_name`        VARCHAR(100) NOT NULL,
  `kind`               ENUM('probation','community_service') NOT NULL,
  `conditions`         TEXT         DEFAULT NULL,
  `tasks_total`        INT          NOT NULL DEFAULT 0,
  `tasks_done`         INT          NOT NULL DEFAULT 0,
  `suspended_minutes`  INT          NOT NULL DEFAULT 0,   -- prison if violated / not completed
  `suspended_fine`     INT          NOT NULL DEFAULT 0,
  `ends_at`            DATETIME     NOT NULL,
  `status`             ENUM('active','completed','revoked') NOT NULL DEFAULT 'active',
  `revoke_reason`      TEXT         DEFAULT NULL,
  `issued_by`          VARCHAR(100) NOT NULL,
  `created_at`         TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_alt_cid`    (`citizenid`, `status`),
  INDEX `idx_alt_status` (`status`, `ends_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Restraining orders
CREATE TABLE IF NOT EXISTS `doj_restraining_orders` (
  `id`               INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`      VARCHAR(30)  DEFAULT NULL,
  `protected_cid`    VARCHAR(100) NOT NULL,
  `protected_name`   VARCHAR(100) NOT NULL,
  `restrained_cid`   VARCHAR(100) NOT NULL,
  `restrained_name`  VARCHAR(100) NOT NULL,
  `radius`           INT          NOT NULL DEFAULT 50,
  `reason`           TEXT         DEFAULT NULL,
  `ends_at`          DATETIME     NOT NULL,
  `status`           ENUM('active','expired','lifted') NOT NULL DEFAULT 'active',
  `violations`       INT          NOT NULL DEFAULT 0,
  `issued_by`        VARCHAR(100) NOT NULL,
  `created_at`       TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_ro_status` (`status`, `ends_at`),
  INDEX `idx_ro_restrained` (`restrained_cid`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Pre-trial detention (HUT) time limits
CREATE TABLE IF NOT EXISTS `doj_detention` (
  `id`            INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`   VARCHAR(30)  NOT NULL,
  `citizenid`     VARCHAR(100) NOT NULL,
  `started_at`    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  `expires_at`    DATETIME     NOT NULL,
  `extensions`    INT          NOT NULL DEFAULT 0,
  `warned`        TINYINT(1)   NOT NULL DEFAULT 0,
  `status`        ENUM('active','expired','released','converted') NOT NULL DEFAULT 'active',
  INDEX `idx_det_status` (`status`, `expires_at`),
  INDEX `idx_det_case`   (`case_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ############################################################
-- ##  10_house_arrest.sql
-- ############################################################

-- ============================================================
--  Nevera Court — House arrest + ankle monitor
--  Run after 01–09. Safe to re-run.
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_house_arrest` (
  `id`                 INT AUTO_INCREMENT PRIMARY KEY,
  `case_number`        VARCHAR(30)  DEFAULT NULL,
  `citizenid`          VARCHAR(100) NOT NULL,
  `player_name`        VARCHAR(100) NOT NULL,
  `home_x`             DOUBLE       NOT NULL,
  `home_y`             DOUBLE       NOT NULL,
  `home_z`             DOUBLE       NOT NULL,
  `radius`             INT          NOT NULL DEFAULT 100,
  `conditions`         TEXT         DEFAULT NULL,
  `suspended_minutes`  INT          NOT NULL DEFAULT 0,   -- prison if revoked
  `suspended_fine`     INT          NOT NULL DEFAULT 0,
  `violations`         INT          NOT NULL DEFAULT 0,
  `last_x`             DOUBLE       DEFAULT NULL,
  `last_y`             DOUBLE       DEFAULT NULL,
  `last_z`             DOUBLE       DEFAULT NULL,
  `last_seen`          DATETIME     DEFAULT NULL,
  `ends_at`            DATETIME     NOT NULL,
  `status`             ENUM('active','completed','revoked','cut','lifted') NOT NULL DEFAULT 'active',
  `end_reason`         TEXT         DEFAULT NULL,
  `issued_by`          VARCHAR(100) NOT NULL,
  `created_at`         TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_ha_cid`    (`citizenid`, `status`),
  INDEX `idx_ha_status` (`status`, `ends_at`),
  INDEX `idx_ha_case`   (`case_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ############################################################
-- ##  11_db_editor.sql
-- ############################################################

-- ============================================================
--  Nevera Court — database editor history
--  Run after 01–10. Safe to re-run.
--  The game client never sends SQL. The server writes one row
--  here before every allowed change, and restore writes another.
-- ============================================================

CREATE TABLE IF NOT EXISTS `doj_db_history` (
  `id`            INT AUTO_INCREMENT PRIMARY KEY,
  `table_name`    VARCHAR(64)  NOT NULL,
  `row_id`        INT          NOT NULL,
  `column`        VARCHAR(64)  NOT NULL,
  `old_value`     TEXT         DEFAULT NULL,
  `new_value`     TEXT         DEFAULT NULL,
  `action`        ENUM('update','delete','insert','restore') NOT NULL,
  `by_citizenid`  VARCHAR(100) NOT NULL,
  `by_name`       VARCHAR(100) DEFAULT NULL,
  `created_at`    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_dbhist_row`  (`table_name`, `row_id`, `id`),
  INDEX `idx_dbhist_date` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ############################################################
-- ##  12_judicial_routing.sql
-- ############################################################

-- ============================================================
--  12_judicial_routing.sql
--  Existing databases: request types are no longer a fixed ENUM,
--  and each request stores the units the judge ticked, the jail
--  escort mode, and the high-risk flag.
--  Safe to run more than once. Does not wipe rows.
--  Run after 07_judicial_police.sql.
-- ============================================================

SET NAMES utf8mb4;

ALTER TABLE `doj_judicial_requests`
  MODIFY `request_type` VARCHAR(40) NOT NULL;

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

CALL nevera_add_col_if_missing('doj_judicial_requests', 'units_json', 'TEXT DEFAULT NULL');
CALL nevera_add_col_if_missing('doj_judicial_requests', 'escort', 'VARCHAR(20) DEFAULT NULL');
CALL nevera_add_col_if_missing('doj_judicial_requests', 'high_risk', 'TINYINT(1) NOT NULL DEFAULT 0');

DROP PROCEDURE IF EXISTS `nevera_add_col_if_missing`;

-- ############################################################
-- ##  13_judicial_route.sql
-- ############################################################

-- ============================================================
--  13_judicial_route.sql
--  Store a real map point on each judicial request so the
--  officer who claims it can get a GPS route.
--  Safe to run more than once. Does not wipe rows.
--  Run after 12_judicial_routing.sql.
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

CALL nevera_add_col_if_missing('doj_judicial_requests', 'loc_x', 'DOUBLE DEFAULT NULL');
CALL nevera_add_col_if_missing('doj_judicial_requests', 'loc_y', 'DOUBLE DEFAULT NULL');
CALL nevera_add_col_if_missing('doj_judicial_requests', 'loc_z', 'DOUBLE DEFAULT NULL');
CALL nevera_add_col_if_missing('doj_judicial_requests', 'loc_label', 'VARCHAR(80) DEFAULT NULL');

DROP PROCEDURE IF EXISTS `nevera_add_col_if_missing`;

-- ############################################################
-- ##  14_judicial_expire.sql
-- ############################################################

-- ============================================================
--  14_judicial_expire.sql
--  Allow status 'expired' on judicial requests.
--  Safe to run more than once. Does not wipe rows.
--  Run after 13_judicial_route.sql.
-- ============================================================

SET NAMES utf8mb4;

ALTER TABLE `doj_judicial_requests`
  MODIFY `status` ENUM(
    'pending',
    'acknowledged',
    'assigned',
    'completed',
    'cancelled',
    'expired'
  ) NOT NULL DEFAULT 'pending';
