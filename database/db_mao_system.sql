-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 02:58 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

-- Re-runnable import: create missing database/tables and add missing seed rows only.
-- Existing tables, schema, and rows are preserved; this is not a schema migration.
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
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_mao_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `assistance_records`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'assistance_records' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'assistance_records');
CREATE TABLE IF NOT EXISTS `assistance_records` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `assistance_records`
--

INSERT IGNORE INTO `assistance_records` (`id`, `assistance_no`, `program_beneficiary_id`, `assistance_type_id`, `quantity`, `unit`, `unit_value`, `total_value`, `date_distributed`, `ack_receipt_no`, `released_by`, `duplicate_flag`, `override_reason`, `recorded_by`, `created_at`, `updated_at`) VALUES
(3, 'AST-2026-00003', 1, 1, 1.00, 'bag', NULL, NULL, '2026-11-29', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-11-29 16:08:57', '2026-11-29 16:08:57'),
(4, 'AST-2026-00004', 2, 1, 1.00, 'bag', NULL, NULL, '2026-11-29', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-11-29 16:11:11', '2026-11-29 16:11:11'),
(5, 'AST-2026-00005', 1, 1, 1.00, 'bag', NULL, NULL, '2026-11-29', NULL, 'Municipal Agriculturist', 1, 'Additional Assistance', 1, '2026-11-29 16:12:15', '2026-11-29 16:12:15'),
(6, 'AST-2026-00006', 2, 1, 1.00, 'bag', NULL, NULL, '2026-11-29', NULL, 'Municipal Agriculturist', 1, 'Additional Assistance', 1, '2026-11-29 16:14:40', '2026-11-29 16:14:40');

-- --------------------------------------------------------

--
-- Table structure for table `assistance_types`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'assistance_types' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'assistance_types');
CREATE TABLE IF NOT EXISTS `assistance_types` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  `category` enum('seeds','fertilizer','machinery','livestock','boat','fishing_gear','cash','insurance','livelihood','training','other') NOT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `duplicate_window_months` smallint(5) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assistance_types`
--

INSERT IGNORE INTO `assistance_types` (`id`, `name`, `category`, `unit`, `duplicate_window_months`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Certified Rice Seeds', 'seeds', 'bag', 6, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(2, 'Vegetable Seeds', 'seeds', 'pack', 6, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(3, 'Complete Fertilizer', 'fertilizer', 'bag', 6, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(4, 'Urea Fertilizer', 'fertilizer', 'bag', 6, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(5, 'Farm Machinery', 'machinery', 'unit', NULL, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(6, 'Livestock (Swine/Goat)', 'livestock', 'head', 12, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(7, 'Fishing Boat', 'boat', 'unit', NULL, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(8, 'Fishing Gear', 'fishing_gear', 'set', 12, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(9, 'Cash Assistance', 'cash', 'peso', 12, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(10, 'Crop Insurance', 'insurance', 'policy', 12, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25'),
(11, 'Livelihood Project', 'livelihood', 'project', 12, 1, '2026-11-22 15:21:25', '2026-11-22 15:21:25');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'audit_logs' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'audit_logs');
CREATE TABLE IF NOT EXISTS `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `action` enum('create','update','archive','override') NOT NULL,
  `table_name` varchar(60) NOT NULL,
  `record_id` int(10) UNSIGNED NOT NULL,
  `old_values` longtext DEFAULT NULL,
  `new_values` longtext DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT IGNORE INTO `audit_logs` (`id`, `user_id`, `action`, `table_name`, `record_id`, `old_values`, `new_values`, `note`, `created_at`) VALUES
(1, 1, 'create', 'profiles', 2, NULL, '{\"last_name\":\"Sanquina\",\"first_name\":\"Lindsay\",\"middle_name\":\"Diaz\",\"suffix\":null,\"sex\":\"Female\",\"birthdate\":\"1980-02-22\",\"contact_no\":\"09212444915\",\"barangay_id\":\"10\",\"address_detail\":\"Prk. N\",\"status\":\"active\",\"name_key\":\"sanquinalindsay\"}', NULL, '2026-11-21 10:50:41'),
(2, 1, 'update', 'profiles', 2, '{\"first_name\":\"Lindsay\"}', '{\"first_name\":\"Lindsey\"}', NULL, '2026-11-21 12:40:33'),
(3, 1, 'update', 'profiles', 2, '{\"first_name\":\"Lindsey\"}', '{\"first_name\":\"Lindsay\"}', NULL, '2026-11-21 19:47:42'),
(4, 1, 'update', 'program_beneficiaries', 4, '{\"status\":\"approved\"}', '{\"status\":\"identified\"}', NULL, '2026-11-22 15:23:48'),
(5, 1, 'update', 'program_beneficiaries', 4, '{\"status\":\"identified\"}', '{\"status\":\"validated\"}', NULL, '2026-11-22 15:27:07'),
(6, 1, 'archive', 'program_beneficiaries', 4, '{\"status\":\"validated\"}', '{\"status\":\"removed\"}', NULL, '2026-11-22 15:30:37'),
(7, 1, 'archive', 'program_beneficiaries', 2, '{\"status\":\"approved\"}', '{\"status\":\"removed\"}', NULL, '2026-11-22 15:37:52'),
(8, 1, 'archive', 'program_beneficiaries', 3, '{\"status\":\"approved\"}', '{\"status\":\"removed\"}', NULL, '2026-11-22 15:39:48'),
(9, 1, 'create', 'program_beneficiaries', 2, NULL, '{\"program_id\":1,\"profile_id\":3}', NULL, '2026-11-22 15:40:01'),
(10, 1, 'create', 'program_beneficiaries', 3, NULL, '{\"program_id\":1,\"profile_id\":4}', NULL, '2026-11-22 15:40:08'),
(11, 1, 'create', 'assistance_records', 2, NULL, '{\"program_beneficiary_id\":2,\"assistance_type_id\":1,\"quantity\":\"10\",\"unit\":\"bag\",\"unit_value\":null,\"total_value\":null,\"date_distributed\":\"2026-11-22\",\"ack_receipt_no\":null,\"released_by\":\"MAO Agriculturist\",\"duplicate_flag\":0,\"override_reason\":null,\"recorded_by\":1,\"assistance_no\":\"AST-2026-00002\"}', NULL, '2026-11-22 15:43:14'),
(12, 1, 'update', 'programs', 2, '{\"allocation_amount\":null}', '{\"allocation_amount\":\"10000\"}', NULL, '2026-11-22 16:25:59'),
(13, 1, 'update', 'programs', 2, '{\"allocation_amount\":\"10000.00\"}', '{\"allocation_amount\":\"1000.00\"}', NULL, '2026-11-22 18:42:05'),
(14, 1, 'archive', 'program_beneficiaries', 3, '{\"status\":\"identified\"}', '{\"status\":\"removed\"}', NULL, '2026-11-22 18:47:21'),
(15, 1, 'archive', 'profiles', 5, NULL, '{\"name\":\"Demo, User\"}', 'Profile deleted by user', '2026-11-23 00:31:02'),
(16, 1, 'update', 'programs', 1, '{\"allocation_amount\":\"150000.00\"}', '{\"allocation_amount\":\"20000\"}', NULL, '2026-11-29 15:48:19'),
(17, 1, 'create', 'assistance_records', 3, NULL, '{\"program_beneficiary_id\":1,\"assistance_type_id\":1,\"quantity\":\"1\",\"unit\":\"bag\",\"unit_value\":null,\"total_value\":null,\"date_distributed\":\"2026-11-29\",\"ack_receipt_no\":null,\"released_by\":\"Municipal Agriculturist\",\"duplicate_flag\":0,\"override_reason\":null,\"recorded_by\":1,\"assistance_no\":\"AST-2026-00003\"}', NULL, '2026-11-29 16:08:57'),
(18, 1, 'create', 'assistance_records', 4, NULL, '{\"program_beneficiary_id\":2,\"assistance_type_id\":1,\"quantity\":\"1\",\"unit\":\"bag\",\"unit_value\":null,\"total_value\":null,\"date_distributed\":\"2026-11-29\",\"ack_receipt_no\":null,\"released_by\":\"Municipal Agriculturist\",\"duplicate_flag\":0,\"override_reason\":null,\"recorded_by\":1,\"assistance_no\":\"AST-2026-00004\"}', NULL, '2026-11-29 16:11:11'),
(19, 1, 'create', 'assistance_records', 5, NULL, '{\"program_beneficiary_id\":1,\"assistance_type_id\":1,\"quantity\":\"1\",\"unit\":\"bag\",\"unit_value\":null,\"total_value\":null,\"date_distributed\":\"2026-11-29\",\"ack_receipt_no\":null,\"released_by\":\"Municipal Agriculturist\",\"duplicate_flag\":1,\"override_reason\":\"Additional Assistance\",\"recorded_by\":1,\"assistance_no\":\"AST-2026-00005\"}', NULL, '2026-11-29 16:12:15'),
(20, 1, 'override', 'assistance_records', 5, NULL, '{\"matched_ids\":[3]}', 'Duplicate assistance override: Additional Assistance', '2026-11-29 16:12:15'),
(21, 1, 'create', 'assistance_records', 6, NULL, '{\"program_beneficiary_id\":2,\"assistance_type_id\":1,\"quantity\":\"1\",\"unit\":\"bag\",\"unit_value\":null,\"total_value\":null,\"date_distributed\":\"2026-11-29\",\"ack_receipt_no\":null,\"released_by\":\"Municipal Agriculturist\",\"duplicate_flag\":1,\"override_reason\":\"Additional Assistance\",\"recorded_by\":1,\"assistance_no\":\"AST-2026-00006\"}', NULL, '2026-11-29 16:14:40'),
(22, 1, 'override', 'assistance_records', 6, NULL, '{\"matched_ids\":[4]}', 'Duplicate assistance override: Additional Assistance', '2026-11-29 16:14:40'),
(23, 1, 'archive', 'farms', 2, NULL, NULL, NULL, '2026-12-01 13:39:52'),
(24, 1, 'create', 'users', 3, NULL, '{\"full_name\":\"Fisheries Technician\",\"username\":\"tech2\",\"email\":null,\"role\":\"technician\",\"sector\":\"crops\",\"password_hash\":\"$2y$10$OUmxDH57tBqquW9fpexxQuC\\/Y.CCxKWxcYjH6ej2B5l4JiGvbDSuW\",\"password_status\":\"needs_change\"}', NULL, '2026-12-01 19:35:15');

-- --------------------------------------------------------

--
-- Table structure for table `barangays`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'barangays' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'barangays');
CREATE TABLE IF NOT EXISTS `barangays` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  `psgc_code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barangays`
--

