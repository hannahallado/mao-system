

CREATE DATABASE IF NOT EXISTS `db_mao_system` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `db_mao_system`;
DROP TEMPORARY TABLE IF EXISTS `_mao_dump_new_tables`;
CREATE TEMPORARY TABLE `_mao_dump_new_tables` (`table_name` varchar(64) NOT NULL PRIMARY KEY);

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci */;


INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'assistance_records' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'assistance_records');
CREATE TABLE IF NOT EXISTS `assistance_records` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `assistance_no` varchar(20) NOT NULL,
  `program_beneficiary_id` int(10) UNSIGNED NOT NULL,
  `assistance_type_id` int(10) UNSIGNED DEFAULT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `unit_value` decimal(12,2) DEFAULT NULL,
  `total_value` decimal(14,2) DEFAULT NULL,
  `date_distributed` date NOT NULL,
  `ack_receipt_no` varchar(40) DEFAULT NULL,
  `released_by` varchar(120) DEFAULT NULL,
  `duplicate_flag` tinyint(1) NOT NULL DEFAULT 0,
  `override_reason` varchar(255) DEFAULT NULL,
  `recorded_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'assistance_types' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'assistance_types');
CREATE TABLE IF NOT EXISTS `assistance_types` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `name` varchar(80) NOT NULL,
  `category` enum('seeds','fertilizer','machinery','livestock','boat','fishing_gear','cash','insurance','livelihood','training','other') NOT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `duplicate_window_months` smallint(5) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'audit_logs' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'audit_logs');
CREATE TABLE IF NOT EXISTS `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `action` enum('create','update','archive','override') NOT NULL,
  `table_name` varchar(60) NOT NULL,
  `record_id` int(10) UNSIGNED NOT NULL,
  `old_values` longtext DEFAULT NULL,
  `new_values` longtext DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'barangays' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'barangays');
CREATE TABLE IF NOT EXISTS `barangays` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `name` varchar(80) NOT NULL,
  `psgc_code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'damage_reports' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'damage_reports');
CREATE TABLE IF NOT EXISTS `damage_reports` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `profile_id` int(10) UNSIGNED DEFAULT NULL,
  `farm_id` int(10) UNSIGNED DEFAULT NULL,
  `fishery_asset_id` int(10) UNSIGNED DEFAULT NULL,
  `barangay_id` int(10) UNSIGNED NOT NULL,
  `date_occurred` date NOT NULL,
  `cause_type` varchar(20) NOT NULL,
  `calamity_name` varchar(120) DEFAULT NULL,
  `commodity` varchar(40) NOT NULL,
  `affected_area_ha` decimal(10,4) DEFAULT NULL,
  `estimated_loss` decimal(14,2) DEFAULT NULL,
  `severity` varchar(10) NOT NULL,
  `action_taken` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'equipment' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'equipment');
CREATE TABLE IF NOT EXISTS `equipment` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `equipment_type` varchar(40) NOT NULL,
  `description` varchar(150) DEFAULT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `item_condition` varchar(20) NOT NULL DEFAULT 'good',
  `ownership` varchar(20) NOT NULL,
  `profile_id` int(10) UNSIGNED DEFAULT NULL,
  `organization_id` int(10) UNSIGNED DEFAULT NULL,
  `barangay_id` int(10) UNSIGNED NOT NULL,
  `date_acquired` date DEFAULT NULL,
  `source` varchar(120) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'farming_profiles' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'farming_profiles');
CREATE TABLE IF NOT EXISTS `farming_profiles` (
  `id` int(10) UNSIGNED NOT NULL,
  `farm_barangay_id` int(10) UNSIGNED DEFAULT NULL,
  `farm_address_detail` varchar(150) DEFAULT NULL,
  `rsbsa_no` varchar(30) DEFAULT NULL,
  `status` enum('active','inactive','transferred','deceased') NOT NULL DEFAULT 'active',
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'farms' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'farms');
CREATE TABLE IF NOT EXISTS `farms` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `farm_name` varchar(120) NOT NULL,
  `barangay_id` int(10) UNSIGNED NOT NULL,
  `area_ha` decimal(10,4) NOT NULL,
  `commodity` varchar(40) NOT NULL,
  `water_source` varchar(20) DEFAULT NULL,
  `tenure` varchar(20) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `boundary_geojson` longtext DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'fishery_assets' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'fishery_assets');
CREATE TABLE IF NOT EXISTS `fishery_assets` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `asset_type` varchar(20) NOT NULL,
  `name` varchar(120) NOT NULL,
  `registration_no` varchar(40) DEFAULT NULL,
  `barangay_id` int(10) UNSIGNED NOT NULL,
  `size_capacity` varchar(60) DEFAULT NULL,
  `area_ha` decimal(10,4) DEFAULT NULL,
  `species` varchar(60) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'operational',
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'fishery_profiles' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'fishery_profiles');
CREATE TABLE IF NOT EXISTS `fishery_profiles` (
  `id` int(10) UNSIGNED NOT NULL,
  `fishery_barangay_id` int(10) UNSIGNED DEFAULT NULL,
  `fishery_address_detail` varchar(150) DEFAULT NULL,
  `rsbsa_no` varchar(30) DEFAULT NULL,
  `fishr_no` varchar(30) DEFAULT NULL,
  `status` enum('active','inactive','transferred','deceased') NOT NULL DEFAULT 'active',
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'id_sequences' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'id_sequences');
CREATE TABLE IF NOT EXISTS `id_sequences` (
  `prefix` varchar(10) NOT NULL,
  `year` smallint(6) NOT NULL,
  `last_number` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'livestock_records' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'livestock_records');
CREATE TABLE IF NOT EXISTS `livestock_records` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `barangay_id` int(10) UNSIGNED NOT NULL,
  `category` varchar(20) NOT NULL,
  `species` varchar(30) NOT NULL,
  `head_count` int(10) UNSIGNED NOT NULL,
  `purpose` varchar(30) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'notification_reads' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'notification_reads');
CREATE TABLE IF NOT EXISTS `notification_reads` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `notif_key` varchar(100) NOT NULL,
  `read_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'organizations' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'organizations');
CREATE TABLE IF NOT EXISTS `organizations` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `name` varchar(150) NOT NULL,
  `org_type` varchar(40) NOT NULL,
  `barangay_id` int(10) UNSIGNED DEFAULT NULL,
  `registration_no` varchar(60) DEFAULT NULL,
  `registering_agency` varchar(40) DEFAULT NULL,
  `date_established` date DEFAULT NULL,
  `contact_no` varchar(20) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'organization_members' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'organization_members');
CREATE TABLE IF NOT EXISTS `organization_members` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `position` varchar(40) NOT NULL DEFAULT 'Member',
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'production_records' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'production_records');
CREATE TABLE IF NOT EXISTS `production_records` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `farm_id` int(10) UNSIGNED DEFAULT NULL,
  `barangay_id` int(10) UNSIGNED NOT NULL,
  `commodity` varchar(40) NOT NULL,
  `season` varchar(10) NOT NULL,
  `period_month` char(7) NOT NULL,
  `period_half` tinyint(1) UNSIGNED NOT NULL,
  `area_planted_ha` decimal(10,4) DEFAULT NULL,
  `area_harvested_ha` decimal(10,4) DEFAULT NULL,
  `volume` decimal(12,2) DEFAULT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `farm_gate_price` decimal(10,2) DEFAULT NULL,
  `date_monitored` date NOT NULL,
  `monitored_by` varchar(120) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'profiles' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'profiles');
