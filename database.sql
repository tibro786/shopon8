-- Complete SQL Schema for Legal Case Management System
-- Generated on: 2026-04-24

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET FOREIGN_KEY_CHECKS = 0;
START TRANSACTION;
SET time_zone = "+00:00";

-- Drop existing tables if they exist
DROP TABLE IF EXISTS `sms_templates`;
DROP TABLE IF EXISTS `transactions`;
DROP TABLE IF EXISTS `transaction_categories`;
DROP TABLE IF EXISTS `case_documents`;
DROP TABLE IF EXISTS `court_subcategories`;
DROP TABLE IF EXISTS `court_categories`;
DROP TABLE IF EXISTS `app_settings`;
DROP TABLE IF EXISTS `sms_logs`;
DROP TABLE IF EXISTS `contact_messages`;
DROP TABLE IF EXISTS `sms_gateway_settings`;
DROP TABLE IF EXISTS `hearings`;
DROP TABLE IF EXISTS `payments`;
DROP TABLE IF EXISTS `legal_cases`;
DROP TABLE IF EXISTS `clients`;
DROP TABLE IF EXISTS `failed_jobs`;
DROP TABLE IF EXISTS `job_batches`;
DROP TABLE IF EXISTS `jobs`;
DROP TABLE IF EXISTS `cache_locks`;
DROP TABLE IF EXISTS `cache`;
DROP TABLE IF EXISTS `sessions`;
DROP TABLE IF EXISTS `password_reset_tokens`;
DROP TABLE IF EXISTS `users`;

-- Users Table
CREATE TABLE `users` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(255) NULL,
    `role` VARCHAR(255) DEFAULT 'client',
    `email_verified_at` TIMESTAMP NULL,
    `password` VARCHAR(255) NOT NULL,
    `remember_token` VARCHAR(100) NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `users_email_unique` (`email`),
    UNIQUE KEY `users_phone_unique` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Password Reset Tokens