INSERT IGNORE INTO `barangays` (`id`, `name`, `psgc_code`) VALUES
(1, 'Barangay Zone 1', NULL),
(2, 'Barangay Zone 1-A', NULL),
(3, 'Barangay Zone 2', NULL),
(4, 'Barangay Zone 3', NULL),
(5, 'Barangay Zone 4', NULL),
(6, 'Barangay Zone 4-A', NULL),
(7, 'Barangay Zone 5', NULL),
(8, 'Barangay Zone 6', NULL),
(9, 'Barangay Zone 7', NULL),
(10, 'Canjusa', NULL),
(11, 'Crossing Pulupandan', NULL),
(12, 'Culo', NULL),
(13, 'Mabini', NULL),
(14, 'Pag-ayon', NULL),
(15, 'Palaka Norte', NULL),
(16, 'Palaka Sur', NULL),
(17, 'Patic', NULL),
(18, 'Tapong', NULL),
(19, 'Ubay', NULL),
(20, 'Utod', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `damage_reports`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'damage_reports' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'damage_reports');
CREATE TABLE IF NOT EXISTS `damage_reports` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `profile_id` int(10) UNSIGNED DEFAULT NULL,
  `farm_id` int(10) UNSIGNED DEFAULT NULL,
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

--
-- Dumping data for table `damage_reports`
--