CREATE TABLE IF NOT EXISTS `profiles` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `last_name` varchar(60) NOT NULL,
  `first_name` varchar(60) NOT NULL,
  `middle_name` varchar(60) DEFAULT NULL,
  `suffix` varchar(10) DEFAULT NULL,
  `sex` enum('Male','Female') NOT NULL,
  `birthdate` date DEFAULT NULL,
  `contact_no` varchar(20) DEFAULT NULL,
  `barangay_id` int(10) UNSIGNED NOT NULL,
  `address_detail` varchar(150) DEFAULT NULL,
  `status` enum('active','inactive','transferred','deceased') NOT NULL DEFAULT 'active',
  `name_key` varchar(140) NOT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'programs' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'programs');
CREATE TABLE IF NOT EXISTS `programs` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `program_no` varchar(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `objectives` text DEFAULT NULL,
  `source_agency` varchar(60) NOT NULL,
  `year` smallint(5) UNSIGNED NOT NULL,
  `allocation_amount` decimal(14,2) DEFAULT NULL,
  `target_beneficiaries` int(10) UNSIGNED DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('planned','ongoing','completed') NOT NULL DEFAULT 'planned',
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'program_beneficiaries' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'program_beneficiaries');
CREATE TABLE IF NOT EXISTS `program_beneficiaries` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `program_id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `status` enum('identified','validated','approved','served','removed') NOT NULL DEFAULT 'identified',
  `remarks` varchar(255) DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'program_unit_allocations' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'program_unit_allocations');
CREATE TABLE IF NOT EXISTS `program_unit_allocations` (
  `id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `program_id` int(10) UNSIGNED NOT NULL,
  `unit` varchar(100) NOT NULL,
  `allocated_amount` decimal(14,2) NOT NULL,
  `unit_value` decimal(14,2) DEFAULT NULL,
  `total_allocated_value` decimal(14,2) GENERATED ALWAYS AS (`allocated_amount` * coalesce(`unit_value`,0)) STORED,
  `distributed_amount` decimal(14,2) DEFAULT 0.00,
  `distributed_value` decimal(14,2) DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'sectors' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'sectors');
CREATE TABLE IF NOT EXISTS `sectors` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `name` varchar(255) NOT NULL,
  `code` varchar(50) NOT NULL,
  `category` varchar(50) DEFAULT NULL COMMENT 'Module category: crops, livestock_poultry, fisheries',
  `description` text DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'settings' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'settings');
CREATE TABLE IF NOT EXISTS `settings` (
  `setting_key` varchar(60) NOT NULL,
  `setting_value` varchar(255) DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'trainings' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'trainings');
CREATE TABLE IF NOT EXISTS `trainings` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `title` varchar(150) NOT NULL,
  `activity_type` varchar(30) NOT NULL,
  `date_held` date NOT NULL,
  `venue` varchar(150) DEFAULT NULL,
  `barangay_id` int(10) UNSIGNED DEFAULT NULL,
  `topic` varchar(150) DEFAULT NULL,
  `resource_person` varchar(120) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'training_participants' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'training_participants');
CREATE TABLE IF NOT EXISTS `training_participants` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `training_id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'users' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'users');
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `full_name` varchar(120) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `avatar` varchar(120) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL COMMENT 'Hashed password using bcrypt. Null for accounts with temporary passwords not yet set.',
  `password_status` varchar(50) DEFAULT NULL COMMENT 'Password status: "active" (normal), "needs_change" (temporary password, must change on login), null (legacy)',
  `deactivation_reason` varchar(255) DEFAULT NULL COMMENT 'Reason for account deactivation, populated when account is deactivated',
  `deactivated_at` datetime DEFAULT NULL COMMENT 'Timestamp when account was deactivated, NULL if account is active',
  `deactivated_by` int(10) UNSIGNED DEFAULT NULL COMMENT 'Foreign key to users.id - which agriculturist deactivated this account',
  `role` enum('technician','agriculturist') NOT NULL DEFAULT 'technician',
  `sector` enum('crops','livestock_poultry','fisheries','all') NOT NULL DEFAULT 'all',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

ALTER TABLE `users`
  ADD COLUMN IF NOT EXISTS `avatar` varchar(120) DEFAULT NULL AFTER `email`;




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'user_audit' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'user_audit');
CREATE TABLE IF NOT EXISTS `user_audit` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `user_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'User being audited (nullable for deleted users)',
  `action` enum('created','password_changed','sectors_assigned','sectors_removed','deactivated','reactivated') NOT NULL COMMENT 'Type of user lifecycle event',
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Previous values (nullable)' CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'New values (nullable)' CHECK (json_valid(`new_values`)),
  `actor_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'User who performed the action (nullable)',
  `reason` varchar(255) DEFAULT NULL COMMENT 'Reason for the action',
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT 'When this audit event was recorded'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Immutable audit trail of user lifecycle events';




INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'user_sectors' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'user_sectors');
CREATE TABLE IF NOT EXISTS `user_sectors` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `user_id` int(10) UNSIGNED NOT NULL,
  `sector_id` int(10) UNSIGNED NOT NULL,
  `assigned_by` int(10) UNSIGNED DEFAULT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `removed_at` datetime DEFAULT NULL,
  `removal_reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;




DROP PROCEDURE IF EXISTS `_mao_dump_add_index_if_missing`;
DROP PROCEDURE IF EXISTS `_mao_dump_add_fk_if_missing`;
DELIMITER //
CREATE PROCEDURE `_mao_dump_add_index_if_missing`(IN p_table_name VARCHAR(64), IN p_index_name VARCHAR(64), IN p_index_clause TEXT)
BEGIN
  IF EXISTS (SELECT 1 FROM `_mao_dump_new_tables` WHERE `table_name` = p_table_name)
     AND NOT EXISTS (SELECT 1 FROM information_schema.statistics WHERE table_schema = DATABASE() AND table_name = p_table_name AND index_name = p_index_name) THEN
    SET @mao_dump_ddl = CONCAT('ALTER TABLE `', p_table_name, '` ', p_index_clause);
    PREPARE mao_dump_stmt FROM @mao_dump_ddl;
    EXECUTE mao_dump_stmt;
    DEALLOCATE PREPARE mao_dump_stmt;
  END IF;
END//
CREATE PROCEDURE `_mao_dump_add_fk_if_missing`(IN p_table_name VARCHAR(64), IN p_constraint_name VARCHAR(64), IN p_constraint_clause TEXT)
BEGIN
  IF EXISTS (SELECT 1 FROM `_mao_dump_new_tables` WHERE `table_name` = p_table_name)
     AND NOT EXISTS (SELECT 1 FROM information_schema.table_constraints WHERE constraint_schema = DATABASE() AND table_name = p_table_name AND constraint_name = p_constraint_name AND constraint_type = 'FOREIGN KEY') THEN
    SET @mao_dump_ddl = CONCAT('ALTER TABLE `', p_table_name, '` ', p_constraint_clause);
    PREPARE mao_dump_stmt FROM @mao_dump_ddl;
    EXECUTE mao_dump_stmt;
    DEALLOCATE PREPARE mao_dump_stmt;
  END IF;
