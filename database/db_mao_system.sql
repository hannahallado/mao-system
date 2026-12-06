-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 05:12 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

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

CREATE TABLE `assistance_records` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `assistance_records` (`id`, `assistance_no`, `program_beneficiary_id`, `assistance_type_id`, `quantity`, `unit`, `unit_value`, `total_value`, `date_distributed`, `ack_receipt_no`, `released_by`, `duplicate_flag`, `override_reason`, `recorded_by`, `created_at`, `updated_at`) VALUES
(1, 'AST-2026-001', 1, 1, 2.00, 'bag', 750.00, 1500.00, '2026-12-06', 'ACK-2026-001', 'Pearl J. Teodoro', 0, NULL, 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(2, 'AST-2026-002', 3, 3, 1.00, 'set', 1200.00, 1200.00, '2026-12-06', 'ACK-2026-002', 'Pearl J. Teodoro', 0, NULL, 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(101, 'AST-2025-00001', 112, 1, 3.00, 'bag', 1400.00, 4200.00, '2025-04-11', 'AR-2025-0101', 'Crop Technician', 0, NULL, 2, '2025-04-11 16:16:31', '2025-04-11 16:16:31'),
(102, 'AST-2025-00002', 108, 1, 3.00, 'bag', 1400.00, 4200.00, '2025-04-24', 'AR-2025-0102', 'Municipal Agriculturist', 0, NULL, 1, '2025-04-24 09:21:22', '2025-04-24 09:21:22'),
(103, 'AST-2025-00003', 105, 1, 2.00, 'bag', 1400.00, 2800.00, '2025-05-03', 'AR-2025-0103', 'Crop Technician', 0, NULL, 2, '2025-05-03 08:18:47', '2025-05-03 08:18:47'),
(104, 'AST-2025-00004', 104, 1, 3.00, 'bag', 1400.00, 4200.00, '2025-05-30', 'AR-2025-0104', 'Municipal Agriculturist', 0, NULL, 1, '2025-05-30 09:59:25', '2025-05-30 09:59:25'),
(105, 'AST-2025-00005', 103, 1, 2.00, 'bag', 1400.00, 2800.00, '2025-06-01', 'AR-2025-0105', 'Crop Technician', 0, NULL, 2, '2025-06-01 16:34:32', '2025-06-01 16:34:32'),
(106, 'AST-2025-00006', 102, 1, 3.00, 'bag', 1400.00, 4200.00, '2025-06-05', 'AR-2025-0106', 'Municipal Agriculturist', 0, NULL, 1, '2025-06-05 08:31:23', '2025-06-05 08:31:23'),
(107, 'AST-2025-00007', 110, 1, 3.00, 'bag', 1400.00, 4200.00, '2025-07-07', 'AR-2025-0107', 'Municipal Agriculturist', 0, NULL, 1, '2025-07-07 11:57:09', '2025-07-07 11:57:09'),
(108, 'AST-2025-00008', 107, 1, 4.00, 'bag', 1400.00, 5600.00, '2025-08-25', 'AR-2025-0108', 'Municipal Agriculturist', 0, NULL, 1, '2025-08-25 13:26:27', '2025-08-25 13:26:27'),
(109, 'AST-2025-00009', 111, 1, 4.00, 'bag', 1400.00, 5600.00, '2025-09-11', 'AR-2025-0109', 'Crop Technician', 0, NULL, 2, '2025-09-11 11:10:58', '2025-09-11 11:10:58'),
(110, 'AST-2025-00010', 109, 1, 2.00, 'bag', 1400.00, 2800.00, '2025-09-16', 'AR-2025-0110', 'Municipal Agriculturist', 0, NULL, 1, '2025-09-16 10:35:18', '2025-09-16 10:35:18'),
(111, 'AST-2025-00011', 106, 1, 4.00, 'bag', 1400.00, 5600.00, '2025-10-28', 'AR-2025-0111', 'Crop Technician', 0, NULL, 2, '2025-10-28 12:10:50', '2025-10-28 12:10:50'),
(112, 'AST-2025-00012', 101, 1, 2.00, 'bag', 1400.00, 2800.00, '2025-12-14', 'AR-2025-0112', 'Crop Technician', 0, NULL, 2, '2025-12-14 11:10:07', '2025-12-14 11:10:07'),
(113, 'AST-2026-00003', 156, 10, 1.00, 'policy', 600.00, 600.00, '2026-03-03', NULL, 'Crop Technician', 0, NULL, 2, '2026-03-03 10:07:38', '2026-03-03 10:07:38'),
(114, 'AST-2026-00004', 169, 10, 1.00, 'policy', 600.00, 600.00, '2026-03-08', 'AR-2026-0114', 'Crop Technician', 0, NULL, 2, '2026-03-08 08:42:15', '2026-03-08 08:42:15'),
(115, 'AST-2026-00005', 118, 1, 4.00, 'bag', 1400.00, 5600.00, '2026-03-10', 'AR-2026-0115', 'Crop Technician', 0, NULL, 2, '2026-03-10 11:16:02', '2026-03-10 11:16:02'),
(116, 'AST-2026-00006', 157, 10, 1.00, 'policy', 600.00, 600.00, '2026-03-12', 'AR-2026-0116', 'Crop Technician', 0, NULL, 2, '2026-03-12 11:37:45', '2026-03-12 11:37:45'),
(117, 'AST-2026-00007', 145, 2, 6.00, 'pack', 150.00, 900.00, '2026-03-13', 'AR-2026-0117', 'Crop Technician', 0, NULL, 2, '2026-03-13 15:39:39', '2026-03-13 15:39:39'),
(118, 'AST-2026-00008', 113, 1, 3.00, 'bag', 1400.00, 4200.00, '2026-03-14', 'AR-2026-0118', 'Crop Technician', 0, NULL, 2, '2026-03-14 16:19:48', '2026-03-14 16:19:48'),
(119, 'AST-2026-00009', 154, 10, 1.00, 'policy', 600.00, 600.00, '2026-03-19', 'AR-2026-0119', 'Municipal Agriculturist', 0, NULL, 1, '2026-03-19 15:49:04', '2026-03-19 15:49:04'),
(120, 'AST-2026-00010', 137, 2, 6.00, 'pack', 150.00, 900.00, '2026-03-21', 'AR-2026-0120', 'Crop Technician', 0, NULL, 2, '2026-03-21 14:49:39', '2026-03-21 14:49:39'),
(121, 'AST-2026-00011', 160, 10, 1.00, 'policy', 600.00, 600.00, '2026-03-22', NULL, 'Crop Technician', 0, NULL, 2, '2026-03-22 09:35:28', '2026-03-22 09:35:28'),
(122, 'AST-2026-00012', 121, 1, 2.00, 'bag', 1400.00, 2800.00, '2026-04-01', 'AR-2026-0122', 'Crop Technician', 0, NULL, 2, '2026-04-01 15:04:21', '2026-04-01 15:04:21'),
(123, 'AST-2026-00013', 143, 2, 4.00, 'pack', 150.00, 600.00, '2026-04-03', 'AR-2026-0123', 'Municipal Agriculturist', 0, NULL, 1, '2026-04-03 10:01:48', '2026-04-03 10:01:48'),
(124, 'AST-2026-00014', 120, 1, 2.00, 'bag', 1400.00, 2800.00, '2026-04-04', 'AR-2026-0124', 'Municipal Agriculturist', 0, NULL, 1, '2026-04-04 08:04:56', '2026-04-04 08:04:56'),
(125, 'AST-2026-00015', 158, 10, 1.00, 'policy', 600.00, 600.00, '2026-04-06', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-04-06 16:07:00', '2026-04-06 16:07:00'),
(126, 'AST-2026-00016', 168, 10, 1.00, 'policy', 600.00, 600.00, '2026-04-22', 'AR-2026-0126', 'Municipal Agriculturist', 0, NULL, 1, '2026-04-22 13:13:07', '2026-04-22 13:13:07'),
(127, 'AST-2026-00017', 164, 10, 1.00, 'policy', 600.00, 600.00, '2026-04-24', 'AR-2026-0127', 'Crop Technician', 0, NULL, 2, '2026-04-24 11:42:37', '2026-04-24 11:42:37'),
(128, 'AST-2026-00018', 125, 1, 3.00, 'bag', 1400.00, 4200.00, '2026-04-30', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-04-30 11:06:19', '2026-04-30 11:06:19'),
(129, 'AST-2026-00019', 141, 2, 5.00, 'pack', 150.00, 750.00, '2026-05-05', 'AR-2026-0129', 'Crop Technician', 0, NULL, 2, '2026-05-05 15:54:08', '2026-05-05 15:54:08'),
(130, 'AST-2026-00020', 124, 1, 2.00, 'bag', 1400.00, 2800.00, '2026-05-11', 'AR-2026-0130', 'Municipal Agriculturist', 0, NULL, 1, '2026-05-11 12:08:19', '2026-05-11 12:08:19'),
(131, 'AST-2026-00021', 192, 6, 2.00, 'head', 5800.00, 11600.00, '2026-05-11', NULL, 'Crop Technician', 0, NULL, 2, '2026-05-11 12:11:28', '2026-05-11 12:11:28'),
(132, 'AST-2026-00022', 159, 10, 1.00, 'policy', 600.00, 600.00, '2026-05-25', 'AR-2026-0132', 'Crop Technician', 0, NULL, 2, '2026-05-25 10:27:09', '2026-05-25 10:27:09'),
(133, 'AST-2026-00023', 167, 10, 1.00, 'policy', 600.00, 600.00, '2026-05-25', 'AR-2026-0133', 'Crop Technician', 0, NULL, 2, '2026-05-25 16:43:29', '2026-05-25 16:43:29'),
(134, 'AST-2026-00024', 155, 10, 1.00, 'policy', 600.00, 600.00, '2026-05-28', 'AR-2026-0134', 'Municipal Agriculturist', 0, NULL, 1, '2026-05-28 10:00:02', '2026-05-28 10:00:02'),
(135, 'AST-2026-00025', 162, 10, 1.00, 'policy', 600.00, 600.00, '2026-06-03', 'AR-2026-0135', 'Municipal Agriculturist', 0, NULL, 1, '2026-06-03 15:01:44', '2026-06-03 15:01:44'),
(136, 'AST-2026-00026', 170, 10, 1.00, 'policy', 600.00, 600.00, '2026-06-04', 'AR-2026-0136', 'Municipal Agriculturist', 0, NULL, 1, '2026-06-04 09:56:07', '2026-06-04 09:56:07'),
(137, 'AST-2026-00027', 197, 6, 1.00, 'head', 5800.00, 5800.00, '2026-06-09', 'AR-2026-0137', 'Crop Technician', 0, NULL, 2, '2026-06-09 11:10:29', '2026-06-09 11:10:29'),
(138, 'AST-2026-00028', 163, 10, 1.00, 'policy', 600.00, 600.00, '2026-06-10', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-06-10 15:01:50', '2026-06-10 15:01:50'),
(139, 'AST-2026-00029', 165, 10, 1.00, 'policy', 600.00, 600.00, '2026-06-14', 'AR-2026-0139', 'Municipal Agriculturist', 0, NULL, 1, '2026-06-14 08:29:22', '2026-06-14 08:29:22'),
(140, 'AST-2026-00030', 134, 2, 4.00, 'pack', 150.00, 600.00, '2026-06-15', NULL, 'Municipal Agriculturist', 1, 'Replanting after flooding of the first parcel; approved by the Municipal Agriculturist.', 1, '2026-06-15 13:29:31', '2026-06-15 13:29:31'),
(141, 'AST-2026-00031', 189, 3, 2.00, 'bag', 1800.00, 3600.00, '2026-06-20', 'AR-2026-0141', 'Crop Technician', 0, NULL, 2, '2026-06-20 16:35:23', '2026-06-20 16:35:23'),
(142, 'AST-2026-00032', 166, 10, 1.00, 'policy', 600.00, 600.00, '2026-06-22', 'AR-2026-0142', 'Crop Technician', 0, NULL, 2, '2026-06-22 13:37:53', '2026-06-22 13:37:53'),
(143, 'AST-2026-00033', 161, 10, 1.00, 'policy', 600.00, 600.00, '2026-06-23', 'AR-2026-0143', 'Crop Technician', 0, NULL, 2, '2026-06-23 11:10:10', '2026-06-23 11:10:10'),
(144, 'AST-2026-00034', 185, 3, 6.00, 'bag', 1800.00, 10800.00, '2026-06-24', 'AR-2026-0144', 'Municipal Agriculturist', 0, NULL, 1, '2026-06-24 09:53:39', '2026-06-24 09:53:39'),
(145, 'AST-2026-00035', 180, 3, 4.00, 'bag', 1800.00, 7200.00, '2026-06-25', 'AR-2026-0145', 'Municipal Agriculturist', 0, NULL, 1, '2026-06-25 15:51:14', '2026-06-25 15:51:14'),
(146, 'AST-2026-00036', 186, 3, 3.00, 'bag', 1800.00, 5400.00, '2026-06-27', 'AR-2026-0146', 'Municipal Agriculturist', 0, NULL, 1, '2026-06-27 09:59:54', '2026-06-27 09:59:54'),
(147, 'AST-2026-00037', 153, 10, 1.00, 'policy', 600.00, 600.00, '2026-06-28', NULL, 'Crop Technician', 0, NULL, 2, '2026-06-28 08:10:44', '2026-06-28 08:10:44'),
(148, 'AST-2026-00038', 147, 2, 6.00, 'pack', 150.00, 900.00, '2026-07-06', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-07-06 08:18:16', '2026-07-06 08:18:16'),
(149, 'AST-2026-00039', 116, 1, 3.00, 'bag', 1400.00, 4200.00, '2026-07-07', 'AR-2026-0149', 'Crop Technician', 0, NULL, 2, '2026-07-07 14:43:39', '2026-07-07 14:43:39'),
(150, 'AST-2026-00040', 136, 2, 6.00, 'pack', 150.00, 900.00, '2026-07-08', NULL, 'Crop Technician', 1, 'Household garden kit for a school-linked project; approved after review.', 2, '2026-07-08 15:53:44', '2026-07-08 15:53:44'),
(151, 'AST-2026-00041', 182, 3, 5.00, 'bag', 1800.00, 9000.00, '2026-07-08', 'AR-2026-0151', 'Municipal Agriculturist', 0, NULL, 1, '2026-07-08 11:06:06', '2026-07-08 11:06:06'),
(152, 'AST-2026-00042', 171, 4, 2.00, 'bag', 1900.00, 3800.00, '2026-07-09', NULL, 'Crop Technician', 0, NULL, 2, '2026-07-09 08:00:27', '2026-07-09 08:00:27'),
(153, 'AST-2026-00043', 207, 7, 1.00, 'unit', 45000.00, 45000.00, '2026-07-09', 'AR-2026-0153', 'Municipal Agriculturist', 0, NULL, 1, '2026-07-09 14:06:07', '2026-07-09 14:06:07'),
(154, 'AST-2026-00044', 146, 2, 4.00, 'pack', 150.00, 600.00, '2026-07-15', 'AR-2026-0154', 'Municipal Agriculturist', 0, NULL, 1, '2026-07-15 08:30:27', '2026-07-15 08:30:27'),
(155, 'AST-2026-00045', 173, 3, 4.00, 'bag', 1800.00, 7200.00, '2026-07-24', 'AR-2026-0155', 'Municipal Agriculturist', 0, NULL, 1, '2026-07-24 13:12:41', '2026-07-24 13:12:41'),
(156, 'AST-2026-00046', 175, 4, 6.00, 'bag', 1900.00, 11400.00, '2026-07-24', 'AR-2026-0156', 'Municipal Agriculturist', 0, NULL, 1, '2026-07-24 12:06:21', '2026-07-24 12:06:21'),
(157, 'AST-2026-00047', 200, 6, 1.00, 'head', 5800.00, 5800.00, '2026-07-26', 'AR-2026-0157', 'Crop Technician', 0, NULL, 2, '2026-07-26 14:47:47', '2026-07-26 14:47:47'),
(158, 'AST-2026-00048', 209, 8, 1.00, 'set', 8000.00, 8000.00, '2026-07-28', 'AR-2026-0158', 'Municipal Agriculturist', 0, NULL, 1, '2026-07-28 15:00:11', '2026-07-28 15:00:11'),
(159, 'AST-2026-00049', 214, 7, 1.00, 'unit', 45000.00, 45000.00, '2026-08-04', 'AR-2026-0159', 'Municipal Agriculturist', 0, NULL, 1, '2026-08-04 15:37:51', '2026-08-04 15:37:51'),
(160, 'AST-2026-00050', 190, 3, 5.00, 'bag', 1800.00, 9000.00, '2026-08-06', 'AR-2026-0160', 'Crop Technician', 0, NULL, 2, '2026-08-06 09:00:38', '2026-08-06 09:00:38'),
(161, 'AST-2026-00051', 210, 8, 1.00, 'set', 8000.00, 8000.00, '2026-08-07', 'AR-2026-0161', 'Municipal Agriculturist', 0, NULL, 1, '2026-08-07 08:10:23', '2026-08-07 08:10:23'),
(162, 'AST-2026-00052', 119, 1, 3.00, 'bag', 1400.00, 4200.00, '2026-08-18', 'AR-2026-0162', 'Municipal Agriculturist', 0, NULL, 1, '2026-08-18 15:26:48', '2026-08-18 15:26:48'),
(163, 'AST-2026-00053', 176, 4, 4.00, 'bag', 1900.00, 7600.00, '2026-08-18', NULL, 'Crop Technician', 0, NULL, 2, '2026-08-18 16:04:55', '2026-08-18 16:04:55'),
(164, 'AST-2026-00054', 194, 6, 2.00, 'head', 5800.00, 11600.00, '2026-08-26', NULL, 'Crop Technician', 0, NULL, 2, '2026-08-26 09:37:18', '2026-08-26 09:37:18'),
(165, 'AST-2026-00055', 144, 2, 6.00, 'pack', 150.00, 900.00, '2026-08-29', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-08-29 12:54:40', '2026-08-29 12:54:40'),
(166, 'AST-2026-00056', 179, 3, 6.00, 'bag', 1800.00, 10800.00, '2026-09-04', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-09-04 09:20:23', '2026-09-04 09:20:23'),
(167, 'AST-2026-00057', 174, 4, 5.00, 'bag', 1900.00, 9500.00, '2026-09-06', 'AR-2026-0167', 'Crop Technician', 0, NULL, 2, '2026-09-06 08:01:25', '2026-09-06 08:01:25'),
(168, 'AST-2026-00058', 187, 3, 5.00, 'bag', 1800.00, 9000.00, '2026-09-06', 'AR-2026-0168', 'Crop Technician', 0, NULL, 2, '2026-09-06 15:14:36', '2026-09-06 15:14:36'),
(169, 'AST-2026-00059', 184, 3, 6.00, 'bag', 1800.00, 10800.00, '2026-09-07', 'AR-2026-0169', 'Municipal Agriculturist', 0, NULL, 1, '2026-09-07 13:44:55', '2026-09-07 13:44:55'),
(170, 'AST-2026-00060', 188, 4, 6.00, 'bag', 1900.00, 11400.00, '2026-09-10', 'AR-2026-0170', 'Crop Technician', 0, NULL, 2, '2026-09-10 09:54:26', '2026-09-10 09:54:26'),
(171, 'AST-2026-00061', 177, 3, 3.00, 'bag', 1800.00, 5400.00, '2026-09-11', NULL, 'Municipal Agriculturist', 0, NULL, 1, '2026-09-11 10:06:50', '2026-09-11 10:06:50'),
(172, 'AST-2026-00062', 183, 3, 6.00, 'bag', 1800.00, 10800.00, '2026-09-11', 'AR-2026-0172', 'Municipal Agriculturist', 0, NULL, 1, '2026-09-11 14:50:53', '2026-09-11 14:50:53'),
(173, 'AST-2026-00063', 199, 6, 1.00, 'head', 5800.00, 5800.00, '2026-09-13', NULL, 'Crop Technician', 0, NULL, 2, '2026-09-13 11:33:16', '2026-09-13 11:33:16'),
(174, 'AST-2026-00064', 216, 8, 1.00, 'set', 8000.00, 8000.00, '2026-09-18', 'AR-2026-0174', 'Municipal Agriculturist', 0, NULL, 1, '2026-09-18 13:07:03', '2026-09-18 13:07:03'),
(175, 'AST-2026-00065', 142, 2, 6.00, 'pack', 150.00, 900.00, '2026-09-22', 'AR-2026-0175', 'Crop Technician', 0, NULL, 2, '2026-09-22 11:19:36', '2026-09-22 11:19:36'),
(176, 'AST-2026-00066', 138, 2, 5.00, 'pack', 150.00, 750.00, '2026-09-26', 'AR-2026-0176', 'Municipal Agriculturist', 0, NULL, 1, '2026-09-26 15:02:48', '2026-09-26 15:02:48'),
(177, 'AST-2026-00067', 172, 3, 4.00, 'bag', 1800.00, 7200.00, '2026-09-27', 'AR-2026-0177', 'Crop Technician', 0, NULL, 2, '2026-09-27 11:58:46', '2026-09-27 11:58:46'),
(178, 'AST-2026-00068', 181, 4, 4.00, 'bag', 1900.00, 7600.00, '2026-09-28', 'AR-2026-0178', 'Crop Technician', 0, NULL, 2, '2026-09-28 09:31:05', '2026-09-28 09:31:05'),
(179, 'AST-2026-00069', 178, 4, 2.00, 'bag', 1900.00, 3800.00, '2026-09-30', 'AR-2026-0179', 'Municipal Agriculturist', 0, NULL, 1, '2026-09-30 11:11:07', '2026-09-30 11:11:07'),
(180, 'AST-2026-00070', 191, 6, 2.00, 'head', 5800.00, 11600.00, '2026-10-04', 'AR-2026-0180', 'Crop Technician', 0, NULL, 2, '2026-10-04 12:09:15', '2026-10-04 12:09:15'),
(181, 'AST-2026-00071', 212, 8, 1.00, 'set', 8000.00, 8000.00, '2026-10-05', 'AR-2026-0181', 'Municipal Agriculturist', 0, NULL, 1, '2026-10-05 13:26:42', '2026-10-05 13:26:42'),
(182, 'AST-2026-00072', 117, 1, 4.00, 'bag', 1400.00, 5600.00, '2026-10-16', 'AR-2026-0182', 'Municipal Agriculturist', 0, NULL, 1, '2026-10-16 16:10:56', '2026-10-16 16:10:56'),
(183, 'AST-2026-00073', 128, 1, 2.00, 'bag', 1400.00, 2800.00, '2026-10-16', 'AR-2026-0183', 'Municipal Agriculturist', 0, NULL, 1, '2026-10-16 15:15:14', '2026-10-16 15:15:14'),
(184, 'AST-2026-00074', 140, 2, 4.00, 'pack', 150.00, 600.00, '2026-10-19', 'AR-2026-0184', 'Crop Technician', 0, NULL, 2, '2026-10-19 15:47:12', '2026-10-19 15:47:12'),
(185, 'AST-2026-00075', 193, 6, 2.00, 'head', 5800.00, 11600.00, '2026-10-22', 'AR-2026-0185', 'Crop Technician', 0, NULL, 2, '2026-10-22 12:33:51', '2026-10-22 12:33:51'),
(186, 'AST-2026-00076', 211, 8, 1.00, 'set', 8000.00, 8000.00, '2026-10-23', 'AR-2026-0186', 'Municipal Agriculturist', 0, NULL, 1, '2026-10-23 09:37:40', '2026-10-23 09:37:40'),
(187, 'AST-2026-00077', 227, 9, 4000.00, 'peso', 1.00, 4000.00, '2026-10-23', 'AR-2026-0187', 'Crop Technician', 0, NULL, 2, '2026-10-23 11:10:45', '2026-10-23 11:10:45'),
(188, 'AST-2026-00078', 139, 2, 5.00, 'pack', 150.00, 750.00, '2026-10-25', NULL, 'Crop Technician', 0, NULL, 2, '2026-10-25 13:59:30', '2026-10-25 13:59:30'),
(189, 'AST-2026-00079', 228, 9, 4000.00, 'peso', 1.00, 4000.00, '2026-10-26', 'AR-2026-0189', 'Crop Technician', 0, NULL, 2, '2026-10-26 09:43:53', '2026-10-26 09:43:53'),
(190, 'AST-2026-00080', 208, 8, 1.00, 'set', 8000.00, 8000.00, '2026-10-28', 'AR-2026-0190', 'Municipal Agriculturist', 0, NULL, 1, '2026-10-28 10:42:01', '2026-10-28 10:42:01'),
(191, 'AST-2026-00081', 229, 9, 5000.00, 'peso', 1.00, 5000.00, '2026-10-28', 'AR-2026-0191', 'Crop Technician', 0, NULL, 2, '2026-10-28 14:09:13', '2026-10-28 14:09:13'),
(192, 'AST-2026-00082', 215, 7, 1.00, 'unit', 45000.00, 45000.00, '2026-10-29', 'AR-2026-0192', 'Municipal Agriculturist', 0, NULL, 1, '2026-10-29 15:22:31', '2026-10-29 15:22:31'),
(193, 'AST-2026-00083', 135, 2, 6.00, 'pack', 150.00, 900.00, '2026-10-30', 'AR-2026-0193', 'Crop Technician', 1, 'Second parcel located in another barangay; validated by the technician.', 2, '2026-10-30 13:59:05', '2026-10-30 13:59:05'),
(194, 'AST-2026-00084', 233, 9, 5000.00, 'peso', 1.00, 5000.00, '2026-10-30', 'AR-2026-0194', 'Crop Technician', 0, NULL, 2, '2026-10-30 14:34:25', '2026-10-30 14:34:25'),
(195, 'AST-2026-00085', 196, 6, 2.00, 'head', 5800.00, 11600.00, '2026-11-01', 'AR-2026-0195', 'Municipal Agriculturist', 0, NULL, 1, '2026-11-01 10:45:27', '2026-11-01 10:45:27'),
(196, 'AST-2026-00086', 230, 9, 5000.00, 'peso', 1.00, 5000.00, '2026-11-01', 'AR-2026-0196', 'Crop Technician', 0, NULL, 2, '2026-11-01 13:25:54', '2026-11-01 13:25:54'),
(197, 'AST-2026-00087', 213, 8, 1.00, 'set', 8000.00, 8000.00, '2026-11-03', 'AR-2026-0197', 'Municipal Agriculturist', 0, NULL, 1, '2026-11-03 12:42:17', '2026-11-03 12:42:17'),
(198, 'AST-2026-00088', 225, 9, 5000.00, 'peso', 1.00, 5000.00, '2026-11-04', 'AR-2026-0198', 'Crop Technician', 0, NULL, 2, '2026-11-04 16:27:44', '2026-11-04 16:27:44'),
(199, 'AST-2026-00089', 115, 1, 2.00, 'bag', 1400.00, 2800.00, '2026-11-05', 'AR-2026-0199', 'Crop Technician', 0, NULL, 2, '2026-11-05 15:26:18', '2026-11-05 15:26:18'),
(200, 'AST-2026-00090', 195, 6, 1.00, 'head', 5800.00, 5800.00, '2026-11-05', 'AR-2026-0200', 'Crop Technician', 0, NULL, 2, '2026-11-05 09:42:06', '2026-11-05 09:42:06'),
(201, 'AST-2026-00091', 114, 1, 3.00, 'bag', 1400.00, 4200.00, '2026-11-07', 'AR-2026-0201', 'Municipal Agriculturist', 0, NULL, 1, '2026-11-07 14:17:51', '2026-11-07 14:17:51'),
(202, 'AST-2026-00092', 226, 9, 4000.00, 'peso', 1.00, 4000.00, '2026-11-07', 'AR-2026-0202', 'Municipal Agriculturist', 0, NULL, 1, '2026-11-07 15:35:54', '2026-11-07 15:35:54'),
(203, 'AST-2026-00093', 222, 9, 3000.00, 'peso', 1.00, 3000.00, '2026-11-08', 'AR-2026-0203', 'Municipal Agriculturist', 0, NULL, 1, '2026-11-08 09:59:41', '2026-11-08 09:59:41'),
(204, 'AST-2026-00094', 231, 9, 4000.00, 'peso', 1.00, 4000.00, '2026-11-09', 'AR-2026-0204', 'Crop Technician', 0, NULL, 2, '2026-11-09 13:32:30', '2026-11-09 13:32:30'),
(205, 'AST-2026-00095', 232, 9, 3000.00, 'peso', 1.00, 3000.00, '2026-11-19', 'AR-2026-0205', 'Municipal Agriculturist', 0, NULL, 1, '2026-11-19 12:42:38', '2026-11-19 12:42:38'),
(206, 'AST-2026-00096', 127, 1, 3.00, 'bag', 1400.00, 4200.00, '2026-11-21', NULL, 'Crop Technician', 0, NULL, 2, '2026-11-21 08:31:14', '2026-11-21 08:31:14'),
(207, 'AST-2026-00097', 206, 7, 1.00, 'unit', 45000.00, 45000.00, '2026-11-21', 'AR-2026-0207', 'Municipal Agriculturist', 0, NULL, 1, '2026-11-21 08:01:33', '2026-11-21 08:01:33'),
(208, 'AST-2026-00098', 224, 9, 5000.00, 'peso', 1.00, 5000.00, '2026-11-22', 'AR-2026-0208', 'Municipal Agriculturist', 0, NULL, 1, '2026-11-22 13:34:53', '2026-11-22 13:34:53'),
(209, 'AST-2026-00099', 223, 9, 5000.00, 'peso', 1.00, 5000.00, '2026-11-25', NULL, 'Crop Technician', 0, NULL, 2, '2026-11-25 14:19:26', '2026-11-25 14:19:26'),
(210, 'AST-2026-00100', 122, 1, 2.00, 'bag', 1400.00, 2800.00, '2026-11-28', NULL, 'Crop Technician', 0, NULL, 2, '2026-11-28 12:29:33', '2026-11-28 12:29:33'),
(211, 'AST-2026-00101', 126, 1, 2.00, 'bag', 1400.00, 2800.00, '2026-12-02', 'AR-2026-0211', 'Municipal Agriculturist', 0, NULL, 1, '2026-12-02 15:43:11', '2026-12-02 15:43:11'),
(212, 'AST-2026-00102', 123, 1, 3.00, 'bag', 1400.00, 4200.00, '2026-12-04', 'AR-2026-0212', 'Municipal Agriculturist', 0, NULL, 1, '2026-12-04 13:51:05', '2026-12-04 13:51:05'),
(213, 'AST-2026-00103', 198, 6, 2.00, 'head', 5800.00, 11600.00, '2026-12-05', 'AR-2026-0213', 'Municipal Agriculturist', 0, NULL, 1, '2026-12-05 13:07:36', '2026-12-05 13:07:36');

-- --------------------------------------------------------

--
-- Table structure for table `assistance_types`
--

CREATE TABLE `assistance_types` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `assistance_types` (`id`, `name`, `category`, `unit`, `duplicate_window_months`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Rice Seeds', 'seeds', 'bag', 6, 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(2, 'Complete Fertilizer', 'fertilizer', 'bag', 6, 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(3, 'Fishing Gear', 'fishing_gear', 'set', 12, 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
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

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `table_name`, `record_id`, `old_values`, `new_values`, `note`, `created_at`) VALUES
(1, 1, 'create', 'backup', 0, NULL, '{\"tables\":27,\"file\":\"mao-system-20261207-001022-b16b8bef.sql\"}', 'Database backup saved on the server', '2026-12-07 00:10:22'),
(2, 1, '', 'backup', 0, NULL, '{\"file\":\"mao-system-20261206-230543-ba828af0.sql\",\"success\":false,\"safety_backup\":\"mao-system-pre-restore-20261207-001031-6b876652.sql\"}', 'Database restore failed', '2026-12-07 00:10:32'),
(3, 1, '', 'backup', 0, NULL, '{\"file\":\"mao-system-pre-restore-20261207-001031-6b876652.sql\",\"valid\":true,\"tables\":27}', 'Database backup verified', '2026-12-07 00:10:42'),
(4, 1, '', 'backup', 0, NULL, '{\"file\":\"mao-system-20261207-001022-b16b8bef.sql\",\"valid\":true,\"tables\":27}', 'Database backup verified', '2026-12-07 00:10:48');

-- --------------------------------------------------------

--
-- Table structure for table `barangays`
--

CREATE TABLE `barangays` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `psgc_code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barangays`
--

INSERT INTO `barangays` (`id`, `name`, `psgc_code`) VALUES
(1, 'Barangay Zone 1-A', NULL),
(2, 'Barangay Zone 4-A', NULL),
(3, 'Barangay Zone 1', NULL),
(4, 'Barangay Zone 2', NULL),
(5, 'Barangay Zone 3', NULL),
(6, 'Barangay Zone 4', NULL),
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

CREATE TABLE `damage_reports` (
  `id` int(10) UNSIGNED NOT NULL,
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

--
-- Dumping data for table `damage_reports`
--

INSERT INTO `damage_reports` (`id`, `profile_id`, `farm_id`, `fishery_asset_id`, `barangay_id`, `date_occurred`, `cause_type`, `calamity_name`, `commodity`, `affected_area_ha`, `estimated_loss`, `severity`, `action_taken`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 2, NULL, 2, '2026-11-26', 'pest', 'Fall Armyworm Infestation', 'corn', 0.2000, 5000.00, 'moderate', 'Field inspection and crop management advice provided', 'Affected area assessed during field inspection', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 158, 166, NULL, 7, '2026-10-14', 'typhoon', 'Typhoon', 'rice', 1.2080, 103458.59, 'high', 'Damage assessment done; endorsed for calamity assistance and crop insurance claim.', NULL, 2, '2026-10-14 12:53:42', '2026-10-14 14:23:30', NULL),
(102, 117, 121, NULL, 13, '2026-10-14', 'typhoon', 'Typhoon', 'rice', 0.9500, 73188.73, 'total', 'Damage assessment done; endorsed for calamity assistance and crop insurance claim.', NULL, 2, '2026-10-14 10:25:08', '2026-10-14 14:51:48', NULL),
(103, 110, 110, NULL, 19, '2026-10-17', 'typhoon', 'Typhoon', 'corn', 1.0450, 57031.64, 'moderate', 'Damage assessment done; endorsed for calamity assistance and crop insurance claim.', NULL, 2, '2026-10-17 13:59:03', '2026-10-17 16:16:32', NULL),
(104, 127, 133, NULL, 8, '2026-10-15', 'typhoon', 'Typhoon', 'banana', 0.9280, 72614.95, 'high', 'Damage assessment done; endorsed for calamity assistance and crop insurance claim.', NULL, 2, '2026-10-15 16:54:27', '2026-10-15 16:57:02', NULL),
(105, 104, 105, NULL, 20, '2026-10-17', 'typhoon', 'Typhoon', 'vegetables', 0.4050, 60319.29, 'moderate', 'Damage assessment done; endorsed for calamity assistance and crop insurance claim.', NULL, 2, '2026-10-17 14:25:00', '2026-10-17 09:08:16', NULL),
(106, 113, 114, NULL, 17, '2026-10-18', 'flood', 'Flood', 'rice', 0.5450, 40572.78, 'moderate', 'Field validation conducted; replanting advised once water recedes.', NULL, 2, '2026-10-18 16:33:45', '2026-10-18 14:33:41', NULL),
(107, 103, 104, NULL, 2, '2026-10-18', 'flood', 'Flood', 'vegetables', 0.1680, 23950.33, 'high', 'Field validation conducted; replanting advised once water recedes.', NULL, 2, '2026-10-18 15:24:02', '2026-10-18 11:26:21', NULL),
(108, 113, 114, NULL, 17, '2026-03-21', 'drought', 'Drought', 'rice', 0.5450, 41055.32, 'moderate', 'Advised on water-saving practices and early-maturing varieties.', NULL, 2, '2026-03-21 16:51:40', '2026-03-21 12:12:49', NULL),
(109, 133, 140, NULL, 11, '2026-03-20', 'drought', 'Drought', 'corn', 0.2540, 10367.87, 'low', 'Advised on water-saving practices and early-maturing varieties.', NULL, 2, '2026-03-20 15:41:55', '2026-03-20 13:23:13', NULL),
(110, 103, 104, NULL, 2, '2026-03-20', 'drought', 'Drought', 'vegetables', 0.1680, 24622.08, 'high', 'Advised on water-saving practices and early-maturing varieties.', NULL, 2, '2026-03-20 16:42:26', '2026-03-20 14:00:20', NULL),
(111, 133, 140, NULL, 11, '2026-06-12', 'pest', 'Fall armyworm', 'corn', 0.6350, 37040.31, 'moderate', 'Recommended light trapping, handpicking and recommended insecticide rotation.', NULL, 2, '2026-06-12 15:13:37', '2026-06-12 14:52:22', NULL),
(112, 133, 140, NULL, 11, '2026-06-12', 'pest', 'Fall armyworm', 'corn', 0.2540, 12749.91, 'low', 'Recommended light trapping, handpicking and recommended insecticide rotation.', NULL, 2, '2026-06-12 13:02:44', '2026-06-12 14:50:53', NULL),
(113, 116, 119, NULL, 19, '2026-08-05', 'pest', 'Rice black bugs', 'rice', 1.0550, 82035.36, 'moderate', 'Technical assistance: synchronized planting and light traps provided.', NULL, 2, '2026-08-05 15:12:54', '2026-08-05 13:45:13', NULL),
(114, 135, 143, NULL, 8, '2026-08-06', 'pest', 'Rice black bugs', 'rice', 1.3280, 83114.50, 'high', 'Technical assistance: synchronized planting and light traps provided.', NULL, 2, '2026-08-06 09:13:26', '2026-08-06 12:16:23', NULL),
(115, 101, 102, NULL, 19, '2026-09-13', 'disease', 'Rice blast', 'rice', 0.7650, 63978.17, 'moderate', 'Fungicide spraying recommended; balanced fertilization advised.', NULL, 2, '2026-09-13 16:18:13', '2026-09-13 15:27:15', NULL),
(116, 140, 149, NULL, 3, '2026-09-21', 'disease', 'Bacterial leaf blight', 'rice', 0.4540, 40277.93, 'low', 'Advised drainage and reduced nitrogen application.', NULL, 2, '2026-09-21 13:04:28', '2026-09-21 11:28:39', NULL),
(117, 104, 105, NULL, 20, '2026-05-08', 'pest', 'Aphids', 'vegetables', 0.1620, 17600.93, 'low', 'Advised neem-based spray and removal of infested plants.', NULL, 2, '2026-05-08 08:12:42', '2026-05-08 09:54:48', NULL),
(118, 146, 156, NULL, 20, '2026-07-18', 'pest', 'Coconut scale insect', 'coconut', 1.2550, 43197.07, 'moderate', 'Trunk injection and pruning of infested fronds scheduled.', NULL, 2, '2026-07-18 15:26:03', '2026-07-18 11:23:12', NULL),
(119, NULL, NULL, NULL, 18, '2026-10-15', 'typhoon', 'Typhoon', 'sugarcane', 42.5000, 1275000.00, 'high', 'Area-wide assessment of sugarcane lodging in Tapong; report submitted to the Provincial Agriculturist.', 'Area-wide report', 1, '2026-10-17 14:19:33', '2026-10-17 15:00:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

CREATE TABLE `equipment` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `equipment` (`id`, `equipment_type`, `description`, `quantity`, `item_condition`, `ownership`, `profile_id`, `organization_id`, `barangay_id`, `date_acquired`, `source`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'hand_tractor', 'Hand tractor, 8 HP', 1, 'good', 'organization', NULL, 1, 1, '2024-06-10', 'Department of Agriculture mechanization program', 'Available for member use', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 'hand_tractor', 'Kubota hand tractor, 8 HP', 1, 'good', 'organization', NULL, 101, 11, '2022-05-16', 'DA RCEF Mechanization Program', NULL, 1, '2025-02-10 15:19:24', '2025-02-10 16:49:18', NULL),
(102, 'hand_tractor', 'Yanmar hand tractor, 7 HP', 1, 'fair', 'organization', NULL, 104, 18, '2021-10-26', 'DA RCEF Mechanization Program', NULL, 1, '2025-02-10 14:13:39', '2025-02-10 12:14:44', NULL),
(103, 'four_wheel_tractor', '4WD tractor, 40 HP', 1, 'good', 'organization', NULL, 104, 18, '2023-07-03', 'DA-RFO VI', NULL, 1, '2025-02-10 13:05:41', '2025-02-10 13:59:38', NULL),
(104, 'thresher', 'Multi-crop thresher', 1, 'needs_repair', 'organization', NULL, 101, 11, '2020-11-02', 'PhilMech', NULL, 1, '2025-02-10 14:45:14', '2025-02-10 10:54:48', NULL),
(105, 'thresher', 'Axial-flow rice thresher', 1, 'good', 'organization', NULL, 109, 15, '2022-05-20', 'DA RCEF Mechanization Program', NULL, 1, '2025-02-10 10:01:40', '2025-02-10 12:44:51', NULL),
(106, 'water_pump', 'Water pump, 4-inch', 1, 'fair', 'organization', NULL, 102, 10, '2019-08-03', 'NIA', NULL, 1, '2025-02-10 15:33:47', '2025-02-10 12:39:23', NULL),
(107, 'water_pump', 'Water pump, 3-inch diesel', 1, 'good', 'organization', NULL, 108, 20, '2021-01-20', 'LGU Pulupandan', NULL, 1, '2025-02-10 10:27:36', '2025-02-10 15:42:00', NULL),
(108, 'dryer', 'Flatbed dryer, 6-ton', 1, 'fair', 'organization', NULL, 109, 15, '2018-08-16', 'PhilMech', NULL, 1, '2025-02-10 12:03:47', '2025-02-10 14:26:22', NULL),
(109, 'rice_mill', 'Rice mill, 1-ton/hr', 1, 'unserviceable', 'organization', NULL, 101, 11, '2017-06-23', 'DA-RFO VI', NULL, 1, '2025-02-10 09:06:08', '2025-02-10 12:53:00', NULL),
(110, 'sprayer', 'Power sprayer', 1, 'good', 'organization', NULL, 108, 20, '2024-08-22', 'LGU Pulupandan', NULL, 1, '2025-02-10 10:36:43', '2025-02-10 08:47:14', NULL),
(111, 'rice_transplanter', 'Walk-behind rice transplanter', 1, 'good', 'organization', NULL, 102, 10, '2023-02-20', 'DA RCEF Mechanization Program', NULL, 1, '2025-02-10 12:46:11', '2025-02-10 16:29:39', NULL),
(112, 'hand_tractor', 'Hand tractor, 7 HP', 1, 'good', 'lgu', NULL, NULL, 11, '2020-10-04', 'LGU Pulupandan', NULL, 1, '2025-02-10 11:43:02', '2025-02-10 11:07:00', NULL),
(113, 'combine_harvester', 'Mini combine harvester', 1, 'good', 'lgu', NULL, NULL, 11, '2024-03-07', 'DA-RFO VI', NULL, 1, '2025-02-10 14:16:54', '2025-02-10 14:35:54', NULL),
(114, 'water_pump', 'Water pump, 2-inch', 1, 'good', 'individual', 147, NULL, 10, '2024-03-27', 'DA Program', NULL, 2, '2025-03-05 12:04:23', '2025-03-05 12:20:34', NULL),
(115, 'sprayer', 'Knapsack power sprayer', 1, 'good', 'individual', 137, NULL, 5, '2024-03-10', 'Own purchase', NULL, 2, '2025-03-05 16:57:04', '2025-03-05 12:44:05', NULL),
(116, 'water_pump', 'Water pump, 2-inch', 1, 'good', 'individual', 150, NULL, 3, '2023-01-04', 'DA Program', NULL, 2, '2025-03-05 10:23:39', '2025-03-05 09:07:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `farming_profiles`
--

CREATE TABLE `farming_profiles` (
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

INSERT INTO `farming_profiles` (`id`, `farm_barangay_id`, `farm_address_detail`, `rsbsa_no`, `status`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Purok 1', 'RSBSA-064528-001', 'active', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(2, 2, 'Sitio 2', 'RSBSA-064528-002', 'active', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, NULL, NULL, '06-45-19-560726', 'active', 2, '2025-02-06 16:21:48', '2025-02-06 16:21:48', NULL),
(103, NULL, NULL, '06-45-02-138144', 'active', 1, '2025-01-26 10:52:59', '2025-01-26 10:52:59', NULL),
(104, NULL, NULL, '06-45-20-208663', 'active', 1, '2025-03-25 13:57:43', '2025-03-25 13:57:43', NULL),
(105, NULL, NULL, '06-45-02-564290', 'active', 2, '2025-01-18 08:12:20', '2025-01-18 08:12:20', NULL),
(106, NULL, NULL, '06-45-06-858042', 'inactive', 1, '2025-03-15 16:04:25', '2025-03-15 16:04:25', NULL),
(107, NULL, NULL, '06-45-07-772361', 'active', 1, '2025-03-23 11:03:40', '2025-03-23 11:03:40', NULL),
(110, NULL, NULL, '06-45-19-922646', 'active', 1, '2025-01-20 08:40:44', '2025-01-20 08:40:44', NULL),
(112, NULL, NULL, '06-45-06-798724', 'inactive', 2, '2025-03-22 14:51:53', '2025-03-22 14:51:53', NULL),
(113, NULL, NULL, '06-45-16-309373', 'active', 1, '2025-03-03 11:18:28', '2025-03-03 11:18:28', NULL),
(114, NULL, NULL, '06-45-18-971455', 'active', 1, '2025-02-14 08:54:03', '2025-02-14 08:54:03', NULL),
(115, NULL, NULL, '06-45-12-353943', 'active', 2, '2025-02-27 15:46:11', '2025-02-27 15:46:11', NULL),
(116, NULL, NULL, '06-45-19-466160', 'active', 1, '2025-02-24 11:03:25', '2025-02-24 11:03:25', NULL),
(117, NULL, NULL, '06-45-13-913587', 'active', 2, '2025-02-01 12:54:34', '2025-02-01 12:54:34', NULL),
(118, NULL, NULL, '06-45-05-394481', 'active', 1, '2025-01-13 16:08:53', '2025-01-13 16:08:53', NULL),
(119, NULL, NULL, '06-45-06-273395', 'active', 2, '2025-02-01 12:22:27', '2025-02-01 12:22:27', NULL),
(120, NULL, NULL, '06-45-17-378480', 'active', 1, '2025-03-12 16:18:31', '2025-03-12 16:18:31', NULL),
(121, NULL, NULL, '06-45-01-237873', 'active', 1, '2025-03-28 16:01:31', '2025-03-28 16:01:31', NULL),
(122, NULL, NULL, '06-45-04-665531', 'active', 2, '2025-01-14 13:02:37', '2025-01-14 13:02:37', NULL),
(123, NULL, NULL, NULL, 'active', 1, '2025-01-18 11:57:50', '2025-01-18 11:57:50', NULL),
(124, NULL, NULL, '06-45-04-650260', 'transferred', 2, '2025-02-11 12:56:21', '2025-02-11 12:56:21', NULL),
(125, NULL, NULL, '06-45-13-833781', 'active', 2, '2025-03-13 16:14:08', '2025-03-13 16:14:08', NULL),
(126, NULL, NULL, '06-45-16-331199', 'active', 2, '2025-03-15 12:54:35', '2025-03-15 12:54:35', NULL),
(127, NULL, NULL, NULL, 'active', 1, '2025-03-07 16:00:54', '2025-03-07 16:00:54', NULL),
(128, NULL, NULL, '06-45-13-580100', 'active', 2, '2025-03-09 10:28:55', '2025-03-09 10:28:55', NULL),
(129, NULL, NULL, '06-45-19-671460', 'active', 2, '2025-02-07 12:46:42', '2025-02-07 12:46:42', NULL),
(131, NULL, NULL, '06-45-17-327906', 'active', 1, '2025-03-09 09:38:23', '2025-03-09 09:38:23', NULL),
(132, NULL, NULL, NULL, 'transferred', 1, '2025-03-12 08:13:11', '2025-03-12 08:13:11', NULL),
(133, NULL, NULL, '06-45-11-743725', 'active', 1, '2025-02-08 09:07:32', '2025-02-08 09:07:32', NULL),
(134, NULL, NULL, '06-45-19-757534', 'active', 2, '2025-03-13 11:13:09', '2025-03-13 11:13:09', NULL),
(135, NULL, NULL, '06-45-08-648045', 'active', 2, '2025-02-09 15:56:40', '2025-02-09 15:56:40', NULL),
(137, NULL, NULL, '06-45-05-022344', 'active', 1, '2025-03-12 12:00:39', '2025-03-12 12:00:39', NULL),
(138, NULL, NULL, '06-45-08-174487', 'deceased', 1, '2025-03-05 12:06:00', '2025-03-05 12:06:00', NULL),
(139, NULL, NULL, '06-45-13-063873', 'active', 2, '2025-03-15 15:53:02', '2025-03-15 15:53:02', NULL),
(140, NULL, NULL, '06-45-03-402858', 'active', 2, '2025-02-27 10:40:54', '2025-02-27 10:40:54', NULL),
(141, NULL, NULL, '06-45-14-698892', 'active', 1, '2026-08-02 15:49:38', '2026-08-02 15:49:38', NULL),
(143, NULL, NULL, '06-45-09-616555', 'active', 1, '2026-07-17 15:01:02', '2026-07-17 15:01:02', NULL),
(144, NULL, NULL, '06-45-10-334953', 'active', 1, '2026-02-19 12:46:28', '2026-02-19 12:46:28', NULL),
(146, NULL, NULL, '06-45-07-292943', 'active', 2, '2026-01-18 10:18:49', '2026-01-18 10:18:49', NULL),
(147, NULL, NULL, '06-45-10-215612', 'active', 2, '2026-08-14 12:38:21', '2026-08-14 12:38:21', NULL),
(148, NULL, NULL, '06-45-13-669859', 'active', 1, '2026-07-28 13:33:17', '2026-07-28 13:33:17', NULL),
(150, NULL, NULL, '06-45-03-258714', 'active', 1, '2026-09-25 10:56:09', '2026-09-25 10:56:09', NULL),
(151, NULL, NULL, '06-45-09-410848', 'active', 2, '2026-10-28 16:03:16', '2026-10-28 16:03:16', NULL),
(153, NULL, NULL, NULL, 'deceased', 1, '2026-10-12 13:13:34', '2026-10-12 13:13:34', NULL),
(154, NULL, NULL, '06-45-15-684457', 'active', 1, '2026-06-07 10:16:40', '2026-06-07 10:16:40', NULL),
(156, NULL, NULL, '06-45-11-504027', 'active', 2, '2026-04-04 08:07:12', '2026-04-04 08:07:12', NULL),
(158, NULL, NULL, '06-45-07-543760', 'active', 1, '2026-09-25 10:56:44', '2026-09-25 10:56:44', NULL),
(159, NULL, NULL, '06-45-14-262571', 'active', 2, '2026-12-02 08:39:53', '2026-12-02 08:39:53', NULL),
(160, NULL, NULL, '06-45-20-144760', 'active', 2, '2026-12-04 09:16:50', '2026-12-04 09:16:50', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `farms`
--

CREATE TABLE `farms` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `farms` (`id`, `profile_id`, `farm_name`, `barangay_id`, `area_ha`, `commodity`, `water_source`, `tenure`, `latitude`, `longitude`, `boundary_geojson`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Santos Rice Farm', 1, 1.2500, 'rice', 'irrigated', 'owner', 10.5220000, 122.8070000, NULL, 'Irrigated rice farm', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(2, 2, 'Mendoza Corn Farm', 2, 0.7500, 'corn', 'rainfed', 'tenant', 10.5155000, 122.8190000, NULL, 'Rain-fed corn farm', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 101, 'Santos Farm A', 19, 6.2400, 'sugarcane', 'upland', 'tenant', 10.5204034, 122.8285945, '{\"type\":\"Polygon\",\"coordinates\":[[[122.8274693,10.5192782],[122.8297197,10.5192782],[122.8297197,10.5215286],[122.8274693,10.5215286],[122.8274693,10.5192782]]]}', NULL, 2, '2025-02-24 14:45:35', '2025-02-24 09:28:10', NULL),
(102, 101, 'Santos Farm B', 19, 1.5300, 'rice', 'rainfed', 'owner', 10.5204654, 122.8287985, NULL, NULL, 2, '2025-02-18 14:39:19', '2025-02-18 10:52:02', NULL),
(103, 103, 'Santos Farm A', 2, 1.3900, 'fruit_trees', 'upland', 'tenant', 10.5225641, 122.8106452, NULL, NULL, 1, '2025-01-28 11:52:18', '2025-01-28 15:10:48', NULL),
(104, 103, 'Santos Farm B', 2, 0.2100, 'vegetables', 'irrigated', 'tenant', 10.5226429, 122.8101943, NULL, NULL, 1, '2025-02-12 10:19:13', '2025-02-12 09:33:08', NULL),
(105, 104, 'Lopez Farm A', 20, 0.8100, 'vegetables', 'rainfed', 'tenant', 10.4970332, 122.8153142, NULL, NULL, 1, '2025-04-14 10:55:49', '2025-04-14 09:08:11', NULL),
(106, 105, 'Tabuena Farm A', 2, 2.0300, 'corn', 'upland', 'owner', 10.5227019, 122.8103808, NULL, NULL, 2, '2025-02-04 12:56:04', '2025-02-04 09:36:48', NULL),
(107, 106, 'Bacalso Farm A', 6, 0.9100, 'banana', 'upland', 'owner', 10.5217280, 122.8051054, NULL, NULL, 1, '2025-03-31 08:52:26', '2025-03-31 16:38:44', NULL),
(108, 107, 'Ortega Farm A', 7, 1.8200, 'banana', 'irrigated', 'owner', 10.5198076, 122.7985818, NULL, NULL, 1, '2025-04-11 12:56:56', '2025-04-11 09:00:31', NULL),
(109, 107, 'Ortega Farm B', 7, 5.4100, 'sugarcane', 'upland', 'tenant', 10.5197590, 122.7986977, NULL, NULL, 1, '2025-04-10 10:15:14', '2025-04-10 10:04:39', NULL),
(110, 110, 'Magbanua Farm A', 19, 2.0900, 'corn', 'rainfed', 'owner', 10.5204209, 122.8285913, NULL, NULL, 1, '2025-02-04 08:19:09', '2025-02-04 09:56:04', NULL),
(111, 110, 'Magbanua Farm B', 19, 7.4200, 'sugarcane', 'rainfed', 'owner', 10.5203302, 122.8287301, NULL, NULL, 1, '2025-01-21 16:18:47', '2025-01-21 09:37:41', NULL),
(112, 112, 'Villanueva Farm A', 6, 2.2900, 'rice', 'irrigated', 'tenant', 10.5219412, 122.8050244, NULL, NULL, 2, '2025-04-04 11:54:49', '2025-04-04 11:29:59', NULL),
(113, 112, 'Villanueva Farm B', 6, 1.0200, 'rice', 'irrigated', 'owner', 10.5218986, 122.8051896, NULL, NULL, 2, '2025-04-05 12:33:09', '2025-04-05 12:34:30', NULL),
(114, 113, 'Vegafria Farm A', 17, 1.0900, 'rice', 'rainfed', 'others', 10.5035539, 122.8126076, NULL, NULL, 1, '2025-03-10 12:08:23', '2025-03-10 13:36:10', NULL),
(115, 113, 'Vegafria Farm B', 16, 2.7000, 'sugarcane', 'rainfed', 'tenant', 10.4839923, 122.8209862, NULL, NULL, 1, '2025-03-03 14:07:53', '2025-03-03 16:50:59', NULL),
(116, 114, 'Zamora Farm A', 18, 1.7300, 'sugarcane', 'upland', 'owner', 10.5348579, 122.8104818, NULL, NULL, 1, '2025-03-04 10:07:49', '2025-03-04 12:13:13', NULL),
(117, 115, 'Alvarez Farm A', 12, 3.7400, 'sugarcane', 'upland', 'others', 10.5305177, 122.8225545, NULL, NULL, 2, '2025-03-18 16:27:34', '2025-03-18 14:33:33', NULL),
(118, 115, 'Alvarez Farm B', 12, 7.4500, 'sugarcane', 'upland', 'owner', 10.5306176, 122.8228237, NULL, NULL, 2, '2025-03-15 09:52:21', '2025-03-15 15:28:30', NULL),
(119, 116, 'Escalante Farm A', 19, 2.1100, 'rice', 'irrigated', 'owner', 10.5205932, 122.8286160, NULL, NULL, 1, '2025-03-03 12:12:48', '2025-03-03 09:59:52', NULL),
(120, 117, 'Alcala Farm A', 13, 0.4800, 'fruit_trees', 'irrigated', 'lessee', 10.4942659, 122.8264481, '{\"type\":\"Polygon\",\"coordinates\":[[[122.826136,10.4939538],[122.8267602,10.4939538],[122.8267602,10.494578],[122.826136,10.494578],[122.826136,10.4939538]]]}', NULL, 2, '2025-02-02 11:44:36', '2025-02-02 09:41:48', NULL),
(121, 117, 'Alcala Farm B', 13, 0.9500, 'rice', 'irrigated', 'lessee', 10.4944058, 122.8263835, NULL, NULL, 2, '2025-02-17 14:36:46', '2025-02-17 10:49:02', NULL),
(122, 118, 'Lopez Farm A', 5, 2.1100, 'rice', 'rainfed', 'tenant', 10.5177892, 122.8011378, NULL, NULL, 1, '2025-01-26 15:44:35', '2025-01-26 14:14:43', NULL),
(123, 118, 'Lopez Farm B', 8, 5.7400, 'sugarcane', 'rainfed', 'lessee', 10.5239416, 122.7980731, NULL, NULL, 1, '2025-01-18 14:23:51', '2025-01-18 13:30:18', NULL),
(124, 119, 'Gelladuga Farm A', 6, 0.5100, 'root_crops', 'irrigated', 'owner', 10.5218115, 122.8053541, NULL, NULL, 2, '2025-02-09 09:23:08', '2025-02-09 11:02:54', NULL),
(125, 120, 'Tabuena Farm A', 17, 2.3000, 'rice', 'irrigated', 'owner', 10.5036883, 122.8125409, NULL, NULL, 1, '2025-03-18 10:20:27', '2025-03-18 13:24:14', NULL),
(126, 120, 'Tabuena Farm B', 17, 4.7200, 'sugarcane', 'upland', 'lessee', 10.5036650, 122.8125490, NULL, NULL, 1, '2025-03-28 11:02:25', '2025-03-28 08:41:21', NULL),
(127, 121, 'Garcia Farm A', 1, 0.8800, 'banana', 'upland', 'others', 10.5122767, 122.8063760, NULL, NULL, 1, '2025-04-02 10:03:54', '2025-04-02 16:31:44', NULL),
(128, 122, 'Cordova Farm A', 4, 0.8000, 'fruit_trees', 'irrigated', 'tenant', 10.5164813, 122.8101929, NULL, NULL, 2, '2025-01-28 16:35:45', '2025-01-28 09:13:46', NULL),
(129, 123, 'Vegafria Farm A', 19, 3.2200, 'sugarcane', 'upland', 'lessee', 10.5205391, 122.8287446, NULL, NULL, 1, '2025-02-05 08:47:45', '2025-02-05 14:25:19', NULL),
(130, 124, 'Lopez Farm A', 4, 1.7500, 'sugarcane', 'upland', 'others', 10.5165858, 122.8101640, NULL, NULL, 2, '2025-03-01 09:12:38', '2025-03-01 13:55:08', NULL),
(131, 125, 'Abellana Farm A', 13, 7.9700, 'sugarcane', 'rainfed', 'lessee', 10.4941201, 122.8265555, NULL, NULL, 2, '2025-03-22 10:15:22', '2025-03-22 10:01:44', NULL),
(132, 126, 'Reyes Farm A', 16, 1.7400, 'rice', 'irrigated', 'lessee', 10.4838821, 122.8211178, NULL, NULL, 2, '2025-03-17 10:36:22', '2025-03-17 13:21:16', NULL),
(133, 127, 'Lacson Farm A', 8, 1.1600, 'banana', 'rainfed', 'owner', 10.5239762, 122.7978064, NULL, NULL, 1, '2025-03-11 15:22:03', '2025-03-11 11:23:16', NULL),
(134, 128, 'Abellana Farm A', 10, 2.8800, 'rice', 'rainfed', 'owner', 10.5295580, 122.8052958, '{\"type\":\"Polygon\",\"coordinates\":[[[122.8045314,10.5287936],[122.8060602,10.5287936],[122.8060602,10.5303224],[122.8045314,10.5303224],[122.8045314,10.5287936]]]}', NULL, 2, '2025-03-16 11:53:01', '2025-03-16 16:57:01', NULL),
(135, 128, 'Abellana Farm B', 13, 2.8800, 'rice', 'irrigated', 'lessee', 10.4943864, 122.8264807, NULL, NULL, 2, '2025-03-24 12:41:45', '2025-03-24 09:33:54', NULL),
(136, 129, 'Jamandre Farm A', 19, 3.7700, 'coconut', 'upland', 'owner', 10.5202402, 122.8286360, NULL, NULL, 2, '2025-02-09 12:16:59', '2025-02-09 11:31:03', NULL),
(137, 129, 'Jamandre Farm B', 19, 2.9100, 'sugarcane', 'rainfed', 'tenant', 10.5202444, 122.8288649, '{\"type\":\"Polygon\",\"coordinates\":[[[122.8280965,10.519476],[122.8296333,10.519476],[122.8296333,10.5210128],[122.8280965,10.5210128],[122.8280965,10.519476]]]}', NULL, 2, '2025-02-11 13:23:04', '2025-02-11 14:52:39', NULL),
(138, 131, 'Magbanua Farm A', 17, 1.7100, 'banana', 'irrigated', 'tenant', 10.5033589, 122.8126363, NULL, NULL, 1, '2025-03-14 16:02:16', '2025-03-14 08:36:58', NULL),
(139, 132, 'Magbanua Farm A', 12, 0.5100, 'root_crops', 'upland', 'tenant', 10.5303781, 122.8226009, NULL, NULL, 1, '2025-03-14 10:22:02', '2025-03-14 11:22:05', NULL),
(140, 133, 'Sabando Farm A', 11, 1.2700, 'corn', 'irrigated', 'tenant', 10.5056522, 122.8266202, NULL, NULL, 1, '2025-02-20 15:56:16', '2025-02-20 10:04:11', NULL),
(141, 133, 'Sabando Farm B', 11, 2.7200, 'rice', 'irrigated', 'owner', 10.5057236, 122.8267211, NULL, NULL, 1, '2025-02-24 10:44:13', '2025-02-24 13:37:18', NULL),
(142, 134, 'Zamora Farm A', 19, 0.7100, 'root_crops', 'irrigated', 'tenant', 10.5203795, 122.8287730, NULL, NULL, 2, '2025-04-02 14:57:16', '2025-04-02 09:50:24', NULL),
(143, 135, 'Fernandez Farm A', 8, 1.6600, 'rice', 'irrigated', 'tenant', 10.5240888, 122.7981392, NULL, NULL, 2, '2025-02-10 15:57:20', '2025-02-10 08:01:05', NULL),
(144, 135, 'Fernandez Farm B', 8, 0.5200, 'rice', 'irrigated', 'owner', 10.5241043, 122.7980957, NULL, NULL, 2, '2025-02-13 08:05:37', '2025-02-13 09:31:35', NULL),
(145, 137, 'Nolasco Farm A', 5, 1.3100, 'banana', 'upland', 'others', 10.5178236, 122.8008655, NULL, NULL, 1, '2025-04-01 10:54:43', '2025-04-01 15:52:36', NULL),
(146, 138, 'Escalante Farm A', 8, 1.9800, 'sugarcane', 'rainfed', 'owner', 10.5239001, 122.7980157, NULL, NULL, 1, '2025-03-18 11:48:18', '2025-03-18 14:45:02', NULL),
(147, 138, 'Escalante Farm B', 8, 1.9700, 'rice', 'rainfed', 'owner', 10.5239690, 122.7978140, NULL, NULL, 1, '2025-03-22 16:25:16', '2025-03-22 12:12:11', NULL),
(148, 139, 'Baldoza Farm A', 13, 6.5000, 'sugarcane', 'rainfed', 'owner', 10.4941274, 122.8265046, NULL, NULL, 2, '2025-04-04 12:52:35', '2025-04-04 08:57:31', NULL),
(149, 140, 'Reyes Farm A', 3, 2.2700, 'rice', 'irrigated', 'tenant', 10.5160027, 122.8038533, NULL, NULL, 2, '2025-03-18 13:40:53', '2025-03-18 14:45:23', NULL),
(150, 140, 'Reyes Farm B', 3, 1.6300, 'coconut', 'rainfed', 'owner', 10.5157695, 122.8037366, NULL, NULL, 2, '2025-03-15 10:44:12', '2025-03-15 10:52:01', NULL),
(151, 141, 'Ubalde Farm A', 14, 1.5500, 'sugarcane', 'rainfed', 'tenant', 10.5273809, 122.8181295, NULL, NULL, 1, '2026-08-05 10:25:20', '2026-08-05 09:50:23', NULL),
(152, 143, 'Nolasco Farm A', 9, 0.4200, 'root_crops', 'irrigated', 'owner', 10.5207583, 122.8014335, NULL, NULL, 1, '2026-08-05 15:42:39', '2026-08-05 11:35:10', NULL),
(153, 143, 'Nolasco Farm B', 10, 6.1500, 'sugarcane', 'rainfed', 'tenant', 10.5295831, 122.8053144, NULL, NULL, 1, '2026-07-25 16:26:49', '2026-07-25 12:27:43', NULL),
(154, 144, 'Flores Farm A', 10, 3.2500, 'sugarcane', 'rainfed', 'owner', 10.5292655, 122.8052175, NULL, NULL, 1, '2026-02-21 14:54:12', '2026-02-21 13:15:24', NULL),
(155, 144, 'Flores Farm B', 10, 0.9000, 'rice', 'rainfed', 'tenant', 10.5292251, 122.8052202, '{\"type\":\"Polygon\",\"coordinates\":[[[122.8047929,10.5287978],[122.8056475,10.5287978],[122.8056475,10.5296524],[122.8047929,10.5296524],[122.8047929,10.5287978]]]}', NULL, 1, '2026-02-24 11:58:08', '2026-02-24 10:14:04', NULL),
(156, 146, 'Dela Cruz Farm A', 20, 2.5100, 'coconut', 'upland', 'owner', 10.4967190, 122.8155653, NULL, NULL, 2, '2026-01-30 08:29:34', '2026-01-30 14:45:11', NULL),
(157, 147, 'Torrefranca Farm A', 10, 0.9700, 'root_crops', 'rainfed', 'lessee', 10.5292254, 122.8055801, NULL, NULL, 2, '2026-08-28 15:02:37', '2026-08-28 09:14:58', NULL),
(158, 148, 'Bacalso Farm A', 13, 0.7300, 'vegetables', 'upland', 'owner', 10.4939880, 122.8265118, NULL, NULL, 1, '2026-07-30 16:40:51', '2026-07-30 09:30:22', NULL),
(159, 150, 'Dionaldo Farm A', 3, 0.7800, 'fruit_trees', 'upland', 'owner', 10.5157970, 122.8038377, NULL, NULL, 1, '2026-10-11 14:14:00', '2026-10-11 11:06:14', NULL),
(160, 151, 'Hinolan Farm A', 9, 2.4900, 'rice', 'rainfed', 'owner', 10.5209823, 122.8014254, NULL, NULL, 2, '2026-11-12 09:36:03', '2026-11-12 12:28:17', NULL),
(161, 153, 'Baldoza Farm A', 15, 5.9500, 'sugarcane', 'rainfed', 'owner', 10.4938941, 122.8163751, NULL, NULL, 1, '2026-10-31 16:07:27', '2026-10-31 14:38:02', NULL),
(162, 154, 'Ortega Farm A', 15, 4.6200, 'sugarcane', 'rainfed', 'lessee', 10.4939764, 122.8163641, NULL, NULL, 1, '2026-06-14 12:46:58', '2026-06-14 10:49:45', NULL),
(163, 156, 'Apolinario Farm A', 11, 1.4900, 'corn', 'upland', 'owner', 10.5055064, 122.8268587, NULL, NULL, 2, '2026-04-12 14:45:23', '2026-04-12 08:53:46', NULL),
(164, 156, 'Apolinario Farm B', 11, 0.6500, 'fruit_trees', 'irrigated', 'tenant', 10.5055307, 122.8269344, '{\"type\":\"Polygon\",\"coordinates\":[[[122.8265712,10.5051675],[122.8272976,10.5051675],[122.8272976,10.5058939],[122.8265712,10.5058939],[122.8265712,10.5051675]]]}', NULL, 2, '2026-04-19 09:27:42', '2026-04-19 14:38:49', NULL),
(165, 158, 'Garcia Farm A', 7, 1.0200, 'rice', 'rainfed', 'tenant', 10.5194590, 122.7983696, NULL, NULL, 1, '2026-10-13 16:33:53', '2026-10-13 12:33:48', NULL),
(166, 158, 'Garcia Farm B', 7, 1.5100, 'rice', 'rainfed', 'tenant', 10.5196713, 122.7985503, NULL, NULL, 1, '2026-10-13 16:21:56', '2026-10-13 10:57:17', NULL),
(167, 159, 'Navarra Farm A', 14, 4.9100, 'sugarcane', 'rainfed', 'lessee', 10.5274309, 122.8180735, NULL, NULL, 2, '2026-12-02 13:08:20', '2026-12-02 11:31:22', NULL),
(168, 159, 'Navarra Farm B', 14, 2.5500, 'coconut', 'rainfed', 'tenant', 10.5275367, 122.8180176, NULL, NULL, 2, '2026-12-06 09:22:57', '2026-12-06 08:48:12', NULL),
(169, 160, 'Santos Farm A', 20, 0.6800, 'rice', 'rainfed', 'owner', 10.4971237, 122.8153873, NULL, NULL, 2, '2026-12-06 12:33:27', '2026-12-06 13:12:11', NULL),
(170, 160, 'Santos Farm B', 20, 0.4200, 'vegetables', 'rainfed', 'others', 10.4967368, 122.8153902, NULL, NULL, 2, '2026-12-06 13:07:03', '2026-12-06 15:24:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fishery_assets`
--

CREATE TABLE `fishery_assets` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `fishery_assets` (`id`, `profile_id`, `asset_type`, `name`, `registration_no`, `barangay_id`, `size_capacity`, `area_ha`, `species`, `status`, `latitude`, `longitude`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 3, 'boat', 'Mia Reyes Fishing Banca', 'FISH-064528-001', 3, '3 GT, 28 ft', NULL, NULL, 'operational', 10.5260000, 122.7985000, 'Traditional banca for coastal fishing', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 101, 'gear', 'Drift gill net 300 m', NULL, 19, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 2, '2025-02-16 08:42:15', '2025-02-16 10:14:14', NULL),
(102, 102, 'boat', 'MB Santa Rita', 'BFAR-MB-868380', 19, '3 GT, 28 ft', NULL, NULL, 'damaged', 10.5260097, 122.7878721, NULL, 1, '2025-02-03 14:55:45', '2025-02-03 12:56:46', NULL),
(103, 102, 'gear', 'Crab pots x20', NULL, 19, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 1, '2025-02-03 08:19:29', '2025-02-03 09:22:58', NULL),
(104, 102, 'aquaculture', 'Yulo Seaweed Farm', NULL, 19, NULL, 0.2300, 'Seaweed', 'operational', 10.5283384, 122.7794757, NULL, 1, '2025-02-03 10:17:36', '2025-02-03 08:26:12', NULL),
(105, 108, 'boat', 'MB San Isidro', 'BFAR-MB-848607', 14, '3 GT, 28 ft', NULL, NULL, 'operational', NULL, NULL, NULL, 2, '2025-03-26 16:33:47', '2025-03-26 12:47:24', NULL),
(106, 108, 'gear', 'Crab pots x20', NULL, 14, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 2, '2025-03-26 16:07:50', '2025-03-26 09:46:47', NULL),
(107, 108, 'aquaculture', 'Yulo Seaweed Farm', NULL, 14, NULL, 0.4200, 'Seaweed', 'operational', 10.5146385, 122.7782024, NULL, 2, '2025-03-26 14:32:30', '2025-03-26 16:08:08', NULL),
(108, 109, 'boat', 'MB Blessed Mary', 'BFAR-MB-974262', 2, '1 GT, 18 ft', NULL, NULL, 'operational', 10.5366146, 122.7885090, NULL, 2, '2025-03-08 11:33:58', '2025-03-08 16:55:41', NULL),
(109, 109, 'aquaculture', 'Lopez Seaweed Farm', NULL, 2, NULL, 0.4200, 'Seaweed', 'operational', 10.5114549, 122.7810506, NULL, 2, '2025-03-08 11:48:53', '2025-03-08 12:53:24', NULL),
(110, 110, 'boat', 'MB Pag-asa', 'BFAR-MB-662705', 19, '5 GT, 32 ft', NULL, NULL, 'operational', 10.5175526, 122.7803228, NULL, 1, '2025-01-24 15:32:37', '2025-01-24 10:46:06', NULL),
(111, 110, 'gear', 'Drift gill net 300 m', NULL, 19, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 1, '2025-01-24 12:48:20', '2025-01-24 15:55:09', NULL),
(112, 111, 'boat', 'MB Blessed Mary', 'BFAR-MB-720213', 19, '3 GT, 28 ft', NULL, NULL, 'idle', NULL, NULL, NULL, 2, '2025-03-15 10:06:58', '2025-03-15 11:43:50', NULL),
(113, 111, 'gear', 'Crab pots x20', NULL, 19, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 2, '2025-03-15 09:23:19', '2025-03-15 13:02:49', NULL),
(114, 121, 'boat', 'MB Blessed Mary', 'BFAR-MB-858252', 1, '2 GT, 22 ft', NULL, NULL, 'idle', 10.5201204, 122.7751667, NULL, 1, '2025-04-06 16:33:31', '2025-04-06 13:42:57', NULL),
(115, 128, 'boat', 'MB San Isidro', 'BFAR-MB-299383', 13, '1 GT, 18 ft', NULL, NULL, 'operational', 10.5242179, 122.7800669, NULL, 2, '2025-04-03 14:58:36', '2025-04-03 13:00:30', NULL),
(116, 128, 'gear', 'Gill net 200 m', NULL, 13, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 2, '2025-04-03 16:09:45', '2025-04-03 12:15:13', NULL),
(117, 128, 'fishpond', 'Abellana Fishpond', NULL, 13, NULL, 1.7000, 'Shrimp', 'operational', 10.5161464, 122.8033586, NULL, 2, '2025-04-03 11:39:36', '2025-04-03 14:26:36', NULL),
(118, 130, 'boat', 'MB Santa Rita', 'BFAR-MB-886769', 17, '1 GT, 18 ft', NULL, NULL, 'operational', 10.5254711, 122.7757276, NULL, 2, '2025-01-30 16:53:01', '2025-01-30 12:43:43', NULL),
(119, 130, 'gear', 'Drift gill net 300 m', NULL, 17, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 2, '2025-01-30 12:39:21', '2025-01-30 14:24:55', NULL),
(120, 136, 'gear', 'Crab pots x20', NULL, 2, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 2, '2025-03-09 14:15:47', '2025-03-09 08:12:30', NULL),
(121, 136, 'aquaculture', 'Cadiz Seaweed Farm', NULL, 2, NULL, 0.4400, 'Seaweed', 'operational', 10.5295847, 122.7863226, NULL, 2, '2025-03-09 12:50:45', '2025-03-09 09:10:50', NULL),
(122, 140, 'boat', 'MB Blessed Mary', 'BFAR-MB-193485', 3, '3 GT, 28 ft', NULL, NULL, 'operational', 10.5011391, 122.7926089, NULL, 2, '2025-03-21 11:00:36', '2025-03-21 13:46:33', NULL),
(123, 140, 'gear', 'Drift gill net 300 m', NULL, 3, NULL, NULL, NULL, 'idle', NULL, NULL, NULL, 2, '2025-03-21 14:42:06', '2025-03-21 13:40:37', NULL),
(124, 142, 'boat', 'MB Hope', 'BFAR-MB-929940', 10, '3 GT, 28 ft', NULL, NULL, 'operational', NULL, NULL, NULL, 1, '2026-03-17 11:28:07', '2026-03-17 11:23:50', NULL),
(125, 145, 'boat', 'MB Tatay Dodong', 'BFAR-MB-988561', 20, '3 GT, 28 ft', NULL, NULL, 'operational', 10.5004324, 122.7836420, NULL, 1, '2026-05-23 09:16:13', '2026-05-23 09:33:50', NULL),
(126, 145, 'gear', 'Gill net 200 m', NULL, 20, NULL, NULL, NULL, 'operational', NULL, NULL, NULL, 1, '2026-05-23 08:43:15', '2026-05-23 10:06:06', NULL),
(127, 149, 'boat', 'MB Kuya Jun', 'BFAR-MB-577038', 19, '3 GT, 28 ft', NULL, NULL, 'operational', 10.5097440, 122.7933704, NULL, 1, '2026-11-29 09:53:48', '2026-11-29 12:31:47', NULL),
(128, 149, 'gear', 'Fish corral (baklad)', NULL, 19, NULL, NULL, NULL, 'idle', NULL, NULL, NULL, 1, '2026-11-29 13:11:55', '2026-11-29 15:54:41', NULL),
(129, 152, 'boat', 'MB Kuya Jun', 'BFAR-MB-475299', 17, '3 GT, 28 ft', NULL, NULL, 'operational', NULL, NULL, NULL, 1, '2026-08-29 08:51:24', '2026-08-29 14:40:11', NULL),
(130, 155, 'gear', 'Gill net 200 m', NULL, 20, NULL, NULL, NULL, 'idle', NULL, NULL, NULL, 1, '2026-03-13 15:45:43', '2026-03-13 13:08:52', NULL),
(131, 155, 'fishpond', 'Cabahug Fishpond', NULL, 20, NULL, 1.1600, 'Bangus', 'operational', 10.5067792, 122.8011505, NULL, 1, '2026-03-13 12:50:23', '2026-03-13 09:40:31', NULL),
(132, 155, 'aquaculture', 'Cabahug Seaweed Farm', NULL, 20, NULL, 0.1200, 'Seaweed', 'operational', 10.5383576, 122.7789097, NULL, 1, '2026-03-13 08:14:23', '2026-03-13 13:02:57', NULL),
(133, 159, 'boat', 'MB Hope', 'BFAR-MB-181642', 14, '1 GT, 18 ft', NULL, NULL, 'idle', 10.5016456, 122.7822076, NULL, 2, '2026-12-02 11:13:11', '2026-12-02 13:20:45', NULL),
(134, 159, 'gear', 'Drift gill net 300 m', NULL, 14, NULL, NULL, NULL, 'damaged', NULL, NULL, NULL, 2, '2026-12-02 12:55:58', '2026-12-02 12:24:30', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fishery_profiles`
--

CREATE TABLE `fishery_profiles` (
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

INSERT INTO `fishery_profiles` (`id`, `fishery_barangay_id`, `fishery_address_detail`, `rsbsa_no`, `fishr_no`, `status`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(3, 3, 'Purok 3', NULL, 'FISHR-064528-001', 'active', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, NULL, NULL, '06-45-19-560726', 'FR-555827', 'active', 2, '2025-02-06 16:21:48', '2025-02-06 16:21:48', NULL),
(102, NULL, NULL, '06-45-19-651606', 'FR-489934', 'active', 1, '2025-01-25 12:15:08', '2025-01-25 12:15:08', NULL),
(104, NULL, NULL, '06-45-20-208663', 'FR-716275', 'active', 1, '2025-03-25 13:57:43', '2025-03-25 13:57:43', NULL),
(108, NULL, NULL, '06-45-14-611068', 'FR-196603', 'active', 2, '2025-03-01 09:24:38', '2025-03-01 09:24:38', NULL),
(109, NULL, NULL, '06-45-02-385233', 'FR-565365', 'active', 2, '2025-02-18 09:07:39', '2025-02-18 09:07:39', NULL),
(110, NULL, NULL, '06-45-19-922646', 'FR-635150', 'active', 1, '2025-01-20 08:40:44', '2025-01-20 08:40:44', NULL),
(111, NULL, NULL, '06-45-19-047076', 'FR-563117', 'active', 2, '2025-02-24 11:56:12', '2025-02-24 11:56:12', NULL),
(120, NULL, NULL, '06-45-17-378480', 'FR-018326', 'active', 1, '2025-03-12 16:18:31', '2025-03-12 16:18:31', NULL),
(121, NULL, NULL, '06-45-01-237873', 'FR-409996', 'active', 1, '2025-03-28 16:01:31', '2025-03-28 16:01:31', NULL),
(128, NULL, NULL, '06-45-13-580100', 'FR-066672', 'active', 2, '2025-03-09 10:28:55', '2025-03-09 10:28:55', NULL),
(130, NULL, NULL, '06-45-17-966833', 'FR-150770', 'active', 2, '2025-01-11 16:23:50', '2025-01-11 16:23:50', NULL),
(136, NULL, NULL, '06-45-02-661969', 'FR-807325', 'active', 2, '2025-02-25 15:54:10', '2025-02-25 15:54:10', NULL),
(140, NULL, NULL, '06-45-03-402858', 'FR-210664', 'active', 2, '2025-02-27 10:40:54', '2025-02-27 10:40:54', NULL),
(142, NULL, NULL, NULL, 'FR-939582', 'active', 1, '2026-03-17 10:11:35', '2026-03-17 10:11:35', NULL),
(145, NULL, NULL, '06-45-20-476916', NULL, 'inactive', 1, '2026-05-22 12:28:01', '2026-05-22 12:28:01', NULL),
(149, NULL, NULL, NULL, 'FR-082358', 'active', 1, '2026-11-12 13:40:03', '2026-11-12 13:40:03', NULL),
(152, NULL, NULL, NULL, 'FR-060614', 'active', 1, '2026-08-07 12:06:57', '2026-08-07 12:06:57', NULL),
(155, NULL, NULL, '06-45-20-587605', 'FR-420621', 'active', 1, '2026-02-19 13:23:14', '2026-02-19 13:23:14', NULL),
(157, NULL, NULL, '06-45-20-394063', 'FR-773972', 'active', 1, '2026-02-23 13:09:23', '2026-02-23 13:09:23', NULL),
(159, NULL, NULL, '06-45-14-262571', 'FR-508210', 'active', 2, '2026-12-02 08:39:53', '2026-12-02 08:39:53', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `id_sequences`
--

CREATE TABLE `id_sequences` (
  `prefix` varchar(10) NOT NULL,
  `year` smallint(6) NOT NULL,
  `last_number` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `id_sequences`
--

INSERT INTO `id_sequences` (`prefix`, `year`, `last_number`) VALUES
('AST', 2025, 12),
('AST', 2026, 103),
('PRG', 2025, 1),
('PRG', 2026, 9);

-- --------------------------------------------------------

--
-- Table structure for table `livestock_records`
--

CREATE TABLE `livestock_records` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `livestock_records` (`id`, `profile_id`, `barangay_id`, `category`, `species`, `head_count`, `purpose`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 2, 'livestock', 'goat', 4, 'breeding', 'Raised for breeding', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 142, 10, 'livestock', 'cattle', 2, 'breeding', NULL, 1, '2026-04-15 09:19:53', '2026-04-15 10:29:40', NULL),
(102, 142, 10, 'livestock', 'carabao', 3, 'breeding', NULL, 1, '2026-04-15 16:13:55', '2026-04-15 11:35:58', NULL),
(103, 154, 15, 'livestock', 'swine', 12, 'breeding', NULL, 1, '2026-06-14 14:04:52', '2026-06-14 16:29:37', NULL),
(104, 143, 9, 'poultry', 'chicken', 100, 'layer', NULL, 1, '2026-08-03 13:45:50', '2026-08-03 14:59:48', NULL),
(105, 152, 17, 'livestock', 'cattle', 1, 'fattening', NULL, 1, '2026-08-31 08:45:57', '2026-08-31 12:19:22', NULL),
(106, 152, 17, 'livestock', 'carabao', 3, 'draft', NULL, 1, '2026-08-31 11:24:14', '2026-08-31 16:47:01', NULL),
(107, 108, 14, 'poultry', 'duck', 58, 'layer', NULL, 2, '2025-03-16 14:56:47', '2025-03-16 12:01:06', NULL),
(108, 156, 11, 'livestock', 'goat', 5, 'breeding', NULL, 2, '2026-04-23 14:01:06', '2026-04-23 15:28:09', NULL),
(109, 156, 11, 'livestock', 'cattle', 1, 'breeding', NULL, 2, '2026-04-23 10:25:41', '2026-04-23 14:20:25', NULL),
(110, 115, 12, 'livestock', 'cattle', 1, 'fattening', NULL, 2, '2025-03-04 09:19:00', '2025-03-04 15:11:18', NULL),
(111, 140, 3, 'livestock', 'swine', 14, 'breeding', NULL, 2, '2025-04-03 13:59:05', '2025-04-03 13:16:09', NULL),
(112, 140, 3, 'livestock', 'goat', 10, 'breeding', NULL, 2, '2025-04-03 09:57:17', '2025-04-03 10:13:43', NULL),
(113, 134, 19, 'poultry', 'chicken', 94, 'layer', NULL, 2, '2025-04-22 09:43:51', '2025-04-22 08:59:13', NULL),
(114, 130, 17, 'livestock', 'cattle', 2, 'fattening', NULL, 2, '2025-02-08 09:29:52', '2025-02-08 16:03:00', NULL),
(115, 130, 17, 'livestock', 'swine', 5, 'breeding', NULL, 2, '2025-02-08 09:05:58', '2025-02-08 09:07:16', NULL),
(116, 123, 19, 'livestock', 'swine', 6, 'breeding', NULL, 1, '2025-02-01 13:51:39', '2025-02-01 15:36:19', NULL),
(117, 123, 19, 'livestock', 'goat', 8, 'fattening', NULL, 1, '2025-02-01 09:01:32', '2025-02-01 16:13:24', NULL),
(118, 101, 19, 'livestock', 'swine', 10, 'breeding', NULL, 2, '2025-02-24 14:55:21', '2025-02-24 10:59:34', NULL),
(119, 129, 19, 'livestock', 'goat', 5, 'breeding', NULL, 2, '2025-02-26 15:59:05', '2025-02-26 09:58:57', NULL),
(120, 110, 19, 'livestock', 'cattle', 2, 'breeding', NULL, 1, '2025-02-22 08:34:41', '2025-02-22 10:35:46', NULL),
(121, 110, 19, 'poultry', 'duck', 20, 'layer', NULL, 1, '2025-02-22 09:49:31', '2025-02-22 13:46:40', NULL),
(122, 147, 10, 'poultry', 'chicken', 94, 'broiler', NULL, 2, '2026-09-05 09:32:52', '2026-09-05 14:21:44', NULL),
(123, 105, 2, 'livestock', 'goat', 10, 'fattening', NULL, 2, '2025-02-03 12:31:44', '2025-02-03 14:38:29', NULL),
(124, 105, 2, 'poultry', 'duck', 13, 'layer', NULL, 2, '2025-02-03 15:34:24', '2025-02-03 16:40:45', NULL),
(125, 103, 2, 'poultry', 'chicken', 98, 'layer', NULL, 1, '2025-02-10 16:44:11', '2025-02-10 10:43:23', NULL),
(126, 103, 2, 'poultry', 'duck', 19, 'layer', NULL, 1, '2025-02-10 09:57:23', '2025-02-10 16:27:14', NULL),
(127, 128, 13, 'poultry', 'duck', 15, 'layer', NULL, 2, '2025-04-03 10:36:28', '2025-04-03 09:42:34', NULL),
(128, 144, 10, 'livestock', 'swine', 3, 'breeding', NULL, 1, '2026-03-03 11:20:19', '2026-03-03 14:59:22', NULL),
(129, 137, 5, 'livestock', 'cattle', 1, 'fattening', NULL, 1, '2025-04-01 15:36:33', '2025-04-01 12:59:20', NULL),
(130, 131, 17, 'poultry', 'chicken', 32, 'broiler', NULL, 1, '2025-03-17 10:26:31', '2025-03-17 12:51:57', NULL),
(131, 136, 2, 'poultry', 'chicken', 149, 'layer', NULL, 2, '2025-03-15 12:11:09', '2025-03-15 11:06:42', NULL),
(132, 127, 8, 'livestock', 'cattle', 2, 'fattening', NULL, 1, '2025-04-06 10:09:04', '2025-04-06 10:01:57', NULL),
(133, 127, 8, 'livestock', 'goat', 10, 'fattening', NULL, 1, '2025-04-06 09:39:12', '2025-04-06 11:32:45', NULL),
(134, 146, 7, 'livestock', 'goat', 4, 'fattening', NULL, 2, '2026-01-28 08:12:11', '2026-01-28 11:49:16', NULL),
(135, 146, 7, 'livestock', 'swine', 15, 'fattening', NULL, 2, '2026-01-28 11:39:40', '2026-01-28 12:32:11', NULL),
(136, 139, 13, 'poultry', 'chicken', 54, 'broiler', NULL, 2, '2025-03-29 14:32:32', '2025-03-29 10:16:01', NULL),
(137, 139, 13, 'poultry', 'duck', 23, 'layer', NULL, 2, '2025-03-29 12:21:05', '2025-03-29 10:09:07', NULL),
(138, 118, 5, 'livestock', 'goat', 2, 'breeding', NULL, 1, '2025-02-10 08:17:03', '2025-02-10 13:07:06', NULL),
(139, 121, 1, 'poultry', 'duck', 31, 'layer', NULL, 1, '2025-04-20 13:56:41', '2025-04-20 10:33:56', NULL),
(140, 104, 20, 'livestock', 'carabao', 3, 'breeding', NULL, 1, '2025-04-29 14:37:47', '2025-04-29 10:02:41', NULL),
(141, 111, 19, 'livestock', 'swine', 12, 'fattening', NULL, 2, '2025-03-27 09:41:33', '2025-03-27 12:18:05', NULL),
(142, 111, 19, 'livestock', 'cattle', 4, 'breeding', NULL, 2, '2025-03-27 12:09:42', '2025-03-27 09:22:32', NULL),
(143, 148, 13, 'livestock', 'carabao', 3, 'draft', NULL, 1, '2026-08-30 09:14:37', '2026-08-30 10:05:52', NULL),
(144, 148, 13, 'poultry', 'duck', 38, 'layer', NULL, 1, '2026-08-30 10:20:18', '2026-08-30 08:19:33', NULL),
(145, 102, 19, 'poultry', 'duck', 17, 'layer', NULL, 1, '2025-02-10 09:17:36', '2025-02-10 08:50:51', NULL),
(146, 113, 16, 'livestock', 'carabao', 1, 'draft', NULL, 1, '2025-04-11 08:40:38', '2025-04-11 08:36:24', NULL),
(147, 113, 16, 'poultry', 'duck', 45, 'layer', NULL, 1, '2025-04-11 13:50:55', '2025-04-11 12:06:10', NULL),
(148, 158, 7, 'poultry', 'chicken', 86, 'layer', NULL, 1, '2026-10-23 16:05:56', '2026-10-23 16:15:10', NULL),
(149, 109, 2, 'livestock', 'goat', 7, 'breeding', NULL, 2, '2025-03-06 08:09:23', '2025-03-06 15:48:20', NULL),
(150, 109, 2, 'livestock', 'swine', 11, 'fattening', NULL, 2, '2025-03-06 09:38:43', '2025-03-06 11:53:10', NULL),
(151, 133, 11, 'livestock', 'cattle', 1, 'fattening', NULL, 1, '2025-02-17 15:09:34', '2025-02-17 09:26:17', NULL),
(152, 133, 11, 'livestock', 'goat', 8, 'fattening', NULL, 1, '2025-02-17 16:19:32', '2025-02-17 08:16:29', NULL),
(153, 135, 8, 'livestock', 'goat', 2, 'fattening', NULL, 2, '2025-03-20 13:48:49', '2025-03-20 12:03:34', NULL),
(154, 135, 8, 'livestock', 'swine', 11, 'breeding', NULL, 2, '2025-03-20 16:00:00', '2025-03-20 12:46:19', NULL),
(155, 120, 17, 'livestock', 'swine', 5, 'breeding', NULL, 1, '2025-03-26 11:25:26', '2025-03-26 13:31:29', NULL),
(156, 117, 13, 'livestock', 'goat', 6, 'breeding', NULL, 2, '2025-02-17 09:21:27', '2025-02-17 15:10:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notification_reads`
--

CREATE TABLE `notification_reads` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `notif_key` varchar(100) NOT NULL,
  `read_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

CREATE TABLE `organizations` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `organizations` (`id`, `name`, `org_type`, `barangay_id`, `registration_no`, `registering_agency`, `date_established`, `contact_no`, `status`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Pulupandan Rice Farmers Association', 'association', 1, 'RFA-2024-001', 'Municipal Agriculture Office', '2024-01-15', NULL, 'active', 'Organized to support local rice farmers', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 'Pulupandan Rice Farmers Association', 'association', 11, 'DOLE-RO6-2014-0231', 'DOLE', '2014-08-22', '09836190493', 'active', NULL, 1, '2025-01-11 10:04:18', '2025-01-11 15:22:42', NULL),
(102, 'Canjusa Irrigators Association', 'irrigators', 10, 'NIA-IA-0457', 'DA', '2011-08-07', '09524852116', 'active', NULL, 1, '2025-03-11 11:23:28', '2025-03-11 08:04:40', NULL),
(103, 'Culo Fisherfolk Cooperative', 'cooperative', 12, 'CDA-0601-8842', 'CDA', '2016-03-17', '09539223852', 'active', NULL, 1, '2025-01-05 14:37:03', '2025-01-05 16:50:06', NULL),
(104, 'Tapong Sugarcane Planters Cooperative', 'cooperative', 18, 'CDA-0601-7710', 'CDA', '2009-06-05', '09424601861', 'active', NULL, 1, '2025-04-10 16:13:56', '2025-04-10 12:48:30', NULL),
(105, 'Ubay Fisherfolk Association', 'fisherfolk', 19, 'SEC-CN2018-04412', 'SEC', '2018-06-04', '09397672399', 'active', NULL, 1, '2025-04-26 12:07:01', '2025-04-26 15:49:22', NULL),
(106, 'Mabini Rural Improvement Club', 'rural_women', 13, 'LGU-RIC-013', 'LGU', '2013-11-27', '09177994156', 'active', NULL, 1, '2025-02-18 13:58:04', '2025-02-18 15:05:13', NULL),
(107, 'Patic 4-H Youth Club', 'youth', 17, 'LGU-4H-017', 'LGU', '2020-01-05', '09683767030', 'active', NULL, 1, '2025-04-30 10:48:46', '2025-04-30 14:48:54', NULL),
(108, 'Utod Vegetable Growers Association', 'association', 20, 'DOLE-RO6-2019-0877', 'DOLE', '2019-09-20', '09059745575', 'active', NULL, 1, '2025-03-19 11:09:01', '2025-03-19 08:55:10', NULL),
(109, 'Palaka Norte Farmers Multi-Purpose Cooperative', 'cooperative', 15, 'CDA-0601-9123', 'CDA', '2007-12-20', '09377283311', 'active', NULL, 1, '2025-01-16 12:43:11', '2025-01-16 09:27:27', NULL),
(110, 'Pag-ayon Small Fisherfolk Association', 'fisherfolk', 14, 'SEC-CN2012-01950', 'SEC', '2012-04-27', '09231772833', 'inactive', NULL, 1, '2025-02-14 10:04:13', '2025-02-14 16:07:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `organization_members`
--

CREATE TABLE `organization_members` (
  `id` int(10) UNSIGNED NOT NULL,
  `organization_id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `position` varchar(40) NOT NULL DEFAULT 'Member',
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organization_members`
--

INSERT INTO `organization_members` (`id`, `organization_id`, `profile_id`, `position`, `created_at`) VALUES
(1, 1, 1, 'President', '2026-12-06 12:18:26'),
(2, 1, 2, 'Member', '2026-12-06 12:18:26'),
(3, 101, 122, 'President', '2025-01-11 16:12:11'),
(4, 101, 118, 'Vice President', '2025-01-11 16:28:10'),
(5, 101, 114, 'Secretary', '2025-01-11 08:50:21'),
(6, 101, 134, 'Treasurer', '2025-01-11 08:36:00'),
(7, 101, 117, 'Member', '2025-01-11 09:03:16'),
(8, 101, 125, 'Member', '2025-01-11 09:13:44'),
(9, 101, 101, 'Member', '2025-01-11 09:53:23'),
(10, 101, 105, 'Member', '2025-01-11 16:18:43'),
(11, 101, 126, 'Member', '2025-01-11 08:30:53'),
(12, 102, 113, 'President', '2025-03-11 15:23:03'),
(13, 102, 116, 'Vice President', '2025-03-11 16:38:06'),
(14, 102, 114, 'Secretary', '2025-03-11 15:09:05'),
(15, 102, 121, 'Treasurer', '2025-03-11 08:53:45'),
(16, 102, 117, 'Member', '2025-03-11 14:01:23'),
(17, 102, 115, 'Member', '2025-03-11 14:32:47'),
(18, 103, 136, 'President', '2025-01-05 09:36:38'),
(19, 103, 102, 'Vice President', '2025-01-05 16:58:08'),
(20, 103, 109, 'Secretary', '2025-01-05 14:25:23'),
(21, 103, 140, 'Treasurer', '2025-01-05 13:35:45'),
(22, 103, 104, 'Member', '2025-01-05 09:55:07'),
(23, 103, 108, 'Member', '2025-01-05 12:55:33'),
(24, 103, 121, 'Member', '2025-01-05 14:44:38'),
(25, 104, 117, 'President', '2025-04-10 11:46:05'),
(26, 104, 101, 'Vice President', '2025-04-10 14:20:38'),
(27, 104, 135, 'Secretary', '2025-04-10 16:16:45'),
(28, 104, 137, 'Treasurer', '2025-04-10 13:13:49'),
(29, 104, 103, 'Member', '2025-04-10 09:42:32'),
(30, 104, 113, 'Member', '2025-04-10 10:59:43'),
(31, 104, 126, 'Member', '2025-04-10 09:02:49'),
(32, 104, 115, 'Member', '2025-04-10 10:29:29'),
(33, 105, 109, 'President', '2025-04-26 13:23:26'),
(34, 105, 130, 'Vice President', '2025-04-26 14:15:26'),
(35, 105, 121, 'Secretary', '2025-04-26 15:54:50'),
(36, 105, 101, 'Treasurer', '2025-04-26 10:30:32'),
(37, 105, 128, 'Member', '2025-04-26 13:58:09'),
(38, 105, 120, 'Member', '2025-04-26 16:40:32'),
(39, 105, 136, 'Member', '2025-04-26 09:49:28'),
(40, 105, 104, 'Member', '2025-04-26 15:57:53'),
(41, 106, 140, 'President', '2025-02-18 10:14:01'),
(42, 106, 127, 'Vice President', '2025-02-18 14:03:12'),
(43, 106, 128, 'Secretary', '2025-02-18 13:20:53'),
(44, 106, 139, 'Treasurer', '2025-02-18 15:54:49'),
(45, 106, 137, 'Member', '2025-02-18 15:54:45'),
(46, 106, 114, 'Member', '2025-02-18 11:02:21'),
(47, 106, 103, 'Member', '2025-02-18 09:15:09'),
(48, 106, 126, 'Member', '2025-02-18 08:33:51'),
(49, 107, 103, 'President', '2025-04-30 13:46:24'),
(50, 107, 107, 'Vice President', '2025-04-30 09:48:29'),
(51, 107, 126, 'Secretary', '2025-04-30 09:26:25'),
(52, 107, 116, 'Treasurer', '2025-04-30 09:09:26'),
(53, 107, 131, 'Member', '2025-04-30 12:33:43'),
(54, 107, 140, 'Member', '2025-04-30 12:58:30'),
(55, 107, 139, 'Member', '2025-04-30 08:58:22'),
(56, 107, 104, 'Member', '2025-04-30 15:44:58'),
(57, 107, 135, 'Member', '2025-04-30 13:27:35'),
(58, 108, 116, 'President', '2025-03-19 10:13:15'),
(59, 108, 128, 'Vice President', '2025-03-19 15:54:26'),
(60, 108, 101, 'Secretary', '2025-03-19 14:56:47'),
(61, 108, 110, 'Treasurer', '2025-03-19 16:02:36'),
(62, 108, 120, 'Member', '2025-03-19 11:10:48'),
(63, 109, 128, 'President', '2025-01-16 11:16:07'),
(64, 109, 121, 'Vice President', '2025-01-16 10:12:03'),
(65, 109, 117, 'Secretary', '2025-01-16 11:29:27'),
(66, 109, 105, 'Treasurer', '2025-01-16 10:50:54'),
(67, 109, 137, 'Member', '2025-01-16 12:29:40'),
(68, 110, 120, 'President', '2025-02-14 12:04:03'),
(69, 110, 104, 'Vice President', '2025-02-14 11:46:24'),
(70, 110, 111, 'Secretary', '2025-02-14 12:30:53'),
(71, 110, 110, 'Treasurer', '2025-02-14 12:04:10'),
(72, 110, 128, 'Member', '2025-02-14 10:59:43'),
(73, 110, 101, 'Member', '2025-02-14 16:54:16'),
(74, 110, 130, 'Member', '2025-02-14 16:14:25');

-- --------------------------------------------------------

--
-- Table structure for table `production_records`
--

CREATE TABLE `production_records` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `production_records` (`id`, `profile_id`, `farm_id`, `barangay_id`, `commodity`, `season`, `period_month`, `period_half`, `area_planted_ha`, `area_harvested_ha`, `volume`, `unit`, `farm_gate_price`, `date_monitored`, `monitored_by`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 1, 'rice', 'wet', '2026-12', 1, 1.2500, 1.1000, 6.20, 'mt', 21.50, '2026-12-06', 'Pearl J. Teodoro', 'Wet-season harvest monitoring', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 101, 101, 19, 'sugarcane', 'wet', '2026-11', 1, 4.0011, 3.4899, 275.18, 'mt', 2285.51, '2026-11-13', 'Municipal Agriculturist', NULL, 2, '2026-11-13 10:23:36', '2026-11-13 14:29:52', NULL),
(102, 101, 101, 19, 'sugarcane', 'dry', '2026-02', 1, 3.5650, 3.4872, 257.30, 'mt', 2385.11, '2026-02-10', 'Crop Technician', NULL, 2, '2026-02-10 08:41:09', '2026-02-10 14:40:00', NULL),
(103, 101, 101, 19, 'sugarcane', 'dry', '2026-01', 2, 3.4628, 3.2728, 262.84, 'mt', 2108.07, '2026-01-22', 'Crop Technician', NULL, 2, '2026-01-22 08:29:33', '2026-01-22 11:26:23', NULL),
(104, 101, 102, 19, 'rice', 'wet', '2026-11', 1, 1.4112, 1.2734, 4.43, 'mt', 21288.42, '2026-11-13', 'Crop Technician', NULL, 2, '2026-11-13 11:20:05', '2026-11-13 10:06:52', NULL),
(105, 101, 102, 19, 'rice', 'dry', '2026-04', 2, 1.1413, 1.0385, 3.43, 'mt', 18816.34, '2026-04-23', 'Crop Technician', NULL, 2, '2026-04-23 08:44:39', '2026-04-23 16:45:14', NULL),
(106, 101, 102, 19, 'rice', 'dry', '2026-05', 2, 1.4899, 1.3919, 7.11, 'mt', 21316.35, '2026-05-27', 'Crop Technician', NULL, 2, '2026-05-27 11:35:22', '2026-05-27 16:36:28', NULL),
(107, 103, 104, 2, 'vegetables', 'dry', '2026-05', 2, 0.1315, 0.1148, 0.83, 'mt', 30549.83, '2026-05-26', 'Crop Technician', NULL, 2, '2026-05-26 10:58:03', '2026-05-26 15:40:49', NULL),
(108, 103, 104, 2, 'vegetables', 'dry', '2026-04', 2, 0.1384, 0.1333, 1.29, 'mt', 23238.23, '2026-04-23', 'Crop Technician', NULL, 2, '2026-04-23 12:08:55', '2026-04-23 10:04:25', NULL),
(109, 103, 104, 2, 'vegetables', 'dry', '2026-05', 1, 0.1381, 0.1202, 0.95, 'mt', 26216.04, '2026-05-13', 'Crop Technician', NULL, 2, '2026-05-13 14:42:43', '2026-05-13 12:59:05', NULL),
(110, 103, 104, 2, 'vegetables', 'dry', '2026-04', 1, 0.1883, 0.1815, 2.29, 'mt', 32476.14, '2026-04-12', 'Crop Technician', NULL, 2, '2026-04-12 12:15:56', '2026-04-12 14:25:00', NULL),
(111, 104, 105, 20, 'vegetables', 'wet', '2026-07', 2, 0.4700, 0.4498, 4.25, 'mt', 25900.28, '2026-07-24', 'Crop Technician', NULL, 2, '2026-07-24 08:50:11', '2026-07-24 11:55:23', NULL),
(112, 104, 105, 20, 'vegetables', 'dry', '2026-02', 2, 0.5136, 0.5096, 6.11, 'mt', 32584.11, '2026-02-21', 'Crop Technician', NULL, 2, '2026-02-21 12:51:48', '2026-02-21 09:43:56', NULL),
(113, 104, 105, 20, 'vegetables', 'dry', '2026-03', 1, 0.6311, 0.5384, 4.37, 'mt', 33241.89, '2026-03-09', 'Crop Technician', NULL, 2, '2026-03-09 11:16:09', '2026-03-09 13:17:40', NULL),
(114, 105, 106, 2, 'corn', 'dry', '2026-05', 1, 1.3886, 1.1977, 3.66, 'mt', 13586.47, '2026-05-08', 'Crop Technician', NULL, 2, '2026-05-08 16:02:35', '2026-05-08 13:27:49', NULL),
(115, 105, 106, 2, 'corn', 'dry', '2026-04', 1, 1.2099, 1.0888, 5.04, 'mt', 14807.60, '2026-04-09', 'Municipal Agriculturist', NULL, 2, '2026-04-09 11:46:09', '2026-04-09 10:12:59', NULL),
(116, 107, 108, 7, 'banana', 'wet', '2026-07', 1, 1.4421, 1.2532, 19.98, 'mt', 13819.01, '2026-07-15', 'Crop Technician', NULL, 2, '2026-07-15 10:39:00', '2026-07-15 15:41:32', NULL),
(117, 107, 108, 7, 'banana', 'dry', '2026-01', 2, 1.0613, 1.0061, 15.40, 'mt', 14490.30, '2026-01-25', 'Municipal Agriculturist', NULL, 2, '2026-01-25 14:39:58', '2026-01-25 14:14:56', NULL),
(118, 107, 108, 7, 'banana', 'dry', '2026-04', 1, 1.5990, 1.5262, 27.78, 'mt', 13576.90, '2026-04-12', 'Crop Technician', NULL, 2, '2026-04-12 08:30:16', '2026-04-12 11:04:19', NULL),
(119, 107, 109, 7, 'sugarcane', 'dry', '2026-01', 2, 5.3516, 5.2437, 411.22, 'mt', 2022.62, '2026-01-20', 'Municipal Agriculturist', NULL, 2, '2026-01-20 16:36:04', '2026-01-20 13:01:57', NULL),
(120, 107, 109, 7, 'sugarcane', 'dry', '2026-01', 1, 4.1574, 3.6989, 230.30, 'mt', 2535.07, '2026-01-10', 'Crop Technician', NULL, 2, '2026-01-10 10:42:10', '2026-01-10 12:11:56', NULL),
(121, 110, 110, 19, 'corn', 'dry', '2026-04', 2, 1.4151, 1.2180, 4.17, 'mt', 15425.19, '2026-04-26', 'Crop Technician', NULL, 2, '2026-04-26 11:55:18', '2026-04-26 08:09:05', NULL),
(122, 110, 110, 19, 'corn', 'dry', '2026-05', 1, 1.7776, 1.7040, 8.35, 'mt', 13844.66, '2026-05-08', 'Crop Technician', NULL, 2, '2026-05-08 12:13:55', '2026-05-08 16:09:26', NULL),
(123, 110, 111, 19, 'sugarcane', 'dry', '2026-03', 2, 6.3906, 5.6631, 374.39, 'mt', 2111.69, '2026-03-26', 'Crop Technician', NULL, 2, '2026-03-26 08:57:35', '2026-03-26 13:29:16', NULL),
(124, 110, 111, 19, 'sugarcane', 'dry', '2026-02', 1, 5.8574, 4.9984, 350.64, 'mt', 2245.27, '2026-02-15', 'Crop Technician', NULL, 2, '2026-02-15 09:00:34', '2026-02-15 09:43:57', NULL),
(125, 113, 114, 17, 'rice', 'wet', '2026-09', 1, 0.7813, 0.6897, 2.50, 'mt', 18582.29, '2026-09-10', 'Crop Technician', NULL, 2, '2026-09-10 15:07:03', '2026-09-10 13:32:08', NULL),
(126, 113, 114, 17, 'rice', 'dry', '2026-04', 2, 1.0372, 0.9648, 4.53, 'mt', 19389.25, '2026-04-27', 'Crop Technician', NULL, 2, '2026-04-27 08:16:15', '2026-04-27 11:18:56', NULL),
(127, 113, 115, 16, 'sugarcane', 'dry', '2026-03', 1, 2.1929, 1.9678, 111.85, 'mt', 2545.64, '2026-03-09', 'Municipal Agriculturist', NULL, 2, '2026-03-09 16:53:03', '2026-03-09 16:06:53', NULL),
(128, 113, 115, 16, 'sugarcane', 'dry', '2026-03', 2, 2.0172, 1.8808, 127.04, 'mt', 2587.29, '2026-03-24', 'Crop Technician', NULL, 2, '2026-03-24 12:59:45', '2026-03-24 16:07:51', NULL),
(129, 114, 116, 18, 'sugarcane', 'dry', '2026-01', 2, 1.5550, 1.3587, 77.27, 'mt', 2298.61, '2026-01-23', 'Crop Technician', NULL, 2, '2026-01-23 13:51:46', '2026-01-23 13:00:04', NULL),
(130, 114, 116, 18, 'sugarcane', 'dry', '2026-03', 1, 0.9756, 0.9319, 52.34, 'mt', 2509.58, '2026-03-10', 'Crop Technician', NULL, 2, '2026-03-10 16:13:36', '2026-03-10 13:04:16', NULL),
(131, 114, 116, 18, 'sugarcane', 'dry', '2026-02', 2, 1.2946, 1.1081, 82.18, 'mt', 2446.89, '2026-02-27', 'Crop Technician', NULL, 2, '2026-02-27 11:04:49', '2026-02-27 15:37:14', NULL),
(132, 115, 117, 12, 'sugarcane', 'dry', '2026-03', 2, 3.7251, 3.3962, 193.92, 'mt', 2456.28, '2026-03-20', 'Crop Technician', NULL, 2, '2026-03-20 13:23:47', '2026-03-20 11:07:56', NULL),
(133, 115, 117, 12, 'sugarcane', 'dry', '2026-01', 2, 2.6718, 2.4594, 189.69, 'mt', 2017.21, '2026-01-25', 'Crop Technician', NULL, 2, '2026-01-25 15:29:46', '2026-01-25 10:24:09', NULL),
(134, 115, 117, 12, 'sugarcane', 'dry', '2026-03', 1, 3.6140, 3.3896, 269.09, 'mt', 2484.45, '2026-03-08', 'Municipal Agriculturist', NULL, 2, '2026-03-08 11:15:16', '2026-03-08 14:41:15', NULL),
(135, 115, 118, 12, 'sugarcane', 'dry', '2026-03', 2, 5.5988, 5.4734, 420.21, 'mt', 2485.02, '2026-03-26', 'Crop Technician', NULL, 2, '2026-03-26 13:26:53', '2026-03-26 10:21:47', NULL),
(136, 115, 118, 12, 'sugarcane', 'dry', '2026-03', 1, 4.3477, 3.7913, 212.79, 'mt', 2455.82, '2026-03-10', 'Crop Technician', NULL, 2, '2026-03-10 14:40:20', '2026-03-10 13:57:59', NULL),
(137, 115, 118, 12, 'sugarcane', 'dry', '2026-02', 1, 6.9065, 6.8208, 384.15, 'mt', 2164.34, '2026-02-10', 'Municipal Agriculturist', NULL, 2, '2026-02-10 11:54:51', '2026-02-10 12:22:20', NULL),
(138, 115, 118, 12, 'sugarcane', 'dry', '2026-01', 2, 4.2566, 3.8040, 246.22, 'mt', 2232.92, '2026-01-22', 'Crop Technician', NULL, 2, '2026-01-22 16:40:25', '2026-01-22 10:30:23', NULL),
(139, 116, 119, 19, 'rice', 'dry', '2026-03', 2, 1.4002, 1.3536, 5.88, 'mt', 20049.77, '2026-03-22', 'Crop Technician', NULL, 2, '2026-03-22 10:37:39', '2026-03-22 11:04:25', NULL),
(140, 116, 119, 19, 'rice', 'dry', '2026-05', 1, 1.3655, 1.1787, 4.50, 'mt', 19582.23, '2026-05-09', 'Municipal Agriculturist', NULL, 2, '2026-05-09 14:03:45', '2026-05-09 10:36:05', NULL),
(141, 117, 121, 13, 'rice', 'dry', '2026-04', 2, 0.7434, 0.6481, 3.23, 'mt', 20735.43, '2026-04-23', 'Municipal Agriculturist', NULL, 2, '2026-04-23 08:15:23', '2026-04-23 13:35:40', NULL),
(142, 117, 121, 13, 'rice', 'dry', '2026-05', 2, 0.8161, 0.7977, 3.60, 'mt', 19825.02, '2026-05-24', 'Crop Technician', NULL, 2, '2026-05-24 16:20:31', '2026-05-24 12:35:24', NULL),
(143, 117, 121, 13, 'rice', 'wet', '2026-10', 2, 0.6248, 0.5727, 2.90, 'mt', 18888.28, '2026-10-26', 'Crop Technician', NULL, 2, '2026-10-26 16:42:33', '2026-10-26 10:49:17', NULL),
(144, 118, 122, 5, 'rice', 'wet', '2026-10', 1, 1.9970, 1.9311, 8.53, 'mt', 20738.81, '2026-10-13', 'Municipal Agriculturist', NULL, 2, '2026-10-13 10:51:19', '2026-10-13 14:32:11', NULL),
(145, 118, 122, 5, 'rice', 'dry', '2026-04', 1, 1.9892, 1.8072, 7.33, 'mt', 20422.15, '2026-04-08', 'Municipal Agriculturist', NULL, 2, '2026-04-08 10:53:45', '2026-04-08 14:57:37', NULL),
(146, 118, 122, 5, 'rice', 'wet', '2026-09', 2, 2.0034, 1.9809, 9.06, 'mt', 18983.58, '2026-09-21', 'Crop Technician', NULL, 2, '2026-09-21 13:27:28', '2026-09-21 15:56:32', NULL),
(147, 118, 123, 8, 'sugarcane', 'dry', '2026-03', 1, 4.1446, 3.6551, 206.23, 'mt', 2119.17, '2026-03-15', 'Municipal Agriculturist', NULL, 2, '2026-03-15 09:44:20', '2026-03-15 15:44:40', NULL),
(148, 118, 123, 8, 'sugarcane', 'dry', '2026-02', 1, 4.9335, 4.7492, 310.40, 'mt', 2244.86, '2026-02-11', 'Crop Technician', NULL, 2, '2026-02-11 13:36:08', '2026-02-11 15:29:50', NULL),
(149, 118, 123, 8, 'sugarcane', 'wet', '2026-11', 2, 4.5849, 4.4234, 263.96, 'mt', 2275.17, '2026-11-25', 'Crop Technician', NULL, 2, '2026-11-25 10:22:55', '2026-11-25 11:26:24', NULL),
(150, 119, 124, 6, 'root_crops', 'dry', '2026-03', 2, 0.4859, 0.4731, 5.05, 'mt', 14391.34, '2026-03-27', 'Crop Technician', NULL, 2, '2026-03-27 11:44:43', '2026-03-27 12:47:20', NULL),
(151, 119, 124, 6, 'root_crops', 'wet', '2026-09', 2, 0.2832, 0.2482, 2.45, 'mt', 14290.86, '2026-09-25', 'Municipal Agriculturist', NULL, 2, '2026-09-25 11:49:29', '2026-09-25 13:01:11', NULL),
(152, 120, 125, 17, 'rice', 'wet', '2026-10', 1, 2.2542, 2.2359, 7.97, 'mt', 20398.44, '2026-10-09', 'Crop Technician', NULL, 2, '2026-10-09 13:59:59', '2026-10-09 14:54:09', NULL),
(153, 120, 125, 17, 'rice', 'dry', '2026-03', 1, 2.2049, 2.1804, 9.05, 'mt', 19243.55, '2026-03-15', 'Municipal Agriculturist', NULL, 2, '2026-03-15 09:18:30', '2026-03-15 10:34:49', NULL),
(154, 120, 126, 17, 'sugarcane', 'wet', '2026-11', 1, 3.1677, 3.0181, 186.18, 'mt', 2594.12, '2026-11-15', 'Crop Technician', NULL, 2, '2026-11-15 13:09:18', '2026-11-15 08:04:51', NULL),
(155, 120, 126, 17, 'sugarcane', 'dry', '2026-02', 2, 2.6705, 2.3783, 200.35, 'mt', 2149.69, '2026-02-24', 'Municipal Agriculturist', NULL, 2, '2026-02-24 16:24:00', '2026-02-24 10:06:18', NULL),
(156, 120, 126, 17, 'sugarcane', 'dry', '2026-03', 2, 4.0503, 3.9206, 299.99, 'mt', 2486.22, '2026-03-26', 'Crop Technician', NULL, 2, '2026-03-26 11:10:16', '2026-03-26 16:15:34', NULL),
(157, 120, 126, 17, 'sugarcane', 'dry', '2026-02', 1, 4.5843, 4.3768, 245.86, 'mt', 2098.70, '2026-02-13', 'Municipal Agriculturist', NULL, 2, '2026-02-13 15:19:34', '2026-02-13 13:35:33', NULL),
(158, 121, 127, 1, 'banana', 'dry', '2026-04', 1, 0.6575, 0.6422, 8.69, 'mt', 11036.06, '2026-04-13', 'Municipal Agriculturist', NULL, 2, '2026-04-13 11:28:00', '2026-04-13 08:21:55', NULL),
(159, 121, 127, 1, 'banana', 'dry', '2026-04', 2, 0.5628, 0.5342, 8.00, 'mt', 13320.46, '2026-04-22', 'Crop Technician', NULL, 2, '2026-04-22 08:11:00', '2026-04-22 15:42:24', NULL),
(160, 123, 129, 19, 'sugarcane', 'dry', '2026-03', 2, 1.8029, 1.6386, 98.96, 'mt', 2255.36, '2026-03-20', 'Crop Technician', NULL, 2, '2026-03-20 14:46:59', '2026-03-20 12:34:58', NULL),
(161, 123, 129, 19, 'sugarcane', 'dry', '2026-02', 2, 2.8085, 2.5058, 162.66, 'mt', 2008.57, '2026-02-26', 'Municipal Agriculturist', NULL, 2, '2026-02-26 16:37:33', '2026-02-26 08:48:36', NULL),
(162, 123, 129, 19, 'sugarcane', 'dry', '2026-02', 1, 2.0158, 1.7409, 110.62, 'mt', 2552.28, '2026-02-10', 'Municipal Agriculturist', NULL, 2, '2026-02-10 11:42:30', '2026-02-10 16:06:14', NULL),
(163, 125, 131, 13, 'sugarcane', 'wet', '2026-11', 1, 7.1308, 6.1270, 368.03, 'mt', 2214.93, '2026-11-15', 'Crop Technician', NULL, 2, '2026-11-15 13:51:34', '2026-11-15 15:45:04', NULL),
(164, 125, 131, 13, 'sugarcane', 'wet', '2026-11', 2, 6.1240, 5.2897, 420.54, 'mt', 2275.48, '2026-11-24', 'Crop Technician', NULL, 2, '2026-11-24 15:53:26', '2026-11-24 09:28:30', NULL),
(165, 126, 132, 16, 'rice', 'wet', '2026-11', 2, 1.2264, 1.0830, 4.07, 'mt', 20588.66, '2026-11-21', 'Municipal Agriculturist', NULL, 2, '2026-11-21 11:58:59', '2026-11-21 14:25:05', NULL),
(166, 126, 132, 16, 'rice', 'wet', '2026-09', 2, 1.1845, 1.0907, 5.49, 'mt', 20236.60, '2026-09-27', 'Crop Technician', NULL, 2, '2026-09-27 16:12:20', '2026-09-27 13:16:28', NULL),
(167, 126, 132, 16, 'rice', 'wet', '2026-11', 1, 1.5334, 1.4314, 7.39, 'mt', 21060.75, '2026-11-13', 'Crop Technician', NULL, 2, '2026-11-13 09:21:58', '2026-11-13 09:07:58', NULL),
(168, 127, 133, 8, 'banana', 'dry', '2026-05', 2, 0.6932, 0.6828, 8.89, 'mt', 14206.61, '2026-05-23', 'Municipal Agriculturist', NULL, 2, '2026-05-23 14:30:58', '2026-05-23 09:50:08', NULL),
(169, 127, 133, 8, 'banana', 'wet', '2026-11', 2, 0.6550, 0.5967, 11.80, 'mt', 11213.95, '2026-11-27', 'Municipal Agriculturist', NULL, 2, '2026-11-27 09:22:56', '2026-11-27 13:10:59', NULL),
(170, 128, 134, 10, 'rice', 'dry', '2026-05', 2, 2.8054, 2.7605, 14.18, 'mt', 18999.03, '2026-05-20', 'Crop Technician', NULL, 2, '2026-05-20 12:17:41', '2026-05-20 08:08:18', NULL),
(171, 128, 134, 10, 'rice', 'wet', '2026-09', 1, 2.5776, 2.3831, 9.43, 'mt', 18539.61, '2026-09-10', 'Crop Technician', NULL, 2, '2026-09-10 16:05:18', '2026-09-10 11:47:40', NULL),
(172, 128, 134, 10, 'rice', 'dry', '2026-03', 2, 2.2062, 2.1328, 8.85, 'mt', 20273.62, '2026-03-23', 'Crop Technician', NULL, 2, '2026-03-23 11:39:52', '2026-03-23 09:52:48', NULL),
(173, 128, 135, 13, 'rice', 'dry', '2026-03', 2, 2.4568, 2.2286, 8.07, 'mt', 20042.29, '2026-03-21', 'Municipal Agriculturist', NULL, 2, '2026-03-21 09:35:16', '2026-03-21 12:28:27', NULL),
(174, 128, 135, 13, 'rice', 'wet', '2026-11', 1, 2.5347, 2.2812, 10.45, 'mt', 21421.55, '2026-11-08', 'Crop Technician', NULL, 2, '2026-11-08 09:25:44', '2026-11-08 08:35:27', NULL),
(175, 129, 137, 19, 'sugarcane', 'dry', '2026-03', 1, 1.8406, 1.6464, 122.31, 'mt', 2409.10, '2026-03-12', 'Municipal Agriculturist', NULL, 2, '2026-03-12 09:10:45', '2026-03-12 11:14:32', NULL),
(176, 129, 137, 19, 'sugarcane', 'wet', '2026-11', 2, 2.7272, 2.6045, 197.59, 'mt', 2257.44, '2026-11-27', 'Crop Technician', NULL, 2, '2026-11-27 08:31:10', '2026-11-27 12:31:26', NULL),
(177, 131, 138, 17, 'banana', 'wet', '2026-06', 1, 1.5892, 1.4565, 19.97, 'mt', 13453.45, '2026-06-08', 'Municipal Agriculturist', NULL, 2, '2026-06-08 09:41:45', '2026-06-08 14:19:31', NULL),
(178, 131, 138, 17, 'banana', 'wet', '2026-07', 2, 1.3105, 1.1388, 13.79, 'mt', 14497.11, '2026-07-23', 'Municipal Agriculturist', NULL, 2, '2026-07-23 10:26:34', '2026-07-23 14:34:13', NULL),
(179, 133, 140, 11, 'corn', 'dry', '2026-05', 2, 1.1172, 1.0090, 4.74, 'mt', 14589.77, '2026-05-25', 'Crop Technician', NULL, 2, '2026-05-25 10:20:40', '2026-05-25 12:23:46', NULL),
(180, 133, 140, 11, 'corn', 'wet', '2026-10', 2, 1.0072, 0.9440, 3.83, 'mt', 15342.97, '2026-10-24', 'Crop Technician', NULL, 2, '2026-10-24 14:26:15', '2026-10-24 15:34:10', NULL),
(181, 133, 141, 11, 'rice', 'dry', '2026-05', 2, 2.6769, 2.5074, 9.63, 'mt', 20473.84, '2026-05-21', 'Crop Technician', NULL, 2, '2026-05-21 08:44:11', '2026-05-21 12:09:29', NULL),
(182, 133, 141, 11, 'rice', 'wet', '2026-10', 1, 2.3927, 2.3538, 8.19, 'mt', 20193.27, '2026-10-15', 'Crop Technician', NULL, 2, '2026-10-15 16:27:06', '2026-10-15 08:50:54', NULL),
(183, 133, 141, 11, 'rice', 'dry', '2026-04', 1, 2.0379, 1.7387, 7.08, 'mt', 21004.62, '2026-04-13', 'Municipal Agriculturist', NULL, 2, '2026-04-13 16:52:24', '2026-04-13 14:20:35', NULL),
(184, 134, 142, 19, 'root_crops', 'dry', '2026-03', 2, 0.4846, 0.4649, 3.55, 'mt', 10289.77, '2026-03-25', 'Crop Technician', NULL, 2, '2026-03-25 12:59:05', '2026-03-25 12:35:39', NULL),
(185, 134, 142, 19, 'root_crops', 'wet', '2026-11', 2, 0.5663, 0.4969, 3.99, 'mt', 13574.71, '2026-11-25', 'Municipal Agriculturist', NULL, 2, '2026-11-25 15:51:34', '2026-11-25 13:38:56', NULL),
(186, 134, 142, 19, 'root_crops', 'wet', '2026-10', 2, 0.5307, 0.4851, 4.61, 'mt', 14130.96, '2026-10-22', 'Crop Technician', NULL, 2, '2026-10-22 09:08:49', '2026-10-22 16:17:35', NULL),
(187, 135, 143, 8, 'rice', 'wet', '2026-10', 2, 1.6454, 1.4221, 6.85, 'mt', 18971.97, '2026-10-21', 'Crop Technician', NULL, 2, '2026-10-21 08:17:38', '2026-10-21 11:40:30', NULL),
(188, 135, 143, 8, 'rice', 'wet', '2026-09', 1, 0.9148, 0.8474, 4.30, 'mt', 19534.50, '2026-09-15', 'Crop Technician', NULL, 2, '2026-09-15 08:45:58', '2026-09-15 15:40:12', NULL),
(189, 135, 143, 8, 'rice', 'dry', '2026-05', 2, 1.1810, 1.1146, 4.16, 'mt', 18521.23, '2026-05-20', 'Crop Technician', NULL, 2, '2026-05-20 08:27:58', '2026-05-20 13:58:14', NULL),
(190, 135, 144, 8, 'rice', 'wet', '2026-10', 1, 0.3189, 0.2762, 1.20, 'mt', 19445.44, '2026-10-11', 'Crop Technician', NULL, 2, '2026-10-11 08:58:13', '2026-10-11 10:17:11', NULL),
(191, 135, 144, 8, 'rice', 'wet', '2026-11', 1, 0.4888, 0.4341, 2.05, 'mt', 21275.29, '2026-11-10', 'Municipal Agriculturist', NULL, 2, '2026-11-10 09:14:13', '2026-11-10 09:55:42', NULL),
(192, 135, 144, 8, 'rice', 'dry', '2026-05', 1, 0.3986, 0.3413, 1.47, 'mt', 19851.86, '2026-05-09', 'Crop Technician', NULL, 2, '2026-05-09 08:12:35', '2026-05-09 10:28:33', NULL),
(193, 135, 144, 8, 'rice', 'dry', '2026-04', 1, 0.4299, 0.3798, 1.70, 'mt', 20856.96, '2026-04-11', 'Crop Technician', NULL, 2, '2026-04-11 08:05:25', '2026-04-11 11:17:09', NULL),
(194, 137, 145, 5, 'banana', 'dry', '2026-02', 1, 1.2570, 1.1589, 21.36, 'mt', 15177.54, '2026-02-12', 'Crop Technician', NULL, 2, '2026-02-12 12:12:12', '2026-02-12 16:20:33', NULL),
(195, 137, 145, 5, 'banana', 'dry', '2026-04', 1, 1.2867, 1.2792, 16.80, 'mt', 15821.09, '2026-04-14', 'Crop Technician', NULL, 2, '2026-04-14 13:33:32', '2026-04-14 11:51:53', NULL),
(196, 137, 145, 5, 'banana', 'dry', '2026-05', 1, 0.9385, 0.8855, 16.10, 'mt', 12845.14, '2026-05-09', 'Municipal Agriculturist', NULL, 2, '2026-05-09 15:21:11', '2026-05-09 13:52:10', NULL),
(197, 139, 148, 13, 'sugarcane', 'dry', '2026-03', 2, 4.5793, 4.1351, 344.06, 'mt', 2546.46, '2026-03-26', 'Municipal Agriculturist', NULL, 2, '2026-03-26 11:43:01', '2026-03-26 13:32:17', NULL),
(198, 139, 148, 13, 'sugarcane', 'dry', '2026-02', 2, 5.1937, 4.8482, 379.57, 'mt', 2554.98, '2026-02-26', 'Crop Technician', NULL, 2, '2026-02-26 15:00:25', '2026-02-26 11:43:29', NULL),
(199, 140, 149, 3, 'rice', 'dry', '2026-03', 2, 1.9345, 1.6584, 7.07, 'mt', 20384.13, '2026-03-20', 'Municipal Agriculturist', NULL, 2, '2026-03-20 12:48:17', '2026-03-20 13:27:28', NULL),
(200, 140, 149, 3, 'rice', 'dry', '2026-03', 1, 1.3720, 1.2489, 5.19, 'mt', 19659.89, '2026-03-12', 'Crop Technician', NULL, 2, '2026-03-12 14:51:49', '2026-03-12 16:42:48', NULL),
(201, 141, 151, 14, 'sugarcane', 'wet', '2026-11', 1, 1.4839, 1.3493, 90.73, 'mt', 2009.97, '2026-11-12', 'Municipal Agriculturist', NULL, 2, '2026-11-12 12:29:13', '2026-11-12 08:14:30', NULL),
(202, 141, 151, 14, 'sugarcane', 'wet', '2026-11', 2, 1.3743, 1.3002, 89.77, 'mt', 2026.36, '2026-11-24', 'Municipal Agriculturist', NULL, 2, '2026-11-24 09:22:21', '2026-11-24 11:52:25', NULL),
(203, 143, 152, 9, 'root_crops', 'wet', '2026-10', 2, 0.3833, 0.3498, 2.27, 'mt', 14099.42, '2026-10-20', 'Municipal Agriculturist', NULL, 2, '2026-10-20 12:55:22', '2026-10-20 11:01:24', NULL),
(204, 143, 152, 9, 'root_crops', 'wet', '2026-09', 2, 0.3459, 0.3335, 3.33, 'mt', 13831.29, '2026-09-20', 'Crop Technician', NULL, 2, '2026-09-20 09:01:42', '2026-09-20 09:10:45', NULL),
(205, 143, 152, 9, 'root_crops', 'wet', '2026-10', 1, 0.2413, 0.2244, 2.19, 'mt', 14909.67, '2026-10-14', 'Crop Technician', NULL, 2, '2026-10-14 14:35:59', '2026-10-14 11:56:51', NULL),
(206, 143, 153, 10, 'sugarcane', 'wet', '2026-11', 1, 4.9452, 4.2481, 305.67, 'mt', 2203.73, '2026-11-09', 'Crop Technician', NULL, 2, '2026-11-09 09:32:32', '2026-11-09 10:47:10', NULL),
(207, 143, 153, 10, 'sugarcane', 'wet', '2026-11', 2, 3.7879, 3.6351, 294.13, 'mt', 2425.85, '2026-11-27', 'Crop Technician', NULL, 2, '2026-11-27 16:56:22', '2026-11-27 11:51:19', NULL),
(208, 144, 154, 10, 'sugarcane', 'dry', '2026-02', 2, 2.0036, 1.8848, 160.19, 'mt', 2332.21, '2026-02-24', 'Municipal Agriculturist', NULL, 2, '2026-02-24 14:00:41', '2026-02-24 13:32:31', NULL),
(209, 144, 154, 10, 'sugarcane', 'dry', '2026-03', 2, 2.4070, 2.1673, 119.51, 'mt', 2526.70, '2026-03-27', 'Municipal Agriculturist', NULL, 2, '2026-03-27 11:01:42', '2026-03-27 15:06:35', NULL),
(210, 144, 155, 10, 'rice', 'dry', '2026-05', 1, 0.7120, 0.6927, 3.47, 'mt', 19729.94, '2026-05-14', 'Crop Technician', NULL, 2, '2026-05-14 16:30:38', '2026-05-14 08:13:28', NULL),
(211, 144, 155, 10, 'rice', 'wet', '2026-11', 2, 0.7844, 0.7660, 3.88, 'mt', 18854.26, '2026-11-27', 'Municipal Agriculturist', NULL, 2, '2026-11-27 14:45:54', '2026-11-27 16:52:56', NULL),
(212, 144, 155, 10, 'rice', 'dry', '2026-04', 2, 0.7150, 0.6837, 3.49, 'mt', 18975.24, '2026-04-27', 'Crop Technician', NULL, 2, '2026-04-27 08:48:57', '2026-04-27 09:55:44', NULL),
(213, 147, 157, 10, 'root_crops', 'wet', '2026-09', 1, 0.9429, 0.8649, 6.33, 'mt', 12487.92, '2026-09-15', 'Crop Technician', NULL, 2, '2026-09-15 13:43:12', '2026-09-15 14:02:21', NULL),
(214, 147, 157, 10, 'root_crops', 'wet', '2026-11', 1, 0.8096, 0.7650, 4.80, 'mt', 12709.26, '2026-11-08', 'Crop Technician', NULL, 2, '2026-11-08 16:13:06', '2026-11-08 15:02:39', NULL),
(215, 148, 158, 13, 'vegetables', 'wet', '2026-10', 1, 0.5627, 0.5139, 4.21, 'mt', 26236.40, '2026-10-13', 'Municipal Agriculturist', NULL, 2, '2026-10-13 11:51:59', '2026-10-13 11:29:47', NULL),
(216, 148, 158, 13, 'vegetables', 'wet', '2026-09', 1, 0.5101, 0.5094, 6.40, 'mt', 30772.97, '2026-09-13', 'Crop Technician', NULL, 2, '2026-09-13 12:30:57', '2026-09-13 11:18:48', NULL),
(217, 151, 160, 9, 'rice', 'wet', '2026-11', 2, 2.2635, 2.1670, 7.54, 'mt', 19533.11, '2026-11-20', 'Crop Technician', NULL, 2, '2026-11-20 08:22:09', '2026-11-20 15:50:11', NULL),
(218, 151, 160, 9, 'rice', 'wet', '2026-11', 1, 2.3971, 2.0890, 10.52, 'mt', 19076.29, '2026-11-13', 'Crop Technician', NULL, 2, '2026-11-13 11:15:06', '2026-11-13 15:05:57', NULL),
(219, 154, 162, 15, 'sugarcane', 'wet', '2026-11', 2, 4.6172, 4.1637, 297.38, 'mt', 2239.76, '2026-11-27', 'Crop Technician', NULL, 2, '2026-11-27 10:48:37', '2026-11-27 14:26:08', NULL),
(220, 154, 162, 15, 'sugarcane', 'wet', '2026-11', 1, 3.4107, 3.0368, 217.05, 'mt', 2193.29, '2026-11-09', 'Municipal Agriculturist', NULL, 2, '2026-11-09 16:58:52', '2026-11-09 16:06:35', NULL),
(221, 156, 163, 11, 'corn', 'dry', '2026-05', 2, 1.0354, 0.9282, 4.46, 'mt', 13590.41, '2026-05-21', 'Crop Technician', NULL, 2, '2026-05-21 12:40:22', '2026-05-21 12:29:21', NULL),
(222, 156, 163, 11, 'corn', 'wet', '2026-11', 2, 1.0085, 0.8656, 2.67, 'mt', 13895.31, '2026-11-27', 'Crop Technician', NULL, 2, '2026-11-27 09:44:59', '2026-11-27 11:35:29', NULL),
(223, 156, 163, 11, 'corn', 'wet', '2026-10', 1, 1.3191, 1.2495, 5.16, 'mt', 14692.25, '2026-10-14', 'Crop Technician', NULL, 2, '2026-10-14 09:35:33', '2026-10-14 09:50:51', NULL),
(224, 158, 165, 7, 'rice', 'wet', '2026-11', 2, 0.9649, 0.8558, 3.87, 'mt', 20199.23, '2026-11-21', 'Crop Technician', NULL, 2, '2026-11-21 09:47:42', '2026-11-21 12:55:24', NULL),
(225, 158, 165, 7, 'rice', 'wet', '2026-11', 1, 0.9338, 0.8619, 3.96, 'mt', 19982.07, '2026-11-15', 'Crop Technician', NULL, 2, '2026-11-15 12:16:09', '2026-11-15 08:25:01', NULL),
(226, 158, 165, 7, 'rice', 'wet', '2026-10', 1, 0.6330, 0.5792, 2.91, 'mt', 18910.46, '2026-10-15', 'Crop Technician', NULL, 2, '2026-10-15 10:01:45', '2026-10-15 16:06:21', NULL),
(227, 158, 166, 7, 'rice', 'wet', '2026-11', 1, 1.4000, 1.1975, 4.87, 'mt', 19749.43, '2026-11-08', 'Crop Technician', NULL, 2, '2026-11-08 09:21:13', '2026-11-08 09:35:31', NULL),
(228, 158, 166, 7, 'rice', 'wet', '2026-11', 2, 1.2712, 1.2648, 5.73, 'mt', 20896.73, '2026-11-26', 'Crop Technician', NULL, 2, '2026-11-26 16:05:33', '2026-11-26 08:08:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `profiles` (`id`, `last_name`, `first_name`, `middle_name`, `suffix`, `sex`, `birthdate`, `contact_no`, `barangay_id`, `address_detail`, `status`, `name_key`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Santos', 'Ana', NULL, NULL, 'Female', '1992-04-20', NULL, 1, 'Purok 1', 'active', 'santosana', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(2, 'Mendoza', 'Leo', NULL, NULL, 'Male', '1985-08-03', NULL, 2, 'Sitio 2', 'active', 'mendozaleo', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(3, 'Reyes', 'Mia', NULL, NULL, 'Female', '1996-11-27', NULL, 3, 'Purok 3', 'active', 'reyesmia', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 'Santos', 'Eduardo', 'Abellana', 'Sr.', 'Male', '1955-03-18', '09987650555', 19, 'Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'santoseduardo', 2, '2025-02-06 16:21:48', '2025-02-06 16:34:22', NULL),
(102, 'Yulo', 'Remedios', 'Dionaldo', NULL, 'Female', '1978-08-09', '09876319115', 19, 'Purok 1, Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'yuloremedios', 1, '2025-01-25 12:15:08', '2025-01-25 10:17:10', NULL),
(103, 'Santos', 'Joel', 'Palmares', NULL, 'Male', '1963-08-05', '09914837002', 2, 'Purok 4, Barangay Zone 4-A, Pulupandan, Negros Occidental, Philippines', 'active', 'santosjoel', 1, '2025-01-26 10:52:59', '2025-01-26 13:16:18', NULL),
(104, 'Lopez', 'Teodoro', 'Opiña', NULL, 'Male', '1971-01-13', '09159111438', 20, 'Purok 7, Utod, Pulupandan, Negros Occidental, Philippines', 'active', 'lopezteodoro', 1, '2025-03-25 13:57:43', '2025-03-25 12:38:54', NULL),
(105, 'Tabuena', 'Milagros', 'Tiongson', NULL, 'Female', '1959-05-07', '09148398345', 2, 'Purok 6, Barangay Zone 4-A, Pulupandan, Negros Occidental, Philippines', 'active', 'tabuenamilagros', 2, '2025-01-18 08:12:20', '2025-01-18 13:42:36', NULL),
(106, 'Bacalso', 'Felix', 'Cabahug', NULL, 'Male', '1964-11-17', '09245968878', 6, 'Purok 2, Barangay Zone 4, Pulupandan, Negros Occidental, Philippines', 'inactive', 'bacalsofelix', 1, '2025-03-15 16:04:25', '2025-03-15 11:16:46', NULL),
(107, 'Ortega', 'Allan', NULL, NULL, 'Male', '1960-01-17', NULL, 7, 'Sitio Kasoy, Barangay Zone 5, Pulupandan, Negros Occidental, Philippines', 'active', 'ortegaallan', 1, '2025-03-23 11:03:40', '2025-03-23 11:30:42', NULL),
(108, 'Yulo', 'Arnel', 'Bautista', NULL, 'Male', '1957-10-06', '09579971301', 14, 'Pag-ayon, Pulupandan, Negros Occidental, Philippines', 'active', 'yuloarnel', 2, '2025-03-01 09:24:38', '2025-03-01 13:37:45', NULL),
(109, 'Lopez', 'Romeo', NULL, NULL, 'Male', '1987-12-07', '09164387941', 2, 'Barangay Zone 4-A, Pulupandan, Negros Occidental, Philippines', 'active', 'lopezromeo', 2, '2025-02-18 09:07:39', '2025-02-18 08:59:45', NULL),
(110, 'Magbanua', 'Juanita', 'Torrefranca', NULL, 'Female', '1970-06-13', '09218553530', 19, 'Sitio Mabolo, Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'magbanuajuanita', 1, '2025-01-20 08:40:44', '2025-01-20 10:08:40', NULL),
(111, 'Sabando', 'Danilo', 'Mendoza', NULL, 'Male', '1985-05-26', '09817743033', 19, 'Sitio Bakhawan, Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'sabandodanilo', 2, '2025-02-24 11:56:12', '2025-02-24 15:15:14', NULL),
(112, 'Villanueva', 'Wilfredo', 'Jalandoni', NULL, 'Male', '1967-12-22', '09640877627', 6, 'Sitio Kasoy, Barangay Zone 4, Pulupandan, Negros Occidental, Philippines', 'inactive', 'villanuevawilfredo', 2, '2025-03-22 14:51:53', '2025-03-22 15:55:16', NULL),
(113, 'Vegafria', 'Isabel', 'Rosales', NULL, 'Female', '1967-11-18', '09256621967', 16, 'Palaka Sur, Pulupandan, Negros Occidental, Philippines', 'active', 'vegafriaisabel', 1, '2025-03-03 11:18:28', '2025-03-03 12:42:44', NULL),
(114, 'Zamora', 'Cesar', 'Bernales', NULL, 'Male', '1965-06-23', '09033923147', 18, 'Sitio Dalipe, Tapong, Pulupandan, Negros Occidental, Philippines', 'active', 'zamoracesar', 1, '2025-02-14 08:54:03', '2025-02-14 10:18:28', NULL),
(115, 'Alvarez', 'Romeo', 'Quimpo', NULL, 'Male', '1959-05-08', '09296660311', 12, 'Sitio Bakhawan, Culo, Pulupandan, Negros Occidental, Philippines', 'active', 'alvarezromeo', 2, '2025-02-27 15:46:11', '2025-02-27 14:51:38', NULL),
(116, 'Escalante', 'Merly', 'Lumayno', NULL, 'Female', '1982-05-01', '09456462705', 19, 'Sitio Tubigan, Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'escalantemerly', 1, '2025-02-24 11:03:25', '2025-02-24 15:29:52', NULL),
(117, 'Alcala', 'Eduardo', 'Escalante', NULL, 'Male', '1978-03-23', '09044325241', 13, 'Purok 4, Mabini, Pulupandan, Negros Occidental, Philippines', 'active', 'alcalaeduardo', 2, '2025-02-01 12:54:34', '2025-02-01 12:49:24', NULL),
(118, 'Lopez', 'Joel', NULL, NULL, 'Male', '1961-05-22', '09990051557', 5, 'Purok 5, Barangay Zone 3, Pulupandan, Negros Occidental, Philippines', 'active', 'lopezjoel', 1, '2025-01-13 16:08:53', '2025-01-13 13:06:22', NULL),
(119, 'Gelladuga', 'Marites', 'Flores', NULL, 'Female', '1981-08-27', '09113903337', 6, 'Barangay Zone 4, Pulupandan, Negros Occidental, Philippines', 'active', 'gelladugamarites', 2, '2025-02-01 12:22:27', '2025-02-01 11:40:40', NULL),
(120, 'Tabuena', 'Jun', 'Gatuslao', NULL, 'Male', '1995-11-17', '09920237181', 17, 'Sitio Dalipe, Patic, Pulupandan, Negros Occidental, Philippines', 'active', 'tabuenajun', 1, '2025-03-12 16:18:31', '2025-03-12 09:40:26', NULL),
(121, 'Garcia', 'Remedios', 'Tabuena', NULL, 'Female', '1992-05-26', '09427391868', 1, 'Purok 5, Barangay Zone 1-A, Pulupandan, Negros Occidental, Philippines', 'active', 'garciaremedios', 1, '2025-03-28 16:01:31', '2025-03-28 11:56:41', NULL),
(122, 'Cordova', 'Danilo', 'Dejoras', NULL, 'Male', '1981-02-18', NULL, 4, 'Purok 4, Barangay Zone 2, Pulupandan, Negros Occidental, Philippines', 'active', 'cordovadanilo', 2, '2025-01-14 13:02:37', '2025-01-14 15:14:29', NULL),
(123, 'Vegafria', 'Jun', NULL, NULL, 'Male', '1964-04-09', '09299815947', 19, 'Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'vegafriajun', 1, '2025-01-18 11:57:50', '2025-01-18 16:10:39', NULL),
(124, 'Lopez', 'Vilma', NULL, NULL, 'Female', '1996-04-20', '09557213899', 4, 'Purok 7, Barangay Zone 2, Pulupandan, Negros Occidental, Philippines', 'transferred', 'lopezvilma', 2, '2025-02-11 12:56:21', '2025-02-11 16:12:48', NULL),
(125, 'Abellana', 'Erlinda', 'Santos', NULL, 'Female', '1971-08-13', NULL, 13, 'Purok 2, Mabini, Pulupandan, Negros Occidental, Philippines', 'active', 'abellanaerlinda', 2, '2025-03-13 16:14:08', '2025-03-13 13:14:55', NULL),
(126, 'Reyes', 'Teodoro', 'Magbanua', 'Sr.', 'Male', '1975-12-21', '09389648456', 16, 'Purok 7, Palaka Sur, Pulupandan, Negros Occidental, Philippines', 'active', 'reyesteodoro', 2, '2025-03-15 12:54:35', '2025-03-15 16:06:08', NULL),
(127, 'Lacson', 'Arnel', 'Palmares', NULL, 'Male', '1995-12-29', '09436261635', 8, 'Barangay Zone 6, Pulupandan, Negros Occidental, Philippines', 'active', 'lacsonarnel', 1, '2025-03-07 16:00:54', '2025-03-07 10:26:04', NULL),
(128, 'Abellana', 'Nenita', 'Zamora', NULL, 'Female', '1993-05-11', '09342382156', 13, 'Sitio Tubigan, Mabini, Pulupandan, Negros Occidental, Philippines', 'active', 'abellananenita', 2, '2025-03-09 10:28:55', '2025-03-09 12:32:29', NULL),
(129, 'Jamandre', 'Norma', 'Zamora', NULL, 'Female', '1960-03-28', '09355743883', 19, 'Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'jamandrenorma', 2, '2025-02-07 12:46:42', '2025-02-07 16:34:28', NULL),
(130, 'Ubalde', 'Allan', 'Gelladuga', NULL, 'Male', '1975-09-21', '09741017077', 17, 'Sitio Bakhawan, Patic, Pulupandan, Negros Occidental, Philippines', 'active', 'ubaldeallan', 2, '2025-01-11 16:23:50', '2025-01-11 13:11:46', NULL),
(131, 'Magbanua', 'Josefina', 'Dela Cruz', NULL, 'Female', '1967-07-16', '09452103925', 17, 'Sitio Dalipe, Patic, Pulupandan, Negros Occidental, Philippines', 'active', 'magbanuajosefina', 1, '2025-03-09 09:38:23', '2025-03-09 09:11:17', NULL),
(132, 'Magbanua', 'Romeo', 'Sabando', NULL, 'Male', '1987-09-24', NULL, 12, 'Culo, Pulupandan, Negros Occidental, Philippines', 'transferred', 'magbanuaromeo', 1, '2025-03-12 08:13:11', '2025-03-12 11:30:57', NULL),
(133, 'Sabando', 'Isabel', NULL, NULL, 'Female', '1979-09-28', '09466069276', 11, 'Sitio Dalipe, Crossing Pulupandan, Pulupandan, Negros Occidental, Philippines', 'active', 'sabandoisabel', 1, '2025-02-08 09:07:32', '2025-02-08 10:55:18', NULL),
(134, 'Zamora', 'Eduardo', 'Garcia', NULL, 'Male', '1982-07-25', '09208043021', 19, 'Purok 5, Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'zamoraeduardo', 2, '2025-03-13 11:13:09', '2025-03-13 16:39:37', NULL),
(135, 'Fernandez', 'Rowena', 'Gonzaga', NULL, 'Female', '1974-02-03', '09691361115', 8, 'Barangay Zone 6, Pulupandan, Negros Occidental, Philippines', 'active', 'fernandezrowena', 2, '2025-02-09 15:56:40', '2025-02-09 08:38:13', NULL),
(136, 'Cadiz', 'Nestor', NULL, NULL, 'Male', '1986-06-05', '09791477933', 2, 'Barangay Zone 4-A, Pulupandan, Negros Occidental, Philippines', 'active', 'cadiznestor', 2, '2025-02-25 15:54:10', '2025-02-25 15:25:45', NULL),
(137, 'Nolasco', 'Gil', 'Tabuena', NULL, 'Male', '1988-08-31', '09581244274', 5, 'Purok 5, Barangay Zone 3, Pulupandan, Negros Occidental, Philippines', 'active', 'nolascogil', 1, '2025-03-12 12:00:39', '2025-03-12 09:22:58', NULL),
(138, 'Escalante', 'Allan', 'Sumagaysay', NULL, 'Male', '1972-11-06', '09588904850', 8, 'Sitio Dalipe, Barangay Zone 6, Pulupandan, Negros Occidental, Philippines', 'deceased', 'escalanteallan', 1, '2025-03-05 12:06:00', '2025-03-05 14:16:18', NULL),
(139, 'Baldoza', 'Flordeliza', 'Torrefranca', NULL, 'Female', '1988-06-21', '09554322268', 13, 'Sitio Kasoy, Mabini, Pulupandan, Negros Occidental, Philippines', 'active', 'baldozaflordeliza', 2, '2025-03-15 15:53:02', '2025-03-15 11:52:50', NULL),
(140, 'Reyes', 'Pedro', NULL, NULL, 'Male', '1965-10-30', '09132136666', 3, 'Sitio Bakhawan, Barangay Zone 1, Pulupandan, Negros Occidental, Philippines', 'active', 'reyespedro', 2, '2025-02-27 10:40:54', '2025-02-27 11:25:59', NULL),
(141, 'Ubalde', 'Genoveva', 'Tabuena', NULL, 'Female', '1962-08-01', NULL, 14, 'Purok 5, Pag-ayon, Pulupandan, Negros Occidental, Philippines', 'active', 'ubaldegenoveva', 1, '2026-08-02 15:49:38', '2026-08-02 08:48:33', NULL),
(142, 'Gelladuga', 'Susan', NULL, NULL, 'Female', '1971-10-22', '09311850501', 10, 'Sitio Dalipe, Canjusa, Pulupandan, Negros Occidental, Philippines', 'active', 'gelladugasusan', 1, '2026-03-17 10:11:35', '2026-03-17 12:32:50', NULL),
(143, 'Nolasco', 'Wilfredo', NULL, NULL, 'Male', '1979-01-06', '09659645185', 9, 'Sitio Mabolo, Barangay Zone 7, Pulupandan, Negros Occidental, Philippines', 'active', 'nolascowilfredo', 1, '2026-07-17 15:01:02', '2026-07-17 16:28:22', NULL),
(144, 'Flores', 'Merly', 'Abellana', NULL, 'Female', '1988-03-20', '09968747982', 10, 'Purok 5, Canjusa, Pulupandan, Negros Occidental, Philippines', 'active', 'floresmerly', 1, '2026-02-19 12:46:28', '2026-02-19 15:35:00', NULL),
(145, 'Fernandez', 'Leonardo', NULL, 'Jr.', 'Male', '1964-02-27', '09029647495', 20, 'Sitio Mabolo, Utod, Pulupandan, Negros Occidental, Philippines', 'inactive', 'fernandezleonardo', 1, '2026-05-22 12:28:01', '2026-05-22 08:33:47', NULL),
(146, 'Dela Cruz', 'Herminio', 'Santos', NULL, 'Male', '1986-11-07', '09680696002', 7, 'Barangay Zone 5, Pulupandan, Negros Occidental, Philippines', 'active', 'delacruzherminio', 2, '2026-01-18 10:18:49', '2026-01-18 08:32:03', NULL),
(147, 'Torrefranca', 'Nestor', 'Gelladuga', NULL, 'Male', '1990-06-03', '09230399286', 10, 'Sitio Mabolo, Canjusa, Pulupandan, Negros Occidental, Philippines', 'active', 'torrefrancanestor', 2, '2026-08-14 12:38:21', '2026-08-14 12:10:57', NULL),
(148, 'Bacalso', 'Isabel', 'Villanueva', NULL, 'Female', '1955-10-02', '09461639460', 13, 'Mabini, Pulupandan, Negros Occidental, Philippines', 'active', 'bacalsoisabel', 1, '2026-07-28 13:33:17', '2026-07-28 08:00:14', NULL),
(149, 'Gelladuga', 'Elena', 'Palmares', NULL, 'Female', '1962-04-11', '09175258534', 19, 'Ubay, Pulupandan, Negros Occidental, Philippines', 'active', 'gelladugaelena', 1, '2026-11-12 13:40:03', '2026-11-12 13:06:12', NULL),
(150, 'Dionaldo', 'Vilma', 'Tiongson', NULL, 'Female', '1976-02-21', '09461827445', 3, 'Purok 5, Barangay Zone 1, Pulupandan, Negros Occidental, Philippines', 'active', 'dionaldovilma', 1, '2026-09-25 10:56:09', '2026-09-25 11:30:14', NULL),
(151, 'Hinolan', 'Herminio', 'Dionaldo', NULL, 'Male', '1988-12-15', '09271428997', 9, 'Barangay Zone 7, Pulupandan, Negros Occidental, Philippines', 'active', 'hinolanherminio', 2, '2026-10-28 16:03:16', '2026-10-28 09:14:17', NULL),
(152, 'Abellana', 'Milagros', 'Lacson', NULL, 'Female', '1994-07-22', '09139182964', 17, 'Sitio Kasoy, Patic, Pulupandan, Negros Occidental, Philippines', 'active', 'abellanamilagros', 1, '2026-08-07 12:06:57', '2026-08-07 08:14:47', NULL),
(153, 'Baldoza', 'Ricardo', 'Bernales', NULL, 'Male', '1966-11-16', '09307429878', 15, 'Palaka Norte, Pulupandan, Negros Occidental, Philippines', 'deceased', 'baldozaricardo', 1, '2026-10-12 13:13:34', '2026-10-12 08:51:51', NULL),
(154, 'Ortega', 'Noel', 'Panes', NULL, 'Male', '1955-07-02', '09729868414', 15, 'Palaka Norte, Pulupandan, Negros Occidental, Philippines', 'active', 'orteganoel', 1, '2026-06-07 10:16:40', '2026-06-07 16:44:10', NULL),
(155, 'Cabahug', 'Leonardo', NULL, NULL, 'Male', '1984-11-28', '09997416700', 20, 'Sitio Mabolo, Utod, Pulupandan, Negros Occidental, Philippines', 'active', 'cabahugleonardo', 1, '2026-02-19 13:23:14', '2026-02-19 13:58:56', NULL),
(156, 'Apolinario', 'Isabel', 'Flores', NULL, 'Female', '1979-03-15', '09562888617', 11, 'Crossing Pulupandan, Pulupandan, Negros Occidental, Philippines', 'active', 'apolinarioisabel', 2, '2026-04-04 08:07:12', '2026-04-04 14:16:34', NULL),
(157, 'Rosales', 'Felix', 'Opiña', NULL, 'Male', '1966-03-07', '09093743780', 20, 'Sitio Mabolo, Utod, Pulupandan, Negros Occidental, Philippines', 'active', 'rosalesfelix', 1, '2026-02-23 13:09:23', '2026-02-23 12:55:28', NULL),
(158, 'Garcia', 'Wilfredo', 'Jamandre', NULL, 'Male', '1995-06-10', '09362878221', 7, 'Purok 4, Barangay Zone 5, Pulupandan, Negros Occidental, Philippines', 'active', 'garciawilfredo', 1, '2026-09-25 10:56:44', '2026-09-25 16:44:48', NULL),
(159, 'Navarra', 'Herminio', 'Sabando', NULL, 'Male', '1987-09-02', '09334747772', 14, 'Pag-ayon, Pulupandan, Negros Occidental, Philippines', 'active', 'navarraherminio', 2, '2026-12-02 08:39:53', '2026-12-02 14:11:23', NULL),
(160, 'Santos', 'Orlando', 'Santos', NULL, 'Male', '1983-06-17', '09588845543', 20, 'Purok 7, Utod, Pulupandan, Negros Occidental, Philippines', 'active', 'santosorlando', 2, '2026-12-04 09:16:50', '2026-12-04 12:39:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

CREATE TABLE `programs` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `programs` (`id`, `program_no`, `name`, `description`, `objectives`, `source_agency`, `year`, `allocation_amount`, `target_beneficiaries`, `start_date`, `end_date`, `status`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'PUL-2026-001', 'Rice and Fisheries Livelihood Assistance Program', 'Livelihood support for rice farmers and municipal fishers.', 'Improve farm productivity and strengthen household income through agricultural inputs and fishing equipment.', 'Municipal Agriculture Office', 2026, 85000.00, 3, '2026-11-06', '2027-02-04', 'ongoing', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 'PRG-2026-003', 'Vegetable Seeds and Backyard Gardening Kit', 'Vegetable seed packs for household and community gardens.', 'Improve household food security.', 'LGU', 2026, 16500.00, 20, '2026-02-01', '2026-10-31', 'ongoing', 1, '2026-01-08 15:18:46', '2026-01-08 16:42:32', NULL),
(102, 'PRG-2026-004', 'Fertilizer Support Program (Wet Season)', 'Complete and urea fertilizer support for the wet season.', 'Raise yield through balanced fertilization.', 'LGU', 2026, 183295.00, 20, '2026-06-01', '2026-09-30', 'completed', 1, '2026-05-14 09:43:08', '2026-05-14 13:48:25', NULL),
(103, 'PRG-2026-005', 'Swine and Goat Dispersal', 'Dispersal of swine and goats to qualified farmer households.', 'Diversify livelihoods of farming families.', 'Provincial Government', 2026, 145000.00, 15, '2026-05-01', '2026-12-12', 'ongoing', 1, '2026-04-07 08:42:22', '2026-04-07 12:21:26', NULL),
(104, 'PRG-2026-006', 'Fisherfolk Livelihood and Gear Support', 'Fishing boats and gear for registered municipal fisherfolk.', 'Strengthen small-scale fisheries.', 'Other', 2026, 411000.00, 20, '2026-04-01', '2027-03-31', 'ongoing', 1, '2026-03-21 09:30:13', '2026-03-21 15:40:13', NULL),
(105, 'PRG-2026-007', 'Farm Mechanization Support', 'Hand tractors and equipment for qualified farmers\' groups.', 'Reduce production costs through mechanization.', 'Department of Agriculture', 2026, 340000.00, 8, '2026-12-15', '2027-06-30', 'planned', 1, '2026-12-01 16:06:35', '2026-12-01 09:14:19', NULL),
(106, 'PRG-2026-008', 'Crop Insurance Enrollment 2026', 'Premium-subsidized crop insurance for registered rice and corn farmers.', 'Protect farmers from crop losses.', 'Other', 2026, 12000.00, 18, '2026-03-01', '2026-06-30', 'completed', 1, '2026-02-12 14:34:24', '2026-02-12 08:40:15', NULL),
(107, 'PRG-2025-001', 'Rice Seed Distribution 2025', 'Certified rice seeds for registered rice farmers (2025 wet season).', 'Increase use of certified seeds.', 'Department of Agriculture', 2025, 56000.00, 12, '2025-04-01', '2025-12-31', 'completed', 1, '2025-03-11 15:26:18', '2025-03-11 10:21:12', NULL),
(108, 'PRG-2026-009', 'Typhoon Recovery Cash Assistance', 'Emergency cash assistance for farmers affected by the October typhoon.', 'Support affected farmers\' recovery.', 'LGU', 2026, 60000.00, 12, '2026-10-20', '2026-11-25', 'completed', 1, '2026-09-27 15:00:52', '2026-09-27 14:32:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `program_beneficiaries`
--

CREATE TABLE `program_beneficiaries` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `program_beneficiaries` (`id`, `program_id`, `profile_id`, `status`, `remarks`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'served', 'Received rice seed assistance', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(2, 1, 2, 'approved', 'Approved for agricultural input assistance', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(3, 1, 3, 'served', 'Received fishing gear assistance', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(101, 107, 137, 'served', NULL, 2, '2025-03-25 16:30:34', '2025-03-25 11:43:21'),
(102, 107, 128, 'served', NULL, 1, '2025-03-31 15:36:58', '2025-03-31 10:49:23'),
(103, 107, 123, 'served', NULL, 1, '2025-03-28 11:17:55', '2025-03-28 14:35:30'),
(104, 107, 118, 'served', NULL, 1, '2025-03-29 15:44:27', '2025-03-29 16:57:49'),
(105, 107, 119, 'served', NULL, 1, '2025-03-22 15:21:37', '2025-03-22 09:31:48'),
(106, 107, 135, 'served', NULL, 1, '2025-03-30 16:04:24', '2025-03-30 08:17:03'),
(107, 107, 129, 'served', NULL, 2, '2025-03-29 12:20:02', '2025-03-29 12:24:54'),
(108, 107, 103, 'served', NULL, 2, '2025-03-22 10:47:44', '2025-03-22 14:58:46'),
(109, 107, 139, 'served', NULL, 1, '2025-03-29 08:26:17', '2025-03-29 09:09:40'),
(110, 107, 126, 'served', NULL, 1, '2025-03-26 10:25:58', '2025-03-26 10:47:32'),
(111, 107, 117, 'served', NULL, 2, '2025-03-22 16:45:03', '2025-03-22 15:59:49'),
(112, 107, 113, 'served', NULL, 1, '2025-03-25 09:07:56', '2025-03-25 13:58:42'),
(113, 1, 119, 'served', NULL, 1, '2026-02-23 13:16:22', '2026-02-23 09:24:51'),
(114, 1, 116, 'served', NULL, 2, '2026-02-28 12:46:13', '2026-02-28 08:40:19'),
(115, 1, 151, 'served', NULL, 1, '2026-10-28 12:31:03', '2026-10-28 15:06:53'),
(116, 1, 107, 'served', NULL, 1, '2026-02-26 14:31:44', '2026-02-26 13:58:19'),
(117, 1, 113, 'served', NULL, 2, '2026-02-24 13:06:45', '2026-02-24 11:06:16'),
(118, 1, 131, 'served', NULL, 2, '2026-02-27 10:32:15', '2026-02-27 08:23:19'),
(119, 1, 126, 'served', NULL, 2, '2026-02-20 12:11:51', '2026-02-20 08:24:46'),
(120, 1, 133, 'served', NULL, 1, '2026-02-22 10:23:17', '2026-02-22 16:49:21'),
(121, 1, 115, 'served', NULL, 1, '2026-02-22 16:42:20', '2026-02-22 11:46:37'),
(122, 1, 150, 'served', NULL, 2, '2026-09-25 13:56:14', '2026-09-25 14:15:55'),
(123, 1, 159, 'served', NULL, 1, '2026-12-02 09:23:15', '2026-12-02 10:32:13'),
(124, 1, 140, 'served', NULL, 1, '2026-02-25 11:02:40', '2026-02-25 10:36:00'),
(125, 1, 101, 'served', NULL, 2, '2026-02-20 12:51:37', '2026-02-20 15:34:38'),
(126, 1, 158, 'served', NULL, 2, '2026-09-25 12:37:21', '2026-09-25 14:18:45'),
(127, 1, 139, 'served', NULL, 2, '2026-02-24 10:10:49', '2026-02-24 16:39:31'),
(128, 1, 120, 'served', NULL, 1, '2026-02-22 09:01:53', '2026-02-22 13:49:44'),
(129, 1, 143, 'approved', NULL, 1, '2026-07-17 16:13:43', '2026-07-17 11:50:52'),
(130, 1, 134, 'approved', NULL, 2, '2026-02-19 11:04:39', '2026-02-19 12:22:21'),
(131, 1, 117, 'validated', NULL, 2, '2026-02-19 11:50:46', '2026-02-19 10:14:20'),
(132, 1, 147, 'validated', NULL, 1, '2026-08-14 12:31:46', '2026-08-14 15:56:59'),
(133, 1, 141, 'identified', NULL, 2, '2026-08-02 10:52:06', '2026-08-02 08:05:21'),
(134, 101, 115, 'served', NULL, 1, '2026-01-27 15:01:08', '2026-01-27 09:50:50'),
(135, 101, 126, 'served', NULL, 1, '2026-01-31 09:29:16', '2026-01-31 10:25:09'),
(136, 101, 101, 'served', NULL, 2, '2026-01-28 12:47:22', '2026-01-28 10:21:31'),
(137, 101, 129, 'served', NULL, 2, '2026-01-26 11:38:06', '2026-01-26 16:58:05'),
(138, 101, 127, 'served', NULL, 1, '2026-01-22 08:41:30', '2026-01-22 14:06:10'),
(139, 101, 154, 'served', NULL, 1, '2026-06-07 10:28:55', '2026-06-07 11:42:28'),
(140, 101, 143, 'served', NULL, 2, '2026-07-17 08:01:18', '2026-07-17 11:24:35'),
(141, 101, 139, 'served', NULL, 1, '2026-01-29 09:51:58', '2026-01-29 14:35:38'),
(142, 101, 131, 'served', NULL, 2, '2026-01-22 14:49:12', '2026-01-22 13:45:12'),
(143, 101, 121, 'served', NULL, 2, '2026-01-26 16:49:21', '2026-01-26 10:57:51'),
(144, 101, 117, 'served', NULL, 2, '2026-01-22 10:58:27', '2026-01-22 10:54:48'),
(145, 101, 144, 'served', NULL, 1, '2026-02-19 13:18:48', '2026-02-19 09:13:57'),
(146, 101, 146, 'served', NULL, 2, '2026-01-26 14:41:36', '2026-01-26 09:19:10'),
(147, 101, 125, 'served', NULL, 1, '2026-01-31 15:01:50', '2026-01-31 09:15:46'),
(148, 101, 160, 'approved', NULL, 1, '2026-12-04 14:45:05', '2026-12-04 14:57:57'),
(149, 101, 107, 'approved', NULL, 1, '2026-01-29 14:48:10', '2026-01-29 15:58:41'),
(150, 101, 147, 'approved', NULL, 1, '2026-08-14 14:45:43', '2026-08-14 13:26:33'),
(151, 101, 133, 'identified', NULL, 2, '2026-01-24 09:31:35', '2026-01-24 14:43:52'),
(152, 101, 141, 'identified', NULL, 1, '2026-08-02 11:33:51', '2026-08-02 15:18:13'),
(153, 106, 156, 'served', NULL, 2, '2026-04-04 15:32:52', '2026-04-04 10:06:18'),
(154, 106, 118, 'served', NULL, 2, '2026-02-25 13:04:11', '2026-02-25 11:09:29'),
(155, 106, 105, 'served', NULL, 2, '2026-02-24 16:33:31', '2026-02-24 16:59:37'),
(156, 106, 110, 'served', NULL, 2, '2026-02-21 14:10:09', '2026-02-21 14:40:25'),
(157, 106, 131, 'served', NULL, 1, '2026-02-21 14:06:43', '2026-02-21 14:10:43'),
(158, 106, 134, 'served', NULL, 2, '2026-02-24 15:04:49', '2026-02-24 12:06:14'),
(159, 106, 104, 'served', NULL, 2, '2026-02-28 10:59:06', '2026-02-28 10:56:15'),
(160, 106, 103, 'served', NULL, 2, '2026-02-27 15:35:26', '2026-02-27 11:03:54'),
(161, 106, 120, 'served', NULL, 2, '2026-02-23 11:30:35', '2026-02-23 15:58:11'),
(162, 106, 115, 'served', NULL, 2, '2026-02-23 09:55:57', '2026-02-23 09:40:40'),
(163, 106, 137, 'served', NULL, 1, '2026-02-28 15:33:49', '2026-02-28 10:31:22'),
(164, 106, 114, 'served', NULL, 1, '2026-02-24 12:29:11', '2026-02-24 14:31:28'),
(165, 106, 122, 'served', NULL, 1, '2026-02-26 08:38:34', '2026-02-26 14:19:51'),
(166, 106, 123, 'served', NULL, 1, '2026-02-23 13:55:03', '2026-02-23 14:47:46'),
(167, 106, 135, 'served', NULL, 1, '2026-02-23 13:30:26', '2026-02-23 09:08:47'),
(168, 106, 133, 'served', NULL, 1, '2026-02-27 15:52:03', '2026-02-27 14:43:20'),
(169, 106, 116, 'served', NULL, 2, '2026-02-28 16:45:14', '2026-02-28 08:05:45'),
(170, 106, 140, 'served', NULL, 2, '2026-02-24 16:54:18', '2026-02-24 08:24:04'),
(171, 102, 129, 'served', NULL, 1, '2026-05-24 09:09:51', '2026-05-24 12:22:42'),
(172, 102, 158, 'served', NULL, 1, '2026-09-25 16:04:37', '2026-09-25 11:42:12'),
(173, 102, 110, 'served', NULL, 2, '2026-05-30 10:54:32', '2026-05-30 15:38:34'),
(174, 102, 156, 'served', NULL, 2, '2026-05-30 09:43:24', '2026-05-30 08:19:38'),
(175, 102, 119, 'served', NULL, 1, '2026-05-26 08:53:48', '2026-05-26 11:02:39'),
(176, 102, 147, 'served', NULL, 1, '2026-08-14 09:50:47', '2026-08-14 15:09:19'),
(177, 102, 148, 'served', NULL, 1, '2026-07-28 11:22:08', '2026-07-28 10:09:32'),
(178, 102, 143, 'served', NULL, 1, '2026-07-17 13:06:52', '2026-07-17 12:05:29'),
(179, 102, 137, 'served', NULL, 1, '2026-05-26 10:42:08', '2026-05-26 15:23:59'),
(180, 102, 103, 'served', NULL, 1, '2026-05-30 11:33:10', '2026-05-30 10:33:32'),
(181, 102, 134, 'served', NULL, 2, '2026-05-26 10:04:34', '2026-05-26 11:57:18'),
(182, 102, 105, 'served', NULL, 1, '2026-05-25 12:54:32', '2026-05-25 11:06:30'),
(183, 102, 104, 'served', NULL, 2, '2026-05-22 12:19:11', '2026-05-22 10:43:20'),
(184, 102, 115, 'served', NULL, 2, '2026-05-31 15:37:09', '2026-05-31 16:14:53'),
(185, 102, 107, 'served', NULL, 2, '2026-05-31 11:53:30', '2026-05-31 11:15:04'),
(186, 102, 133, 'served', NULL, 2, '2026-05-30 15:10:01', '2026-05-30 11:19:00'),
(187, 102, 141, 'served', NULL, 1, '2026-08-02 08:52:08', '2026-08-02 16:56:01'),
(188, 102, 140, 'served', NULL, 1, '2026-05-24 16:37:04', '2026-05-24 09:39:23'),
(189, 102, 122, 'served', NULL, 1, '2026-05-27 16:14:14', '2026-05-27 14:35:54'),
(190, 102, 128, 'served', NULL, 1, '2026-05-27 09:41:05', '2026-05-27 13:48:47'),
(191, 103, 115, 'served', NULL, 1, '2026-04-24 12:42:13', '2026-04-24 13:37:08'),
(192, 103, 102, 'served', NULL, 2, '2026-04-27 12:47:15', '2026-04-27 14:34:19'),
(193, 103, 109, 'served', NULL, 1, '2026-04-28 08:10:17', '2026-04-28 09:33:24'),
(194, 103, 152, 'served', NULL, 1, '2026-08-07 12:07:03', '2026-08-07 13:40:24'),
(195, 103, 158, 'served', NULL, 2, '2026-09-25 08:09:57', '2026-09-25 13:04:03'),
(196, 103, 139, 'served', NULL, 2, '2026-04-30 10:47:58', '2026-04-30 08:54:34'),
(197, 103, 134, 'served', NULL, 1, '2026-04-24 10:00:17', '2026-04-24 09:28:39'),
(198, 103, 159, 'served', NULL, 2, '2026-12-02 15:35:39', '2026-12-02 10:26:49'),
(199, 103, 103, 'served', NULL, 1, '2026-04-24 13:11:06', '2026-04-24 09:02:21'),
(200, 103, 135, 'served', NULL, 1, '2026-04-21 10:17:34', '2026-04-21 15:07:53'),
(201, 103, 118, 'approved', NULL, 2, '2026-04-28 11:42:27', '2026-04-28 10:15:15'),
(202, 103, 140, 'approved', NULL, 2, '2026-04-22 14:54:26', '2026-04-22 16:37:39'),
(203, 103, 130, 'approved', NULL, 1, '2026-04-30 11:44:48', '2026-04-30 08:48:33'),
(204, 103, 144, 'validated', NULL, 2, '2026-04-27 08:04:59', '2026-04-27 13:25:51'),
(205, 103, 110, 'validated', NULL, 2, '2026-04-22 08:23:58', '2026-04-22 10:17:29'),
(206, 104, 152, 'served', NULL, 2, '2026-08-07 10:59:44', '2026-08-07 12:21:39'),
(207, 104, 109, 'served', NULL, 1, '2026-03-26 14:53:21', '2026-03-26 13:08:11'),
(208, 104, 130, 'served', NULL, 1, '2026-03-26 13:56:22', '2026-03-26 14:56:30'),
(209, 104, 120, 'served', NULL, 1, '2026-03-25 16:01:16', '2026-03-25 09:23:27'),
(210, 104, 104, 'served', NULL, 2, '2026-03-26 09:48:11', '2026-03-26 16:25:14'),
(211, 104, 140, 'served', NULL, 2, '2026-03-28 12:42:07', '2026-03-28 16:35:12'),
(212, 104, 142, 'served', NULL, 1, '2026-03-28 09:51:21', '2026-03-28 08:55:28'),
(213, 104, 101, 'served', NULL, 2, '2026-03-28 15:42:21', '2026-03-28 13:03:55'),
(214, 104, 157, 'served', NULL, 1, '2026-03-29 16:11:31', '2026-03-29 08:33:17'),
(215, 104, 102, 'served', NULL, 2, '2026-03-26 13:28:11', '2026-03-26 16:21:50'),
(216, 104, 108, 'served', NULL, 1, '2026-03-22 10:32:10', '2026-03-22 10:21:07'),
(217, 104, 111, 'approved', NULL, 1, '2026-03-24 09:56:09', '2026-03-24 14:15:14'),
(218, 104, 121, 'approved', NULL, 1, '2026-03-23 15:29:32', '2026-03-23 09:02:31'),
(219, 104, 159, 'validated', NULL, 1, '2026-12-02 09:26:46', '2026-12-02 09:30:21'),
(220, 104, 136, 'identified', NULL, 2, '2026-03-23 12:08:47', '2026-03-23 10:41:51'),
(221, 104, 110, 'identified', NULL, 2, '2026-03-30 12:01:15', '2026-03-30 08:16:13'),
(222, 108, 120, 'served', NULL, 2, '2026-10-19 14:13:07', '2026-10-19 08:14:45'),
(223, 108, 122, 'served', NULL, 1, '2026-10-18 15:27:35', '2026-10-18 09:44:01'),
(224, 108, 101, 'served', NULL, 1, '2026-10-10 09:52:01', '2026-10-10 10:47:25'),
(225, 108, 110, 'served', NULL, 1, '2026-10-12 09:59:46', '2026-10-12 13:00:27'),
(226, 108, 141, 'served', NULL, 1, '2026-10-10 15:03:27', '2026-10-10 14:11:00'),
(227, 108, 146, 'served', NULL, 1, '2026-10-13 10:37:12', '2026-10-13 15:01:36'),
(228, 108, 140, 'served', NULL, 1, '2026-10-17 11:06:17', '2026-10-17 13:59:57'),
(229, 108, 147, 'served', NULL, 2, '2026-10-19 14:15:30', '2026-10-19 08:45:32'),
(230, 108, 158, 'served', NULL, 1, '2026-10-17 13:28:29', '2026-10-17 16:08:30'),
(231, 108, 116, 'served', NULL, 2, '2026-10-17 16:14:33', '2026-10-17 16:20:51'),
(232, 108, 135, 'served', NULL, 2, '2026-10-18 10:38:53', '2026-10-18 16:45:49'),
(233, 108, 105, 'served', NULL, 1, '2026-10-14 13:03:36', '2026-10-14 14:34:04'),
(234, 105, 105, 'validated', NULL, 1, '2026-12-06 10:36:18', '2026-12-06 14:39:02'),
(235, 105, 121, 'validated', NULL, 1, '2026-12-06 16:56:53', '2026-12-06 10:28:26'),
(236, 105, 115, 'validated', NULL, 2, '2026-12-06 12:57:39', '2026-12-06 09:10:06'),
(237, 105, 127, 'identified', NULL, 1, '2026-12-06 13:47:16', '2026-12-06 09:29:13'),
(238, 105, 110, 'identified', NULL, 1, '2026-12-06 11:03:09', '2026-12-06 09:12:25'),
(239, 105, 156, 'identified', NULL, 1, '2026-12-06 10:05:55', '2026-12-06 16:48:47');

-- --------------------------------------------------------

--
-- Table structure for table `program_unit_allocations`
--

CREATE TABLE `program_unit_allocations` (
  `id` int(11) NOT NULL,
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

INSERT INTO `program_unit_allocations` (`id`, `program_id`, `unit`, `allocated_amount`, `unit_value`, `distributed_amount`, `distributed_value`, `created_at`, `updated_at`) VALUES
(1, 1, 'bag', 100.00, 1500.00, 45.00, 61700.00, '2026-12-06 12:18:26', '2026-12-06 15:50:55'),
(2, 1, 'set', 20.00, 1200.00, 1.00, 1200.00, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(3, 107, 'bag', 40.00, 1400.00, 35.00, 49000.00, '2025-03-11 11:47:02', '2026-12-06 15:50:55'),
(4, 101, 'pack', 110.00, 150.00, 73.00, 10950.00, '2026-01-08 08:34:10', '2026-12-06 15:50:55'),
(5, 102, 'bag', 100.00, 1832.95, 88.00, 161300.00, '2026-05-14 15:57:32', '2026-12-06 15:50:55'),
(6, 103, 'head', 25.00, 5800.00, 16.00, 92800.00, '2026-04-07 13:19:18', '2026-12-06 15:50:55'),
(7, 104, 'unit', 7.00, 45000.00, 4.00, 180000.00, '2026-03-21 09:17:35', '2026-12-06 15:50:55'),
(8, 104, 'set', 12.00, 8000.00, 7.00, 56000.00, '2026-03-21 13:45:27', '2026-12-06 15:50:55'),
(9, 105, 'unit', 4.00, 85000.00, 0.00, 0.00, '2026-12-01 14:27:07', '2026-12-01 15:32:15'),
(10, 106, 'policy', 20.00, 600.00, 18.00, 10800.00, '2026-02-12 16:59:11', '2026-12-06 15:50:55'),
(11, 108, 'peso', 60000.00, 1.00, 52000.00, 52000.00, '2026-09-27 15:09:29', '2026-12-06 15:50:55');

-- --------------------------------------------------------

--
-- Table structure for table `sectors`
--

CREATE TABLE `sectors` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `sectors` (`id`, `name`, `code`, `category`, `description`, `icon`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Rice', 'RICE', 'crops', 'Rice production and cultivation sector', 'fas fa-leaf', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(2, 'Corn', 'CORN', 'crops', 'Corn production and cultivation sector', 'fas fa-corn', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(3, 'High-value Crops', 'HVC', 'crops', 'High-value crop production sector', 'fas fa-apple-alt', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(4, 'Sugarcane', 'SUGARCANE', 'crops', 'Sugarcane production and cultivation sector', 'fas fa-sugar-cane', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(5, 'Livestock', 'LIVESTOCK', 'livestock_poultry', 'Livestock production', 'fas fa-cow', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(6, 'Poultry', 'POULTRY', 'livestock_poultry', 'Poultry production', 'fas fa-feather-alt', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(7, 'Fisheries', 'FISHERIES', 'fisheries', 'Aquaculture and fisheries', 'fas fa-fish', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_key` varchar(60) NOT NULL,
  `setting_value` varchar(255) DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_key`, `setting_value`, `updated_by`, `updated_at`) VALUES
('approved_by', NULL, NULL, '2026-12-07 00:06:15'),
('approved_title', 'Municipal Agriculturist', NULL, '2026-12-07 00:06:15'),
('contact_no', NULL, NULL, '2026-12-07 00:06:15'),
('dry_season_label', 'Dry Season', 1, '2026-12-06 12:18:26'),
('email', NULL, NULL, '2026-12-07 00:06:15'),
('municipality', 'Pulupandan', 1, '2026-12-06 12:18:26'),
('office_name', 'Municipal Agriculture Office', 1, '2026-12-06 12:18:26'),
('prepared_by', NULL, NULL, '2026-12-07 00:06:15'),
('province', 'Negros Occidental', 1, '2026-12-06 12:18:26'),
('wet_season_label', 'Wet Season', 1, '2026-12-06 12:18:26');

-- --------------------------------------------------------

--
-- Table structure for table `trainings`
--

CREATE TABLE `trainings` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `trainings` (`id`, `title`, `activity_type`, `date_held`, `venue`, `barangay_id`, `topic`, `resource_person`, `remarks`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Rice Production and Palay Check Field School', 'training', '2026-11-29', 'Poblacion Barangay Hall', 1, 'Rice crop management and field monitoring', 'Pearl J. Teodoro', 'Season-long production practices and crop monitoring', 1, '2026-12-06 12:18:26', '2026-12-06 12:18:26', NULL),
(101, 'Palay Check System Training', 'training', '2026-01-28', 'Barangay Hall, Canjusa', 10, 'Rice crop management', 'Crop Technician', NULL, 1, '2026-01-14 14:38:10', '2026-01-14 10:44:42', NULL),
(102, 'Integrated Pest Management Seminar', 'seminar', '2026-02-18', 'Municipal Hall Session Room', 11, 'IPM for rice and corn', 'Crop Technician', NULL, 1, '2026-02-04 14:09:04', '2026-02-04 11:09:29', NULL),
(103, 'Swine and Goat Raising Best Practices', 'training', '2026-03-25', 'Barangay Hall, Palaka Norte', 15, 'Backyard livestock management', 'Municipal Agriculturist', NULL, 1, '2026-03-11 08:11:25', '2026-03-11 09:48:44', NULL),
(104, 'Organic Fertilizer Production Training', 'training', '2026-05-12', 'Barangay Hall, Utod', 20, 'Vermicomposting and bokashi', 'Crop Technician', NULL, 1, '2026-04-28 09:26:44', '2026-04-28 16:51:49', NULL),
(105, 'Fisherfolk Safety at Sea and Boat Maintenance', 'seminar', '2026-06-23', 'Culo Barangay Hall', 12, 'Sea safety and engine care', 'Municipal Agriculturist', NULL, 1, '2026-06-09 15:39:03', '2026-06-09 10:07:58', NULL),
(106, 'Sugarcane Ratoon Management Field Day', 'field_day', '2026-08-19', 'Tapong demonstration farm', 18, 'Ratoon management and fertilization', 'Crop Technician', NULL, 1, '2026-08-05 08:45:02', '2026-08-05 15:00:24', NULL),
(107, 'Technical Assistance: Rice Blast Control', 'technical_assistance', '2026-09-30', 'Barangay Hall, Mabini', 13, 'Blast identification and control', 'Crop Technician', NULL, 1, '2026-09-16 10:07:15', '2026-09-16 09:43:54', NULL),
(108, 'Post-Typhoon Recovery and Crop Insurance Orientation', 'seminar', '2026-11-17', 'Municipal Hall Session Room', 11, 'Recovery assistance and PCIC claims', 'Municipal Agriculturist', NULL, 1, '2026-11-03 13:29:32', '2026-11-03 16:00:13', NULL),
(109, 'Dry Season Vegetable Production Training', 'training', '2026-12-10', 'Barangay Hall, Patic', 17, 'Dry season vegetable production', 'Crop Technician', NULL, 1, '2026-11-26 11:47:58', '2026-11-26 14:30:32', NULL),
(110, 'Farmers and Fisherfolk Organization Strengthening Meeting', 'meeting', '2026-12-15', 'Municipal Hall Session Room', 11, 'Organization updates and planning', 'Municipal Agriculturist', NULL, 1, '2026-12-01 08:47:52', '2026-12-01 09:39:17', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `training_participants`
--

CREATE TABLE `training_participants` (
  `id` int(10) UNSIGNED NOT NULL,
  `training_id` int(10) UNSIGNED NOT NULL,
  `profile_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `training_participants`
--

INSERT INTO `training_participants` (`id`, `training_id`, `profile_id`, `created_at`) VALUES
(1, 1, 1, '2026-12-06 12:18:26'),
(2, 1, 3, '2026-12-06 12:18:26'),
(3, 101, 129, '2026-01-28 13:03:13'),
(4, 101, 116, '2026-01-28 08:56:05'),
(5, 101, 107, '2026-01-28 15:52:58'),
(6, 101, 140, '2026-01-28 15:12:29'),
(7, 101, 135, '2026-01-28 09:30:26'),
(8, 101, 125, '2026-01-28 15:07:32'),
(9, 101, 113, '2026-01-28 08:50:17'),
(10, 101, 139, '2026-01-28 09:44:48'),
(11, 101, 121, '2026-01-28 14:04:36'),
(12, 101, 123, '2026-01-28 16:54:26'),
(13, 101, 126, '2026-01-28 10:09:13'),
(14, 101, 137, '2026-01-28 11:08:13'),
(15, 101, 133, '2026-01-28 09:46:00'),
(16, 101, 105, '2026-01-28 14:27:45'),
(17, 101, 104, '2026-01-28 10:56:36'),
(18, 102, 110, '2026-02-18 11:10:20'),
(19, 102, 103, '2026-02-18 13:06:56'),
(20, 102, 119, '2026-02-18 14:55:15'),
(21, 102, 133, '2026-02-18 11:51:23'),
(22, 102, 146, '2026-02-18 09:19:07'),
(23, 102, 135, '2026-02-18 16:55:55'),
(24, 102, 127, '2026-02-18 15:09:19'),
(25, 102, 139, '2026-02-18 12:57:13'),
(26, 102, 126, '2026-02-18 14:28:44'),
(27, 103, 104, '2026-03-25 11:58:19'),
(28, 103, 131, '2026-03-25 14:37:42'),
(29, 103, 117, '2026-03-25 12:45:30'),
(30, 103, 126, '2026-03-25 10:59:06'),
(31, 103, 107, '2026-03-25 11:17:56'),
(32, 103, 119, '2026-03-25 12:59:25'),
(33, 103, 102, '2026-03-25 11:43:30'),
(34, 103, 118, '2026-03-25 11:33:40'),
(35, 103, 155, '2026-03-25 12:02:22'),
(36, 103, 140, '2026-03-25 15:21:24'),
(37, 103, 142, '2026-03-25 09:57:59'),
(38, 103, 139, '2026-03-25 13:15:09'),
(39, 103, 122, '2026-03-25 13:49:44'),
(40, 103, 115, '2026-03-25 11:01:52'),
(41, 103, 125, '2026-03-25 09:02:21'),
(42, 103, 101, '2026-03-25 12:14:06'),
(43, 103, 110, '2026-03-25 11:12:25'),
(44, 103, 127, '2026-03-25 16:16:49'),
(45, 104, 144, '2026-05-12 10:05:53'),
(46, 104, 127, '2026-05-12 16:21:37'),
(47, 104, 140, '2026-05-12 08:17:34'),
(48, 104, 115, '2026-05-12 13:56:40'),
(49, 104, 128, '2026-05-12 16:15:22'),
(50, 104, 156, '2026-05-12 16:42:28'),
(51, 104, 103, '2026-05-12 11:59:03'),
(52, 104, 110, '2026-05-12 11:33:29'),
(53, 104, 135, '2026-05-12 13:30:57'),
(54, 104, 105, '2026-05-12 15:20:32'),
(55, 104, 121, '2026-05-12 15:53:03'),
(56, 104, 125, '2026-05-12 08:57:26'),
(57, 104, 137, '2026-05-12 12:53:51'),
(58, 104, 131, '2026-05-12 11:14:00'),
(59, 104, 134, '2026-05-12 14:14:10'),
(60, 104, 139, '2026-05-12 08:48:14'),
(61, 105, 110, '2026-06-23 14:57:23'),
(62, 105, 111, '2026-06-23 11:23:20'),
(63, 105, 128, '2026-06-23 14:24:41'),
(64, 105, 120, '2026-06-23 13:58:41'),
(65, 105, 102, '2026-06-23 14:50:51'),
(66, 105, 109, '2026-06-23 09:29:49'),
(67, 105, 104, '2026-06-23 11:18:26'),
(68, 105, 108, '2026-06-23 13:27:56'),
(69, 105, 142, '2026-06-23 09:57:16'),
(70, 105, 140, '2026-06-23 08:54:52'),
(71, 105, 155, '2026-06-23 16:57:34'),
(72, 105, 136, '2026-06-23 08:35:56'),
(73, 105, 121, '2026-06-23 09:56:13'),
(74, 105, 101, '2026-06-23 11:54:23'),
(75, 105, 157, '2026-06-23 09:30:24'),
(76, 106, 110, '2026-08-19 09:51:43'),
(77, 106, 144, '2026-08-19 10:17:02'),
(78, 106, 154, '2026-08-19 08:44:15'),
(79, 106, 114, '2026-08-19 15:37:32'),
(80, 106, 129, '2026-08-19 11:37:22'),
(81, 106, 141, '2026-08-19 11:56:45'),
(82, 106, 118, '2026-08-19 15:29:35'),
(83, 106, 121, '2026-08-19 09:26:26'),
(84, 106, 131, '2026-08-19 15:47:13'),
(85, 106, 143, '2026-08-19 13:40:08'),
(86, 107, 146, '2026-09-30 14:33:46'),
(87, 107, 125, '2026-09-30 16:13:44'),
(88, 107, 110, '2026-09-30 14:22:15'),
(89, 107, 123, '2026-09-30 12:01:48'),
(90, 107, 122, '2026-09-30 13:16:18'),
(91, 107, 134, '2026-09-30 12:56:53'),
(92, 107, 140, '2026-09-30 15:37:00'),
(93, 107, 107, '2026-09-30 12:55:28'),
(94, 107, 150, '2026-09-30 14:54:45'),
(95, 107, 143, '2026-09-30 08:28:22'),
(96, 107, 103, '2026-09-30 11:00:53'),
(97, 107, 158, '2026-09-30 09:05:08'),
(98, 107, 135, '2026-09-30 13:47:38'),
(99, 107, 120, '2026-09-30 08:51:49'),
(100, 107, 131, '2026-09-30 15:49:53'),
(101, 108, 156, '2026-11-17 13:13:16'),
(102, 108, 136, '2026-11-17 16:26:10'),
(103, 108, 113, '2026-11-17 11:39:29'),
(104, 108, 135, '2026-11-17 15:32:53'),
(105, 108, 149, '2026-11-17 12:25:45'),
(106, 108, 133, '2026-11-17 10:18:28'),
(107, 108, 128, '2026-11-17 08:00:11'),
(108, 108, 148, '2026-11-17 12:40:01'),
(109, 108, 141, '2026-11-17 15:01:10'),
(110, 108, 131, '2026-11-17 14:10:24'),
(111, 108, 109, '2026-11-17 14:47:10'),
(112, 108, 155, '2026-11-17 14:26:51'),
(113, 108, 122, '2026-11-17 13:04:10'),
(114, 108, 129, '2026-11-17 15:01:54'),
(115, 108, 126, '2026-11-17 11:39:54'),
(116, 109, 123, '2026-12-06 08:37:21'),
(117, 109, 120, '2026-12-06 10:18:22'),
(118, 109, 139, '2026-12-06 11:06:46'),
(119, 109, 141, '2026-12-06 15:14:15'),
(120, 109, 121, '2026-12-06 13:39:19'),
(121, 109, 156, '2026-12-06 09:12:06'),
(122, 110, 135, '2026-12-06 11:32:38'),
(123, 110, 139, '2026-12-06 13:39:00'),
(124, 110, 110, '2026-12-06 14:37:27'),
(125, 110, 102, '2026-12-06 13:00:41'),
(126, 110, 137, '2026-12-06 08:30:12'),
(127, 110, 129, '2026-12-06 09:39:48');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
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

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `username`, `email`, `avatar`, `password_hash`, `password_status`, `deactivation_reason`, `deactivated_at`, `deactivated_by`, `role`, `sector`, `is_active`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'Pearl J. Teodoro', 'pearl.teodoro', 'pearl.teodoro@example.test', NULL, '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', NULL, NULL, NULL, 'agriculturist', 'all', 1, '2026-12-06 23:51:31', '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(2, 'Gerlie A. Gamboa', 'gerlie.gamboa', 'gerlie.gamboa@example.test', NULL, '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', NULL, NULL, NULL, 'technician', 'crops', 1, NULL, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(3, 'Federico V. Dela Cruz II', 'federico.delacruz', 'federico.delacruz@example.test', NULL, '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', NULL, NULL, NULL, 'technician', 'crops', 1, NULL, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(4, 'Mary Grace M. Miravalles', 'marygrace.miravalles', 'marygrace.miravalles@example.test', NULL, '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', NULL, NULL, NULL, 'technician', 'crops', 1, NULL, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(5, 'Gene Mae N. Sumagang', 'genemae.sumagang', 'genemae.sumagang@example.test', NULL, '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', NULL, NULL, NULL, 'technician', 'crops', 1, NULL, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(6, 'Michael Roy L. Reyes', 'michael.reyes', 'michael.reyes@example.test', NULL, '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', NULL, NULL, NULL, 'technician', 'livestock_poultry', 1, NULL, '2026-12-06 12:18:26', '2026-12-06 12:18:26'),
(7, 'Julie Brey L. G. Quijano', 'julie.quijano', 'julie.quijano@example.test', NULL, '$2y$10$WAYqrhAZEClsmMSn3ejbr.aHG4bNkA2bVbCwYm75iqNiIWPOWW.GS', 'active', NULL, NULL, NULL, 'technician', 'fisheries', 1, NULL, '2026-12-06 12:18:26', '2026-12-06 12:18:26');

-- --------------------------------------------------------

--
-- Table structure for table `user_audit`
--

CREATE TABLE `user_audit` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'User being audited (nullable for deleted users)',
  `action` enum('created','password_changed','sectors_assigned','sectors_removed','deactivated','reactivated') NOT NULL COMMENT 'Type of user lifecycle event',
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Previous values (nullable)' CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'New values (nullable)' CHECK (json_valid(`new_values`)),
  `actor_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'User who performed the action (nullable)',
  `reason` varchar(255) DEFAULT NULL COMMENT 'Reason for the action',
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT 'When this audit event was recorded'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Immutable audit trail of user lifecycle events';

-- --------------------------------------------------------

--
-- Table structure for table `user_sectors`
--

CREATE TABLE `user_sectors` (
  `id` int(10) UNSIGNED NOT NULL,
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

INSERT INTO `user_sectors` (`id`, `user_id`, `sector_id`, `assigned_by`, `assigned_at`, `removed_at`, `removal_reason`) VALUES
(1, 1, 1, 1, '2026-12-06 12:18:26', NULL, NULL),
(2, 1, 2, 1, '2026-12-06 12:18:26', NULL, NULL),
(3, 1, 3, 1, '2026-12-06 12:18:26', NULL, NULL),
(4, 1, 4, 1, '2026-12-06 12:18:26', NULL, NULL),
(5, 1, 5, 1, '2026-12-06 12:18:26', NULL, NULL),
(6, 1, 6, 1, '2026-12-06 12:18:26', NULL, NULL),
(7, 1, 7, 1, '2026-12-06 12:18:26', NULL, NULL),
(8, 3, 2, 1, '2026-12-06 12:18:26', NULL, NULL),
(9, 7, 7, 1, '2026-12-06 12:18:26', NULL, NULL),
(10, 4, 3, 1, '2026-12-06 12:18:26', NULL, NULL),
(11, 6, 5, 1, '2026-12-06 12:18:26', NULL, NULL),
(12, 2, 1, 1, '2026-12-06 12:18:26', NULL, NULL),
(13, 5, 4, 1, '2026-12-06 12:18:26', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assistance_records`
--
ALTER TABLE `assistance_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `assistance_no` (`assistance_no`),
  ADD KEY `idx_ar_beneficiary_type` (`program_beneficiary_id`,`assistance_type_id`,`date_distributed`),
  ADD KEY `idx_ar_date` (`date_distributed`),
  ADD KEY `idx_ar_flag` (`duplicate_flag`),
  ADD KEY `fk_ar_type` (`assistance_type_id`),
  ADD KEY `fk_ar_recorded_by` (`recorded_by`);

--
-- Indexes for table `assistance_types`
--
ALTER TABLE `assistance_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_record` (`table_name`,`record_id`),
  ADD KEY `idx_audit_user` (`user_id`);

--
-- Indexes for table `barangays`
--
ALTER TABLE `barangays`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `damage_reports`
--
ALTER TABLE `damage_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_dm_profile` (`profile_id`),
  ADD KEY `idx_dm_farm` (`farm_id`),
  ADD KEY `idx_dm_barangay` (`barangay_id`),
  ADD KEY `idx_dm_date` (`date_occurred`),
  ADD KEY `fk_dm_created_by` (`created_by`),
  ADD KEY `idx_dm_fishery_asset` (`fishery_asset_id`);

--
-- Indexes for table `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_eq_type` (`equipment_type`),
  ADD KEY `idx_eq_profile` (`profile_id`),
  ADD KEY `idx_eq_org` (`organization_id`),
  ADD KEY `idx_eq_barangay` (`barangay_id`),
  ADD KEY `fk_eq_created_by` (`created_by`);

--
-- Indexes for table `farming_profiles`
--
ALTER TABLE `farming_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rsbsa_no` (`rsbsa_no`),
  ADD KEY `idx_farming_status` (`status`),
  ADD KEY `idx_farming_profiles_barangay` (`farm_barangay_id`),
  ADD KEY `fk_farming_profiles_created_by` (`created_by`);

--
-- Indexes for table `farms`
--
ALTER TABLE `farms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_farm_profile` (`profile_id`),
  ADD KEY `idx_farm_barangay` (`barangay_id`),
  ADD KEY `idx_farm_commodity` (`commodity`),
  ADD KEY `fk_farm_created_by` (`created_by`);

--
-- Indexes for table `fishery_assets`
--
ALTER TABLE `fishery_assets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_fa_profile` (`profile_id`),
  ADD KEY `idx_fa_barangay` (`barangay_id`),
  ADD KEY `idx_fa_type` (`asset_type`),
  ADD KEY `fk_fa_created_by` (`created_by`);

--
-- Indexes for table `fishery_profiles`
--
ALTER TABLE `fishery_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rsbsa_no` (`rsbsa_no`),
  ADD UNIQUE KEY `fishr_no` (`fishr_no`),
  ADD KEY `idx_fishery_status` (`status`),
  ADD KEY `idx_fishery_profiles_barangay` (`fishery_barangay_id`),
  ADD KEY `fk_fishery_profiles_created_by` (`created_by`);

--
-- Indexes for table `id_sequences`
--
ALTER TABLE `id_sequences`
  ADD PRIMARY KEY (`prefix`,`year`);

--
-- Indexes for table `livestock_records`
--
ALTER TABLE `livestock_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ls_profile` (`profile_id`),
  ADD KEY `idx_ls_barangay` (`barangay_id`),
  ADD KEY `idx_ls_species` (`species`),
  ADD KEY `fk_ls_created_by` (`created_by`);

--
-- Indexes for table `notification_reads`
--
ALTER TABLE `notification_reads`
  ADD PRIMARY KEY (`user_id`,`notif_key`);

--
-- Indexes for table `organizations`
--
ALTER TABLE `organizations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_org_barangay` (`barangay_id`),
  ADD KEY `idx_org_type` (`org_type`),
  ADD KEY `fk_org_created_by` (`created_by`);

--
-- Indexes for table `organization_members`
--
ALTER TABLE `organization_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_org_member` (`organization_id`,`profile_id`),
  ADD KEY `idx_org_member_profile` (`profile_id`);

--
-- Indexes for table `production_records`
--
ALTER TABLE `production_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pr_profile` (`profile_id`),
  ADD KEY `idx_pr_farm` (`farm_id`),
  ADD KEY `idx_pr_barangay` (`barangay_id`),
  ADD KEY `idx_pr_period` (`period_month`,`period_half`),
  ADD KEY `idx_pr_commodity` (`commodity`),
  ADD KEY `fk_pr_created_by` (`created_by`);

--
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_profiles_name` (`last_name`,`first_name`,`birthdate`),
  ADD KEY `idx_profiles_name_key` (`name_key`),
  ADD KEY `idx_profiles_barangay` (`barangay_id`),
  ADD KEY `idx_profiles_status` (`status`),
  ADD KEY `fk_profiles_created_by` (`created_by`);

--
-- Indexes for table `programs`
--
ALTER TABLE `programs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `program_no` (`program_no`),
  ADD KEY `idx_programs_status` (`status`),
  ADD KEY `idx_programs_year` (`year`),
  ADD KEY `fk_programs_created_by` (`created_by`);

--
-- Indexes for table `program_beneficiaries`
--
ALTER TABLE `program_beneficiaries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_program_profile` (`program_id`,`profile_id`),
  ADD KEY `idx_pb_profile` (`profile_id`),
  ADD KEY `fk_pb_created_by` (`created_by`);

--
-- Indexes for table `program_unit_allocations`
--
ALTER TABLE `program_unit_allocations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_program_unit` (`program_id`,`unit`),
  ADD KEY `idx_program_id` (`program_id`);

--
-- Indexes for table `sectors`
--
ALTER TABLE `sectors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_name` (`name`),
  ADD KEY `idx_code` (`code`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_key`),
  ADD KEY `fk_settings_updated_by` (`updated_by`);

--
-- Indexes for table `trainings`
--
ALTER TABLE `trainings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tr_date` (`date_held`),
  ADD KEY `idx_tr_barangay` (`barangay_id`),
  ADD KEY `fk_tr_created_by` (`created_by`);

--
-- Indexes for table `training_participants`
--
ALTER TABLE `training_participants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_training_participant` (`training_id`,`profile_id`),
  ADD KEY `idx_tp_profile` (`profile_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_deactivated_by` (`deactivated_by`),
  ADD KEY `idx_users_email` (`email`),
  ADD KEY `idx_users_is_active` (`is_active`),
  ADD KEY `idx_users_deactivated_at` (`deactivated_at`),
  ADD KEY `idx_users_username` (`username`),
  ADD KEY `idx_users_created` (`created_at`);

--
-- Indexes for table `user_audit`
--
ALTER TABLE `user_audit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_user_action_date` (`user_id`,`action`,`created_at`),
  ADD KEY `fk_user_audit_actor` (`actor_id`);

--
-- Indexes for table `user_sectors`
--
ALTER TABLE `user_sectors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `idx_user_sector_active` (`user_id`,`sector_id`,`removed_at`),
  ADD KEY `idx_sector_id` (`sector_id`),
  ADD KEY `idx_assigned_at` (`assigned_at`),
  ADD KEY `idx_removed_at` (`removed_at`),
  ADD KEY `idx_assigned_by` (`assigned_by`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assistance_records`
--
ALTER TABLE `assistance_records`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=214;

--
-- AUTO_INCREMENT for table `assistance_types`
--
ALTER TABLE `assistance_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `barangays`
--
ALTER TABLE `barangays`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `damage_reports`
--
ALTER TABLE `damage_reports`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `equipment`
--
ALTER TABLE `equipment`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT for table `farms`
--
ALTER TABLE `farms`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=171;

--
-- AUTO_INCREMENT for table `fishery_assets`
--
ALTER TABLE `fishery_assets`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=135;

--
-- AUTO_INCREMENT for table `livestock_records`
--
ALTER TABLE `livestock_records`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT for table `organizations`
--
ALTER TABLE `organizations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `organization_members`
--
ALTER TABLE `organization_members`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `production_records`
--
ALTER TABLE `production_records`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=229;

--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT for table `programs`
--
ALTER TABLE `programs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT for table `program_beneficiaries`
--
ALTER TABLE `program_beneficiaries`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=240;

--
-- AUTO_INCREMENT for table `program_unit_allocations`
--
ALTER TABLE `program_unit_allocations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `sectors`
--
ALTER TABLE `sectors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `trainings`
--
ALTER TABLE `trainings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `training_participants`
--
ALTER TABLE `training_participants`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user_audit`
--
ALTER TABLE `user_audit`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_sectors`
--
ALTER TABLE `user_sectors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assistance_records`
--
ALTER TABLE `assistance_records`
  ADD CONSTRAINT `fk_ar_beneficiary` FOREIGN KEY (`program_beneficiary_id`) REFERENCES `program_beneficiaries` (`id`),
  ADD CONSTRAINT `fk_ar_recorded_by` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_ar_type` FOREIGN KEY (`assistance_type_id`) REFERENCES `assistance_types` (`id`);

--
-- Constraints for table `damage_reports`
--
ALTER TABLE `damage_reports`
  ADD CONSTRAINT `fk_dm_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_dm_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_dm_farm` FOREIGN KEY (`farm_id`) REFERENCES `farms` (`id`),
  ADD CONSTRAINT `fk_dm_fishery_asset` FOREIGN KEY (`fishery_asset_id`) REFERENCES `fishery_assets` (`id`),
  ADD CONSTRAINT `fk_dm_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`);

--
-- Constraints for table `equipment`
--
ALTER TABLE `equipment`
  ADD CONSTRAINT `fk_eq_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_eq_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_eq_org` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  ADD CONSTRAINT `fk_eq_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`);

--
-- Constraints for table `farming_profiles`
--
ALTER TABLE `farming_profiles`
  ADD CONSTRAINT `fk_farming_profiles_barangay` FOREIGN KEY (`farm_barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_farming_profiles_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_farming_profiles_profile` FOREIGN KEY (`id`) REFERENCES `profiles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `farms`
--
ALTER TABLE `farms`
  ADD CONSTRAINT `fk_farm_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_farm_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_farm_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`);

--
-- Constraints for table `fishery_assets`
--
ALTER TABLE `fishery_assets`
  ADD CONSTRAINT `fk_fa_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_fa_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_fa_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`);

--
-- Constraints for table `fishery_profiles`
--
ALTER TABLE `fishery_profiles`
  ADD CONSTRAINT `fk_fishery_profiles_barangay` FOREIGN KEY (`fishery_barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_fishery_profiles_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_fishery_profiles_profile` FOREIGN KEY (`id`) REFERENCES `profiles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `livestock_records`
--
ALTER TABLE `livestock_records`
  ADD CONSTRAINT `fk_ls_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_ls_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_ls_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`);

--
-- Constraints for table `notification_reads`
--
ALTER TABLE `notification_reads`
  ADD CONSTRAINT `fk_nr_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `organizations`
--
ALTER TABLE `organizations`
  ADD CONSTRAINT `fk_org_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_org_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `organization_members`
--
ALTER TABLE `organization_members`
  ADD CONSTRAINT `fk_orgmem_org` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_orgmem_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `production_records`
--
ALTER TABLE `production_records`
  ADD CONSTRAINT `fk_pr_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_pr_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_pr_farm` FOREIGN KEY (`farm_id`) REFERENCES `farms` (`id`),
  ADD CONSTRAINT `fk_pr_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`);

--
-- Constraints for table `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `fk_profiles_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_profiles_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `programs`
--
ALTER TABLE `programs`
  ADD CONSTRAINT `fk_programs_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `program_beneficiaries`
--
ALTER TABLE `program_beneficiaries`
  ADD CONSTRAINT `fk_pb_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_pb_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`),
  ADD CONSTRAINT `fk_pb_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`);

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `fk_settings_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `trainings`
--
ALTER TABLE `trainings`
  ADD CONSTRAINT `fk_tr_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`),
  ADD CONSTRAINT `fk_tr_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `training_participants`
--
ALTER TABLE `training_participants`
  ADD CONSTRAINT `fk_tp_profile` FOREIGN KEY (`profile_id`) REFERENCES `profiles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tp_training` FOREIGN KEY (`training_id`) REFERENCES `trainings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_deactivated_by` FOREIGN KEY (`deactivated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `user_audit`
--
ALTER TABLE `user_audit`
  ADD CONSTRAINT `fk_user_audit_actor` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_user_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_sectors`
--
ALTER TABLE `user_sectors`
  ADD CONSTRAINT `fk_user_sectors_assigned_by` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user_sectors_sector` FOREIGN KEY (`sector_id`) REFERENCES `sectors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user_sectors_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