INSERT IGNORE INTO `damage_reports` (`id`, `profile_id`, `farm_id`, `barangay_id`, `date_occurred`, `cause_type`, `calamity_name`, `commodity`, `affected_area_ha`, `estimated_loss`, `severity`, `action_taken`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 3, 2, 10, '2026-11-09', 'pest', 'Fall armyworm', 'corn', 0.3000, 8500.00, 'moderate', 'Recommended light trapping and field sanitation.', 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'equipment' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'equipment');
CREATE TABLE IF NOT EXISTS `equipment` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `equipment`
--

INSERT IGNORE INTO `equipment` (`id`, `equipment_type`, `description`, `quantity`, `item_condition`, `ownership`, `profile_id`, `organization_id`, `barangay_id`, `date_acquired`, `source`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'hand_tractor', 'Sample hand tractor, 8 HP', 1, 'good', 'organization', NULL, 1, 1, '2024-06-10', 'DA RCEF Mechanization', 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `farming_profiles`
--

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

--
-- Dumping data for table `farming_profiles`
--

INSERT IGNORE INTO `farming_profiles` (`id`, `farm_barangay_id`, `farm_address_detail`, `rsbsa_no`, `status`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 11, NULL, '06-45-11-TEST01', 'active', NULL, NULL, NULL, NULL),
(4, NULL, NULL, '06-45-00-TEST01', 'active', NULL, NULL, NULL, NULL),
(5, NULL, NULL, 'FRM-2026-00003', 'active', NULL, NULL, NULL, '2026-11-23 00:31:02');

-- --------------------------------------------------------

--
-- Table structure for table `farms`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'farms' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'farms');
CREATE TABLE IF NOT EXISTS `farms` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `farms`
--

