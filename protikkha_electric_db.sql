-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping structure for table protikkha_electric_db.audit_logs
DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE IF NOT EXISTS `audit_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `old_values` longtext COLLATE utf8mb4_unicode_ci,
  `new_values` longtext COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `audit_logs_entity_type_entity_id_idx` (`entity_type`,`entity_id`),
  KEY `audit_logs_user_id_idx` (`user_id`),
  KEY `audit_logs_action_idx` (`action`),
  CONSTRAINT `audit_logs_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.audit_logs: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.brands
DROP TABLE IF EXISTS `brands`;
CREATE TABLE IF NOT EXISTS `brands` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `brands_user_id_foreign` (`user_id`),
  CONSTRAINT `brands_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.brands: ~32 rows (approximately)
INSERT INTO `brands` (`id`, `name`, `logo`, `status`, `user_id`, `created_at`, `updated_at`) VALUES
	(19, 'BRB Cable Industries', NULL, 'active', 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(20, 'Super Star Group', NULL, 'active', 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(21, 'Schneider Electric', NULL, 'active', 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(22, 'BBS Cables', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(23, 'Paradise Cables', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(24, 'National Polymer', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(25, 'Gazi Pipes', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(26, 'General Electric', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(27, 'Click', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(28, 'Transtec Lighting', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(29, 'Philips', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(30, 'ABB', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(31, 'Chint Global', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(32, 'Omron', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(33, 'Pedrollo', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(34, 'BRB Fans', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(35, 'Amber Capacitors', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(36, 'Bosch', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(37, 'Makita', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(38, 'Riland', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(39, 'Crown Fasteners', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(40, 'Star Screws', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(41, 'BICC Components', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(42, 'BRB Earthing', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(43, 'Walton', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(44, 'Prolink', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(45, 'Luminous', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(46, 'Uni-T', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(47, 'Knipex', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(48, 'Gazi', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(49, 'SKF', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(50, 'Esab', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56');

-- Dumping structure for table protikkha_electric_db.business_units
DROP TABLE IF EXISTS `business_units`;
CREATE TABLE IF NOT EXISTS `business_units` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `business_units_code_key` (`code`),
  KEY `business_units_user_id_idx` (`user_id`),
  CONSTRAINT `business_units_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.business_units: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.cable_drums
DROP TABLE IF EXISTS `cable_drums`;
CREATE TABLE IF NOT EXISTS `cable_drums` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `drum_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `supplier_id` bigint unsigned DEFAULT NULL,
  `customer_id` bigint unsigned DEFAULT NULL,
  `drum_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Wooden Drum 1000m',
  `deposit_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `refund_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IN_STOCK',
  `issue_date` date DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `order_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cable_drums_drum_code_key` (`drum_code`),
  KEY `cable_drums_drum_code_idx` (`drum_code`),
  KEY `cable_drums_status_idx` (`status`),
  KEY `cable_drums_user_id_idx` (`user_id`),
  KEY `cable_drums_customer_id_idx` (`customer_id`),
  KEY `cable_drums_supplier_id_idx` (`supplier_id`),
  KEY `cable_drums_product_id_fkey` (`product_id`),
  CONSTRAINT `cable_drums_customer_id_fkey` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `cable_drums_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `cable_drums_supplier_id_fkey` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `cable_drums_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.cable_drums: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.cache
DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.cache: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.cache_locks
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.cache_locks: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.cancelled_tiles
DROP TABLE IF EXISTS `cancelled_tiles`;
CREATE TABLE IF NOT EXISTS `cancelled_tiles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `order_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint unsigned DEFAULT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_mobile` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `items_data` json NOT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total_items` decimal(10,2) NOT NULL DEFAULT '0.00',
  `reason` text COLLATE utf8mb4_unicode_ci,
  `cancelled_by` bigint unsigned DEFAULT NULL,
  `cancelled_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `cancelled_tiles_order_id_idx` (`order_id`),
  KEY `cancelled_tiles_created_at_idx` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.cancelled_tiles: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.categories
DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `img_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `categories_user_id_foreign` (`user_id`),
  CONSTRAINT `categories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.categories: ~14 rows (approximately)
INSERT INTO `categories` (`id`, `category_name`, `img_url`, `status`, `user_id`, `created_at`, `updated_at`) VALUES
	(19, 'Wires & Cables', NULL, 'active', 1, '2026-10-28 05:27:58', '2026-10-28 05:27:58'),
	(20, 'Switches & Sockets', NULL, 'active', 1, '2026-10-28 05:27:58', '2026-10-28 05:27:58'),
	(21, 'Circuit Breakers & Protection', NULL, 'active', 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(22, 'Pipes, Conduits & Fittings', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(23, 'Lighting & Luminaires', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(24, 'Contactors, Relays & Automation', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(25, 'Motors, Pumps & Fans', NULL, 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(26, 'Power Tools, Machinery & Welding', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(27, 'Nuts, Bolts, Screws & Fasteners', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(28, 'Cable Lugs, Glands & Earthing', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(29, 'Transformers, UPS & Solar', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(30, 'Testing Instruments & Tools', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(31, 'Plumbing & Industrial Supplies', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(32, 'Consumables & Replacement Parts', NULL, 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56');

-- Dumping structure for table protikkha_electric_db.challans
DROP TABLE IF EXISTS `challans`;
CREATE TABLE IF NOT EXISTS `challans` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `challan_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `challan_date` date NOT NULL DEFAULT (curdate()),
  `delivery_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `driver_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `driver_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vehicle_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DELIVERED',
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `challans_challan_no_unique` (`challan_no`),
  UNIQUE KEY `challans_order_id_unique` (`order_id`),
  KEY `challans_customer_id_foreign` (`customer_id`),
  KEY `challans_user_id_foreign` (`user_id`),
  CONSTRAINT `challans_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `challans_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `challans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.challans: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.challan_items
DROP TABLE IF EXISTS `challan_items`;
CREATE TABLE IF NOT EXISTS `challan_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `challan_id` bigint unsigned NOT NULL,
  `order_detail_id` bigint unsigned DEFAULT NULL,
  `product_id` bigint unsigned NOT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `unit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `challan_items_challan_id_foreign` (`challan_id`),
  KEY `challan_items_order_detail_id_foreign` (`order_detail_id`),
  KEY `challan_items_product_id_foreign` (`product_id`),
  CONSTRAINT `challan_items_challan_id_foreign` FOREIGN KEY (`challan_id`) REFERENCES `challans` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `challan_items_order_detail_id_foreign` FOREIGN KEY (`order_detail_id`) REFERENCES `order_details` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `challan_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.challan_items: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.contractors
DROP TABLE IF EXISTS `contractors`;
CREATE TABLE IF NOT EXISTS `contractors` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `contractor_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `specialization` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `commission_percent` decimal(5,2) NOT NULL DEFAULT '5.00',
  `total_commission_earned` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_commission_paid` decimal(15,2) NOT NULL DEFAULT '0.00',
  `balance_payable` decimal(15,2) NOT NULL DEFAULT '0.00',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `contractors_contractor_code_key` (`contractor_code`),
  KEY `contractors_contractor_code_idx` (`contractor_code`),
  KEY `contractors_mobile_idx` (`mobile`),
  KEY `contractors_status_idx` (`status`),
  KEY `contractors_user_id_idx` (`user_id`),
  CONSTRAINT `contractors_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.contractors: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.contractor_commissions
DROP TABLE IF EXISTS `contractor_commissions`;
CREATE TABLE IF NOT EXISTS `contractor_commissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `commission_no` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contractor_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `quotation_id` bigint unsigned DEFAULT NULL,
  `invoice_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `commission_basis` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NET_SALES',
  `sale_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `commission_percent` decimal(5,2) NOT NULL DEFAULT '0.00',
  `commission_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `paid_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `contractor_commissions_commission_no_key` (`commission_no`),
  KEY `contractor_commissions_contractor_id_idx` (`contractor_id`),
  KEY `contractor_commissions_status_idx` (`status`),
  KEY `contractor_commissions_user_id_idx` (`user_id`),
  CONSTRAINT `contractor_commissions_contractor_id_fkey` FOREIGN KEY (`contractor_id`) REFERENCES `contractors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `contractor_commissions_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.contractor_commissions: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.customers
DROP TABLE IF EXISTS `customers`;
CREATE TABLE IF NOT EXISTS `customers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_details` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `img_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nid` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `previous_due_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `district_id` bigint unsigned DEFAULT NULL,
  `upazila_id` bigint unsigned DEFAULT NULL,
  `thana_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `location_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `customers_district_id_foreign` (`district_id`),
  KEY `customers_location_id_foreign` (`location_id`),
  KEY `customers_thana_id_foreign` (`thana_id`),
  KEY `customers_upazila_id_foreign` (`upazila_id`),
  KEY `customers_user_id_foreign` (`user_id`),
  CONSTRAINT `customers_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `customers_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `customers_thana_id_foreign` FOREIGN KEY (`thana_id`) REFERENCES `thanas` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `customers_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `customers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.customers: ~2 rows (approximately)