END//
DELIMITER ;


CALL `_mao_dump_add_index_if_missing`('assistance_records', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('assistance_records', 'assistance_no', 'ADD UNIQUE KEY `assistance_no` (`assistance_no`)');
CALL `_mao_dump_add_index_if_missing`('assistance_records', 'idx_ar_beneficiary_type', 'ADD KEY `idx_ar_beneficiary_type` (`program_beneficiary_id`,`assistance_type_id`,`date_distributed`)');
CALL `_mao_dump_add_index_if_missing`('assistance_records', 'idx_ar_date', 'ADD KEY `idx_ar_date` (`date_distributed`)');
CALL `_mao_dump_add_index_if_missing`('assistance_records', 'idx_ar_flag', 'ADD KEY `idx_ar_flag` (`duplicate_flag`)');
CALL `_mao_dump_add_index_if_missing`('assistance_records', 'fk_ar_type', 'ADD KEY `fk_ar_type` (`assistance_type_id`)');
CALL `_mao_dump_add_index_if_missing`('assistance_records', 'fk_ar_recorded_by', 'ADD KEY `fk_ar_recorded_by` (`recorded_by`)');
CALL `_mao_dump_add_index_if_missing`('assistance_types', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('assistance_types', 'name', 'ADD UNIQUE KEY `name` (`name`)');
CALL `_mao_dump_add_index_if_missing`('audit_logs', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('audit_logs', 'idx_audit_record', 'ADD KEY `idx_audit_record` (`table_name`,`record_id`)');
CALL `_mao_dump_add_index_if_missing`('audit_logs', 'idx_audit_user', 'ADD KEY `idx_audit_user` (`user_id`)');
CALL `_mao_dump_add_index_if_missing`('barangays', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('barangays', 'name', 'ADD UNIQUE KEY `name` (`name`)');
CALL `_mao_dump_add_index_if_missing`('damage_reports', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('damage_reports', 'idx_dm_profile', 'ADD KEY `idx_dm_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('damage_reports', 'idx_dm_farm', 'ADD KEY `idx_dm_farm` (`farm_id`)');
CALL `_mao_dump_add_index_if_missing`('damage_reports', 'idx_dm_fishery_asset', 'ADD KEY `idx_dm_fishery_asset` (`fishery_asset_id`)');
CALL `_mao_dump_add_index_if_missing`('damage_reports', 'idx_dm_barangay', 'ADD KEY `idx_dm_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('damage_reports', 'idx_dm_date', 'ADD KEY `idx_dm_date` (`date_occurred`)');
CALL `_mao_dump_add_index_if_missing`('damage_reports', 'fk_dm_created_by', 'ADD KEY `fk_dm_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('equipment', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('equipment', 'idx_eq_type', 'ADD KEY `idx_eq_type` (`equipment_type`)');
CALL `_mao_dump_add_index_if_missing`('equipment', 'idx_eq_profile', 'ADD KEY `idx_eq_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('equipment', 'idx_eq_org', 'ADD KEY `idx_eq_org` (`organization_id`)');
CALL `_mao_dump_add_index_if_missing`('equipment', 'idx_eq_barangay', 'ADD KEY `idx_eq_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('equipment', 'fk_eq_created_by', 'ADD KEY `fk_eq_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('farming_profiles', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('farming_profiles', 'rsbsa_no', 'ADD UNIQUE KEY `rsbsa_no` (`rsbsa_no`)');
CALL `_mao_dump_add_index_if_missing`('farming_profiles', 'idx_farming_status', 'ADD KEY `idx_farming_status` (`status`)');
CALL `_mao_dump_add_index_if_missing`('farming_profiles', 'idx_farming_profiles_barangay', 'ADD KEY `idx_farming_profiles_barangay` (`farm_barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('farming_profiles', 'fk_farming_profiles_created_by', 'ADD KEY `fk_farming_profiles_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('farms', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('farms', 'idx_farm_profile', 'ADD KEY `idx_farm_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('farms', 'idx_farm_barangay', 'ADD KEY `idx_farm_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('farms', 'idx_farm_commodity', 'ADD KEY `idx_farm_commodity` (`commodity`)');
CALL `_mao_dump_add_index_if_missing`('farms', 'fk_farm_created_by', 'ADD KEY `fk_farm_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('fishery_assets', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('fishery_assets', 'idx_fa_profile', 'ADD KEY `idx_fa_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('fishery_assets', 'idx_fa_barangay', 'ADD KEY `idx_fa_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('fishery_assets', 'idx_fa_type', 'ADD KEY `idx_fa_type` (`asset_type`)');
CALL `_mao_dump_add_index_if_missing`('fishery_assets', 'fk_fa_created_by', 'ADD KEY `fk_fa_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('fishery_profiles', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('fishery_profiles', 'rsbsa_no', 'ADD UNIQUE KEY `rsbsa_no` (`rsbsa_no`)');
CALL `_mao_dump_add_index_if_missing`('fishery_profiles', 'fishr_no', 'ADD UNIQUE KEY `fishr_no` (`fishr_no`)');
CALL `_mao_dump_add_index_if_missing`('fishery_profiles', 'idx_fishery_status', 'ADD KEY `idx_fishery_status` (`status`)');
CALL `_mao_dump_add_index_if_missing`('fishery_profiles', 'idx_fishery_profiles_barangay', 'ADD KEY `idx_fishery_profiles_barangay` (`fishery_barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('fishery_profiles', 'fk_fishery_profiles_created_by', 'ADD KEY `fk_fishery_profiles_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('id_sequences', 'PRIMARY', 'ADD PRIMARY KEY (`prefix`,`year`)');
CALL `_mao_dump_add_index_if_missing`('livestock_records', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('livestock_records', 'idx_ls_profile', 'ADD KEY `idx_ls_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('livestock_records', 'idx_ls_barangay', 'ADD KEY `idx_ls_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('livestock_records', 'idx_ls_species', 'ADD KEY `idx_ls_species` (`species`)');
CALL `_mao_dump_add_index_if_missing`('livestock_records', 'fk_ls_created_by', 'ADD KEY `fk_ls_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('notification_reads', 'PRIMARY', 'ADD PRIMARY KEY (`user_id`,`notif_key`)');
CALL `_mao_dump_add_index_if_missing`('organizations', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('organizations', 'idx_org_barangay', 'ADD KEY `idx_org_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('organizations', 'idx_org_type', 'ADD KEY `idx_org_type` (`org_type`)');
CALL `_mao_dump_add_index_if_missing`('organizations', 'fk_org_created_by', 'ADD KEY `fk_org_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('organization_members', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('organization_members', 'uq_org_member', 'ADD UNIQUE KEY `uq_org_member` (`organization_id`,`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('organization_members', 'idx_org_member_profile', 'ADD KEY `idx_org_member_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('production_records', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('production_records', 'idx_pr_profile', 'ADD KEY `idx_pr_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('production_records', 'idx_pr_farm', 'ADD KEY `idx_pr_farm` (`farm_id`)');
CALL `_mao_dump_add_index_if_missing`('production_records', 'idx_pr_barangay', 'ADD KEY `idx_pr_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('production_records', 'idx_pr_period', 'ADD KEY `idx_pr_period` (`period_month`,`period_half`)');
CALL `_mao_dump_add_index_if_missing`('production_records', 'idx_pr_commodity', 'ADD KEY `idx_pr_commodity` (`commodity`)');
CALL `_mao_dump_add_index_if_missing`('production_records', 'fk_pr_created_by', 'ADD KEY `fk_pr_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('profiles', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('profiles', 'idx_profiles_name', 'ADD KEY `idx_profiles_name` (`last_name`,`first_name`,`birthdate`)');
CALL `_mao_dump_add_index_if_missing`('profiles', 'idx_profiles_name_key', 'ADD KEY `idx_profiles_name_key` (`name_key`)');
CALL `_mao_dump_add_index_if_missing`('profiles', 'idx_profiles_barangay', 'ADD KEY `idx_profiles_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('profiles', 'idx_profiles_status', 'ADD KEY `idx_profiles_status` (`status`)');
CALL `_mao_dump_add_index_if_missing`('profiles', 'fk_profiles_created_by', 'ADD KEY `fk_profiles_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('programs', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('programs', 'program_no', 'ADD UNIQUE KEY `program_no` (`program_no`)');
CALL `_mao_dump_add_index_if_missing`('programs', 'idx_programs_status', 'ADD KEY `idx_programs_status` (`status`)');
CALL `_mao_dump_add_index_if_missing`('programs', 'idx_programs_year', 'ADD KEY `idx_programs_year` (`year`)');
CALL `_mao_dump_add_index_if_missing`('programs', 'fk_programs_created_by', 'ADD KEY `fk_programs_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('program_beneficiaries', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('program_beneficiaries', 'uq_program_profile', 'ADD UNIQUE KEY `uq_program_profile` (`program_id`,`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('program_beneficiaries', 'idx_pb_profile', 'ADD KEY `idx_pb_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('program_beneficiaries', 'fk_pb_created_by', 'ADD KEY `fk_pb_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('program_unit_allocations', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('program_unit_allocations', 'uk_program_unit', 'ADD UNIQUE KEY `uk_program_unit` (`program_id`,`unit`)');
CALL `_mao_dump_add_index_if_missing`('program_unit_allocations', 'idx_program_id', 'ADD KEY `idx_program_id` (`program_id`)');
CALL `_mao_dump_add_index_if_missing`('sectors', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('sectors', 'name', 'ADD UNIQUE KEY `name` (`name`)');
CALL `_mao_dump_add_index_if_missing`('sectors', 'code', 'ADD UNIQUE KEY `code` (`code`)');
CALL `_mao_dump_add_index_if_missing`('sectors', 'idx_name', 'ADD KEY `idx_name` (`name`)');
CALL `_mao_dump_add_index_if_missing`('sectors', 'idx_code', 'ADD KEY `idx_code` (`code`)');
CALL `_mao_dump_add_index_if_missing`('sectors', 'idx_is_active', 'ADD KEY `idx_is_active` (`is_active`)');
CALL `_mao_dump_add_index_if_missing`('settings', 'PRIMARY', 'ADD PRIMARY KEY (`setting_key`)');
CALL `_mao_dump_add_index_if_missing`('settings', 'fk_settings_updated_by', 'ADD KEY `fk_settings_updated_by` (`updated_by`)');
CALL `_mao_dump_add_index_if_missing`('trainings', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('trainings', 'idx_tr_date', 'ADD KEY `idx_tr_date` (`date_held`)');
CALL `_mao_dump_add_index_if_missing`('trainings', 'idx_tr_barangay', 'ADD KEY `idx_tr_barangay` (`barangay_id`)');
CALL `_mao_dump_add_index_if_missing`('trainings', 'fk_tr_created_by', 'ADD KEY `fk_tr_created_by` (`created_by`)');
CALL `_mao_dump_add_index_if_missing`('training_participants', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('training_participants', 'uq_training_participant', 'ADD UNIQUE KEY `uq_training_participant` (`training_id`,`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('training_participants', 'idx_tp_profile', 'ADD KEY `idx_tp_profile` (`profile_id`)');
CALL `_mao_dump_add_index_if_missing`('users', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('users', 'username', 'ADD UNIQUE KEY `username` (`username`)');
CALL `_mao_dump_add_index_if_missing`('users', 'email', 'ADD UNIQUE KEY `email` (`email`)');
CALL `_mao_dump_add_index_if_missing`('users', 'fk_users_deactivated_by', 'ADD KEY `fk_users_deactivated_by` (`deactivated_by`)');
CALL `_mao_dump_add_index_if_missing`('users', 'idx_users_email', 'ADD KEY `idx_users_email` (`email`)');
CALL `_mao_dump_add_index_if_missing`('users', 'idx_users_is_active', 'ADD KEY `idx_users_is_active` (`is_active`)');
CALL `_mao_dump_add_index_if_missing`('users', 'idx_users_deactivated_at', 'ADD KEY `idx_users_deactivated_at` (`deactivated_at`)');
CALL `_mao_dump_add_index_if_missing`('users', 'idx_users_username', 'ADD KEY `idx_users_username` (`username`)');
CALL `_mao_dump_add_index_if_missing`('users', 'idx_users_created', 'ADD KEY `idx_users_created` (`created_at`)');
CALL `_mao_dump_add_index_if_missing`('user_audit', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('user_audit', 'idx_user_id', 'ADD KEY `idx_user_id` (`user_id`)');
CALL `_mao_dump_add_index_if_missing`('user_audit', 'idx_action', 'ADD KEY `idx_action` (`action`)');
CALL `_mao_dump_add_index_if_missing`('user_audit', 'idx_created_at', 'ADD KEY `idx_created_at` (`created_at`)');
CALL `_mao_dump_add_index_if_missing`('user_audit', 'idx_user_action_date', 'ADD KEY `idx_user_action_date` (`user_id`,`action`,`created_at`)');
CALL `_mao_dump_add_index_if_missing`('user_audit', 'fk_user_audit_actor', 'ADD KEY `fk_user_audit_actor` (`actor_id`)');
CALL `_mao_dump_add_index_if_missing`('user_sectors', 'PRIMARY', 'ADD PRIMARY KEY (`id`)');
CALL `_mao_dump_add_index_if_missing`('user_sectors', 'idx_user_sector_active', 'ADD UNIQUE KEY `idx_user_sector_active` (`user_id`,`sector_id`,`removed_at`)');
CALL `_mao_dump_add_index_if_missing`('user_sectors', 'idx_sector_id', 'ADD KEY `idx_sector_id` (`sector_id`)');
CALL `_mao_dump_add_index_if_missing`('user_sectors', 'idx_assigned_at', 'ADD KEY `idx_assigned_at` (`assigned_at`)');
CALL `_mao_dump_add_index_if_missing`('user_sectors', 'idx_removed_at', 'ADD KEY `idx_removed_at` (`removed_at`)');
CALL `_mao_dump_add_index_if_missing`('user_sectors', 'idx_assigned_by', 'ADD KEY `idx_assigned_by` (`assigned_by`)');


CALL `_mao_dump_add_fk_if_missing`('assistance_records', 'fk_ar_beneficiary', 'ADD CONSTRAINT `fk_ar_beneficiary` FOREIGN KEY (`program_beneficiary_id`) REFERENCES `program_beneficiaries` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('assistance_records', 'fk_ar_recorded_by', 'ADD CONSTRAINT `fk_ar_recorded_by` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('assistance_records', 'fk_ar_type', 'ADD CONSTRAINT `fk_ar_type` FOREIGN KEY (`assistance_type_id`) REFERENCES `assistance_types` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('damage_reports', 'fk_dm_barangay', 'ADD CONSTRAINT `fk_dm_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('damage_reports', 'fk_dm_created_by', 'ADD CONSTRAINT `fk_dm_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('damage_reports', 'fk_dm_farm', 'ADD CONSTRAINT `fk_dm_farm` FOREIGN KEY (`farm_id`) REFERENCES `farms` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('damage_reports', 'fk_dm_fishery_asset', 'ADD CONSTRAINT `fk_dm_fishery_asset` FOREIGN KEY (`fishery_asset_id`) REFERENCES `fishery_assets` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('damage_reports', 'fk_dm_profile', 'ADD CONSTRAINT `fk_dm_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('equipment', 'fk_eq_barangay', 'ADD CONSTRAINT `fk_eq_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('equipment', 'fk_eq_created_by', 'ADD CONSTRAINT `fk_eq_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('equipment', 'fk_eq_org', 'ADD CONSTRAINT `fk_eq_org` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('equipment', 'fk_eq_profile', 'ADD CONSTRAINT `fk_eq_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('farming_profiles', 'fk_farming_profiles_barangay', 'ADD CONSTRAINT `fk_farming_profiles_barangay` FOREIGN KEY (`farm_barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('farming_profiles', 'fk_farming_profiles_created_by', 'ADD CONSTRAINT `fk_farming_profiles_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('farming_profiles', 'fk_farming_profiles_profile', 'ADD CONSTRAINT `fk_farming_profiles_profile` FOREIGN KEY (`id`) REFERENCES `profiles` (`id`) ON DELETE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('farms', 'fk_farm_barangay', 'ADD CONSTRAINT `fk_farm_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('farms', 'fk_farm_created_by', 'ADD CONSTRAINT `fk_farm_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('farms', 'fk_farm_profile', 'ADD CONSTRAINT `fk_farm_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('fishery_assets', 'fk_fa_barangay', 'ADD CONSTRAINT `fk_fa_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('fishery_assets', 'fk_fa_created_by', 'ADD CONSTRAINT `fk_fa_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('fishery_assets', 'fk_fa_profile', 'ADD CONSTRAINT `fk_fa_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('fishery_profiles', 'fk_fishery_profiles_barangay', 'ADD CONSTRAINT `fk_fishery_profiles_barangay` FOREIGN KEY (`fishery_barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('fishery_profiles', 'fk_fishery_profiles_created_by', 'ADD CONSTRAINT `fk_fishery_profiles_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('fishery_profiles', 'fk_fishery_profiles_profile', 'ADD CONSTRAINT `fk_fishery_profiles_profile` FOREIGN KEY (`id`) REFERENCES `profiles` (`id`) ON DELETE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('livestock_records', 'fk_ls_barangay', 'ADD CONSTRAINT `fk_ls_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('livestock_records', 'fk_ls_created_by', 'ADD CONSTRAINT `fk_ls_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('livestock_records', 'fk_ls_profile', 'ADD CONSTRAINT `fk_ls_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('notification_reads', 'fk_nr_user', 'ADD CONSTRAINT `fk_nr_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('organizations', 'fk_org_barangay', 'ADD CONSTRAINT `fk_org_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('organizations', 'fk_org_created_by', 'ADD CONSTRAINT `fk_org_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('organization_members', 'fk_orgmem_org', 'ADD CONSTRAINT `fk_orgmem_org` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('organization_members', 'fk_orgmem_profile', 'ADD CONSTRAINT `fk_orgmem_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`) ON DELETE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('production_records', 'fk_pr_barangay', 'ADD CONSTRAINT `fk_pr_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('production_records', 'fk_pr_created_by', 'ADD CONSTRAINT `fk_pr_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('production_records', 'fk_pr_farm', 'ADD CONSTRAINT `fk_pr_farm` FOREIGN KEY (`farm_id`) REFERENCES `farms` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('production_records', 'fk_pr_profile', 'ADD CONSTRAINT `fk_pr_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('profiles', 'fk_profiles_barangay', 'ADD CONSTRAINT `fk_profiles_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('profiles', 'fk_profiles_created_by', 'ADD CONSTRAINT `fk_profiles_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('programs', 'fk_programs_created_by', 'ADD CONSTRAINT `fk_programs_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('program_beneficiaries', 'fk_pb_created_by', 'ADD CONSTRAINT `fk_pb_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('program_beneficiaries', 'fk_pb_profile', 'ADD CONSTRAINT `fk_pb_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('program_beneficiaries', 'fk_pb_program', 'ADD CONSTRAINT `fk_pb_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('settings', 'fk_settings_updated_by', 'ADD CONSTRAINT `fk_settings_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('trainings', 'fk_tr_barangay', 'ADD CONSTRAINT `fk_tr_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('trainings', 'fk_tr_created_by', 'ADD CONSTRAINT `fk_tr_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('training_participants', 'fk_tp_profile', 'ADD CONSTRAINT `fk_tp_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`) ON DELETE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('training_participants', 'fk_tp_training', 'ADD CONSTRAINT `fk_tp_training` FOREIGN KEY (`training_id`) REFERENCES `trainings` (`id`) ON DELETE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('users', 'fk_users_deactivated_by', 'ADD CONSTRAINT `fk_users_deactivated_by` FOREIGN KEY (`deactivated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('user_audit', 'fk_user_audit_actor', 'ADD CONSTRAINT `fk_user_audit_actor` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL');
CALL `_mao_dump_add_fk_if_missing`('user_audit', 'fk_user_audit_user', 'ADD CONSTRAINT `fk_user_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL');
CALL `_mao_dump_add_fk_if_missing`('user_sectors', 'fk_user_sectors_assigned_by', 'ADD CONSTRAINT `fk_user_sectors_assigned_by` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('user_sectors', 'fk_user_sectors_sector', 'ADD CONSTRAINT `fk_user_sectors_sector` FOREIGN KEY (`sector_id`) REFERENCES `sectors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE');
CALL `_mao_dump_add_fk_if_missing`('user_sectors', 'fk_user_sectors_user', 'ADD CONSTRAINT `fk_user_sectors_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE');

DROP PROCEDURE `_mao_dump_add_index_if_missing`;
DROP PROCEDURE `_mao_dump_add_fk_if_missing`;
DROP TEMPORARY TABLE `_mao_dump_new_tables`;

INSERT IGNORE INTO `barangays` (`name`, `psgc_code`) VALUES
('Poblacion', NULL),
('Ubay', NULL),
('Calsada', NULL);

INSERT IGNORE INTO `sectors` (`name`, `code`, `category`, `description`, `icon`, `is_active`) VALUES
('Rice', 'RICE', 'crops', 'Rice production and cultivation sector', 'fas fa-leaf', 1),
('Corn', 'CORN', 'crops', 'Corn production and cultivation sector', 'fas fa-corn', 1),
('High-value Crops', 'HVC', 'crops', 'High-value crop production sector', 'fas fa-apple-alt', 1),
('Sugarcane', 'SUGARCANE', 'crops', 'Sugarcane production and cultivation sector', 'fas fa-sugar-cane', 1),
('Livestock', 'LIVESTOCK', 'livestock_poultry', 'Livestock production', 'fas fa-cow', 1),
('Poultry', 'POULTRY', 'livestock_poultry', 'Poultry production', 'fas fa-feather-alt', 1),
('Fisheries', 'FISHERIES', 'fisheries', 'Aquaculture and fisheries', 'fas fa-fish', 1);

INSERT IGNORE INTO `assistance_types` (`name`, `category`, `unit`, `duplicate_window_months`, `is_active`, `created_at`, `updated_at`) VALUES
('Rice Seeds', 'seeds', 'bag', 6, 1, NOW(), NOW()),
('Complete Fertilizer', 'fertilizer', 'bag', 6, 1, NOW(), NOW()),
('Fishing Gear', 'fishing_gear', 'set', 12, 1, NOW(), NOW());

INSERT IGNORE INTO `users` (`full_name`, `username`, `email`, `password_hash`, `password_status`, `role`, `sector`, `is_active`, `created_at`, `updated_at`) VALUES
('Pearl J. Teodoro', 'pearl.teodoro', 'pearl.teodoro@example.test', '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', 'agriculturist', 'all', 1, NOW(), NOW()),
('Gerlie A. Gamboa', 'gerlie.gamboa', 'gerlie.gamboa@example.test', '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', 'technician', 'crops', 1, NOW(), NOW()),
('Federico V. Dela Cruz II', 'federico.delacruz', 'federico.delacruz@example.test', '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', 'technician', 'crops', 1, NOW(), NOW()),
('Mary Grace M. Miravalles', 'marygrace.miravalles', 'marygrace.miravalles@example.test', '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', 'technician', 'crops', 1, NOW(), NOW()),
('Gene Mae N. Sumagang', 'genemae.sumagang', 'genemae.sumagang@example.test', '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', 'technician', 'crops', 1, NOW(), NOW()),
('Michael Roy L. Reyes', 'michael.reyes', 'michael.reyes@example.test', '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', 'technician', 'livestock_poultry', 1, NOW(), NOW()),
('Julie Brey L. G. Quijano', 'julie.quijano', 'julie.quijano@example.test', '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', 'technician', 'fisheries', 1, NOW(), NOW());

SET @seed_admin_id = (SELECT `id` FROM `users` WHERE `username` = 'pearl.teodoro' LIMIT 1);
SET @seed_gerlie_id = (SELECT `id` FROM `users` WHERE `username` = 'gerlie.gamboa' LIMIT 1);
SET @seed_federico_id = (SELECT `id` FROM `users` WHERE `username` = 'federico.delacruz' LIMIT 1);
SET @seed_marygrace_id = (SELECT `id` FROM `users` WHERE `username` = 'marygrace.miravalles' LIMIT 1);
SET @seed_genemae_id = (SELECT `id` FROM `users` WHERE `username` = 'genemae.sumagang' LIMIT 1);
SET @seed_michael_id = (SELECT `id` FROM `users` WHERE `username` = 'michael.reyes' LIMIT 1);
SET @seed_julie_id = (SELECT `id` FROM `users` WHERE `username` = 'julie.quijano' LIMIT 1);

INSERT IGNORE INTO `user_sectors` (`user_id`, `sector_id`, `assigned_by`, `assigned_at`)
SELECT @seed_admin_id, `id`, @seed_admin_id, NOW()
FROM `sectors`
WHERE `is_active` = 1
  AND @seed_admin_id IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM `user_sectors` us
    WHERE us.`user_id` = @seed_admin_id AND us.`sector_id` = `sectors`.`id` AND us.`removed_at` IS NULL
  );

INSERT IGNORE INTO `user_sectors` (`user_id`, `sector_id`, `assigned_by`, `assigned_at`)
SELECT assignments.`user_id`, sectors.`id`, @seed_admin_id, NOW()
FROM (
  SELECT @seed_gerlie_id AS `user_id`, 'RICE' AS `sector_code`
  UNION ALL SELECT @seed_federico_id, 'CORN'
  UNION ALL SELECT @seed_marygrace_id, 'HVC'
  UNION ALL SELECT @seed_genemae_id, 'SUGARCANE'
  UNION ALL SELECT @seed_michael_id, 'LIVESTOCK'
  UNION ALL SELECT @seed_julie_id, 'FISHERIES'
) AS assignments
JOIN `sectors` ON `sectors`.`code` = assignments.`sector_code`
WHERE assignments.`user_id` IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM `user_sectors` us
    WHERE us.`user_id` = assignments.`user_id`
      AND us.`sector_id` = `sectors`.`id`
      AND us.`removed_at` IS NULL
  );

INSERT IGNORE INTO `settings` (`setting_key`, `setting_value`, `updated_by`, `updated_at`) VALUES
('office_name', 'Municipal Agriculture Office', @seed_admin_id, NOW()),
('municipality', 'Pulupandan', @seed_admin_id, NOW()),
('province', 'Negros Occidental', @seed_admin_id, NOW()),
('wet_season_label', 'Wet Season', @seed_admin_id, NOW()),
('dry_season_label', 'Dry Season', @seed_admin_id, NOW());

SET @seed_barangay_poblacion = (SELECT `id` FROM `barangays` WHERE `name` = 'Poblacion' LIMIT 1);
SET @seed_barangay_inland = (SELECT `id` FROM `barangays` WHERE `name` = 'Ubay' LIMIT 1);
SET @seed_barangay_coastal = (SELECT `id` FROM `barangays` WHERE `name` = 'Calsada' LIMIT 1);

INSERT INTO `profiles` (`last_name`, `first_name`, `middle_name`, `suffix`, `sex`, `birthdate`, `contact_no`, `barangay_id`, `address_detail`, `status`, `name_key`, `created_by`, `created_at`, `updated_at`)
SELECT 'Santos', 'Ana', NULL, NULL, 'Female', '1992-04-20', NULL, @seed_barangay_poblacion, 'Purok 1', 'active', 'santosana', @seed_admin_id, NOW(), NOW()
WHERE @seed_barangay_poblacion IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `profiles` WHERE `name_key` = 'santosana');

INSERT INTO `profiles` (`last_name`, `first_name`, `middle_name`, `suffix`, `sex`, `birthdate`, `contact_no`, `barangay_id`, `address_detail`, `status`, `name_key`, `created_by`, `created_at`, `updated_at`)
SELECT 'Mendoza', 'Leo', NULL, NULL, 'Male', '1985-08-03', NULL, @seed_barangay_inland, 'Sitio 2', 'active', 'mendozaleo', @seed_admin_id, NOW(), NOW()
WHERE @seed_barangay_inland IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `profiles` WHERE `name_key` = 'mendozaleo');

INSERT INTO `profiles` (`last_name`, `first_name`, `middle_name`, `suffix`, `sex`, `birthdate`, `contact_no`, `barangay_id`, `address_detail`, `status`, `name_key`, `created_by`, `created_at`, `updated_at`)
SELECT 'Reyes', 'Mia', NULL, NULL, 'Female', '1996-11-27', NULL, @seed_barangay_coastal, 'Purok 3', 'active', 'reyesmia', @seed_admin_id, NOW(), NOW()
WHERE @seed_barangay_coastal IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `profiles` WHERE `name_key` = 'reyesmia');

SET @seed_profile_ana = (SELECT `id` FROM `profiles` WHERE `name_key` = 'santosana' AND `deleted_at` IS NULL ORDER BY `id` LIMIT 1);
SET @seed_profile_leo = (SELECT `id` FROM `profiles` WHERE `name_key` = 'mendozaleo' AND `deleted_at` IS NULL ORDER BY `id` LIMIT 1);
SET @seed_profile_mia = (SELECT `id` FROM `profiles` WHERE `name_key` = 'reyesmia' AND `deleted_at` IS NULL ORDER BY `id` LIMIT 1);

INSERT IGNORE INTO `farming_profiles` (`id`, `farm_barangay_id`, `farm_address_detail`, `rsbsa_no`, `status`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_ana, @seed_barangay_poblacion, 'Purok 1', 'RSBSA-064528-001', 'active', @seed_admin_id, NOW(), NOW()
WHERE @seed_profile_ana IS NOT NULL;

INSERT IGNORE INTO `farming_profiles` (`id`, `farm_barangay_id`, `farm_address_detail`, `rsbsa_no`, `status`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_leo, @seed_barangay_inland, 'Sitio 2', 'RSBSA-064528-002', 'active', @seed_admin_id, NOW(), NOW()
WHERE @seed_profile_leo IS NOT NULL;

INSERT IGNORE INTO `fishery_profiles` (`id`, `fishery_barangay_id`, `fishery_address_detail`, `rsbsa_no`, `fishr_no`, `status`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_mia, @seed_barangay_coastal, 'Purok 3', NULL, 'FISHR-064528-001', 'active', @seed_admin_id, NOW(), NOW()
WHERE @seed_profile_mia IS NOT NULL;

INSERT INTO `farms` (`profile_id`, `farm_name`, `barangay_id`, `area_ha`, `commodity`, `water_source`, `tenure`, `latitude`, `longitude`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_ana, 'Santos Rice Farm', @seed_barangay_poblacion, 1.2500, 'rice', 'irrigated', 'owner', 10.5220000, 122.8070000, 'Irrigated rice farm', @seed_admin_id, NOW(), NOW()
WHERE @seed_profile_ana IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `farms` WHERE `farm_name` = 'Santos Rice Farm');

INSERT INTO `farms` (`profile_id`, `farm_name`, `barangay_id`, `area_ha`, `commodity`, `water_source`, `tenure`, `latitude`, `longitude`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_leo, 'Mendoza Corn Farm', @seed_barangay_inland, 0.7500, 'corn', 'rainfed', 'tenant', 10.5155000, 122.8190000, 'Rain-fed corn farm', @seed_admin_id, NOW(), NOW()
WHERE @seed_profile_leo IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `farms` WHERE `farm_name` = 'Mendoza Corn Farm');

SET @seed_farm_rice = (SELECT `id` FROM `farms` WHERE `farm_name` = 'Santos Rice Farm' ORDER BY `id` LIMIT 1);
SET @seed_farm_corn = (SELECT `id` FROM `farms` WHERE `farm_name` = 'Mendoza Corn Farm' ORDER BY `id` LIMIT 1);

INSERT INTO `fishery_assets` (`profile_id`, `asset_type`, `name`, `registration_no`, `barangay_id`, `size_capacity`, `area_ha`, `species`, `status`, `latitude`, `longitude`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_mia, 'boat', 'Mia Reyes Fishing Banca', 'FISH-064528-001', @seed_barangay_coastal, '3 GT, 28 ft', NULL, NULL, 'operational', 10.5260000, 122.7985000, 'Traditional banca for coastal fishing', @seed_admin_id, NOW(), NOW()
WHERE @seed_profile_mia IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `fishery_assets` WHERE `name` = 'Mia Reyes Fishing Banca');

INSERT INTO `livestock_records` (`profile_id`, `barangay_id`, `category`, `species`, `head_count`, `purpose`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_leo, @seed_barangay_inland, 'livestock', 'goat', 4, 'breeding', 'Raised for breeding', @seed_admin_id, NOW(), NOW()
WHERE @seed_profile_leo IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `livestock_records` WHERE `profile_id` = @seed_profile_leo AND `species` = 'goat' AND `remarks` = 'Raised for breeding');

INSERT INTO `production_records` (`profile_id`, `farm_id`, `barangay_id`, `commodity`, `season`, `period_month`, `period_half`, `area_planted_ha`, `area_harvested_ha`, `volume`, `unit`, `farm_gate_price`, `date_monitored`, `monitored_by`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_ana, @seed_farm_rice, @seed_barangay_poblacion, 'rice', 'wet', DATE_FORMAT(CURDATE(), '%Y-%m'), 1, 1.2500, 1.1000, 6.20, 'mt', 21.50, CURDATE(), 'Pearl J. Teodoro', 'Wet-season harvest monitoring', @seed_admin_id, NOW(), NOW()
WHERE @seed_farm_rice IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `production_records` WHERE `farm_id` = @seed_farm_rice AND `period_month` = DATE_FORMAT(CURDATE(), '%Y-%m') AND `remarks` = 'Wet-season harvest monitoring');

INSERT INTO `damage_reports` (`profile_id`, `farm_id`, `barangay_id`, `date_occurred`, `cause_type`, `calamity_name`, `commodity`, `affected_area_ha`, `estimated_loss`, `severity`, `action_taken`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT @seed_profile_leo, @seed_farm_corn, @seed_barangay_inland, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'pest', 'Fall Armyworm Infestation', 'corn', 0.2000, 5000.00, 'moderate', 'Field inspection and crop management advice provided', 'Affected area assessed during field inspection', @seed_admin_id, NOW(), NOW()
WHERE @seed_farm_corn IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `damage_reports` WHERE `farm_id` = @seed_farm_corn AND `calamity_name` = 'Fall Armyworm Infestation');

INSERT INTO `organizations` (`name`, `org_type`, `barangay_id`, `registration_no`, `registering_agency`, `date_established`, `status`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT 'Pulupandan Rice Farmers Association', 'association', @seed_barangay_poblacion, 'RFA-2024-001', 'Municipal Agriculture Office', '2024-01-15', 'active', 'Organized to support local rice farmers', @seed_admin_id, NOW(), NOW()
WHERE @seed_barangay_poblacion IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `organizations` WHERE `name` = 'Pulupandan Rice Farmers Association');

SET @seed_org_id = (SELECT `id` FROM `organizations` WHERE `name` = 'Pulupandan Rice Farmers Association' ORDER BY `id` LIMIT 1);

INSERT IGNORE INTO `organization_members` (`organization_id`, `profile_id`, `position`, `created_at`)
SELECT @seed_org_id, @seed_profile_ana, 'President', NOW()
WHERE @seed_org_id IS NOT NULL AND @seed_profile_ana IS NOT NULL;

INSERT IGNORE INTO `organization_members` (`organization_id`, `profile_id`, `position`, `created_at`)
SELECT @seed_org_id, @seed_profile_leo, 'Member', NOW()
WHERE @seed_org_id IS NOT NULL AND @seed_profile_leo IS NOT NULL;

INSERT INTO `equipment` (`equipment_type`, `description`, `quantity`, `item_condition`, `ownership`, `profile_id`, `organization_id`, `barangay_id`, `date_acquired`, `source`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT 'hand_tractor', 'Hand tractor, 8 HP', 1, 'good', 'organization', NULL, @seed_org_id, @seed_barangay_poblacion, '2024-06-10', 'Department of Agriculture mechanization program', 'Available for member use', @seed_admin_id, NOW(), NOW()
WHERE @seed_org_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `equipment` WHERE `description` = 'Hand tractor, 8 HP');

INSERT INTO `trainings` (`title`, `activity_type`, `date_held`, `venue`, `barangay_id`, `topic`, `resource_person`, `remarks`, `created_by`, `created_at`, `updated_at`)
SELECT 'Rice Production and Palay Check Field School', 'training', DATE_SUB(CURDATE(), INTERVAL 7 DAY), 'Poblacion Barangay Hall', @seed_barangay_poblacion, 'Rice crop management and field monitoring', 'Pearl J. Teodoro', 'Season-long production practices and crop monitoring', @seed_admin_id, NOW(), NOW()
WHERE @seed_barangay_poblacion IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `trainings` WHERE `title` = 'Rice Production and Palay Check Field School');

SET @seed_training_id = (SELECT `id` FROM `trainings` WHERE `title` = 'Rice Production and Palay Check Field School' ORDER BY `id` LIMIT 1);

INSERT IGNORE INTO `training_participants` (`training_id`, `profile_id`, `created_at`)
SELECT @seed_training_id, @seed_profile_ana, NOW()
WHERE @seed_training_id IS NOT NULL AND @seed_profile_ana IS NOT NULL;

INSERT IGNORE INTO `training_participants` (`training_id`, `profile_id`, `created_at`)
SELECT @seed_training_id, @seed_profile_mia, NOW()
WHERE @seed_training_id IS NOT NULL AND @seed_profile_mia IS NOT NULL;

SET @seed_program_no = CONCAT('PUL-', YEAR(CURDATE()), '-001');

INSERT IGNORE INTO `programs` (`program_no`, `name`, `description`, `objectives`, `source_agency`, `year`, `allocation_amount`, `target_beneficiaries`, `start_date`, `end_date`, `status`, `created_by`, `created_at`, `updated_at`)
VALUES (@seed_program_no, 'Rice and Fisheries Livelihood Assistance Program', 'Livelihood support for rice farmers and municipal fishers.', 'Improve farm productivity and strengthen household income through agricultural inputs and fishing equipment.', 'Municipal Agriculture Office', YEAR(CURDATE()), 85000.00, 3, DATE_SUB(CURDATE(), INTERVAL 30 DAY), DATE_ADD(CURDATE(), INTERVAL 60 DAY), 'ongoing', @seed_admin_id, NOW(), NOW());

SET @seed_program_id = (SELECT `id` FROM `programs` WHERE `program_no` = @seed_program_no COLLATE utf8mb4_unicode_ci LIMIT 1);
SET @seed_seed_type_id = (SELECT `id` FROM `assistance_types` WHERE `name` = 'Rice Seeds' LIMIT 1);
SET @seed_gear_type_id = (SELECT `id` FROM `assistance_types` WHERE `name` = 'Fishing Gear' LIMIT 1);

INSERT IGNORE INTO `program_beneficiaries` (`program_id`, `profile_id`, `status`, `remarks`, `created_by`, `created_at`, `updated_at`)
VALUES (@seed_program_id, @seed_profile_ana, 'served', 'Received rice seed assistance', @seed_admin_id, NOW(), NOW());

INSERT IGNORE INTO `program_beneficiaries` (`program_id`, `profile_id`, `status`, `remarks`, `created_by`, `created_at`, `updated_at`)
VALUES (@seed_program_id, @seed_profile_leo, 'approved', 'Approved for agricultural input assistance', @seed_admin_id, NOW(), NOW());

INSERT IGNORE INTO `program_beneficiaries` (`program_id`, `profile_id`, `status`, `remarks`, `created_by`, `created_at`, `updated_at`)
VALUES (@seed_program_id, @seed_profile_mia, 'served', 'Received fishing gear assistance', @seed_admin_id, NOW(), NOW());

INSERT IGNORE INTO `program_unit_allocations` (`program_id`, `unit`, `allocated_amount`, `unit_value`, `distributed_amount`, `distributed_value`, `created_at`, `updated_at`)
VALUES
(@seed_program_id, 'bag', 100, 750.00, 2, 1500.00, NOW(), NOW()),
(@seed_program_id, 'set', 20, 1200.00, 1, 1200.00, NOW(), NOW());

SET @seed_beneficiary_ana = (SELECT `id` FROM `program_beneficiaries` WHERE `program_id` = @seed_program_id AND `profile_id` = @seed_profile_ana LIMIT 1);
SET @seed_beneficiary_mia = (SELECT `id` FROM `program_beneficiaries` WHERE `program_id` = @seed_program_id AND `profile_id` = @seed_profile_mia LIMIT 1);

INSERT INTO `assistance_records` (`assistance_no`, `program_beneficiary_id`, `assistance_type_id`, `quantity`, `unit`, `unit_value`, `total_value`, `date_distributed`, `ack_receipt_no`, `released_by`, `duplicate_flag`, `override_reason`, `recorded_by`, `created_at`, `updated_at`)
SELECT CONCAT('AST-', YEAR(CURDATE()), '-001'), @seed_beneficiary_ana, @seed_seed_type_id, 2.00, 'bag', 750.00, 1500.00, CURDATE(), CONCAT('ACK-', YEAR(CURDATE()), '-001'), 'Pearl J. Teodoro', 0, NULL, @seed_admin_id, NOW(), NOW()
WHERE @seed_beneficiary_ana IS NOT NULL
  AND @seed_seed_type_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `assistance_records` WHERE `assistance_no` = CONCAT('AST-', YEAR(CURDATE()), '-001'));

INSERT INTO `assistance_records` (`assistance_no`, `program_beneficiary_id`, `assistance_type_id`, `quantity`, `unit`, `unit_value`, `total_value`, `date_distributed`, `ack_receipt_no`, `released_by`, `duplicate_flag`, `override_reason`, `recorded_by`, `created_at`, `updated_at`)
SELECT CONCAT('AST-', YEAR(CURDATE()), '-002'), @seed_beneficiary_mia, @seed_gear_type_id, 1.00, 'set', 1200.00, 1200.00, CURDATE(), CONCAT('ACK-', YEAR(CURDATE()), '-002'), 'Pearl J. Teodoro', 0, NULL, @seed_admin_id, NOW(), NOW()
WHERE @seed_beneficiary_mia IS NOT NULL
  AND @seed_gear_type_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `assistance_records` WHERE `assistance_no` = CONCAT('AST-', YEAR(CURDATE()), '-002'));

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