INSERT IGNORE INTO `farms` (`id`, `profile_id`, `farm_name`, `barangay_id`, `area_ha`, `commodity`, `water_source`, `tenure`, `latitude`, `longitude`, `boundary_geojson`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 'Sample Rice Parcel A', 1, 1.5000, 'rice', 'irrigated', 'owner', 10.5220000, 122.8070000, NULL, 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL),
(2, 3, 'Sample Corn Field', 10, 0.7500, 'corn', 'rainfed', 'tenant', 10.5155000, 122.8190000, NULL, 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', '2026-12-01 13:39:52');

-- --------------------------------------------------------

--
-- Table structure for table `fishery_assets`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'fishery_assets' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'fishery_assets');
CREATE TABLE IF NOT EXISTS `fishery_assets` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `fishery_assets`
--

INSERT IGNORE INTO `fishery_assets` (`id`, `profile_id`, `asset_type`, `name`, `registration_no`, `barangay_id`, `size_capacity`, `area_ha`, `species`, `status`, `latitude`, `longitude`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 3, 'boat', 'Sample Banca \"Maria\"', 'BFAR-MB-0231', 5, '3 GT, 28 ft', NULL, NULL, 'operational', 10.5260000, 122.7985000, 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL),
(2, 3, 'fishpond', 'Sample Bangus Pond', NULL, 5, NULL, 0.8000, 'Bangus', 'operational', 10.5300000, 122.8020000, 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fishery_profiles`
--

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

--
-- Dumping data for table `fishery_profiles`
--

INSERT IGNORE INTO `fishery_profiles` (`id`, `fishery_barangay_id`, `fishery_address_detail`, `rsbsa_no`, `fishr_no`, `status`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(4, NULL, NULL, '06-45-00-TEST02', 'FR-TEST001', 'active', NULL, NULL, NULL, NULL),
(5, NULL, NULL, 'FSH-2026-00003', 'FIR-2026-00003', 'active', NULL, NULL, NULL, '2026-11-23 00:31:02');

-- --------------------------------------------------------

--
-- Table structure for table `id_sequences`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'id_sequences' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'id_sequences');
CREATE TABLE IF NOT EXISTS `id_sequences` (
  `prefix` varchar(10) NOT NULL,
  `year` smallint(6) NOT NULL,
  `last_number` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `id_sequences`
--

INSERT IGNORE INTO `id_sequences` (`prefix`, `year`, `last_number`) VALUES
('AST', 2026, 6),
('FIR', 2026, 3),
('FRM', 2026, 3),
('FSH', 2026, 3),
('PRG', 2026, 2);

-- --------------------------------------------------------

--
-- Table structure for table `livestock_records`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'livestock_records' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'livestock_records');
CREATE TABLE IF NOT EXISTS `livestock_records` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `livestock_records`
--

INSERT IGNORE INTO `livestock_records` (`id`, `profile_id`, `barangay_id`, `category`, `species`, `head_count`, `purpose`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 1, 'livestock', 'carabao', 2, 'draft', 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL),
(2, 3, 10, 'poultry', 'chicken', 45, 'layer', 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notification_reads`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'notification_reads' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'notification_reads');
CREATE TABLE IF NOT EXISTS `notification_reads` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `notif_key` varchar(100) NOT NULL,
  `read_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification_reads`