INSERT INTO `customers` (`id`, `customer_id`, `customer_name`, `address_details`, `date`, `mobile`, `email`, `img_url`, `nid`, `previous_due_amount`, `district_id`, `upazila_id`, `thana_id`, `user_id`, `created_at`, `updated_at`, `location_id`) VALUES
	(9, 'CUST-1001', 'Al-Amin Electrical Works', 'Gulshan-1, Dhaka', NULL, '01911223344', 'alamin@contractor.com', NULL, NULL, '0', NULL, NULL, NULL, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59', NULL),
	(10, 'CUST-1002', 'Master Electrician Rafiq', 'Mirpur-10, Dhaka', NULL, '01611223344', 'rafiq@electrician.com', NULL, NULL, '0', NULL, NULL, NULL, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59', NULL);

-- Dumping structure for table protikkha_electric_db.customer_payment_details
DROP TABLE IF EXISTS `customer_payment_details`;
CREATE TABLE IF NOT EXISTS `customer_payment_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `paid_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `due_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `previous_due_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `due_collection_date` date DEFAULT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `customer_payment_details_customer_id_foreign` (`customer_id`),
  KEY `customer_payment_details_user_id_foreign` (`user_id`),
  CONSTRAINT `customer_payment_details_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `customer_payment_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.customer_payment_details: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.districts
DROP TABLE IF EXISTS `districts`;
CREATE TABLE IF NOT EXISTS `districts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `district_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `districts_user_id_foreign` (`user_id`),
  CONSTRAINT `districts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.districts: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.egg_collections
DROP TABLE IF EXISTS `egg_collections`;
CREATE TABLE IF NOT EXISTS `egg_collections` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `collection_no` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `flock_id` bigint unsigned NOT NULL,
  `collection_date` date NOT NULL DEFAULT (curdate()),
  `total_collected` int NOT NULL DEFAULT '0',
  `rejected_breakage` int NOT NULL DEFAULT '0',
  `accepted_quantity` int NOT NULL DEFAULT '0',
  `allocated_expenses` decimal(15,2) NOT NULL DEFAULT '0.00',
  `cost_per_accepted_egg` decimal(10,4) NOT NULL DEFAULT '0.0000',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'COMPLETED',
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `egg_collections_collection_no_key` (`collection_no`),
  KEY `egg_collections_flock_id_idx` (`flock_id`),
  KEY `egg_collections_collection_date_idx` (`collection_date`),
  KEY `egg_collections_user_id_idx` (`user_id`),
  CONSTRAINT `egg_collections_flock_id_fkey` FOREIGN KEY (`flock_id`) REFERENCES `poultry_flocks` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `egg_collections_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.egg_collections: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.egg_collection_grades
DROP TABLE IF EXISTS `egg_collection_grades`;
CREATE TABLE IF NOT EXISTS `egg_collection_grades` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `collection_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `grade_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity_pieces` int NOT NULL DEFAULT '0',
  `tray_capacity` int NOT NULL DEFAULT '30',
  `trays_equivalent` decimal(10,2) NOT NULL DEFAULT '0.00',
  `unit_cost` decimal(10,4) NOT NULL DEFAULT '0.0000',
  `total_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `egg_collection_grades_collection_id_idx` (`collection_id`),
  KEY `egg_collection_grades_product_id_idx` (`product_id`),
  KEY `egg_collection_grades_grade_name_idx` (`grade_name`),
  CONSTRAINT `egg_collection_grades_collection_id_fkey` FOREIGN KEY (`collection_id`) REFERENCES `egg_collections` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `egg_collection_grades_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.egg_collection_grades: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.egg_regradings
DROP TABLE IF EXISTS `egg_regradings`;
CREATE TABLE IF NOT EXISTS `egg_regradings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `regrade_no` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_product_id` bigint unsigned NOT NULL,
  `destination_product_id` bigint unsigned NOT NULL,
  `quantity_pieces` int NOT NULL DEFAULT '0',
  `date` date NOT NULL DEFAULT (curdate()),
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `egg_regradings_regrade_no_key` (`regrade_no`),
  KEY `egg_regradings_source_product_id_idx` (`source_product_id`),
  KEY `egg_regradings_destination_product_id_idx` (`destination_product_id`),
  KEY `egg_regradings_user_id_idx` (`user_id`),
  CONSTRAINT `egg_regradings_destination_product_id_fkey` FOREIGN KEY (`destination_product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `egg_regradings_source_product_id_fkey` FOREIGN KEY (`source_product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `egg_regradings_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.egg_regradings: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.electrical_specifications
DROP TABLE IF EXISTS `electrical_specifications`;
CREATE TABLE IF NOT EXISTS `electrical_specifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `spec_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GENERAL',
  `conductor_material` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cable_size` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `core_count` int DEFAULT '1',
  `voltage_grade` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_rating` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pole_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `breaking_capacity` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tripping_curve` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gang_module` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `conduit_diameter` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wattage` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_temperature` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `warranty_months` int DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `electrical_specifications_product_id_key` (`product_id`),
  KEY `electrical_specifications_spec_type_idx` (`spec_type`),
  KEY `electrical_specifications_cable_size_idx` (`cable_size`),
  KEY `electrical_specifications_current_rating_idx` (`current_rating`),
  CONSTRAINT `electrical_specifications_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.electrical_specifications: ~45 rows (approximately)
INSERT INTO `electrical_specifications` (`id`, `product_id`, `spec_type`, `conductor_material`, `cable_size`, `core_count`, `voltage_grade`, `current_rating`, `pole_type`, `breaking_capacity`, `tripping_curve`, `gang_module`, `conduit_diameter`, `wattage`, `color_temperature`, `warranty_months`, `created_at`, `updated_at`) VALUES
	(19, 19, 'CABLE', 'COPPER', '1.5 RM', 1, '450/750V', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(20, 20, 'SWITCH', NULL, NULL, 1, '250V', '10A', NULL, NULL, NULL, '1-Gang', NULL, NULL, NULL, 24, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(21, 21, 'BREAKER', NULL, NULL, 1, NULL, '16A', 'SP (1-Pole)', '6kA', 'C-Curve', NULL, NULL, NULL, NULL, 36, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(22, 22, 'CABLE', 'Copper', '1.5 RM', 1, '450/750V', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(23, 23, 'CABLE', 'Copper', '2.5 RM', 1, '450/750V', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(24, 24, 'CABLE', 'Copper', '4.0 RM', 3, '600/1000V', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(25, 25, 'CONDUIT', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '20mm', NULL, NULL, 36, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(26, 26, 'CONDUIT', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '25mm', NULL, NULL, 36, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(27, 27, 'CONDUIT', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '20mm', NULL, NULL, 24, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(28, 28, 'SWITCH', NULL, NULL, 1, NULL, '10A', NULL, NULL, NULL, '1-Gang', NULL, NULL, NULL, 60, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(29, 29, 'SWITCH', NULL, NULL, 1, NULL, '10A', NULL, NULL, NULL, '2-Gang', NULL, NULL, NULL, 60, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(30, 30, 'SWITCH', NULL, NULL, 1, NULL, '16A', NULL, NULL, NULL, 'Socket', NULL, NULL, NULL, 36, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(31, 31, 'LIGHTING', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '9W', 'Daylight 6500K', 24, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(32, 32, 'LIGHTING', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '18W', 'Warm White 3000K', 24, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(33, 33, 'LIGHTING', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '50W', 'Daylight 6500K', 36, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(34, 34, 'BREAKER', NULL, NULL, 1, NULL, '16A', '1P', '6kA', 'C', NULL, NULL, NULL, NULL, 36, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(35, 35, 'BREAKER', NULL, NULL, 1, NULL, '32A', '2P', '6kA', 'C', NULL, NULL, NULL, NULL, 36, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(36, 36, 'BREAKER', NULL, NULL, 1, NULL, '40A', '4P', '10kA', 'C', NULL, NULL, NULL, NULL, 36, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(37, 37, 'GENERAL', NULL, NULL, 1, '220V AC', '25A', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(38, 38, 'GENERAL', NULL, NULL, 1, NULL, '18A', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(39, 39, 'GENERAL', NULL, NULL, 1, '220VAC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(40, 40, 'GENERAL', NULL, NULL, 1, '220V', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(41, 41, 'GENERAL', NULL, NULL, 1, '220V', NULL, NULL, NULL, NULL, NULL, NULL, '75W', NULL, 36, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(42, 42, 'ACCESSORY', NULL, NULL, 1, '450V AC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(43, 43, 'GENERAL', NULL, NULL, 1, '220V', NULL, NULL, NULL, NULL, NULL, NULL, '750W', NULL, 12, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(44, 44, 'GENERAL', NULL, NULL, 1, '220V', NULL, NULL, NULL, NULL, NULL, NULL, '780W', NULL, 12, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(45, 45, 'GENERAL', NULL, NULL, 1, '220V', '200A', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(46, 46, 'ACCESSORY', 'Galvanized Steel', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(47, 47, 'ACCESSORY', 'Carbon Steel', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(48, 48, 'ACCESSORY', 'Hardened Steel', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(49, 49, 'ACCESSORY', 'Copper', '70 RM', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(50, 50, 'ACCESSORY', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '21mm', NULL, NULL, 24, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(51, 51, 'ACCESSORY', 'Copper', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '16mm (5/8")', NULL, NULL, 120, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(52, 52, 'GENERAL', NULL, NULL, 1, '140V-260V', NULL, NULL, NULL, NULL, NULL, NULL, '1200VA', NULL, 36, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(53, 53, 'GENERAL', NULL, NULL, 1, '220V', NULL, NULL, NULL, NULL, NULL, NULL, '360W / 650VA', NULL, 24, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(54, 54, 'GENERAL', NULL, NULL, 1, '12V DC to 220V AC', NULL, NULL, NULL, NULL, NULL, NULL, '900VA / 756W', NULL, 24, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(55, 55, 'GENERAL', NULL, NULL, 1, '600V CAT II', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(56, 56, 'GENERAL', NULL, NULL, 1, '600V', '600A AC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(57, 57, 'ACCESSORY', NULL, NULL, 1, '1000V Insulated', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(58, 58, 'ACCESSORY', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '1.0 Inch', NULL, NULL, 24, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(59, 59, 'ACCESSORY', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(60, 60, 'GENERAL', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(61, 61, 'ACCESSORY', NULL, NULL, 1, '600V', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(62, 62, 'ACCESSORY', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(63, 63, 'ACCESSORY', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-10-29 00:51:56', '2026-10-29 00:51:56');

-- Dumping structure for table protikkha_electric_db.expenses
DROP TABLE IF EXISTS `expenses`;
CREATE TABLE IF NOT EXISTS `expenses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `expense_type_id` bigint unsigned NOT NULL,
  `staff_id` bigint unsigned DEFAULT NULL,
  `expense_amount` decimal(10,2) NOT NULL,
  `expense_details` longtext COLLATE utf8mb4_unicode_ci,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `expenses_expense_type_id_foreign` (`expense_type_id`),
  KEY `expenses_staff_id_foreign` (`staff_id`),
  KEY `expenses_user_id_foreign` (`user_id`),
  CONSTRAINT `expenses_expense_type_id_foreign` FOREIGN KEY (`expense_type_id`) REFERENCES `expense_types` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `expenses_staff_id_foreign` FOREIGN KEY (`staff_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `expenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.expenses: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.expense_types
DROP TABLE IF EXISTS `expense_types`;
CREATE TABLE IF NOT EXISTS `expense_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `expense_types_user_id_foreign` (`user_id`),
  CONSTRAINT `expense_types_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.expense_types: ~2 rows (approximately)
INSERT INTO `expense_types` (`id`, `type_name`, `status`, `user_id`, `created_at`, `updated_at`) VALUES
	(9, 'Shop Rent & Electricity', 'active', 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(10, 'Staff Salary & Allowances', 'active', 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59');

-- Dumping structure for table protikkha_electric_db.failed_jobs
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.feed_products
DROP TABLE IF EXISTS `feed_products`;
CREATE TABLE IF NOT EXISTS `feed_products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `feed_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bag_weight_kg` decimal(8,2) NOT NULL DEFAULT '50.00',
  `manufacturer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `protein_percent` decimal(5,2) DEFAULT NULL,
  `batch_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `feed_products_product_id_key` (`product_id`),
  KEY `feed_products_user_id_idx` (`user_id`),
  KEY `feed_products_target_type_idx` (`target_type`),
  CONSTRAINT `feed_products_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `feed_products_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.feed_products: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.financial_accounts
DROP TABLE IF EXISTS `financial_accounts`;
CREATE TABLE IF NOT EXISTS `financial_accounts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `account_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `branch_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `balance` decimal(15,2) NOT NULL DEFAULT '0.00',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `financial_accounts_user_id_idx` (`user_id`),
  KEY `financial_accounts_account_type_idx` (`account_type`),
  CONSTRAINT `financial_accounts_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.financial_accounts: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.financial_transactions
DROP TABLE IF EXISTS `financial_transactions`;
CREATE TABLE IF NOT EXISTS `financial_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `account_id` bigint unsigned NOT NULL,
  `business_unit_id` bigint unsigned DEFAULT NULL,
  `transaction_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `reference_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned DEFAULT NULL,
  `reference_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `balance_after` decimal(15,2) NOT NULL,
  `date` date NOT NULL DEFAULT (curdate()),
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `financial_transactions_account_id_idx` (`account_id`),
  KEY `financial_transactions_business_unit_id_idx` (`business_unit_id`),
  KEY `financial_transactions_reference_type_reference_id_idx` (`reference_type`,`reference_id`),
  KEY `financial_transactions_user_id_idx` (`user_id`),
  CONSTRAINT `financial_transactions_account_id_fkey` FOREIGN KEY (`account_id`) REFERENCES `financial_accounts` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `financial_transactions_business_unit_id_fkey` FOREIGN KEY (`business_unit_id`) REFERENCES `business_units` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `financial_transactions_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.financial_transactions: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.fish_batches
DROP TABLE IF EXISTS `fish_batches`;
CREATE TABLE IF NOT EXISTS `fish_batches` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `batch_no` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pond_id` bigint unsigned NOT NULL,
  `species_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `stocking_date` date NOT NULL DEFAULT (curdate()),
  `fingerling_count` int NOT NULL DEFAULT '0',
  `fingerling_unit_cost` decimal(10,2) NOT NULL DEFAULT '0.00',
  `fingerling_total_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_mortality_count` int NOT NULL DEFAULT '0',
  `current_fish_count` int NOT NULL DEFAULT '0',
  `latest_avg_weight_g` decimal(10,2) NOT NULL DEFAULT '0.00',
  `estimated_biomass_kg` decimal(15,3) NOT NULL DEFAULT '0.000',
  `accumulated_feed_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `accumulated_other_expenses` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_harvested_count` int NOT NULL DEFAULT '0',
  `total_harvested_kg` decimal(15,3) NOT NULL DEFAULT '0.000',
  `total_harvested_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fish_batches_batch_no_key` (`batch_no`),
  KEY `fish_batches_pond_id_idx` (`pond_id`),
  KEY `fish_batches_species_id_idx` (`species_id`),
  KEY `fish_batches_product_id_idx` (`product_id`),
  KEY `fish_batches_status_idx` (`status`),
  KEY `fish_batches_user_id_idx` (`user_id`),
  CONSTRAINT `fish_batches_pond_id_fkey` FOREIGN KEY (`pond_id`) REFERENCES `fish_ponds` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fish_batches_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fish_batches_species_id_fkey` FOREIGN KEY (`species_id`) REFERENCES `fish_species` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fish_batches_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.fish_batches: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.fish_harvests
DROP TABLE IF EXISTS `fish_harvests`;
CREATE TABLE IF NOT EXISTS `fish_harvests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `harvest_no` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `harvest_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PARTIAL',
  `fish_count` int NOT NULL DEFAULT '0',
  `total_weight_kg` decimal(15,3) NOT NULL DEFAULT '0.000',
  `avg_weight_kg` decimal(8,3) NOT NULL DEFAULT '0.000',
  `cost_allocated` decimal(15,2) NOT NULL DEFAULT '0.00',
  `cost_per_kg` decimal(10,2) NOT NULL DEFAULT '0.00',
  `date` date NOT NULL DEFAULT (curdate()),
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fish_harvests_harvest_no_key` (`harvest_no`),
  KEY `fish_harvests_batch_id_idx` (`batch_id`),
  KEY `fish_harvests_product_id_idx` (`product_id`),
  KEY `fish_harvests_date_idx` (`date`),
  KEY `fish_harvests_user_id_idx` (`user_id`),
  CONSTRAINT `fish_harvests_batch_id_fkey` FOREIGN KEY (`batch_id`) REFERENCES `fish_batches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fish_harvests_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fish_harvests_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.fish_harvests: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.fish_mortalities
DROP TABLE IF EXISTS `fish_mortalities`;
CREATE TABLE IF NOT EXISTS `fish_mortalities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `batch_id` bigint unsigned NOT NULL,
  `mortality_count` int NOT NULL DEFAULT '0',
  `date` date NOT NULL DEFAULT (curdate()),
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fish_mortalities_batch_id_idx` (`batch_id`),
  KEY `fish_mortalities_date_idx` (`date`),
  KEY `fish_mortalities_user_id_idx` (`user_id`),
  CONSTRAINT `fish_mortalities_batch_id_fkey` FOREIGN KEY (`batch_id`) REFERENCES `fish_batches` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fish_mortalities_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.fish_mortalities: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.fish_ponds
DROP TABLE IF EXISTS `fish_ponds`;
CREATE TABLE IF NOT EXISTS `fish_ponds` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pond_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pond_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `area_decimal` decimal(8,2) NOT NULL DEFAULT '0.00',
  `water_depth_feet` decimal(5,2) NOT NULL DEFAULT '5.00',
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fish_ponds_pond_code_key` (`pond_code`),
  KEY `fish_ponds_user_id_idx` (`user_id`),
  KEY `fish_ponds_status_idx` (`status`),
  CONSTRAINT `fish_ponds_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.fish_ponds: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.fish_samplings
DROP TABLE IF EXISTS `fish_samplings`;
CREATE TABLE IF NOT EXISTS `fish_samplings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `batch_id` bigint unsigned NOT NULL,
  `sample_date` date NOT NULL DEFAULT (curdate()),
  `sample_count` int NOT NULL DEFAULT '0',
  `sample_weight_kg` decimal(10,3) NOT NULL DEFAULT '0.000',
  `avg_weight_g` decimal(10,2) NOT NULL DEFAULT '0.00',
  `estimated_biomass_kg` decimal(15,3) NOT NULL DEFAULT '0.000',
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fish_samplings_batch_id_idx` (`batch_id`),
  KEY `fish_samplings_sample_date_idx` (`sample_date`),
  KEY `fish_samplings_user_id_idx` (`user_id`),
  CONSTRAINT `fish_samplings_batch_id_fkey` FOREIGN KEY (`batch_id`) REFERENCES `fish_batches` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fish_samplings_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.fish_samplings: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.fish_species
DROP TABLE IF EXISTS `fish_species`;
CREATE TABLE IF NOT EXISTS `fish_species` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `species_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scientific_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `default_culture_days` int NOT NULL DEFAULT '180',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fish_species_species_name_key` (`species_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.fish_species: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.internal_feed_issues
DROP TABLE IF EXISTS `internal_feed_issues`;
CREATE TABLE IF NOT EXISTS `internal_feed_issues` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `issue_no` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `source_business_unit_id` bigint unsigned NOT NULL,
  `destination_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destination_id` bigint unsigned DEFAULT NULL,
  `destination_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bags` decimal(10,2) NOT NULL DEFAULT '0.00',
  `bag_weight_kg` decimal(8,2) NOT NULL DEFAULT '50.00',
  `total_kg` decimal(15,3) NOT NULL,
  `unit_cost_per_kg` decimal(15,2) NOT NULL,
  `total_cost` decimal(15,2) NOT NULL,
  `date` date NOT NULL DEFAULT (curdate()),
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `internal_feed_issues_issue_no_key` (`issue_no`),
  KEY `internal_feed_issues_product_id_idx` (`product_id`),
  KEY `internal_feed_issues_source_business_unit_id_idx` (`source_business_unit_id`),
  KEY `internal_feed_issues_destination_type_destination_id_idx` (`destination_type`,`destination_id`),
  KEY `internal_feed_issues_user_id_idx` (`user_id`),
  CONSTRAINT `internal_feed_issues_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `internal_feed_issues_source_business_unit_id_fkey` FOREIGN KEY (`source_business_unit_id`) REFERENCES `business_units` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `internal_feed_issues_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.internal_feed_issues: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.jobs
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.jobs: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.job_batches
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.job_batches: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.locations
DROP TABLE IF EXISTS `locations`;
CREATE TABLE IF NOT EXISTS `locations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `locations_user_id_foreign` (`user_id`),
  CONSTRAINT `locations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.locations: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.migrations
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.migrations: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.opening_balances
DROP TABLE IF EXISTS `opening_balances`;
CREATE TABLE IF NOT EXISTS `opening_balances` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `date` date NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `opening_balances_date_user_id_unique` (`date`,`user_id`),
  KEY `opening_balances_user_id_foreign` (`user_id`),
  CONSTRAINT `opening_balances_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.opening_balances: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.orders
DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_total` decimal(10,2) DEFAULT NULL,
  `return_adjustment_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `paid_amount` decimal(10,2) DEFAULT NULL,
  `delivery_charge` decimal(10,2) DEFAULT '0.00',
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `due_amount` decimal(10,2) DEFAULT NULL,
  `previous_due_amount` decimal(10,2) DEFAULT NULL,
  `order_note` longtext COLLATE utf8mb4_unicode_ci,
  `customer_id` bigint unsigned DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `challan_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NOT_REQUIRED',
  PRIMARY KEY (`id`),
  KEY `orders_customer_id_foreign` (`customer_id`),
  KEY `orders_user_id_foreign` (`user_id`),
  CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.orders: ~1 rows (approximately)
INSERT INTO `orders` (`id`, `order_no`, `sub_total`, `return_adjustment_amount`, `paid_amount`, `delivery_charge`, `discount_amount`, `due_amount`, `previous_due_amount`, `order_note`, `customer_id`, `invoice_date`, `user_id`, `created_at`, `updated_at`, `challan_status`) VALUES
	(4, 'ORD-20261028-1001', 6750.00, 0.00, 6750.00, 0.00, 0.00, 0.00, 0.00, NULL, 9, '2026-10-28', 3, '2026-10-28 05:27:59', '2026-10-28 05:27:59', 'NOT_REQUIRED');

-- Dumping structure for table protikkha_electric_db.order_details
DROP TABLE IF EXISTS `order_details`;
CREATE TABLE IF NOT EXISTS `order_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `quantity` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `selling_price` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `stock_lifecycle_state` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DEDUCTED_AT_INVOICE',
  PRIMARY KEY (`id`),
  KEY `order_details_order_id_foreign` (`order_id`),
  KEY `order_details_product_id_foreign` (`product_id`),
  KEY `order_details_user_id_foreign` (`user_id`),
  CONSTRAINT `order_details_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `order_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `order_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.order_details: ~1 rows (approximately)
INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `quantity`, `price`, `selling_price`, `user_id`, `created_at`, `updated_at`, `stock_lifecycle_state`) VALUES
	(4, 4, 19, '150.00', '35.00', '45.00', 3, '2026-10-28 05:27:59', '2026-10-28 05:27:59', 'DEDUCTED_AT_INVOICE');

-- Dumping structure for table protikkha_electric_db.order_payment_details
DROP TABLE IF EXISTS `order_payment_details`;
CREATE TABLE IF NOT EXISTS `order_payment_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `paid_amount` decimal(10,2) DEFAULT NULL,
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `transaction_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `due_collection_date` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_payment_details_order_id_foreign` (`order_id`),
  KEY `order_payment_details_user_id_foreign` (`user_id`),
  CONSTRAINT `order_payment_details_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `order_payment_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.order_payment_details: ~1 rows (approximately)
INSERT INTO `order_payment_details` (`id`, `order_id`, `paid_amount`, `discount_amount`, `transaction_id`, `payment_method`, `due_collection_date`, `payment_status`, `user_id`, `created_at`, `updated_at`) VALUES
	(4, 4, 6750.00, NULL, NULL, 'Cash', NULL, 'Paid', 3, '2026-10-28 05:27:59', '2026-10-28 05:27:59');

-- Dumping structure for table protikkha_electric_db.packaging_conversions
DROP TABLE IF EXISTS `packaging_conversions`;
CREATE TABLE IF NOT EXISTS `packaging_conversions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `packaging_unit` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `base_unit` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversion_ratio` decimal(12,4) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `packaging_conversions_product_id_packaging_unit_key` (`product_id`,`packaging_unit`),
  KEY `packaging_conversions_product_id_idx` (`product_id`),
  CONSTRAINT `packaging_conversions_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.packaging_conversions: ~26 rows (approximately)
INSERT INTO `packaging_conversions` (`id`, `product_id`, `packaging_unit`, `base_unit`, `conversion_ratio`, `is_default`, `created_at`, `updated_at`) VALUES
	(19, 19, 'Reel', 'Meter', 100.0000, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(20, 20, 'Box', 'Pcs', 10.0000, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(21, 21, 'Box', 'Pcs', 12.0000, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(22, 22, 'Reel', 'Meter', 100.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(23, 23, 'Reel', 'Meter', 100.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(24, 24, 'Coil', 'Meter', 100.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(25, 25, 'Bundle', 'Piece', 25.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(26, 26, 'Bundle', 'Piece', 20.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(27, 27, 'Roll', 'Meter', 50.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(28, 28, 'Box', 'Pcs', 10.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(29, 29, 'Box', 'Pcs', 10.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(30, 30, 'Box', 'Pcs', 10.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(31, 31, 'Carton', 'Pcs', 50.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(32, 32, 'Box', 'Pcs', 20.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(33, 34, 'Box', 'Pcs', 12.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(34, 35, 'Box', 'Pcs', 6.0000, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(35, 42, 'Box', 'Pcs', 50.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(36, 46, 'Packet', 'Piece', 100.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(37, 47, 'Box', 'Piece', 50.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(38, 48, 'Box', 'Piece', 500.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(39, 49, 'Packet', 'Pcs', 50.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(40, 50, 'Packet', 'Pcs', 20.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(41, 58, 'Box', 'Pcs', 10.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(42, 59, 'Box', 'Pcs', 10.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(43, 61, 'Pack', 'Pcs', 10.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(44, 62, 'Bag', 'Pack', 10.0000, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56');

-- Dumping structure for table protikkha_electric_db.party_ledger_entries
DROP TABLE IF EXISTS `party_ledger_entries`;
CREATE TABLE IF NOT EXISTS `party_ledger_entries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `party_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint unsigned DEFAULT NULL,
  `supplier_id` bigint unsigned DEFAULT NULL,
  `business_unit_id` bigint unsigned DEFAULT NULL,
  `transaction_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned DEFAULT NULL,
  `reference_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `debit` decimal(15,2) NOT NULL DEFAULT '0.00',
  `credit` decimal(15,2) NOT NULL DEFAULT '0.00',
  `balance` decimal(15,2) NOT NULL DEFAULT '0.00',
  `date` date NOT NULL DEFAULT (curdate()),
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `party_ledger_entries_party_type_customer_id_idx` (`party_type`,`customer_id`),
  KEY `party_ledger_entries_party_type_supplier_id_idx` (`party_type`,`supplier_id`),
  KEY `party_ledger_entries_business_unit_id_idx` (`business_unit_id`),
  KEY `party_ledger_entries_user_id_idx` (`user_id`),
  KEY `party_ledger_entries_customer_id_fkey` (`customer_id`),
  KEY `party_ledger_entries_supplier_id_fkey` (`supplier_id`),
  CONSTRAINT `party_ledger_entries_business_unit_id_fkey` FOREIGN KEY (`business_unit_id`) REFERENCES `business_units` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `party_ledger_entries_customer_id_fkey` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `party_ledger_entries_supplier_id_fkey` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `party_ledger_entries_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.party_ledger_entries: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.password_reset_tokens
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.personal_access_tokens
DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.personal_access_tokens: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.poultry_flocks
DROP TABLE IF EXISTS `poultry_flocks`;
CREATE TABLE IF NOT EXISTS `poultry_flocks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `flock_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shed_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `breed` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `initial_chicks_count` int NOT NULL DEFAULT '0',
  `current_birds_count` int NOT NULL DEFAULT '0',
  `housing_date` date NOT NULL DEFAULT (curdate()),
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `feed_consumed_kg` decimal(15,3) NOT NULL DEFAULT '0.000',
  `total_expenses` decimal(15,2) NOT NULL DEFAULT '0.00',
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `poultry_flocks_flock_code_key` (`flock_code`),
  KEY `poultry_flocks_user_id_idx` (`user_id`),
  KEY `poultry_flocks_status_idx` (`status`),
  CONSTRAINT `poultry_flocks_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.poultry_flocks: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.products
DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `img_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cost_price` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sell_price` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `wholesale_price` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_code` json NOT NULL,
  `brand_id` bigint unsigned NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  `door_side` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_category_id` bigint unsigned DEFAULT NULL,
  `unit_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tile_size` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sqft_per_box` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pcs_per_box` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grade` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `surface_finish` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_brand_id_foreign` (`brand_id`),
  KEY `products_category_id_foreign` (`category_id`),
  KEY `products_sub_category_id_foreign` (`sub_category_id`),
  KEY `products_unit_id_foreign` (`unit_id`),
  KEY `products_user_id_foreign` (`user_id`),
  CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `products_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `sub_categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.products: ~45 rows (approximately)
INSERT INTO `products` (`id`, `img_url`, `product_name`, `quantity`, `cost_price`, `sell_price`, `wholesale_price`, `status`, `product_code`, `brand_id`, `category_id`, `door_side`, `sub_category_id`, `unit_id`, `user_id`, `created_at`, `updated_at`, `tile_size`, `sqft_per_box`, `pcs_per_box`, `grade`, `surface_finish`) VALUES
	(19, NULL, 'BRB 1.5 RM Single Core Copper Wire (Red)', '850.00', '35.00', '45.00', NULL, 'active', '"[\\"WIR-1.5RM-RED\\",\\"890123456001\\"]"', 19, 19, NULL, NULL, 25, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59', NULL, NULL, NULL, NULL, NULL),
	(20, NULL, 'Super Star Premier 1-Gang Switch', '120.00', '140.00', '185.00', NULL, 'active', '"[\\"SW-1G-PREM\\",\\"890123456002\\"]"', 20, 20, NULL, NULL, 27, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59', NULL, NULL, NULL, NULL, NULL),
	(21, NULL, 'Schneider Easy9 16A Single Pole MCB', '65.00', '360.00', '460.00', NULL, 'active', '"[\\"MCB-16A-SP\\",\\"890123456003\\"]"', 21, 21, NULL, NULL, 27, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59', NULL, NULL, NULL, NULL, NULL),
	(22, NULL, 'BRB 1.5 RM Single Core Copper Wire (Red)', '500', '42', '48', '45', 'active', '"[\\"PE-WIR-0001\\"]"', 19, 19, NULL, 1, 25, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(23, NULL, 'BBS 2.5 RM Single Core Copper Wire (Black)', '400', '68', '78', '72', 'active', '"[\\"PE-WIR-0002\\"]"', 22, 19, NULL, 1, 25, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(24, NULL, 'Paradise 4.0 RM Multi-Core Flexible Cable', '300', '135', '155', '145', 'active', '"[\\"PE-WIR-0003\\"]"', 23, 19, NULL, 2, 25, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(25, NULL, 'National PVC Electrical Conduit Pipe 20mm (10ft)', '150', '65', '80', '72', 'active', '"[\\"PE-CND-0001\\"]"', 24, 22, NULL, 8, 29, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(26, NULL, 'Gazi PVC Conduit Pipe 25mm Heavy Duty (10ft)', '100', '95', '115', '105', 'active', '"[\\"PE-CND-0002\\"]"', 25, 22, NULL, 8, 29, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(27, NULL, 'Universal Flexible Metal Conduit Hose 20mm (50m)', '250', '38', '48', '42', 'active', '"[\\"PE-CND-0003\\"]"', 26, 22, NULL, 9, 25, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(28, NULL, 'Super Star Premier 1-Gang Light Switch', '120', '90', '115', '102', 'active', '"[\\"PE-SWT-0001\\"]"', 20, 20, NULL, 14, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(29, NULL, 'Super Star Premier 2-Gang Light Switch', '80', '155', '195', '175', 'active', '"[\\"PE-SWT-0002\\"]"', 20, 20, NULL, 14, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(30, NULL, 'Click Elegance Universal 3-Pin Socket with Switch', '90', '180', '225', '200', 'active', '"[\\"PE-SWT-0003\\"]"', 27, 20, NULL, 15, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(31, NULL, 'Super Star 9W LED Bulb (Daylight 6500K)', '150', '120', '150', '135', 'active', '"[\\"PE-LGT-0001\\"]"', 20, 23, NULL, 20, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(32, NULL, 'Transtec 18W Slim LED Panel Downlight (Warm White)', '60', '320', '420', '370', 'active', '"[\\"PE-LGT-0002\\"]"', 28, 23, NULL, 21, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(33, NULL, 'Philips 50W Outdoor Waterproof LED Floodlight', '25', '1450', '1850', '1650', 'active', '"[\\"PE-LGT-0003\\"]"', 29, 23, NULL, 22, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(34, NULL, 'Schneider Easy9 16A Single Pole MCB', '100', '240', '310', '275', 'active', '"[\\"PE-BRK-0001\\"]"', 21, 21, NULL, 26, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(35, NULL, 'Schneider Easy9 32A Double Pole MCB (2P)', '50', '520', '650', '580', 'active', '"[\\"PE-BRK-0002\\"]"', 21, 21, NULL, 26, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(36, NULL, 'ABB 40A 4-Pole RCCB Earth Leakage 30mA', '20', '2200', '2650', '2400', 'active', '"[\\"PE-BRK-0003\\"]"', 30, 21, NULL, 28, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(37, NULL, 'Chint NC1-2510 25A 3-Pole Magnetic Contactor 220V', '35', '950', '1200', '1080', 'active', '"[\\"PE-AUT-0001\\"]"', 31, 24, NULL, 32, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(38, NULL, 'Chint NR2-25 Thermal Overload Relay (12A-18A)', '30', '650', '820', '740', 'active', '"[\\"PE-AUT-0002\\"]"', 31, 24, NULL, 33, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(39, NULL, 'Omron H3Y-2 Analog On-Delay Timer Relay (220VAC)', '40', '480', '620', '550', 'active', '"[\\"PE-AUT-0003\\"]"', 32, 24, NULL, 34, 27, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55', NULL, NULL, NULL, NULL, NULL),
	(40, NULL, 'Pedrollo 1.0 HP Domestic Water Pump (1x1 Inch)', '15', '6800', '7800', '7250', 'active', '"[\\"PE-MOT-0001\\"]"', 33, 25, NULL, 39, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(41, NULL, 'BRB Supreme 56 Inch Ceiling Fan (White)', '45', '2750', '3350', '3050', 'active', '"[\\"PE-MOT-0002\\"]"', 34, 25, NULL, 41, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(42, NULL, 'Amber 3.5 uF Fan Capacitor 450V AC', '200', '42', '65', '52', 'active', '"[\\"PE-MOT-0003\\"]"', 35, 25, NULL, 42, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(43, NULL, 'Bosch GWS 750-100 Heavy Duty Angle Grinder 4 Inch', '18', '3800', '4450', '4100', 'active', '"[\\"PE-TLS-0001\\"]"', 36, 26, NULL, 45, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(44, NULL, 'Makita HR2470 24mm Rotary Hammer Drill (780W)', '10', '8200', '9600', '8900', 'active', '"[\\"PE-TLS-0002\\"]"', 37, 26, NULL, 46, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(45, NULL, 'Riland ARC 200 Inverter Welding Machine (Single Phase)', '8', '11500', '13800', '12600', 'active', '"[\\"PE-TLS-0003\\"]"', 38, 26, NULL, 47, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(46, NULL, 'Galvanized Hex Bolt & Nut M10 x 50mm', '800', '6.5', '10', '8', 'active', '"[\\"PE-FST-0001\\"]"', 39, 27, NULL, 50, 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(47, NULL, 'Heavy Duty Expansion Anchor Bolt M12 x 100mm', '350', '28', '40', '34', 'active', '"[\\"PE-FST-0002\\"]"', 39, 27, NULL, 51, 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(48, NULL, 'Drywall Self-Tapping Black Screws 1.5 Inch', '2500', '0.8', '1.5', '1.1', 'active', '"[\\"PE-FST-0003\\"]"', 40, 27, NULL, 52, 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(49, NULL, 'Pure Copper Cable Lug 70 RM (M12 Hole)', '300', '48', '70', '58', 'active', '"[\\"PE-EAR-0001\\"]"', 41, 28, NULL, 56, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(50, NULL, 'Brass Waterproof Cable Gland PG-21 (with Locknut)', '180', '65', '95', '80', 'active', '"[\\"PE-EAR-0002\\"]"', 41, 28, NULL, 57, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(51, NULL, 'Pure Solid Copper Earthing Rod 10ft (5/8 Inch)', '25', '2850', '3450', '3100', 'active', '"[\\"PE-EAR-0003\\"]"', 42, 28, NULL, 60, 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(52, NULL, 'Walton 1200VA Automatic Voltage Stabilizer', '16', '2400', '2950', '2700', 'active', '"[\\"PE-PWR-0001\\"]"', 43, 29, NULL, 62, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(53, NULL, 'Prolink 650VA Offline Desktop UPS with Battery', '20', '2650', '3250', '2950', 'active', '"[\\"PE-PWR-0002\\"]"', 44, 29, NULL, 63, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(54, NULL, 'Luminous Zelio+ 1100 Pure Sine Wave IPS Inverter', '7', '11200', '13200', '12200', 'active', '"[\\"PE-PWR-0003\\"]"', 45, 29, NULL, 64, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(55, NULL, 'Uni-T UT33D+ Digital Pocket Multimeter', '25', '850', '1100', '970', 'active', '"[\\"PE-TST-0001\\"]"', 46, 30, NULL, 68, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(56, NULL, 'Uni-T UT202A+ 600A AC Digital Clamp Meter', '15', '2100', '2650', '2350', 'active', '"[\\"PE-TST-0002\\"]"', 46, 30, NULL, 68, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(57, NULL, 'Knipex 8-Inch Insulated Electrician Combination Pliers 1000V', '20', '1650', '2100', '1880', 'active', '"[\\"PE-TST-0003\\"]"', 47, 30, NULL, 71, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(58, NULL, 'Gazi Brass Ball Valve 1.0 Inch (Heavy Duty)', '60', '380', '480', '425', 'active', '"[\\"PE-PLM-0001\\"]"', 48, 31, NULL, 75, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(59, NULL, 'SKF 6204 Deep Groove Ball Bearing (Rubber Shielded)', '90', '195', '260', '225', 'active', '"[\\"PE-PLM-0002\\"]"', 49, 31, NULL, 76, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(60, NULL, 'Esab 6013 Mild Steel Welding Electrodes 3.2mm (5kg Pack)', '40', '1050', '1250', '1140', 'active', '"[\\"PE-PLM-0003\\"]"', 50, 31, NULL, 79, 30, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(61, NULL, 'Super Star High-Adhesive PVC Insulation Tape (Black)', '500', '16', '25', '20', 'active', '"[\\"PE-CON-0001\\"]"', 20, 32, NULL, 80, 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(62, NULL, 'Self-Locking Nylon Cable Ties 8-Inch (100 Pcs/Pack)', '200', '75', '110', '90', 'active', '"[\\"PE-CON-0002\\"]"', 39, 32, NULL, 83, 30, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL),
	(63, NULL, '60/40 Tin-Lead Rosin Core Soldering Wire Reel (100g)', '75', '240', '320', '280', 'active', '"[\\"PE-CON-0003\\"]"', 26, 32, NULL, 82, 26, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56', NULL, NULL, NULL, NULL, NULL);

-- Dumping structure for table protikkha_electric_db.product_returns
DROP TABLE IF EXISTS `product_returns`;
CREATE TABLE IF NOT EXISTS `product_returns` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `amount` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_amount` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `due_amount` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `product_returns_customer_id_foreign` (`customer_id`),
  KEY `product_returns_order_id_foreign` (`order_id`),
  KEY `product_returns_user_id_foreign` (`user_id`),
  CONSTRAINT `product_returns_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `product_returns_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `product_returns_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.product_returns: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.product_variants
DROP TABLE IF EXISTS `product_variants`;
CREATE TABLE IF NOT EXISTS `product_variants` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `variant_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `barcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attributes` json DEFAULT NULL,
  `cost_price` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `sell_price` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `wholesale_price` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `stock_quantity` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `product_variants_product_id_idx` (`product_id`),
  KEY `product_variants_sku_idx` (`sku`),
  KEY `product_variants_barcode_idx` (`barcode`),
  CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.product_variants: ~4 rows (approximately)
INSERT INTO `product_variants` (`id`, `product_id`, `variant_name`, `sku`, `barcode`, `attributes`, `cost_price`, `sell_price`, `wholesale_price`, `stock_quantity`, `status`, `created_at`, `updated_at`) VALUES
	(1, 19, '1.5 RM Red (100m Coil)', 'VAR-WIR-RED', '89411001001', '{"size": "1.5 RM", "color": "Red", "length": "100m"}', '42', '48', '45', '200', 'active', '2026-10-29 00:59:12', '2026-10-29 00:59:12'),
	(2, 19, '1.5 RM Black (100m Coil)', 'VAR-WIR-BLK', '89411001002', '{"size": "1.5 RM", "color": "Black", "length": "100m"}', '42', '48', '45', '150', 'active', '2026-10-29 00:59:12', '2026-10-29 00:59:12'),
	(3, 20, 'Premier 1-Gang Matte White', 'VAR-SWT-WHT', '89412001001', '{"finish": "Matte White", "rating": "10A"}', '90', '115', '102', '80', 'active', '2026-10-29 00:59:12', '2026-10-29 00:59:12'),
	(4, 21, 'Easy9 16A 1P C-Curve 6kA', 'VAR-BRK-16A', '89413001001', '{"curve": "C", "poles": "1P", "rating": "16A"}', '240', '310', '275', '60', 'active', '2026-10-29 00:59:12', '2026-10-29 00:59:12');

-- Dumping structure for table protikkha_electric_db.project_quotations
DROP TABLE IF EXISTS `project_quotations`;
CREATE TABLE IF NOT EXISTS `project_quotations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `quotation_no` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `project_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_phone` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_address` text COLLATE utf8mb4_unicode_ci,
  `contractor_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contractor_phone` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `electrician_id` bigint unsigned DEFAULT NULL,
  `commission_percent` decimal(5,2) NOT NULL DEFAULT '0.00',
  `commission_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(15,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `estimated_total` decimal(15,2) NOT NULL DEFAULT '0.00',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT',
  `validity_days` int NOT NULL DEFAULT '15',
  `expiry_date` date DEFAULT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `project_quotations_quotation_no_key` (`quotation_no`),
  KEY `project_quotations_status_idx` (`status`),
  KEY `project_quotations_user_id_idx` (`user_id`),
  KEY `project_quotations_order_id_idx` (`order_id`),
  CONSTRAINT `project_quotations_order_id_fkey` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `project_quotations_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.project_quotations: ~1 rows (approximately)
INSERT INTO `project_quotations` (`id`, `quotation_no`, `project_name`, `client_name`, `client_phone`, `client_address`, `contractor_name`, `contractor_phone`, `electrician_id`, `commission_percent`, `commission_amount`, `subtotal`, `discount_amount`, `estimated_total`, `status`, `validity_days`, `expiry_date`, `order_id`, `note`, `user_id`, `created_at`, `updated_at`) VALUES
	(1, 'QUO-20261028-001', 'Gulshan Residence Electrification', 'Al-Amin Electrical Works', '01911223344', 'Gulshan-1, Dhaka', 'Master Electrician Rafiq', '01611223344', NULL, 5.00, 1205.00, 24100.00, 0.00, 24100.00, 'APPROVED', 15, '2026-11-12', NULL, NULL, 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59');

-- Dumping structure for table protikkha_electric_db.purchases
DROP TABLE IF EXISTS `purchases`;
CREATE TABLE IF NOT EXISTS `purchases` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchase_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referance_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `due_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_payable_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `grand_subtotal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `delivery_charge` decimal(10,2) DEFAULT '0.00',
  `return_adjustment_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `attach_document` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `purchases_supplier_id_foreign` (`supplier_id`),
  KEY `purchases_user_id_foreign` (`user_id`),
  CONSTRAINT `purchases_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `purchases_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.purchases: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.purchase_order_details
DROP TABLE IF EXISTS `purchase_order_details`;
CREATE TABLE IF NOT EXISTS `purchase_order_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `purchase_id` bigint unsigned NOT NULL,
  `quantity` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cost_price` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtotal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `purchase_order_details_product_id_foreign` (`product_id`),
  KEY `purchase_order_details_purchase_id_foreign` (`purchase_id`),
  KEY `purchase_order_details_user_id_foreign` (`user_id`),
  CONSTRAINT `purchase_order_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `purchase_order_details_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `purchase_order_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.purchase_order_details: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.purchase_payment_details
DROP TABLE IF EXISTS `purchase_payment_details`;
CREATE TABLE IF NOT EXISTS `purchase_payment_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchases_id` bigint unsigned NOT NULL,
  `paid_amount` decimal(10,2) DEFAULT NULL,
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_due_collection_date` date DEFAULT NULL,
  `purchase_order_details_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `purchase_payment_details_purchase_order_details_id_foreign` (`purchase_order_details_id`),
  KEY `purchase_payment_details_purchases_id_foreign` (`purchases_id`),
  KEY `purchase_payment_details_user_id_foreign` (`user_id`),
  CONSTRAINT `purchase_payment_details_purchase_order_details_id_foreign` FOREIGN KEY (`purchase_order_details_id`) REFERENCES `purchase_order_details` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `purchase_payment_details_purchases_id_foreign` FOREIGN KEY (`purchases_id`) REFERENCES `purchases` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `purchase_payment_details_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.purchase_payment_details: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.purchase_returns
DROP TABLE IF EXISTS `purchase_returns`;
CREATE TABLE IF NOT EXISTS `purchase_returns` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `purchase_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `due_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `quantity` int NOT NULL DEFAULT '0',
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `purchase_returns_product_id_foreign` (`product_id`),
  KEY `purchase_returns_purchase_id_foreign` (`purchase_id`),
  KEY `purchase_returns_supplier_id_foreign` (`supplier_id`),
  KEY `purchase_returns_user_id_foreign` (`user_id`),
  CONSTRAINT `purchase_returns_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `purchase_returns_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE,
  CONSTRAINT `purchase_returns_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `purchase_returns_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.purchase_returns: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.quotation_items
DROP TABLE IF EXISTS `quotation_items`;
CREATE TABLE IF NOT EXISTS `quotation_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `quotation_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `packaging_unit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `total_price` decimal(15,2) NOT NULL,
  `spec_notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `quotation_items_quotation_id_idx` (`quotation_id`),
  KEY `quotation_items_product_id_idx` (`product_id`),
  CONSTRAINT `quotation_items_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `quotation_items_quotation_id_fkey` FOREIGN KEY (`quotation_id`) REFERENCES `project_quotations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.quotation_items: ~3 rows (approximately)
INSERT INTO `quotation_items` (`id`, `quotation_id`, `product_id`, `item_name`, `packaging_unit`, `quantity`, `unit_price`, `total_price`, `spec_notes`, `created_at`) VALUES
	(1, 1, 19, 'BRB 1.5 RM Wire (Coil)', 'Reel', 5.00, 3200.00, 16000.00, NULL, '2026-10-28 05:27:59'),
	(2, 1, 20, 'Super Star Premier 1-Gang Switch', 'Pcs', 20.00, 180.00, 3600.00, NULL, '2026-10-28 05:27:59'),
	(3, 1, 21, 'Schneider Easy9 16A SP MCB', 'Pcs', 10.00, 450.00, 4500.00, NULL, '2026-10-28 05:27:59');

-- Dumping structure for table protikkha_electric_db.sessions
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_last_activity_index` (`last_activity`),
  KEY `sessions_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.sessions: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.stock_movements
DROP TABLE IF EXISTS `stock_movements`;
CREATE TABLE IF NOT EXISTS `stock_movements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `business_unit_id` bigint unsigned DEFAULT NULL,
  `movement_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` decimal(15,3) NOT NULL,
  `unit_price` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_value` decimal(15,2) NOT NULL DEFAULT '0.00',
  `reference_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned DEFAULT NULL,
  `reference_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_after` decimal(15,3) NOT NULL,
  `date` date NOT NULL DEFAULT (curdate()),
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `stock_movements_product_id_idx` (`product_id`),
  KEY `stock_movements_business_unit_id_idx` (`business_unit_id`),
  KEY `stock_movements_movement_type_idx` (`movement_type`),
  KEY `stock_movements_reference_type_reference_id_idx` (`reference_type`,`reference_id`),
  KEY `stock_movements_user_id_idx` (`user_id`),
  CONSTRAINT `stock_movements_business_unit_id_fkey` FOREIGN KEY (`business_unit_id`) REFERENCES `business_units` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `stock_movements_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `stock_movements_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.stock_movements: ~42 rows (approximately)
INSERT INTO `stock_movements` (`id`, `product_id`, `business_unit_id`, `movement_type`, `quantity`, `unit_price`, `total_value`, `reference_type`, `reference_id`, `reference_no`, `stock_after`, `date`, `note`, `user_id`, `created_at`) VALUES
	(1, 22, NULL, 'OPENING_STOCK', 500.000, 42.00, 21000.00, 'OPENING_STOCK', NULL, 'SEED-PE-WIR-0001', 500.000, '2026-10-29', 'Initial Master Catalog Setup (500 Meter)', 1, '2026-10-29 00:51:55'),
	(2, 23, NULL, 'OPENING_STOCK', 400.000, 68.00, 27200.00, 'OPENING_STOCK', NULL, 'SEED-PE-WIR-0002', 400.000, '2026-10-29', 'Initial Master Catalog Setup (400 Meter)', 1, '2026-10-29 00:51:55'),
	(3, 24, NULL, 'OPENING_STOCK', 300.000, 135.00, 40500.00, 'OPENING_STOCK', NULL, 'SEED-PE-WIR-0003', 300.000, '2026-10-29', 'Initial Master Catalog Setup (300 Meter)', 1, '2026-10-29 00:51:55'),
	(4, 25, NULL, 'OPENING_STOCK', 150.000, 65.00, 9750.00, 'OPENING_STOCK', NULL, 'SEED-PE-CND-0001', 150.000, '2026-10-29', 'Initial Master Catalog Setup (150 Piece)', 1, '2026-10-29 00:51:55'),
	(5, 26, NULL, 'OPENING_STOCK', 100.000, 95.00, 9500.00, 'OPENING_STOCK', NULL, 'SEED-PE-CND-0002', 100.000, '2026-10-29', 'Initial Master Catalog Setup (100 Piece)', 1, '2026-10-29 00:51:55'),
	(6, 27, NULL, 'OPENING_STOCK', 250.000, 38.00, 9500.00, 'OPENING_STOCK', NULL, 'SEED-PE-CND-0003', 250.000, '2026-10-29', 'Initial Master Catalog Setup (250 Meter)', 1, '2026-10-29 00:51:55'),
	(7, 28, NULL, 'OPENING_STOCK', 120.000, 90.00, 10800.00, 'OPENING_STOCK', NULL, 'SEED-PE-SWT-0001', 120.000, '2026-10-29', 'Initial Master Catalog Setup (120 Pcs)', 1, '2026-10-29 00:51:55'),
	(8, 29, NULL, 'OPENING_STOCK', 80.000, 155.00, 12400.00, 'OPENING_STOCK', NULL, 'SEED-PE-SWT-0002', 80.000, '2026-10-29', 'Initial Master Catalog Setup (80 Pcs)', 1, '2026-10-29 00:51:55'),
	(9, 30, NULL, 'OPENING_STOCK', 90.000, 180.00, 16200.00, 'OPENING_STOCK', NULL, 'SEED-PE-SWT-0003', 90.000, '2026-10-29', 'Initial Master Catalog Setup (90 Pcs)', 1, '2026-10-29 00:51:55'),
	(10, 31, NULL, 'OPENING_STOCK', 150.000, 120.00, 18000.00, 'OPENING_STOCK', NULL, 'SEED-PE-LGT-0001', 150.000, '2026-10-29', 'Initial Master Catalog Setup (150 Pcs)', 1, '2026-10-29 00:51:55'),
	(11, 32, NULL, 'OPENING_STOCK', 60.000, 320.00, 19200.00, 'OPENING_STOCK', NULL, 'SEED-PE-LGT-0002', 60.000, '2026-10-29', 'Initial Master Catalog Setup (60 Pcs)', 1, '2026-10-29 00:51:55'),
	(12, 33, NULL, 'OPENING_STOCK', 25.000, 1450.00, 36250.00, 'OPENING_STOCK', NULL, 'SEED-PE-LGT-0003', 25.000, '2026-10-29', 'Initial Master Catalog Setup (25 Pcs)', 1, '2026-10-29 00:51:55'),
	(13, 34, NULL, 'OPENING_STOCK', 100.000, 240.00, 24000.00, 'OPENING_STOCK', NULL, 'SEED-PE-BRK-0001', 100.000, '2026-10-29', 'Initial Master Catalog Setup (100 Pcs)', 1, '2026-10-29 00:51:55'),
	(14, 35, NULL, 'OPENING_STOCK', 50.000, 520.00, 26000.00, 'OPENING_STOCK', NULL, 'SEED-PE-BRK-0002', 50.000, '2026-10-29', 'Initial Master Catalog Setup (50 Pcs)', 1, '2026-10-29 00:51:55'),
	(15, 36, NULL, 'OPENING_STOCK', 20.000, 2200.00, 44000.00, 'OPENING_STOCK', NULL, 'SEED-PE-BRK-0003', 20.000, '2026-10-29', 'Initial Master Catalog Setup (20 Pcs)', 1, '2026-10-29 00:51:55'),
	(16, 37, NULL, 'OPENING_STOCK', 35.000, 950.00, 33250.00, 'OPENING_STOCK', NULL, 'SEED-PE-AUT-0001', 35.000, '2026-10-29', 'Initial Master Catalog Setup (35 Pcs)', 1, '2026-10-29 00:51:55'),
	(17, 38, NULL, 'OPENING_STOCK', 30.000, 650.00, 19500.00, 'OPENING_STOCK', NULL, 'SEED-PE-AUT-0002', 30.000, '2026-10-29', 'Initial Master Catalog Setup (30 Pcs)', 1, '2026-10-29 00:51:55'),
	(18, 39, NULL, 'OPENING_STOCK', 40.000, 480.00, 19200.00, 'OPENING_STOCK', NULL, 'SEED-PE-AUT-0003', 40.000, '2026-10-29', 'Initial Master Catalog Setup (40 Pcs)', 1, '2026-10-29 00:51:55'),
	(19, 40, NULL, 'OPENING_STOCK', 15.000, 6800.00, 102000.00, 'OPENING_STOCK', NULL, 'SEED-PE-MOT-0001', 15.000, '2026-10-29', 'Initial Master Catalog Setup (15 Pcs)', 1, '2026-10-29 00:51:56'),
	(20, 41, NULL, 'OPENING_STOCK', 45.000, 2750.00, 123750.00, 'OPENING_STOCK', NULL, 'SEED-PE-MOT-0002', 45.000, '2026-10-29', 'Initial Master Catalog Setup (45 Pcs)', 1, '2026-10-29 00:51:56'),
	(21, 42, NULL, 'OPENING_STOCK', 200.000, 42.00, 8400.00, 'OPENING_STOCK', NULL, 'SEED-PE-MOT-0003', 200.000, '2026-10-29', 'Initial Master Catalog Setup (200 Pcs)', 1, '2026-10-29 00:51:56'),
	(22, 43, NULL, 'OPENING_STOCK', 18.000, 3800.00, 68400.00, 'OPENING_STOCK', NULL, 'SEED-PE-TLS-0001', 18.000, '2026-10-29', 'Initial Master Catalog Setup (18 Pcs)', 1, '2026-10-29 00:51:56'),
	(23, 44, NULL, 'OPENING_STOCK', 10.000, 8200.00, 82000.00, 'OPENING_STOCK', NULL, 'SEED-PE-TLS-0002', 10.000, '2026-10-29', 'Initial Master Catalog Setup (10 Pcs)', 1, '2026-10-29 00:51:56'),
	(24, 45, NULL, 'OPENING_STOCK', 8.000, 11500.00, 92000.00, 'OPENING_STOCK', NULL, 'SEED-PE-TLS-0003', 8.000, '2026-10-29', 'Initial Master Catalog Setup (8 Pcs)', 1, '2026-10-29 00:51:56'),
	(25, 46, NULL, 'OPENING_STOCK', 800.000, 6.50, 5200.00, 'OPENING_STOCK', NULL, 'SEED-PE-FST-0001', 800.000, '2026-10-29', 'Initial Master Catalog Setup (800 Piece)', 1, '2026-10-29 00:51:56'),
	(26, 47, NULL, 'OPENING_STOCK', 350.000, 28.00, 9800.00, 'OPENING_STOCK', NULL, 'SEED-PE-FST-0002', 350.000, '2026-10-29', 'Initial Master Catalog Setup (350 Piece)', 1, '2026-10-29 00:51:56'),
	(27, 48, NULL, 'OPENING_STOCK', 2500.000, 0.80, 2000.00, 'OPENING_STOCK', NULL, 'SEED-PE-FST-0003', 2500.000, '2026-10-29', 'Initial Master Catalog Setup (2500 Piece)', 1, '2026-10-29 00:51:56'),
	(28, 49, NULL, 'OPENING_STOCK', 300.000, 48.00, 14400.00, 'OPENING_STOCK', NULL, 'SEED-PE-EAR-0001', 300.000, '2026-10-29', 'Initial Master Catalog Setup (300 Pcs)', 1, '2026-10-29 00:51:56'),
	(29, 50, NULL, 'OPENING_STOCK', 180.000, 65.00, 11700.00, 'OPENING_STOCK', NULL, 'SEED-PE-EAR-0002', 180.000, '2026-10-29', 'Initial Master Catalog Setup (180 Pcs)', 1, '2026-10-29 00:51:56'),
	(30, 51, NULL, 'OPENING_STOCK', 25.000, 2850.00, 71250.00, 'OPENING_STOCK', NULL, 'SEED-PE-EAR-0003', 25.000, '2026-10-29', 'Initial Master Catalog Setup (25 Piece)', 1, '2026-10-29 00:51:56'),
	(31, 52, NULL, 'OPENING_STOCK', 16.000, 2400.00, 38400.00, 'OPENING_STOCK', NULL, 'SEED-PE-PWR-0001', 16.000, '2026-10-29', 'Initial Master Catalog Setup (16 Pcs)', 1, '2026-10-29 00:51:56'),
	(32, 53, NULL, 'OPENING_STOCK', 20.000, 2650.00, 53000.00, 'OPENING_STOCK', NULL, 'SEED-PE-PWR-0002', 20.000, '2026-10-29', 'Initial Master Catalog Setup (20 Pcs)', 1, '2026-10-29 00:51:56'),
	(33, 54, NULL, 'OPENING_STOCK', 7.000, 11200.00, 78400.00, 'OPENING_STOCK', NULL, 'SEED-PE-PWR-0003', 7.000, '2026-10-29', 'Initial Master Catalog Setup (7 Pcs)', 1, '2026-10-29 00:51:56'),
	(34, 55, NULL, 'OPENING_STOCK', 25.000, 850.00, 21250.00, 'OPENING_STOCK', NULL, 'SEED-PE-TST-0001', 25.000, '2026-10-29', 'Initial Master Catalog Setup (25 Pcs)', 1, '2026-10-29 00:51:56'),
	(35, 56, NULL, 'OPENING_STOCK', 15.000, 2100.00, 31500.00, 'OPENING_STOCK', NULL, 'SEED-PE-TST-0002', 15.000, '2026-10-29', 'Initial Master Catalog Setup (15 Pcs)', 1, '2026-10-29 00:51:56'),
	(36, 57, NULL, 'OPENING_STOCK', 20.000, 1650.00, 33000.00, 'OPENING_STOCK', NULL, 'SEED-PE-TST-0003', 20.000, '2026-10-29', 'Initial Master Catalog Setup (20 Pcs)', 1, '2026-10-29 00:51:56'),
	(37, 58, NULL, 'OPENING_STOCK', 60.000, 380.00, 22800.00, 'OPENING_STOCK', NULL, 'SEED-PE-PLM-0001', 60.000, '2026-10-29', 'Initial Master Catalog Setup (60 Pcs)', 1, '2026-10-29 00:51:56'),
	(38, 59, NULL, 'OPENING_STOCK', 90.000, 195.00, 17550.00, 'OPENING_STOCK', NULL, 'SEED-PE-PLM-0002', 90.000, '2026-10-29', 'Initial Master Catalog Setup (90 Pcs)', 1, '2026-10-29 00:51:56'),
	(39, 60, NULL, 'OPENING_STOCK', 40.000, 1050.00, 42000.00, 'OPENING_STOCK', NULL, 'SEED-PE-PLM-0003', 40.000, '2026-10-29', 'Initial Master Catalog Setup (40 Pack)', 1, '2026-10-29 00:51:56'),
	(40, 61, NULL, 'OPENING_STOCK', 500.000, 16.00, 8000.00, 'OPENING_STOCK', NULL, 'SEED-PE-CON-0001', 500.000, '2026-10-29', 'Initial Master Catalog Setup (500 Pcs)', 1, '2026-10-29 00:51:56'),
	(41, 62, NULL, 'OPENING_STOCK', 200.000, 75.00, 15000.00, 'OPENING_STOCK', NULL, 'SEED-PE-CON-0002', 200.000, '2026-10-29', 'Initial Master Catalog Setup (200 Pack)', 1, '2026-10-29 00:51:56'),
	(42, 63, NULL, 'OPENING_STOCK', 75.000, 240.00, 18000.00, 'OPENING_STOCK', NULL, 'SEED-PE-CON-0003', 75.000, '2026-10-29', 'Initial Master Catalog Setup (75 Reel)', 1, '2026-10-29 00:51:56');

-- Dumping structure for table protikkha_electric_db.stock_transfers
DROP TABLE IF EXISTS `stock_transfers`;
CREATE TABLE IF NOT EXISTS `stock_transfers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `transfer_no` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `from_unit_id` bigint unsigned NOT NULL,
  `to_unit_id` bigint unsigned NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `total_items` int NOT NULL DEFAULT '0',
  `total_quantity` decimal(15,3) NOT NULL DEFAULT '0.000',
  `dispatched_at` timestamp NULL DEFAULT NULL,
  `received_at` timestamp NULL DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `stock_transfers_transfer_no_key` (`transfer_no`),
  KEY `stock_transfers_transfer_no_idx` (`transfer_no`),
  KEY `stock_transfers_status_idx` (`status`),
  KEY `stock_transfers_from_unit_id_idx` (`from_unit_id`),
  KEY `stock_transfers_to_unit_id_idx` (`to_unit_id`),
  KEY `stock_transfers_user_id_idx` (`user_id`),
  CONSTRAINT `stock_transfers_from_unit_id_fkey` FOREIGN KEY (`from_unit_id`) REFERENCES `business_units` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `stock_transfers_to_unit_id_fkey` FOREIGN KEY (`to_unit_id`) REFERENCES `business_units` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `stock_transfers_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.stock_transfers: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.stock_transfer_items
DROP TABLE IF EXISTS `stock_transfer_items`;
CREATE TABLE IF NOT EXISTS `stock_transfer_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `transfer_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `quantity` decimal(15,3) NOT NULL,
  `received_quantity` decimal(15,3) DEFAULT NULL,
  `packaging_unit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `stock_transfer_items_transfer_id_idx` (`transfer_id`),
  KEY `stock_transfer_items_product_id_idx` (`product_id`),
  CONSTRAINT `stock_transfer_items_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `stock_transfer_items_transfer_id_fkey` FOREIGN KEY (`transfer_id`) REFERENCES `stock_transfers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.stock_transfer_items: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.sub_categories
DROP TABLE IF EXISTS `sub_categories`;
CREATE TABLE IF NOT EXISTS `sub_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sub_category_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `sub_categories_category_id_foreign` (`category_id`),
  KEY `sub_categories_user_id_foreign` (`user_id`),
  CONSTRAINT `sub_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `sub_categories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.sub_categories: ~85 rows (approximately)
INSERT INTO `sub_categories` (`id`, `sub_category_name`, `status`, `category_id`, `user_id`, `created_at`, `updated_at`) VALUES
	(1, 'House Wiring (BYA / BYM)', 'active', 19, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(2, 'Flexible Twin & Multi-Core Cables', 'active', 19, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(3, 'Armoured Underground Cables', 'active', 19, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(4, 'Control & Signal Cables', 'active', 19, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(5, 'Solar DC Cables', 'active', 19, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(6, 'Submersible & Industrial Cables', 'active', 19, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(7, 'LAN & Coaxial Cables', 'active', 19, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(8, 'uPVC Electrical Conduits', 'active', 22, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(9, 'Flexible PVC & Metal Hoses', 'active', 22, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(10, 'Cable Trunking & PVC Channels', 'active', 22, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(11, 'Cable Trays & Ladders', 'active', 22, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(12, 'Junction Boxes, Couplers & Bends', 'active', 22, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(13, 'GI Pipes & Pipe Clamps', 'active', 22, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(14, 'Modular Piano & Plate Switches', 'active', 20, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(15, 'Universal & Multi Sockets', 'active', 20, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(16, 'Fan Speed Regulators & Dimmers', 'active', 20, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(17, 'Extension Boards & Spike Guards', 'active', 20, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(18, 'Doorbells & Chime Switches', 'active', 20, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(19, 'Industrial Plugs & Heavy Receptacles', 'active', 20, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(20, 'LED Bulbs & Battens (Tube Lights)', 'active', 23, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(21, 'LED Panel Lights & Ceiling Downlights', 'active', 23, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(22, 'Floodlights & Streetlights', 'active', 23, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(23, 'Industrial High-Bay Lights', 'active', 23, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(24, 'Rechargeable Emergency Lights', 'active', 23, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(25, 'Decorative Spotlights & LED Strips', 'active', 23, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(26, 'Miniature Circuit Breakers (MCB)', 'active', 21, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(27, 'Moulded Case Circuit Breakers (MCCB)', 'active', 21, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(28, 'Residual Current Devices (RCCB / RCBO)', 'active', 21, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(29, 'Main Distribution Boards & Sub-Panels', 'active', 21, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(30, 'Changeover Switches & Isolators', 'active', 21, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(31, 'HRC Fuses & Cut-Out Bases', 'active', 21, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(32, 'AC Magnetic Contactors', 'active', 24, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(33, 'Thermal Overload Relays', 'active', 24, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(34, 'Electronic Timers & Digital Counters', 'active', 24, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(35, 'Push Buttons, Selectors & Indicator Lamps', 'active', 24, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(36, 'Limit Switches & Proximity Sensors', 'active', 24, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(37, 'Phase Failure & Voltage Monitoring Relays', 'active', 24, 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(38, 'Single-Phase & 3-Phase Induction Motors', 'active', 25, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(39, 'Domestic & Submersible Water Pumps', 'active', 25, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(40, 'Industrial Centrifugal Pumps', 'active', 25, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(41, 'Ceiling Fans & High-Speed Exhaust Fans', 'active', 25, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(42, 'Motor Starting & Running Capacitors', 'active', 25, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(43, 'Pump Mechanical Seals & Bearings', 'active', 25, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(44, 'Electric Drills & Impact Drivers', 'active', 26, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(45, 'Angle Grinders & Metal Cutters', 'active', 26, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(46, 'Rotary Hammers & Demolition Breakers', 'active', 26, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(47, 'Inverter Arc & TIG Welding Machines', 'active', 26, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(48, 'Drill Bits, Grinding Discs & Saw Blades', 'active', 26, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(49, 'Carbon Brushes, Armatures & Tool Spares', 'active', 26, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(50, 'Hex Head Bolts & Hex Nuts (MS / SS)', 'active', 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(51, 'Heavy Anchor Bolts & Rawlbolts', 'active', 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(52, 'Self-Tapping Wood & Gypsum Screws', 'active', 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(53, 'Threaded Stud Rods (1m / 2m)', 'active', 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(54, 'Flat & Spring Washers', 'active', 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(55, 'Nylon & Metal Wall Plugs (Royal Plugs)', 'active', 27, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(56, 'Copper & Aluminium Compression Lugs', 'active', 28, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(57, 'Brass Cable Glands & PG Glands', 'active', 28, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(58, 'Din-Rail Terminal Blocks & Busbar Strips', 'active', 28, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(59, 'Heat Shrink Sleeves & Insulation Tapes', 'active', 28, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(60, 'Pure Copper Earthing Rods & Clamps', 'active', 28, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(61, 'Bentonite Compound & Earth Pit Covers', 'active', 28, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(62, 'Automatic Voltage Stabilizers (AC / Fridge)', 'active', 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(63, 'Offline & Online UPS Systems', 'active', 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(64, 'Sine Wave Inverters & IPS Units', 'active', 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(65, 'Deep Cycle Tubular & Solar Batteries', 'active', 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(66, 'Monocrystalline Solar PV Panels', 'active', 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(67, 'MPPT Solar Charge Controllers', 'active', 29, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(68, 'Digital Multimeters & Clamp Meters', 'active', 30, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(69, 'Insulation Resistance Testers (Megger)', 'active', 30, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(70, 'Non-Contact AC Voltage Detectors', 'active', 30, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(71, 'Electrician Pliers, Cutters & Screwdriver Sets', 'active', 30, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(72, 'Heavy Ratchet Cable Cutters & Lug Crimpers', 'active', 30, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(73, 'High Voltage Insulated Safety Gloves & Boots', 'active', 30, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(74, 'PVC Water Supply Pipes & Fittings', 'active', 31, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(75, 'Brass Ball Valves, Gate Valves & Taps', 'active', 31, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(76, 'Deep Groove Ball Bearings (6200-6300 Series)', 'active', 31, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(77, 'V-Belts & Transmission Pulleys', 'active', 31, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(78, 'Industrial Teflon Tapes & Pipe Sealants', 'active', 31, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(79, 'Welding Electrodes & Industrial Solvents', 'active', 31, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(80, 'PVC Electrical Insulation Tape (7 Colors)', 'active', 32, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(81, 'Power Tool Carbon Brushes (Hitachi/Makita)', 'active', 32, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(82, 'Soldering Wire & Rosin Flux', 'active', 32, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(83, 'Nylon Cable Ties (4, 8, 12 Inch)', 'active', 32, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(84, 'Indicator Bulbs & Miniature Pilot Lamps', 'active', 32, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56'),
	(85, 'Replacement Fuse Links & Terminal Strips', 'active', 32, 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56');

-- Dumping structure for table protikkha_electric_db.suppliers
DROP TABLE IF EXISTS `suppliers`;
CREATE TABLE IF NOT EXISTS `suppliers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `supplier_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `img_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_payable_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `suppliers_user_id_foreign` (`user_id`),
  CONSTRAINT `suppliers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.suppliers: ~2 rows (approximately)
INSERT INTO `suppliers` (`id`, `supplier_id`, `name`, `company`, `mobile`, `address`, `email`, `img_url`, `purchase_payable_amount`, `status`, `user_id`, `created_at`, `updated_at`) VALUES
	(9, 'SUPP-1001', 'Eastern Electrical Syndicate', 'Eastern Cable Distributors Ltd', '01811223344', 'Nawabpur Road, Dhaka', 'eastern@electrical.com', NULL, '0', 'active', 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59'),
	(10, 'SUPP-1002', 'National Switch & Gear Agency', 'National Electric Co.', '01711223344', 'Stadium Market, Dhaka', 'national@gears.com', NULL, '0', 'active', 1, '2026-10-28 05:27:59', '2026-10-28 05:27:59');

-- Dumping structure for table protikkha_electric_db.supplier_due_collections
DROP TABLE IF EXISTS `supplier_due_collections`;
CREATE TABLE IF NOT EXISTS `supplier_due_collections` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `paid_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `due_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_payable_amount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `due_collection_date` date DEFAULT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `supplier_due_collections_supplier_id_foreign` (`supplier_id`),
  KEY `supplier_due_collections_user_id_foreign` (`user_id`),
  CONSTRAINT `supplier_due_collections_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `supplier_due_collections_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.supplier_due_collections: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.thanas
DROP TABLE IF EXISTS `thanas`;
CREATE TABLE IF NOT EXISTS `thanas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `Thana_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `district_id` bigint unsigned NOT NULL,
  `upazila_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `thanas_district_id_foreign` (`district_id`),
  KEY `thanas_upazila_id_foreign` (`upazila_id`),
  KEY `thanas_user_id_foreign` (`user_id`),
  CONSTRAINT `thanas_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `thanas_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `thanas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.thanas: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.units
DROP TABLE IF EXISTS `units`;
CREATE TABLE IF NOT EXISTS `units` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `unit_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `units_user_id_foreign` (`user_id`),
  CONSTRAINT `units_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.units: ~6 rows (approximately)
INSERT INTO `units` (`id`, `unit_name`, `status`, `user_id`, `created_at`, `updated_at`) VALUES
	(25, 'Meter', 'active', 1, '2026-10-28 05:27:58', '2026-10-28 05:27:58'),
	(26, 'Reel', 'active', 1, '2026-10-28 05:27:58', '2026-10-28 05:27:58'),
	(27, 'Pcs', 'active', 1, '2026-10-28 05:27:58', '2026-10-28 05:27:58'),
	(28, 'Box', 'active', 1, '2026-10-28 05:27:58', '2026-10-28 05:27:58'),
	(29, 'Piece', 'active', 1, '2026-10-29 00:51:55', '2026-10-29 00:51:55'),
	(30, 'Pack', 'active', 1, '2026-10-29 00:51:56', '2026-10-29 00:51:56');

-- Dumping structure for table protikkha_electric_db.unit_conversions
DROP TABLE IF EXISTS `unit_conversions`;
CREATE TABLE IF NOT EXISTS `unit_conversions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `from_unit_id` bigint unsigned NOT NULL,
  `to_unit_id` bigint unsigned NOT NULL,
  `conversion_rate` decimal(15,4) NOT NULL,
  `operator` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MULTIPLY',
  `business_unit_id` bigint unsigned DEFAULT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `unit_conversions_from_unit_id_idx` (`from_unit_id`),
  KEY `unit_conversions_to_unit_id_idx` (`to_unit_id`),
  KEY `unit_conversions_business_unit_id_idx` (`business_unit_id`),
  KEY `unit_conversions_user_id_idx` (`user_id`),
  CONSTRAINT `unit_conversions_business_unit_id_fkey` FOREIGN KEY (`business_unit_id`) REFERENCES `business_units` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `unit_conversions_from_unit_id_fkey` FOREIGN KEY (`from_unit_id`) REFERENCES `units` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `unit_conversions_to_unit_id_fkey` FOREIGN KEY (`to_unit_id`) REFERENCES `units` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `unit_conversions_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.unit_conversions: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.upazilas
DROP TABLE IF EXISTS `upazilas`;
CREATE TABLE IF NOT EXISTS `upazilas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `upazila_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `district_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `upazilas_district_id_foreign` (`district_id`),
  KEY `upazilas_user_id_foreign` (`user_id`),
  CONSTRAINT `upazilas_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `upazilas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.upazilas: ~0 rows (approximately)

-- Dumping structure for table protikkha_electric_db.users
DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `img_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp_expires_at` timestamp NULL DEFAULT NULL,
  `status` enum('pending','approved') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'users',
  `permissions` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.users: ~3 rows (approximately)
INSERT INTO `users` (`id`, `img_url`, `name`, `email`, `mobile`, `password`, `otp`, `otp_expires_at`, `status`, `role`, `permissions`, `created_at`, `updated_at`) VALUES
	(1, NULL, 'Super Admin', 'admin@protikkhaelectric.com', '01700000000', '$2b$10$QNEyJT64.VpRg.l0eCxhGeyhoCiwA.UmcLICv23opyEfp6caBekVi', '000000', NULL, 'approved', 'admin', '{"pos":true,"products":true,"purchases":true,"customers":true,"expenses":true,"reports":true,"users":true}', '2026-10-28 05:27:58', '2026-10-28 05:27:58'),
	(2, NULL, 'Rahim Chowdhury', 'manager@protikkhaelectric.com', '01711001122', '$2b$10$QNEyJT64.VpRg.l0eCxhGeyhoCiwA.UmcLICv23opyEfp6caBekVi', '000000', NULL, 'approved', 'manager', NULL, '2026-10-28 05:27:58', '2026-10-28 05:27:58'),
	(3, NULL, 'Tanvir Ahmed', 'cashier@protikkhaelectric.com', '01722002233', '$2b$10$QNEyJT64.VpRg.l0eCxhGeyhoCiwA.UmcLICv23opyEfp6caBekVi', '000000', NULL, 'approved', 'cashier', NULL, '2026-10-28 05:27:58', '2026-10-28 05:27:58');

-- Dumping structure for table protikkha_electric_db.warranty_records
DROP TABLE IF EXISTS `warranty_records`;
CREATE TABLE IF NOT EXISTS `warranty_records` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `serial_number` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `customer_id` bigint unsigned DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `warranty_months` int NOT NULL DEFAULT '12',
  `expiry_date` date NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `warranty_records_serial_number_key` (`serial_number`),
  KEY `warranty_records_product_id_idx` (`product_id`),
  KEY `warranty_records_order_id_idx` (`order_id`),
  KEY `warranty_records_customer_id_idx` (`customer_id`),
  KEY `warranty_records_status_idx` (`status`),
  KEY `warranty_records_expiry_date_idx` (`expiry_date`),
  CONSTRAINT `warranty_records_customer_id_fkey` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `warranty_records_order_id_fkey` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `warranty_records_product_id_fkey` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table protikkha_electric_db.warranty_records: ~1 rows (approximately)
INSERT INTO `warranty_records` (`id`, `product_id`, `serial_number`, `order_id`, `customer_id`, `purchase_date`, `warranty_months`, `expiry_date`, `status`, `notes`, `created_at`, `updated_at`) VALUES
	(2, 21, 'SCH-E9-994821', 4, 9, '2026-10-28', 36, '2029-10-12', 'ACTIVE', NULL, '2026-10-28 05:27:59', '2026-10-28 05:27:59');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