CREATE TABLE `password_reset_tokens` (
    `email` VARCHAR(255) NOT NULL,
    `token` VARCHAR(255) NOT NULL,
    `created_at` TIMESTAMP NULL,
    PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Sessions
CREATE TABLE `sessions` (
    `id` VARCHAR(255) NOT NULL,
    `user_id` BIGINT UNSIGNED NULL,
    `ip_address` VARCHAR(45) NULL,
    `user_agent` TEXT NULL,
    `payload` LONGTEXT NOT NULL,
    `last_activity` INT NOT NULL,
    PRIMARY KEY (`id`),
    KEY `sessions_user_id_index` (`user_id`),
    KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Cache
CREATE TABLE `cache` (
    `key` VARCHAR(255) NOT NULL,
    `value` MEDIUMTEXT NOT NULL,
    `expiration` INT NOT NULL,
    PRIMARY KEY (`key`),
    KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `cache_locks` (
    `key` VARCHAR(255) NOT NULL,
    `owner` VARCHAR(255) NOT NULL,
    `expiration` INT NOT NULL,
    PRIMARY KEY (`key`),
    KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Jobs
CREATE TABLE `jobs` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `queue` VARCHAR(255) NOT NULL,
    `payload` LONGTEXT NOT NULL,
    `attempts` TINYINT UNSIGNED NOT NULL,
    `reserved_at` INT UNSIGNED NULL,
    `available_at` INT UNSIGNED NOT NULL,
    `created_at` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id`),
    KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `job_batches` (
    `id` VARCHAR(255) NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `total_jobs` INT NOT NULL,
    `pending_jobs` INT NOT NULL,
    `failed_jobs` INT NOT NULL,
    `failed_job_ids` LONGTEXT NOT NULL,
    `options` MEDIUMTEXT NULL,
    `cancelled_at` INT NULL,
    `created_at` INT NOT NULL,
    `finished_at` INT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `failed_jobs` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `uuid` VARCHAR(255) NOT NULL,
    `connection` TEXT NOT NULL,
    `queue` TEXT NOT NULL,
    `payload` LONGTEXT NOT NULL,
    `exception` LONGTEXT NOT NULL,
    `failed_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Clients
CREATE TABLE `clients` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NULL,
    `name` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NULL,
    `address` VARCHAR(255) NULL,
    `notes` TEXT NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    KEY `clients_user_id_foreign` (`user_id`),
    CONSTRAINT `clients_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Legal Cases
CREATE TABLE `legal_cases` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `public_id` VARCHAR(255) NULL,
    `client_id` BIGINT UNSIGNED NOT NULL,
    `case_number` VARCHAR(255) NOT NULL,
    `title` VARCHAR(255) NOT NULL,
    `case_type` VARCHAR(255) NULL,
    `court_name` VARCHAR(255) NULL,
    `status` VARCHAR(255) DEFAULT 'open',
    `filing_date` DATE NULL,
    `incident_date` DATE NULL,
    `short_description` TEXT NULL,
    `plaintiff_name` VARCHAR(255) NOT NULL,
    `defendant_name` VARCHAR(255) NOT NULL,
    `plaintiff_phone` VARCHAR(255) NULL,
    `defendant_phone` VARCHAR(255) NULL,
    `next_hearing_date` DATE NULL,
    `details` TEXT NULL,
    `total_fee` DECIMAL(12, 2) DEFAULT 0,
    `paid_amount` DECIMAL(12, 2) DEFAULT 0,
    `due_amount` DECIMAL(12, 2) DEFAULT 0,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `legal_cases_case_number_unique` (`case_number`),
    UNIQUE KEY `legal_cases_public_id_unique` (`public_id`),
    KEY `legal_cases_client_id_foreign` (`client_id`),
    CONSTRAINT `legal_cases_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Payments
CREATE TABLE `payments` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `legal_case_id` BIGINT UNSIGNED NOT NULL,
    `amount` DECIMAL(12, 2) NOT NULL,
    `method` VARCHAR(255) DEFAULT 'cash',
    `paid_at` DATE NOT NULL,
    `reference` VARCHAR(255) NULL,
    `remarks` TEXT NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    KEY `payments_legal_case_id_foreign` (`legal_case_id`),
    CONSTRAINT `payments_legal_case_id_foreign` FOREIGN KEY (`legal_case_id`) REFERENCES `legal_cases` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Hearings
CREATE TABLE `hearings` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `legal_case_id` BIGINT UNSIGNED NOT NULL,
    `hearing_date` DATE NOT NULL,
    `attendance_status` VARCHAR(20) DEFAULT 'present',
    `present_name` VARCHAR(255) NULL,
    `lawyer_name_1` VARCHAR(255) NULL,
    `lawyer_name_2` VARCHAR(255) NULL,
    `total_cost` DECIMAL(12, 2) DEFAULT 0,
    `paid_amount` DECIMAL(12, 2) DEFAULT 0,
    `due_amount` DECIMAL(12, 2) DEFAULT 0,
    `payment_type` VARCHAR(20) NULL,
    `online_method` VARCHAR(20) NULL,
    `sender_number` VARCHAR(30) NULL,
    `next_status` VARCHAR(255) NULL,
    `purpose` VARCHAR(255) NULL,
    `notes` TEXT NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    KEY `hearings_legal_case_id_foreign` (`legal_case_id`),
    CONSTRAINT `hearings_legal_case_id_foreign` FOREIGN KEY (`legal_case_id`) REFERENCES `legal_cases` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- SMS Gateway Settings
CREATE TABLE `sms_gateway_settings` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `provider_name` VARCHAR(255) NOT NULL,
    `api_url` VARCHAR(255) NOT NULL,
    `api_key` VARCHAR(255) NOT NULL,
    `sender_id` VARCHAR(255) NULL,
    `is_active` TINYINT(1) DEFAULT 1,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Contact Messages
CREATE TABLE `contact_messages` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(255) NULL,
    `email` VARCHAR(255) NULL,
    `subject` VARCHAR(255) NULL,
    `message` TEXT NOT NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- SMS Logs
CREATE TABLE `sms_logs` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `legal_case_id` BIGINT UNSIGNED NULL,
    `phone` VARCHAR(255) NOT NULL,
    `message` TEXT NOT NULL,
    `type` VARCHAR(255) DEFAULT 'general',
    `sent_at` TIMESTAMP NULL,
    `success` TINYINT(1) DEFAULT 0,
    `response` TEXT NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    KEY `sms_logs_legal_case_id_foreign` (`legal_case_id`),
    CONSTRAINT `sms_logs_legal_case_id_foreign` FOREIGN KEY (`legal_case_id`) REFERENCES `legal_cases` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- App Settings
CREATE TABLE `app_settings` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `setting_key` VARCHAR(255) NOT NULL,
    `setting_value` LONGTEXT NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `app_settings_setting_key_unique` (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Court Categories
CREATE TABLE `court_categories` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name_bn` VARCHAR(255) NOT NULL,
    `name_en` VARCHAR(255) NULL,
    `sort_order` INT UNSIGNED DEFAULT 0,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Court Subcategories
CREATE TABLE `court_subcategories` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `court_category_id` BIGINT UNSIGNED NOT NULL,
    `name_bn` VARCHAR(255) NOT NULL,
    `name_en` VARCHAR(255) NULL,
    `sort_order` INT UNSIGNED DEFAULT 0,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    KEY `court_subcategories_court_category_id_foreign` (`court_category_id`),
    CONSTRAINT `court_subcategories_court_category_id_foreign` FOREIGN KEY (`court_category_id`) REFERENCES `court_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Case Documents
CREATE TABLE `case_documents` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `legal_case_id` BIGINT UNSIGNED NOT NULL,
    `file_name` VARCHAR(255) NOT NULL,
    `file_path` VARCHAR(255) NOT NULL,
    `mime_type` VARCHAR(255) NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    KEY `case_documents_legal_case_id_foreign` (`legal_case_id`),
    CONSTRAINT `case_documents_legal_case_id_foreign` FOREIGN KEY (`legal_case_id`) REFERENCES `legal_cases` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Transaction Categories
CREATE TABLE `transaction_categories` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(255) NOT NULL,
    `type` VARCHAR(20) DEFAULT 'expense',
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Transactions
CREATE TABLE `transactions` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `type` VARCHAR(20) NOT NULL,
    `amount` DECIMAL(12, 2) NOT NULL,
    `transaction_category_id` BIGINT UNSIGNED NULL,
    `from_account` VARCHAR(255) NULL,
    `to_account` VARCHAR(255) NULL,
    `transacted_at` DATE NOT NULL,
    `note` TEXT NULL,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    KEY `transactions_transaction_category_id_foreign` (`transaction_category_id`),
    CONSTRAINT `transactions_transaction_category_id_foreign` FOREIGN KEY (`transaction_category_id`) REFERENCES `transaction_categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- SMS Templates
CREATE TABLE `sms_templates` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `type` VARCHAR(255) NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `template` TEXT NOT NULL,
    `is_active` TINYINT(1) DEFAULT 1,
    `created_at` TIMESTAMP NULL,
    `updated_at` TIMESTAMP NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `sms_templates_type_unique` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert Default Court Categories
INSERT INTO `court_categories` (`id`, `name_bn`, `name_en`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'জেলা জজ আদালত', 'District Judge Court', 1, NOW(), NOW()),
(2, 'চীফ জুডিশিয়াল ম্যাজিস্ট্রেট আদালত', 'Chief Judicial Magistrate Court', 2, NOW(), NOW()),
(3, 'ট্রাইব্যুনালসমূহ', 'Tribunals', 3, NOW(), NOW());

-- Insert Default Court Subcategories
INSERT INTO `court_subcategories` (`court_category_id`, `name_bn`, `name_en`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'অতিরিক্ত জেলা জজ আদালত', 'Additional District Judge Court', 1, NOW(), NOW()),
(1, 'যুগ্ম জেলা জজ আদালত', 'Joint District Judge Court', 2, NOW(), NOW()),
(1, 'সিনিয়র সহকারী জজ আদালত', 'Senior Assistant Judge Court', 3, NOW(), NOW()),
(1, 'সহকারী জজ আদালত', 'Assistant Judge Court', 4, NOW(), NOW()),
(2, 'অতিরিক্ত চীফ জুডিশিয়াল ম্যাজিস্ট্রেট আদালত', 'Additional Chief Judicial Magistrate Court', 1, NOW(), NOW()),
(2, 'সিনিয়র জুডিশিয়াল ম্যাজিস্ট্রেট আদালত', 'Senior Judicial Magistrate Court', 2, NOW(), NOW()),
(2, 'জুডিশিয়াল ম্যাজিস্ট্রেট আদালত', 'Judicial Magistrate Court', 3, NOW(), NOW()),
(3, 'নারী ও শিশু নির্যাতন দমন ট্রাইব্যুনাল', 'Women and Children Repression Prevention Tribunal', 1, NOW(), NOW()),
(3, 'দ্রুত বিচার ট্রাইব্যুনাল', 'Speedy Trial Tribunal', 2, NOW(), NOW()),
(3, 'জননিরাপত্তা বিঘ্নকারী অপরাধ দমন ট্রাইব্যুনাল', 'Public Safety Disruption Crime Suppression Tribunal', 3, NOW(), NOW()),
(3, 'সাইবার ট্রাইব্যুনাল', 'Cyber Tribunal', 4, NOW(), NOW());

SET FOREIGN_KEY_CHECKS = 1;
COMMIT;