--

INSERT IGNORE INTO `notification_reads` (`user_id`, `notif_key`, `read_at`) VALUES
(1, 'damage:1', '2026-11-29 12:50:11'),
(1, 'due:production:2026-11:2', '2026-11-29 12:50:11'),
(1, 'dup:5', '2026-12-01 11:31:59'),
(1, 'dup:6', '2026-11-29 16:33:35');

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'organizations' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'organizations');
CREATE TABLE IF NOT EXISTS `organizations` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `organizations`
--

INSERT IGNORE INTO `organizations` (`id`, `name`, `org_type`, `barangay_id`, `registration_no`, `registering_agency`, `date_established`, `contact_no`, `status`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Sample Rice Farmers Association', 'association', 1, 'DOLE-2019-0412', 'DOLE', '2019-03-15', NULL, 'active', 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL),
(2, 'Sample Fisherfolk Cooperative', 'cooperative', 5, 'CDA-9520-1187', 'CDA', '2016-08-02', NULL, 'active', 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `organization_members`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'organization_members' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'organization_members');
CREATE TABLE IF NOT EXISTS `organization_members` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `organization_id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `position` varchar(40) NOT NULL DEFAULT 'Member',
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organization_members`
--

INSERT IGNORE INTO `organization_members` (`id`, `organization_id`, `profile_id`, `position`, `created_at`) VALUES
(1, 1, 2, 'President', '2026-11-29 12:45:35');

-- --------------------------------------------------------

--
-- Table structure for table `production_records`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'production_records' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'production_records');
CREATE TABLE IF NOT EXISTS `production_records` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `production_records`
--

INSERT IGNORE INTO `production_records` (`id`, `profile_id`, `farm_id`, `barangay_id`, `commodity`, `season`, `period_month`, `period_half`, `area_planted_ha`, `area_harvested_ha`, `volume`, `unit`, `farm_gate_price`, `date_monitored`, `monitored_by`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 1, 1, 'rice', 'wet', '2026-11', 1, 1.5000, 1.5000, 6.20, 'mt', 21.50, '2026-11-29', 'Sample technician', 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'profiles' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'profiles');
CREATE TABLE IF NOT EXISTS `profiles` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `profiles`
--

INSERT IGNORE INTO `profiles` (`id`, `last_name`, `first_name`, `middle_name`, `suffix`, `sex`, `birthdate`, `contact_no`, `barangay_id`, `address_detail`, `status`, `name_key`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 'Sanquina', 'Lindsay', 'Diaz', NULL, 'Female', '1980-02-22', '09212444915', 10, 'Prk. N', 'active', 'sanquinalindsay', 1, '2026-11-21 10:50:41', '2026-11-29 15:33:56', NULL),
(3, 'Test', 'Profile', NULL, NULL, 'Male', '1980-01-01', NULL, 1, NULL, 'active', 'testprofile', NULL, '2026-11-21 10:52:06', '2026-11-21 10:52:06', NULL),
(4, 'Test', 'Profile', NULL, NULL, 'Male', '1980-01-01', NULL, 1, NULL, 'active', 'testprofile', NULL, '2026-11-21 10:52:51', '2026-11-21 10:52:51', NULL),
(5, 'Demo', 'User', NULL, NULL, 'Male', '1990-01-15', NULL, 1, NULL, 'active', 'demouser', NULL, '2026-11-21 10:53:49', '2026-11-21 10:53:49', '2026-11-23 00:31:02');

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'programs' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'programs');
CREATE TABLE IF NOT EXISTS `programs` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `programs`
--

INSERT IGNORE INTO `programs` (`id`, `program_no`, `name`, `description`, `objectives`, `source_agency`, `year`, `allocation_amount`, `target_beneficiaries`, `start_date`, `end_date`, `status`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'PRG-2026-001', 'Rice Seed Distribution 2026', 'Certified rice seeds for registered rice farmers.', NULL, 'Department of Agriculture', 2026, 20000.00, 20, '2026-03-01', '2026-12-31', 'ongoing', NULL, '2026-11-22 15:22:25', '2026-11-29 15:48:19', NULL),
(2, 'PRG-2026-002', 'Fertilizer Subsidy 2026', 'Subsidized fertilizer for the wet season.', NULL, 'LGU', 2026, 1000.00, 10, '2026-06-01', '2026-09-30', 'planned', NULL, '2026-11-22 15:22:25', '2026-11-29 15:54:21', NULL),
(3, 'TST-20261122', 'TEST Allocation Program', NULL, NULL, 'Other', 2026, NULL, NULL, NULL, NULL, 'planned', NULL, '2026-11-22 16:13:02', '2026-12-01 19:32:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `program_beneficiaries`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'program_beneficiaries' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'program_beneficiaries');
CREATE TABLE IF NOT EXISTS `program_beneficiaries` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `program_id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `status` enum('identified','validated','approved','served','removed') NOT NULL DEFAULT 'identified',
  `remarks` varchar(255) DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `program_beneficiaries`
--

INSERT IGNORE INTO `program_beneficiaries` (`id`, `program_id`, `profile_id`, `status`, `remarks`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'served', NULL, NULL, '2026-11-22 15:22:25', '2026-11-29 16:12:15'),
(2, 1, 3, 'served', NULL, NULL, '2026-11-22 15:22:25', '2026-11-29 16:14:40'),
(3, 1, 4, 'removed', NULL, NULL, '2026-11-22 15:22:25', '2026-11-22 18:47:21'),
(4, 1, 5, 'removed', NULL, NULL, '2026-11-22 15:22:25', '2026-11-22 15:30:37');

-- --------------------------------------------------------

--
-- Table structure for table `program_unit_allocations`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'program_unit_allocations' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'program_unit_allocations');
CREATE TABLE IF NOT EXISTS `program_unit_allocations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `program_unit_allocations`
--

INSERT IGNORE INTO `program_unit_allocations` (`id`, `program_id`, `unit`, `allocated_amount`, `unit_value`, `distributed_amount`, `distributed_value`, `created_at`, `updated_at`) VALUES
(6, 1, 'bag', 20.00, 1000.00, 4.00, 0.00, '2026-11-29 15:48:19', '2026-11-29 16:14:40'),
(7, 2, 'bag', 10.00, 100.00, 0.00, 0.00, '2026-11-29 15:54:21', '2026-11-29 15:54:21'),
(8, 3, 'bag', 100.00, 150.00, 0.00, 0.00, '2026-12-01 19:32:51', '2026-12-01 19:32:51'),
(9, 3, 'peso', 50000.00, 1.00, 0.00, 0.00, '2026-12-01 19:32:51', '2026-12-01 19:32:51');

-- --------------------------------------------------------

--
-- Table structure for table `sectors`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'sectors' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'sectors');
CREATE TABLE IF NOT EXISTS `sectors` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `code` varchar(50) NOT NULL,
  `category` varchar(50) DEFAULT NULL COMMENT 'Module category: crops, livestock_poultry, fisheries',
  `description` text DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sectors`
--

INSERT IGNORE INTO `sectors` (`id`, `name`, `code`, `category`, `description`, `icon`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Rice', 'RICE', 'crops', 'Rice production and cultivation sector', 'fas fa-leaf', 1, '2026-12-01 13:53:10', '2026-12-01 21:03:22'),
(2, 'Corn', 'CORN', 'crops', 'Corn production and cultivation sector', 'fas fa-corn', 1, '2026-12-01 13:53:10', '2026-12-01 21:03:22'),
(3, 'High-value Crops', 'HVC', 'crops', 'High-value crops including vegetables, fruits, spices, calamansi, cacao, coconut and other tree crops', 'fas fa-apple-alt', 1, '2026-12-01 13:53:10', '2026-12-01 21:03:22'),
(4, 'Sugarcane', 'SUGARCANE', 'crops', 'Sugarcane production and cultivation sector', 'fas fa-sugar-cane', 1, '2026-12-01 13:53:10', '2026-12-01 21:03:22'),
(5, 'Livestock', 'LIVESTOCK', 'livestock_poultry', 'Livestock production', 'fas fa-cow', 1, '2026-12-01 13:53:10', '2026-12-01 21:03:22'),
(6, 'Poultry', 'POULTRY', 'livestock_poultry', 'Poultry production', 'fas fa-feather-alt', 1, '2026-12-01 13:53:10', '2026-12-01 21:03:22'),
(7, 'Fisheries', 'FISHERIES', 'fisheries', 'Aquaculture and fisheries', 'fas fa-fish', 1, '2026-12-01 13:53:10', '2026-12-01 21:03:22');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'settings' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'settings');
CREATE TABLE IF NOT EXISTS `settings` (
  `setting_key` varchar(60) NOT NULL,
  `setting_value` varchar(255) DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT IGNORE INTO `settings` (`setting_key`, `setting_value`, `updated_by`, `updated_at`) VALUES
('approved_by', NULL, NULL, '2026-11-29 12:45:35'),
('approved_title', 'Municipal Agriculturist', NULL, '2026-11-29 12:45:35'),
('contact_no', NULL, NULL, '2026-11-29 12:45:35'),
('email', NULL, NULL, '2026-11-29 12:45:35'),
('municipality', 'Pulupandan', NULL, '2026-11-29 12:45:35'),
('office_name', 'Municipal Agriculture Office', NULL, '2026-11-29 12:45:35'),
('prepared_by', NULL, NULL, '2026-11-29 12:45:35'),
('province', 'Negros Occidental', NULL, '2026-11-29 12:45:35');

-- --------------------------------------------------------

--
-- Table structure for table `trainings`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'trainings' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'trainings');
CREATE TABLE IF NOT EXISTS `trainings` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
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

--
-- Dumping data for table `trainings`
--

INSERT IGNORE INTO `trainings` (`id`, `title`, `activity_type`, `date_held`, `venue`, `barangay_id`, `topic`, `resource_person`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Sample Palay Check Training', 'training', '2026-11-19', 'Barangay Hall', 1, 'Rice crop management', 'Sample resource person', 'Sample record', NULL, '2026-11-29 12:45:35', '2026-11-29 12:45:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `training_participants`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'training_participants' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'training_participants');
CREATE TABLE IF NOT EXISTS `training_participants` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `training_id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `training_participants`
--

INSERT IGNORE INTO `training_participants` (`id`, `training_id`, `profile_id`, `created_at`) VALUES
(1, 1, 2, '2026-11-29 12:45:35'),
(2, 1, 3, '2026-11-29 12:45:35');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'users' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'users');
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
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

--
-- Dumping data for table `users`
--

INSERT IGNORE INTO `users` (`id`, `full_name`, `username`, `email`, `password_hash`, `password_status`, `deactivation_reason`, `deactivated_at`, `deactivated_by`, `role`, `sector`, `is_active`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'Municipal Agriculturist', 'admin', 'admin@mao-system.local', '$2y$10$Jc.x1CmENNMnkBSGUSq3qOcIC6LVMYyJRACwi3PFpuqdqivmuUjJO', NULL, NULL, NULL, NULL, 'agriculturist', 'all', 1, '2026-12-01 21:43:10', '2026-11-19 02:35:39', '2026-11-19 02:35:39'),
(2, 'Crop Technician', 'tech1', 'tech1@mao-system.local', '$2y$10$0Hardx7wGYSPe6N.uqiQAOrRzxau7Ctt9v7QuDY6LPy2o5aaWi2h2', NULL, NULL, NULL, NULL, 'technician', 'crops', 1, '2026-12-01 21:13:14', '2026-11-19 02:36:32', '2026-12-01 19:50:46'),
(3, 'Fisheries Technician', 'tech2', NULL, '$2y$10$OUmxDH57tBqquW9fpexxQuC/Y.CCxKWxcYjH6ej2B5l4JiGvbDSuW', 'needs_change', NULL, NULL, NULL, 'technician', 'crops', 1, '2026-12-01 21:45:58', '2026-12-01 19:35:15', '2026-12-01 20:14:00');

-- --------------------------------------------------------

--
-- Table structure for table `user_audit`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'user_audit' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'user_audit');
CREATE TABLE IF NOT EXISTS `user_audit` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'User being audited (nullable for deleted users)',
  `action` enum('created','password_changed','sectors_assigned','sectors_removed','deactivated','reactivated') NOT NULL COMMENT 'Type of user lifecycle event',
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Previous values (nullable)' CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'New values (nullable)' CHECK (json_valid(`new_values`)),
  `actor_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'User who performed the action (nullable)',
  `reason` varchar(255) DEFAULT NULL COMMENT 'Reason for the action',
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT 'When this audit event was recorded'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Immutable audit trail of user lifecycle events';

--
-- Dumping data for table `user_audit`
--

INSERT IGNORE INTO `user_audit` (`id`, `user_id`, `action`, `old_values`, `new_values`, `actor_id`, `reason`, `created_at`) VALUES
(1, 2, 'sectors_assigned', NULL, '{\"sector_id\":\"3\",\"sector_name\":\"High-value Crops\"}', 1, NULL, '2026-12-01 19:50:46'),
(2, 3, 'sectors_assigned', NULL, '{\"sector_id\":\"2\",\"sector_name\":\"Corn\"}', 1, NULL, '2026-12-01 20:04:43'),
(3, 3, 'sectors_removed', NULL, '{\"sector_id\":2,\"sector_name\":\"Corn\"}', 1, NULL, '2026-12-01 20:04:52'),
(4, 3, 'sectors_assigned', NULL, '{\"sector_id\":\"2\",\"sector_name\":\"Corn\"}', 1, NULL, '2026-12-01 20:13:54'),
(5, 3, 'sectors_removed', NULL, '{\"sector_id\":2,\"sector_name\":\"Corn\"}', 1, NULL, '2026-12-01 20:14:00');

-- --------------------------------------------------------

--
-- Table structure for table `user_sectors`
--

INSERT INTO `_mao_dump_new_tables` (`table_name`) SELECT 'user_sectors' WHERE NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'user_sectors');
CREATE TABLE IF NOT EXISTS `user_sectors` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NOT NULL,
  `sector_id` int(10) UNSIGNED NOT NULL,
  `assigned_by` int(10) UNSIGNED DEFAULT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `removed_at` datetime DEFAULT NULL,
  `removal_reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_sectors`
--

INSERT IGNORE INTO `user_sectors` (`id`, `user_id`, `sector_id`, `assigned_by`, `assigned_at`, `removed_at`, `removal_reason`) VALUES
(1, 2, 7, 1, '2026-12-01 19:40:58', '2026-12-01 19:47:10', 'Updated by user management'),
(2, 3, 7, 1, '2026-12-01 19:41:17', NULL, NULL),
(3, 2, 3, 1, '2026-12-01 19:50:46', NULL, NULL),
(4, 3, 2, 1, '2026-12-01 20:04:43', '2026-12-01 20:04:52', 'Updated by user management'),
(5, 3, 2, 1, '2026-12-01 20:13:54', '2026-12-01 20:14:00', 'Updated by user management');

--
-- Add indexes and foreign keys only for tables created by this import.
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

-- Indexes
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

-- Foreign keys
CALL `_mao_dump_add_fk_if_missing`('assistance_records', 'fk_ar_beneficiary', 'ADD CONSTRAINT `fk_ar_beneficiary` FOREIGN KEY (`program_beneficiary_id`) REFERENCES `program_beneficiaries` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('assistance_records', 'fk_ar_recorded_by', 'ADD CONSTRAINT `fk_ar_recorded_by` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('assistance_records', 'fk_ar_type', 'ADD CONSTRAINT `fk_ar_type` FOREIGN KEY (`assistance_type_id`) REFERENCES `assistance_types` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('damage_reports', 'fk_dm_barangay', 'ADD CONSTRAINT `fk_dm_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('damage_reports', 'fk_dm_created_by', 'ADD CONSTRAINT `fk_dm_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)');
CALL `_mao_dump_add_fk_if_missing`('damage_reports', 'fk_dm_farm', 'ADD CONSTRAINT `fk_dm_farm` FOREIGN KEY (`farm_id`) REFERENCES `farms` (`id`)');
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
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
