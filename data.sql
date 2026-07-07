-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 06, 2026 at 08:52 AM
-- Server version: 8.0.44-0ubuntu0.24.04.2
-- PHP Version: 8.2.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bottega_backend`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `address_line1` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_line2` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `landmark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `zipcode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_type` enum('home','office','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` decimal(10,8) NOT NULL,
  `longitude` decimal(11,8) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `address_line1`, `address_line2`, `city`, `landmark`, `state`, `zipcode`, `mobile`, `address_type`, `country`, `country_code`, `latitude`, `longitude`, `created_at`, `updated_at`) VALUES
(1, 6, 'Atulya IT Park, Bhanwar Kuwa, Indore, Madhya Pradesh', NULL, 'Indore', 'Atulya IT Park', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.68695740, 75.87139629, '2026-06-13 11:11:03', '2026-06-13 11:11:03'),
(2, 6, 'Atulya IT Park, Bhanwar Kuwa, Indore, Madhya Pradesh', NULL, 'Indore', 'Atulya IT Park', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.68699761, 75.87122396, '2026-06-13 12:59:02', '2026-06-13 12:59:02'),
(3, 6, 'Atulya IT Park, Bhanwar Kuwa, Indore, Madhya Pradesh', NULL, 'Indore', 'Atulya IT Park', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.68699885, 75.87122530, '2026-06-16 06:43:52', '2026-06-16 06:43:52'),
(4, 6, '603, Bhanwar Kuwa, Indore, Madhya Pradesh', NULL, 'Indore', '603', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.68774589, 75.87117400, '2026-06-16 07:10:38', '2026-06-16 07:10:38'),
(5, 6, 'Atulya IT Park, Bhanwar Kuwa, Indore, Madhya Pradesh', NULL, 'Indore', 'Atulya IT Park', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.68722807, 75.87142177, '2026-06-16 09:12:03', '2026-06-16 09:12:03'),
(6, 6, 'MVWW+F42, Musakhedi, Indore, Madhya Pradesh', NULL, 'Indore', 'MVWW+F42', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.69768470, 75.89473151, '2026-07-01 07:26:44', '2026-07-01 07:26:44'),
(7, 6, 'PV6R+M58, Lalaram Nagar, Indore, Madhya Pradesh', NULL, 'Indore', 'PV6R+M58', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.71142697, 75.89019991, '2026-07-01 07:30:56', '2026-07-01 07:30:56'),
(8, 6, 'Semliya Chau Rd, Sahu Khedi, Madhya Pradesh', NULL, 'Sahu Khedi', 'Semliya Chau Road', 'Madhya Pradesh', '452016', '+918989500336', 'home', 'India', 'IN', 22.75973837, 76.01427488, '2026-07-01 08:19:50', '2026-07-01 08:19:50'),
(9, 6, '17, Musakhedi, Indore, Madhya Pradesh', NULL, 'Indore', '17', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.69393674, 75.90786126, '2026-07-01 08:24:16', '2026-07-01 08:24:16'),
(10, 6, 'Kalindi Kunj, Kalindi Kunj, Indore, Madhya Pradesh', NULL, 'Indore', 'Kalindi Kunj', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.70007905, 75.91268353, '2026-07-01 08:27:02', '2026-07-01 08:27:02'),
(11, 6, '18, Pagnis Paga, Indore, Madhya Pradesh', NULL, 'Indore', '18', 'Madhya Pradesh', '452007', '+918989500336', 'home', 'India', 'IN', 22.70999067, 75.85855488, '2026-07-03 05:21:42', '2026-07-03 05:21:42'),
(12, 6, 'Atulya IT Park, Bhanwar Kuwa, Indore, Madhya Pradesh', NULL, 'Indore', 'Atulya IT Park', 'Madhya Pradesh', '452001', '+918989500336', 'home', 'India', 'IN', 22.68697782, 75.87122262, '2026-07-06 07:06:24', '2026-07-06 07:06:24');

-- --------------------------------------------------------

--
-- Table structure for table `app_notifications`
--

CREATE TABLE `app_notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `store_id` bigint UNSIGNED DEFAULT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `sent_to` enum('admin','customer','seller') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint UNSIGNED NOT NULL,
  `type` enum('product','category','brand','custom') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `scope_type` enum('global','category') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'global',
  `scope_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `brand_id` bigint UNSIGNED DEFAULT NULL,
  `position` enum('top','carousel') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `visibility_status` enum('published','draft') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `display_order` int NOT NULL DEFAULT '0',
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `type`, `scope_type`, `scope_id`, `title`, `slug`, `custom_url`, `product_id`, `category_id`, `brand_id`, `position`, `visibility_status`, `display_order`, `metadata`, `created_at`, `updated_at`) VALUES
(1, 'product', 'global', NULL, 'Banner 1', 'banner-1-1', NULL, 2, NULL, NULL, 'top', 'published', 0, NULL, '2026-06-13 14:11:03', '2026-06-13 14:12:38');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `scope_type` enum('global','category') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'global',
  `scope_id` bigint UNSIGNED DEFAULT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `uuid`, `scope_type`, `scope_id`, `slug`, `title`, `description`, `status`, `metadata`, `created_at`, `updated_at`) VALUES
(1, '6ce4b02d-da00-4057-a192-67c815b5dd4b', 'global', NULL, 'skybags-1', 'SkyBags', 'SkyBags', 'active', NULL, '2026-06-10 09:42:26', '2026-06-10 09:43:00'),
(2, 'dce0d537-87d0-4514-97ab-b70f4a29192a', 'category', 4, 'campus', 'Campus', 'Campus', 'active', NULL, '2026-06-10 10:27:40', '2026-06-10 10:27:40');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('bottega_cache_currency_symbol', 's:1:\"$\";', 1783400889),
('bottega_cache_seller:1:subscription:current', 'O:29:\"App\\Models\\SellerSubscription\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:20:\"seller_subscriptions\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:9:{s:2:\"id\";i:1;s:9:\"seller_id\";i:1;s:7:\"plan_id\";i:1;s:6:\"status\";s:6:\"active\";s:10:\"start_date\";s:19:\"2026-06-10 16:01:41\";s:8:\"end_date\";N;s:10:\"price_paid\";s:4:\"0.00\";s:10:\"created_at\";s:19:\"2026-06-10 16:01:41\";s:10:\"updated_at\";s:19:\"2026-06-10 16:01:41\";}s:11:\"\0*\0original\";a:9:{s:2:\"id\";i:1;s:9:\"seller_id\";i:1;s:7:\"plan_id\";i:1;s:6:\"status\";s:6:\"active\";s:10:\"start_date\";s:19:\"2026-06-10 16:01:41\";s:8:\"end_date\";N;s:10:\"price_paid\";s:4:\"0.00\";s:10:\"created_at\";s:19:\"2026-06-10 16:01:41\";s:10:\"updated_at\";s:19:\"2026-06-10 16:01:41\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:4:{s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"price_paid\";s:9:\"decimal:2\";s:6:\"status\";s:51:\"App\\Enums\\Subscription\\SellerSubscriptionStatusEnum\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:3:{s:4:\"plan\";O:27:\"App\\Models\\SubscriptionPlan\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:18:\"subscription_plans\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:1;s:4:\"name\";s:5:\"basic\";s:11:\"description\";s:10:\"basic plan\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_type\";s:9:\"unlimited\";s:13:\"duration_days\";N;s:7:\"is_free\";i:1;s:10:\"is_default\";i:0;s:14:\"is_recommended\";i:0;s:6:\"status\";i:1;s:10:\"created_at\";s:19:\"2026-06-09 18:34:26\";s:10:\"updated_at\";s:19:\"2026-06-09 18:34:26\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:1;s:4:\"name\";s:5:\"basic\";s:11:\"description\";s:10:\"basic plan\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_type\";s:9:\"unlimited\";s:13:\"duration_days\";N;s:7:\"is_free\";i:1;s:10:\"is_default\";i:0;s:14:\"is_recommended\";i:0;s:6:\"status\";i:1;s:10:\"created_at\";s:19:\"2026-06-09 18:34:26\";s:10:\"updated_at\";s:19:\"2026-06-09 18:34:26\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:5:{s:5:\"price\";s:9:\"decimal:2\";s:7:\"is_free\";s:7:\"boolean\";s:10:\"is_default\";s:7:\"boolean\";s:14:\"is_recommended\";s:7:\"boolean\";s:6:\"status\";s:7:\"boolean\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:6:\"limits\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:4:{i:0;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:1;s:7:\"plan_id\";i:1;s:3:\"key\";s:11:\"store_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:1;s:7:\"plan_id\";i:1;s:3:\"key\";s:11:\"store_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:1;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:2;s:7:\"plan_id\";i:1;s:3:\"key\";s:13:\"product_limit\";s:5:\"value\";i:10;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:2;s:7:\"plan_id\";i:1;s:3:\"key\";s:13:\"product_limit\";s:5:\"value\";i:10;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:2;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:3;s:7:\"plan_id\";i:1;s:3:\"key\";s:10:\"role_limit\";s:5:\"value\";i:2;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:3;s:7:\"plan_id\";i:1;s:3:\"key\";s:10:\"role_limit\";s:5:\"value\";i:2;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:3;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:4;s:7:\"plan_id\";i:1;s:3:\"key\";s:17:\"system_user_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:4;s:7:\"plan_id\";i:1;s:3:\"key\";s:17:\"system_user_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:5:\"price\";i:3;s:13:\"duration_type\";i:4;s:13:\"duration_days\";i:5;s:7:\"is_free\";i:6;s:10:\"is_default\";i:7;s:14:\"is_recommended\";i:8;s:6:\"status\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}s:8:\"snapshot\";O:37:\"App\\Models\\SellerSubscriptionSnapshot\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:29:\"seller_subscription_snapshots\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:8:{s:2:\"id\";i:1;s:22:\"seller_subscription_id\";i:1;s:9:\"plan_name\";s:5:\"basic\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_days\";N;s:11:\"limits_json\";s:80:\"{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}\";s:10:\"created_at\";s:19:\"2026-06-10 16:01:41\";s:10:\"updated_at\";s:19:\"2026-06-10 16:01:41\";}s:11:\"\0*\0original\";a:8:{s:2:\"id\";i:1;s:22:\"seller_subscription_id\";i:1;s:9:\"plan_name\";s:5:\"basic\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_days\";N;s:11:\"limits_json\";s:80:\"{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}\";s:10:\"created_at\";s:19:\"2026-06-10 16:01:41\";s:10:\"updated_at\";s:19:\"2026-06-10 16:01:41\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:11:\"limits_json\";s:5:\"array\";s:5:\"price\";s:9:\"decimal:2\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:5:{i:0;s:22:\"seller_subscription_id\";i:1;s:9:\"plan_name\";i:2;s:5:\"price\";i:3;s:13:\"duration_days\";i:4;s:11:\"limits_json\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}s:12:\"transactions\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:34:\"App\\Models\\SubscriptionTransaction\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:25:\"subscription_transactions\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:11:{s:2:\"id\";i:1;s:4:\"uuid\";s:36:\"ee44567d-7245-4441-999b-6e938cec898d\";s:9:\"seller_id\";i:1;s:22:\"seller_subscription_id\";i:1;s:7:\"plan_id\";i:1;s:15:\"payment_gateway\";s:4:\"FREE\";s:14:\"transaction_id\";s:4:\"FREE\";s:6:\"amount\";s:4:\"0.00\";s:6:\"status\";s:9:\"completed\";s:10:\"created_at\";s:19:\"2026-06-10 16:01:41\";s:10:\"updated_at\";s:19:\"2026-06-10 16:01:41\";}s:11:\"\0*\0original\";a:11:{s:2:\"id\";i:1;s:4:\"uuid\";s:36:\"ee44567d-7245-4441-999b-6e938cec898d\";s:9:\"seller_id\";i:1;s:22:\"seller_subscription_id\";i:1;s:7:\"plan_id\";i:1;s:15:\"payment_gateway\";s:4:\"FREE\";s:14:\"transaction_id\";s:4:\"FREE\";s:6:\"amount\";s:4:\"0.00\";s:6:\"status\";s:9:\"completed\";s:10:\"created_at\";s:19:\"2026-06-10 16:01:41\";s:10:\"updated_at\";s:19:\"2026-06-10 16:01:41\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:1:{s:6:\"amount\";s:9:\"decimal:2\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:8:{i:0;s:4:\"uuid\";i:1;s:9:\"seller_id\";i:2;s:22:\"seller_subscription_id\";i:3;s:7:\"plan_id\";i:4;s:15:\"payment_gateway\";i:5;s:14:\"transaction_id\";i:6;s:6:\"amount\";i:7;s:6:\"status\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:6:{i:0;s:9:\"seller_id\";i:1;s:7:\"plan_id\";i:2;s:6:\"status\";i:3;s:10:\"start_date\";i:4;s:8:\"end_date\";i:5;s:10:\"price_paid\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}', 1783327974),
('bottega_cache_seller:2:subscription:current', 'O:29:\"App\\Models\\SellerSubscription\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:20:\"seller_subscriptions\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:9:{s:2:\"id\";i:2;s:9:\"seller_id\";i:2;s:7:\"plan_id\";i:1;s:6:\"status\";s:6:\"active\";s:10:\"start_date\";s:19:\"2026-06-10 16:05:47\";s:8:\"end_date\";N;s:10:\"price_paid\";s:4:\"0.00\";s:10:\"created_at\";s:19:\"2026-06-10 16:05:47\";s:10:\"updated_at\";s:19:\"2026-06-10 16:05:47\";}s:11:\"\0*\0original\";a:9:{s:2:\"id\";i:2;s:9:\"seller_id\";i:2;s:7:\"plan_id\";i:1;s:6:\"status\";s:6:\"active\";s:10:\"start_date\";s:19:\"2026-06-10 16:05:47\";s:8:\"end_date\";N;s:10:\"price_paid\";s:4:\"0.00\";s:10:\"created_at\";s:19:\"2026-06-10 16:05:47\";s:10:\"updated_at\";s:19:\"2026-06-10 16:05:47\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:4:{s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"price_paid\";s:9:\"decimal:2\";s:6:\"status\";s:51:\"App\\Enums\\Subscription\\SellerSubscriptionStatusEnum\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:3:{s:4:\"plan\";O:27:\"App\\Models\\SubscriptionPlan\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:18:\"subscription_plans\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:1;s:4:\"name\";s:5:\"basic\";s:11:\"description\";s:10:\"basic plan\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_type\";s:9:\"unlimited\";s:13:\"duration_days\";N;s:7:\"is_free\";i:1;s:10:\"is_default\";i:0;s:14:\"is_recommended\";i:0;s:6:\"status\";i:1;s:10:\"created_at\";s:19:\"2026-06-09 18:34:26\";s:10:\"updated_at\";s:19:\"2026-06-09 18:34:26\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:1;s:4:\"name\";s:5:\"basic\";s:11:\"description\";s:10:\"basic plan\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_type\";s:9:\"unlimited\";s:13:\"duration_days\";N;s:7:\"is_free\";i:1;s:10:\"is_default\";i:0;s:14:\"is_recommended\";i:0;s:6:\"status\";i:1;s:10:\"created_at\";s:19:\"2026-06-09 18:34:26\";s:10:\"updated_at\";s:19:\"2026-06-09 18:34:26\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:5:{s:5:\"price\";s:9:\"decimal:2\";s:7:\"is_free\";s:7:\"boolean\";s:10:\"is_default\";s:7:\"boolean\";s:14:\"is_recommended\";s:7:\"boolean\";s:6:\"status\";s:7:\"boolean\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:6:\"limits\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:4:{i:0;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:1;s:7:\"plan_id\";i:1;s:3:\"key\";s:11:\"store_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:1;s:7:\"plan_id\";i:1;s:3:\"key\";s:11:\"store_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:1;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:2;s:7:\"plan_id\";i:1;s:3:\"key\";s:13:\"product_limit\";s:5:\"value\";i:10;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:2;s:7:\"plan_id\";i:1;s:3:\"key\";s:13:\"product_limit\";s:5:\"value\";i:10;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:2;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:3;s:7:\"plan_id\";i:1;s:3:\"key\";s:10:\"role_limit\";s:5:\"value\";i:2;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:3;s:7:\"plan_id\";i:1;s:3:\"key\";s:10:\"role_limit\";s:5:\"value\";i:2;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:3;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:4;s:7:\"plan_id\";i:1;s:3:\"key\";s:17:\"system_user_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:4;s:7:\"plan_id\";i:1;s:3:\"key\";s:17:\"system_user_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:5:\"price\";i:3;s:13:\"duration_type\";i:4;s:13:\"duration_days\";i:5;s:7:\"is_free\";i:6;s:10:\"is_default\";i:7;s:14:\"is_recommended\";i:8;s:6:\"status\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}s:8:\"snapshot\";O:37:\"App\\Models\\SellerSubscriptionSnapshot\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:29:\"seller_subscription_snapshots\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:8:{s:2:\"id\";i:2;s:22:\"seller_subscription_id\";i:2;s:9:\"plan_name\";s:5:\"basic\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_days\";N;s:11:\"limits_json\";s:80:\"{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}\";s:10:\"created_at\";s:19:\"2026-06-10 16:05:47\";s:10:\"updated_at\";s:19:\"2026-06-10 16:05:47\";}s:11:\"\0*\0original\";a:8:{s:2:\"id\";i:2;s:22:\"seller_subscription_id\";i:2;s:9:\"plan_name\";s:5:\"basic\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_days\";N;s:11:\"limits_json\";s:80:\"{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}\";s:10:\"created_at\";s:19:\"2026-06-10 16:05:47\";s:10:\"updated_at\";s:19:\"2026-06-10 16:05:47\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:11:\"limits_json\";s:5:\"array\";s:5:\"price\";s:9:\"decimal:2\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:5:{i:0;s:22:\"seller_subscription_id\";i:1;s:9:\"plan_name\";i:2;s:5:\"price\";i:3;s:13:\"duration_days\";i:4;s:11:\"limits_json\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}s:12:\"transactions\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:34:\"App\\Models\\SubscriptionTransaction\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:25:\"subscription_transactions\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:11:{s:2:\"id\";i:2;s:4:\"uuid\";s:36:\"a0969ff4-7f90-4953-b67b-8070342ffb8d\";s:9:\"seller_id\";i:2;s:22:\"seller_subscription_id\";i:2;s:7:\"plan_id\";i:1;s:15:\"payment_gateway\";s:4:\"FREE\";s:14:\"transaction_id\";s:4:\"FREE\";s:6:\"amount\";s:4:\"0.00\";s:6:\"status\";s:9:\"completed\";s:10:\"created_at\";s:19:\"2026-06-10 16:05:47\";s:10:\"updated_at\";s:19:\"2026-06-10 16:05:47\";}s:11:\"\0*\0original\";a:11:{s:2:\"id\";i:2;s:4:\"uuid\";s:36:\"a0969ff4-7f90-4953-b67b-8070342ffb8d\";s:9:\"seller_id\";i:2;s:22:\"seller_subscription_id\";i:2;s:7:\"plan_id\";i:1;s:15:\"payment_gateway\";s:4:\"FREE\";s:14:\"transaction_id\";s:4:\"FREE\";s:6:\"amount\";s:4:\"0.00\";s:6:\"status\";s:9:\"completed\";s:10:\"created_at\";s:19:\"2026-06-10 16:05:47\";s:10:\"updated_at\";s:19:\"2026-06-10 16:05:47\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:1:{s:6:\"amount\";s:9:\"decimal:2\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:8:{i:0;s:4:\"uuid\";i:1;s:9:\"seller_id\";i:2;s:22:\"seller_subscription_id\";i:3;s:7:\"plan_id\";i:4;s:15:\"payment_gateway\";i:5;s:14:\"transaction_id\";i:6;s:6:\"amount\";i:7;s:6:\"status\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:6:{i:0;s:9:\"seller_id\";i:1;s:7:\"plan_id\";i:2;s:6:\"status\";i:3;s:10:\"start_date\";i:4;s:8:\"end_date\";i:5;s:10:\"price_paid\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}', 1781089403),
('bottega_cache_seller:5:subscription:current', 'O:29:\"App\\Models\\SellerSubscription\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:20:\"seller_subscriptions\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:9:{s:2:\"id\";i:3;s:9:\"seller_id\";i:5;s:7:\"plan_id\";i:1;s:6:\"status\";s:6:\"active\";s:10:\"start_date\";s:19:\"2026-07-06 11:33:50\";s:8:\"end_date\";N;s:10:\"price_paid\";s:4:\"0.00\";s:10:\"created_at\";s:19:\"2026-07-06 11:33:50\";s:10:\"updated_at\";s:19:\"2026-07-06 11:33:50\";}s:11:\"\0*\0original\";a:9:{s:2:\"id\";i:3;s:9:\"seller_id\";i:5;s:7:\"plan_id\";i:1;s:6:\"status\";s:6:\"active\";s:10:\"start_date\";s:19:\"2026-07-06 11:33:50\";s:8:\"end_date\";N;s:10:\"price_paid\";s:4:\"0.00\";s:10:\"created_at\";s:19:\"2026-07-06 11:33:50\";s:10:\"updated_at\";s:19:\"2026-07-06 11:33:50\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:4:{s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"price_paid\";s:9:\"decimal:2\";s:6:\"status\";s:51:\"App\\Enums\\Subscription\\SellerSubscriptionStatusEnum\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:3:{s:4:\"plan\";O:27:\"App\\Models\\SubscriptionPlan\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:18:\"subscription_plans\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:1;s:4:\"name\";s:5:\"basic\";s:11:\"description\";s:10:\"basic plan\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_type\";s:9:\"unlimited\";s:13:\"duration_days\";N;s:7:\"is_free\";i:1;s:10:\"is_default\";i:0;s:14:\"is_recommended\";i:0;s:6:\"status\";i:1;s:10:\"created_at\";s:19:\"2026-06-09 18:34:26\";s:10:\"updated_at\";s:19:\"2026-06-09 18:34:26\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:1;s:4:\"name\";s:5:\"basic\";s:11:\"description\";s:10:\"basic plan\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_type\";s:9:\"unlimited\";s:13:\"duration_days\";N;s:7:\"is_free\";i:1;s:10:\"is_default\";i:0;s:14:\"is_recommended\";i:0;s:6:\"status\";i:1;s:10:\"created_at\";s:19:\"2026-06-09 18:34:26\";s:10:\"updated_at\";s:19:\"2026-06-09 18:34:26\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:5:{s:5:\"price\";s:9:\"decimal:2\";s:7:\"is_free\";s:7:\"boolean\";s:10:\"is_default\";s:7:\"boolean\";s:14:\"is_recommended\";s:7:\"boolean\";s:6:\"status\";s:7:\"boolean\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:6:\"limits\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:4:{i:0;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:1;s:7:\"plan_id\";i:1;s:3:\"key\";s:11:\"store_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:1;s:7:\"plan_id\";i:1;s:3:\"key\";s:11:\"store_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:1;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:2;s:7:\"plan_id\";i:1;s:3:\"key\";s:13:\"product_limit\";s:5:\"value\";i:10;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:2;s:7:\"plan_id\";i:1;s:3:\"key\";s:13:\"product_limit\";s:5:\"value\";i:10;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:2;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:3;s:7:\"plan_id\";i:1;s:3:\"key\";s:10:\"role_limit\";s:5:\"value\";i:2;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:3;s:7:\"plan_id\";i:1;s:3:\"key\";s:10:\"role_limit\";s:5:\"value\";i:2;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:3;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:4;s:7:\"plan_id\";i:1;s:3:\"key\";s:17:\"system_user_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:4;s:7:\"plan_id\";i:1;s:3:\"key\";s:17:\"system_user_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:5:\"price\";i:3;s:13:\"duration_type\";i:4;s:13:\"duration_days\";i:5;s:7:\"is_free\";i:6;s:10:\"is_default\";i:7;s:14:\"is_recommended\";i:8;s:6:\"status\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}s:8:\"snapshot\";O:37:\"App\\Models\\SellerSubscriptionSnapshot\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:29:\"seller_subscription_snapshots\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:8:{s:2:\"id\";i:3;s:22:\"seller_subscription_id\";i:3;s:9:\"plan_name\";s:5:\"basic\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_days\";N;s:11:\"limits_json\";s:80:\"{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}\";s:10:\"created_at\";s:19:\"2026-07-06 11:33:50\";s:10:\"updated_at\";s:19:\"2026-07-06 11:33:50\";}s:11:\"\0*\0original\";a:8:{s:2:\"id\";i:3;s:22:\"seller_subscription_id\";i:3;s:9:\"plan_name\";s:5:\"basic\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_days\";N;s:11:\"limits_json\";s:80:\"{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}\";s:10:\"created_at\";s:19:\"2026-07-06 11:33:50\";s:10:\"updated_at\";s:19:\"2026-07-06 11:33:50\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:11:\"limits_json\";s:5:\"array\";s:5:\"price\";s:9:\"decimal:2\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:5:{i:0;s:22:\"seller_subscription_id\";i:1;s:9:\"plan_name\";i:2;s:5:\"price\";i:3;s:13:\"duration_days\";i:4;s:11:\"limits_json\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}s:12:\"transactions\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:34:\"App\\Models\\SubscriptionTransaction\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:25:\"subscription_transactions\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:11:{s:2:\"id\";i:3;s:4:\"uuid\";s:36:\"56538954-498e-4a74-95be-4f26cc109e8b\";s:9:\"seller_id\";i:5;s:22:\"seller_subscription_id\";i:3;s:7:\"plan_id\";i:1;s:15:\"payment_gateway\";s:6:\"wallet\";s:14:\"transaction_id\";s:4:\"FREE\";s:6:\"amount\";s:4:\"0.00\";s:6:\"status\";s:9:\"completed\";s:10:\"created_at\";s:19:\"2026-07-06 11:33:50\";s:10:\"updated_at\";s:19:\"2026-07-06 11:33:50\";}s:11:\"\0*\0original\";a:11:{s:2:\"id\";i:3;s:4:\"uuid\";s:36:\"56538954-498e-4a74-95be-4f26cc109e8b\";s:9:\"seller_id\";i:5;s:22:\"seller_subscription_id\";i:3;s:7:\"plan_id\";i:1;s:15:\"payment_gateway\";s:6:\"wallet\";s:14:\"transaction_id\";s:4:\"FREE\";s:6:\"amount\";s:4:\"0.00\";s:6:\"status\";s:9:\"completed\";s:10:\"created_at\";s:19:\"2026-07-06 11:33:50\";s:10:\"updated_at\";s:19:\"2026-07-06 11:33:50\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:1:{s:6:\"amount\";s:9:\"decimal:2\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:8:{i:0;s:4:\"uuid\";i:1;s:9:\"seller_id\";i:2;s:22:\"seller_subscription_id\";i:3;s:7:\"plan_id\";i:4;s:15:\"payment_gateway\";i:5;s:14:\"transaction_id\";i:6;s:6:\"amount\";i:7;s:6:\"status\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:6:{i:0;s:9:\"seller_id\";i:1;s:7:\"plan_id\";i:2;s:6:\"status\";i:3;s:10:\"start_date\";i:4;s:8:\"end_date\";i:5;s:10:\"price_paid\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}', 1783320023),
('bottega_cache_settings:app', 'a:6:{s:20:\"customerAppstoreLink\";s:0:\"\";s:21:\"customerPlaystoreLink\";s:0:\"\";s:17:\"customerAppScheme\";s:0:\"\";s:18:\"sellerAppstoreLink\";s:0:\"\";s:19:\"sellerPlaystoreLink\";s:0:\"\";s:15:\"sellerAppScheme\";s:0:\"\";}', 2096364912),
('bottega_cache_settings:authentication', 'a:27:{s:9:\"customSms\";b:0;s:12:\"customSmsUrl\";s:0:\"\";s:15:\"customSmsMethod\";s:0:\"\";s:22:\"googleRecaptchaSiteKey\";s:0:\"\";s:24:\"customSmsTokenAccountSid\";s:0:\"\";s:18:\"customSmsAuthToken\";s:0:\"\";s:23:\"customSmsTextFormatData\";s:0:\"\";s:18:\"customSmsHeaderKey\";a:0:{}s:20:\"customSmsHeaderValue\";a:0:{}s:18:\"customSmsParamsKey\";a:0:{}s:20:\"customSmsParamsValue\";a:0:{}s:16:\"customSmsBodyKey\";a:0:{}s:18:\"customSmsBodyValue\";a:0:{}s:8:\"firebase\";b:1;s:14:\"fireBaseApiKey\";s:39:\"AIzaSyAOeTX26g8nUfPD6FBM59F5DXplnHmpo98\";s:18:\"fireBaseAuthDomain\";s:35:\"bottega-flutter-app.firebaseapp.com\";s:19:\"fireBaseDatabaseURL\";s:55:\"https://bottega-flutter-app-default-rtdb.firebaseio.com\";s:17:\"fireBaseProjectId\";s:19:\"bottega-flutter-app\";s:21:\"fireBaseStorageBucket\";s:39:\"bottega-flutter-app.firebasestorage.app\";s:25:\"fireBaseMessagingSenderId\";s:12:\"779957576924\";s:13:\"fireBaseAppId\";s:41:\"1:779957576924:web:27280069dad76a2b4ac019\";s:21:\"fireBaseMeasurementId\";s:12:\"G-N4Q8ZJRDLS\";s:10:\"appleLogin\";b:1;s:11:\"googleLogin\";b:1;s:13:\"facebookLogin\";b:0;s:12:\"googleApiKey\";s:39:\"AIzaSyBb731kbZuwAtV2BzNH-zcxbeujTzyJIUM\";s:10:\"smsGateway\";s:0:\"\";}', 2097137895),
('bottega_cache_settings:delivery_boy', 'a:2:{s:14:\"termsCondition\";s:0:\"\";s:13:\"privacyPolicy\";s:0:\"\";}', 2097134115),
('bottega_cache_settings:email', 'a:6:{s:8:\"smtpHost\";s:14:\"smtp.gmail.com\";s:8:\"smtpPort\";s:3:\"465\";s:9:\"smtpEmail\";s:24:\"shrinkcomparag@gmail.com\";s:12:\"smtpPassword\";s:19:\"glgt ztki zvkn azif\";s:14:\"smtpEncryption\";s:3:\"ssl\";s:15:\"smtpContentType\";s:4:\"text\";}', 2097143053),
('bottega_cache_settings:home_general_settings', 'a:8:{s:5:\"title\";s:14:\"popular search\";s:12:\"searchLabels\";a:3:{i:0;s:22:\"search_for_electronics\";i:1;s:20:\"search_for_furniture\";i:2;s:27:\"search_for_daily_essentials\";}s:14:\"backgroundType\";s:0:\"\";s:15:\"backgroundColor\";s:7:\"#135345\";s:15:\"backgroundImage\";s:0:\"\";s:9:\"fontColor\";s:7:\"#ebede7\";s:4:\"icon\";s:62:\"settings/6a33a0ca6c140-6a2905ae0ab30-bottega-favicon-96x96.png\";s:10:\"activeIcon\";s:62:\"settings/6a33a0ca75a34-6a2905ae0f82e-bottega-favicon-96x96.png\";}', 2097128394),
('bottega_cache_settings:notification', 'a:3:{s:17:\"firebaseProjectId\";s:19:\"bottega-flutter-app\";s:18:\"serviceAccountFile\";s:34:\"settings/service-account-file.json\";s:8:\"vapIdKey\";s:0:\"\";}', 2096433525),
('bottega_cache_settings:payment', 'a:33:{s:13:\"stripePayment\";b:0;s:17:\"stripePaymentMode\";s:4:\"test\";s:20:\"stripePublishableKey\";s:0:\"\";s:15:\"stripeSecretKey\";s:0:\"\";s:24:\"stripePaymentEndpointUrl\";s:48:\"https://bottega.shrinkcom.com/api/stripe/webhook\";s:22:\"stripeWebhookSecretKey\";s:0:\"\";s:18:\"stripeCurrencyCode\";s:3:\"USD\";s:15:\"razorpayPayment\";b:0;s:19:\"razorpayPaymentMode\";s:4:\"test\";s:13:\"razorpayKeyId\";s:0:\"\";s:17:\"razorpaySecretKey\";s:0:\"\";s:21:\"razorpayWebhookSecret\";s:0:\"\";s:15:\"paystackPayment\";b:0;s:19:\"paystackPaymentMode\";s:4:\"test\";s:17:\"paystackPublicKey\";s:0:\"\";s:17:\"paystackSecretKey\";s:0:\"\";s:21:\"paystackWebhookSecret\";s:0:\"\";s:20:\"paystackCurrencyCode\";s:3:\"NGN\";s:13:\"walletPayment\";b:1;s:3:\"cod\";b:1;s:18:\"directBankTransfer\";b:0;s:15:\"bankAccountName\";s:0:\"\";s:17:\"bankAccountNumber\";s:0:\"\";s:8:\"bankName\";s:0:\"\";s:8:\"bankCode\";s:0:\"\";s:13:\"bankExtraNote\";s:0:\"\";s:18:\"flutterwavePayment\";b:0;s:22:\"flutterwavePaymentMode\";s:4:\"test\";s:20:\"flutterwavePublicKey\";s:0:\"\";s:20:\"flutterwaveSecretKey\";s:0:\"\";s:24:\"flutterwaveEncryptionKey\";s:0:\"\";s:24:\"flutterwaveWebhookSecret\";s:0:\"\";s:23:\"flutterwaveCurrencyCode\";s:3:\"NGN\";}', 2096370199),
('bottega_cache_settings:seller', 'a:2:{s:14:\"termsCondition\";s:0:\"\";s:13:\"privacyPolicy\";s:0:\"\";}', 2096950408),
('bottega_cache_settings:storage', 'a:5:{s:14:\"awsAccessKeyId\";s:0:\"\";s:18:\"awsSecretAccessKey\";s:0:\"\";s:9:\"awsRegion\";s:0:\"\";s:9:\"awsBucket\";s:0:\"\";s:11:\"awsAssetUrl\";s:0:\"\";}', 2096717194),
('bottega_cache_settings:subscription', 'a:3:{s:18:\"enableSubscription\";b:1;s:19:\"subscriptionHeading\";s:0:\"\";s:23:\"subscriptionDescription\";s:0:\"\";}', 2096366182),
('bottega_cache_settings:system', 'a:42:{s:7:\"appName\";s:7:\"Bottega\";s:19:\"sellerSupportNumber\";s:11:\"+1234567890\";s:18:\"sellerSupportEmail\";s:19:\"support@bottega.com\";s:14:\"systemTimezone\";s:12:\"Asia/Kolkata\";s:16:\"copyrightDetails\";s:34:\"@2026 Bottega, All Rights reserved\";s:4:\"logo\";s:28:\"settings/logo-1781015521.png\";s:7:\"favicon\";s:31:\"settings/favicon-1781015521.png\";s:14:\"companyAddress\";s:0:\"\";s:14:\"adminSignature\";s:0:\"\";s:25:\"enableThirdPartyStoreSync\";b:0;s:7:\"Shopify\";b:0;s:11:\"Woocommerce\";b:0;s:4:\"etsy\";b:0;s:12:\"checkoutType\";s:12:\"single_store\";s:17:\"minimumCartAmount\";i:100;s:25:\"maximumItemsAllowedInCart\";i:10;s:13:\"lowStockLimit\";s:1:\"4\";s:29:\"maximumDistanceToNearestStore\";s:0:\"\";s:12:\"enableWallet\";b:0;s:26:\"welcomeWalletBalanceAmount\";i:0;s:24:\"sellerAppMaintenanceMode\";b:0;s:27:\"sellerAppMaintenanceMessage\";s:62:\"We are having an ongoing Maintenance, please wait for sometime\";s:18:\"webMaintenanceMode\";b:0;s:21:\"webMaintenanceMessage\";s:62:\"We are having an ongoing Maintenance, please wait for sometime\";s:8:\"demoMode\";b:0;s:20:\"adminDemoModeMessage\";s:0:\"\";s:21:\"sellerDemoModeMessage\";s:0:\"\";s:23:\"customerDemoModeMessage\";s:0:\"\";s:31:\"customerLocationDemoModeMessage\";s:0:\"\";s:26:\"deliveryBoyDemoModeMessage\";s:0:\"\";s:15:\"referEarnStatus\";b:0;s:19:\"referEarnMethodUser\";s:0:\"\";s:18:\"referEarnBonusUser\";s:0:\"\";s:31:\"referEarnMaximumBonusAmountUser\";s:0:\"\";s:23:\"referEarnMethodReferral\";s:0:\"\";s:22:\"referEarnBonusReferral\";s:0:\"\";s:35:\"referEarnMaximumBonusAmountReferral\";s:0:\"\";s:27:\"referEarnMinimumOrderAmount\";s:0:\"\";s:27:\"referEarnNumberOfTimesBonus\";s:0:\"\";s:8:\"currency\";s:3:\"USD\";s:14:\"currencySymbol\";s:1:\"$\";s:16:\"systemVendorType\";s:8:\"multiple\";}', 2096375521);
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('bottega_cache_settings:web', 'a:53:{s:8:\"siteName\";s:7:\"Bottega\";s:13:\"siteCopyright\";s:33:\"@ 2026 bottega all right reserved\";s:14:\"customerWebUrl\";s:30:\"https://bottega.shrinkcom.com/\";s:13:\"supportNumber\";s:11:\"+1234567890\";s:12:\"supportEmail\";s:19:\"support@bottega.com\";s:7:\"address\";s:4:\"test\";s:16:\"shortDescription\";s:4:\"test\";s:14:\"siteHeaderLogo\";s:40:\"settings/site-header-logo-1781357682.png\";s:18:\"siteHeaderDarkLogo\";s:45:\"settings/site-header-dark-logo-1781357682.png\";s:14:\"siteFooterLogo\";s:40:\"settings/site-footer-logo-1781357682.png\";s:11:\"siteFavicon\";s:36:\"settings/site-favicon-1781357682.png\";s:12:\"headerScript\";s:0:\"\";s:12:\"footerScript\";s:0:\"\";s:12:\"googleMapKey\";s:39:\"AIzaSyBb731kbZuwAtV2BzNH-zcxbeujTzyJIUM\";s:9:\"mapIframe\";s:0:\"\";s:18:\"appDownloadSection\";b:0;s:15:\"appSectionTitle\";s:0:\"\";s:17:\"appSectionTagline\";s:0:\"\";s:23:\"appSectionPlaystoreLink\";s:0:\"\";s:22:\"appSectionAppstoreLink\";s:0:\"\";s:26:\"appSectionShortDescription\";s:0:\"\";s:12:\"facebookLink\";s:0:\"\";s:13:\"instagramLink\";s:0:\"\";s:5:\"xLink\";s:0:\"\";s:11:\"youtubeLink\";s:0:\"\";s:22:\"shippingFeatureSection\";s:0:\"\";s:27:\"shippingFeatureSectionTitle\";s:0:\"\";s:33:\"shippingFeatureSectionDescription\";s:0:\"\";s:20:\"returnFeatureSection\";s:0:\"\";s:25:\"returnFeatureSectionTitle\";s:0:\"\";s:31:\"returnFeatureSectionDescription\";s:0:\"\";s:28:\"safetySecurityFeatureSection\";s:0:\"\";s:33:\"safetySecurityFeatureSectionTitle\";s:0:\"\";s:39:\"safetySecurityFeatureSectionDescription\";s:0:\"\";s:21:\"supportFeatureSection\";s:0:\"\";s:26:\"supportFeatureSectionTitle\";s:0:\"\";s:32:\"supportFeatureSectionDescription\";s:0:\"\";s:12:\"metaKeywords\";s:0:\"\";s:15:\"metaDescription\";s:0:\"\";s:16:\"allowedCountries\";a:0:{}s:23:\"enableCountryValidation\";b:0;s:16:\"defaultLongitude\";s:17:\"75.85970502989699\";s:15:\"defaultLatitude\";s:18:\"22.706875116354368\";s:18:\"returnRefundPolicy\";s:0:\"\";s:14:\"shippingPolicy\";s:0:\"\";s:13:\"privacyPolicy\";s:0:\"\";s:14:\"termsCondition\";s:0:\"\";s:7:\"aboutUs\";s:0:\"\";s:7:\"pwaName\";s:7:\"Bottega\";s:14:\"pwaDescription\";s:7:\"Bottega\";s:14:\"pwaLogo192x192\";s:0:\"\";s:14:\"pwaLogo512x512\";s:0:\"\";s:14:\"pwaLogo144x144\";s:0:\"\";}', 2096717682),
('bottega_cache_spatie.permission.cache', 'a:3:{s:5:\"alias\";a:3:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";}s:11:\"permissions\";a:153:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:14:\"dashboard.view\";s:1:\"c\";s:5:\"admin\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:15:\"category.create\";s:1:\"c\";s:5:\"admin\";}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:13:\"category.edit\";s:1:\"c\";s:5:\"admin\";}i:3;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:15:\"category.delete\";s:1:\"c\";s:5:\"admin\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:13:\"category.view\";s:1:\"c\";s:5:\"admin\";}i:5;a:3:{s:1:\"a\";i:6;s:1:\"b\";s:12:\"brand.create\";s:1:\"c\";s:5:\"admin\";}i:6;a:3:{s:1:\"a\";i:7;s:1:\"b\";s:10:\"brand.edit\";s:1:\"c\";s:5:\"admin\";}i:7;a:3:{s:1:\"a\";i:8;s:1:\"b\";s:12:\"brand.delete\";s:1:\"c\";s:5:\"admin\";}i:8;a:3:{s:1:\"a\";i:9;s:1:\"b\";s:10:\"brand.view\";s:1:\"c\";s:5:\"admin\";}i:9;a:3:{s:1:\"a\";i:10;s:1:\"b\";s:13:\"seller.create\";s:1:\"c\";s:5:\"admin\";}i:10;a:3:{s:1:\"a\";i:11;s:1:\"b\";s:11:\"seller.edit\";s:1:\"c\";s:5:\"admin\";}i:11;a:3:{s:1:\"a\";i:12;s:1:\"b\";s:13:\"seller.delete\";s:1:\"c\";s:5:\"admin\";}i:12;a:3:{s:1:\"a\";i:13;s:1:\"b\";s:11:\"seller.view\";s:1:\"c\";s:5:\"admin\";}i:13;a:3:{s:1:\"a\";i:14;s:1:\"b\";s:16:\"setting.view.all\";s:1:\"c\";s:5:\"admin\";}i:14;a:3:{s:1:\"a\";i:15;s:1:\"b\";s:12:\"setting.view\";s:1:\"c\";s:5:\"admin\";}i:15;a:3:{s:1:\"a\";i:16;s:1:\"b\";s:12:\"setting.edit\";s:1:\"c\";s:5:\"admin\";}i:16;a:3:{s:1:\"a\";i:17;s:1:\"b\";s:19:\"setting.system.view\";s:1:\"c\";s:5:\"admin\";}i:17;a:3:{s:1:\"a\";i:18;s:1:\"b\";s:19:\"setting.system.edit\";s:1:\"c\";s:5:\"admin\";}i:18;a:3:{s:1:\"a\";i:19;s:1:\"b\";s:20:\"setting.storage.view\";s:1:\"c\";s:5:\"admin\";}i:19;a:3:{s:1:\"a\";i:20;s:1:\"b\";s:20:\"setting.storage.edit\";s:1:\"c\";s:5:\"admin\";}i:20;a:3:{s:1:\"a\";i:21;s:1:\"b\";s:18:\"setting.email.view\";s:1:\"c\";s:5:\"admin\";}i:21;a:3:{s:1:\"a\";i:22;s:1:\"b\";s:18:\"setting.email.edit\";s:1:\"c\";s:5:\"admin\";}i:22;a:3:{s:1:\"a\";i:23;s:1:\"b\";s:20:\"setting.payment.view\";s:1:\"c\";s:5:\"admin\";}i:23;a:3:{s:1:\"a\";i:24;s:1:\"b\";s:20:\"setting.payment.edit\";s:1:\"c\";s:5:\"admin\";}i:24;a:3:{s:1:\"a\";i:25;s:1:\"b\";s:27:\"setting.authentication.view\";s:1:\"c\";s:5:\"admin\";}i:25;a:3:{s:1:\"a\";i:26;s:1:\"b\";s:27:\"setting.authentication.edit\";s:1:\"c\";s:5:\"admin\";}i:26;a:3:{s:1:\"a\";i:27;s:1:\"b\";s:25:\"setting.notification.view\";s:1:\"c\";s:5:\"admin\";}i:27;a:3:{s:1:\"a\";i:28;s:1:\"b\";s:25:\"setting.notification.edit\";s:1:\"c\";s:5:\"admin\";}i:28;a:3:{s:1:\"a\";i:29;s:1:\"b\";s:16:\"setting.web.view\";s:1:\"c\";s:5:\"admin\";}i:29;a:3:{s:1:\"a\";i:30;s:1:\"b\";s:16:\"setting.web.edit\";s:1:\"c\";s:5:\"admin\";}i:30;a:3:{s:1:\"a\";i:31;s:1:\"b\";s:16:\"setting.app.view\";s:1:\"c\";s:5:\"admin\";}i:31;a:3:{s:1:\"a\";i:32;s:1:\"b\";s:16:\"setting.app.edit\";s:1:\"c\";s:5:\"admin\";}i:32;a:3:{s:1:\"a\";i:33;s:1:\"b\";s:25:\"setting.delivery_boy.view\";s:1:\"c\";s:5:\"admin\";}i:33;a:3:{s:1:\"a\";i:34;s:1:\"b\";s:25:\"setting.delivery_boy.edit\";s:1:\"c\";s:5:\"admin\";}i:34;a:3:{s:1:\"a\";i:35;s:1:\"b\";s:34:\"setting.home_general_settings.view\";s:1:\"c\";s:5:\"admin\";}i:35;a:3:{s:1:\"a\";i:36;s:1:\"b\";s:34:\"setting.home_general_settings.edit\";s:1:\"c\";s:5:\"admin\";}i:36;a:3:{s:1:\"a\";i:37;s:1:\"b\";s:11:\"role.create\";s:1:\"c\";s:5:\"admin\";}i:37;a:3:{s:1:\"a\";i:38;s:1:\"b\";s:9:\"role.edit\";s:1:\"c\";s:5:\"admin\";}i:38;a:3:{s:1:\"a\";i:39;s:1:\"b\";s:11:\"role.delete\";s:1:\"c\";s:5:\"admin\";}i:39;a:3:{s:1:\"a\";i:40;s:1:\"b\";s:9:\"role.view\";s:1:\"c\";s:5:\"admin\";}i:40;a:3:{s:1:\"a\";i:41;s:1:\"b\";s:20:\"role.permission.view\";s:1:\"c\";s:5:\"admin\";}i:41;a:3:{s:1:\"a\";i:42;s:1:\"b\";s:20:\"role.permission.edit\";s:1:\"c\";s:5:\"admin\";}i:42;a:3:{s:1:\"a\";i:43;s:1:\"b\";s:14:\"tax_class.view\";s:1:\"c\";s:5:\"admin\";}i:43;a:3:{s:1:\"a\";i:44;s:1:\"b\";s:16:\"tax_class.create\";s:1:\"c\";s:5:\"admin\";}i:44;a:3:{s:1:\"a\";i:45;s:1:\"b\";s:14:\"tax_class.edit\";s:1:\"c\";s:5:\"admin\";}i:45;a:3:{s:1:\"a\";i:46;s:1:\"b\";s:16:\"tax_class.delete\";s:1:\"c\";s:5:\"admin\";}i:46;a:3:{s:1:\"a\";i:47;s:1:\"b\";s:18:\"system_user.create\";s:1:\"c\";s:5:\"admin\";}i:47;a:3:{s:1:\"a\";i:48;s:1:\"b\";s:16:\"system_user.edit\";s:1:\"c\";s:5:\"admin\";}i:48;a:3:{s:1:\"a\";i:49;s:1:\"b\";s:18:\"system_user.delete\";s:1:\"c\";s:5:\"admin\";}i:49;a:3:{s:1:\"a\";i:50;s:1:\"b\";s:16:\"system_user.view\";s:1:\"c\";s:5:\"admin\";}i:50;a:3:{s:1:\"a\";i:51;s:1:\"b\";s:10:\"faq.create\";s:1:\"c\";s:5:\"admin\";}i:51;a:3:{s:1:\"a\";i:52;s:1:\"b\";s:8:\"faq.edit\";s:1:\"c\";s:5:\"admin\";}i:52;a:3:{s:1:\"a\";i:53;s:1:\"b\";s:10:\"faq.delete\";s:1:\"c\";s:5:\"admin\";}i:53;a:3:{s:1:\"a\";i:54;s:1:\"b\";s:8:\"faq.view\";s:1:\"c\";s:5:\"admin\";}i:54;a:3:{s:1:\"a\";i:55;s:1:\"b\";s:13:\"banner.create\";s:1:\"c\";s:5:\"admin\";}i:55;a:3:{s:1:\"a\";i:56;s:1:\"b\";s:11:\"banner.edit\";s:1:\"c\";s:5:\"admin\";}i:56;a:3:{s:1:\"a\";i:57;s:1:\"b\";s:13:\"banner.delete\";s:1:\"c\";s:5:\"admin\";}i:57;a:3:{s:1:\"a\";i:58;s:1:\"b\";s:11:\"banner.view\";s:1:\"c\";s:5:\"admin\";}i:58;a:3:{s:1:\"a\";i:59;s:1:\"b\";s:20:\"delivery_zone.create\";s:1:\"c\";s:5:\"admin\";}i:59;a:3:{s:1:\"a\";i:60;s:1:\"b\";s:18:\"delivery_zone.edit\";s:1:\"c\";s:5:\"admin\";}i:60;a:3:{s:1:\"a\";i:61;s:1:\"b\";s:20:\"delivery_zone.delete\";s:1:\"c\";s:5:\"admin\";}i:61;a:3:{s:1:\"a\";i:62;s:1:\"b\";s:18:\"delivery_zone.view\";s:1:\"c\";s:5:\"admin\";}i:62;a:3:{s:1:\"a\";i:63;s:1:\"b\";s:23:\"featured_section.create\";s:1:\"c\";s:5:\"admin\";}i:63;a:3:{s:1:\"a\";i:64;s:1:\"b\";s:21:\"featured_section.edit\";s:1:\"c\";s:5:\"admin\";}i:64;a:3:{s:1:\"a\";i:65;s:1:\"b\";s:23:\"featured_section.delete\";s:1:\"c\";s:5:\"admin\";}i:65;a:3:{s:1:\"a\";i:66;s:1:\"b\";s:31:\"featured_section.sorting_modify\";s:1:\"c\";s:5:\"admin\";}i:66;a:3:{s:1:\"a\";i:67;s:1:\"b\";s:21:\"featured_section.view\";s:1:\"c\";s:5:\"admin\";}i:67;a:3:{s:1:\"a\";i:68;s:1:\"b\";s:29:\"featured_section.sorting_view\";s:1:\"c\";s:5:\"admin\";}i:68;a:3:{s:1:\"a\";i:69;s:1:\"b\";s:17:\"delivery_boy.edit\";s:1:\"c\";s:5:\"admin\";}i:69;a:3:{s:1:\"a\";i:70;s:1:\"b\";s:19:\"delivery_boy.delete\";s:1:\"c\";s:5:\"admin\";}i:70;a:3:{s:1:\"a\";i:71;s:1:\"b\";s:17:\"delivery_boy.view\";s:1:\"c\";s:5:\"admin\";}i:71;a:3:{s:1:\"a\";i:72;s:1:\"b\";s:25:\"delivery_boy_earning.view\";s:1:\"c\";s:5:\"admin\";}i:72;a:3:{s:1:\"a\";i:73;s:1:\"b\";s:36:\"delivery_boy_earning.process_payment\";s:1:\"c\";s:5:\"admin\";}i:73;a:3:{s:1:\"a\";i:74;s:1:\"b\";s:33:\"delivery_boy_cash_collection.view\";s:1:\"c\";s:5:\"admin\";}i:74;a:3:{s:1:\"a\";i:75;s:1:\"b\";s:36:\"delivery_boy_cash_collection.process\";s:1:\"c\";s:5:\"admin\";}i:75;a:3:{s:1:\"a\";i:76;s:1:\"b\";s:28:\"delivery_boy_withdrawal.view\";s:1:\"c\";s:5:\"admin\";}i:76;a:3:{s:1:\"a\";i:77;s:1:\"b\";s:31:\"delivery_boy_withdrawal.process\";s:1:\"c\";s:5:\"admin\";}i:77;a:3:{s:1:\"a\";i:78;s:1:\"b\";s:22:\"seller_withdrawal.view\";s:1:\"c\";s:5:\"admin\";}i:78;a:3:{s:1:\"a\";i:79;s:1:\"b\";s:25:\"seller_withdrawal.process\";s:1:\"c\";s:5:\"admin\";}i:79;a:3:{s:1:\"a\";i:80;s:1:\"b\";s:15:\"commission.view\";s:1:\"c\";s:5:\"admin\";}i:80;a:3:{s:1:\"a\";i:81;s:1:\"b\";s:17:\"commission.settle\";s:1:\"c\";s:5:\"admin\";}i:81;a:3:{s:1:\"a\";i:82;s:1:\"b\";s:11:\"orders.view\";s:1:\"c\";s:5:\"admin\";}i:82;a:3:{s:1:\"a\";i:83;s:1:\"b\";s:11:\"return.view\";s:1:\"c\";s:5:\"admin\";}i:83;a:3:{s:1:\"a\";i:84;s:1:\"b\";s:12:\"product.view\";s:1:\"c\";s:5:\"admin\";}i:84;a:3:{s:1:\"a\";i:85;s:1:\"b\";s:21:\"product.status_update\";s:1:\"c\";s:5:\"admin\";}i:85;a:3:{s:1:\"a\";i:86;s:1:\"b\";s:17:\"product_faqs.view\";s:1:\"c\";s:5:\"admin\";}i:86;a:3:{s:1:\"a\";i:87;s:1:\"b\";s:12:\"promo.create\";s:1:\"c\";s:5:\"admin\";}i:87;a:3:{s:1:\"a\";i:88;s:1:\"b\";s:10:\"promo.edit\";s:1:\"c\";s:5:\"admin\";}i:88;a:3:{s:1:\"a\";i:89;s:1:\"b\";s:12:\"promo.delete\";s:1:\"c\";s:5:\"admin\";}i:89;a:3:{s:1:\"a\";i:90;s:1:\"b\";s:10:\"promo.view\";s:1:\"c\";s:5:\"admin\";}i:90;a:3:{s:1:\"a\";i:91;s:1:\"b\";s:19:\"notification.create\";s:1:\"c\";s:5:\"admin\";}i:91;a:3:{s:1:\"a\";i:92;s:1:\"b\";s:17:\"notification.edit\";s:1:\"c\";s:5:\"admin\";}i:92;a:3:{s:1:\"a\";i:93;s:1:\"b\";s:19:\"notification.delete\";s:1:\"c\";s:5:\"admin\";}i:93;a:3:{s:1:\"a\";i:94;s:1:\"b\";s:17:\"notification.view\";s:1:\"c\";s:5:\"admin\";}i:94;a:3:{s:1:\"a\";i:95;s:1:\"b\";s:22:\"subscription_plan.view\";s:1:\"c\";s:5:\"admin\";}i:95;a:3:{s:1:\"a\";i:96;s:1:\"b\";s:24:\"subscription_plan.create\";s:1:\"c\";s:5:\"admin\";}i:96;a:3:{s:1:\"a\";i:97;s:1:\"b\";s:22:\"subscription_plan.edit\";s:1:\"c\";s:5:\"admin\";}i:97;a:3:{s:1:\"a\";i:98;s:1:\"b\";s:24:\"subscription_plan.delete\";s:1:\"c\";s:5:\"admin\";}i:98;a:3:{s:1:\"a\";i:99;s:1:\"b\";s:28:\"subscription_subscriber.view\";s:1:\"c\";s:5:\"admin\";}i:99;a:3:{s:1:\"a\";i:100;s:1:\"b\";s:10:\"store.view\";s:1:\"c\";s:5:\"admin\";}i:100;a:3:{s:1:\"a\";i:101;s:1:\"b\";s:12:\"store.verify\";s:1:\"c\";s:5:\"admin\";}i:101;a:3:{s:1:\"a\";i:102;s:1:\"b\";s:13:\"customer.view\";s:1:\"c\";s:5:\"admin\";}i:102;a:3:{s:1:\"a\";i:103;s:1:\"b\";s:14:\"dashboard.view\";s:1:\"c\";s:6:\"seller\";}i:103;a:3:{s:1:\"a\";i:104;s:1:\"b\";s:9:\"role.view\";s:1:\"c\";s:6:\"seller\";}i:104;a:3:{s:1:\"a\";i:105;s:1:\"b\";s:11:\"role.create\";s:1:\"c\";s:6:\"seller\";}i:105;a:3:{s:1:\"a\";i:106;s:1:\"b\";s:9:\"role.edit\";s:1:\"c\";s:6:\"seller\";}i:106;a:3:{s:1:\"a\";i:107;s:1:\"b\";s:11:\"role.delete\";s:1:\"c\";s:6:\"seller\";}i:107;a:3:{s:1:\"a\";i:108;s:1:\"b\";s:20:\"role.permission.view\";s:1:\"c\";s:6:\"seller\";}i:108;a:3:{s:1:\"a\";i:109;s:1:\"b\";s:20:\"role.permission.edit\";s:1:\"c\";s:6:\"seller\";}i:109;a:3:{s:1:\"a\";i:110;s:1:\"b\";s:18:\"system_user.create\";s:1:\"c\";s:6:\"seller\";}i:110;a:3:{s:1:\"a\";i:111;s:1:\"b\";s:16:\"system_user.edit\";s:1:\"c\";s:6:\"seller\";}i:111;a:3:{s:1:\"a\";i:112;s:1:\"b\";s:18:\"system_user.delete\";s:1:\"c\";s:6:\"seller\";}i:112;a:3:{s:1:\"a\";i:113;s:1:\"b\";s:16:\"system_user.view\";s:1:\"c\";s:6:\"seller\";}i:113;a:3:{s:1:\"a\";i:114;s:1:\"b\";s:10:\"store.view\";s:1:\"c\";s:6:\"seller\";}i:114;a:3:{s:1:\"a\";i:115;s:1:\"b\";s:12:\"store.create\";s:1:\"c\";s:6:\"seller\";}i:115;a:3:{s:1:\"a\";i:116;s:1:\"b\";s:10:\"store.edit\";s:1:\"c\";s:6:\"seller\";}i:116;a:3:{s:1:\"a\";i:117;s:1:\"b\";s:12:\"store.delete\";s:1:\"c\";s:6:\"seller\";}i:117;a:3:{s:1:\"a\";i:118;s:1:\"b\";s:14:\"attribute.view\";s:1:\"c\";s:6:\"seller\";}i:118;a:3:{s:1:\"a\";i:119;s:1:\"b\";s:16:\"attribute.create\";s:1:\"c\";s:6:\"seller\";}i:119;a:3:{s:1:\"a\";i:120;s:1:\"b\";s:14:\"attribute.edit\";s:1:\"c\";s:6:\"seller\";}i:120;a:3:{s:1:\"a\";i:121;s:1:\"b\";s:16:\"attribute.delete\";s:1:\"c\";s:6:\"seller\";}i:121;a:3:{s:1:\"a\";i:122;s:1:\"b\";s:24:\"product_condition.create\";s:1:\"c\";s:6:\"seller\";}i:122;a:3:{s:1:\"a\";i:123;s:1:\"b\";s:22:\"product_condition.edit\";s:1:\"c\";s:6:\"seller\";}i:123;a:3:{s:1:\"a\";i:124;s:1:\"b\";s:24:\"product_condition.delete\";s:1:\"c\";s:6:\"seller\";}i:124;a:3:{s:1:\"a\";i:125;s:1:\"b\";s:12:\"product.view\";s:1:\"c\";s:6:\"seller\";}i:125;a:3:{s:1:\"a\";i:126;s:1:\"b\";s:14:\"product.create\";s:1:\"c\";s:6:\"seller\";}i:126;a:3:{s:1:\"a\";i:127;s:1:\"b\";s:12:\"product.edit\";s:1:\"c\";s:6:\"seller\";}i:127;a:3:{s:1:\"a\";i:128;s:1:\"b\";s:14:\"product.delete\";s:1:\"c\";s:6:\"seller\";}i:128;a:3:{s:1:\"a\";i:129;s:1:\"b\";s:16:\"product_faq.view\";s:1:\"c\";s:6:\"seller\";}i:129;a:3:{s:1:\"a\";i:130;s:1:\"b\";s:18:\"product_faq.create\";s:1:\"c\";s:6:\"seller\";}i:130;a:3:{s:1:\"a\";i:131;s:1:\"b\";s:16:\"product_faq.edit\";s:1:\"c\";s:6:\"seller\";}i:131;a:3:{s:1:\"a\";i:132;s:1:\"b\";s:18:\"product_faq.delete\";s:1:\"c\";s:6:\"seller\";}i:132;a:3:{s:1:\"a\";i:133;s:1:\"b\";s:10:\"order.view\";s:1:\"c\";s:6:\"seller\";}i:133;a:3:{s:1:\"a\";i:134;s:1:\"b\";s:10:\"order.edit\";s:1:\"c\";s:6:\"seller\";}i:134;a:3:{s:1:\"a\";i:135;s:1:\"b\";s:19:\"order.update_status\";s:1:\"c\";s:6:\"seller\";}i:135;a:3:{s:1:\"a\";i:136;s:1:\"b\";s:12:\"earning.view\";s:1:\"c\";s:6:\"seller\";}i:136;a:3:{s:1:\"a\";i:137;s:1:\"b\";s:19:\"notification.create\";s:1:\"c\";s:6:\"seller\";}i:137;a:3:{s:1:\"a\";i:138;s:1:\"b\";s:17:\"notification.view\";s:1:\"c\";s:6:\"seller\";}i:138;a:3:{s:1:\"a\";i:139;s:1:\"b\";s:17:\"notification.edit\";s:1:\"c\";s:6:\"seller\";}i:139;a:3:{s:1:\"a\";i:140;s:1:\"b\";s:19:\"notification.delete\";s:1:\"c\";s:6:\"seller\";}i:140;a:3:{s:1:\"a\";i:141;s:1:\"b\";s:15:\"tax_rate.create\";s:1:\"c\";s:6:\"seller\";}i:141;a:3:{s:1:\"a\";i:142;s:1:\"b\";s:13:\"tax_rate.edit\";s:1:\"c\";s:6:\"seller\";}i:142;a:3:{s:1:\"a\";i:143;s:1:\"b\";s:15:\"tax_rate.delete\";s:1:\"c\";s:6:\"seller\";}i:143;a:3:{s:1:\"a\";i:144;s:1:\"b\";s:13:\"tax_rate.view\";s:1:\"c\";s:6:\"seller\";}i:144;a:3:{s:1:\"a\";i:145;s:1:\"b\";s:11:\"wallet.view\";s:1:\"c\";s:6:\"seller\";}i:145;a:3:{s:1:\"a\";i:146;s:1:\"b\";s:15:\"withdrawal.view\";s:1:\"c\";s:6:\"seller\";}i:146;a:3:{s:1:\"a\";i:147;s:1:\"b\";s:18:\"withdrawal.request\";s:1:\"c\";s:6:\"seller\";}i:147;a:3:{s:1:\"a\";i:148;s:1:\"b\";s:11:\"return.view\";s:1:\"c\";s:6:\"seller\";}i:148;a:3:{s:1:\"a\";i:149;s:1:\"b\";s:13:\"return.decide\";s:1:\"c\";s:6:\"seller\";}i:149;a:3:{s:1:\"a\";i:150;s:1:\"b\";s:13:\"category.view\";s:1:\"c\";s:6:\"seller\";}i:150;a:3:{s:1:\"a\";i:151;s:1:\"b\";s:10:\"brand.view\";s:1:\"c\";s:6:\"seller\";}i:151;a:3:{s:1:\"a\";i:152;s:1:\"b\";s:17:\"subscription.view\";s:1:\"c\";s:6:\"seller\";}i:152;a:3:{s:1:\"a\";i:153;s:1:\"b\";s:16:\"subscription.buy\";s:1:\"c\";s:6:\"seller\";}}s:5:\"roles\";a:0:{}}', 1783400903),
('bottega_cache_subscription:plan:1', 'O:27:\"App\\Models\\SubscriptionPlan\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:18:\"subscription_plans\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:1;s:4:\"name\";s:5:\"basic\";s:11:\"description\";s:10:\"basic plan\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_type\";s:9:\"unlimited\";s:13:\"duration_days\";N;s:7:\"is_free\";i:1;s:10:\"is_default\";i:0;s:14:\"is_recommended\";i:0;s:6:\"status\";i:1;s:10:\"created_at\";s:19:\"2026-06-09 18:34:26\";s:10:\"updated_at\";s:19:\"2026-06-09 18:34:26\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:1;s:4:\"name\";s:5:\"basic\";s:11:\"description\";s:10:\"basic plan\";s:5:\"price\";s:4:\"0.00\";s:13:\"duration_type\";s:9:\"unlimited\";s:13:\"duration_days\";N;s:7:\"is_free\";i:1;s:10:\"is_default\";i:0;s:14:\"is_recommended\";i:0;s:6:\"status\";i:1;s:10:\"created_at\";s:19:\"2026-06-09 18:34:26\";s:10:\"updated_at\";s:19:\"2026-06-09 18:34:26\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:5:{s:5:\"price\";s:9:\"decimal:2\";s:7:\"is_free\";s:7:\"boolean\";s:10:\"is_default\";s:7:\"boolean\";s:14:\"is_recommended\";s:7:\"boolean\";s:6:\"status\";s:7:\"boolean\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:6:\"limits\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:4:{i:0;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:1;s:7:\"plan_id\";i:1;s:3:\"key\";s:11:\"store_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:1;s:7:\"plan_id\";i:1;s:3:\"key\";s:11:\"store_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:1;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:2;s:7:\"plan_id\";i:1;s:3:\"key\";s:13:\"product_limit\";s:5:\"value\";i:10;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:2;s:7:\"plan_id\";i:1;s:3:\"key\";s:13:\"product_limit\";s:5:\"value\";i:10;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:2;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:3;s:7:\"plan_id\";i:1;s:3:\"key\";s:10:\"role_limit\";s:5:\"value\";i:2;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:3;s:7:\"plan_id\";i:1;s:3:\"key\";s:10:\"role_limit\";s:5:\"value\";i:2;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:3;O:32:\"App\\Models\\SubscriptionPlanLimit\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:24:\"subscription_plan_limits\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:4;s:7:\"plan_id\";i:1;s:3:\"key\";s:17:\"system_user_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:4;s:7:\"plan_id\";i:1;s:3:\"key\";s:17:\"system_user_limit\";s:5:\"value\";i:1;s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:7:\"plan_id\";i:1;s:3:\"key\";i:2;s:5:\"value\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:5:\"price\";i:3;s:13:\"duration_type\";i:4;s:13:\"duration_days\";i:5;s:7:\"is_free\";i:6;s:10:\"is_default\";i:7;s:14:\"is_recommended\";i:8;s:6:\"status\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}', 1781088096),
('hyperlocal_cache_settings:app', 'a:6:{s:20:\"customerAppstoreLink\";s:0:\"\";s:21:\"customerPlaystoreLink\";s:0:\"\";s:17:\"customerAppScheme\";s:0:\"\";s:18:\"sellerAppstoreLink\";s:0:\"\";s:19:\"sellerPlaystoreLink\";s:0:\"\";s:15:\"sellerAppScheme\";s:0:\"\";}', 2096271216),
('hyperlocal_cache_settings:authentication', 'a:27:{s:9:\"customSms\";b:0;s:12:\"customSmsUrl\";s:0:\"\";s:15:\"customSmsMethod\";s:0:\"\";s:22:\"googleRecaptchaSiteKey\";s:0:\"\";s:24:\"customSmsTokenAccountSid\";s:0:\"\";s:18:\"customSmsAuthToken\";s:0:\"\";s:23:\"customSmsTextFormatData\";s:0:\"\";s:18:\"customSmsHeaderKey\";a:0:{}s:20:\"customSmsHeaderValue\";a:0:{}s:18:\"customSmsParamsKey\";a:0:{}s:20:\"customSmsParamsValue\";a:0:{}s:16:\"customSmsBodyKey\";a:0:{}s:18:\"customSmsBodyValue\";a:0:{}s:8:\"firebase\";b:0;s:14:\"fireBaseApiKey\";s:0:\"\";s:18:\"fireBaseAuthDomain\";s:0:\"\";s:19:\"fireBaseDatabaseURL\";s:0:\"\";s:17:\"fireBaseProjectId\";s:0:\"\";s:21:\"fireBaseStorageBucket\";s:0:\"\";s:25:\"fireBaseMessagingSenderId\";s:0:\"\";s:13:\"fireBaseAppId\";s:0:\"\";s:21:\"fireBaseMeasurementId\";s:0:\"\";s:10:\"appleLogin\";b:0;s:11:\"googleLogin\";b:0;s:13:\"facebookLogin\";b:0;s:12:\"googleApiKey\";s:0:\"\";s:10:\"smsGateway\";s:0:\"\";}', 2096363182),
('hyperlocal_cache_settings:delivery_boy', 'a:2:{s:14:\"termsCondition\";s:0:\"\";s:13:\"privacyPolicy\";s:0:\"\";}', 2096364529),
('hyperlocal_cache_settings:email', 'a:6:{s:8:\"smtpHost\";s:0:\"\";s:8:\"smtpPort\";s:0:\"\";s:9:\"smtpEmail\";s:0:\"\";s:12:\"smtpPassword\";s:0:\"\";s:14:\"smtpEncryption\";s:0:\"\";s:15:\"smtpContentType\";s:0:\"\";}', 2096364491),
('hyperlocal_cache_settings:home_general_settings', 'a:8:{s:5:\"title\";s:0:\"\";s:12:\"searchLabels\";a:0:{}s:14:\"backgroundType\";s:0:\"\";s:15:\"backgroundColor\";s:7:\"#ffffff\";s:15:\"backgroundImage\";s:0:\"\";s:4:\"icon\";s:0:\"\";s:10:\"activeIcon\";s:0:\"\";s:9:\"fontColor\";s:7:\"#000000\";}', 2096364234),
('hyperlocal_cache_settings:notification', 'a:3:{s:17:\"firebaseProjectId\";s:0:\"\";s:18:\"serviceAccountFile\";s:0:\"\";s:8:\"vapIdKey\";s:0:\"\";}', 2096363182),
('hyperlocal_cache_settings:payment', 'a:33:{s:13:\"stripePayment\";b:0;s:17:\"stripePaymentMode\";s:0:\"\";s:20:\"stripePublishableKey\";s:0:\"\";s:15:\"stripeSecretKey\";s:0:\"\";s:24:\"stripePaymentEndpointUrl\";s:0:\"\";s:22:\"stripeWebhookSecretKey\";s:0:\"\";s:18:\"stripeCurrencyCode\";s:0:\"\";s:15:\"razorpayPayment\";b:0;s:19:\"razorpayPaymentMode\";s:0:\"\";s:13:\"razorpayKeyId\";s:0:\"\";s:17:\"razorpaySecretKey\";s:0:\"\";s:21:\"razorpayWebhookSecret\";s:0:\"\";s:15:\"paystackPayment\";b:0;s:19:\"paystackPaymentMode\";s:0:\"\";s:17:\"paystackPublicKey\";s:0:\"\";s:17:\"paystackSecretKey\";s:0:\"\";s:21:\"paystackWebhookSecret\";s:0:\"\";s:20:\"paystackCurrencyCode\";s:0:\"\";s:13:\"walletPayment\";b:0;s:3:\"cod\";b:0;s:18:\"directBankTransfer\";b:0;s:15:\"bankAccountName\";s:0:\"\";s:17:\"bankAccountNumber\";s:0:\"\";s:8:\"bankName\";s:0:\"\";s:8:\"bankCode\";s:0:\"\";s:13:\"bankExtraNote\";s:0:\"\";s:18:\"flutterwavePayment\";b:0;s:22:\"flutterwavePaymentMode\";s:0:\"\";s:20:\"flutterwavePublicKey\";s:0:\"\";s:20:\"flutterwaveSecretKey\";s:0:\"\";s:24:\"flutterwaveEncryptionKey\";s:0:\"\";s:24:\"flutterwaveWebhookSecret\";s:0:\"\";s:23:\"flutterwaveCurrencyCode\";s:0:\"\";}', 2096271218),
('hyperlocal_cache_settings:seller', 'a:2:{s:14:\"termsCondition\";s:0:\"\";s:13:\"privacyPolicy\";s:0:\"\";}', 2096364534),
('hyperlocal_cache_settings:storage', 'a:5:{s:14:\"awsAccessKeyId\";s:0:\"\";s:18:\"awsSecretAccessKey\";s:0:\"\";s:9:\"awsRegion\";s:0:\"\";s:9:\"awsBucket\";s:0:\"\";s:11:\"awsAssetUrl\";s:0:\"\";}', 2096364257),
('hyperlocal_cache_settings:subscription', 'a:3:{s:18:\"enableSubscription\";b:1;s:19:\"subscriptionHeading\";s:0:\"\";s:23:\"subscriptionDescription\";s:0:\"\";}', 2096283442),
('hyperlocal_cache_settings:system', 'a:42:{s:7:\"appName\";s:7:\"Bottega\";s:19:\"sellerSupportNumber\";s:11:\"+1234567890\";s:18:\"sellerSupportEmail\";s:19:\"support@bottega.com\";s:14:\"systemTimezone\";s:12:\"Asia/Kolkata\";s:16:\"copyrightDetails\";s:34:\"@2026 Bottega, All Rights reserved\";s:4:\"logo\";s:28:\"settings/logo-1781003677.png\";s:7:\"favicon\";s:31:\"settings/favicon-1781003677.png\";s:14:\"companyAddress\";s:0:\"\";s:14:\"adminSignature\";s:0:\"\";s:25:\"enableThirdPartyStoreSync\";b:0;s:7:\"Shopify\";b:0;s:11:\"Woocommerce\";b:0;s:4:\"etsy\";b:0;s:12:\"checkoutType\";s:12:\"single_store\";s:17:\"minimumCartAmount\";i:100;s:25:\"maximumItemsAllowedInCart\";i:10;s:13:\"lowStockLimit\";s:1:\"4\";s:29:\"maximumDistanceToNearestStore\";s:0:\"\";s:12:\"enableWallet\";b:0;s:26:\"welcomeWalletBalanceAmount\";d:9.98;s:24:\"sellerAppMaintenanceMode\";b:0;s:27:\"sellerAppMaintenanceMessage\";s:62:\"We are having an ongoing Maintenance, please wait for sometime\";s:18:\"webMaintenanceMode\";b:0;s:21:\"webMaintenanceMessage\";s:62:\"We are having an ongoing Maintenance, please wait for sometime\";s:8:\"demoMode\";b:0;s:20:\"adminDemoModeMessage\";s:0:\"\";s:21:\"sellerDemoModeMessage\";s:0:\"\";s:23:\"customerDemoModeMessage\";s:0:\"\";s:31:\"customerLocationDemoModeMessage\";s:0:\"\";s:26:\"deliveryBoyDemoModeMessage\";s:0:\"\";s:15:\"referEarnStatus\";b:0;s:19:\"referEarnMethodUser\";s:0:\"\";s:18:\"referEarnBonusUser\";s:0:\"\";s:31:\"referEarnMaximumBonusAmountUser\";s:0:\"\";s:23:\"referEarnMethodReferral\";s:0:\"\";s:22:\"referEarnBonusReferral\";s:0:\"\";s:35:\"referEarnMaximumBonusAmountReferral\";s:0:\"\";s:27:\"referEarnMinimumOrderAmount\";s:0:\"\";s:27:\"referEarnNumberOfTimesBonus\";s:0:\"\";s:8:\"currency\";s:3:\"USD\";s:14:\"currencySymbol\";s:1:\"$\";s:16:\"systemVendorType\";s:8:\"multiple\";}', 2096363677),
('hyperlocal_cache_settings:web', 'a:53:{s:8:\"siteName\";s:7:\"Bottega\";s:13:\"siteCopyright\";s:33:\"@ 2026 bottega all right reserved\";s:14:\"customerWebUrl\";s:30:\"https://bottega.shrinkcom.com/\";s:13:\"supportNumber\";s:11:\"+1234567890\";s:12:\"supportEmail\";s:19:\"support@bottega.com\";s:7:\"address\";s:4:\"test\";s:16:\"shortDescription\";s:4:\"test\";s:14:\"siteHeaderLogo\";s:40:\"settings/site-header-logo-1781004213.png\";s:18:\"siteHeaderDarkLogo\";s:45:\"settings/site-header-dark-logo-1781004213.png\";s:14:\"siteFooterLogo\";s:40:\"settings/site-footer-logo-1781004213.png\";s:11:\"siteFavicon\";s:36:\"settings/site-favicon-1781004213.png\";s:12:\"headerScript\";s:0:\"\";s:12:\"footerScript\";s:0:\"\";s:12:\"googleMapKey\";s:0:\"\";s:9:\"mapIframe\";s:0:\"\";s:18:\"appDownloadSection\";b:0;s:15:\"appSectionTitle\";s:0:\"\";s:17:\"appSectionTagline\";s:0:\"\";s:23:\"appSectionPlaystoreLink\";s:0:\"\";s:22:\"appSectionAppstoreLink\";s:0:\"\";s:26:\"appSectionShortDescription\";s:0:\"\";s:12:\"facebookLink\";s:0:\"\";s:13:\"instagramLink\";s:0:\"\";s:5:\"xLink\";s:0:\"\";s:11:\"youtubeLink\";s:0:\"\";s:22:\"shippingFeatureSection\";s:0:\"\";s:27:\"shippingFeatureSectionTitle\";s:0:\"\";s:33:\"shippingFeatureSectionDescription\";s:0:\"\";s:20:\"returnFeatureSection\";s:0:\"\";s:25:\"returnFeatureSectionTitle\";s:0:\"\";s:31:\"returnFeatureSectionDescription\";s:0:\"\";s:28:\"safetySecurityFeatureSection\";s:0:\"\";s:33:\"safetySecurityFeatureSectionTitle\";s:0:\"\";s:39:\"safetySecurityFeatureSectionDescription\";s:0:\"\";s:21:\"supportFeatureSection\";s:0:\"\";s:26:\"supportFeatureSectionTitle\";s:0:\"\";s:32:\"supportFeatureSectionDescription\";s:0:\"\";s:12:\"metaKeywords\";s:0:\"\";s:15:\"metaDescription\";s:0:\"\";s:16:\"allowedCountries\";a:0:{}s:23:\"enableCountryValidation\";b:0;s:16:\"defaultLongitude\";s:9:\"75.132656\";s:15:\"defaultLatitude\";s:9:\"22.756162\";s:18:\"returnRefundPolicy\";s:0:\"\";s:14:\"shippingPolicy\";s:0:\"\";s:13:\"privacyPolicy\";s:0:\"\";s:14:\"termsCondition\";s:0:\"\";s:7:\"aboutUs\";s:0:\"\";s:7:\"pwaName\";s:7:\"Bottega\";s:14:\"pwaDescription\";s:7:\"Bottega\";s:14:\"pwaLogo192x192\";s:0:\"\";s:14:\"pwaLogo512x512\";s:0:\"\";s:14:\"pwaLogo144x144\";s:0:\"\";}', 2096364213),
('hyperlocal_cache_spatie.permission.cache', 'a:3:{s:5:\"alias\";a:3:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";}s:11:\"permissions\";a:153:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:14:\"dashboard.view\";s:1:\"c\";s:5:\"admin\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:15:\"category.create\";s:1:\"c\";s:5:\"admin\";}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:13:\"category.edit\";s:1:\"c\";s:5:\"admin\";}i:3;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:15:\"category.delete\";s:1:\"c\";s:5:\"admin\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:13:\"category.view\";s:1:\"c\";s:5:\"admin\";}i:5;a:3:{s:1:\"a\";i:6;s:1:\"b\";s:12:\"brand.create\";s:1:\"c\";s:5:\"admin\";}i:6;a:3:{s:1:\"a\";i:7;s:1:\"b\";s:10:\"brand.edit\";s:1:\"c\";s:5:\"admin\";}i:7;a:3:{s:1:\"a\";i:8;s:1:\"b\";s:12:\"brand.delete\";s:1:\"c\";s:5:\"admin\";}i:8;a:3:{s:1:\"a\";i:9;s:1:\"b\";s:10:\"brand.view\";s:1:\"c\";s:5:\"admin\";}i:9;a:3:{s:1:\"a\";i:10;s:1:\"b\";s:13:\"seller.create\";s:1:\"c\";s:5:\"admin\";}i:10;a:3:{s:1:\"a\";i:11;s:1:\"b\";s:11:\"seller.edit\";s:1:\"c\";s:5:\"admin\";}i:11;a:3:{s:1:\"a\";i:12;s:1:\"b\";s:13:\"seller.delete\";s:1:\"c\";s:5:\"admin\";}i:12;a:3:{s:1:\"a\";i:13;s:1:\"b\";s:11:\"seller.view\";s:1:\"c\";s:5:\"admin\";}i:13;a:3:{s:1:\"a\";i:14;s:1:\"b\";s:16:\"setting.view.all\";s:1:\"c\";s:5:\"admin\";}i:14;a:3:{s:1:\"a\";i:15;s:1:\"b\";s:12:\"setting.view\";s:1:\"c\";s:5:\"admin\";}i:15;a:3:{s:1:\"a\";i:16;s:1:\"b\";s:12:\"setting.edit\";s:1:\"c\";s:5:\"admin\";}i:16;a:3:{s:1:\"a\";i:17;s:1:\"b\";s:19:\"setting.system.view\";s:1:\"c\";s:5:\"admin\";}i:17;a:3:{s:1:\"a\";i:18;s:1:\"b\";s:19:\"setting.system.edit\";s:1:\"c\";s:5:\"admin\";}i:18;a:3:{s:1:\"a\";i:19;s:1:\"b\";s:20:\"setting.storage.view\";s:1:\"c\";s:5:\"admin\";}i:19;a:3:{s:1:\"a\";i:20;s:1:\"b\";s:20:\"setting.storage.edit\";s:1:\"c\";s:5:\"admin\";}i:20;a:3:{s:1:\"a\";i:21;s:1:\"b\";s:18:\"setting.email.view\";s:1:\"c\";s:5:\"admin\";}i:21;a:3:{s:1:\"a\";i:22;s:1:\"b\";s:18:\"setting.email.edit\";s:1:\"c\";s:5:\"admin\";}i:22;a:3:{s:1:\"a\";i:23;s:1:\"b\";s:20:\"setting.payment.view\";s:1:\"c\";s:5:\"admin\";}i:23;a:3:{s:1:\"a\";i:24;s:1:\"b\";s:20:\"setting.payment.edit\";s:1:\"c\";s:5:\"admin\";}i:24;a:3:{s:1:\"a\";i:25;s:1:\"b\";s:27:\"setting.authentication.view\";s:1:\"c\";s:5:\"admin\";}i:25;a:3:{s:1:\"a\";i:26;s:1:\"b\";s:27:\"setting.authentication.edit\";s:1:\"c\";s:5:\"admin\";}i:26;a:3:{s:1:\"a\";i:27;s:1:\"b\";s:25:\"setting.notification.view\";s:1:\"c\";s:5:\"admin\";}i:27;a:3:{s:1:\"a\";i:28;s:1:\"b\";s:25:\"setting.notification.edit\";s:1:\"c\";s:5:\"admin\";}i:28;a:3:{s:1:\"a\";i:29;s:1:\"b\";s:16:\"setting.web.view\";s:1:\"c\";s:5:\"admin\";}i:29;a:3:{s:1:\"a\";i:30;s:1:\"b\";s:16:\"setting.web.edit\";s:1:\"c\";s:5:\"admin\";}i:30;a:3:{s:1:\"a\";i:31;s:1:\"b\";s:16:\"setting.app.view\";s:1:\"c\";s:5:\"admin\";}i:31;a:3:{s:1:\"a\";i:32;s:1:\"b\";s:16:\"setting.app.edit\";s:1:\"c\";s:5:\"admin\";}i:32;a:3:{s:1:\"a\";i:33;s:1:\"b\";s:25:\"setting.delivery_boy.view\";s:1:\"c\";s:5:\"admin\";}i:33;a:3:{s:1:\"a\";i:34;s:1:\"b\";s:25:\"setting.delivery_boy.edit\";s:1:\"c\";s:5:\"admin\";}i:34;a:3:{s:1:\"a\";i:35;s:1:\"b\";s:34:\"setting.home_general_settings.view\";s:1:\"c\";s:5:\"admin\";}i:35;a:3:{s:1:\"a\";i:36;s:1:\"b\";s:34:\"setting.home_general_settings.edit\";s:1:\"c\";s:5:\"admin\";}i:36;a:3:{s:1:\"a\";i:37;s:1:\"b\";s:11:\"role.create\";s:1:\"c\";s:5:\"admin\";}i:37;a:3:{s:1:\"a\";i:38;s:1:\"b\";s:9:\"role.edit\";s:1:\"c\";s:5:\"admin\";}i:38;a:3:{s:1:\"a\";i:39;s:1:\"b\";s:11:\"role.delete\";s:1:\"c\";s:5:\"admin\";}i:39;a:3:{s:1:\"a\";i:40;s:1:\"b\";s:9:\"role.view\";s:1:\"c\";s:5:\"admin\";}i:40;a:3:{s:1:\"a\";i:41;s:1:\"b\";s:20:\"role.permission.view\";s:1:\"c\";s:5:\"admin\";}i:41;a:3:{s:1:\"a\";i:42;s:1:\"b\";s:20:\"role.permission.edit\";s:1:\"c\";s:5:\"admin\";}i:42;a:3:{s:1:\"a\";i:43;s:1:\"b\";s:14:\"tax_class.view\";s:1:\"c\";s:5:\"admin\";}i:43;a:3:{s:1:\"a\";i:44;s:1:\"b\";s:16:\"tax_class.create\";s:1:\"c\";s:5:\"admin\";}i:44;a:3:{s:1:\"a\";i:45;s:1:\"b\";s:14:\"tax_class.edit\";s:1:\"c\";s:5:\"admin\";}i:45;a:3:{s:1:\"a\";i:46;s:1:\"b\";s:16:\"tax_class.delete\";s:1:\"c\";s:5:\"admin\";}i:46;a:3:{s:1:\"a\";i:47;s:1:\"b\";s:18:\"system_user.create\";s:1:\"c\";s:5:\"admin\";}i:47;a:3:{s:1:\"a\";i:48;s:1:\"b\";s:16:\"system_user.edit\";s:1:\"c\";s:5:\"admin\";}i:48;a:3:{s:1:\"a\";i:49;s:1:\"b\";s:18:\"system_user.delete\";s:1:\"c\";s:5:\"admin\";}i:49;a:3:{s:1:\"a\";i:50;s:1:\"b\";s:16:\"system_user.view\";s:1:\"c\";s:5:\"admin\";}i:50;a:3:{s:1:\"a\";i:51;s:1:\"b\";s:10:\"faq.create\";s:1:\"c\";s:5:\"admin\";}i:51;a:3:{s:1:\"a\";i:52;s:1:\"b\";s:8:\"faq.edit\";s:1:\"c\";s:5:\"admin\";}i:52;a:3:{s:1:\"a\";i:53;s:1:\"b\";s:10:\"faq.delete\";s:1:\"c\";s:5:\"admin\";}i:53;a:3:{s:1:\"a\";i:54;s:1:\"b\";s:8:\"faq.view\";s:1:\"c\";s:5:\"admin\";}i:54;a:3:{s:1:\"a\";i:55;s:1:\"b\";s:13:\"banner.create\";s:1:\"c\";s:5:\"admin\";}i:55;a:3:{s:1:\"a\";i:56;s:1:\"b\";s:11:\"banner.edit\";s:1:\"c\";s:5:\"admin\";}i:56;a:3:{s:1:\"a\";i:57;s:1:\"b\";s:13:\"banner.delete\";s:1:\"c\";s:5:\"admin\";}i:57;a:3:{s:1:\"a\";i:58;s:1:\"b\";s:11:\"banner.view\";s:1:\"c\";s:5:\"admin\";}i:58;a:3:{s:1:\"a\";i:59;s:1:\"b\";s:20:\"delivery_zone.create\";s:1:\"c\";s:5:\"admin\";}i:59;a:3:{s:1:\"a\";i:60;s:1:\"b\";s:18:\"delivery_zone.edit\";s:1:\"c\";s:5:\"admin\";}i:60;a:3:{s:1:\"a\";i:61;s:1:\"b\";s:20:\"delivery_zone.delete\";s:1:\"c\";s:5:\"admin\";}i:61;a:3:{s:1:\"a\";i:62;s:1:\"b\";s:18:\"delivery_zone.view\";s:1:\"c\";s:5:\"admin\";}i:62;a:3:{s:1:\"a\";i:63;s:1:\"b\";s:23:\"featured_section.create\";s:1:\"c\";s:5:\"admin\";}i:63;a:3:{s:1:\"a\";i:64;s:1:\"b\";s:21:\"featured_section.edit\";s:1:\"c\";s:5:\"admin\";}i:64;a:3:{s:1:\"a\";i:65;s:1:\"b\";s:23:\"featured_section.delete\";s:1:\"c\";s:5:\"admin\";}i:65;a:3:{s:1:\"a\";i:66;s:1:\"b\";s:31:\"featured_section.sorting_modify\";s:1:\"c\";s:5:\"admin\";}i:66;a:3:{s:1:\"a\";i:67;s:1:\"b\";s:21:\"featured_section.view\";s:1:\"c\";s:5:\"admin\";}i:67;a:3:{s:1:\"a\";i:68;s:1:\"b\";s:29:\"featured_section.sorting_view\";s:1:\"c\";s:5:\"admin\";}i:68;a:3:{s:1:\"a\";i:69;s:1:\"b\";s:17:\"delivery_boy.edit\";s:1:\"c\";s:5:\"admin\";}i:69;a:3:{s:1:\"a\";i:70;s:1:\"b\";s:19:\"delivery_boy.delete\";s:1:\"c\";s:5:\"admin\";}i:70;a:3:{s:1:\"a\";i:71;s:1:\"b\";s:17:\"delivery_boy.view\";s:1:\"c\";s:5:\"admin\";}i:71;a:3:{s:1:\"a\";i:72;s:1:\"b\";s:25:\"delivery_boy_earning.view\";s:1:\"c\";s:5:\"admin\";}i:72;a:3:{s:1:\"a\";i:73;s:1:\"b\";s:36:\"delivery_boy_earning.process_payment\";s:1:\"c\";s:5:\"admin\";}i:73;a:3:{s:1:\"a\";i:74;s:1:\"b\";s:33:\"delivery_boy_cash_collection.view\";s:1:\"c\";s:5:\"admin\";}i:74;a:3:{s:1:\"a\";i:75;s:1:\"b\";s:36:\"delivery_boy_cash_collection.process\";s:1:\"c\";s:5:\"admin\";}i:75;a:3:{s:1:\"a\";i:76;s:1:\"b\";s:28:\"delivery_boy_withdrawal.view\";s:1:\"c\";s:5:\"admin\";}i:76;a:3:{s:1:\"a\";i:77;s:1:\"b\";s:31:\"delivery_boy_withdrawal.process\";s:1:\"c\";s:5:\"admin\";}i:77;a:3:{s:1:\"a\";i:78;s:1:\"b\";s:22:\"seller_withdrawal.view\";s:1:\"c\";s:5:\"admin\";}i:78;a:3:{s:1:\"a\";i:79;s:1:\"b\";s:25:\"seller_withdrawal.process\";s:1:\"c\";s:5:\"admin\";}i:79;a:3:{s:1:\"a\";i:80;s:1:\"b\";s:15:\"commission.view\";s:1:\"c\";s:5:\"admin\";}i:80;a:3:{s:1:\"a\";i:81;s:1:\"b\";s:17:\"commission.settle\";s:1:\"c\";s:5:\"admin\";}i:81;a:3:{s:1:\"a\";i:82;s:1:\"b\";s:11:\"orders.view\";s:1:\"c\";s:5:\"admin\";}i:82;a:3:{s:1:\"a\";i:83;s:1:\"b\";s:11:\"return.view\";s:1:\"c\";s:5:\"admin\";}i:83;a:3:{s:1:\"a\";i:84;s:1:\"b\";s:12:\"product.view\";s:1:\"c\";s:5:\"admin\";}i:84;a:3:{s:1:\"a\";i:85;s:1:\"b\";s:21:\"product.status_update\";s:1:\"c\";s:5:\"admin\";}i:85;a:3:{s:1:\"a\";i:86;s:1:\"b\";s:17:\"product_faqs.view\";s:1:\"c\";s:5:\"admin\";}i:86;a:3:{s:1:\"a\";i:87;s:1:\"b\";s:12:\"promo.create\";s:1:\"c\";s:5:\"admin\";}i:87;a:3:{s:1:\"a\";i:88;s:1:\"b\";s:10:\"promo.edit\";s:1:\"c\";s:5:\"admin\";}i:88;a:3:{s:1:\"a\";i:89;s:1:\"b\";s:12:\"promo.delete\";s:1:\"c\";s:5:\"admin\";}i:89;a:3:{s:1:\"a\";i:90;s:1:\"b\";s:10:\"promo.view\";s:1:\"c\";s:5:\"admin\";}i:90;a:3:{s:1:\"a\";i:91;s:1:\"b\";s:19:\"notification.create\";s:1:\"c\";s:5:\"admin\";}i:91;a:3:{s:1:\"a\";i:92;s:1:\"b\";s:17:\"notification.edit\";s:1:\"c\";s:5:\"admin\";}i:92;a:3:{s:1:\"a\";i:93;s:1:\"b\";s:19:\"notification.delete\";s:1:\"c\";s:5:\"admin\";}i:93;a:3:{s:1:\"a\";i:94;s:1:\"b\";s:17:\"notification.view\";s:1:\"c\";s:5:\"admin\";}i:94;a:3:{s:1:\"a\";i:95;s:1:\"b\";s:22:\"subscription_plan.view\";s:1:\"c\";s:5:\"admin\";}i:95;a:3:{s:1:\"a\";i:96;s:1:\"b\";s:24:\"subscription_plan.create\";s:1:\"c\";s:5:\"admin\";}i:96;a:3:{s:1:\"a\";i:97;s:1:\"b\";s:22:\"subscription_plan.edit\";s:1:\"c\";s:5:\"admin\";}i:97;a:3:{s:1:\"a\";i:98;s:1:\"b\";s:24:\"subscription_plan.delete\";s:1:\"c\";s:5:\"admin\";}i:98;a:3:{s:1:\"a\";i:99;s:1:\"b\";s:28:\"subscription_subscriber.view\";s:1:\"c\";s:5:\"admin\";}i:99;a:3:{s:1:\"a\";i:100;s:1:\"b\";s:10:\"store.view\";s:1:\"c\";s:5:\"admin\";}i:100;a:3:{s:1:\"a\";i:101;s:1:\"b\";s:12:\"store.verify\";s:1:\"c\";s:5:\"admin\";}i:101;a:3:{s:1:\"a\";i:102;s:1:\"b\";s:13:\"customer.view\";s:1:\"c\";s:5:\"admin\";}i:102;a:3:{s:1:\"a\";i:103;s:1:\"b\";s:14:\"dashboard.view\";s:1:\"c\";s:6:\"seller\";}i:103;a:3:{s:1:\"a\";i:104;s:1:\"b\";s:9:\"role.view\";s:1:\"c\";s:6:\"seller\";}i:104;a:3:{s:1:\"a\";i:105;s:1:\"b\";s:11:\"role.create\";s:1:\"c\";s:6:\"seller\";}i:105;a:3:{s:1:\"a\";i:106;s:1:\"b\";s:9:\"role.edit\";s:1:\"c\";s:6:\"seller\";}i:106;a:3:{s:1:\"a\";i:107;s:1:\"b\";s:11:\"role.delete\";s:1:\"c\";s:6:\"seller\";}i:107;a:3:{s:1:\"a\";i:108;s:1:\"b\";s:20:\"role.permission.view\";s:1:\"c\";s:6:\"seller\";}i:108;a:3:{s:1:\"a\";i:109;s:1:\"b\";s:20:\"role.permission.edit\";s:1:\"c\";s:6:\"seller\";}i:109;a:3:{s:1:\"a\";i:110;s:1:\"b\";s:18:\"system_user.create\";s:1:\"c\";s:6:\"seller\";}i:110;a:3:{s:1:\"a\";i:111;s:1:\"b\";s:16:\"system_user.edit\";s:1:\"c\";s:6:\"seller\";}i:111;a:3:{s:1:\"a\";i:112;s:1:\"b\";s:18:\"system_user.delete\";s:1:\"c\";s:6:\"seller\";}i:112;a:3:{s:1:\"a\";i:113;s:1:\"b\";s:16:\"system_user.view\";s:1:\"c\";s:6:\"seller\";}i:113;a:3:{s:1:\"a\";i:114;s:1:\"b\";s:10:\"store.view\";s:1:\"c\";s:6:\"seller\";}i:114;a:3:{s:1:\"a\";i:115;s:1:\"b\";s:12:\"store.create\";s:1:\"c\";s:6:\"seller\";}i:115;a:3:{s:1:\"a\";i:116;s:1:\"b\";s:10:\"store.edit\";s:1:\"c\";s:6:\"seller\";}i:116;a:3:{s:1:\"a\";i:117;s:1:\"b\";s:12:\"store.delete\";s:1:\"c\";s:6:\"seller\";}i:117;a:3:{s:1:\"a\";i:118;s:1:\"b\";s:14:\"attribute.view\";s:1:\"c\";s:6:\"seller\";}i:118;a:3:{s:1:\"a\";i:119;s:1:\"b\";s:16:\"attribute.create\";s:1:\"c\";s:6:\"seller\";}i:119;a:3:{s:1:\"a\";i:120;s:1:\"b\";s:14:\"attribute.edit\";s:1:\"c\";s:6:\"seller\";}i:120;a:3:{s:1:\"a\";i:121;s:1:\"b\";s:16:\"attribute.delete\";s:1:\"c\";s:6:\"seller\";}i:121;a:3:{s:1:\"a\";i:122;s:1:\"b\";s:24:\"product_condition.create\";s:1:\"c\";s:6:\"seller\";}i:122;a:3:{s:1:\"a\";i:123;s:1:\"b\";s:22:\"product_condition.edit\";s:1:\"c\";s:6:\"seller\";}i:123;a:3:{s:1:\"a\";i:124;s:1:\"b\";s:24:\"product_condition.delete\";s:1:\"c\";s:6:\"seller\";}i:124;a:3:{s:1:\"a\";i:125;s:1:\"b\";s:12:\"product.view\";s:1:\"c\";s:6:\"seller\";}i:125;a:3:{s:1:\"a\";i:126;s:1:\"b\";s:14:\"product.create\";s:1:\"c\";s:6:\"seller\";}i:126;a:3:{s:1:\"a\";i:127;s:1:\"b\";s:12:\"product.edit\";s:1:\"c\";s:6:\"seller\";}i:127;a:3:{s:1:\"a\";i:128;s:1:\"b\";s:14:\"product.delete\";s:1:\"c\";s:6:\"seller\";}i:128;a:3:{s:1:\"a\";i:129;s:1:\"b\";s:16:\"product_faq.view\";s:1:\"c\";s:6:\"seller\";}i:129;a:3:{s:1:\"a\";i:130;s:1:\"b\";s:18:\"product_faq.create\";s:1:\"c\";s:6:\"seller\";}i:130;a:3:{s:1:\"a\";i:131;s:1:\"b\";s:16:\"product_faq.edit\";s:1:\"c\";s:6:\"seller\";}i:131;a:3:{s:1:\"a\";i:132;s:1:\"b\";s:18:\"product_faq.delete\";s:1:\"c\";s:6:\"seller\";}i:132;a:3:{s:1:\"a\";i:133;s:1:\"b\";s:10:\"order.view\";s:1:\"c\";s:6:\"seller\";}i:133;a:3:{s:1:\"a\";i:134;s:1:\"b\";s:10:\"order.edit\";s:1:\"c\";s:6:\"seller\";}i:134;a:3:{s:1:\"a\";i:135;s:1:\"b\";s:19:\"order.update_status\";s:1:\"c\";s:6:\"seller\";}i:135;a:3:{s:1:\"a\";i:136;s:1:\"b\";s:12:\"earning.view\";s:1:\"c\";s:6:\"seller\";}i:136;a:3:{s:1:\"a\";i:137;s:1:\"b\";s:19:\"notification.create\";s:1:\"c\";s:6:\"seller\";}i:137;a:3:{s:1:\"a\";i:138;s:1:\"b\";s:17:\"notification.view\";s:1:\"c\";s:6:\"seller\";}i:138;a:3:{s:1:\"a\";i:139;s:1:\"b\";s:17:\"notification.edit\";s:1:\"c\";s:6:\"seller\";}i:139;a:3:{s:1:\"a\";i:140;s:1:\"b\";s:19:\"notification.delete\";s:1:\"c\";s:6:\"seller\";}i:140;a:3:{s:1:\"a\";i:141;s:1:\"b\";s:15:\"tax_rate.create\";s:1:\"c\";s:6:\"seller\";}i:141;a:3:{s:1:\"a\";i:142;s:1:\"b\";s:13:\"tax_rate.edit\";s:1:\"c\";s:6:\"seller\";}i:142;a:3:{s:1:\"a\";i:143;s:1:\"b\";s:15:\"tax_rate.delete\";s:1:\"c\";s:6:\"seller\";}i:143;a:3:{s:1:\"a\";i:144;s:1:\"b\";s:13:\"tax_rate.view\";s:1:\"c\";s:6:\"seller\";}i:144;a:3:{s:1:\"a\";i:145;s:1:\"b\";s:11:\"wallet.view\";s:1:\"c\";s:6:\"seller\";}i:145;a:3:{s:1:\"a\";i:146;s:1:\"b\";s:15:\"withdrawal.view\";s:1:\"c\";s:6:\"seller\";}i:146;a:3:{s:1:\"a\";i:147;s:1:\"b\";s:18:\"withdrawal.request\";s:1:\"c\";s:6:\"seller\";}i:147;a:3:{s:1:\"a\";i:148;s:1:\"b\";s:11:\"return.view\";s:1:\"c\";s:6:\"seller\";}i:148;a:3:{s:1:\"a\";i:149;s:1:\"b\";s:13:\"return.decide\";s:1:\"c\";s:6:\"seller\";}i:149;a:3:{s:1:\"a\";i:150;s:1:\"b\";s:13:\"category.view\";s:1:\"c\";s:6:\"seller\";}i:150;a:3:{s:1:\"a\";i:151;s:1:\"b\";s:10:\"brand.view\";s:1:\"c\";s:6:\"seller\";}i:151;a:3:{s:1:\"a\";i:152;s:1:\"b\";s:17:\"subscription.view\";s:1:\"c\";s:6:\"seller\";}i:152;a:3:{s:1:\"a\";i:153;s:1:\"b\";s:16:\"subscription.buy\";s:1:\"c\";s:6:\"seller\";}}s:5:\"roles\";a:0:{}}', 1781009886);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `uuid`, `user_id`, `created_at`, `updated_at`) VALUES
(1, '8c5cd926-bc29-46cf-a1c2-44a45f919cd6', 6, '2026-06-13 11:11:43', '2026-06-13 11:11:43');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint UNSIGNED NOT NULL,
  `cart_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `save_for_later` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `product_variant_id`, `store_id`, `quantity`, `save_for_later`, `created_at`, `updated_at`) VALUES
(41, 1, 11, 11, 1, 2, '0', '2026-07-06 07:28:15', '2026-07-06 07:28:27');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `requires_approval` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int NOT NULL DEFAULT '0',
  `is_home_category` tinyint(1) NOT NULL DEFAULT '0',
  `commission` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT 'Commission percentage for sellers',
  `background_type` enum('image','color') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `background_color` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `font_color` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `uuid`, `parent_id`, `title`, `slug`, `description`, `status`, `requires_approval`, `sort_order`, `is_home_category`, `commission`, `background_type`, `background_color`, `font_color`, `metadata`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '49f8b485-aa83-4199-b083-2aceb212092a', NULL, 'food', 'food-1', 'food', 'active', 0, 2, 1, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 09:57:39', '2026-06-13 14:20:05'),
(2, '4b834c63-0553-4dfa-9c85-0caf60e4a43a', NULL, 'Stationery & Books', 'stationery-books', 'Stationery & Books', 'active', 0, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 09:58:05', '2026-06-13 14:19:30'),
(3, 'd9f6b5db-8591-4a66-bc78-28b92c0cd258', NULL, 'Grocery', 'grocery', 'Grocery', 'active', 0, 1, 1, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 10:16:15', '2026-06-13 14:19:48'),
(4, 'b2cb49b9-8ae0-4bc2-8525-95ae38320fd5', NULL, 'Fashion', 'fashion', 'Fashion', 'active', 0, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, '2026-06-10 10:46:19', '2026-06-10 10:27:04', '2026-06-10 10:46:19'),
(5, '517ad772-5b9d-467e-af48-6b8df611878a', 3, 'Non Veg Snacks', 'non-veg-snacks-1', 'Non Veg Snacks', 'active', 0, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 11:00:12', '2026-06-10 13:08:04'),
(6, '02f700ca-83df-4823-a5a6-87d1252a6377', 3, 'Green & Herbal Tea', 'green-herbal-tea', 'Green & Herbal Tea', 'active', 0, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 11:12:48', '2026-06-10 11:12:48'),
(7, 'd81b22b2-f6b6-4523-b383-ea44f1ecce2d', 3, 'Dairy,Bread & Eggs', 'dairybread-eggs', 'Dairy,Bread & Eggs', 'active', 0, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 11:25:00', '2026-06-10 11:25:00'),
(8, 'bca65aef-f481-44e1-82c0-1a4a6090fefc', NULL, 'Seasonal Specials', 'seasonal-specials', 'Seasonal Specials', 'active', 0, 4, 1, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 11:42:31', '2026-06-13 14:19:48'),
(9, 'b4103ba1-5c70-49ac-9fca-d106b4e4ef4f', 3, 'Sweet & Chocolates', 'sweet-chocolates', 'Sweet & Chocolates', 'active', 1, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 13:02:50', '2026-06-10 13:02:50'),
(10, 'b40f6622-4737-48b8-ab92-6a4d5755040b', 7, 'Breads & Buns', 'breads-buns', 'Breads & Buns', 'active', 1, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 13:03:39', '2026-06-10 13:03:39'),
(11, '6b175e16-6e1a-41e5-a0a8-7964fd0c66db', 7, 'Eggs', 'eggs', 'Eggs', 'active', 0, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 13:05:04', '2026-06-10 13:05:04'),
(12, 'eab5fcdf-e077-4d65-84e1-f3c37adbec6b', NULL, 'Fresh Meat', 'fresh-meat', 'Fresh Meat', 'active', 0, 5, 1, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 13:07:11', '2026-06-13 14:19:48'),
(13, '77f787a6-a1f9-4be4-adb4-5cd5596904da', NULL, 'Frozen Vegetables', 'frozen-vegetables', 'Frozen Vegetables', 'active', 0, 3, 1, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 13:08:57', '2026-06-13 14:19:48'),
(14, 'b46ce366-50e1-432f-b21b-fe49e239cfa0', 3, 'Grains & Cereals', 'grains-cereals', 'Grains & Cereals', 'active', 0, 0, 0, 0.00, NULL, '#000000', '#000000', NULL, NULL, '2026-06-10 13:10:34', '2026-06-10 13:10:34');

-- --------------------------------------------------------

--
-- Table structure for table `category_featured_section`
--

CREATE TABLE `category_featured_section` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `featured_section_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category_featured_section`
--

INSERT INTO `category_featured_section` (`id`, `category_id`, `featured_section_id`, `created_at`, `updated_at`) VALUES
(1, 3, 1, '2026-06-13 13:40:30', '2026-06-13 13:40:30'),
(2, 14, 1, '2026-06-13 13:40:30', '2026-06-13 13:40:30'),
(3, 6, 1, '2026-06-13 13:40:30', '2026-06-13 13:40:30'),
(4, 3, 2, '2026-06-13 13:41:55', '2026-06-13 13:41:55'),
(5, 14, 2, '2026-06-13 13:41:55', '2026-06-13 13:41:55'),
(6, 6, 2, '2026-06-13 13:41:55', '2026-06-13 13:41:55');

-- --------------------------------------------------------

--
-- Table structure for table `category_product`
--

CREATE TABLE `category_product` (
  `category_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category_product_conditions`
--

CREATE TABLE `category_product_conditions` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `product_condition_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `collections`
--

CREATE TABLE `collections` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('manual','smart') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `visibility` enum('published','draft') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadata` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `iso3` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `iso2` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numeric_code` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phonecode` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `capital` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_symbol` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tld` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `native` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subregion` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `timezones` json DEFAULT NULL,
  `translations` json DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `emoji` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emojiU` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `flag` tinyint(1) DEFAULT NULL,
  `wikiDataId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `name`, `iso3`, `iso2`, `numeric_code`, `phonecode`, `capital`, `currency`, `currency_name`, `currency_symbol`, `tld`, `native`, `region`, `subregion`, `timezones`, `translations`, `latitude`, `longitude`, `emoji`, `emojiU`, `flag`, `wikiDataId`, `created_at`, `updated_at`) VALUES
(1, 'Afghanistan', 'AFG', 'AF', '004', '93', 'Kabul', 'AFN', 'Afghan afghani', '؋', '.af', 'افغانستان', 'Asia', 'Southern Asia', '[{\"tzName\": \"Afghanistan Time\", \"zoneName\": \"Asia/Kabul\", \"gmtOffset\": 16200, \"abbreviation\": \"AFT\", \"gmtOffsetName\": \"UTC+04:30\"}]', '{\"br\": \"Afeganistão\", \"cn\": \"阿富汗\", \"de\": \"Afghanistan\", \"es\": \"Afganistán\", \"fa\": \"افغانستان\", \"fr\": \"Afghanistan\", \"hr\": \"Afganistan\", \"it\": \"Afghanistan\", \"ja\": \"アフガニスタン\", \"kr\": \"아프가니스탄\", \"nl\": \"Afghanistan\", \"pt\": \"Afeganistão\"}', 33.00000000, 65.00000000, '??', 'U+1F1E6 U+1F1EB', 1, 'Q889', '2018-07-20 20:11:03', '2021-12-11 12:49:42'),
(2, 'Aland Islands', 'ALA', 'AX', '248', '+358-18', 'Mariehamn', 'EUR', 'Euro', '€', '.ax', 'Åland', 'Europe', 'Northern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Mariehamn\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Ilhas de Aland\", \"cn\": \"奥兰群岛\", \"de\": \"Åland\", \"es\": \"Alandia\", \"fa\": \"جزایر الند\", \"fr\": \"Åland\", \"hr\": \"Ålandski otoci\", \"it\": \"Isole Aland\", \"ja\": \"オーランド諸島\", \"kr\": \"올란드 제도\", \"nl\": \"Ålandeilanden\", \"pt\": \"Ilhas de Aland\"}', 60.11666700, 19.90000000, '??', 'U+1F1E6 U+1F1FD', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 12:56:03'),
(3, 'Albania', 'ALB', 'AL', '008', '355', 'Tirana', 'ALL', 'Albanian lek', 'Lek', '.al', 'Shqipëria', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Tirane\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Albânia\", \"cn\": \"阿尔巴尼亚\", \"de\": \"Albanien\", \"es\": \"Albania\", \"fa\": \"آلبانی\", \"fr\": \"Albanie\", \"hr\": \"Albanija\", \"it\": \"Albania\", \"ja\": \"アルバニア\", \"kr\": \"알바니아\", \"nl\": \"Albanië\", \"pt\": \"Albânia\"}', 41.00000000, 20.00000000, '??', 'U+1F1E6 U+1F1F1', 1, 'Q222', '2018-07-20 20:11:03', '2021-12-11 12:50:01'),
(4, 'Algeria', 'DZA', 'DZ', '012', '213', 'Algiers', 'DZD', 'Algerian dinar', 'دج', '.dz', 'الجزائر', 'Africa', 'Northern Africa', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Africa/Algiers\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Argélia\", \"cn\": \"阿尔及利亚\", \"de\": \"Algerien\", \"es\": \"Argelia\", \"fa\": \"الجزایر\", \"fr\": \"Algérie\", \"hr\": \"Alžir\", \"it\": \"Algeria\", \"ja\": \"アルジェリア\", \"kr\": \"알제리\", \"nl\": \"Algerije\", \"pt\": \"Argélia\"}', 28.00000000, 3.00000000, '??', 'U+1F1E9 U+1F1FF', 1, 'Q262', '2018-07-20 20:11:03', '2021-12-11 12:50:10'),
(5, 'American Samoa', 'ASM', 'AS', '016', '+1-684', 'Pago Pago', 'USD', 'US Dollar', '$', '.as', 'American Samoa', 'Oceania', 'Polynesia', '[{\"tzName\": \"Samoa Standard Time\", \"zoneName\": \"Pacific/Pago_Pago\", \"gmtOffset\": -39600, \"abbreviation\": \"SST\", \"gmtOffsetName\": \"UTC-11:00\"}]', '{\"br\": \"Samoa Americana\", \"cn\": \"美属萨摩亚\", \"de\": \"Amerikanisch-Samoa\", \"es\": \"Samoa Americana\", \"fa\": \"ساموآی آمریکا\", \"fr\": \"Samoa américaines\", \"hr\": \"Američka Samoa\", \"it\": \"Samoa Americane\", \"ja\": \"アメリカ領サモア\", \"kr\": \"아메리칸사모아\", \"nl\": \"Amerikaans Samoa\", \"pt\": \"Samoa Americana\"}', -14.33333333, -170.00000000, '??', 'U+1F1E6 U+1F1F8', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 12:55:50'),
(6, 'Andorra', 'AND', 'AD', '020', '376', 'Andorra la Vella', 'EUR', 'Euro', '€', '.ad', 'Andorra', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Andorra\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Andorra\", \"cn\": \"安道尔\", \"de\": \"Andorra\", \"es\": \"Andorra\", \"fa\": \"آندورا\", \"fr\": \"Andorre\", \"hr\": \"Andora\", \"it\": \"Andorra\", \"ja\": \"アンドラ\", \"kr\": \"안도라\", \"nl\": \"Andorra\", \"pt\": \"Andorra\"}', 42.50000000, 1.50000000, '??', 'U+1F1E6 U+1F1E9', 1, 'Q228', '2018-07-20 20:11:03', '2021-12-11 12:50:22'),
(7, 'Angola', 'AGO', 'AO', '024', '244', 'Luanda', 'AOA', 'Angolan kwanza', 'Kz', '.ao', 'Angola', 'Africa', 'Middle Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Luanda\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Angola\", \"cn\": \"安哥拉\", \"de\": \"Angola\", \"es\": \"Angola\", \"fa\": \"آنگولا\", \"fr\": \"Angola\", \"hr\": \"Angola\", \"it\": \"Angola\", \"ja\": \"アンゴラ\", \"kr\": \"앙골라\", \"nl\": \"Angola\", \"pt\": \"Angola\"}', -12.50000000, 18.50000000, '??', 'U+1F1E6 U+1F1F4', 1, 'Q916', '2018-07-20 20:11:03', '2021-12-11 12:50:31'),
(8, 'Anguilla', 'AIA', 'AI', '660', '+1-264', 'The Valley', 'XCD', 'East Caribbean dollar', '$', '.ai', 'Anguilla', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Anguilla\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Anguila\", \"cn\": \"安圭拉\", \"de\": \"Anguilla\", \"es\": \"Anguilla\", \"fa\": \"آنگویلا\", \"fr\": \"Anguilla\", \"hr\": \"Angvila\", \"it\": \"Anguilla\", \"ja\": \"アンギラ\", \"kr\": \"앵귈라\", \"nl\": \"Anguilla\", \"pt\": \"Anguila\"}', 18.25000000, -63.16666666, '??', 'U+1F1E6 U+1F1EE', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 12:50:46'),
(9, 'Antarctica', 'ATA', 'AQ', '010', '672', '', 'AAD', 'Antarctican dollar', '$', '.aq', 'Antarctica', 'Polar', '', '[{\"tzName\": \"Australian Western Standard Time\", \"zoneName\": \"Antarctica/Casey\", \"gmtOffset\": 39600, \"abbreviation\": \"AWST\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Davis Time\", \"zoneName\": \"Antarctica/Davis\", \"gmtOffset\": 25200, \"abbreviation\": \"DAVT\", \"gmtOffsetName\": \"UTC+07:00\"}, {\"tzName\": \"Dumont d\'Urville Time\", \"zoneName\": \"Antarctica/DumontDUrville\", \"gmtOffset\": 36000, \"abbreviation\": \"DDUT\", \"gmtOffsetName\": \"UTC+10:00\"}, {\"tzName\": \"Mawson Station Time\", \"zoneName\": \"Antarctica/Mawson\", \"gmtOffset\": 18000, \"abbreviation\": \"MAWT\", \"gmtOffsetName\": \"UTC+05:00\"}, {\"tzName\": \"New Zealand Daylight Time\", \"zoneName\": \"Antarctica/McMurdo\", \"gmtOffset\": 46800, \"abbreviation\": \"NZDT\", \"gmtOffsetName\": \"UTC+13:00\"}, {\"tzName\": \"Chile Summer Time\", \"zoneName\": \"Antarctica/Palmer\", \"gmtOffset\": -10800, \"abbreviation\": \"CLST\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Rothera Research Station Time\", \"zoneName\": \"Antarctica/Rothera\", \"gmtOffset\": -10800, \"abbreviation\": \"ROTT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Showa Station Time\", \"zoneName\": \"Antarctica/Syowa\", \"gmtOffset\": 10800, \"abbreviation\": \"SYOT\", \"gmtOffsetName\": \"UTC+03:00\"}, {\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Antarctica/Troll\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}, {\"tzName\": \"Vostok Station Time\", \"zoneName\": \"Antarctica/Vostok\", \"gmtOffset\": 21600, \"abbreviation\": \"VOST\", \"gmtOffsetName\": \"UTC+06:00\"}]', '{\"br\": \"Antártida\", \"cn\": \"南极洲\", \"de\": \"Antarktika\", \"es\": \"Antártida\", \"fa\": \"جنوبگان\", \"fr\": \"Antarctique\", \"hr\": \"Antarktika\", \"it\": \"Antartide\", \"ja\": \"南極大陸\", \"kr\": \"남극\", \"nl\": \"Antarctica\", \"pt\": \"Antárctida\"}', -74.65000000, 4.48000000, '??', 'U+1F1E6 U+1F1F6', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:49:17'),
(10, 'Antigua And Barbuda', 'ATG', 'AG', '028', '+1-268', 'St. John\'s', 'XCD', 'Eastern Caribbean dollar', '$', '.ag', 'Antigua and Barbuda', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Antigua\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Antígua e Barbuda\", \"cn\": \"安提瓜和巴布达\", \"de\": \"Antigua und Barbuda\", \"es\": \"Antigua y Barbuda\", \"fa\": \"آنتیگوا و باربودا\", \"fr\": \"Antigua-et-Barbuda\", \"hr\": \"Antigva i Barbuda\", \"it\": \"Antigua e Barbuda\", \"ja\": \"アンティグア・バーブーダ\", \"kr\": \"앤티가 바부다\", \"nl\": \"Antigua en Barbuda\", \"pt\": \"Antígua e Barbuda\"}', 17.05000000, -61.80000000, '??', 'U+1F1E6 U+1F1EC', 1, 'Q781', '2018-07-20 20:11:03', '2021-12-11 12:56:34'),
(11, 'Argentina', 'ARG', 'AR', '032', '54', 'Buenos Aires', 'ARS', 'Argentine peso', '$', '.ar', 'Argentina', 'Americas', 'South America', '[{\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Buenos_Aires\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Catamarca\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Cordoba\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Jujuy\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/La_Rioja\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Mendoza\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Rio_Gallegos\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Salta\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/San_Juan\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/San_Luis\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Tucuman\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Argentina Time\", \"zoneName\": \"America/Argentina/Ushuaia\", \"gmtOffset\": -10800, \"abbreviation\": \"ART\", \"gmtOffsetName\": \"UTC-03:00\"}]', '{\"br\": \"Argentina\", \"cn\": \"阿根廷\", \"de\": \"Argentinien\", \"es\": \"Argentina\", \"fa\": \"آرژانتین\", \"fr\": \"Argentine\", \"hr\": \"Argentina\", \"it\": \"Argentina\", \"ja\": \"アルゼンチン\", \"kr\": \"아르헨티나\", \"nl\": \"Argentinië\", \"pt\": \"Argentina\"}', -34.00000000, -64.00000000, '??', 'U+1F1E6 U+1F1F7', 1, 'Q414', '2018-07-20 20:11:03', '2021-12-11 12:51:01'),
(12, 'Armenia', 'ARM', 'AM', '051', '374', 'Yerevan', 'AMD', 'Armenian dram', '֏', '.am', 'Հայաստան', 'Asia', 'Western Asia', '[{\"tzName\": \"Armenia Time\", \"zoneName\": \"Asia/Yerevan\", \"gmtOffset\": 14400, \"abbreviation\": \"AMT\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Armênia\", \"cn\": \"亚美尼亚\", \"de\": \"Armenien\", \"es\": \"Armenia\", \"fa\": \"ارمنستان\", \"fr\": \"Arménie\", \"hr\": \"Armenija\", \"it\": \"Armenia\", \"ja\": \"アルメニア\", \"kr\": \"아르메니아\", \"nl\": \"Armenië\", \"pt\": \"Arménia\"}', 40.00000000, 45.00000000, '??', 'U+1F1E6 U+1F1F2', 1, 'Q399', '2018-07-20 20:11:03', '2021-12-11 12:51:06'),
(13, 'Aruba', 'ABW', 'AW', '533', '297', 'Oranjestad', 'AWG', 'Aruban florin', 'ƒ', '.aw', 'Aruba', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Aruba\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Aruba\", \"cn\": \"阿鲁巴\", \"de\": \"Aruba\", \"es\": \"Aruba\", \"fa\": \"آروبا\", \"fr\": \"Aruba\", \"hr\": \"Aruba\", \"it\": \"Aruba\", \"ja\": \"アルバ\", \"kr\": \"아루바\", \"nl\": \"Aruba\", \"pt\": \"Aruba\"}', 12.50000000, -69.96666666, '??', 'U+1F1E6 U+1F1FC', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 12:56:47'),
(14, 'Australia', 'AUS', 'AU', '036', '61', 'Canberra', 'AUD', 'Australian dollar', '$', '.au', 'Australia', 'Oceania', 'Australia and New Zealand', '[{\"tzName\": \"Macquarie Island Station Time\", \"zoneName\": \"Antarctica/Macquarie\", \"gmtOffset\": 39600, \"abbreviation\": \"MIST\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Australian Central Daylight Saving Time\", \"zoneName\": \"Australia/Adelaide\", \"gmtOffset\": 37800, \"abbreviation\": \"ACDT\", \"gmtOffsetName\": \"UTC+10:30\"}, {\"tzName\": \"Australian Eastern Standard Time\", \"zoneName\": \"Australia/Brisbane\", \"gmtOffset\": 36000, \"abbreviation\": \"AEST\", \"gmtOffsetName\": \"UTC+10:00\"}, {\"tzName\": \"Australian Central Daylight Saving Time\", \"zoneName\": \"Australia/Broken_Hill\", \"gmtOffset\": 37800, \"abbreviation\": \"ACDT\", \"gmtOffsetName\": \"UTC+10:30\"}, {\"tzName\": \"Australian Eastern Daylight Saving Time\", \"zoneName\": \"Australia/Currie\", \"gmtOffset\": 39600, \"abbreviation\": \"AEDT\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Australian Central Standard Time\", \"zoneName\": \"Australia/Darwin\", \"gmtOffset\": 34200, \"abbreviation\": \"ACST\", \"gmtOffsetName\": \"UTC+09:30\"}, {\"tzName\": \"Australian Central Western Standard Time (Unofficial)\", \"zoneName\": \"Australia/Eucla\", \"gmtOffset\": 31500, \"abbreviation\": \"ACWST\", \"gmtOffsetName\": \"UTC+08:45\"}, {\"tzName\": \"Australian Eastern Daylight Saving Time\", \"zoneName\": \"Australia/Hobart\", \"gmtOffset\": 39600, \"abbreviation\": \"AEDT\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Australian Eastern Standard Time\", \"zoneName\": \"Australia/Lindeman\", \"gmtOffset\": 36000, \"abbreviation\": \"AEST\", \"gmtOffsetName\": \"UTC+10:00\"}, {\"tzName\": \"Lord Howe Summer Time\", \"zoneName\": \"Australia/Lord_Howe\", \"gmtOffset\": 39600, \"abbreviation\": \"LHST\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Australian Eastern Daylight Saving Time\", \"zoneName\": \"Australia/Melbourne\", \"gmtOffset\": 39600, \"abbreviation\": \"AEDT\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Australian Western Standard Time\", \"zoneName\": \"Australia/Perth\", \"gmtOffset\": 28800, \"abbreviation\": \"AWST\", \"gmtOffsetName\": \"UTC+08:00\"}, {\"tzName\": \"Australian Eastern Daylight Saving Time\", \"zoneName\": \"Australia/Sydney\", \"gmtOffset\": 39600, \"abbreviation\": \"AEDT\", \"gmtOffsetName\": \"UTC+11:00\"}]', '{\"br\": \"Austrália\", \"cn\": \"澳大利亚\", \"de\": \"Australien\", \"es\": \"Australia\", \"fa\": \"استرالیا\", \"fr\": \"Australie\", \"hr\": \"Australija\", \"it\": \"Australia\", \"ja\": \"オーストラリア\", \"kr\": \"호주\", \"nl\": \"Australië\", \"pt\": \"Austrália\"}', -27.00000000, 133.00000000, '??', 'U+1F1E6 U+1F1FA', 1, 'Q408', '2018-07-20 20:11:03', '2021-12-11 12:51:23'),
(15, 'Austria', 'AUT', 'AT', '040', '43', 'Vienna', 'EUR', 'Euro', '€', '.at', 'Österreich', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Vienna\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"áustria\", \"cn\": \"奥地利\", \"de\": \"Österreich\", \"es\": \"Austria\", \"fa\": \"اتریش\", \"fr\": \"Autriche\", \"hr\": \"Austrija\", \"it\": \"Austria\", \"ja\": \"オーストリア\", \"kr\": \"오스트리아\", \"nl\": \"Oostenrijk\", \"pt\": \"áustria\"}', 47.33333333, 13.33333333, '??', 'U+1F1E6 U+1F1F9', 1, 'Q40', '2018-07-20 20:11:03', '2021-12-11 12:51:35'),
(16, 'Azerbaijan', 'AZE', 'AZ', '031', '994', 'Baku', 'AZN', 'Azerbaijani manat', 'm', '.az', 'Azərbaycan', 'Asia', 'Western Asia', '[{\"tzName\": \"Azerbaijan Time\", \"zoneName\": \"Asia/Baku\", \"gmtOffset\": 14400, \"abbreviation\": \"AZT\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Azerbaijão\", \"cn\": \"阿塞拜疆\", \"de\": \"Aserbaidschan\", \"es\": \"Azerbaiyán\", \"fa\": \"آذربایجان\", \"fr\": \"Azerbaïdjan\", \"hr\": \"Azerbajdžan\", \"it\": \"Azerbaijan\", \"ja\": \"アゼルバイジャン\", \"kr\": \"아제르바이잔\", \"nl\": \"Azerbeidzjan\", \"pt\": \"Azerbaijão\"}', 40.50000000, 47.50000000, '??', 'U+1F1E6 U+1F1FF', 1, 'Q227', '2018-07-20 20:11:03', '2021-12-11 12:51:43'),
(17, 'The Bahamas', 'BHS', 'BS', '044', '+1-242', 'Nassau', 'BSD', 'Bahamian dollar', 'B$', '.bs', 'Bahamas', 'Americas', 'Caribbean', '[{\"tzName\": \"Eastern Standard Time (North America)\", \"zoneName\": \"America/Nassau\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Bahamas\", \"cn\": \"巴哈马\", \"de\": \"Bahamas\", \"es\": \"Bahamas\", \"fa\": \"باهاما\", \"fr\": \"Bahamas\", \"hr\": \"Bahami\", \"it\": \"Bahamas\", \"ja\": \"バハマ\", \"kr\": \"바하마\", \"nl\": \"Bahama’s\", \"pt\": \"Baamas\"}', 24.25000000, -76.00000000, '??', 'U+1F1E7 U+1F1F8', 1, 'Q778', '2018-07-20 20:11:03', '2022-03-13 10:58:29'),
(18, 'Bahrain', 'BHR', 'BH', '048', '973', 'Manama', 'BHD', 'Bahraini dinar', '.د.ب', '.bh', '‏البحرين', 'Asia', 'Western Asia', '[{\"tzName\": \"Arabia Standard Time\", \"zoneName\": \"Asia/Bahrain\", \"gmtOffset\": 10800, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Bahrein\", \"cn\": \"巴林\", \"de\": \"Bahrain\", \"es\": \"Bahrein\", \"fa\": \"بحرین\", \"fr\": \"Bahreïn\", \"hr\": \"Bahrein\", \"it\": \"Bahrein\", \"ja\": \"バーレーン\", \"kr\": \"바레인\", \"nl\": \"Bahrein\", \"pt\": \"Barém\"}', 26.00000000, 50.55000000, '??', 'U+1F1E7 U+1F1ED', 1, 'Q398', '2018-07-20 20:11:03', '2021-12-11 12:51:58'),
(19, 'Bangladesh', 'BGD', 'BD', '050', '880', 'Dhaka', 'BDT', 'Bangladeshi taka', '৳', '.bd', 'Bangladesh', 'Asia', 'Southern Asia', '[{\"tzName\": \"Bangladesh Standard Time\", \"zoneName\": \"Asia/Dhaka\", \"gmtOffset\": 21600, \"abbreviation\": \"BDT\", \"gmtOffsetName\": \"UTC+06:00\"}]', '{\"br\": \"Bangladesh\", \"cn\": \"孟加拉\", \"de\": \"Bangladesch\", \"es\": \"Bangladesh\", \"fa\": \"بنگلادش\", \"fr\": \"Bangladesh\", \"hr\": \"Bangladeš\", \"it\": \"Bangladesh\", \"ja\": \"バングラデシュ\", \"kr\": \"방글라데시\", \"nl\": \"Bangladesh\", \"pt\": \"Bangladeche\"}', 24.00000000, 90.00000000, '??', 'U+1F1E7 U+1F1E9', 1, 'Q902', '2018-07-20 20:11:03', '2021-12-11 12:52:04'),
(20, 'Barbados', 'BRB', 'BB', '052', '+1-246', 'Bridgetown', 'BBD', 'Barbadian dollar', 'Bds$', '.bb', 'Barbados', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Barbados\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Barbados\", \"cn\": \"巴巴多斯\", \"de\": \"Barbados\", \"es\": \"Barbados\", \"fa\": \"باربادوس\", \"fr\": \"Barbade\", \"hr\": \"Barbados\", \"it\": \"Barbados\", \"ja\": \"バルバドス\", \"kr\": \"바베이도스\", \"nl\": \"Barbados\", \"pt\": \"Barbados\"}', 13.16666666, -59.53333333, '??', 'U+1F1E7 U+1F1E7', 1, 'Q244', '2018-07-20 20:11:03', '2021-12-11 12:57:03'),
(21, 'Belarus', 'BLR', 'BY', '112', '375', 'Minsk', 'BYN', 'Belarusian ruble', 'Br', '.by', 'Белару́сь', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Moscow Time\", \"zoneName\": \"Europe/Minsk\", \"gmtOffset\": 10800, \"abbreviation\": \"MSK\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Bielorrússia\", \"cn\": \"白俄罗斯\", \"de\": \"Weißrussland\", \"es\": \"Bielorrusia\", \"fa\": \"بلاروس\", \"fr\": \"Biélorussie\", \"hr\": \"Bjelorusija\", \"it\": \"Bielorussia\", \"ja\": \"ベラルーシ\", \"kr\": \"벨라루스\", \"nl\": \"Wit-Rusland\", \"pt\": \"Bielorrússia\"}', 53.00000000, 28.00000000, '??', 'U+1F1E7 U+1F1FE', 1, 'Q184', '2018-07-20 20:11:03', '2021-12-11 12:57:09'),
(22, 'Belgium', 'BEL', 'BE', '056', '32', 'Brussels', 'EUR', 'Euro', '€', '.be', 'België', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Brussels\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Bélgica\", \"cn\": \"比利时\", \"de\": \"Belgien\", \"es\": \"Bélgica\", \"fa\": \"بلژیک\", \"fr\": \"Belgique\", \"hr\": \"Belgija\", \"it\": \"Belgio\", \"ja\": \"ベルギー\", \"kr\": \"벨기에\", \"nl\": \"België\", \"pt\": \"Bélgica\"}', 50.83333333, 4.00000000, '??', 'U+1F1E7 U+1F1EA', 1, 'Q31', '2018-07-20 20:11:03', '2021-12-11 12:57:15'),
(23, 'Belize', 'BLZ', 'BZ', '084', '501', 'Belmopan', 'BZD', 'Belize dollar', '$', '.bz', 'Belize', 'Americas', 'Central America', '[{\"tzName\": \"Central Standard Time (North America)\", \"zoneName\": \"America/Belize\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}]', '{\"br\": \"Belize\", \"cn\": \"伯利兹\", \"de\": \"Belize\", \"es\": \"Belice\", \"fa\": \"بلیز\", \"fr\": \"Belize\", \"hr\": \"Belize\", \"it\": \"Belize\", \"ja\": \"ベリーズ\", \"kr\": \"벨리즈\", \"nl\": \"Belize\", \"pt\": \"Belize\"}', 17.25000000, -88.75000000, '??', 'U+1F1E7 U+1F1FF', 1, 'Q242', '2018-07-20 20:11:03', '2021-12-11 12:57:21'),
(24, 'Benin', 'BEN', 'BJ', '204', '229', 'Porto-Novo', 'XOF', 'West African CFA franc', 'CFA', '.bj', 'Bénin', 'Africa', 'Western Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Porto-Novo\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Benin\", \"cn\": \"贝宁\", \"de\": \"Benin\", \"es\": \"Benín\", \"fa\": \"بنین\", \"fr\": \"Bénin\", \"hr\": \"Benin\", \"it\": \"Benin\", \"ja\": \"ベナン\", \"kr\": \"베냉\", \"nl\": \"Benin\", \"pt\": \"Benim\"}', 9.50000000, 2.25000000, '??', 'U+1F1E7 U+1F1EF', 1, 'Q962', '2018-07-20 20:11:03', '2021-12-11 12:57:27'),
(25, 'Bermuda', 'BMU', 'BM', '060', '+1-441', 'Hamilton', 'BMD', 'Bermudian dollar', '$', '.bm', 'Bermuda', 'Americas', 'Northern America', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"Atlantic/Bermuda\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Bermudas\", \"cn\": \"百慕大\", \"de\": \"Bermuda\", \"es\": \"Bermudas\", \"fa\": \"برمودا\", \"fr\": \"Bermudes\", \"hr\": \"Bermudi\", \"it\": \"Bermuda\", \"ja\": \"バミューダ\", \"kr\": \"버뮤다\", \"nl\": \"Bermuda\", \"pt\": \"Bermudas\"}', 32.33333333, -64.75000000, '??', 'U+1F1E7 U+1F1F2', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 12:57:32'),
(26, 'Bhutan', 'BTN', 'BT', '064', '975', 'Thimphu', 'BTN', 'Bhutanese ngultrum', 'Nu.', '.bt', 'ʼbrug-yul', 'Asia', 'Southern Asia', '[{\"tzName\": \"Bhutan Time\", \"zoneName\": \"Asia/Thimphu\", \"gmtOffset\": 21600, \"abbreviation\": \"BTT\", \"gmtOffsetName\": \"UTC+06:00\"}]', '{\"br\": \"Butão\", \"cn\": \"不丹\", \"de\": \"Bhutan\", \"es\": \"Bután\", \"fa\": \"بوتان\", \"fr\": \"Bhoutan\", \"hr\": \"Butan\", \"it\": \"Bhutan\", \"ja\": \"ブータン\", \"kr\": \"부탄\", \"nl\": \"Bhutan\", \"pt\": \"Butão\"}', 27.50000000, 90.50000000, '??', 'U+1F1E7 U+1F1F9', 1, 'Q917', '2018-07-20 20:11:03', '2021-12-11 12:57:38'),
(27, 'Bolivia', 'BOL', 'BO', '068', '591', 'Sucre', 'BOB', 'Bolivian boliviano', 'Bs.', '.bo', 'Bolivia', 'Americas', 'South America', '[{\"tzName\": \"Bolivia Time\", \"zoneName\": \"America/La_Paz\", \"gmtOffset\": -14400, \"abbreviation\": \"BOT\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Bolívia\", \"cn\": \"玻利维亚\", \"de\": \"Bolivien\", \"es\": \"Bolivia\", \"fa\": \"بولیوی\", \"fr\": \"Bolivie\", \"hr\": \"Bolivija\", \"it\": \"Bolivia\", \"ja\": \"ボリビア多民族国\", \"kr\": \"볼리비아\", \"nl\": \"Bolivia\", \"pt\": \"Bolívia\"}', -17.00000000, -65.00000000, '??', 'U+1F1E7 U+1F1F4', 1, 'Q750', '2018-07-20 20:11:03', '2021-12-11 12:57:50'),
(28, 'Bosnia and Herzegovina', 'BIH', 'BA', '070', '387', 'Sarajevo', 'BAM', 'Bosnia and Herzegovina convertible mark', 'KM', '.ba', 'Bosna i Hercegovina', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Sarajevo\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Bósnia e Herzegovina\", \"cn\": \"波斯尼亚和黑塞哥维那\", \"de\": \"Bosnien und Herzegowina\", \"es\": \"Bosnia y Herzegovina\", \"fa\": \"بوسنی و هرزگوین\", \"fr\": \"Bosnie-Herzégovine\", \"hr\": \"Bosna i Hercegovina\", \"it\": \"Bosnia ed Erzegovina\", \"ja\": \"ボスニア・ヘルツェゴビナ\", \"kr\": \"보스니아 헤르체고비나\", \"nl\": \"Bosnië en Herzegovina\", \"pt\": \"Bósnia e Herzegovina\"}', 44.00000000, 18.00000000, '??', 'U+1F1E7 U+1F1E6', 1, 'Q225', '2018-07-20 20:11:03', '2021-12-11 12:58:10'),
(29, 'Botswana', 'BWA', 'BW', '072', '267', 'Gaborone', 'BWP', 'Botswana pula', 'P', '.bw', 'Botswana', 'Africa', 'Southern Africa', '[{\"tzName\": \"Central Africa Time\", \"zoneName\": \"Africa/Gaborone\", \"gmtOffset\": 7200, \"abbreviation\": \"CAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Botsuana\", \"cn\": \"博茨瓦纳\", \"de\": \"Botswana\", \"es\": \"Botswana\", \"fa\": \"بوتسوانا\", \"fr\": \"Botswana\", \"hr\": \"Bocvana\", \"it\": \"Botswana\", \"ja\": \"ボツワナ\", \"kr\": \"보츠와나\", \"nl\": \"Botswana\", \"pt\": \"Botsuana\"}', -22.00000000, 24.00000000, '??', 'U+1F1E7 U+1F1FC', 1, 'Q963', '2018-07-20 20:11:03', '2021-12-11 12:58:22'),
(30, 'Bouvet Island', 'BVT', 'BV', '074', '0055', '', 'NOK', 'Norwegian Krone', 'kr', '.bv', 'Bouvetøya', '', '', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Oslo\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Ilha Bouvet\", \"cn\": \"布维岛\", \"de\": \"Bouvetinsel\", \"es\": \"Isla Bouvet\", \"fa\": \"جزیره بووه\", \"fr\": \"Île Bouvet\", \"hr\": \"Otok Bouvet\", \"it\": \"Isola Bouvet\", \"ja\": \"ブーベ島\", \"kr\": \"부벳 섬\", \"nl\": \"Bouveteiland\", \"pt\": \"Ilha Bouvet\"}', -54.43333333, 3.40000000, '??', 'U+1F1E7 U+1F1FB', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:47:50'),
(31, 'Brazil', 'BRA', 'BR', '076', '55', 'Brasilia', 'BRL', 'Brazilian real', 'R$', '.br', 'Brasil', 'Americas', 'South America', '[{\"tzName\": \"Brasília Time\", \"zoneName\": \"America/Araguaina\", \"gmtOffset\": -10800, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Brasília Time\", \"zoneName\": \"America/Bahia\", \"gmtOffset\": -10800, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Brasília Time\", \"zoneName\": \"America/Belem\", \"gmtOffset\": -10800, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Amazon Time (Brazil)[3\", \"zoneName\": \"America/Boa_Vista\", \"gmtOffset\": -14400, \"abbreviation\": \"AMT\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Amazon Time (Brazil)[3\", \"zoneName\": \"America/Campo_Grande\", \"gmtOffset\": -14400, \"abbreviation\": \"AMT\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Brasilia Time\", \"zoneName\": \"America/Cuiaba\", \"gmtOffset\": -14400, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Acre Time\", \"zoneName\": \"America/Eirunepe\", \"gmtOffset\": -18000, \"abbreviation\": \"ACT\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Brasília Time\", \"zoneName\": \"America/Fortaleza\", \"gmtOffset\": -10800, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Brasília Time\", \"zoneName\": \"America/Maceio\", \"gmtOffset\": -10800, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Amazon Time (Brazil)\", \"zoneName\": \"America/Manaus\", \"gmtOffset\": -14400, \"abbreviation\": \"AMT\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Fernando de Noronha Time\", \"zoneName\": \"America/Noronha\", \"gmtOffset\": -7200, \"abbreviation\": \"FNT\", \"gmtOffsetName\": \"UTC-02:00\"}, {\"tzName\": \"Amazon Time (Brazil)[3\", \"zoneName\": \"America/Porto_Velho\", \"gmtOffset\": -14400, \"abbreviation\": \"AMT\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Brasília Time\", \"zoneName\": \"America/Recife\", \"gmtOffset\": -10800, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Acre Time\", \"zoneName\": \"America/Rio_Branco\", \"gmtOffset\": -18000, \"abbreviation\": \"ACT\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Brasília Time\", \"zoneName\": \"America/Santarem\", \"gmtOffset\": -10800, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Brasília Time\", \"zoneName\": \"America/Sao_Paulo\", \"gmtOffset\": -10800, \"abbreviation\": \"BRT\", \"gmtOffsetName\": \"UTC-03:00\"}]', '{\"br\": \"Brasil\", \"cn\": \"巴西\", \"de\": \"Brasilien\", \"es\": \"Brasil\", \"fa\": \"برزیل\", \"fr\": \"Brésil\", \"hr\": \"Brazil\", \"it\": \"Brasile\", \"ja\": \"ブラジル\", \"kr\": \"브라질\", \"nl\": \"Brazilië\", \"pt\": \"Brasil\"}', -10.00000000, -55.00000000, '??', 'U+1F1E7 U+1F1F7', 1, 'Q155', '2018-07-20 20:11:03', '2021-12-11 12:58:56'),
(32, 'British Indian Ocean Territory', 'IOT', 'IO', '086', '246', 'Diego Garcia', 'USD', 'United States dollar', '$', '.io', 'British Indian Ocean Territory', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Indian Ocean Time\", \"zoneName\": \"Indian/Chagos\", \"gmtOffset\": 21600, \"abbreviation\": \"IOT\", \"gmtOffsetName\": \"UTC+06:00\"}]', '{\"br\": \"Território Britânico do Oceano íÍdico\", \"cn\": \"英属印度洋领地\", \"de\": \"Britisches Territorium im Indischen Ozean\", \"es\": \"Territorio Británico del Océano Índico\", \"fa\": \"قلمرو بریتانیا در اقیانوس هند\", \"fr\": \"Territoire britannique de l\'océan Indien\", \"hr\": \"Britanski Indijskooceanski teritorij\", \"it\": \"Territorio britannico dell\'oceano indiano\", \"ja\": \"イギリス領インド洋地域\", \"kr\": \"영국령 인도양 지역\", \"nl\": \"Britse Gebieden in de Indische Oceaan\", \"pt\": \"Território Britânico do Oceano Índico\"}', -6.00000000, 71.50000000, '??', 'U+1F1EE U+1F1F4', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 12:59:10'),
(33, 'Brunei', 'BRN', 'BN', '096', '673', 'Bandar Seri Begawan', 'BND', 'Brunei dollar', 'B$', '.bn', 'Negara Brunei Darussalam', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Brunei Darussalam Time\", \"zoneName\": \"Asia/Brunei\", \"gmtOffset\": 28800, \"abbreviation\": \"BNT\", \"gmtOffsetName\": \"UTC+08:00\"}]', '{\"br\": \"Brunei\", \"cn\": \"文莱\", \"de\": \"Brunei\", \"es\": \"Brunei\", \"fa\": \"برونئی\", \"fr\": \"Brunei\", \"hr\": \"Brunej\", \"it\": \"Brunei\", \"ja\": \"ブルネイ・ダルサラーム\", \"kr\": \"브루나이\", \"nl\": \"Brunei\", \"pt\": \"Brunei\"}', 4.50000000, 114.66666666, '??', 'U+1F1E7 U+1F1F3', 1, 'Q921', '2018-07-20 20:11:03', '2021-12-11 12:59:19'),
(34, 'Bulgaria', 'BGR', 'BG', '100', '359', 'Sofia', 'BGN', 'Bulgarian lev', 'Лв.', '.bg', 'България', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Sofia\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Bulgária\", \"cn\": \"保加利亚\", \"de\": \"Bulgarien\", \"es\": \"Bulgaria\", \"fa\": \"بلغارستان\", \"fr\": \"Bulgarie\", \"hr\": \"Bugarska\", \"it\": \"Bulgaria\", \"ja\": \"ブルガリア\", \"kr\": \"불가리아\", \"nl\": \"Bulgarije\", \"pt\": \"Bulgária\"}', 43.00000000, 25.00000000, '??', 'U+1F1E7 U+1F1EC', 1, 'Q219', '2018-07-20 20:11:03', '2021-12-11 12:59:26'),
(35, 'Burkina Faso', 'BFA', 'BF', '854', '226', 'Ouagadougou', 'XOF', 'West African CFA franc', 'CFA', '.bf', 'Burkina Faso', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Ouagadougou\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Burkina Faso\", \"cn\": \"布基纳法索\", \"de\": \"Burkina Faso\", \"es\": \"Burkina Faso\", \"fa\": \"بورکینافاسو\", \"fr\": \"Burkina Faso\", \"hr\": \"Burkina Faso\", \"it\": \"Burkina Faso\", \"ja\": \"ブルキナファソ\", \"kr\": \"부르키나 파소\", \"nl\": \"Burkina Faso\", \"pt\": \"Burquina Faso\"}', 13.00000000, -2.00000000, '??', 'U+1F1E7 U+1F1EB', 1, 'Q965', '2018-07-20 20:11:03', '2021-12-11 12:59:35'),
(36, 'Burundi', 'BDI', 'BI', '108', '257', 'Bujumbura', 'BIF', 'Burundian franc', 'FBu', '.bi', 'Burundi', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Central Africa Time\", \"zoneName\": \"Africa/Bujumbura\", \"gmtOffset\": 7200, \"abbreviation\": \"CAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Burundi\", \"cn\": \"布隆迪\", \"de\": \"Burundi\", \"es\": \"Burundi\", \"fa\": \"بوروندی\", \"fr\": \"Burundi\", \"hr\": \"Burundi\", \"it\": \"Burundi\", \"ja\": \"ブルンジ\", \"kr\": \"부룬디\", \"nl\": \"Burundi\", \"pt\": \"Burúndi\"}', -3.50000000, 30.00000000, '??', 'U+1F1E7 U+1F1EE', 1, 'Q967', '2018-07-20 20:11:03', '2021-12-11 12:59:42'),
(37, 'Cambodia', 'KHM', 'KH', '116', '855', 'Phnom Penh', 'KHR', 'Cambodian riel', 'KHR', '.kh', 'Kâmpŭchéa', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Indochina Time\", \"zoneName\": \"Asia/Phnom_Penh\", \"gmtOffset\": 25200, \"abbreviation\": \"ICT\", \"gmtOffsetName\": \"UTC+07:00\"}]', '{\"br\": \"Camboja\", \"cn\": \"柬埔寨\", \"de\": \"Kambodscha\", \"es\": \"Camboya\", \"fa\": \"کامبوج\", \"fr\": \"Cambodge\", \"hr\": \"Kambodža\", \"it\": \"Cambogia\", \"ja\": \"カンボジア\", \"kr\": \"캄보디아\", \"nl\": \"Cambodja\", \"pt\": \"Camboja\"}', 13.00000000, 105.00000000, '??', 'U+1F1F0 U+1F1ED', 1, 'Q424', '2018-07-20 20:11:03', '2021-12-11 12:59:47'),
(38, 'Cameroon', 'CMR', 'CM', '120', '237', 'Yaounde', 'XAF', 'Central African CFA franc', 'FCFA', '.cm', 'Cameroon', 'Africa', 'Middle Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Douala\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Camarões\", \"cn\": \"喀麦隆\", \"de\": \"Kamerun\", \"es\": \"Camerún\", \"fa\": \"کامرون\", \"fr\": \"Cameroun\", \"hr\": \"Kamerun\", \"it\": \"Camerun\", \"ja\": \"カメルーン\", \"kr\": \"카메룬\", \"nl\": \"Kameroen\", \"pt\": \"Camarões\"}', 6.00000000, 12.00000000, '??', 'U+1F1E8 U+1F1F2', 1, 'Q1009', '2018-07-20 20:11:03', '2021-12-11 12:59:54'),
(39, 'Canada', 'CAN', 'CA', '124', '1', 'Ottawa', 'CAD', 'Canadian dollar', '$', '.ca', 'Canada', 'Americas', 'Northern America', '[{\"tzName\": \"Eastern Standard Time (North America)\", \"zoneName\": \"America/Atikokan\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Blanc-Sablon\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Mountain Standard Time (North America)\", \"zoneName\": \"America/Cambridge_Bay\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Mountain Standard Time (North America)\", \"zoneName\": \"America/Creston\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Mountain Standard Time (North America)\", \"zoneName\": \"America/Dawson\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Mountain Standard Time (North America)\", \"zoneName\": \"America/Dawson_Creek\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Mountain Standard Time (North America)\", \"zoneName\": \"America/Edmonton\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Mountain Standard Time (North America)\", \"zoneName\": \"America/Fort_Nelson\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Glace_Bay\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Goose_Bay\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Halifax\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Inuvik\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Iqaluit\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Moncton\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Nipigon\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Pangnirtung\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Rainy_River\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Rankin_Inlet\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Regina\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Resolute\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Newfoundland Standard Time\", \"zoneName\": \"America/St_Johns\", \"gmtOffset\": -12600, \"abbreviation\": \"NST\", \"gmtOffsetName\": \"UTC-03:30\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Swift_Current\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Thunder_Bay\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Toronto\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Pacific Standard Time (North America\", \"zoneName\": \"America/Vancouver\", \"gmtOffset\": -28800, \"abbreviation\": \"PST\", \"gmtOffsetName\": \"UTC-08:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Whitehorse\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Winnipeg\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Yellowknife\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}]', '{\"br\": \"Canadá\", \"cn\": \"加拿大\", \"de\": \"Kanada\", \"es\": \"Canadá\", \"fa\": \"کانادا\", \"fr\": \"Canada\", \"hr\": \"Kanada\", \"it\": \"Canada\", \"ja\": \"カナダ\", \"kr\": \"캐나다\", \"nl\": \"Canada\", \"pt\": \"Canadá\"}', 60.00000000, -95.00000000, '??', 'U+1F1E8 U+1F1E6', 1, 'Q16', '2018-07-20 20:11:03', '2021-12-11 12:59:58'),
(40, 'Cape Verde', 'CPV', 'CV', '132', '238', 'Praia', 'CVE', 'Cape Verdean escudo', '$', '.cv', 'Cabo Verde', 'Africa', 'Western Africa', '[{\"tzName\": \"Cape Verde Time\", \"zoneName\": \"Atlantic/Cape_Verde\", \"gmtOffset\": -3600, \"abbreviation\": \"CVT\", \"gmtOffsetName\": \"UTC-01:00\"}]', '{\"br\": \"Cabo Verde\", \"cn\": \"佛得角\", \"de\": \"Kap Verde\", \"es\": \"Cabo Verde\", \"fa\": \"کیپ ورد\", \"fr\": \"Cap Vert\", \"hr\": \"Zelenortska Republika\", \"it\": \"Capo Verde\", \"ja\": \"カーボベルデ\", \"kr\": \"카보베르데\", \"nl\": \"Kaapverdië\", \"pt\": \"Cabo Verde\"}', 16.00000000, -24.00000000, '??', 'U+1F1E8 U+1F1FB', 1, 'Q1011', '2018-07-20 20:11:03', '2021-12-11 13:00:03'),
(41, 'Cayman Islands', 'CYM', 'KY', '136', '+1-345', 'George Town', 'KYD', 'Cayman Islands dollar', '$', '.ky', 'Cayman Islands', 'Americas', 'Caribbean', '[{\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Cayman\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Ilhas Cayman\", \"cn\": \"开曼群岛\", \"de\": \"Kaimaninseln\", \"es\": \"Islas Caimán\", \"fa\": \"جزایر کیمن\", \"fr\": \"Îles Caïmans\", \"hr\": \"Kajmanski otoci\", \"it\": \"Isole Cayman\", \"ja\": \"ケイマン諸島\", \"kr\": \"케이먼 제도\", \"nl\": \"Caymaneilanden\", \"pt\": \"Ilhas Caimão\"}', 19.50000000, -80.50000000, '??', 'U+1F1F0 U+1F1FE', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:00:09'),
(42, 'Central African Republic', 'CAF', 'CF', '140', '236', 'Bangui', 'XAF', 'Central African CFA franc', 'FCFA', '.cf', 'Ködörösêse tî Bêafrîka', 'Africa', 'Middle Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Bangui\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"República Centro-Africana\", \"cn\": \"中非\", \"de\": \"Zentralafrikanische Republik\", \"es\": \"República Centroafricana\", \"fa\": \"جمهوری آفریقای مرکزی\", \"fr\": \"République centrafricaine\", \"hr\": \"Srednjoafrička Republika\", \"it\": \"Repubblica Centrafricana\", \"ja\": \"中央アフリカ共和国\", \"kr\": \"중앙아프리카 공화국\", \"nl\": \"Centraal-Afrikaanse Republiek\", \"pt\": \"República Centro-Africana\"}', 7.00000000, 21.00000000, '??', 'U+1F1E8 U+1F1EB', 1, 'Q929', '2018-07-20 20:11:03', '2021-12-11 13:00:14'),
(43, 'Chad', 'TCD', 'TD', '148', '235', 'N\'Djamena', 'XAF', 'Central African CFA franc', 'FCFA', '.td', 'Tchad', 'Africa', 'Middle Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Ndjamena\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Chade\", \"cn\": \"乍得\", \"de\": \"Tschad\", \"es\": \"Chad\", \"fa\": \"چاد\", \"fr\": \"Tchad\", \"hr\": \"Čad\", \"it\": \"Ciad\", \"ja\": \"チャド\", \"kr\": \"차드\", \"nl\": \"Tsjaad\", \"pt\": \"Chade\"}', 15.00000000, 19.00000000, '??', 'U+1F1F9 U+1F1E9', 1, 'Q657', '2018-07-20 20:11:03', '2021-12-11 13:00:21'),
(44, 'Chile', 'CHL', 'CL', '152', '56', 'Santiago', 'CLP', 'Chilean peso', '$', '.cl', 'Chile', 'Americas', 'South America', '[{\"tzName\": \"Chile Summer Time\", \"zoneName\": \"America/Punta_Arenas\", \"gmtOffset\": -10800, \"abbreviation\": \"CLST\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Chile Summer Time\", \"zoneName\": \"America/Santiago\", \"gmtOffset\": -10800, \"abbreviation\": \"CLST\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Easter Island Summer Time\", \"zoneName\": \"Pacific/Easter\", \"gmtOffset\": -18000, \"abbreviation\": \"EASST\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Chile\", \"cn\": \"智利\", \"de\": \"Chile\", \"es\": \"Chile\", \"fa\": \"شیلی\", \"fr\": \"Chili\", \"hr\": \"Čile\", \"it\": \"Cile\", \"ja\": \"チリ\", \"kr\": \"칠리\", \"nl\": \"Chili\", \"pt\": \"Chile\"}', -30.00000000, -71.00000000, '??', 'U+1F1E8 U+1F1F1', 1, 'Q298', '2018-07-20 20:11:03', '2021-12-11 13:00:28'),
(45, 'China', 'CHN', 'CN', '156', '86', 'Beijing', 'CNY', 'Chinese yuan', '¥', '.cn', '中国', 'Asia', 'Eastern Asia', '[{\"tzName\": \"China Standard Time\", \"zoneName\": \"Asia/Shanghai\", \"gmtOffset\": 28800, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC+08:00\"}, {\"tzName\": \"China Standard Time\", \"zoneName\": \"Asia/Urumqi\", \"gmtOffset\": 21600, \"abbreviation\": \"XJT\", \"gmtOffsetName\": \"UTC+06:00\"}]', '{\"br\": \"China\", \"cn\": \"中国\", \"de\": \"China\", \"es\": \"China\", \"fa\": \"چین\", \"fr\": \"Chine\", \"hr\": \"Kina\", \"it\": \"Cina\", \"ja\": \"中国\", \"kr\": \"중국\", \"nl\": \"China\", \"pt\": \"China\"}', 35.00000000, 105.00000000, '??', 'U+1F1E8 U+1F1F3', 1, 'Q148', '2018-07-20 20:11:03', '2021-12-11 13:00:33'),
(46, 'Christmas Island', 'CXR', 'CX', '162', '61', 'Flying Fish Cove', 'AUD', 'Australian dollar', '$', '.cx', 'Christmas Island', 'Oceania', 'Australia and New Zealand', '[{\"tzName\": \"Christmas Island Time\", \"zoneName\": \"Indian/Christmas\", \"gmtOffset\": 25200, \"abbreviation\": \"CXT\", \"gmtOffsetName\": \"UTC+07:00\"}]', '{\"br\": \"Ilha Christmas\", \"cn\": \"圣诞岛\", \"de\": \"Weihnachtsinsel\", \"es\": \"Isla de Navidad\", \"fa\": \"جزیره کریسمس\", \"fr\": \"Île Christmas\", \"hr\": \"Božićni otok\", \"it\": \"Isola di Natale\", \"ja\": \"クリスマス島\", \"kr\": \"크리스마스 섬\", \"nl\": \"Christmaseiland\", \"pt\": \"Ilha do Natal\"}', -10.50000000, 105.66666666, '??', 'U+1F1E8 U+1F1FD', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:48:01'),
(47, 'Cocos (Keeling) Islands', 'CCK', 'CC', '166', '61', 'West Island', 'AUD', 'Australian dollar', '$', '.cc', 'Cocos (Keeling) Islands', 'Oceania', 'Australia and New Zealand', '[{\"tzName\": \"Cocos Islands Time\", \"zoneName\": \"Indian/Cocos\", \"gmtOffset\": 23400, \"abbreviation\": \"CCT\", \"gmtOffsetName\": \"UTC+06:30\"}]', '{\"br\": \"Ilhas Cocos\", \"cn\": \"科科斯（基林）群岛\", \"de\": \"Kokosinseln\", \"es\": \"Islas Cocos o Islas Keeling\", \"fa\": \"جزایر کوکوس\", \"fr\": \"Îles Cocos\", \"hr\": \"Kokosovi Otoci\", \"it\": \"Isole Cocos e Keeling\", \"ja\": \"ココス（キーリング）諸島\", \"kr\": \"코코스 제도\", \"nl\": \"Cocoseilanden\", \"pt\": \"Ilhas dos Cocos\"}', -12.50000000, 96.83333333, '??', 'U+1F1E8 U+1F1E8', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:48:14'),
(48, 'Colombia', 'COL', 'CO', '170', '57', 'Bogotá', 'COP', 'Colombian peso', '$', '.co', 'Colombia', 'Americas', 'South America', '[{\"tzName\": \"Colombia Time\", \"zoneName\": \"America/Bogota\", \"gmtOffset\": -18000, \"abbreviation\": \"COT\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Colômbia\", \"cn\": \"哥伦比亚\", \"de\": \"Kolumbien\", \"es\": \"Colombia\", \"fa\": \"کلمبیا\", \"fr\": \"Colombie\", \"hr\": \"Kolumbija\", \"it\": \"Colombia\", \"ja\": \"コロンビア\", \"kr\": \"콜롬비아\", \"nl\": \"Colombia\", \"pt\": \"Colômbia\"}', 4.00000000, -72.00000000, '??', 'U+1F1E8 U+1F1F4', 1, 'Q739', '2018-07-20 20:11:03', '2022-01-22 07:26:05'),
(49, 'Comoros', 'COM', 'KM', '174', '269', 'Moroni', 'KMF', 'Comorian franc', 'CF', '.km', 'Komori', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Indian/Comoro\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Comores\", \"cn\": \"科摩罗\", \"de\": \"Union der Komoren\", \"es\": \"Comoras\", \"fa\": \"کومور\", \"fr\": \"Comores\", \"hr\": \"Komori\", \"it\": \"Comore\", \"ja\": \"コモロ\", \"kr\": \"코모로\", \"nl\": \"Comoren\", \"pt\": \"Comores\"}', -12.16666666, 44.25000000, '??', 'U+1F1F0 U+1F1F2', 1, 'Q970', '2018-07-20 20:11:03', '2021-12-11 13:00:50'),
(50, 'Congo', 'COG', 'CG', '178', '242', 'Brazzaville', 'XAF', 'Central African CFA franc', 'FC', '.cg', 'République du Congo', 'Africa', 'Middle Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Brazzaville\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Congo\", \"cn\": \"刚果\", \"de\": \"Kongo\", \"es\": \"Congo\", \"fa\": \"کنگو\", \"fr\": \"Congo\", \"hr\": \"Kongo\", \"it\": \"Congo\", \"ja\": \"コンゴ共和国\", \"kr\": \"콩고\", \"nl\": \"Congo [Republiek]\", \"pt\": \"Congo\"}', -1.00000000, 15.00000000, '??', 'U+1F1E8 U+1F1EC', 1, 'Q971', '2018-07-20 20:11:03', '2021-12-11 13:01:09'),
(51, 'Democratic Republic of the Congo', 'COD', 'CD', '180', '243', 'Kinshasa', 'CDF', 'Congolese Franc', 'FC', '.cd', 'République démocratique du Congo', 'Africa', 'Middle Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Kinshasa\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}, {\"tzName\": \"Central Africa Time\", \"zoneName\": \"Africa/Lubumbashi\", \"gmtOffset\": 7200, \"abbreviation\": \"CAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"RD Congo\", \"cn\": \"刚果（金）\", \"de\": \"Kongo (Dem. Rep.)\", \"es\": \"Congo (Rep. Dem.)\", \"fa\": \"جمهوری کنگو\", \"fr\": \"Congo (Rép. dém.)\", \"hr\": \"Kongo, Demokratska Republika\", \"it\": \"Congo (Rep. Dem.)\", \"ja\": \"コンゴ民主共和国\", \"kr\": \"콩고 민주 공화국\", \"nl\": \"Congo [DRC]\", \"pt\": \"RD Congo\"}', 0.00000000, 25.00000000, '??', 'U+1F1E8 U+1F1E9', 1, 'Q974', '2018-07-20 20:11:03', '2021-12-11 13:48:42'),
(52, 'Cook Islands', 'COK', 'CK', '184', '682', 'Avarua', 'NZD', 'Cook Islands dollar', '$', '.ck', 'Cook Islands', 'Oceania', 'Polynesia', '[{\"tzName\": \"Cook Island Time\", \"zoneName\": \"Pacific/Rarotonga\", \"gmtOffset\": -36000, \"abbreviation\": \"CKT\", \"gmtOffsetName\": \"UTC-10:00\"}]', '{\"br\": \"Ilhas Cook\", \"cn\": \"库克群岛\", \"de\": \"Cookinseln\", \"es\": \"Islas Cook\", \"fa\": \"جزایر کوک\", \"fr\": \"Îles Cook\", \"hr\": \"Cookovo Otočje\", \"it\": \"Isole Cook\", \"ja\": \"クック諸島\", \"kr\": \"쿡 제도\", \"nl\": \"Cookeilanden\", \"pt\": \"Ilhas Cook\"}', -21.23333333, -159.76666666, '??', 'U+1F1E8 U+1F1F0', 1, 'Q26988', '2018-07-20 20:11:03', '2021-12-11 13:01:15'),
(53, 'Costa Rica', 'CRI', 'CR', '188', '506', 'San Jose', 'CRC', 'Costa Rican colón', '₡', '.cr', 'Costa Rica', 'Americas', 'Central America', '[{\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Costa_Rica\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}]', '{\"br\": \"Costa Rica\", \"cn\": \"哥斯达黎加\", \"de\": \"Costa Rica\", \"es\": \"Costa Rica\", \"fa\": \"کاستاریکا\", \"fr\": \"Costa Rica\", \"hr\": \"Kostarika\", \"it\": \"Costa Rica\", \"ja\": \"コスタリカ\", \"kr\": \"코스타리카\", \"nl\": \"Costa Rica\", \"pt\": \"Costa Rica\"}', 10.00000000, -84.00000000, '??', 'U+1F1E8 U+1F1F7', 1, 'Q800', '2018-07-20 20:11:03', '2021-12-11 13:01:20');
INSERT INTO `countries` (`id`, `name`, `iso3`, `iso2`, `numeric_code`, `phonecode`, `capital`, `currency`, `currency_name`, `currency_symbol`, `tld`, `native`, `region`, `subregion`, `timezones`, `translations`, `latitude`, `longitude`, `emoji`, `emojiU`, `flag`, `wikiDataId`, `created_at`, `updated_at`) VALUES
(54, 'Cote D\'Ivoire (Ivory Coast)', 'CIV', 'CI', '384', '225', 'Yamoussoukro', 'XOF', 'West African CFA franc', 'CFA', '.ci', NULL, 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Abidjan\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Costa do Marfim\", \"cn\": \"科特迪瓦\", \"de\": \"Elfenbeinküste\", \"es\": \"Costa de Marfil\", \"fa\": \"ساحل عاج\", \"fr\": \"Côte d\'Ivoire\", \"hr\": \"Obala Bjelokosti\", \"it\": \"Costa D\'Avorio\", \"ja\": \"コートジボワール\", \"kr\": \"코트디부아르\", \"nl\": \"Ivoorkust\", \"pt\": \"Costa do Marfim\"}', 8.00000000, -5.00000000, '??', 'U+1F1E8 U+1F1EE', 1, 'Q1008', '2018-07-20 20:11:03', '2021-12-11 13:01:26'),
(55, 'Croatia', 'HRV', 'HR', '191', '385', 'Zagreb', 'HRK', 'Croatian kuna', 'kn', '.hr', 'Hrvatska', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Zagreb\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Croácia\", \"cn\": \"克罗地亚\", \"de\": \"Kroatien\", \"es\": \"Croacia\", \"fa\": \"کرواسی\", \"fr\": \"Croatie\", \"hr\": \"Hrvatska\", \"it\": \"Croazia\", \"ja\": \"クロアチア\", \"kr\": \"크로아티아\", \"nl\": \"Kroatië\", \"pt\": \"Croácia\"}', 45.16666666, 15.50000000, '??', 'U+1F1ED U+1F1F7', 1, 'Q224', '2018-07-20 20:11:03', '2021-12-11 13:01:33'),
(56, 'Cuba', 'CUB', 'CU', '192', '53', 'Havana', 'CUP', 'Cuban peso', '$', '.cu', 'Cuba', 'Americas', 'Caribbean', '[{\"tzName\": \"Cuba Standard Time\", \"zoneName\": \"America/Havana\", \"gmtOffset\": -18000, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Cuba\", \"cn\": \"古巴\", \"de\": \"Kuba\", \"es\": \"Cuba\", \"fa\": \"کوبا\", \"fr\": \"Cuba\", \"hr\": \"Kuba\", \"it\": \"Cuba\", \"ja\": \"キューバ\", \"kr\": \"쿠바\", \"nl\": \"Cuba\", \"pt\": \"Cuba\"}', 21.50000000, -80.00000000, '??', 'U+1F1E8 U+1F1FA', 1, 'Q241', '2018-07-20 20:11:03', '2021-12-11 13:01:39'),
(57, 'Cyprus', 'CYP', 'CY', '196', '357', 'Nicosia', 'EUR', 'Euro', '€', '.cy', 'Κύπρος', 'Europe', 'Southern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Asia/Famagusta\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}, {\"tzName\": \"Eastern European Time\", \"zoneName\": \"Asia/Nicosia\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Chipre\", \"cn\": \"塞浦路斯\", \"de\": \"Zypern\", \"es\": \"Chipre\", \"fa\": \"قبرس\", \"fr\": \"Chypre\", \"hr\": \"Cipar\", \"it\": \"Cipro\", \"ja\": \"キプロス\", \"kr\": \"키프로스\", \"nl\": \"Cyprus\", \"pt\": \"Chipre\"}', 35.00000000, 33.00000000, '??', 'U+1F1E8 U+1F1FE', 1, 'Q229', '2018-07-20 20:11:03', '2021-12-11 13:01:50'),
(58, 'Czech Republic', 'CZE', 'CZ', '203', '420', 'Prague', 'CZK', 'Czech koruna', 'Kč', '.cz', 'Česká republika', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Prague\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"República Tcheca\", \"cn\": \"捷克\", \"de\": \"Tschechische Republik\", \"es\": \"República Checa\", \"fa\": \"جمهوری چک\", \"fr\": \"République tchèque\", \"hr\": \"Češka\", \"it\": \"Repubblica Ceca\", \"ja\": \"チェコ\", \"kr\": \"체코\", \"nl\": \"Tsjechië\", \"pt\": \"República Checa\"}', 49.75000000, 15.50000000, '??', 'U+1F1E8 U+1F1FF', 1, 'Q213', '2018-07-20 20:11:03', '2021-12-11 13:01:57'),
(59, 'Denmark', 'DNK', 'DK', '208', '45', 'Copenhagen', 'DKK', 'Danish krone', 'Kr.', '.dk', 'Danmark', 'Europe', 'Northern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Copenhagen\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Dinamarca\", \"cn\": \"丹麦\", \"de\": \"Dänemark\", \"es\": \"Dinamarca\", \"fa\": \"دانمارک\", \"fr\": \"Danemark\", \"hr\": \"Danska\", \"it\": \"Danimarca\", \"ja\": \"デンマーク\", \"kr\": \"덴마크\", \"nl\": \"Denemarken\", \"pt\": \"Dinamarca\"}', 56.00000000, 10.00000000, '??', 'U+1F1E9 U+1F1F0', 1, 'Q35', '2018-07-20 20:11:03', '2021-12-11 13:02:05'),
(60, 'Djibouti', 'DJI', 'DJ', '262', '253', 'Djibouti', 'DJF', 'Djiboutian franc', 'Fdj', '.dj', 'Djibouti', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Africa/Djibouti\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Djibuti\", \"cn\": \"吉布提\", \"de\": \"Dschibuti\", \"es\": \"Yibuti\", \"fa\": \"جیبوتی\", \"fr\": \"Djibouti\", \"hr\": \"Džibuti\", \"it\": \"Gibuti\", \"ja\": \"ジブチ\", \"kr\": \"지부티\", \"nl\": \"Djibouti\", \"pt\": \"Djibuti\"}', 11.50000000, 43.00000000, '??', 'U+1F1E9 U+1F1EF', 1, 'Q977', '2018-07-20 20:11:03', '2021-12-11 13:02:11'),
(61, 'Dominica', 'DMA', 'DM', '212', '+1-767', 'Roseau', 'XCD', 'Eastern Caribbean dollar', '$', '.dm', 'Dominica', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Dominica\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Dominica\", \"cn\": \"多米尼加\", \"de\": \"Dominica\", \"es\": \"Dominica\", \"fa\": \"دومینیکا\", \"fr\": \"Dominique\", \"hr\": \"Dominika\", \"it\": \"Dominica\", \"ja\": \"ドミニカ国\", \"kr\": \"도미니카 연방\", \"nl\": \"Dominica\", \"pt\": \"Dominica\"}', 15.41666666, -61.33333333, '??', 'U+1F1E9 U+1F1F2', 1, 'Q784', '2018-07-20 20:11:03', '2021-12-11 13:02:16'),
(62, 'Dominican Republic', 'DOM', 'DO', '214', '+1-809 and 1-829', 'Santo Domingo', 'DOP', 'Dominican peso', '$', '.do', 'República Dominicana', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Santo_Domingo\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"República Dominicana\", \"cn\": \"多明尼加共和国\", \"de\": \"Dominikanische Republik\", \"es\": \"República Dominicana\", \"fa\": \"جمهوری دومینیکن\", \"fr\": \"République dominicaine\", \"hr\": \"Dominikanska Republika\", \"it\": \"Repubblica Dominicana\", \"ja\": \"ドミニカ共和国\", \"kr\": \"도미니카 공화국\", \"nl\": \"Dominicaanse Republiek\", \"pt\": \"República Dominicana\"}', 19.00000000, -70.66666666, '??', 'U+1F1E9 U+1F1F4', 1, 'Q786', '2018-07-20 20:11:03', '2021-12-11 13:02:22'),
(63, 'East Timor', 'TLS', 'TL', '626', '670', 'Dili', 'USD', 'United States dollar', '$', '.tl', 'Timor-Leste', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Timor Leste Time\", \"zoneName\": \"Asia/Dili\", \"gmtOffset\": 32400, \"abbreviation\": \"TLT\", \"gmtOffsetName\": \"UTC+09:00\"}]', '{\"br\": \"Timor Leste\", \"cn\": \"东帝汶\", \"de\": \"Timor-Leste\", \"es\": \"Timor Oriental\", \"fa\": \"تیمور شرقی\", \"fr\": \"Timor oriental\", \"hr\": \"Istočni Timor\", \"it\": \"Timor Est\", \"ja\": \"東ティモール\", \"kr\": \"동티모르\", \"nl\": \"Oost-Timor\", \"pt\": \"Timor Leste\"}', -8.83333333, 125.91666666, '??', 'U+1F1F9 U+1F1F1', 1, 'Q574', '2018-07-20 20:11:03', '2021-12-11 13:02:27'),
(64, 'Ecuador', 'ECU', 'EC', '218', '593', 'Quito', 'USD', 'United States dollar', '$', '.ec', 'Ecuador', 'Americas', 'South America', '[{\"tzName\": \"Ecuador Time\", \"zoneName\": \"America/Guayaquil\", \"gmtOffset\": -18000, \"abbreviation\": \"ECT\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Galápagos Time\", \"zoneName\": \"Pacific/Galapagos\", \"gmtOffset\": -21600, \"abbreviation\": \"GALT\", \"gmtOffsetName\": \"UTC-06:00\"}]', '{\"br\": \"Equador\", \"cn\": \"厄瓜多尔\", \"de\": \"Ecuador\", \"es\": \"Ecuador\", \"fa\": \"اکوادور\", \"fr\": \"Équateur\", \"hr\": \"Ekvador\", \"it\": \"Ecuador\", \"ja\": \"エクアドル\", \"kr\": \"에콰도르\", \"nl\": \"Ecuador\", \"pt\": \"Equador\"}', -2.00000000, -77.50000000, '??', 'U+1F1EA U+1F1E8', 1, 'Q736', '2018-07-20 20:11:03', '2021-12-11 13:02:33'),
(65, 'Egypt', 'EGY', 'EG', '818', '20', 'Cairo', 'EGP', 'Egyptian pound', 'ج.م', '.eg', 'مصر‎', 'Africa', 'Northern Africa', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Africa/Cairo\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Egito\", \"cn\": \"埃及\", \"de\": \"Ägypten\", \"es\": \"Egipto\", \"fa\": \"مصر\", \"fr\": \"Égypte\", \"hr\": \"Egipat\", \"it\": \"Egitto\", \"ja\": \"エジプト\", \"kr\": \"이집트\", \"nl\": \"Egypte\", \"pt\": \"Egipto\"}', 27.00000000, 30.00000000, '??', 'U+1F1EA U+1F1EC', 1, 'Q79', '2018-07-20 20:11:03', '2021-12-11 13:02:38'),
(66, 'El Salvador', 'SLV', 'SV', '222', '503', 'San Salvador', 'USD', 'United States dollar', '$', '.sv', 'El Salvador', 'Americas', 'Central America', '[{\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/El_Salvador\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}]', '{\"br\": \"El Salvador\", \"cn\": \"萨尔瓦多\", \"de\": \"El Salvador\", \"es\": \"El Salvador\", \"fa\": \"السالوادور\", \"fr\": \"Salvador\", \"hr\": \"Salvador\", \"it\": \"El Salvador\", \"ja\": \"エルサルバドル\", \"kr\": \"엘살바도르\", \"nl\": \"El Salvador\", \"pt\": \"El Salvador\"}', 13.83333333, -88.91666666, '??', 'U+1F1F8 U+1F1FB', 1, 'Q792', '2018-07-20 20:11:03', '2021-12-11 13:02:45'),
(67, 'Equatorial Guinea', 'GNQ', 'GQ', '226', '240', 'Malabo', 'XAF', 'Central African CFA franc', 'FCFA', '.gq', 'Guinea Ecuatorial', 'Africa', 'Middle Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Malabo\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Guiné Equatorial\", \"cn\": \"赤道几内亚\", \"de\": \"Äquatorial-Guinea\", \"es\": \"Guinea Ecuatorial\", \"fa\": \"گینه استوایی\", \"fr\": \"Guinée-Équatoriale\", \"hr\": \"Ekvatorijalna Gvineja\", \"it\": \"Guinea Equatoriale\", \"ja\": \"赤道ギニア\", \"kr\": \"적도 기니\", \"nl\": \"Equatoriaal-Guinea\", \"pt\": \"Guiné Equatorial\"}', 2.00000000, 10.00000000, '??', 'U+1F1EC U+1F1F6', 1, 'Q983', '2018-07-20 20:11:03', '2021-12-11 13:02:52'),
(68, 'Eritrea', 'ERI', 'ER', '232', '291', 'Asmara', 'ERN', 'Eritrean nakfa', 'Nfk', '.er', 'ኤርትራ', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Africa/Asmara\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Eritreia\", \"cn\": \"厄立特里亚\", \"de\": \"Eritrea\", \"es\": \"Eritrea\", \"fa\": \"اریتره\", \"fr\": \"Érythrée\", \"hr\": \"Eritreja\", \"it\": \"Eritrea\", \"ja\": \"エリトリア\", \"kr\": \"에리트레아\", \"nl\": \"Eritrea\", \"pt\": \"Eritreia\"}', 15.00000000, 39.00000000, '??', 'U+1F1EA U+1F1F7', 1, 'Q986', '2018-07-20 20:11:03', '2021-12-11 13:02:58'),
(69, 'Estonia', 'EST', 'EE', '233', '372', 'Tallinn', 'EUR', 'Euro', '€', '.ee', 'Eesti', 'Europe', 'Northern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Tallinn\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Estônia\", \"cn\": \"爱沙尼亚\", \"de\": \"Estland\", \"es\": \"Estonia\", \"fa\": \"استونی\", \"fr\": \"Estonie\", \"hr\": \"Estonija\", \"it\": \"Estonia\", \"ja\": \"エストニア\", \"kr\": \"에스토니아\", \"nl\": \"Estland\", \"pt\": \"Estónia\"}', 59.00000000, 26.00000000, '??', 'U+1F1EA U+1F1EA', 1, 'Q191', '2018-07-20 20:11:03', '2021-12-11 13:03:03'),
(70, 'Ethiopia', 'ETH', 'ET', '231', '251', 'Addis Ababa', 'ETB', 'Ethiopian birr', 'Nkf', '.et', 'ኢትዮጵያ', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Africa/Addis_Ababa\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Etiópia\", \"cn\": \"埃塞俄比亚\", \"de\": \"Äthiopien\", \"es\": \"Etiopía\", \"fa\": \"اتیوپی\", \"fr\": \"Éthiopie\", \"hr\": \"Etiopija\", \"it\": \"Etiopia\", \"ja\": \"エチオピア\", \"kr\": \"에티오피아\", \"nl\": \"Ethiopië\", \"pt\": \"Etiópia\"}', 8.00000000, 38.00000000, '??', 'U+1F1EA U+1F1F9', 1, 'Q115', '2018-07-20 20:11:03', '2021-12-11 13:16:58'),
(71, 'Falkland Islands', 'FLK', 'FK', '238', '500', 'Stanley', 'FKP', 'Falkland Islands pound', '£', '.fk', 'Falkland Islands', 'Americas', 'South America', '[{\"tzName\": \"Falkland Islands Summer Time\", \"zoneName\": \"Atlantic/Stanley\", \"gmtOffset\": -10800, \"abbreviation\": \"FKST\", \"gmtOffsetName\": \"UTC-03:00\"}]', '{\"br\": \"Ilhas Malvinas\", \"cn\": \"福克兰群岛\", \"de\": \"Falklandinseln\", \"es\": \"Islas Malvinas\", \"fa\": \"جزایر فالکلند\", \"fr\": \"Îles Malouines\", \"hr\": \"Falklandski Otoci\", \"it\": \"Isole Falkland o Isole Malvine\", \"ja\": \"フォークランド（マルビナス）諸島\", \"kr\": \"포클랜드 제도\", \"nl\": \"Falklandeilanden [Islas Malvinas]\", \"pt\": \"Ilhas Falkland\"}', -51.75000000, -59.00000000, '??', 'U+1F1EB U+1F1F0', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:17:05'),
(72, 'Faroe Islands', 'FRO', 'FO', '234', '298', 'Torshavn', 'DKK', 'Danish krone', 'Kr.', '.fo', 'Føroyar', 'Europe', 'Northern Europe', '[{\"tzName\": \"Western European Time\", \"zoneName\": \"Atlantic/Faroe\", \"gmtOffset\": 0, \"abbreviation\": \"WET\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Ilhas Faroé\", \"cn\": \"法罗群岛\", \"de\": \"Färöer-Inseln\", \"es\": \"Islas Faroe\", \"fa\": \"جزایر فارو\", \"fr\": \"Îles Féroé\", \"hr\": \"Farski Otoci\", \"it\": \"Isole Far Oer\", \"ja\": \"フェロー諸島\", \"kr\": \"페로 제도\", \"nl\": \"Faeröer\", \"pt\": \"Ilhas Faroé\"}', 62.00000000, -7.00000000, '??', 'U+1F1EB U+1F1F4', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:17:11'),
(73, 'Fiji Islands', 'FJI', 'FJ', '242', '679', 'Suva', 'FJD', 'Fijian dollar', 'FJ$', '.fj', 'Fiji', 'Oceania', 'Melanesia', '[{\"tzName\": \"Fiji Time\", \"zoneName\": \"Pacific/Fiji\", \"gmtOffset\": 43200, \"abbreviation\": \"FJT\", \"gmtOffsetName\": \"UTC+12:00\"}]', '{\"br\": \"Fiji\", \"cn\": \"斐济\", \"de\": \"Fidschi\", \"es\": \"Fiyi\", \"fa\": \"فیجی\", \"fr\": \"Fidji\", \"hr\": \"Fiđi\", \"it\": \"Figi\", \"ja\": \"フィジー\", \"kr\": \"피지\", \"nl\": \"Fiji\", \"pt\": \"Fiji\"}', -18.00000000, 175.00000000, '??', 'U+1F1EB U+1F1EF', 1, 'Q712', '2018-07-20 20:11:03', '2021-12-11 13:17:17'),
(74, 'Finland', 'FIN', 'FI', '246', '358', 'Helsinki', 'EUR', 'Euro', '€', '.fi', 'Suomi', 'Europe', 'Northern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Helsinki\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Finlândia\", \"cn\": \"芬兰\", \"de\": \"Finnland\", \"es\": \"Finlandia\", \"fa\": \"فنلاند\", \"fr\": \"Finlande\", \"hr\": \"Finska\", \"it\": \"Finlandia\", \"ja\": \"フィンランド\", \"kr\": \"핀란드\", \"nl\": \"Finland\", \"pt\": \"Finlândia\"}', 64.00000000, 26.00000000, '??', 'U+1F1EB U+1F1EE', 1, 'Q33', '2018-07-20 20:11:03', '2021-12-11 13:17:24'),
(75, 'France', 'FRA', 'FR', '250', '33', 'Paris', 'EUR', 'Euro', '€', '.fr', 'France', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Paris\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"França\", \"cn\": \"法国\", \"de\": \"Frankreich\", \"es\": \"Francia\", \"fa\": \"فرانسه\", \"fr\": \"France\", \"hr\": \"Francuska\", \"it\": \"Francia\", \"ja\": \"フランス\", \"kr\": \"프랑스\", \"nl\": \"Frankrijk\", \"pt\": \"França\"}', 46.00000000, 2.00000000, '??', 'U+1F1EB U+1F1F7', 1, 'Q142', '2018-07-20 20:11:03', '2021-12-11 13:17:33'),
(76, 'French Guiana', 'GUF', 'GF', '254', '594', 'Cayenne', 'EUR', 'Euro', '€', '.gf', 'Guyane française', 'Americas', 'South America', '[{\"tzName\": \"French Guiana Time\", \"zoneName\": \"America/Cayenne\", \"gmtOffset\": -10800, \"abbreviation\": \"GFT\", \"gmtOffsetName\": \"UTC-03:00\"}]', '{\"br\": \"Guiana Francesa\", \"cn\": \"法属圭亚那\", \"de\": \"Französisch Guyana\", \"es\": \"Guayana Francesa\", \"fa\": \"گویان فرانسه\", \"fr\": \"Guayane\", \"hr\": \"Francuska Gvajana\", \"it\": \"Guyana francese\", \"ja\": \"フランス領ギアナ\", \"kr\": \"프랑스령 기아나\", \"nl\": \"Frans-Guyana\", \"pt\": \"Guiana Francesa\"}', 4.00000000, -53.00000000, '??', 'U+1F1EC U+1F1EB', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:18:11'),
(77, 'French Polynesia', 'PYF', 'PF', '258', '689', 'Papeete', 'XPF', 'CFP franc', '₣', '.pf', 'Polynésie française', 'Oceania', 'Polynesia', '[{\"tzName\": \"Gambier Islands Time\", \"zoneName\": \"Pacific/Gambier\", \"gmtOffset\": -32400, \"abbreviation\": \"GAMT\", \"gmtOffsetName\": \"UTC-09:00\"}, {\"tzName\": \"Marquesas Islands Time\", \"zoneName\": \"Pacific/Marquesas\", \"gmtOffset\": -34200, \"abbreviation\": \"MART\", \"gmtOffsetName\": \"UTC-09:30\"}, {\"tzName\": \"Tahiti Time\", \"zoneName\": \"Pacific/Tahiti\", \"gmtOffset\": -36000, \"abbreviation\": \"TAHT\", \"gmtOffsetName\": \"UTC-10:00\"}]', '{\"br\": \"Polinésia Francesa\", \"cn\": \"法属波利尼西亚\", \"de\": \"Französisch-Polynesien\", \"es\": \"Polinesia Francesa\", \"fa\": \"پلی‌نزی فرانسه\", \"fr\": \"Polynésie française\", \"hr\": \"Francuska Polinezija\", \"it\": \"Polinesia Francese\", \"ja\": \"フランス領ポリネシア\", \"kr\": \"프랑스령 폴리네시아\", \"nl\": \"Frans-Polynesië\", \"pt\": \"Polinésia Francesa\"}', -15.00000000, -140.00000000, '??', 'U+1F1F5 U+1F1EB', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:17:54'),
(78, 'French Southern Territories', 'ATF', 'TF', '260', '262', 'Port-aux-Francais', 'EUR', 'Euro', '€', '.tf', 'Territoire des Terres australes et antarctiques fr', 'Africa', 'Southern Africa', '[{\"tzName\": \"French Southern and Antarctic Time\", \"zoneName\": \"Indian/Kerguelen\", \"gmtOffset\": 18000, \"abbreviation\": \"TFT\", \"gmtOffsetName\": \"UTC+05:00\"}]', '{\"br\": \"Terras Austrais e Antárticas Francesas\", \"cn\": \"法属南部领地\", \"de\": \"Französische Süd- und Antarktisgebiete\", \"es\": \"Tierras Australes y Antárticas Francesas\", \"fa\": \"سرزمین‌های جنوبی و جنوبگانی فرانسه\", \"fr\": \"Terres australes et antarctiques françaises\", \"hr\": \"Francuski južni i antarktički teritoriji\", \"it\": \"Territori Francesi del Sud\", \"ja\": \"フランス領南方・南極地域\", \"kr\": \"프랑스령 남방 및 남극\", \"nl\": \"Franse Gebieden in de zuidelijke Indische Oceaan\", \"pt\": \"Terras Austrais e Antárticas Francesas\"}', -49.25000000, 69.16700000, '??', 'U+1F1F9 U+1F1EB', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:18:34'),
(79, 'Gabon', 'GAB', 'GA', '266', '241', 'Libreville', 'XAF', 'Central African CFA franc', 'FCFA', '.ga', 'Gabon', 'Africa', 'Middle Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Libreville\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Gabão\", \"cn\": \"加蓬\", \"de\": \"Gabun\", \"es\": \"Gabón\", \"fa\": \"گابن\", \"fr\": \"Gabon\", \"hr\": \"Gabon\", \"it\": \"Gabon\", \"ja\": \"ガボン\", \"kr\": \"가봉\", \"nl\": \"Gabon\", \"pt\": \"Gabão\"}', -1.00000000, 11.75000000, '??', 'U+1F1EC U+1F1E6', 1, 'Q1000', '2018-07-20 20:11:03', '2021-12-11 13:18:46'),
(80, 'Gambia The', 'GMB', 'GM', '270', '220', 'Banjul', 'GMD', 'Gambian dalasi', 'D', '.gm', 'Gambia', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Banjul\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Gâmbia\", \"cn\": \"冈比亚\", \"de\": \"Gambia\", \"es\": \"Gambia\", \"fa\": \"گامبیا\", \"fr\": \"Gambie\", \"hr\": \"Gambija\", \"it\": \"Gambia\", \"ja\": \"ガンビア\", \"kr\": \"감비아\", \"nl\": \"Gambia\", \"pt\": \"Gâmbia\"}', 13.46666666, -16.56666666, '??', 'U+1F1EC U+1F1F2', 1, 'Q1005', '2018-07-20 20:11:03', '2021-12-11 13:18:53'),
(81, 'Georgia', 'GEO', 'GE', '268', '995', 'Tbilisi', 'GEL', 'Georgian lari', 'ლ', '.ge', 'საქართველო', 'Asia', 'Western Asia', '[{\"tzName\": \"Georgia Standard Time\", \"zoneName\": \"Asia/Tbilisi\", \"gmtOffset\": 14400, \"abbreviation\": \"GET\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Geórgia\", \"cn\": \"格鲁吉亚\", \"de\": \"Georgien\", \"es\": \"Georgia\", \"fa\": \"گرجستان\", \"fr\": \"Géorgie\", \"hr\": \"Gruzija\", \"it\": \"Georgia\", \"ja\": \"グルジア\", \"kr\": \"조지아\", \"nl\": \"Georgië\", \"pt\": \"Geórgia\"}', 42.00000000, 43.50000000, '??', 'U+1F1EC U+1F1EA', 1, 'Q230', '2018-07-20 20:11:03', '2021-12-11 13:18:59'),
(82, 'Germany', 'DEU', 'DE', '276', '49', 'Berlin', 'EUR', 'Euro', '€', '.de', 'Deutschland', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Berlin\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}, {\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Busingen\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Alemanha\", \"cn\": \"德国\", \"de\": \"Deutschland\", \"es\": \"Alemania\", \"fa\": \"آلمان\", \"fr\": \"Allemagne\", \"hr\": \"Njemačka\", \"it\": \"Germania\", \"ja\": \"ドイツ\", \"kr\": \"독일\", \"nl\": \"Duitsland\", \"pt\": \"Alemanha\"}', 51.00000000, 9.00000000, '??', 'U+1F1E9 U+1F1EA', 1, 'Q183', '2018-07-20 20:11:03', '2021-12-11 13:19:06'),
(83, 'Ghana', 'GHA', 'GH', '288', '233', 'Accra', 'GHS', 'Ghanaian cedi', 'GH₵', '.gh', 'Ghana', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Accra\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Gana\", \"cn\": \"加纳\", \"de\": \"Ghana\", \"es\": \"Ghana\", \"fa\": \"غنا\", \"fr\": \"Ghana\", \"hr\": \"Gana\", \"it\": \"Ghana\", \"ja\": \"ガーナ\", \"kr\": \"가나\", \"nl\": \"Ghana\", \"pt\": \"Gana\"}', 8.00000000, -2.00000000, '??', 'U+1F1EC U+1F1ED', 1, 'Q117', '2018-07-20 20:11:03', '2021-12-11 13:19:14'),
(84, 'Gibraltar', 'GIB', 'GI', '292', '350', 'Gibraltar', 'GIP', 'Gibraltar pound', '£', '.gi', 'Gibraltar', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Gibraltar\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Gibraltar\", \"cn\": \"直布罗陀\", \"de\": \"Gibraltar\", \"es\": \"Gibraltar\", \"fa\": \"جبل‌طارق\", \"fr\": \"Gibraltar\", \"hr\": \"Gibraltar\", \"it\": \"Gibilterra\", \"ja\": \"ジブラルタル\", \"kr\": \"지브롤터\", \"nl\": \"Gibraltar\", \"pt\": \"Gibraltar\"}', 36.13333333, -5.35000000, '??', 'U+1F1EC U+1F1EE', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:19:19'),
(85, 'Greece', 'GRC', 'GR', '300', '30', 'Athens', 'EUR', 'Euro', '€', '.gr', 'Ελλάδα', 'Europe', 'Southern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Athens\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Grécia\", \"cn\": \"希腊\", \"de\": \"Griechenland\", \"es\": \"Grecia\", \"fa\": \"یونان\", \"fr\": \"Grèce\", \"hr\": \"Grčka\", \"it\": \"Grecia\", \"ja\": \"ギリシャ\", \"kr\": \"그리스\", \"nl\": \"Griekenland\", \"pt\": \"Grécia\"}', 39.00000000, 22.00000000, '??', 'U+1F1EC U+1F1F7', 1, 'Q41', '2018-07-20 20:11:03', '2021-12-11 13:19:24'),
(86, 'Greenland', 'GRL', 'GL', '304', '299', 'Nuuk', 'DKK', 'Danish krone', 'Kr.', '.gl', 'Kalaallit Nunaat', 'Americas', 'Northern America', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"America/Danmarkshavn\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}, {\"tzName\": \"West Greenland Time\", \"zoneName\": \"America/Nuuk\", \"gmtOffset\": -10800, \"abbreviation\": \"WGT\", \"gmtOffsetName\": \"UTC-03:00\"}, {\"tzName\": \"Eastern Greenland Time\", \"zoneName\": \"America/Scoresbysund\", \"gmtOffset\": -3600, \"abbreviation\": \"EGT\", \"gmtOffsetName\": \"UTC-01:00\"}, {\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Thule\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Groelândia\", \"cn\": \"格陵兰岛\", \"de\": \"Grönland\", \"es\": \"Groenlandia\", \"fa\": \"گرینلند\", \"fr\": \"Groenland\", \"hr\": \"Grenland\", \"it\": \"Groenlandia\", \"ja\": \"グリーンランド\", \"kr\": \"그린란드\", \"nl\": \"Groenland\", \"pt\": \"Gronelândia\"}', 72.00000000, -40.00000000, '??', 'U+1F1EC U+1F1F1', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:19:31'),
(87, 'Grenada', 'GRD', 'GD', '308', '+1-473', 'St. George\'s', 'XCD', 'Eastern Caribbean dollar', '$', '.gd', 'Grenada', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Grenada\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Granada\", \"cn\": \"格林纳达\", \"de\": \"Grenada\", \"es\": \"Grenada\", \"fa\": \"گرنادا\", \"fr\": \"Grenade\", \"hr\": \"Grenada\", \"it\": \"Grenada\", \"ja\": \"グレナダ\", \"kr\": \"그레나다\", \"nl\": \"Grenada\", \"pt\": \"Granada\"}', 12.11666666, -61.66666666, '??', 'U+1F1EC U+1F1E9', 1, 'Q769', '2018-07-20 20:11:03', '2021-12-11 13:19:40'),
(88, 'Guadeloupe', 'GLP', 'GP', '312', '590', 'Basse-Terre', 'EUR', 'Euro', '€', '.gp', 'Guadeloupe', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Guadeloupe\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Guadalupe\", \"cn\": \"瓜德罗普岛\", \"de\": \"Guadeloupe\", \"es\": \"Guadalupe\", \"fa\": \"جزیره گوادلوپ\", \"fr\": \"Guadeloupe\", \"hr\": \"Gvadalupa\", \"it\": \"Guadeloupa\", \"ja\": \"グアドループ\", \"kr\": \"과들루프\", \"nl\": \"Guadeloupe\", \"pt\": \"Guadalupe\"}', 16.25000000, -61.58333300, '??', 'U+1F1EC U+1F1F5', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:21:29'),
(89, 'Guam', 'GUM', 'GU', '316', '+1-671', 'Hagatna', 'USD', 'US Dollar', '$', '.gu', 'Guam', 'Oceania', 'Micronesia', '[{\"tzName\": \"Chamorro Standard Time\", \"zoneName\": \"Pacific/Guam\", \"gmtOffset\": 36000, \"abbreviation\": \"CHST\", \"gmtOffsetName\": \"UTC+10:00\"}]', '{\"br\": \"Guam\", \"cn\": \"关岛\", \"de\": \"Guam\", \"es\": \"Guam\", \"fa\": \"گوام\", \"fr\": \"Guam\", \"hr\": \"Guam\", \"it\": \"Guam\", \"ja\": \"グアム\", \"kr\": \"괌\", \"nl\": \"Guam\", \"pt\": \"Guame\"}', 13.46666666, 144.78333333, '??', 'U+1F1EC U+1F1FA', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:20:50'),
(90, 'Guatemala', 'GTM', 'GT', '320', '502', 'Guatemala City', 'GTQ', 'Guatemalan quetzal', 'Q', '.gt', 'Guatemala', 'Americas', 'Central America', '[{\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Guatemala\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}]', '{\"br\": \"Guatemala\", \"cn\": \"危地马拉\", \"de\": \"Guatemala\", \"es\": \"Guatemala\", \"fa\": \"گواتمالا\", \"fr\": \"Guatemala\", \"hr\": \"Gvatemala\", \"it\": \"Guatemala\", \"ja\": \"グアテマラ\", \"kr\": \"과테말라\", \"nl\": \"Guatemala\", \"pt\": \"Guatemala\"}', 15.50000000, -90.25000000, '??', 'U+1F1EC U+1F1F9', 1, 'Q774', '2018-07-20 20:11:03', '2021-12-11 13:21:50'),
(91, 'Guernsey and Alderney', 'GGY', 'GG', '831', '+44-1481', 'St Peter Port', 'GBP', 'British pound', '£', '.gg', 'Guernsey', 'Europe', 'Northern Europe', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Europe/Guernsey\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Guernsey\", \"cn\": \"根西岛\", \"de\": \"Guernsey\", \"es\": \"Guernsey\", \"fa\": \"گرنزی\", \"fr\": \"Guernesey\", \"hr\": \"Guernsey\", \"it\": \"Guernsey\", \"ja\": \"ガーンジー\", \"kr\": \"건지, 올더니\", \"nl\": \"Guernsey\", \"pt\": \"Guernsey\"}', 49.46666666, -2.58333333, '??', 'U+1F1EC U+1F1EC', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:23:37'),
(92, 'Guinea', 'GIN', 'GN', '324', '224', 'Conakry', 'GNF', 'Guinean franc', 'FG', '.gn', 'Guinée', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Conakry\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Guiné\", \"cn\": \"几内亚\", \"de\": \"Guinea\", \"es\": \"Guinea\", \"fa\": \"گینه\", \"fr\": \"Guinée\", \"hr\": \"Gvineja\", \"it\": \"Guinea\", \"ja\": \"ギニア\", \"kr\": \"기니\", \"nl\": \"Guinee\", \"pt\": \"Guiné\"}', 11.00000000, -10.00000000, '??', 'U+1F1EC U+1F1F3', 1, 'Q1006', '2018-07-20 20:11:03', '2021-12-11 13:23:45'),
(93, 'Guinea-Bissau', 'GNB', 'GW', '624', '245', 'Bissau', 'XOF', 'West African CFA franc', 'CFA', '.gw', 'Guiné-Bissau', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Bissau\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Guiné-Bissau\", \"cn\": \"几内亚比绍\", \"de\": \"Guinea-Bissau\", \"es\": \"Guinea-Bisáu\", \"fa\": \"گینه بیسائو\", \"fr\": \"Guinée-Bissau\", \"hr\": \"Gvineja Bisau\", \"it\": \"Guinea-Bissau\", \"ja\": \"ギニアビサウ\", \"kr\": \"기니비사우\", \"nl\": \"Guinee-Bissau\", \"pt\": \"Guiné-Bissau\"}', 12.00000000, -15.00000000, '??', 'U+1F1EC U+1F1FC', 1, 'Q1007', '2018-07-20 20:11:03', '2021-12-11 13:23:54'),
(94, 'Guyana', 'GUY', 'GY', '328', '592', 'Georgetown', 'GYD', 'Guyanese dollar', '$', '.gy', 'Guyana', 'Americas', 'South America', '[{\"tzName\": \"Guyana Time\", \"zoneName\": \"America/Guyana\", \"gmtOffset\": -14400, \"abbreviation\": \"GYT\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Guiana\", \"cn\": \"圭亚那\", \"de\": \"Guyana\", \"es\": \"Guyana\", \"fa\": \"گویان\", \"fr\": \"Guyane\", \"hr\": \"Gvajana\", \"it\": \"Guyana\", \"ja\": \"ガイアナ\", \"kr\": \"가이아나\", \"nl\": \"Guyana\", \"pt\": \"Guiana\"}', 5.00000000, -59.00000000, '??', 'U+1F1EC U+1F1FE', 1, 'Q734', '2018-07-20 20:11:03', '2021-12-11 13:24:01'),
(95, 'Haiti', 'HTI', 'HT', '332', '509', 'Port-au-Prince', 'HTG', 'Haitian gourde', 'G', '.ht', 'Haïti', 'Americas', 'Caribbean', '[{\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Port-au-Prince\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Haiti\", \"cn\": \"海地\", \"de\": \"Haiti\", \"es\": \"Haiti\", \"fa\": \"هائیتی\", \"fr\": \"Haïti\", \"hr\": \"Haiti\", \"it\": \"Haiti\", \"ja\": \"ハイチ\", \"kr\": \"아이티\", \"nl\": \"Haïti\", \"pt\": \"Haiti\"}', 19.00000000, -72.41666666, '??', 'U+1F1ED U+1F1F9', 1, 'Q790', '2018-07-20 20:11:03', '2021-12-11 13:24:06'),
(96, 'Heard Island and McDonald Islands', 'HMD', 'HM', '334', '672', '', 'AUD', 'Australian dollar', '$', '.hm', 'Heard Island and McDonald Islands', '', '', '[{\"tzName\": \"French Southern and Antarctic Time\", \"zoneName\": \"Indian/Kerguelen\", \"gmtOffset\": 18000, \"abbreviation\": \"TFT\", \"gmtOffsetName\": \"UTC+05:00\"}]', '{\"br\": \"Ilha Heard e Ilhas McDonald\", \"cn\": \"赫德·唐纳岛及麦唐纳岛\", \"de\": \"Heard und die McDonaldinseln\", \"es\": \"Islas Heard y McDonald\", \"fa\": \"جزیره هرد و جزایر مک‌دونالد\", \"fr\": \"Îles Heard-et-MacDonald\", \"hr\": \"Otok Heard i otočje McDonald\", \"it\": \"Isole Heard e McDonald\", \"ja\": \"ハード島とマクドナルド諸島\", \"kr\": \"허드 맥도날드 제도\", \"nl\": \"Heard- en McDonaldeilanden\", \"pt\": \"Ilha Heard e Ilhas McDonald\"}', -53.10000000, 72.51666666, '??', 'U+1F1ED U+1F1F2', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:48:51'),
(97, 'Honduras', 'HND', 'HN', '340', '504', 'Tegucigalpa', 'HNL', 'Honduran lempira', 'L', '.hn', 'Honduras', 'Americas', 'Central America', '[{\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Tegucigalpa\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}]', '{\"br\": \"Honduras\", \"cn\": \"洪都拉斯\", \"de\": \"Honduras\", \"es\": \"Honduras\", \"fa\": \"هندوراس\", \"fr\": \"Honduras\", \"hr\": \"Honduras\", \"it\": \"Honduras\", \"ja\": \"ホンジュラス\", \"kr\": \"온두라스\", \"nl\": \"Honduras\", \"pt\": \"Honduras\"}', 15.00000000, -86.50000000, '??', 'U+1F1ED U+1F1F3', 1, 'Q783', '2018-07-20 20:11:03', '2021-12-11 13:24:16'),
(98, 'Hong Kong S.A.R.', 'HKG', 'HK', '344', '852', 'Hong Kong', 'HKD', 'Hong Kong dollar', '$', '.hk', '香港', 'Asia', 'Eastern Asia', '[{\"tzName\": \"Hong Kong Time\", \"zoneName\": \"Asia/Hong_Kong\", \"gmtOffset\": 28800, \"abbreviation\": \"HKT\", \"gmtOffsetName\": \"UTC+08:00\"}]', '{\"br\": \"Hong Kong\", \"cn\": \"中国香港\", \"de\": \"Hong Kong\", \"es\": \"Hong Kong\", \"fa\": \"هنگ‌کنگ\", \"fr\": \"Hong Kong\", \"hr\": \"Hong Kong\", \"it\": \"Hong Kong\", \"ja\": \"香港\", \"kr\": \"홍콩\", \"nl\": \"Hongkong\", \"pt\": \"Hong Kong\"}', 22.25000000, 114.16666666, '??', 'U+1F1ED U+1F1F0', 1, 'Q8646', '2018-07-20 20:11:03', '2021-12-11 13:24:22'),
(99, 'Hungary', 'HUN', 'HU', '348', '36', 'Budapest', 'HUF', 'Hungarian forint', 'Ft', '.hu', 'Magyarország', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Budapest\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Hungria\", \"cn\": \"匈牙利\", \"de\": \"Ungarn\", \"es\": \"Hungría\", \"fa\": \"مجارستان\", \"fr\": \"Hongrie\", \"hr\": \"Mađarska\", \"it\": \"Ungheria\", \"ja\": \"ハンガリー\", \"kr\": \"헝가리\", \"nl\": \"Hongarije\", \"pt\": \"Hungria\"}', 47.00000000, 20.00000000, '??', 'U+1F1ED U+1F1FA', 1, 'Q28', '2018-07-20 20:11:03', '2021-12-11 13:24:30'),
(100, 'Iceland', 'ISL', 'IS', '352', '354', 'Reykjavik', 'ISK', 'Icelandic króna', 'kr', '.is', 'Ísland', 'Europe', 'Northern Europe', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Atlantic/Reykjavik\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Islândia\", \"cn\": \"冰岛\", \"de\": \"Island\", \"es\": \"Islandia\", \"fa\": \"ایسلند\", \"fr\": \"Islande\", \"hr\": \"Island\", \"it\": \"Islanda\", \"ja\": \"アイスランド\", \"kr\": \"아이슬란드\", \"nl\": \"IJsland\", \"pt\": \"Islândia\"}', 65.00000000, -18.00000000, '??', 'U+1F1EE U+1F1F8', 1, 'Q189', '2018-07-20 20:11:03', '2021-12-11 13:24:35'),
(101, 'India', 'IND', 'IN', '356', '91', 'New Delhi', 'INR', 'Indian rupee', '₹', '.in', 'भारत', 'Asia', 'Southern Asia', '[{\"tzName\": \"Indian Standard Time\", \"zoneName\": \"Asia/Kolkata\", \"gmtOffset\": 19800, \"abbreviation\": \"IST\", \"gmtOffsetName\": \"UTC+05:30\"}]', '{\"br\": \"Índia\", \"cn\": \"印度\", \"de\": \"Indien\", \"es\": \"India\", \"fa\": \"هند\", \"fr\": \"Inde\", \"hr\": \"Indija\", \"it\": \"India\", \"ja\": \"インド\", \"kr\": \"인도\", \"nl\": \"India\", \"pt\": \"Índia\"}', 20.00000000, 77.00000000, '??', 'U+1F1EE U+1F1F3', 1, 'Q668', '2018-07-20 20:11:03', '2021-12-11 13:24:41'),
(102, 'Indonesia', 'IDN', 'ID', '360', '62', 'Jakarta', 'IDR', 'Indonesian rupiah', 'Rp', '.id', 'Indonesia', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Western Indonesian Time\", \"zoneName\": \"Asia/Jakarta\", \"gmtOffset\": 25200, \"abbreviation\": \"WIB\", \"gmtOffsetName\": \"UTC+07:00\"}, {\"tzName\": \"Eastern Indonesian Time\", \"zoneName\": \"Asia/Jayapura\", \"gmtOffset\": 32400, \"abbreviation\": \"WIT\", \"gmtOffsetName\": \"UTC+09:00\"}, {\"tzName\": \"Central Indonesia Time\", \"zoneName\": \"Asia/Makassar\", \"gmtOffset\": 28800, \"abbreviation\": \"WITA\", \"gmtOffsetName\": \"UTC+08:00\"}, {\"tzName\": \"Western Indonesian Time\", \"zoneName\": \"Asia/Pontianak\", \"gmtOffset\": 25200, \"abbreviation\": \"WIB\", \"gmtOffsetName\": \"UTC+07:00\"}]', '{\"br\": \"Indonésia\", \"cn\": \"印度尼西亚\", \"de\": \"Indonesien\", \"es\": \"Indonesia\", \"fa\": \"اندونزی\", \"fr\": \"Indonésie\", \"hr\": \"Indonezija\", \"it\": \"Indonesia\", \"ja\": \"インドネシア\", \"kr\": \"인도네시아\", \"nl\": \"Indonesië\", \"pt\": \"Indonésia\"}', -5.00000000, 120.00000000, '??', 'U+1F1EE U+1F1E9', 1, 'Q252', '2018-07-20 20:11:03', '2021-12-11 13:24:49'),
(103, 'Iran', 'IRN', 'IR', '364', '98', 'Tehran', 'IRR', 'Iranian rial', '﷼', '.ir', 'ایران', 'Asia', 'Southern Asia', '[{\"tzName\": \"Iran Daylight Time\", \"zoneName\": \"Asia/Tehran\", \"gmtOffset\": 12600, \"abbreviation\": \"IRDT\", \"gmtOffsetName\": \"UTC+03:30\"}]', '{\"br\": \"Irã\", \"cn\": \"伊朗\", \"de\": \"Iran\", \"es\": \"Iran\", \"fa\": \"ایران\", \"fr\": \"Iran\", \"hr\": \"Iran\", \"ja\": \"イラン・イスラム共和国\", \"kr\": \"이란\", \"nl\": \"Iran\", \"pt\": \"Irão\"}', 32.00000000, 53.00000000, '??', 'U+1F1EE U+1F1F7', 1, 'Q794', '2018-07-20 20:11:03', '2021-12-11 13:24:54'),
(104, 'Iraq', 'IRQ', 'IQ', '368', '964', 'Baghdad', 'IQD', 'Iraqi dinar', 'د.ع', '.iq', 'العراق', 'Asia', 'Western Asia', '[{\"tzName\": \"Arabia Standard Time\", \"zoneName\": \"Asia/Baghdad\", \"gmtOffset\": 10800, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Iraque\", \"cn\": \"伊拉克\", \"de\": \"Irak\", \"es\": \"Irak\", \"fa\": \"عراق\", \"fr\": \"Irak\", \"hr\": \"Irak\", \"it\": \"Iraq\", \"ja\": \"イラク\", \"kr\": \"이라크\", \"nl\": \"Irak\", \"pt\": \"Iraque\"}', 33.00000000, 44.00000000, '??', 'U+1F1EE U+1F1F6', 1, 'Q796', '2018-07-20 20:11:03', '2021-12-11 13:25:01'),
(105, 'Ireland', 'IRL', 'IE', '372', '353', 'Dublin', 'EUR', 'Euro', '€', '.ie', 'Éire', 'Europe', 'Northern Europe', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Europe/Dublin\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Irlanda\", \"cn\": \"爱尔兰\", \"de\": \"Irland\", \"es\": \"Irlanda\", \"fa\": \"ایرلند\", \"fr\": \"Irlande\", \"hr\": \"Irska\", \"it\": \"Irlanda\", \"ja\": \"アイルランド\", \"kr\": \"아일랜드\", \"nl\": \"Ierland\", \"pt\": \"Irlanda\"}', 53.00000000, -8.00000000, '??', 'U+1F1EE U+1F1EA', 1, 'Q27', '2018-07-20 20:11:03', '2021-12-11 13:25:07'),
(106, 'Israel', 'ISR', 'IL', '376', '972', 'Jerusalem', 'ILS', 'Israeli new shekel', '₪', '.il', 'יִשְׂרָאֵל', 'Asia', 'Western Asia', '[{\"tzName\": \"Israel Standard Time\", \"zoneName\": \"Asia/Jerusalem\", \"gmtOffset\": 7200, \"abbreviation\": \"IST\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Israel\", \"cn\": \"以色列\", \"de\": \"Israel\", \"es\": \"Israel\", \"fa\": \"اسرائیل\", \"fr\": \"Israël\", \"hr\": \"Izrael\", \"it\": \"Israele\", \"ja\": \"イスラエル\", \"kr\": \"이스라엘\", \"nl\": \"Israël\", \"pt\": \"Israel\"}', 31.50000000, 34.75000000, '??', 'U+1F1EE U+1F1F1', 1, 'Q801', '2018-07-20 20:11:03', '2021-12-11 13:25:27'),
(107, 'Italy', 'ITA', 'IT', '380', '39', 'Rome', 'EUR', 'Euro', '€', '.it', 'Italia', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Rome\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Itália\", \"cn\": \"意大利\", \"de\": \"Italien\", \"es\": \"Italia\", \"fa\": \"ایتالیا\", \"fr\": \"Italie\", \"hr\": \"Italija\", \"it\": \"Italia\", \"ja\": \"イタリア\", \"kr\": \"이탈리아\", \"nl\": \"Italië\", \"pt\": \"Itália\"}', 42.83333333, 12.83333333, '??', 'U+1F1EE U+1F1F9', 1, 'Q38', '2018-07-20 20:11:03', '2021-12-11 13:25:33'),
(108, 'Jamaica', 'JAM', 'JM', '388', '+1-876', 'Kingston', 'JMD', 'Jamaican dollar', 'J$', '.jm', 'Jamaica', 'Americas', 'Caribbean', '[{\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Jamaica\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Jamaica\", \"cn\": \"牙买加\", \"de\": \"Jamaika\", \"es\": \"Jamaica\", \"fa\": \"جامائیکا\", \"fr\": \"Jamaïque\", \"hr\": \"Jamajka\", \"it\": \"Giamaica\", \"ja\": \"ジャマイカ\", \"kr\": \"자메이카\", \"nl\": \"Jamaica\", \"pt\": \"Jamaica\"}', 18.25000000, -77.50000000, '??', 'U+1F1EF U+1F1F2', 1, 'Q766', '2018-07-20 20:11:03', '2021-12-11 13:25:41'),
(109, 'Japan', 'JPN', 'JP', '392', '81', 'Tokyo', 'JPY', 'Japanese yen', '¥', '.jp', '日本', 'Asia', 'Eastern Asia', '[{\"tzName\": \"Japan Standard Time\", \"zoneName\": \"Asia/Tokyo\", \"gmtOffset\": 32400, \"abbreviation\": \"JST\", \"gmtOffsetName\": \"UTC+09:00\"}]', '{\"br\": \"Japão\", \"cn\": \"日本\", \"de\": \"Japan\", \"es\": \"Japón\", \"fa\": \"ژاپن\", \"fr\": \"Japon\", \"hr\": \"Japan\", \"it\": \"Giappone\", \"ja\": \"日本\", \"kr\": \"일본\", \"nl\": \"Japan\", \"pt\": \"Japão\"}', 36.00000000, 138.00000000, '??', 'U+1F1EF U+1F1F5', 1, 'Q17', '2018-07-20 20:11:03', '2021-12-11 13:25:46'),
(110, 'Jersey', 'JEY', 'JE', '832', '+44-1534', 'Saint Helier', 'GBP', 'British pound', '£', '.je', 'Jersey', 'Europe', 'Northern Europe', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Europe/Jersey\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Jersey\", \"cn\": \"泽西岛\", \"de\": \"Jersey\", \"es\": \"Jersey\", \"fa\": \"جرزی\", \"fr\": \"Jersey\", \"hr\": \"Jersey\", \"it\": \"Isola di Jersey\", \"ja\": \"ジャージー\", \"kr\": \"저지 섬\", \"nl\": \"Jersey\", \"pt\": \"Jersey\"}', 49.25000000, -2.16666666, '??', 'U+1F1EF U+1F1EA', 1, 'Q785', '2018-07-20 20:11:03', '2021-12-11 13:25:59'),
(111, 'Jordan', 'JOR', 'JO', '400', '962', 'Amman', 'JOD', 'Jordanian dinar', 'ا.د', '.jo', 'الأردن', 'Asia', 'Western Asia', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Asia/Amman\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Jordânia\", \"cn\": \"约旦\", \"de\": \"Jordanien\", \"es\": \"Jordania\", \"fa\": \"اردن\", \"fr\": \"Jordanie\", \"hr\": \"Jordan\", \"it\": \"Giordania\", \"ja\": \"ヨルダン\", \"kr\": \"요르단\", \"nl\": \"Jordanië\", \"pt\": \"Jordânia\"}', 31.00000000, 36.00000000, '??', 'U+1F1EF U+1F1F4', 1, 'Q810', '2018-07-20 20:11:03', '2021-12-11 13:26:07'),
(112, 'Kazakhstan', 'KAZ', 'KZ', '398', '7', 'Astana', 'KZT', 'Kazakhstani tenge', 'лв', '.kz', 'Қазақстан', 'Asia', 'Central Asia', '[{\"tzName\": \"Alma-Ata Time[1\", \"zoneName\": \"Asia/Almaty\", \"gmtOffset\": 21600, \"abbreviation\": \"ALMT\", \"gmtOffsetName\": \"UTC+06:00\"}, {\"tzName\": \"Aqtobe Time\", \"zoneName\": \"Asia/Aqtau\", \"gmtOffset\": 18000, \"abbreviation\": \"AQTT\", \"gmtOffsetName\": \"UTC+05:00\"}, {\"tzName\": \"Aqtobe Time\", \"zoneName\": \"Asia/Aqtobe\", \"gmtOffset\": 18000, \"abbreviation\": \"AQTT\", \"gmtOffsetName\": \"UTC+05:00\"}, {\"tzName\": \"Moscow Daylight Time+1\", \"zoneName\": \"Asia/Atyrau\", \"gmtOffset\": 18000, \"abbreviation\": \"MSD+1\", \"gmtOffsetName\": \"UTC+05:00\"}, {\"tzName\": \"Oral Time\", \"zoneName\": \"Asia/Oral\", \"gmtOffset\": 18000, \"abbreviation\": \"ORAT\", \"gmtOffsetName\": \"UTC+05:00\"}, {\"tzName\": \"Qyzylorda Summer Time\", \"zoneName\": \"Asia/Qostanay\", \"gmtOffset\": 21600, \"abbreviation\": \"QYZST\", \"gmtOffsetName\": \"UTC+06:00\"}, {\"tzName\": \"Qyzylorda Summer Time\", \"zoneName\": \"Asia/Qyzylorda\", \"gmtOffset\": 18000, \"abbreviation\": \"QYZT\", \"gmtOffsetName\": \"UTC+05:00\"}]', '{\"br\": \"Cazaquistão\", \"cn\": \"哈萨克斯坦\", \"de\": \"Kasachstan\", \"es\": \"Kazajistán\", \"fa\": \"قزاقستان\", \"fr\": \"Kazakhstan\", \"hr\": \"Kazahstan\", \"it\": \"Kazakistan\", \"ja\": \"カザフスタン\", \"kr\": \"카자흐스탄\", \"nl\": \"Kazachstan\", \"pt\": \"Cazaquistão\"}', 48.00000000, 68.00000000, '??', 'U+1F1F0 U+1F1FF', 1, 'Q232', '2018-07-20 20:11:03', '2021-12-11 13:26:18'),
(113, 'Kenya', 'KEN', 'KE', '404', '254', 'Nairobi', 'KES', 'Kenyan shilling', 'KSh', '.ke', 'Kenya', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Africa/Nairobi\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Quênia\", \"cn\": \"肯尼亚\", \"de\": \"Kenia\", \"es\": \"Kenia\", \"fa\": \"کنیا\", \"fr\": \"Kenya\", \"hr\": \"Kenija\", \"it\": \"Kenya\", \"ja\": \"ケニア\", \"kr\": \"케냐\", \"nl\": \"Kenia\", \"pt\": \"Quénia\"}', 1.00000000, 38.00000000, '??', 'U+1F1F0 U+1F1EA', 1, 'Q114', '2018-07-20 20:11:03', '2021-12-11 13:26:23'),
(114, 'Kiribati', 'KIR', 'KI', '296', '686', 'Tarawa', 'AUD', 'Australian dollar', '$', '.ki', 'Kiribati', 'Oceania', 'Micronesia', '[{\"tzName\": \"Phoenix Island Time\", \"zoneName\": \"Pacific/Enderbury\", \"gmtOffset\": 46800, \"abbreviation\": \"PHOT\", \"gmtOffsetName\": \"UTC+13:00\"}, {\"tzName\": \"Line Islands Time\", \"zoneName\": \"Pacific/Kiritimati\", \"gmtOffset\": 50400, \"abbreviation\": \"LINT\", \"gmtOffsetName\": \"UTC+14:00\"}, {\"tzName\": \"Gilbert Island Time\", \"zoneName\": \"Pacific/Tarawa\", \"gmtOffset\": 43200, \"abbreviation\": \"GILT\", \"gmtOffsetName\": \"UTC+12:00\"}]', '{\"br\": \"Kiribati\", \"cn\": \"基里巴斯\", \"de\": \"Kiribati\", \"es\": \"Kiribati\", \"fa\": \"کیریباتی\", \"fr\": \"Kiribati\", \"hr\": \"Kiribati\", \"it\": \"Kiribati\", \"ja\": \"キリバス\", \"kr\": \"키리바시\", \"nl\": \"Kiribati\", \"pt\": \"Quiribáti\"}', 1.41666666, 173.00000000, '??', 'U+1F1F0 U+1F1EE', 1, 'Q710', '2018-07-20 20:11:03', '2021-12-11 13:26:30'),
(115, 'North Korea', 'PRK', 'KP', '408', '850', 'Pyongyang', 'KPW', 'North Korean Won', '₩', '.kp', '북한', 'Asia', 'Eastern Asia', '[{\"tzName\": \"Korea Standard Time\", \"zoneName\": \"Asia/Pyongyang\", \"gmtOffset\": 32400, \"abbreviation\": \"KST\", \"gmtOffsetName\": \"UTC+09:00\"}]', '{\"br\": \"Coreia do Norte\", \"cn\": \"朝鲜\", \"de\": \"Nordkorea\", \"es\": \"Corea del Norte\", \"fa\": \"کره جنوبی\", \"fr\": \"Corée du Nord\", \"hr\": \"Sjeverna Koreja\", \"it\": \"Corea del Nord\", \"ja\": \"朝鮮民主主義人民共和国\", \"kr\": \"조선민주주의인민공화국\", \"nl\": \"Noord-Korea\", \"pt\": \"Coreia do Norte\"}', 40.00000000, 127.00000000, '??', 'U+1F1F0 U+1F1F5', 1, 'Q423', '2018-07-20 20:11:03', '2021-12-11 13:35:28'),
(116, 'South Korea', 'KOR', 'KR', '410', '82', 'Seoul', 'KRW', 'Won', '₩', '.kr', '대한민국', 'Asia', 'Eastern Asia', '[{\"tzName\": \"Korea Standard Time\", \"zoneName\": \"Asia/Seoul\", \"gmtOffset\": 32400, \"abbreviation\": \"KST\", \"gmtOffsetName\": \"UTC+09:00\"}]', '{\"br\": \"Coreia do Sul\", \"cn\": \"韩国\", \"de\": \"Südkorea\", \"es\": \"Corea del Sur\", \"fa\": \"کره شمالی\", \"fr\": \"Corée du Sud\", \"hr\": \"Južna Koreja\", \"it\": \"Corea del Sud\", \"ja\": \"大韓民国\", \"kr\": \"대한민국\", \"nl\": \"Zuid-Korea\", \"pt\": \"Coreia do Sul\"}', 37.00000000, 127.50000000, '??', 'U+1F1F0 U+1F1F7', 1, 'Q884', '2018-07-20 20:11:03', '2021-12-11 13:42:11'),
(117, 'Kuwait', 'KWT', 'KW', '414', '965', 'Kuwait City', 'KWD', 'Kuwaiti dinar', 'ك.د', '.kw', 'الكويت', 'Asia', 'Western Asia', '[{\"tzName\": \"Arabia Standard Time\", \"zoneName\": \"Asia/Kuwait\", \"gmtOffset\": 10800, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Kuwait\", \"cn\": \"科威特\", \"de\": \"Kuwait\", \"es\": \"Kuwait\", \"fa\": \"کویت\", \"fr\": \"Koweït\", \"hr\": \"Kuvajt\", \"it\": \"Kuwait\", \"ja\": \"クウェート\", \"kr\": \"쿠웨이트\", \"nl\": \"Koeweit\", \"pt\": \"Kuwait\"}', 29.50000000, 45.75000000, '??', 'U+1F1F0 U+1F1FC', 1, 'Q817', '2018-07-20 20:11:03', '2021-12-11 13:26:44'),
(118, 'Kyrgyzstan', 'KGZ', 'KG', '417', '996', 'Bishkek', 'KGS', 'Kyrgyzstani som', 'лв', '.kg', 'Кыргызстан', 'Asia', 'Central Asia', '[{\"tzName\": \"Kyrgyzstan Time\", \"zoneName\": \"Asia/Bishkek\", \"gmtOffset\": 21600, \"abbreviation\": \"KGT\", \"gmtOffsetName\": \"UTC+06:00\"}]', '{\"br\": \"Quirguistão\", \"cn\": \"吉尔吉斯斯坦\", \"de\": \"Kirgisistan\", \"es\": \"Kirguizistán\", \"fa\": \"قرقیزستان\", \"fr\": \"Kirghizistan\", \"hr\": \"Kirgistan\", \"it\": \"Kirghizistan\", \"ja\": \"キルギス\", \"kr\": \"키르기스스탄\", \"nl\": \"Kirgizië\", \"pt\": \"Quirguizistão\"}', 41.00000000, 75.00000000, '??', 'U+1F1F0 U+1F1EC', 1, 'Q813', '2018-07-20 20:11:03', '2021-12-11 13:26:49'),
(119, 'Laos', 'LAO', 'LA', '418', '856', 'Vientiane', 'LAK', 'Lao kip', '₭', '.la', 'ສປປລາວ', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Indochina Time\", \"zoneName\": \"Asia/Vientiane\", \"gmtOffset\": 25200, \"abbreviation\": \"ICT\", \"gmtOffsetName\": \"UTC+07:00\"}]', '{\"br\": \"Laos\", \"cn\": \"寮人民民主共和国\", \"de\": \"Laos\", \"es\": \"Laos\", \"fa\": \"لائوس\", \"fr\": \"Laos\", \"hr\": \"Laos\", \"it\": \"Laos\", \"ja\": \"ラオス人民民主共和国\", \"kr\": \"라오스\", \"nl\": \"Laos\", \"pt\": \"Laos\"}', 18.00000000, 105.00000000, '??', 'U+1F1F1 U+1F1E6', 1, 'Q819', '2018-07-20 20:11:03', '2021-12-11 13:26:58'),
(120, 'Latvia', 'LVA', 'LV', '428', '371', 'Riga', 'EUR', 'Euro', '€', '.lv', 'Latvija', 'Europe', 'Northern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Riga\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Letônia\", \"cn\": \"拉脱维亚\", \"de\": \"Lettland\", \"es\": \"Letonia\", \"fa\": \"لتونی\", \"fr\": \"Lettonie\", \"hr\": \"Latvija\", \"it\": \"Lettonia\", \"ja\": \"ラトビア\", \"kr\": \"라트비아\", \"nl\": \"Letland\", \"pt\": \"Letónia\"}', 57.00000000, 25.00000000, '??', 'U+1F1F1 U+1F1FB', 1, 'Q211', '2018-07-20 20:11:03', '2021-12-11 13:27:04'),
(121, 'Lebanon', 'LBN', 'LB', '422', '961', 'Beirut', 'LBP', 'Lebanese pound', '£', '.lb', 'لبنان', 'Asia', 'Western Asia', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Asia/Beirut\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Líbano\", \"cn\": \"黎巴嫩\", \"de\": \"Libanon\", \"es\": \"Líbano\", \"fa\": \"لبنان\", \"fr\": \"Liban\", \"hr\": \"Libanon\", \"it\": \"Libano\", \"ja\": \"レバノン\", \"kr\": \"레바논\", \"nl\": \"Libanon\", \"pt\": \"Líbano\"}', 33.83333333, 35.83333333, '??', 'U+1F1F1 U+1F1E7', 1, 'Q822', '2018-07-20 20:11:03', '2021-12-11 13:27:10'),
(122, 'Lesotho', 'LSO', 'LS', '426', '266', 'Maseru', 'LSL', 'Lesotho loti', 'L', '.ls', 'Lesotho', 'Africa', 'Southern Africa', '[{\"tzName\": \"South African Standard Time\", \"zoneName\": \"Africa/Maseru\", \"gmtOffset\": 7200, \"abbreviation\": \"SAST\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Lesoto\", \"cn\": \"莱索托\", \"de\": \"Lesotho\", \"es\": \"Lesotho\", \"fa\": \"لسوتو\", \"fr\": \"Lesotho\", \"hr\": \"Lesoto\", \"it\": \"Lesotho\", \"ja\": \"レソト\", \"kr\": \"레소토\", \"nl\": \"Lesotho\", \"pt\": \"Lesoto\"}', -29.50000000, 28.50000000, '??', 'U+1F1F1 U+1F1F8', 1, 'Q1013', '2018-07-20 20:11:03', '2021-12-11 13:27:27'),
(123, 'Liberia', 'LBR', 'LR', '430', '231', 'Monrovia', 'LRD', 'Liberian dollar', '$', '.lr', 'Liberia', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Monrovia\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Libéria\", \"cn\": \"利比里亚\", \"de\": \"Liberia\", \"es\": \"Liberia\", \"fa\": \"لیبریا\", \"fr\": \"Liberia\", \"hr\": \"Liberija\", \"it\": \"Liberia\", \"ja\": \"リベリア\", \"kr\": \"라이베리아\", \"nl\": \"Liberia\", \"pt\": \"Libéria\"}', 6.50000000, -9.50000000, '??', 'U+1F1F1 U+1F1F7', 1, 'Q1014', '2018-07-20 20:11:03', '2021-12-11 13:27:33');
INSERT INTO `countries` (`id`, `name`, `iso3`, `iso2`, `numeric_code`, `phonecode`, `capital`, `currency`, `currency_name`, `currency_symbol`, `tld`, `native`, `region`, `subregion`, `timezones`, `translations`, `latitude`, `longitude`, `emoji`, `emojiU`, `flag`, `wikiDataId`, `created_at`, `updated_at`) VALUES
(124, 'Libya', 'LBY', 'LY', '434', '218', 'Tripolis', 'LYD', 'Libyan dinar', 'د.ل', '.ly', '‏ليبيا', 'Africa', 'Northern Africa', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Africa/Tripoli\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Líbia\", \"cn\": \"利比亚\", \"de\": \"Libyen\", \"es\": \"Libia\", \"fa\": \"لیبی\", \"fr\": \"Libye\", \"hr\": \"Libija\", \"it\": \"Libia\", \"ja\": \"リビア\", \"kr\": \"리비아\", \"nl\": \"Libië\", \"pt\": \"Líbia\"}', 25.00000000, 17.00000000, '??', 'U+1F1F1 U+1F1FE', 1, 'Q1016', '2018-07-20 20:11:03', '2021-12-11 13:27:38'),
(125, 'Liechtenstein', 'LIE', 'LI', '438', '423', 'Vaduz', 'CHF', 'Swiss franc', 'CHf', '.li', 'Liechtenstein', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Vaduz\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Liechtenstein\", \"cn\": \"列支敦士登\", \"de\": \"Liechtenstein\", \"es\": \"Liechtenstein\", \"fa\": \"لیختن‌اشتاین\", \"fr\": \"Liechtenstein\", \"hr\": \"Lihtenštajn\", \"it\": \"Liechtenstein\", \"ja\": \"リヒテンシュタイン\", \"kr\": \"리히텐슈타인\", \"nl\": \"Liechtenstein\", \"pt\": \"Listenstaine\"}', 47.26666666, 9.53333333, '??', 'U+1F1F1 U+1F1EE', 1, 'Q347', '2018-07-20 20:11:03', '2021-12-11 13:27:47'),
(126, 'Lithuania', 'LTU', 'LT', '440', '370', 'Vilnius', 'EUR', 'Euro', '€', '.lt', 'Lietuva', 'Europe', 'Northern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Vilnius\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Lituânia\", \"cn\": \"立陶宛\", \"de\": \"Litauen\", \"es\": \"Lituania\", \"fa\": \"لیتوانی\", \"fr\": \"Lituanie\", \"hr\": \"Litva\", \"it\": \"Lituania\", \"ja\": \"リトアニア\", \"kr\": \"리투아니아\", \"nl\": \"Litouwen\", \"pt\": \"Lituânia\"}', 56.00000000, 24.00000000, '??', 'U+1F1F1 U+1F1F9', 1, 'Q37', '2018-07-20 20:11:03', '2021-12-11 13:28:00'),
(127, 'Luxembourg', 'LUX', 'LU', '442', '352', 'Luxembourg', 'EUR', 'Euro', '€', '.lu', 'Luxembourg', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Luxembourg\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Luxemburgo\", \"cn\": \"卢森堡\", \"de\": \"Luxemburg\", \"es\": \"Luxemburgo\", \"fa\": \"لوکزامبورگ\", \"fr\": \"Luxembourg\", \"hr\": \"Luksemburg\", \"it\": \"Lussemburgo\", \"ja\": \"ルクセンブルク\", \"kr\": \"룩셈부르크\", \"nl\": \"Luxemburg\", \"pt\": \"Luxemburgo\"}', 49.75000000, 6.16666666, '??', 'U+1F1F1 U+1F1FA', 1, 'Q32', '2018-07-20 20:11:03', '2021-12-11 13:28:06'),
(128, 'Macau S.A.R.', 'MAC', 'MO', '446', '853', 'Macao', 'MOP', 'Macanese pataca', '$', '.mo', '澳門', 'Asia', 'Eastern Asia', '[{\"tzName\": \"China Standard Time\", \"zoneName\": \"Asia/Macau\", \"gmtOffset\": 28800, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC+08:00\"}]', '{\"br\": \"Macau\", \"cn\": \"中国澳门\", \"de\": \"Macao\", \"es\": \"Macao\", \"fa\": \"مکائو\", \"fr\": \"Macao\", \"hr\": \"Makao\", \"it\": \"Macao\", \"ja\": \"マカオ\", \"kr\": \"마카오\", \"nl\": \"Macao\", \"pt\": \"Macau\"}', 22.16666666, 113.55000000, '??', 'U+1F1F2 U+1F1F4', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:28:15'),
(129, 'Macedonia', 'MKD', 'MK', '807', '389', 'Skopje', 'MKD', 'Denar', 'ден', '.mk', 'Северна Македонија', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Skopje\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Macedônia\", \"cn\": \"马其顿\", \"de\": \"Mazedonien\", \"es\": \"Macedonia\", \"fa\": \"\", \"fr\": \"Macédoine\", \"hr\": \"Makedonija\", \"it\": \"Macedonia\", \"ja\": \"マケドニア旧ユーゴスラビア共和国\", \"kr\": \"마케도니아\", \"nl\": \"Macedonië\", \"pt\": \"Macedónia\"}', 41.83333333, 22.00000000, '??', 'U+1F1F2 U+1F1F0', 1, 'Q221', '2018-07-20 20:11:03', '2021-12-11 13:28:42'),
(130, 'Madagascar', 'MDG', 'MG', '450', '261', 'Antananarivo', 'MGA', 'Malagasy ariary', 'Ar', '.mg', 'Madagasikara', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Indian/Antananarivo\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Madagascar\", \"cn\": \"马达加斯加\", \"de\": \"Madagaskar\", \"es\": \"Madagascar\", \"fa\": \"ماداگاسکار\", \"fr\": \"Madagascar\", \"hr\": \"Madagaskar\", \"it\": \"Madagascar\", \"ja\": \"マダガスカル\", \"kr\": \"마다가스카르\", \"nl\": \"Madagaskar\", \"pt\": \"Madagáscar\"}', -20.00000000, 47.00000000, '??', 'U+1F1F2 U+1F1EC', 1, 'Q1019', '2018-07-20 20:11:03', '2021-12-11 13:28:52'),
(131, 'Malawi', 'MWI', 'MW', '454', '265', 'Lilongwe', 'MWK', 'Malawian kwacha', 'MK', '.mw', 'Malawi', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Central Africa Time\", \"zoneName\": \"Africa/Blantyre\", \"gmtOffset\": 7200, \"abbreviation\": \"CAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Malawi\", \"cn\": \"马拉维\", \"de\": \"Malawi\", \"es\": \"Malawi\", \"fa\": \"مالاوی\", \"fr\": \"Malawi\", \"hr\": \"Malavi\", \"it\": \"Malawi\", \"ja\": \"マラウイ\", \"kr\": \"말라위\", \"nl\": \"Malawi\", \"pt\": \"Malávi\"}', -13.50000000, 34.00000000, '??', 'U+1F1F2 U+1F1FC', 1, 'Q1020', '2018-07-20 20:11:03', '2021-12-11 13:29:01'),
(132, 'Malaysia', 'MYS', 'MY', '458', '60', 'Kuala Lumpur', 'MYR', 'Malaysian ringgit', 'RM', '.my', 'Malaysia', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Malaysia Time\", \"zoneName\": \"Asia/Kuala_Lumpur\", \"gmtOffset\": 28800, \"abbreviation\": \"MYT\", \"gmtOffsetName\": \"UTC+08:00\"}, {\"tzName\": \"Malaysia Time\", \"zoneName\": \"Asia/Kuching\", \"gmtOffset\": 28800, \"abbreviation\": \"MYT\", \"gmtOffsetName\": \"UTC+08:00\"}]', '{\"br\": \"Malásia\", \"cn\": \"马来西亚\", \"de\": \"Malaysia\", \"es\": \"Malasia\", \"fa\": \"مالزی\", \"fr\": \"Malaisie\", \"hr\": \"Malezija\", \"it\": \"Malesia\", \"ja\": \"マレーシア\", \"kr\": \"말레이시아\", \"nl\": \"Maleisië\", \"pt\": \"Malásia\"}', 2.50000000, 112.50000000, '??', 'U+1F1F2 U+1F1FE', 1, 'Q833', '2018-07-20 20:11:03', '2021-12-11 13:29:08'),
(133, 'Maldives', 'MDV', 'MV', '462', '960', 'Male', 'MVR', 'Maldivian rufiyaa', 'Rf', '.mv', 'Maldives', 'Asia', 'Southern Asia', '[{\"tzName\": \"Maldives Time\", \"zoneName\": \"Indian/Maldives\", \"gmtOffset\": 18000, \"abbreviation\": \"MVT\", \"gmtOffsetName\": \"UTC+05:00\"}]', '{\"br\": \"Maldivas\", \"cn\": \"马尔代夫\", \"de\": \"Malediven\", \"es\": \"Maldivas\", \"fa\": \"مالدیو\", \"fr\": \"Maldives\", \"hr\": \"Maldivi\", \"it\": \"Maldive\", \"ja\": \"モルディブ\", \"kr\": \"몰디브\", \"nl\": \"Maldiven\", \"pt\": \"Maldivas\"}', 3.25000000, 73.00000000, '??', 'U+1F1F2 U+1F1FB', 1, 'Q826', '2018-07-20 20:11:03', '2021-12-11 13:29:15'),
(134, 'Mali', 'MLI', 'ML', '466', '223', 'Bamako', 'XOF', 'West African CFA franc', 'CFA', '.ml', 'Mali', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Bamako\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Mali\", \"cn\": \"马里\", \"de\": \"Mali\", \"es\": \"Mali\", \"fa\": \"مالی\", \"fr\": \"Mali\", \"hr\": \"Mali\", \"it\": \"Mali\", \"ja\": \"マリ\", \"kr\": \"말리\", \"nl\": \"Mali\", \"pt\": \"Mali\"}', 17.00000000, -4.00000000, '??', 'U+1F1F2 U+1F1F1', 1, 'Q912', '2018-07-20 20:11:03', '2021-12-11 13:29:20'),
(135, 'Malta', 'MLT', 'MT', '470', '356', 'Valletta', 'EUR', 'Euro', '€', '.mt', 'Malta', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Malta\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Malta\", \"cn\": \"马耳他\", \"de\": \"Malta\", \"es\": \"Malta\", \"fa\": \"مالت\", \"fr\": \"Malte\", \"hr\": \"Malta\", \"it\": \"Malta\", \"ja\": \"マルタ\", \"kr\": \"몰타\", \"nl\": \"Malta\", \"pt\": \"Malta\"}', 35.83333333, 14.58333333, '??', 'U+1F1F2 U+1F1F9', 1, 'Q233', '2018-07-20 20:11:03', '2021-12-11 13:29:26'),
(136, 'Man (Isle of)', 'IMN', 'IM', '833', '+44-1624', 'Douglas, Isle of Man', 'GBP', 'British pound', '£', '.im', 'Isle of Man', 'Europe', 'Northern Europe', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Europe/Isle_of_Man\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Ilha de Man\", \"cn\": \"马恩岛\", \"de\": \"Insel Man\", \"es\": \"Isla de Man\", \"fa\": \"جزیره من\", \"fr\": \"Île de Man\", \"hr\": \"Otok Man\", \"it\": \"Isola di Man\", \"ja\": \"マン島\", \"kr\": \"맨 섬\", \"nl\": \"Isle of Man\", \"pt\": \"Ilha de Man\"}', 54.25000000, -4.50000000, '??', 'U+1F1EE U+1F1F2', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:29:43'),
(137, 'Marshall Islands', 'MHL', 'MH', '584', '692', 'Majuro', 'USD', 'United States dollar', '$', '.mh', 'M̧ajeļ', 'Oceania', 'Micronesia', '[{\"tzName\": \"Marshall Islands Time\", \"zoneName\": \"Pacific/Kwajalein\", \"gmtOffset\": 43200, \"abbreviation\": \"MHT\", \"gmtOffsetName\": \"UTC+12:00\"}, {\"tzName\": \"Marshall Islands Time\", \"zoneName\": \"Pacific/Majuro\", \"gmtOffset\": 43200, \"abbreviation\": \"MHT\", \"gmtOffsetName\": \"UTC+12:00\"}]', '{\"br\": \"Ilhas Marshall\", \"cn\": \"马绍尔群岛\", \"de\": \"Marshallinseln\", \"es\": \"Islas Marshall\", \"fa\": \"جزایر مارشال\", \"fr\": \"Îles Marshall\", \"hr\": \"Maršalovi Otoci\", \"it\": \"Isole Marshall\", \"ja\": \"マーシャル諸島\", \"kr\": \"마셜 제도\", \"nl\": \"Marshalleilanden\", \"pt\": \"Ilhas Marshall\"}', 9.00000000, 168.00000000, '??', 'U+1F1F2 U+1F1ED', 1, 'Q709', '2018-07-20 20:11:03', '2021-12-11 13:30:32'),
(138, 'Martinique', 'MTQ', 'MQ', '474', '596', 'Fort-de-France', 'EUR', 'Euro', '€', '.mq', 'Martinique', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Martinique\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Martinica\", \"cn\": \"马提尼克岛\", \"de\": \"Martinique\", \"es\": \"Martinica\", \"fa\": \"مونتسرات\", \"fr\": \"Martinique\", \"hr\": \"Martinique\", \"it\": \"Martinica\", \"ja\": \"マルティニーク\", \"kr\": \"마르티니크\", \"nl\": \"Martinique\", \"pt\": \"Martinica\"}', 14.66666700, -61.00000000, '??', 'U+1F1F2 U+1F1F6', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:30:44'),
(139, 'Mauritania', 'MRT', 'MR', '478', '222', 'Nouakchott', 'MRO', 'Mauritanian ouguiya', 'MRU', '.mr', 'موريتانيا', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Nouakchott\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Mauritânia\", \"cn\": \"毛里塔尼亚\", \"de\": \"Mauretanien\", \"es\": \"Mauritania\", \"fa\": \"موریتانی\", \"fr\": \"Mauritanie\", \"hr\": \"Mauritanija\", \"it\": \"Mauritania\", \"ja\": \"モーリタニア\", \"kr\": \"모리타니\", \"nl\": \"Mauritanië\", \"pt\": \"Mauritânia\"}', 20.00000000, -12.00000000, '??', 'U+1F1F2 U+1F1F7', 1, 'Q1025', '2018-07-20 20:11:03', '2021-12-11 13:31:03'),
(140, 'Mauritius', 'MUS', 'MU', '480', '230', 'Port Louis', 'MUR', 'Mauritian rupee', '₨', '.mu', 'Maurice', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Mauritius Time\", \"zoneName\": \"Indian/Mauritius\", \"gmtOffset\": 14400, \"abbreviation\": \"MUT\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Maurício\", \"cn\": \"毛里求斯\", \"de\": \"Mauritius\", \"es\": \"Mauricio\", \"fa\": \"موریس\", \"fr\": \"Île Maurice\", \"hr\": \"Mauricijus\", \"it\": \"Mauritius\", \"ja\": \"モーリシャス\", \"kr\": \"모리셔스\", \"nl\": \"Mauritius\", \"pt\": \"Maurícia\"}', -20.28333333, 57.55000000, '??', 'U+1F1F2 U+1F1FA', 1, 'Q1027', '2018-07-20 20:11:03', '2021-12-11 13:31:10'),
(141, 'Mayotte', 'MYT', 'YT', '175', '262', 'Mamoudzou', 'EUR', 'Euro', '€', '.yt', 'Mayotte', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Indian/Mayotte\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Mayotte\", \"cn\": \"马约特\", \"de\": \"Mayotte\", \"es\": \"Mayotte\", \"fa\": \"مایوت\", \"fr\": \"Mayotte\", \"hr\": \"Mayotte\", \"it\": \"Mayotte\", \"ja\": \"マヨット\", \"kr\": \"마요트\", \"nl\": \"Mayotte\", \"pt\": \"Mayotte\"}', -12.83333333, 45.16666666, '??', 'U+1F1FE U+1F1F9', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:31:15'),
(142, 'Mexico', 'MEX', 'MX', '484', '52', 'Ciudad de México', 'MXN', 'Mexican peso', '$', '.mx', 'México', 'Americas', 'Central America', '[{\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Bahia_Banderas\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Cancun\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Chihuahua\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Hermosillo\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Matamoros\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Mazatlan\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Merida\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Mexico_City\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Monterrey\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Ojinaga\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Pacific Standard Time (North America\", \"zoneName\": \"America/Tijuana\", \"gmtOffset\": -28800, \"abbreviation\": \"PST\", \"gmtOffsetName\": \"UTC-08:00\"}]', '{\"br\": \"México\", \"cn\": \"墨西哥\", \"de\": \"Mexiko\", \"es\": \"México\", \"fa\": \"مکزیک\", \"fr\": \"Mexique\", \"hr\": \"Meksiko\", \"it\": \"Messico\", \"ja\": \"メキシコ\", \"kr\": \"멕시코\", \"nl\": \"Mexico\", \"pt\": \"México\"}', 23.00000000, -102.00000000, '??', 'U+1F1F2 U+1F1FD', 1, 'Q96', '2018-07-20 20:11:03', '2021-12-11 13:31:23'),
(143, 'Micronesia', 'FSM', 'FM', '583', '691', 'Palikir', 'USD', 'United States dollar', '$', '.fm', 'Micronesia', 'Oceania', 'Micronesia', '[{\"tzName\": \"Chuuk Time\", \"zoneName\": \"Pacific/Chuuk\", \"gmtOffset\": 36000, \"abbreviation\": \"CHUT\", \"gmtOffsetName\": \"UTC+10:00\"}, {\"tzName\": \"Kosrae Time\", \"zoneName\": \"Pacific/Kosrae\", \"gmtOffset\": 39600, \"abbreviation\": \"KOST\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Pohnpei Standard Time\", \"zoneName\": \"Pacific/Pohnpei\", \"gmtOffset\": 39600, \"abbreviation\": \"PONT\", \"gmtOffsetName\": \"UTC+11:00\"}]', '{\"br\": \"Micronésia\", \"cn\": \"密克罗尼西亚\", \"de\": \"Mikronesien\", \"es\": \"Micronesia\", \"fa\": \"ایالات فدرال میکرونزی\", \"fr\": \"Micronésie\", \"hr\": \"Mikronezija\", \"it\": \"Micronesia\", \"ja\": \"ミクロネシア連邦\", \"kr\": \"미크로네시아 연방\", \"nl\": \"Micronesië\", \"pt\": \"Micronésia\"}', 6.91666666, 158.25000000, '??', 'U+1F1EB U+1F1F2', 1, 'Q702', '2018-07-20 20:11:03', '2021-12-11 13:31:30'),
(144, 'Moldova', 'MDA', 'MD', '498', '373', 'Chisinau', 'MDL', 'Moldovan leu', 'L', '.md', 'Moldova', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Chisinau\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Moldávia\", \"cn\": \"摩尔多瓦\", \"de\": \"Moldawie\", \"es\": \"Moldavia\", \"fa\": \"مولداوی\", \"fr\": \"Moldavie\", \"hr\": \"Moldova\", \"it\": \"Moldavia\", \"ja\": \"モルドバ共和国\", \"kr\": \"몰도바\", \"nl\": \"Moldavië\", \"pt\": \"Moldávia\"}', 47.00000000, 29.00000000, '??', 'U+1F1F2 U+1F1E9', 1, 'Q217', '2018-07-20 20:11:03', '2021-12-11 13:31:39'),
(145, 'Monaco', 'MCO', 'MC', '492', '377', 'Monaco', 'EUR', 'Euro', '€', '.mc', 'Monaco', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Monaco\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Mônaco\", \"cn\": \"摩纳哥\", \"de\": \"Monaco\", \"es\": \"Mónaco\", \"fa\": \"موناکو\", \"fr\": \"Monaco\", \"hr\": \"Monako\", \"it\": \"Principato di Monaco\", \"ja\": \"モナコ\", \"kr\": \"모나코\", \"nl\": \"Monaco\", \"pt\": \"Mónaco\"}', 43.73333333, 7.40000000, '??', 'U+1F1F2 U+1F1E8', 1, 'Q235', '2018-07-20 20:11:03', '2021-12-11 13:31:44'),
(146, 'Mongolia', 'MNG', 'MN', '496', '976', 'Ulan Bator', 'MNT', 'Mongolian tögrög', '₮', '.mn', 'Монгол улс', 'Asia', 'Eastern Asia', '[{\"tzName\": \"Choibalsan Standard Time\", \"zoneName\": \"Asia/Choibalsan\", \"gmtOffset\": 28800, \"abbreviation\": \"CHOT\", \"gmtOffsetName\": \"UTC+08:00\"}, {\"tzName\": \"Hovd Time\", \"zoneName\": \"Asia/Hovd\", \"gmtOffset\": 25200, \"abbreviation\": \"HOVT\", \"gmtOffsetName\": \"UTC+07:00\"}, {\"tzName\": \"Ulaanbaatar Standard Time\", \"zoneName\": \"Asia/Ulaanbaatar\", \"gmtOffset\": 28800, \"abbreviation\": \"ULAT\", \"gmtOffsetName\": \"UTC+08:00\"}]', '{\"br\": \"Mongólia\", \"cn\": \"蒙古\", \"de\": \"Mongolei\", \"es\": \"Mongolia\", \"fa\": \"مغولستان\", \"fr\": \"Mongolie\", \"hr\": \"Mongolija\", \"it\": \"Mongolia\", \"ja\": \"モンゴル\", \"kr\": \"몽골\", \"nl\": \"Mongolië\", \"pt\": \"Mongólia\"}', 46.00000000, 105.00000000, '??', 'U+1F1F2 U+1F1F3', 1, 'Q711', '2018-07-20 20:11:03', '2021-12-11 13:32:45'),
(147, 'Montenegro', 'MNE', 'ME', '499', '382', 'Podgorica', 'EUR', 'Euro', '€', '.me', 'Црна Гора', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Podgorica\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Montenegro\", \"cn\": \"黑山\", \"de\": \"Montenegro\", \"es\": \"Montenegro\", \"fa\": \"مونته‌نگرو\", \"fr\": \"Monténégro\", \"hr\": \"Crna Gora\", \"it\": \"Montenegro\", \"ja\": \"モンテネグロ\", \"kr\": \"몬테네그로\", \"nl\": \"Montenegro\", \"pt\": \"Montenegro\"}', 42.50000000, 19.30000000, '??', 'U+1F1F2 U+1F1EA', 1, 'Q236', '2018-07-20 20:11:03', '2021-12-11 13:31:46'),
(148, 'Montserrat', 'MSR', 'MS', '500', '+1-664', 'Plymouth', 'XCD', 'Eastern Caribbean dollar', '$', '.ms', 'Montserrat', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Montserrat\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Montserrat\", \"cn\": \"蒙特塞拉特\", \"de\": \"Montserrat\", \"es\": \"Montserrat\", \"fa\": \"مایوت\", \"fr\": \"Montserrat\", \"hr\": \"Montserrat\", \"it\": \"Montserrat\", \"ja\": \"モントセラト\", \"kr\": \"몬트세랫\", \"nl\": \"Montserrat\", \"pt\": \"Monserrate\"}', 16.75000000, -62.20000000, '??', 'U+1F1F2 U+1F1F8', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:32:56'),
(149, 'Morocco', 'MAR', 'MA', '504', '212', 'Rabat', 'MAD', 'Moroccan dirham', 'DH', '.ma', 'المغرب', 'Africa', 'Northern Africa', '[{\"tzName\": \"Western European Summer Time\", \"zoneName\": \"Africa/Casablanca\", \"gmtOffset\": 3600, \"abbreviation\": \"WEST\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Marrocos\", \"cn\": \"摩洛哥\", \"de\": \"Marokko\", \"es\": \"Marruecos\", \"fa\": \"مراکش\", \"fr\": \"Maroc\", \"hr\": \"Maroko\", \"it\": \"Marocco\", \"ja\": \"モロッコ\", \"kr\": \"모로코\", \"nl\": \"Marokko\", \"pt\": \"Marrocos\"}', 32.00000000, -5.00000000, '??', 'U+1F1F2 U+1F1E6', 1, 'Q1028', '2018-07-20 20:11:03', '2021-12-11 13:33:08'),
(150, 'Mozambique', 'MOZ', 'MZ', '508', '258', 'Maputo', 'MZN', 'Mozambican metical', 'MT', '.mz', 'Moçambique', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Central Africa Time\", \"zoneName\": \"Africa/Maputo\", \"gmtOffset\": 7200, \"abbreviation\": \"CAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Moçambique\", \"cn\": \"莫桑比克\", \"de\": \"Mosambik\", \"es\": \"Mozambique\", \"fa\": \"موزامبیک\", \"fr\": \"Mozambique\", \"hr\": \"Mozambik\", \"it\": \"Mozambico\", \"ja\": \"モザンビーク\", \"kr\": \"모잠비크\", \"nl\": \"Mozambique\", \"pt\": \"Moçambique\"}', -18.25000000, 35.00000000, '??', 'U+1F1F2 U+1F1FF', 1, 'Q1029', '2018-07-20 20:11:03', '2021-12-11 13:33:19'),
(151, 'Myanmar', 'MMR', 'MM', '104', '95', 'Nay Pyi Taw', 'MMK', 'Burmese kyat', 'K', '.mm', 'မြန်မာ', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Myanmar Standard Time\", \"zoneName\": \"Asia/Yangon\", \"gmtOffset\": 23400, \"abbreviation\": \"MMT\", \"gmtOffsetName\": \"UTC+06:30\"}]', '{\"br\": \"Myanmar\", \"cn\": \"缅甸\", \"de\": \"Myanmar\", \"es\": \"Myanmar\", \"fa\": \"میانمار\", \"fr\": \"Myanmar\", \"hr\": \"Mijanmar\", \"it\": \"Birmania\", \"ja\": \"ミャンマー\", \"kr\": \"미얀마\", \"nl\": \"Myanmar\", \"pt\": \"Myanmar\"}', 22.00000000, 98.00000000, '??', 'U+1F1F2 U+1F1F2', 1, 'Q836', '2018-07-20 20:11:03', '2021-12-11 13:33:25'),
(152, 'Namibia', 'NAM', 'NA', '516', '264', 'Windhoek', 'NAD', 'Namibian dollar', '$', '.na', 'Namibia', 'Africa', 'Southern Africa', '[{\"tzName\": \"West Africa Summer Time\", \"zoneName\": \"Africa/Windhoek\", \"gmtOffset\": 7200, \"abbreviation\": \"WAST\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Namíbia\", \"cn\": \"纳米比亚\", \"de\": \"Namibia\", \"es\": \"Namibia\", \"fa\": \"نامیبیا\", \"fr\": \"Namibie\", \"hr\": \"Namibija\", \"it\": \"Namibia\", \"ja\": \"ナミビア\", \"kr\": \"나미비아\", \"nl\": \"Namibië\", \"pt\": \"Namíbia\"}', -22.00000000, 17.00000000, '??', 'U+1F1F3 U+1F1E6', 1, 'Q1030', '2018-07-20 20:11:03', '2021-12-11 13:33:32'),
(153, 'Nauru', 'NRU', 'NR', '520', '674', 'Yaren', 'AUD', 'Australian dollar', '$', '.nr', 'Nauru', 'Oceania', 'Micronesia', '[{\"tzName\": \"Nauru Time\", \"zoneName\": \"Pacific/Nauru\", \"gmtOffset\": 43200, \"abbreviation\": \"NRT\", \"gmtOffsetName\": \"UTC+12:00\"}]', '{\"br\": \"Nauru\", \"cn\": \"瑙鲁\", \"de\": \"Nauru\", \"es\": \"Nauru\", \"fa\": \"نائورو\", \"fr\": \"Nauru\", \"hr\": \"Nauru\", \"it\": \"Nauru\", \"ja\": \"ナウル\", \"kr\": \"나우루\", \"nl\": \"Nauru\", \"pt\": \"Nauru\"}', -0.53333333, 166.91666666, '??', 'U+1F1F3 U+1F1F7', 1, 'Q697', '2018-07-20 20:11:03', '2021-12-11 13:33:37'),
(154, 'Nepal', 'NPL', 'NP', '524', '977', 'Kathmandu', 'NPR', 'Nepalese rupee', '₨', '.np', 'नपल', 'Asia', 'Southern Asia', '[{\"tzName\": \"Nepal Time\", \"zoneName\": \"Asia/Kathmandu\", \"gmtOffset\": 20700, \"abbreviation\": \"NPT\", \"gmtOffsetName\": \"UTC+05:45\"}]', '{\"br\": \"Nepal\", \"cn\": \"尼泊尔\", \"de\": \"Népal\", \"es\": \"Nepal\", \"fa\": \"نپال\", \"fr\": \"Népal\", \"hr\": \"Nepal\", \"it\": \"Nepal\", \"ja\": \"ネパール\", \"kr\": \"네팔\", \"nl\": \"Nepal\", \"pt\": \"Nepal\"}', 28.00000000, 84.00000000, '??', 'U+1F1F3 U+1F1F5', 1, 'Q837', '2018-07-20 20:11:03', '2021-12-11 13:33:41'),
(155, 'Bonaire, Sint Eustatius and Saba', 'BES', 'BQ', '535', '599', 'Kralendijk', 'USD', 'United States dollar', '$', '.an', 'Caribisch Nederland', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Anguilla\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Bonaire\", \"cn\": \"博内尔岛、圣尤斯特歇斯和萨巴岛\", \"de\": \"Bonaire, Sint Eustatius und Saba\", \"fa\": \"بونیر\", \"fr\": \"Bonaire, Saint-Eustache et Saba\", \"it\": \"Bonaire, Saint-Eustache e Saba\", \"kr\": \"보네르 섬\", \"pt\": \"Bonaire\"}', 12.15000000, -68.26666700, '??', 'U+1F1E7 U+1F1F6', 1, 'Q27561', '2018-07-20 20:11:03', '2021-12-11 12:58:02'),
(156, 'Netherlands', 'NLD', 'NL', '528', '31', 'Amsterdam', 'EUR', 'Euro', '€', '.nl', 'Nederland', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Amsterdam\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Holanda\", \"cn\": \"荷兰\", \"de\": \"Niederlande\", \"es\": \"Países Bajos\", \"fa\": \"پادشاهی هلند\", \"fr\": \"Pays-Bas\", \"hr\": \"Nizozemska\", \"it\": \"Paesi Bassi\", \"ja\": \"オランダ\", \"kr\": \"네덜란드 \", \"nl\": \"Nederland\", \"pt\": \"Países Baixos\"}', 52.50000000, 5.75000000, '??', 'U+1F1F3 U+1F1F1', 1, 'Q55', '2018-07-20 20:11:03', '2021-12-11 13:31:52'),
(157, 'New Caledonia', 'NCL', 'NC', '540', '687', 'Noumea', 'XPF', 'CFP franc', '₣', '.nc', 'Nouvelle-Calédonie', 'Oceania', 'Melanesia', '[{\"tzName\": \"New Caledonia Time\", \"zoneName\": \"Pacific/Noumea\", \"gmtOffset\": 39600, \"abbreviation\": \"NCT\", \"gmtOffsetName\": \"UTC+11:00\"}]', '{\"br\": \"Nova Caledônia\", \"cn\": \"新喀里多尼亚\", \"de\": \"Neukaledonien\", \"es\": \"Nueva Caledonia\", \"fa\": \"کالدونیای جدید\", \"fr\": \"Nouvelle-Calédonie\", \"hr\": \"Nova Kaledonija\", \"it\": \"Nuova Caledonia\", \"ja\": \"ニューカレドニア\", \"kr\": \"누벨칼레도니\", \"nl\": \"Nieuw-Caledonië\", \"pt\": \"Nova Caledónia\"}', -21.50000000, 165.50000000, '??', 'U+1F1F3 U+1F1E8', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:34:11'),
(158, 'New Zealand', 'NZL', 'NZ', '554', '64', 'Wellington', 'NZD', 'New Zealand dollar', '$', '.nz', 'New Zealand', 'Oceania', 'Australia and New Zealand', '[{\"tzName\": \"New Zealand Daylight Time\", \"zoneName\": \"Pacific/Auckland\", \"gmtOffset\": 46800, \"abbreviation\": \"NZDT\", \"gmtOffsetName\": \"UTC+13:00\"}, {\"tzName\": \"Chatham Standard Time\", \"zoneName\": \"Pacific/Chatham\", \"gmtOffset\": 49500, \"abbreviation\": \"CHAST\", \"gmtOffsetName\": \"UTC+13:45\"}]', '{\"br\": \"Nova Zelândia\", \"cn\": \"新西兰\", \"de\": \"Neuseeland\", \"es\": \"Nueva Zelanda\", \"fa\": \"نیوزیلند\", \"fr\": \"Nouvelle-Zélande\", \"hr\": \"Novi Zeland\", \"it\": \"Nuova Zelanda\", \"ja\": \"ニュージーランド\", \"kr\": \"뉴질랜드\", \"nl\": \"Nieuw-Zeeland\", \"pt\": \"Nova Zelândia\"}', -41.00000000, 174.00000000, '??', 'U+1F1F3 U+1F1FF', 1, 'Q664', '2018-07-20 20:11:03', '2021-12-11 13:34:18'),
(159, 'Nicaragua', 'NIC', 'NI', '558', '505', 'Managua', 'NIO', 'Nicaraguan córdoba', 'C$', '.ni', 'Nicaragua', 'Americas', 'Central America', '[{\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Managua\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}]', '{\"br\": \"Nicarágua\", \"cn\": \"尼加拉瓜\", \"de\": \"Nicaragua\", \"es\": \"Nicaragua\", \"fa\": \"نیکاراگوئه\", \"fr\": \"Nicaragua\", \"hr\": \"Nikaragva\", \"it\": \"Nicaragua\", \"ja\": \"ニカラグア\", \"kr\": \"니카라과\", \"nl\": \"Nicaragua\", \"pt\": \"Nicarágua\"}', 13.00000000, -85.00000000, '??', 'U+1F1F3 U+1F1EE', 1, 'Q811', '2018-07-20 20:11:03', '2021-12-11 13:34:25'),
(160, 'Niger', 'NER', 'NE', '562', '227', 'Niamey', 'XOF', 'West African CFA franc', 'CFA', '.ne', 'Niger', 'Africa', 'Western Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Niamey\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Níger\", \"cn\": \"尼日尔\", \"de\": \"Niger\", \"es\": \"Níger\", \"fa\": \"نیجر\", \"fr\": \"Niger\", \"hr\": \"Niger\", \"it\": \"Niger\", \"ja\": \"ニジェール\", \"kr\": \"니제르\", \"nl\": \"Niger\", \"pt\": \"Níger\"}', 16.00000000, 8.00000000, '??', 'U+1F1F3 U+1F1EA', 1, 'Q1032', '2018-07-20 20:11:03', '2021-12-11 13:34:32'),
(161, 'Nigeria', 'NGA', 'NG', '566', '234', 'Abuja', 'NGN', 'Nigerian naira', '₦', '.ng', 'Nigeria', 'Africa', 'Western Africa', '[{\"tzName\": \"West Africa Time\", \"zoneName\": \"Africa/Lagos\", \"gmtOffset\": 3600, \"abbreviation\": \"WAT\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Nigéria\", \"cn\": \"尼日利亚\", \"de\": \"Nigeria\", \"es\": \"Nigeria\", \"fa\": \"نیجریه\", \"fr\": \"Nigéria\", \"hr\": \"Nigerija\", \"it\": \"Nigeria\", \"ja\": \"ナイジェリア\", \"kr\": \"나이지리아\", \"nl\": \"Nigeria\", \"pt\": \"Nigéria\"}', 10.00000000, 8.00000000, '??', 'U+1F1F3 U+1F1EC', 1, 'Q1033', '2018-07-20 20:11:03', '2021-12-11 13:34:37'),
(162, 'Niue', 'NIU', 'NU', '570', '683', 'Alofi', 'NZD', 'New Zealand dollar', '$', '.nu', 'Niuē', 'Oceania', 'Polynesia', '[{\"tzName\": \"Niue Time\", \"zoneName\": \"Pacific/Niue\", \"gmtOffset\": -39600, \"abbreviation\": \"NUT\", \"gmtOffsetName\": \"UTC-11:00\"}]', '{\"br\": \"Niue\", \"cn\": \"纽埃\", \"de\": \"Niue\", \"es\": \"Niue\", \"fa\": \"نیووی\", \"fr\": \"Niue\", \"hr\": \"Niue\", \"it\": \"Niue\", \"ja\": \"ニウエ\", \"kr\": \"니우에\", \"nl\": \"Niue\", \"pt\": \"Niue\"}', -19.03333333, -169.86666666, '??', 'U+1F1F3 U+1F1FA', 1, 'Q34020', '2018-07-20 20:11:03', '2021-12-11 13:34:42'),
(163, 'Norfolk Island', 'NFK', 'NF', '574', '672', 'Kingston', 'AUD', 'Australian dollar', '$', '.nf', 'Norfolk Island', 'Oceania', 'Australia and New Zealand', '[{\"tzName\": \"Norfolk Time\", \"zoneName\": \"Pacific/Norfolk\", \"gmtOffset\": 43200, \"abbreviation\": \"NFT\", \"gmtOffsetName\": \"UTC+12:00\"}]', '{\"br\": \"Ilha Norfolk\", \"cn\": \"诺福克岛\", \"de\": \"Norfolkinsel\", \"es\": \"Isla de Norfolk\", \"fa\": \"جزیره نورفک\", \"fr\": \"Île de Norfolk\", \"hr\": \"Otok Norfolk\", \"it\": \"Isola Norfolk\", \"ja\": \"ノーフォーク島\", \"kr\": \"노퍽 섬\", \"nl\": \"Norfolkeiland\", \"pt\": \"Ilha Norfolk\"}', -29.03333333, 167.95000000, '??', 'U+1F1F3 U+1F1EB', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:35:39'),
(164, 'Northern Mariana Islands', 'MNP', 'MP', '580', '+1-670', 'Saipan', 'USD', 'United States dollar', '$', '.mp', 'Northern Mariana Islands', 'Oceania', 'Micronesia', '[{\"tzName\": \"Chamorro Standard Time\", \"zoneName\": \"Pacific/Saipan\", \"gmtOffset\": 36000, \"abbreviation\": \"ChST\", \"gmtOffsetName\": \"UTC+10:00\"}]', '{\"br\": \"Ilhas Marianas\", \"cn\": \"北马里亚纳群岛\", \"de\": \"Nördliche Marianen\", \"es\": \"Islas Marianas del Norte\", \"fa\": \"جزایر ماریانای شمالی\", \"fr\": \"Îles Mariannes du Nord\", \"hr\": \"Sjevernomarijanski otoci\", \"it\": \"Isole Marianne Settentrionali\", \"ja\": \"北マリアナ諸島\", \"kr\": \"북마리아나 제도\", \"nl\": \"Noordelijke Marianeneilanden\", \"pt\": \"Ilhas Marianas\"}', 15.20000000, 145.75000000, '??', 'U+1F1F2 U+1F1F5', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:35:55'),
(165, 'Norway', 'NOR', 'NO', '578', '47', 'Oslo', 'NOK', 'Norwegian krone', 'kr', '.no', 'Norge', 'Europe', 'Northern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Oslo\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Noruega\", \"cn\": \"挪威\", \"de\": \"Norwegen\", \"es\": \"Noruega\", \"fa\": \"نروژ\", \"fr\": \"Norvège\", \"hr\": \"Norveška\", \"it\": \"Norvegia\", \"ja\": \"ノルウェー\", \"kr\": \"노르웨이\", \"nl\": \"Noorwegen\", \"pt\": \"Noruega\"}', 62.00000000, 10.00000000, '??', 'U+1F1F3 U+1F1F4', 1, 'Q20', '2018-07-20 20:11:03', '2021-12-11 13:37:57'),
(166, 'Oman', 'OMN', 'OM', '512', '968', 'Muscat', 'OMR', 'Omani rial', '.ع.ر', '.om', 'عمان', 'Asia', 'Western Asia', '[{\"tzName\": \"Gulf Standard Time\", \"zoneName\": \"Asia/Muscat\", \"gmtOffset\": 14400, \"abbreviation\": \"GST\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Omã\", \"cn\": \"阿曼\", \"de\": \"Oman\", \"es\": \"Omán\", \"fa\": \"عمان\", \"fr\": \"Oman\", \"hr\": \"Oman\", \"it\": \"oman\", \"ja\": \"オマーン\", \"kr\": \"오만\", \"nl\": \"Oman\", \"pt\": \"Omã\"}', 21.00000000, 57.00000000, '??', 'U+1F1F4 U+1F1F2', 1, 'Q842', '2018-07-20 20:11:03', '2021-12-11 13:38:03'),
(167, 'Pakistan', 'PAK', 'PK', '586', '92', 'Islamabad', 'PKR', 'Pakistani rupee', '₨', '.pk', 'Pakistan', 'Asia', 'Southern Asia', '[{\"tzName\": \"Pakistan Standard Time\", \"zoneName\": \"Asia/Karachi\", \"gmtOffset\": 18000, \"abbreviation\": \"PKT\", \"gmtOffsetName\": \"UTC+05:00\"}]', '{\"br\": \"Paquistão\", \"cn\": \"巴基斯坦\", \"de\": \"Pakistan\", \"es\": \"Pakistán\", \"fa\": \"پاکستان\", \"fr\": \"Pakistan\", \"hr\": \"Pakistan\", \"it\": \"Pakistan\", \"ja\": \"パキスタン\", \"kr\": \"파키스탄\", \"nl\": \"Pakistan\", \"pt\": \"Paquistão\"}', 30.00000000, 70.00000000, '??', 'U+1F1F5 U+1F1F0', 1, 'Q843', '2018-07-20 20:11:03', '2021-12-11 13:38:09'),
(168, 'Palau', 'PLW', 'PW', '585', '680', 'Melekeok', 'USD', 'United States dollar', '$', '.pw', 'Palau', 'Oceania', 'Micronesia', '[{\"tzName\": \"Palau Time\", \"zoneName\": \"Pacific/Palau\", \"gmtOffset\": 32400, \"abbreviation\": \"PWT\", \"gmtOffsetName\": \"UTC+09:00\"}]', '{\"br\": \"Palau\", \"cn\": \"帕劳\", \"de\": \"Palau\", \"es\": \"Palau\", \"fa\": \"پالائو\", \"fr\": \"Palaos\", \"hr\": \"Palau\", \"it\": \"Palau\", \"ja\": \"パラオ\", \"kr\": \"팔라우\", \"nl\": \"Palau\", \"pt\": \"Palau\"}', 7.50000000, 134.50000000, '??', 'U+1F1F5 U+1F1FC', 1, 'Q695', '2018-07-20 20:11:03', '2021-12-11 13:35:58'),
(169, 'Palestinian Territory Occupied', 'PSE', 'PS', '275', '970', 'East Jerusalem', 'ILS', 'Israeli new shekel', '₪', '.ps', 'فلسطين', 'Asia', 'Western Asia', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Asia/Gaza\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}, {\"tzName\": \"Eastern European Time\", \"zoneName\": \"Asia/Hebron\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Palestina\", \"cn\": \"巴勒斯坦\", \"de\": \"Palästina\", \"es\": \"Palestina\", \"fa\": \"فلسطین\", \"fr\": \"Palestine\", \"hr\": \"Palestina\", \"it\": \"Palestina\", \"ja\": \"パレスチナ\", \"kr\": \"팔레스타인 영토\", \"nl\": \"Palestijnse gebieden\", \"pt\": \"Palestina\"}', 31.90000000, 35.20000000, '??', 'U+1F1F5 U+1F1F8', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:38:16'),
(170, 'Panama', 'PAN', 'PA', '591', '507', 'Panama City', 'PAB', 'Panamanian balboa', 'B/.', '.pa', 'Panamá', 'Americas', 'Central America', '[{\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Panama\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Panamá\", \"cn\": \"巴拿马\", \"de\": \"Panama\", \"es\": \"Panamá\", \"fa\": \"پاناما\", \"fr\": \"Panama\", \"hr\": \"Panama\", \"it\": \"Panama\", \"ja\": \"パナマ\", \"kr\": \"파나마\", \"nl\": \"Panama\", \"pt\": \"Panamá\"}', 9.00000000, -80.00000000, '??', 'U+1F1F5 U+1F1E6', 1, 'Q804', '2018-07-20 20:11:03', '2021-12-11 13:38:22'),
(171, 'Papua new Guinea', 'PNG', 'PG', '598', '675', 'Port Moresby', 'PGK', 'Papua New Guinean kina', 'K', '.pg', 'Papua Niugini', 'Oceania', 'Melanesia', '[{\"tzName\": \"Bougainville Standard Time[6\", \"zoneName\": \"Pacific/Bougainville\", \"gmtOffset\": 39600, \"abbreviation\": \"BST\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Papua New Guinea Time\", \"zoneName\": \"Pacific/Port_Moresby\", \"gmtOffset\": 36000, \"abbreviation\": \"PGT\", \"gmtOffsetName\": \"UTC+10:00\"}]', '{\"br\": \"Papua Nova Guiné\", \"cn\": \"巴布亚新几内亚\", \"de\": \"Papua-Neuguinea\", \"es\": \"Papúa Nueva Guinea\", \"fa\": \"پاپوآ گینه نو\", \"fr\": \"Papouasie-Nouvelle-Guinée\", \"hr\": \"Papua Nova Gvineja\", \"it\": \"Papua Nuova Guinea\", \"ja\": \"パプアニューギニア\", \"kr\": \"파푸아뉴기니\", \"nl\": \"Papoea-Nieuw-Guinea\", \"pt\": \"Papua Nova Guiné\"}', -6.00000000, 147.00000000, '??', 'U+1F1F5 U+1F1EC', 1, 'Q691', '2018-07-20 20:11:03', '2021-12-11 13:38:31'),
(172, 'Paraguay', 'PRY', 'PY', '600', '595', 'Asuncion', 'PYG', 'Paraguayan guarani', '₲', '.py', 'Paraguay', 'Americas', 'South America', '[{\"tzName\": \"Paraguay Summer Time\", \"zoneName\": \"America/Asuncion\", \"gmtOffset\": -10800, \"abbreviation\": \"PYST\", \"gmtOffsetName\": \"UTC-03:00\"}]', '{\"br\": \"Paraguai\", \"cn\": \"巴拉圭\", \"de\": \"Paraguay\", \"es\": \"Paraguay\", \"fa\": \"پاراگوئه\", \"fr\": \"Paraguay\", \"hr\": \"Paragvaj\", \"it\": \"Paraguay\", \"ja\": \"パラグアイ\", \"kr\": \"파라과이\", \"nl\": \"Paraguay\", \"pt\": \"Paraguai\"}', -23.00000000, -58.00000000, '??', 'U+1F1F5 U+1F1FE', 1, 'Q733', '2018-07-20 20:11:03', '2021-12-11 13:38:49'),
(173, 'Peru', 'PER', 'PE', '604', '51', 'Lima', 'PEN', 'Peruvian sol', 'S/.', '.pe', 'Perú', 'Americas', 'South America', '[{\"tzName\": \"Peru Time\", \"zoneName\": \"America/Lima\", \"gmtOffset\": -18000, \"abbreviation\": \"PET\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Peru\", \"cn\": \"秘鲁\", \"de\": \"Peru\", \"es\": \"Perú\", \"fa\": \"پرو\", \"fr\": \"Pérou\", \"hr\": \"Peru\", \"it\": \"Perù\", \"ja\": \"ペルー\", \"kr\": \"페루\", \"nl\": \"Peru\", \"pt\": \"Peru\"}', -10.00000000, -76.00000000, '??', 'U+1F1F5 U+1F1EA', 1, 'Q419', '2018-07-20 20:11:03', '2021-12-11 13:38:59'),
(174, 'Philippines', 'PHL', 'PH', '608', '63', 'Manila', 'PHP', 'Philippine peso', '₱', '.ph', 'Pilipinas', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Philippine Time\", \"zoneName\": \"Asia/Manila\", \"gmtOffset\": 28800, \"abbreviation\": \"PHT\", \"gmtOffsetName\": \"UTC+08:00\"}]', '{\"br\": \"Filipinas\", \"cn\": \"菲律宾\", \"de\": \"Philippinen\", \"es\": \"Filipinas\", \"fa\": \"جزایر الندفیلیپین\", \"fr\": \"Philippines\", \"hr\": \"Filipini\", \"it\": \"Filippine\", \"ja\": \"フィリピン\", \"kr\": \"필리핀\", \"nl\": \"Filipijnen\", \"pt\": \"Filipinas\"}', 13.00000000, 122.00000000, '??', 'U+1F1F5 U+1F1ED', 1, 'Q928', '2018-07-20 20:11:03', '2021-12-11 13:39:03'),
(175, 'Pitcairn Island', 'PCN', 'PN', '612', '870', 'Adamstown', 'NZD', 'New Zealand dollar', '$', '.pn', 'Pitcairn Islands', 'Oceania', 'Polynesia', '[{\"tzName\": \"Pacific Standard Time (North America\", \"zoneName\": \"Pacific/Pitcairn\", \"gmtOffset\": -28800, \"abbreviation\": \"PST\", \"gmtOffsetName\": \"UTC-08:00\"}]', '{\"br\": \"Ilhas Pitcairn\", \"cn\": \"皮特凯恩群岛\", \"de\": \"Pitcairn\", \"es\": \"Islas Pitcairn\", \"fa\": \"پیتکرن\", \"fr\": \"Îles Pitcairn\", \"hr\": \"Pitcairnovo otočje\", \"it\": \"Isole Pitcairn\", \"ja\": \"ピトケアン\", \"kr\": \"핏케언 제도\", \"nl\": \"Pitcairneilanden\", \"pt\": \"Ilhas Picárnia\"}', -25.06666666, -130.10000000, '??', 'U+1F1F5 U+1F1F3', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:39:08'),
(176, 'Poland', 'POL', 'PL', '616', '48', 'Warsaw', 'PLN', 'Polish złoty', 'zł', '.pl', 'Polska', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Warsaw\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Polônia\", \"cn\": \"波兰\", \"de\": \"Polen\", \"es\": \"Polonia\", \"fa\": \"لهستان\", \"fr\": \"Pologne\", \"hr\": \"Poljska\", \"it\": \"Polonia\", \"ja\": \"ポーランド\", \"kr\": \"폴란드\", \"nl\": \"Polen\", \"pt\": \"Polónia\"}', 52.00000000, 20.00000000, '??', 'U+1F1F5 U+1F1F1', 1, 'Q36', '2018-07-20 20:11:03', '2021-12-11 13:39:19'),
(177, 'Portugal', 'PRT', 'PT', '620', '351', 'Lisbon', 'EUR', 'Euro', '€', '.pt', 'Portugal', 'Europe', 'Southern Europe', '[{\"tzName\": \"Azores Standard Time\", \"zoneName\": \"Atlantic/Azores\", \"gmtOffset\": -3600, \"abbreviation\": \"AZOT\", \"gmtOffsetName\": \"UTC-01:00\"}, {\"tzName\": \"Western European Time\", \"zoneName\": \"Atlantic/Madeira\", \"gmtOffset\": 0, \"abbreviation\": \"WET\", \"gmtOffsetName\": \"UTC±00\"}, {\"tzName\": \"Western European Time\", \"zoneName\": \"Europe/Lisbon\", \"gmtOffset\": 0, \"abbreviation\": \"WET\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Portugal\", \"cn\": \"葡萄牙\", \"de\": \"Portugal\", \"es\": \"Portugal\", \"fa\": \"پرتغال\", \"fr\": \"Portugal\", \"hr\": \"Portugal\", \"it\": \"Portogallo\", \"ja\": \"ポルトガル\", \"kr\": \"포르투갈\", \"nl\": \"Portugal\", \"pt\": \"Portugal\"}', 39.50000000, -8.00000000, '??', 'U+1F1F5 U+1F1F9', 1, 'Q45', '2018-07-20 20:11:03', '2021-12-11 13:32:09'),
(178, 'Puerto Rico', 'PRI', 'PR', '630', '+1-787 and 1-939', 'San Juan', 'USD', 'United States dollar', '$', '.pr', 'Puerto Rico', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Puerto_Rico\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Porto Rico\", \"cn\": \"波多黎各\", \"de\": \"Puerto Rico\", \"es\": \"Puerto Rico\", \"fa\": \"پورتو ریکو\", \"fr\": \"Porto Rico\", \"hr\": \"Portoriko\", \"it\": \"Porto Rico\", \"ja\": \"プエルトリコ\", \"kr\": \"푸에르토리코\", \"nl\": \"Puerto Rico\", \"pt\": \"Porto Rico\"}', 18.25000000, -66.50000000, '??', 'U+1F1F5 U+1F1F7', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:36:02'),
(179, 'Qatar', 'QAT', 'QA', '634', '974', 'Doha', 'QAR', 'Qatari riyal', 'ق.ر', '.qa', 'قطر', 'Asia', 'Western Asia', '[{\"tzName\": \"Arabia Standard Time\", \"zoneName\": \"Asia/Qatar\", \"gmtOffset\": 10800, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Catar\", \"cn\": \"卡塔尔\", \"de\": \"Katar\", \"es\": \"Catar\", \"fa\": \"قطر\", \"fr\": \"Qatar\", \"hr\": \"Katar\", \"it\": \"Qatar\", \"ja\": \"カタール\", \"kr\": \"카타르\", \"nl\": \"Qatar\", \"pt\": \"Catar\"}', 25.50000000, 51.25000000, '??', 'U+1F1F6 U+1F1E6', 1, 'Q846', '2018-07-20 20:11:03', '2021-12-11 13:39:24'),
(180, 'Reunion', 'REU', 'RE', '638', '262', 'Saint-Denis', 'EUR', 'Euro', '€', '.re', 'La Réunion', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Réunion Time\", \"zoneName\": \"Indian/Reunion\", \"gmtOffset\": 14400, \"abbreviation\": \"RET\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Reunião\", \"cn\": \"留尼汪岛\", \"de\": \"Réunion\", \"es\": \"Reunión\", \"fa\": \"رئونیون\", \"fr\": \"Réunion\", \"hr\": \"Réunion\", \"it\": \"Riunione\", \"ja\": \"レユニオン\", \"kr\": \"레위니옹\", \"nl\": \"Réunion\", \"pt\": \"Reunião\"}', -21.15000000, 55.50000000, '??', 'U+1F1F7 U+1F1EA', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:31:59'),
(181, 'Romania', 'ROU', 'RO', '642', '40', 'Bucharest', 'RON', 'Romanian leu', 'lei', '.ro', 'România', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Bucharest\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Romênia\", \"cn\": \"罗马尼亚\", \"de\": \"Rumänien\", \"es\": \"Rumania\", \"fa\": \"رومانی\", \"fr\": \"Roumanie\", \"hr\": \"Rumunjska\", \"it\": \"Romania\", \"ja\": \"ルーマニア\", \"kr\": \"루마니아\", \"nl\": \"Roemenië\", \"pt\": \"Roménia\"}', 46.00000000, 25.00000000, '??', 'U+1F1F7 U+1F1F4', 1, 'Q218', '2018-07-20 20:11:03', '2021-12-11 13:39:31'),
(182, 'Russia', 'RUS', 'RU', '643', '7', 'Moscow', 'RUB', 'Russian ruble', '₽', '.ru', 'Россия', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Anadyr Time[4\", \"zoneName\": \"Asia/Anadyr\", \"gmtOffset\": 43200, \"abbreviation\": \"ANAT\", \"gmtOffsetName\": \"UTC+12:00\"}, {\"tzName\": \"Krasnoyarsk Time\", \"zoneName\": \"Asia/Barnaul\", \"gmtOffset\": 25200, \"abbreviation\": \"KRAT\", \"gmtOffsetName\": \"UTC+07:00\"}, {\"tzName\": \"Yakutsk Time\", \"zoneName\": \"Asia/Chita\", \"gmtOffset\": 32400, \"abbreviation\": \"YAKT\", \"gmtOffsetName\": \"UTC+09:00\"}, {\"tzName\": \"Irkutsk Time\", \"zoneName\": \"Asia/Irkutsk\", \"gmtOffset\": 28800, \"abbreviation\": \"IRKT\", \"gmtOffsetName\": \"UTC+08:00\"}, {\"tzName\": \"Kamchatka Time\", \"zoneName\": \"Asia/Kamchatka\", \"gmtOffset\": 43200, \"abbreviation\": \"PETT\", \"gmtOffsetName\": \"UTC+12:00\"}, {\"tzName\": \"Yakutsk Time\", \"zoneName\": \"Asia/Khandyga\", \"gmtOffset\": 32400, \"abbreviation\": \"YAKT\", \"gmtOffsetName\": \"UTC+09:00\"}, {\"tzName\": \"Krasnoyarsk Time\", \"zoneName\": \"Asia/Krasnoyarsk\", \"gmtOffset\": 25200, \"abbreviation\": \"KRAT\", \"gmtOffsetName\": \"UTC+07:00\"}, {\"tzName\": \"Magadan Time\", \"zoneName\": \"Asia/Magadan\", \"gmtOffset\": 39600, \"abbreviation\": \"MAGT\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Krasnoyarsk Time\", \"zoneName\": \"Asia/Novokuznetsk\", \"gmtOffset\": 25200, \"abbreviation\": \"KRAT\", \"gmtOffsetName\": \"UTC+07:00\"}, {\"tzName\": \"Novosibirsk Time\", \"zoneName\": \"Asia/Novosibirsk\", \"gmtOffset\": 25200, \"abbreviation\": \"NOVT\", \"gmtOffsetName\": \"UTC+07:00\"}, {\"tzName\": \"Omsk Time\", \"zoneName\": \"Asia/Omsk\", \"gmtOffset\": 21600, \"abbreviation\": \"OMST\", \"gmtOffsetName\": \"UTC+06:00\"}, {\"tzName\": \"Sakhalin Island Time\", \"zoneName\": \"Asia/Sakhalin\", \"gmtOffset\": 39600, \"abbreviation\": \"SAKT\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Srednekolymsk Time\", \"zoneName\": \"Asia/Srednekolymsk\", \"gmtOffset\": 39600, \"abbreviation\": \"SRET\", \"gmtOffsetName\": \"UTC+11:00\"}, {\"tzName\": \"Moscow Daylight Time+3\", \"zoneName\": \"Asia/Tomsk\", \"gmtOffset\": 25200, \"abbreviation\": \"MSD+3\", \"gmtOffsetName\": \"UTC+07:00\"}, {\"tzName\": \"Vladivostok Time\", \"zoneName\": \"Asia/Ust-Nera\", \"gmtOffset\": 36000, \"abbreviation\": \"VLAT\", \"gmtOffsetName\": \"UTC+10:00\"}, {\"tzName\": \"Vladivostok Time\", \"zoneName\": \"Asia/Vladivostok\", \"gmtOffset\": 36000, \"abbreviation\": \"VLAT\", \"gmtOffsetName\": \"UTC+10:00\"}, {\"tzName\": \"Yakutsk Time\", \"zoneName\": \"Asia/Yakutsk\", \"gmtOffset\": 32400, \"abbreviation\": \"YAKT\", \"gmtOffsetName\": \"UTC+09:00\"}, {\"tzName\": \"Yekaterinburg Time\", \"zoneName\": \"Asia/Yekaterinburg\", \"gmtOffset\": 18000, \"abbreviation\": \"YEKT\", \"gmtOffsetName\": \"UTC+05:00\"}, {\"tzName\": \"Samara Time\", \"zoneName\": \"Europe/Astrakhan\", \"gmtOffset\": 14400, \"abbreviation\": \"SAMT\", \"gmtOffsetName\": \"UTC+04:00\"}, {\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Kaliningrad\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}, {\"tzName\": \"Moscow Time\", \"zoneName\": \"Europe/Kirov\", \"gmtOffset\": 10800, \"abbreviation\": \"MSK\", \"gmtOffsetName\": \"UTC+03:00\"}, {\"tzName\": \"Moscow Time\", \"zoneName\": \"Europe/Moscow\", \"gmtOffset\": 10800, \"abbreviation\": \"MSK\", \"gmtOffsetName\": \"UTC+03:00\"}, {\"tzName\": \"Samara Time\", \"zoneName\": \"Europe/Samara\", \"gmtOffset\": 14400, \"abbreviation\": \"SAMT\", \"gmtOffsetName\": \"UTC+04:00\"}, {\"tzName\": \"Moscow Daylight Time+4\", \"zoneName\": \"Europe/Saratov\", \"gmtOffset\": 14400, \"abbreviation\": \"MSD\", \"gmtOffsetName\": \"UTC+04:00\"}, {\"tzName\": \"Samara Time\", \"zoneName\": \"Europe/Ulyanovsk\", \"gmtOffset\": 14400, \"abbreviation\": \"SAMT\", \"gmtOffsetName\": \"UTC+04:00\"}, {\"tzName\": \"Moscow Standard Time\", \"zoneName\": \"Europe/Volgograd\", \"gmtOffset\": 14400, \"abbreviation\": \"MSK\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Rússia\", \"cn\": \"俄罗斯联邦\", \"de\": \"Russland\", \"es\": \"Rusia\", \"fa\": \"روسیه\", \"fr\": \"Russie\", \"hr\": \"Rusija\", \"it\": \"Russia\", \"ja\": \"ロシア連邦\", \"kr\": \"러시아\", \"nl\": \"Rusland\", \"pt\": \"Rússia\"}', 60.00000000, 100.00000000, '??', 'U+1F1F7 U+1F1FA', 1, 'Q159', '2018-07-20 20:11:03', '2021-12-11 13:39:37'),
(183, 'Rwanda', 'RWA', 'RW', '646', '250', 'Kigali', 'RWF', 'Rwandan franc', 'FRw', '.rw', 'Rwanda', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Central Africa Time\", \"zoneName\": \"Africa/Kigali\", \"gmtOffset\": 7200, \"abbreviation\": \"CAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Ruanda\", \"cn\": \"卢旺达\", \"de\": \"Ruanda\", \"es\": \"Ruanda\", \"fa\": \"رواندا\", \"fr\": \"Rwanda\", \"hr\": \"Ruanda\", \"it\": \"Ruanda\", \"ja\": \"ルワンダ\", \"kr\": \"르완다\", \"nl\": \"Rwanda\", \"pt\": \"Ruanda\"}', -2.00000000, 30.00000000, '??', 'U+1F1F7 U+1F1FC', 1, 'Q1037', '2018-07-20 20:11:03', '2021-12-11 13:39:42'),
(184, 'Saint Helena', 'SHN', 'SH', '654', '290', 'Jamestown', 'SHP', 'Saint Helena pound', '£', '.sh', 'Saint Helena', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Atlantic/St_Helena\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Santa Helena\", \"cn\": \"圣赫勒拿\", \"de\": \"Sankt Helena\", \"es\": \"Santa Helena\", \"fa\": \"سنت هلنا، اسنشن و تریستان دا کونا\", \"fr\": \"Sainte-Hélène\", \"hr\": \"Sveta Helena\", \"it\": \"Sant\'Elena\", \"ja\": \"セントヘレナ・アセンションおよびトリスタンダクーニャ\", \"kr\": \"세인트헬레나\", \"nl\": \"Sint-Helena\", \"pt\": \"Santa Helena\"}', -15.95000000, -5.70000000, '??', 'U+1F1F8 U+1F1ED', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:39:50'),
(185, 'Saint Kitts And Nevis', 'KNA', 'KN', '659', '+1-869', 'Basseterre', 'XCD', 'Eastern Caribbean dollar', '$', '.kn', 'Saint Kitts and Nevis', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/St_Kitts\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"São Cristóvão e Neves\", \"cn\": \"圣基茨和尼维斯\", \"de\": \"St. Kitts und Nevis\", \"es\": \"San Cristóbal y Nieves\", \"fa\": \"سنت کیتس و نویس\", \"fr\": \"Saint-Christophe-et-Niévès\", \"hr\": \"Sveti Kristof i Nevis\", \"it\": \"Saint Kitts e Nevis\", \"ja\": \"セントクリストファー・ネイビス\", \"kr\": \"세인트키츠 네비스\", \"nl\": \"Saint Kitts en Nevis\", \"pt\": \"São Cristóvão e Neves\"}', 17.33333333, -62.75000000, '??', 'U+1F1F0 U+1F1F3', 1, 'Q763', '2018-07-20 20:11:03', '2021-12-11 13:39:56'),
(186, 'Saint Lucia', 'LCA', 'LC', '662', '+1-758', 'Castries', 'XCD', 'Eastern Caribbean dollar', '$', '.lc', 'Saint Lucia', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/St_Lucia\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Santa Lúcia\", \"cn\": \"圣卢西亚\", \"de\": \"Saint Lucia\", \"es\": \"Santa Lucía\", \"fa\": \"سنت لوسیا\", \"fr\": \"Saint-Lucie\", \"hr\": \"Sveta Lucija\", \"it\": \"Santa Lucia\", \"ja\": \"セントルシア\", \"kr\": \"세인트루시아\", \"nl\": \"Saint Lucia\", \"pt\": \"Santa Lúcia\"}', 13.88333333, -60.96666666, '??', 'U+1F1F1 U+1F1E8', 1, 'Q760', '2018-07-20 20:11:03', '2021-12-11 13:39:58');
INSERT INTO `countries` (`id`, `name`, `iso3`, `iso2`, `numeric_code`, `phonecode`, `capital`, `currency`, `currency_name`, `currency_symbol`, `tld`, `native`, `region`, `subregion`, `timezones`, `translations`, `latitude`, `longitude`, `emoji`, `emojiU`, `flag`, `wikiDataId`, `created_at`, `updated_at`) VALUES
(187, 'Saint Pierre and Miquelon', 'SPM', 'PM', '666', '508', 'Saint-Pierre', 'EUR', 'Euro', '€', '.pm', 'Saint-Pierre-et-Miquelon', 'Americas', 'Northern America', '[{\"tzName\": \"Pierre & Miquelon Daylight Time\", \"zoneName\": \"America/Miquelon\", \"gmtOffset\": -10800, \"abbreviation\": \"PMDT\", \"gmtOffsetName\": \"UTC-03:00\"}]', '{\"br\": \"Saint-Pierre e Miquelon\", \"cn\": \"圣皮埃尔和密克隆\", \"de\": \"Saint-Pierre und Miquelon\", \"es\": \"San Pedro y Miquelón\", \"fa\": \"سن پیر و میکلن\", \"fr\": \"Saint-Pierre-et-Miquelon\", \"hr\": \"Sveti Petar i Mikelon\", \"it\": \"Saint-Pierre e Miquelon\", \"ja\": \"サンピエール島・ミクロン島\", \"kr\": \"생피에르 미클롱\", \"nl\": \"Saint Pierre en Miquelon\", \"pt\": \"São Pedro e Miquelon\"}', 46.83333333, -56.33333333, '??', 'U+1F1F5 U+1F1F2', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:32:00'),
(188, 'Saint Vincent And The Grenadines', 'VCT', 'VC', '670', '+1-784', 'Kingstown', 'XCD', 'Eastern Caribbean dollar', '$', '.vc', 'Saint Vincent and the Grenadines', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/St_Vincent\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"São Vicente e Granadinas\", \"cn\": \"圣文森特和格林纳丁斯\", \"de\": \"Saint Vincent und die Grenadinen\", \"es\": \"San Vicente y Granadinas\", \"fa\": \"سنت وینسنت و گرنادین‌ها\", \"fr\": \"Saint-Vincent-et-les-Grenadines\", \"hr\": \"Sveti Vincent i Grenadini\", \"it\": \"Saint Vincent e Grenadine\", \"ja\": \"セントビンセントおよびグレナディーン諸島\", \"kr\": \"세인트빈센트 그레나딘\", \"nl\": \"Saint Vincent en de Grenadines\", \"pt\": \"São Vicente e Granadinas\"}', 13.25000000, -61.20000000, '??', 'U+1F1FB U+1F1E8', 1, 'Q757', '2018-07-20 20:11:03', '2021-12-11 13:39:59'),
(189, 'Saint-Barthelemy', 'BLM', 'BL', '652', '590', 'Gustavia', 'EUR', 'Euro', '€', '.bl', 'Saint-Barthélemy', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/St_Barthelemy\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"São Bartolomeu\", \"cn\": \"圣巴泰勒米\", \"de\": \"Saint-Barthélemy\", \"es\": \"San Bartolomé\", \"fa\": \"سن-بارتلمی\", \"fr\": \"Saint-Barthélemy\", \"hr\": \"Saint Barthélemy\", \"it\": \"Antille Francesi\", \"ja\": \"サン・バルテルミー\", \"kr\": \"생바르텔레미\", \"nl\": \"Saint Barthélemy\", \"pt\": \"São Bartolomeu\"}', 18.50000000, -63.41666666, '??', 'U+1F1E7 U+1F1F1', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:36:08'),
(190, 'Saint-Martin (French part)', 'MAF', 'MF', '663', '590', 'Marigot', 'EUR', 'Euro', '€', '.mf', 'Saint-Martin', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Marigot\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Saint Martin\", \"cn\": \"密克罗尼西亚\", \"de\": \"Saint Martin\", \"es\": \"Saint Martin\", \"fa\": \"سینت مارتن\", \"fr\": \"Saint-Martin\", \"hr\": \"Sveti Martin\", \"it\": \"Saint Martin\", \"ja\": \"サン・マルタン（フランス領）\", \"kr\": \"세인트마틴 섬\", \"nl\": \"Saint-Martin\", \"pt\": \"Ilha São Martinho\"}', 18.08333333, -63.95000000, '??', 'U+1F1F2 U+1F1EB', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:36:10'),
(191, 'Samoa', 'WSM', 'WS', '882', '685', 'Apia', 'WST', 'Samoan tālā', 'SAT', '.ws', 'Samoa', 'Oceania', 'Polynesia', '[{\"tzName\": \"West Samoa Time\", \"zoneName\": \"Pacific/Apia\", \"gmtOffset\": 50400, \"abbreviation\": \"WST\", \"gmtOffsetName\": \"UTC+14:00\"}]', '{\"br\": \"Samoa\", \"cn\": \"萨摩亚\", \"de\": \"Samoa\", \"es\": \"Samoa\", \"fa\": \"ساموآ\", \"fr\": \"Samoa\", \"hr\": \"Samoa\", \"it\": \"Samoa\", \"ja\": \"サモア\", \"kr\": \"사모아\", \"nl\": \"Samoa\", \"pt\": \"Samoa\"}', -13.58333333, -172.33333333, '??', 'U+1F1FC U+1F1F8', 1, 'Q683', '2018-07-20 20:11:03', '2021-12-11 13:40:07'),
(192, 'San Marino', 'SMR', 'SM', '674', '378', 'San Marino', 'EUR', 'Euro', '€', '.sm', 'San Marino', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/San_Marino\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"San Marino\", \"cn\": \"圣马力诺\", \"de\": \"San Marino\", \"es\": \"San Marino\", \"fa\": \"سان مارینو\", \"fr\": \"Saint-Marin\", \"hr\": \"San Marino\", \"it\": \"San Marino\", \"ja\": \"サンマリノ\", \"kr\": \"산마리노\", \"nl\": \"San Marino\", \"pt\": \"São Marinho\"}', 43.76666666, 12.41666666, '??', 'U+1F1F8 U+1F1F2', 1, 'Q238', '2018-07-20 20:11:03', '2021-12-11 13:32:15'),
(193, 'Sao Tome and Principe', 'STP', 'ST', '678', '239', 'Sao Tome', 'STD', 'Dobra', 'Db', '.st', 'São Tomé e Príncipe', 'Africa', 'Middle Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Sao_Tome\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"São Tomé e Príncipe\", \"cn\": \"圣多美和普林西比\", \"de\": \"São Tomé und Príncipe\", \"es\": \"Santo Tomé y Príncipe\", \"fa\": \"کواترو دو فرویرو\", \"fr\": \"Sao Tomé-et-Principe\", \"hr\": \"Sveti Toma i Princip\", \"it\": \"São Tomé e Príncipe\", \"ja\": \"サントメ・プリンシペ\", \"kr\": \"상투메 프린시페\", \"nl\": \"Sao Tomé en Principe\", \"pt\": \"São Tomé e Príncipe\"}', 1.00000000, 7.00000000, '??', 'U+1F1F8 U+1F1F9', 1, 'Q1039', '2018-07-20 20:11:03', '2021-12-11 13:40:28'),
(194, 'Saudi Arabia', 'SAU', 'SA', '682', '966', 'Riyadh', 'SAR', 'Saudi riyal', '﷼', '.sa', 'المملكة العربية السعودية', 'Asia', 'Western Asia', '[{\"tzName\": \"Arabia Standard Time\", \"zoneName\": \"Asia/Riyadh\", \"gmtOffset\": 10800, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Arábia Saudita\", \"cn\": \"沙特阿拉伯\", \"de\": \"Saudi-Arabien\", \"es\": \"Arabia Saudí\", \"fa\": \"عربستان سعودی\", \"fr\": \"Arabie Saoudite\", \"hr\": \"Saudijska Arabija\", \"it\": \"Arabia Saudita\", \"ja\": \"サウジアラビア\", \"kr\": \"사우디아라비아\", \"nl\": \"Saoedi-Arabië\", \"pt\": \"Arábia Saudita\"}', 25.00000000, 45.00000000, '??', 'U+1F1F8 U+1F1E6', 1, 'Q851', '2018-07-20 20:11:03', '2021-12-11 13:40:44'),
(195, 'Senegal', 'SEN', 'SN', '686', '221', 'Dakar', 'XOF', 'West African CFA franc', 'CFA', '.sn', 'Sénégal', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Dakar\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Senegal\", \"cn\": \"塞内加尔\", \"de\": \"Senegal\", \"es\": \"Senegal\", \"fa\": \"سنگال\", \"fr\": \"Sénégal\", \"hr\": \"Senegal\", \"it\": \"Senegal\", \"ja\": \"セネガル\", \"kr\": \"세네갈\", \"nl\": \"Senegal\", \"pt\": \"Senegal\"}', 14.00000000, -14.00000000, '??', 'U+1F1F8 U+1F1F3', 1, 'Q1041', '2018-07-20 20:11:03', '2021-12-11 13:40:50'),
(196, 'Serbia', 'SRB', 'RS', '688', '381', 'Belgrade', 'RSD', 'Serbian dinar', 'din', '.rs', 'Србија', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Belgrade\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Sérvia\", \"cn\": \"塞尔维亚\", \"de\": \"Serbien\", \"es\": \"Serbia\", \"fa\": \"صربستان\", \"fr\": \"Serbie\", \"hr\": \"Srbija\", \"it\": \"Serbia\", \"ja\": \"セルビア\", \"kr\": \"세르비아\", \"nl\": \"Servië\", \"pt\": \"Sérvia\"}', 44.00000000, 21.00000000, '??', 'U+1F1F7 U+1F1F8', 1, 'Q403', '2018-07-20 20:11:03', '2021-12-11 13:40:55'),
(197, 'Seychelles', 'SYC', 'SC', '690', '248', 'Victoria', 'SCR', 'Seychellois rupee', 'SRe', '.sc', 'Seychelles', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Seychelles Time\", \"zoneName\": \"Indian/Mahe\", \"gmtOffset\": 14400, \"abbreviation\": \"SCT\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Seicheles\", \"cn\": \"塞舌尔\", \"de\": \"Seychellen\", \"es\": \"Seychelles\", \"fa\": \"سیشل\", \"fr\": \"Seychelles\", \"hr\": \"Sejšeli\", \"it\": \"Seychelles\", \"ja\": \"セーシェル\", \"kr\": \"세이셸\", \"nl\": \"Seychellen\", \"pt\": \"Seicheles\"}', -4.58333333, 55.66666666, '??', 'U+1F1F8 U+1F1E8', 1, 'Q1042', '2018-07-20 20:11:03', '2021-12-11 13:41:01'),
(198, 'Sierra Leone', 'SLE', 'SL', '694', '232', 'Freetown', 'SLL', 'Sierra Leonean leone', 'Le', '.sl', 'Sierra Leone', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Freetown\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Serra Leoa\", \"cn\": \"塞拉利昂\", \"de\": \"Sierra Leone\", \"es\": \"Sierra Leone\", \"fa\": \"سیرالئون\", \"fr\": \"Sierra Leone\", \"hr\": \"Sijera Leone\", \"it\": \"Sierra Leone\", \"ja\": \"シエラレオネ\", \"kr\": \"시에라리온\", \"nl\": \"Sierra Leone\", \"pt\": \"Serra Leoa\"}', 8.50000000, -11.50000000, '??', 'U+1F1F8 U+1F1F1', 1, 'Q1044', '2018-07-20 20:11:03', '2021-12-11 13:41:06'),
(199, 'Singapore', 'SGP', 'SG', '702', '65', 'Singapur', 'SGD', 'Singapore dollar', '$', '.sg', 'Singapore', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Singapore Time\", \"zoneName\": \"Asia/Singapore\", \"gmtOffset\": 28800, \"abbreviation\": \"SGT\", \"gmtOffsetName\": \"UTC+08:00\"}]', '{\"br\": \"Singapura\", \"cn\": \"新加坡\", \"de\": \"Singapur\", \"es\": \"Singapur\", \"fa\": \"سنگاپور\", \"fr\": \"Singapour\", \"hr\": \"Singapur\", \"it\": \"Singapore\", \"ja\": \"シンガポール\", \"kr\": \"싱가포르\", \"nl\": \"Singapore\", \"pt\": \"Singapura\"}', 1.36666666, 103.80000000, '??', 'U+1F1F8 U+1F1EC', 1, 'Q334', '2018-07-20 20:11:03', '2021-12-11 13:41:12'),
(200, 'Slovakia', 'SVK', 'SK', '703', '421', 'Bratislava', 'EUR', 'Euro', '€', '.sk', 'Slovensko', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Bratislava\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Eslováquia\", \"cn\": \"斯洛伐克\", \"de\": \"Slowakei\", \"es\": \"República Eslovaca\", \"fa\": \"اسلواکی\", \"fr\": \"Slovaquie\", \"hr\": \"Slovačka\", \"it\": \"Slovacchia\", \"ja\": \"スロバキア\", \"kr\": \"슬로바키아\", \"nl\": \"Slowakije\", \"pt\": \"Eslováquia\"}', 48.66666666, 19.50000000, '??', 'U+1F1F8 U+1F1F0', 1, 'Q214', '2018-07-20 20:11:03', '2021-12-11 13:37:01'),
(201, 'Slovenia', 'SVN', 'SI', '705', '386', 'Ljubljana', 'EUR', 'Euro', '€', '.si', 'Slovenija', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Ljubljana\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Eslovênia\", \"cn\": \"斯洛文尼亚\", \"de\": \"Slowenien\", \"es\": \"Eslovenia\", \"fa\": \"اسلوونی\", \"fr\": \"Slovénie\", \"hr\": \"Slovenija\", \"it\": \"Slovenia\", \"ja\": \"スロベニア\", \"kr\": \"슬로베니아\", \"nl\": \"Slovenië\", \"pt\": \"Eslovénia\"}', 46.11666666, 14.81666666, '??', 'U+1F1F8 U+1F1EE', 1, 'Q215', '2018-07-20 20:11:03', '2021-12-11 13:37:05'),
(202, 'Solomon Islands', 'SLB', 'SB', '090', '677', 'Honiara', 'SBD', 'Solomon Islands dollar', 'Si$', '.sb', 'Solomon Islands', 'Oceania', 'Melanesia', '[{\"tzName\": \"Solomon Islands Time\", \"zoneName\": \"Pacific/Guadalcanal\", \"gmtOffset\": 39600, \"abbreviation\": \"SBT\", \"gmtOffsetName\": \"UTC+11:00\"}]', '{\"br\": \"Ilhas Salomão\", \"cn\": \"所罗门群岛\", \"de\": \"Salomonen\", \"es\": \"Islas Salomón\", \"fa\": \"جزایر سلیمان\", \"fr\": \"Îles Salomon\", \"hr\": \"Solomonski Otoci\", \"it\": \"Isole Salomone\", \"ja\": \"ソロモン諸島\", \"kr\": \"솔로몬 제도\", \"nl\": \"Salomonseilanden\", \"pt\": \"Ilhas Salomão\"}', -8.00000000, 159.00000000, '??', 'U+1F1F8 U+1F1E7', 1, 'Q685', '2018-07-20 20:11:03', '2021-12-11 13:41:36'),
(203, 'Somalia', 'SOM', 'SO', '706', '252', 'Mogadishu', 'SOS', 'Somali shilling', 'Sh.so.', '.so', 'Soomaaliya', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Africa/Mogadishu\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Somália\", \"cn\": \"索马里\", \"de\": \"Somalia\", \"es\": \"Somalia\", \"fa\": \"سومالی\", \"fr\": \"Somalie\", \"hr\": \"Somalija\", \"it\": \"Somalia\", \"ja\": \"ソマリア\", \"kr\": \"소말리아\", \"nl\": \"Somalië\", \"pt\": \"Somália\"}', 10.00000000, 49.00000000, '??', 'U+1F1F8 U+1F1F4', 1, 'Q1045', '2018-07-20 20:11:03', '2021-12-11 13:41:41'),
(204, 'South Africa', 'ZAF', 'ZA', '710', '27', 'Pretoria', 'ZAR', 'South African rand', 'R', '.za', 'South Africa', 'Africa', 'Southern Africa', '[{\"tzName\": \"South African Standard Time\", \"zoneName\": \"Africa/Johannesburg\", \"gmtOffset\": 7200, \"abbreviation\": \"SAST\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"República Sul-Africana\", \"cn\": \"南非\", \"de\": \"Republik Südafrika\", \"es\": \"República de Sudáfrica\", \"fa\": \"آفریقای جنوبی\", \"fr\": \"Afrique du Sud\", \"hr\": \"Južnoafrička Republika\", \"it\": \"Sud Africa\", \"ja\": \"南アフリカ\", \"kr\": \"남아프리카 공화국\", \"nl\": \"Zuid-Afrika\", \"pt\": \"República Sul-Africana\"}', -29.00000000, 24.00000000, '??', 'U+1F1FF U+1F1E6', 1, 'Q258', '2018-07-20 20:11:03', '2021-12-11 13:41:49'),
(205, 'South Georgia', 'SGS', 'GS', '239', '500', 'Grytviken', 'GBP', 'British pound', '£', '.gs', 'South Georgia', 'Americas', 'South America', '[{\"tzName\": \"South Georgia and the South Sandwich Islands Time\", \"zoneName\": \"Atlantic/South_Georgia\", \"gmtOffset\": -7200, \"abbreviation\": \"GST\", \"gmtOffsetName\": \"UTC-02:00\"}]', '{\"br\": \"Ilhas Geórgias do Sul e Sandwich do Sul\", \"cn\": \"南乔治亚\", \"de\": \"Südgeorgien und die Südlichen Sandwichinseln\", \"es\": \"Islas Georgias del Sur y Sandwich del Sur\", \"fa\": \"جزایر جورجیای جنوبی و ساندویچ جنوبی\", \"fr\": \"Géorgie du Sud-et-les Îles Sandwich du Sud\", \"hr\": \"Južna Georgija i otočje Južni Sandwich\", \"it\": \"Georgia del Sud e Isole Sandwich Meridionali\", \"ja\": \"サウスジョージア・サウスサンドウィッチ諸島\", \"kr\": \"사우스조지아\", \"nl\": \"Zuid-Georgia en Zuidelijke Sandwicheilanden\", \"pt\": \"Ilhas Geórgia do Sul e Sanduíche do Sul\"}', -54.50000000, -37.00000000, '??', 'U+1F1EC U+1F1F8', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:36:45'),
(206, 'South Sudan', 'SSD', 'SS', '728', '211', 'Juba', 'SSP', 'South Sudanese pound', '£', '.ss', 'South Sudan', 'Africa', 'Middle Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Africa/Juba\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Sudão do Sul\", \"cn\": \"南苏丹\", \"de\": \"Südsudan\", \"es\": \"Sudán del Sur\", \"fa\": \"سودان جنوبی\", \"fr\": \"Soudan du Sud\", \"hr\": \"Južni Sudan\", \"it\": \"Sudan del sud\", \"ja\": \"南スーダン\", \"kr\": \"남수단\", \"nl\": \"Zuid-Soedan\", \"pt\": \"Sudão do Sul\"}', 7.00000000, 30.00000000, '??', 'U+1F1F8 U+1F1F8', 1, 'Q958', '2018-07-20 20:11:03', '2021-12-11 13:42:25'),
(207, 'Spain', 'ESP', 'ES', '724', '34', 'Madrid', 'EUR', 'Euro', '€', '.es', 'España', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Africa/Ceuta\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}, {\"tzName\": \"Western European Time\", \"zoneName\": \"Atlantic/Canary\", \"gmtOffset\": 0, \"abbreviation\": \"WET\", \"gmtOffsetName\": \"UTC±00\"}, {\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Madrid\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Espanha\", \"cn\": \"西班牙\", \"de\": \"Spanien\", \"es\": \"España\", \"fa\": \"اسپانیا\", \"fr\": \"Espagne\", \"hr\": \"Španjolska\", \"it\": \"Spagna\", \"ja\": \"スペイン\", \"kr\": \"스페인\", \"nl\": \"Spanje\", \"pt\": \"Espanha\"}', 40.00000000, -4.00000000, '??', 'U+1F1EA U+1F1F8', 1, 'Q29', '2018-07-20 20:11:03', '2021-12-11 13:32:30'),
(208, 'Sri Lanka', 'LKA', 'LK', '144', '94', 'Colombo', 'LKR', 'Sri Lankan rupee', 'Rs', '.lk', 'śrī laṃkāva', 'Asia', 'Southern Asia', '[{\"tzName\": \"Indian Standard Time\", \"zoneName\": \"Asia/Colombo\", \"gmtOffset\": 19800, \"abbreviation\": \"IST\", \"gmtOffsetName\": \"UTC+05:30\"}]', '{\"br\": \"Sri Lanka\", \"cn\": \"斯里兰卡\", \"de\": \"Sri Lanka\", \"es\": \"Sri Lanka\", \"fa\": \"سری‌لانکا\", \"fr\": \"Sri Lanka\", \"hr\": \"Šri Lanka\", \"it\": \"Sri Lanka\", \"ja\": \"スリランカ\", \"kr\": \"스리랑카\", \"nl\": \"Sri Lanka\", \"pt\": \"Sri Lanka\"}', 7.00000000, 81.00000000, '??', 'U+1F1F1 U+1F1F0', 1, 'Q854', '2018-07-20 20:11:03', '2021-12-11 13:42:30'),
(209, 'Sudan', 'SDN', 'SD', '729', '249', 'Khartoum', 'SDG', 'Sudanese pound', '.س.ج', '.sd', 'السودان', 'Africa', 'Northern Africa', '[{\"tzName\": \"Eastern African Time\", \"zoneName\": \"Africa/Khartoum\", \"gmtOffset\": 7200, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Sudão\", \"cn\": \"苏丹\", \"de\": \"Sudan\", \"es\": \"Sudán\", \"fa\": \"سودان\", \"fr\": \"Soudan\", \"hr\": \"Sudan\", \"it\": \"Sudan\", \"ja\": \"スーダン\", \"kr\": \"수단\", \"nl\": \"Soedan\", \"pt\": \"Sudão\"}', 15.00000000, 30.00000000, '??', 'U+1F1F8 U+1F1E9', 1, 'Q1049', '2018-07-20 20:11:03', '2021-12-11 13:42:35'),
(210, 'Suriname', 'SUR', 'SR', '740', '597', 'Paramaribo', 'SRD', 'Surinamese dollar', '$', '.sr', 'Suriname', 'Americas', 'South America', '[{\"tzName\": \"Suriname Time\", \"zoneName\": \"America/Paramaribo\", \"gmtOffset\": -10800, \"abbreviation\": \"SRT\", \"gmtOffsetName\": \"UTC-03:00\"}]', '{\"br\": \"Suriname\", \"cn\": \"苏里南\", \"de\": \"Suriname\", \"es\": \"Surinam\", \"fa\": \"سورینام\", \"fr\": \"Surinam\", \"hr\": \"Surinam\", \"it\": \"Suriname\", \"ja\": \"スリナム\", \"kr\": \"수리남\", \"nl\": \"Suriname\", \"pt\": \"Suriname\"}', 4.00000000, -56.00000000, '??', 'U+1F1F8 U+1F1F7', 1, 'Q730', '2018-07-20 20:11:03', '2021-12-11 13:42:40'),
(211, 'Svalbard And Jan Mayen Islands', 'SJM', 'SJ', '744', '47', 'Longyearbyen', 'NOK', 'Norwegian Krone', 'kr', '.sj', 'Svalbard og Jan Mayen', 'Europe', 'Northern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Arctic/Longyearbyen\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Svalbard\", \"cn\": \"斯瓦尔巴和扬马延群岛\", \"de\": \"Svalbard und Jan Mayen\", \"es\": \"Islas Svalbard y Jan Mayen\", \"fa\": \"سوالبارد و یان ماین\", \"fr\": \"Svalbard et Jan Mayen\", \"hr\": \"Svalbard i Jan Mayen\", \"it\": \"Svalbard e Jan Mayen\", \"ja\": \"スヴァールバル諸島およびヤンマイエン島\", \"kr\": \"스발바르 얀마옌 제도\", \"nl\": \"Svalbard en Jan Mayen\", \"pt\": \"Svalbard\"}', 78.00000000, 20.00000000, '??', 'U+1F1F8 U+1F1EF', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:42:54'),
(212, 'Swaziland', 'SWZ', 'SZ', '748', '268', 'Mbabane', 'SZL', 'Lilangeni', 'E', '.sz', 'Swaziland', 'Africa', 'Southern Africa', '[{\"tzName\": \"South African Standard Time\", \"zoneName\": \"Africa/Mbabane\", \"gmtOffset\": 7200, \"abbreviation\": \"SAST\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Suazilândia\", \"cn\": \"斯威士兰\", \"de\": \"Swasiland\", \"es\": \"Suazilandia\", \"fa\": \"سوازیلند\", \"fr\": \"Swaziland\", \"hr\": \"Svazi\", \"it\": \"Swaziland\", \"ja\": \"スワジランド\", \"kr\": \"에스와티니\", \"nl\": \"Swaziland\", \"pt\": \"Suazilândia\"}', -26.50000000, 31.50000000, '??', 'U+1F1F8 U+1F1FF', 1, 'Q1050', '2018-07-20 20:11:03', '2021-12-11 13:43:12'),
(213, 'Sweden', 'SWE', 'SE', '752', '46', 'Stockholm', 'SEK', 'Swedish krona', 'kr', '.se', 'Sverige', 'Europe', 'Northern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Stockholm\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Suécia\", \"cn\": \"瑞典\", \"de\": \"Schweden\", \"es\": \"Suecia\", \"fa\": \"سوئد\", \"fr\": \"Suède\", \"hr\": \"Švedska\", \"it\": \"Svezia\", \"ja\": \"スウェーデン\", \"kr\": \"스웨덴\", \"nl\": \"Zweden\", \"pt\": \"Suécia\"}', 62.00000000, 15.00000000, '??', 'U+1F1F8 U+1F1EA', 1, 'Q34', '2018-07-20 20:11:03', '2021-12-11 13:43:24'),
(214, 'Switzerland', 'CHE', 'CH', '756', '41', 'Bern', 'CHF', 'Swiss franc', 'CHf', '.ch', 'Schweiz', 'Europe', 'Western Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Zurich\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Suíça\", \"cn\": \"瑞士\", \"de\": \"Schweiz\", \"es\": \"Suiza\", \"fa\": \"سوئیس\", \"fr\": \"Suisse\", \"hr\": \"Švicarska\", \"it\": \"Svizzera\", \"ja\": \"スイス\", \"kr\": \"스위스\", \"nl\": \"Zwitserland\", \"pt\": \"Suíça\"}', 47.00000000, 8.00000000, '??', 'U+1F1E8 U+1F1ED', 1, 'Q39', '2018-07-20 20:11:03', '2021-12-11 13:43:31'),
(215, 'Syria', 'SYR', 'SY', '760', '963', 'Damascus', 'SYP', 'Syrian pound', 'LS', '.sy', 'سوريا', 'Asia', 'Western Asia', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Asia/Damascus\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Síria\", \"cn\": \"叙利亚\", \"de\": \"Syrien\", \"es\": \"Siria\", \"fa\": \"سوریه\", \"fr\": \"Syrie\", \"hr\": \"Sirija\", \"it\": \"Siria\", \"ja\": \"シリア・アラブ共和国\", \"kr\": \"시리아\", \"nl\": \"Syrië\", \"pt\": \"Síria\"}', 35.00000000, 38.00000000, '??', 'U+1F1F8 U+1F1FE', 1, 'Q858', '2018-07-20 20:11:03', '2021-12-11 13:43:36'),
(216, 'Taiwan', 'TWN', 'TW', '158', '886', 'Taipei', 'TWD', 'New Taiwan dollar', '$', '.tw', '臺灣', 'Asia', 'Eastern Asia', '[{\"tzName\": \"China Standard Time\", \"zoneName\": \"Asia/Taipei\", \"gmtOffset\": 28800, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC+08:00\"}]', '{\"br\": \"Taiwan\", \"cn\": \"中国台湾\", \"de\": \"Taiwan\", \"es\": \"Taiwán\", \"fa\": \"تایوان\", \"fr\": \"Taïwan\", \"hr\": \"Tajvan\", \"it\": \"Taiwan\", \"ja\": \"台湾（中華民国）\", \"kr\": \"대만\", \"nl\": \"Taiwan\", \"pt\": \"Taiwan\"}', 23.50000000, 121.00000000, '??', 'U+1F1F9 U+1F1FC', 1, 'Q865', '2018-07-20 20:11:03', '2021-12-11 13:43:41'),
(217, 'Tajikistan', 'TJK', 'TJ', '762', '992', 'Dushanbe', 'TJS', 'Tajikistani somoni', 'SM', '.tj', 'Тоҷикистон', 'Asia', 'Central Asia', '[{\"tzName\": \"Tajikistan Time\", \"zoneName\": \"Asia/Dushanbe\", \"gmtOffset\": 18000, \"abbreviation\": \"TJT\", \"gmtOffsetName\": \"UTC+05:00\"}]', '{\"br\": \"Tajiquistão\", \"cn\": \"塔吉克斯坦\", \"de\": \"Tadschikistan\", \"es\": \"Tayikistán\", \"fa\": \"تاجیکستان\", \"fr\": \"Tadjikistan\", \"hr\": \"Tađikistan\", \"it\": \"Tagikistan\", \"ja\": \"タジキスタン\", \"kr\": \"타지키스탄\", \"nl\": \"Tadzjikistan\", \"pt\": \"Tajiquistão\"}', 39.00000000, 71.00000000, '??', 'U+1F1F9 U+1F1EF', 1, 'Q863', '2018-07-20 20:11:03', '2021-12-11 13:43:46'),
(218, 'Tanzania', 'TZA', 'TZ', '834', '255', 'Dodoma', 'TZS', 'Tanzanian shilling', 'TSh', '.tz', 'Tanzania', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Africa/Dar_es_Salaam\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Tanzânia\", \"cn\": \"坦桑尼亚\", \"de\": \"Tansania\", \"es\": \"Tanzania\", \"fa\": \"تانزانیا\", \"fr\": \"Tanzanie\", \"hr\": \"Tanzanija\", \"it\": \"Tanzania\", \"ja\": \"タンザニア\", \"kr\": \"탄자니아\", \"nl\": \"Tanzania\", \"pt\": \"Tanzânia\"}', -6.00000000, 35.00000000, '??', 'U+1F1F9 U+1F1FF', 1, 'Q924', '2018-07-20 20:11:03', '2021-12-11 13:43:57'),
(219, 'Thailand', 'THA', 'TH', '764', '66', 'Bangkok', 'THB', 'Thai baht', '฿', '.th', 'ประเทศไทย', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Indochina Time\", \"zoneName\": \"Asia/Bangkok\", \"gmtOffset\": 25200, \"abbreviation\": \"ICT\", \"gmtOffsetName\": \"UTC+07:00\"}]', '{\"br\": \"Tailândia\", \"cn\": \"泰国\", \"de\": \"Thailand\", \"es\": \"Tailandia\", \"fa\": \"تایلند\", \"fr\": \"Thaïlande\", \"hr\": \"Tajland\", \"it\": \"Tailandia\", \"ja\": \"タイ\", \"kr\": \"태국\", \"nl\": \"Thailand\", \"pt\": \"Tailândia\"}', 15.00000000, 100.00000000, '??', 'U+1F1F9 U+1F1ED', 1, 'Q869', '2018-07-20 20:11:03', '2021-12-11 13:44:06'),
(220, 'Togo', 'TGO', 'TG', '768', '228', 'Lome', 'XOF', 'West African CFA franc', 'CFA', '.tg', 'Togo', 'Africa', 'Western Africa', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Africa/Lome\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Togo\", \"cn\": \"多哥\", \"de\": \"Togo\", \"es\": \"Togo\", \"fa\": \"توگو\", \"fr\": \"Togo\", \"hr\": \"Togo\", \"it\": \"Togo\", \"ja\": \"トーゴ\", \"kr\": \"토고\", \"nl\": \"Togo\", \"pt\": \"Togo\"}', 8.00000000, 1.16666666, '??', 'U+1F1F9 U+1F1EC', 1, 'Q945', '2018-07-20 20:11:03', '2021-12-11 13:44:14'),
(221, 'Tokelau', 'TKL', 'TK', '772', '690', '', 'NZD', 'New Zealand dollar', '$', '.tk', 'Tokelau', 'Oceania', 'Polynesia', '[{\"tzName\": \"Tokelau Time\", \"zoneName\": \"Pacific/Fakaofo\", \"gmtOffset\": 46800, \"abbreviation\": \"TKT\", \"gmtOffsetName\": \"UTC+13:00\"}]', '{\"br\": \"Tokelau\", \"cn\": \"托克劳\", \"de\": \"Tokelau\", \"es\": \"Islas Tokelau\", \"fa\": \"توکلائو\", \"fr\": \"Tokelau\", \"hr\": \"Tokelau\", \"it\": \"Isole Tokelau\", \"ja\": \"トケラウ\", \"kr\": \"토켈라우\", \"nl\": \"Tokelau\", \"pt\": \"Toquelau\"}', -9.00000000, -172.00000000, '??', 'U+1F1F9 U+1F1F0', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:44:33'),
(222, 'Tonga', 'TON', 'TO', '776', '676', 'Nuku\'alofa', 'TOP', 'Tongan paʻanga', '$', '.to', 'Tonga', 'Oceania', 'Polynesia', '[{\"tzName\": \"Tonga Time\", \"zoneName\": \"Pacific/Tongatapu\", \"gmtOffset\": 46800, \"abbreviation\": \"TOT\", \"gmtOffsetName\": \"UTC+13:00\"}]', '{\"br\": \"Tonga\", \"cn\": \"汤加\", \"de\": \"Tonga\", \"es\": \"Tonga\", \"fa\": \"تونگا\", \"fr\": \"Tonga\", \"hr\": \"Tonga\", \"it\": \"Tonga\", \"ja\": \"トンガ\", \"kr\": \"통가\", \"nl\": \"Tonga\", \"pt\": \"Tonga\"}', -20.00000000, -175.00000000, '??', 'U+1F1F9 U+1F1F4', 1, 'Q678', '2018-07-20 20:11:03', '2021-12-11 13:44:44'),
(223, 'Trinidad And Tobago', 'TTO', 'TT', '780', '+1-868', 'Port of Spain', 'TTD', 'Trinidad and Tobago dollar', '$', '.tt', 'Trinidad and Tobago', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Port_of_Spain\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Trinidad e Tobago\", \"cn\": \"特立尼达和多巴哥\", \"de\": \"Trinidad und Tobago\", \"es\": \"Trinidad y Tobago\", \"fa\": \"ترینیداد و توباگو\", \"fr\": \"Trinité et Tobago\", \"hr\": \"Trinidad i Tobago\", \"it\": \"Trinidad e Tobago\", \"ja\": \"トリニダード・トバゴ\", \"kr\": \"트리니다드 토바고\", \"nl\": \"Trinidad en Tobago\", \"pt\": \"Trindade e Tobago\"}', 11.00000000, -61.00000000, '??', 'U+1F1F9 U+1F1F9', 1, 'Q754', '2018-07-20 20:11:03', '2021-12-11 13:44:51'),
(224, 'Tunisia', 'TUN', 'TN', '788', '216', 'Tunis', 'TND', 'Tunisian dinar', 'ت.د', '.tn', 'تونس', 'Africa', 'Northern Africa', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Africa/Tunis\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Tunísia\", \"cn\": \"突尼斯\", \"de\": \"Tunesien\", \"es\": \"Túnez\", \"fa\": \"تونس\", \"fr\": \"Tunisie\", \"hr\": \"Tunis\", \"it\": \"Tunisia\", \"ja\": \"チュニジア\", \"kr\": \"튀니지\", \"nl\": \"Tunesië\", \"pt\": \"Tunísia\"}', 34.00000000, 9.00000000, '??', 'U+1F1F9 U+1F1F3', 1, 'Q948', '2018-07-20 20:11:03', '2021-12-11 13:45:00'),
(225, 'Turkey', 'TUR', 'TR', '792', '90', 'Ankara', 'TRY', 'Turkish lira', '₺', '.tr', 'Türkiye', 'Asia', 'Western Asia', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Istanbul\", \"gmtOffset\": 10800, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Turquia\", \"cn\": \"土耳其\", \"de\": \"Türkei\", \"es\": \"Turquía\", \"fa\": \"ترکیه\", \"fr\": \"Turquie\", \"hr\": \"Turska\", \"it\": \"Turchia\", \"ja\": \"トルコ\", \"kr\": \"터키\", \"nl\": \"Turkije\", \"pt\": \"Turquia\"}', 39.00000000, 35.00000000, '??', 'U+1F1F9 U+1F1F7', 1, 'Q43', '2018-07-20 20:11:03', '2021-12-11 13:45:05'),
(226, 'Turkmenistan', 'TKM', 'TM', '795', '993', 'Ashgabat', 'TMT', 'Turkmenistan manat', 'T', '.tm', 'Türkmenistan', 'Asia', 'Central Asia', '[{\"tzName\": \"Turkmenistan Time\", \"zoneName\": \"Asia/Ashgabat\", \"gmtOffset\": 18000, \"abbreviation\": \"TMT\", \"gmtOffsetName\": \"UTC+05:00\"}]', '{\"br\": \"Turcomenistão\", \"cn\": \"土库曼斯坦\", \"de\": \"Turkmenistan\", \"es\": \"Turkmenistán\", \"fa\": \"ترکمنستان\", \"fr\": \"Turkménistan\", \"hr\": \"Turkmenistan\", \"it\": \"Turkmenistan\", \"ja\": \"トルクメニスタン\", \"kr\": \"투르크메니스탄\", \"nl\": \"Turkmenistan\", \"pt\": \"Turquemenistão\"}', 40.00000000, 60.00000000, '??', 'U+1F1F9 U+1F1F2', 1, 'Q874', '2018-07-20 20:11:03', '2021-12-11 13:45:10'),
(227, 'Turks And Caicos Islands', 'TCA', 'TC', '796', '+1-649', 'Cockburn Town', 'USD', 'United States dollar', '$', '.tc', 'Turks and Caicos Islands', 'Americas', 'Caribbean', '[{\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Grand_Turk\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}]', '{\"br\": \"Ilhas Turcas e Caicos\", \"cn\": \"特克斯和凯科斯群岛\", \"de\": \"Turks- und Caicosinseln\", \"es\": \"Islas Turks y Caicos\", \"fa\": \"جزایر تورکس و کایکوس\", \"fr\": \"Îles Turques-et-Caïques\", \"hr\": \"Otoci Turks i Caicos\", \"it\": \"Isole Turks e Caicos\", \"ja\": \"タークス・カイコス諸島\", \"kr\": \"터크스 케이커스 제도\", \"nl\": \"Turks- en Caicoseilanden\", \"pt\": \"Ilhas Turcas e Caicos\"}', 21.75000000, -71.58333333, '??', 'U+1F1F9 U+1F1E8', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:36:26'),
(228, 'Tuvalu', 'TUV', 'TV', '798', '688', 'Funafuti', 'AUD', 'Australian dollar', '$', '.tv', 'Tuvalu', 'Oceania', 'Polynesia', '[{\"tzName\": \"Tuvalu Time\", \"zoneName\": \"Pacific/Funafuti\", \"gmtOffset\": 43200, \"abbreviation\": \"TVT\", \"gmtOffsetName\": \"UTC+12:00\"}]', '{\"br\": \"Tuvalu\", \"cn\": \"图瓦卢\", \"de\": \"Tuvalu\", \"es\": \"Tuvalu\", \"fa\": \"تووالو\", \"fr\": \"Tuvalu\", \"hr\": \"Tuvalu\", \"it\": \"Tuvalu\", \"ja\": \"ツバル\", \"kr\": \"투발루\", \"nl\": \"Tuvalu\", \"pt\": \"Tuvalu\"}', -8.00000000, 178.00000000, '??', 'U+1F1F9 U+1F1FB', 1, 'Q672', '2018-07-20 20:11:03', '2021-12-11 13:37:37'),
(229, 'Uganda', 'UGA', 'UG', '800', '256', 'Kampala', 'UGX', 'Ugandan shilling', 'USh', '.ug', 'Uganda', 'Africa', 'Eastern Africa', '[{\"tzName\": \"East Africa Time\", \"zoneName\": \"Africa/Kampala\", \"gmtOffset\": 10800, \"abbreviation\": \"EAT\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Uganda\", \"cn\": \"乌干达\", \"de\": \"Uganda\", \"es\": \"Uganda\", \"fa\": \"اوگاندا\", \"fr\": \"Uganda\", \"hr\": \"Uganda\", \"it\": \"Uganda\", \"ja\": \"ウガンダ\", \"kr\": \"우간다\", \"nl\": \"Oeganda\", \"pt\": \"Uganda\"}', 1.00000000, 32.00000000, '??', 'U+1F1FA U+1F1EC', 1, 'Q1036', '2018-07-20 20:11:03', '2021-12-11 13:45:17'),
(230, 'Ukraine', 'UKR', 'UA', '804', '380', 'Kiev', 'UAH', 'Ukrainian hryvnia', '₴', '.ua', 'Україна', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Kiev\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}, {\"tzName\": \"Moscow Time\", \"zoneName\": \"Europe/Simferopol\", \"gmtOffset\": 10800, \"abbreviation\": \"MSK\", \"gmtOffsetName\": \"UTC+03:00\"}, {\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Uzhgorod\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}, {\"tzName\": \"Eastern European Time\", \"zoneName\": \"Europe/Zaporozhye\", \"gmtOffset\": 7200, \"abbreviation\": \"EET\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Ucrânia\", \"cn\": \"乌克兰\", \"de\": \"Ukraine\", \"es\": \"Ucrania\", \"fa\": \"وکراین\", \"fr\": \"Ukraine\", \"hr\": \"Ukrajina\", \"it\": \"Ucraina\", \"ja\": \"ウクライナ\", \"kr\": \"우크라이나\", \"nl\": \"Oekraïne\", \"pt\": \"Ucrânia\"}', 49.00000000, 32.00000000, '??', 'U+1F1FA U+1F1E6', 1, 'Q212', '2018-07-20 20:11:03', '2021-12-11 13:45:22'),
(231, 'United Arab Emirates', 'ARE', 'AE', '784', '971', 'Abu Dhabi', 'AED', 'United Arab Emirates dirham', 'إ.د', '.ae', 'دولة الإمارات العربية المتحدة', 'Asia', 'Western Asia', '[{\"tzName\": \"Gulf Standard Time\", \"zoneName\": \"Asia/Dubai\", \"gmtOffset\": 14400, \"abbreviation\": \"GST\", \"gmtOffsetName\": \"UTC+04:00\"}]', '{\"br\": \"Emirados árabes Unidos\", \"cn\": \"阿拉伯联合酋长国\", \"de\": \"Vereinigte Arabische Emirate\", \"es\": \"Emiratos Árabes Unidos\", \"fa\": \"امارات متحده عربی\", \"fr\": \"Émirats arabes unis\", \"hr\": \"Ujedinjeni Arapski Emirati\", \"it\": \"Emirati Arabi Uniti\", \"ja\": \"アラブ首長国連邦\", \"kr\": \"아랍에미리트\", \"nl\": \"Verenigde Arabische Emiraten\", \"pt\": \"Emirados árabes Unidos\"}', 24.00000000, 54.00000000, '??', 'U+1F1E6 U+1F1EA', 1, 'Q878', '2018-07-20 20:11:03', '2021-12-11 13:45:29'),
(232, 'United Kingdom', 'GBR', 'GB', '826', '44', 'London', 'GBP', 'British pound', '£', '.uk', 'United Kingdom', 'Europe', 'Northern Europe', '[{\"tzName\": \"Greenwich Mean Time\", \"zoneName\": \"Europe/London\", \"gmtOffset\": 0, \"abbreviation\": \"GMT\", \"gmtOffsetName\": \"UTC±00\"}]', '{\"br\": \"Reino Unido\", \"cn\": \"英国\", \"de\": \"Vereinigtes Königreich\", \"es\": \"Reino Unido\", \"fa\": \"بریتانیای کبیر و ایرلند شمالی\", \"fr\": \"Royaume-Uni\", \"hr\": \"Ujedinjeno Kraljevstvo\", \"it\": \"Regno Unito\", \"ja\": \"イギリス\", \"kr\": \"영국\", \"nl\": \"Verenigd Koninkrijk\", \"pt\": \"Reino Unido\"}', 54.00000000, -2.00000000, '??', 'U+1F1EC U+1F1E7', 1, 'Q145', '2018-07-20 20:11:03', '2021-12-11 13:37:13'),
(233, 'United States', 'USA', 'US', '840', '1', 'Washington', 'USD', 'United States dollar', '$', '.us', 'United States', 'Americas', 'Northern America', '[{\"tzName\": \"Hawaii–Aleutian Standard Time\", \"zoneName\": \"America/Adak\", \"gmtOffset\": -36000, \"abbreviation\": \"HST\", \"gmtOffsetName\": \"UTC-10:00\"}, {\"tzName\": \"Alaska Standard Time\", \"zoneName\": \"America/Anchorage\", \"gmtOffset\": -32400, \"abbreviation\": \"AKST\", \"gmtOffsetName\": \"UTC-09:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Boise\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Chicago\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Denver\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Detroit\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Indiana/Indianapolis\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Indiana/Knox\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Indiana/Marengo\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Indiana/Petersburg\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Indiana/Tell_City\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Indiana/Vevay\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Indiana/Vincennes\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Indiana/Winamac\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Alaska Standard Time\", \"zoneName\": \"America/Juneau\", \"gmtOffset\": -32400, \"abbreviation\": \"AKST\", \"gmtOffsetName\": \"UTC-09:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Kentucky/Louisville\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/Kentucky/Monticello\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Pacific Standard Time (North America\", \"zoneName\": \"America/Los_Angeles\", \"gmtOffset\": -28800, \"abbreviation\": \"PST\", \"gmtOffsetName\": \"UTC-08:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/Menominee\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Alaska Standard Time\", \"zoneName\": \"America/Metlakatla\", \"gmtOffset\": -32400, \"abbreviation\": \"AKST\", \"gmtOffsetName\": \"UTC-09:00\"}, {\"tzName\": \"Eastern Standard Time (North America\", \"zoneName\": \"America/New_York\", \"gmtOffset\": -18000, \"abbreviation\": \"EST\", \"gmtOffsetName\": \"UTC-05:00\"}, {\"tzName\": \"Alaska Standard Time\", \"zoneName\": \"America/Nome\", \"gmtOffset\": -32400, \"abbreviation\": \"AKST\", \"gmtOffsetName\": \"UTC-09:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/North_Dakota/Beulah\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/North_Dakota/Center\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Central Standard Time (North America\", \"zoneName\": \"America/North_Dakota/New_Salem\", \"gmtOffset\": -21600, \"abbreviation\": \"CST\", \"gmtOffsetName\": \"UTC-06:00\"}, {\"tzName\": \"Mountain Standard Time (North America\", \"zoneName\": \"America/Phoenix\", \"gmtOffset\": -25200, \"abbreviation\": \"MST\", \"gmtOffsetName\": \"UTC-07:00\"}, {\"tzName\": \"Alaska Standard Time\", \"zoneName\": \"America/Sitka\", \"gmtOffset\": -32400, \"abbreviation\": \"AKST\", \"gmtOffsetName\": \"UTC-09:00\"}, {\"tzName\": \"Alaska Standard Time\", \"zoneName\": \"America/Yakutat\", \"gmtOffset\": -32400, \"abbreviation\": \"AKST\", \"gmtOffsetName\": \"UTC-09:00\"}, {\"tzName\": \"Hawaii–Aleutian Standard Time\", \"zoneName\": \"Pacific/Honolulu\", \"gmtOffset\": -36000, \"abbreviation\": \"HST\", \"gmtOffsetName\": \"UTC-10:00\"}]', '{\"br\": \"Estados Unidos\", \"cn\": \"美国\", \"de\": \"Vereinigte Staaten von Amerika\", \"es\": \"Estados Unidos\", \"fa\": \"ایالات متحده آمریکا\", \"fr\": \"États-Unis\", \"hr\": \"Sjedinjene Američke Države\", \"it\": \"Stati Uniti D\'America\", \"ja\": \"アメリカ合衆国\", \"kr\": \"미국\", \"nl\": \"Verenigde Staten\", \"pt\": \"Estados Unidos\"}', 38.00000000, -97.00000000, '??', 'U+1F1FA U+1F1F8', 1, 'Q30', '2018-07-20 20:11:03', '2021-12-11 13:36:28'),
(234, 'United States Minor Outlying Islands', 'UMI', 'UM', '581', '1', '', 'USD', 'United States dollar', '$', '.us', 'United States Minor Outlying Islands', 'Americas', 'Northern America', '[{\"tzName\": \"Samoa Standard Time\", \"zoneName\": \"Pacific/Midway\", \"gmtOffset\": -39600, \"abbreviation\": \"SST\", \"gmtOffsetName\": \"UTC-11:00\"}, {\"tzName\": \"Wake Island Time\", \"zoneName\": \"Pacific/Wake\", \"gmtOffset\": 43200, \"abbreviation\": \"WAKT\", \"gmtOffsetName\": \"UTC+12:00\"}]', '{\"br\": \"Ilhas Menores Distantes dos Estados Unidos\", \"cn\": \"美国本土外小岛屿\", \"de\": \"Kleinere Inselbesitzungen der Vereinigten Staaten\", \"es\": \"Islas Ultramarinas Menores de Estados Unidos\", \"fa\": \"جزایر کوچک حاشیه‌ای ایالات متحده آمریکا\", \"fr\": \"Îles mineures éloignées des États-Unis\", \"hr\": \"Mali udaljeni otoci SAD-a\", \"it\": \"Isole minori esterne degli Stati Uniti d\'America\", \"ja\": \"合衆国領有小離島\", \"kr\": \"미국령 군소 제도\", \"nl\": \"Kleine afgelegen eilanden van de Verenigde Staten\", \"pt\": \"Ilhas Menores Distantes dos Estados Unidos\"}', 0.00000000, 0.00000000, '??', 'U+1F1FA U+1F1F2', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:36:30'),
(235, 'Uruguay', 'URY', 'UY', '858', '598', 'Montevideo', 'UYU', 'Uruguayan peso', '$', '.uy', 'Uruguay', 'Americas', 'South America', '[{\"tzName\": \"Uruguay Standard Time\", \"zoneName\": \"America/Montevideo\", \"gmtOffset\": -10800, \"abbreviation\": \"UYT\", \"gmtOffsetName\": \"UTC-03:00\"}]', '{\"br\": \"Uruguai\", \"cn\": \"乌拉圭\", \"de\": \"Uruguay\", \"es\": \"Uruguay\", \"fa\": \"اروگوئه\", \"fr\": \"Uruguay\", \"hr\": \"Urugvaj\", \"it\": \"Uruguay\", \"ja\": \"ウルグアイ\", \"kr\": \"우루과이\", \"nl\": \"Uruguay\", \"pt\": \"Uruguai\"}', -33.00000000, -56.00000000, '??', 'U+1F1FA U+1F1FE', 1, 'Q77', '2018-07-20 20:11:03', '2021-12-11 13:45:36'),
(236, 'Uzbekistan', 'UZB', 'UZ', '860', '998', 'Tashkent', 'UZS', 'Uzbekistani soʻm', 'лв', '.uz', 'O‘zbekiston', 'Asia', 'Central Asia', '[{\"tzName\": \"Uzbekistan Time\", \"zoneName\": \"Asia/Samarkand\", \"gmtOffset\": 18000, \"abbreviation\": \"UZT\", \"gmtOffsetName\": \"UTC+05:00\"}, {\"tzName\": \"Uzbekistan Time\", \"zoneName\": \"Asia/Tashkent\", \"gmtOffset\": 18000, \"abbreviation\": \"UZT\", \"gmtOffsetName\": \"UTC+05:00\"}]', '{\"br\": \"Uzbequistão\", \"cn\": \"乌兹别克斯坦\", \"de\": \"Usbekistan\", \"es\": \"Uzbekistán\", \"fa\": \"ازبکستان\", \"fr\": \"Ouzbékistan\", \"hr\": \"Uzbekistan\", \"it\": \"Uzbekistan\", \"ja\": \"ウズベキスタン\", \"kr\": \"우즈베키스탄\", \"nl\": \"Oezbekistan\", \"pt\": \"Usbequistão\"}', 41.00000000, 64.00000000, '??', 'U+1F1FA U+1F1FF', 1, 'Q265', '2018-07-20 20:11:03', '2021-12-11 13:45:40'),
(237, 'Vanuatu', 'VUT', 'VU', '548', '678', 'Port Vila', 'VUV', 'Vanuatu vatu', 'VT', '.vu', 'Vanuatu', 'Oceania', 'Melanesia', '[{\"tzName\": \"Vanuatu Time\", \"zoneName\": \"Pacific/Efate\", \"gmtOffset\": 39600, \"abbreviation\": \"VUT\", \"gmtOffsetName\": \"UTC+11:00\"}]', '{\"br\": \"Vanuatu\", \"cn\": \"瓦努阿图\", \"de\": \"Vanuatu\", \"es\": \"Vanuatu\", \"fa\": \"وانواتو\", \"fr\": \"Vanuatu\", \"hr\": \"Vanuatu\", \"it\": \"Vanuatu\", \"ja\": \"バヌアツ\", \"kr\": \"바누아투\", \"nl\": \"Vanuatu\", \"pt\": \"Vanuatu\"}', -16.00000000, 167.00000000, '??', 'U+1F1FB U+1F1FA', 1, 'Q686', '2018-07-20 20:11:03', '2021-12-11 13:45:47'),
(238, 'Vatican City State (Holy See)', 'VAT', 'VA', '336', '379', 'Vatican City', 'EUR', 'Euro', '€', '.va', 'Vaticano', 'Europe', 'Southern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Vatican\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Vaticano\", \"cn\": \"梵蒂冈\", \"de\": \"Heiliger Stuhl\", \"es\": \"Santa Sede\", \"fa\": \"سریر مقدس\", \"fr\": \"voir Saint\", \"hr\": \"Sveta Stolica\", \"it\": \"Santa Sede\", \"ja\": \"聖座\", \"kr\": \"바티칸 시국\", \"nl\": \"Heilige Stoel\", \"pt\": \"Vaticano\"}', 41.90000000, 12.45000000, '??', 'U+1F1FB U+1F1E6', 1, 'Q237', '2018-07-20 20:11:03', '2021-12-11 13:32:24'),
(239, 'Venezuela', 'VEN', 'VE', '862', '58', 'Caracas', 'VEF', 'Bolívar', 'Bs', '.ve', 'Venezuela', 'Americas', 'South America', '[{\"tzName\": \"Venezuelan Standard Time\", \"zoneName\": \"America/Caracas\", \"gmtOffset\": -14400, \"abbreviation\": \"VET\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Venezuela\", \"cn\": \"委内瑞拉\", \"de\": \"Venezuela\", \"es\": \"Venezuela\", \"fa\": \"ونزوئلا\", \"fr\": \"Venezuela\", \"hr\": \"Venezuela\", \"it\": \"Venezuela\", \"ja\": \"ベネズエラ・ボリバル共和国\", \"kr\": \"베네수엘라\", \"nl\": \"Venezuela\", \"pt\": \"Venezuela\"}', 8.00000000, -66.00000000, '??', 'U+1F1FB U+1F1EA', 1, 'Q717', '2018-07-20 20:11:03', '2021-12-11 13:46:04'),
(240, 'Vietnam', 'VNM', 'VN', '704', '84', 'Hanoi', 'VND', 'Vietnamese đồng', '₫', '.vn', 'Việt Nam', 'Asia', 'South-Eastern Asia', '[{\"tzName\": \"Indochina Time\", \"zoneName\": \"Asia/Ho_Chi_Minh\", \"gmtOffset\": 25200, \"abbreviation\": \"ICT\", \"gmtOffsetName\": \"UTC+07:00\"}]', '{\"br\": \"Vietnã\", \"cn\": \"越南\", \"de\": \"Vietnam\", \"es\": \"Vietnam\", \"fa\": \"ویتنام\", \"fr\": \"Viêt Nam\", \"hr\": \"Vijetnam\", \"it\": \"Vietnam\", \"ja\": \"ベトナム\", \"kr\": \"베트남\", \"nl\": \"Vietnam\", \"pt\": \"Vietname\"}', 16.16666666, 107.83333333, '??', 'U+1F1FB U+1F1F3', 1, 'Q881', '2018-07-20 20:11:03', '2021-12-11 13:46:14'),
(241, 'Virgin Islands (British)', 'VGB', 'VG', '092', '+1-284', 'Road Town', 'USD', 'United States dollar', '$', '.vg', 'British Virgin Islands', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Tortola\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Ilhas Virgens Britânicas\", \"cn\": \"圣文森特和格林纳丁斯\", \"de\": \"Britische Jungferninseln\", \"es\": \"Islas Vírgenes del Reino Unido\", \"fa\": \"جزایر ویرجین بریتانیا\", \"fr\": \"Îles Vierges britanniques\", \"hr\": \"Britanski Djevičanski Otoci\", \"it\": \"Isole Vergini Britanniche\", \"ja\": \"イギリス領ヴァージン諸島\", \"kr\": \"영국령 버진아일랜드\", \"nl\": \"Britse Maagdeneilanden\", \"pt\": \"Ilhas Virgens Britânicas\"}', 18.43138300, -64.62305000, '??', 'U+1F1FB U+1F1EC', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:36:33'),
(242, 'Virgin Islands (US)', 'VIR', 'VI', '850', '+1-340', 'Charlotte Amalie', 'USD', 'United States dollar', '$', '.vi', 'United States Virgin Islands', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/St_Thomas\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Ilhas Virgens Americanas\", \"cn\": \"维尔京群岛（美国）\", \"de\": \"Amerikanische Jungferninseln\", \"es\": \"Islas Vírgenes de los Estados Unidos\", \"fa\": \"جزایر ویرجین آمریکا\", \"fr\": \"Îles Vierges des États-Unis\", \"it\": \"Isole Vergini americane\", \"ja\": \"アメリカ領ヴァージン諸島\", \"kr\": \"미국령 버진아일랜드\", \"nl\": \"Verenigde Staten Maagdeneilanden\", \"pt\": \"Ilhas Virgens Americanas\"}', 18.34000000, -64.93000000, '??', 'U+1F1FB U+1F1EE', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:46:20'),
(243, 'Wallis And Futuna Islands', 'WLF', 'WF', '876', '681', 'Mata Utu', 'XPF', 'CFP franc', '₣', '.wf', 'Wallis et Futuna', 'Oceania', 'Polynesia', '[{\"tzName\": \"Wallis & Futuna Time\", \"zoneName\": \"Pacific/Wallis\", \"gmtOffset\": 43200, \"abbreviation\": \"WFT\", \"gmtOffsetName\": \"UTC+12:00\"}]', '{\"br\": \"Wallis e Futuna\", \"cn\": \"瓦利斯群岛和富图纳群岛\", \"de\": \"Wallis und Futuna\", \"es\": \"Wallis y Futuna\", \"fa\": \"والیس و فوتونا\", \"fr\": \"Wallis-et-Futuna\", \"hr\": \"Wallis i Fortuna\", \"it\": \"Wallis e Futuna\", \"ja\": \"ウォリス・フツナ\", \"kr\": \"왈리스 푸투나\", \"nl\": \"Wallis en Futuna\", \"pt\": \"Wallis e Futuna\"}', -13.30000000, -176.20000000, '??', 'U+1F1FC U+1F1EB', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:46:25'),
(244, 'Western Sahara', 'ESH', 'EH', '732', '212', 'El-Aaiun', 'MAD', 'Moroccan Dirham', 'MAD', '.eh', 'الصحراء الغربية', 'Africa', 'Northern Africa', '[{\"tzName\": \"Western European Summer Time\", \"zoneName\": \"Africa/El_Aaiun\", \"gmtOffset\": 3600, \"abbreviation\": \"WEST\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"br\": \"Saara Ocidental\", \"cn\": \"西撒哈拉\", \"de\": \"Westsahara\", \"es\": \"Sahara Occidental\", \"fa\": \"جمهوری دموکراتیک عربی صحرا\", \"fr\": \"Sahara Occidental\", \"hr\": \"Zapadna Sahara\", \"it\": \"Sahara Occidentale\", \"ja\": \"西サハラ\", \"kr\": \"서사하라\", \"nl\": \"Westelijke Sahara\", \"pt\": \"Saara Ocidental\"}', 24.50000000, -13.00000000, '??', 'U+1F1EA U+1F1ED', 1, NULL, '2018-07-20 20:11:03', '2021-12-11 13:46:40'),
(245, 'Yemen', 'YEM', 'YE', '887', '967', 'Sanaa', 'YER', 'Yemeni rial', '﷼', '.ye', 'اليَمَن', 'Asia', 'Western Asia', '[{\"tzName\": \"Arabia Standard Time\", \"zoneName\": \"Asia/Aden\", \"gmtOffset\": 10800, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC+03:00\"}]', '{\"br\": \"Iêmen\", \"cn\": \"也门\", \"de\": \"Jemen\", \"es\": \"Yemen\", \"fa\": \"یمن\", \"fr\": \"Yémen\", \"hr\": \"Jemen\", \"it\": \"Yemen\", \"ja\": \"イエメン\", \"kr\": \"예멘\", \"nl\": \"Jemen\", \"pt\": \"Iémen\"}', 15.00000000, 48.00000000, '??', 'U+1F1FE U+1F1EA', 1, 'Q805', '2018-07-20 20:11:03', '2021-12-11 13:46:48'),
(246, 'Zambia', 'ZMB', 'ZM', '894', '260', 'Lusaka', 'ZMW', 'Zambian kwacha', 'ZK', '.zm', 'Zambia', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Central Africa Time\", \"zoneName\": \"Africa/Lusaka\", \"gmtOffset\": 7200, \"abbreviation\": \"CAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Zâmbia\", \"cn\": \"赞比亚\", \"de\": \"Sambia\", \"es\": \"Zambia\", \"fa\": \"زامبیا\", \"fr\": \"Zambie\", \"hr\": \"Zambija\", \"it\": \"Zambia\", \"ja\": \"ザンビア\", \"kr\": \"잠비아\", \"nl\": \"Zambia\", \"pt\": \"Zâmbia\"}', -15.00000000, 30.00000000, '??', 'U+1F1FF U+1F1F2', 1, 'Q953', '2018-07-20 20:11:03', '2021-12-11 13:46:53'),
(247, 'Zimbabwe', 'ZWE', 'ZW', '716', '263', 'Harare', 'ZWL', 'Zimbabwe Dollar', '$', '.zw', 'Zimbabwe', 'Africa', 'Eastern Africa', '[{\"tzName\": \"Central Africa Time\", \"zoneName\": \"Africa/Harare\", \"gmtOffset\": 7200, \"abbreviation\": \"CAT\", \"gmtOffsetName\": \"UTC+02:00\"}]', '{\"br\": \"Zimbabwe\", \"cn\": \"津巴布韦\", \"de\": \"Simbabwe\", \"es\": \"Zimbabue\", \"fa\": \"زیمباوه\", \"fr\": \"Zimbabwe\", \"hr\": \"Zimbabve\", \"it\": \"Zimbabwe\", \"ja\": \"ジンバブエ\", \"kr\": \"짐바브웨\", \"nl\": \"Zimbabwe\", \"pt\": \"Zimbabué\"}', -20.00000000, 30.00000000, '??', 'U+1F1FF U+1F1FC', 1, 'Q954', '2018-07-20 20:11:03', '2021-12-11 13:47:10'),
(248, 'Kosovo', 'XKX', 'XK', '926', '383', 'Pristina', 'EUR', 'Euro', '€', '.xk', 'Republika e Kosovës', 'Europe', 'Eastern Europe', '[{\"tzName\": \"Central European Time\", \"zoneName\": \"Europe/Belgrade\", \"gmtOffset\": 3600, \"abbreviation\": \"CET\", \"gmtOffsetName\": \"UTC+01:00\"}]', '{\"cn\": \"科索沃\", \"kr\": \"코소보\"}', 42.56129090, 20.34030350, '??', 'U+1F1FD U+1F1F0', 1, 'Q1246', '2020-08-15 15:33:50', '2021-12-11 13:26:38');
INSERT INTO `countries` (`id`, `name`, `iso3`, `iso2`, `numeric_code`, `phonecode`, `capital`, `currency`, `currency_name`, `currency_symbol`, `tld`, `native`, `region`, `subregion`, `timezones`, `translations`, `latitude`, `longitude`, `emoji`, `emojiU`, `flag`, `wikiDataId`, `created_at`, `updated_at`) VALUES
(249, 'Curaçao', 'CUW', 'CW', '531', '599', 'Willemstad', 'ANG', 'Netherlands Antillean guilder', 'ƒ', '.cw', 'Curaçao', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Curacao\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Curaçao\", \"cn\": \"库拉索\", \"de\": \"Curaçao\", \"fa\": \"کوراسائو\", \"fr\": \"Curaçao\", \"it\": \"Curaçao\", \"kr\": \"퀴라소\", \"nl\": \"Curaçao\", \"pt\": \"Curaçao\"}', 12.11666700, -68.93333300, '??', 'U+1F1E8 U+1F1FC', 1, 'Q25279', '2020-10-25 14:54:20', '2021-12-11 13:01:45'),
(250, 'Sint Maarten (Dutch part)', 'SXM', 'SX', '534', '1721', 'Philipsburg', 'ANG', 'Netherlands Antillean guilder', 'ƒ', '.sx', 'Sint Maarten', 'Americas', 'Caribbean', '[{\"tzName\": \"Atlantic Standard Time\", \"zoneName\": \"America/Anguilla\", \"gmtOffset\": -14400, \"abbreviation\": \"AST\", \"gmtOffsetName\": \"UTC-04:00\"}]', '{\"br\": \"Sint Maarten\", \"cn\": \"圣马丁岛（荷兰部分）\", \"de\": \"Sint Maarten (niederl. Teil)\", \"fa\": \"سینت مارتن\", \"fr\": \"Saint Martin (partie néerlandaise)\", \"it\": \"Saint Martin (parte olandese)\", \"kr\": \"신트마르턴\", \"nl\": \"Sint Maarten\", \"pt\": \"São Martinho\"}', 18.03333300, -63.05000000, '??', 'U+1F1F8 U+1F1FD', 1, 'Q26273', '2020-12-05 13:03:39', '2021-12-11 13:41:24');

-- --------------------------------------------------------

--
-- Table structure for table `custom_product_fields`
--

CREATE TABLE `custom_product_fields` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_product_sections`
--

CREATE TABLE `custom_product_sections` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_product_section_field`
--

CREATE TABLE `custom_product_section_field` (
  `id` bigint UNSIGNED NOT NULL,
  `custom_product_section_id` bigint UNSIGNED NOT NULL,
  `custom_product_field_id` bigint UNSIGNED NOT NULL,
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_boys`
--

CREATE TABLE `delivery_boys` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `delivery_zone_id` bigint UNSIGNED DEFAULT NULL,
  `full_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `driver_license` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `driver_license_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vehicle_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vehicle_registration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verification_status` enum('pending','rejected','verified') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `verification_remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_boy_assignments`
--

CREATE TABLE `delivery_boy_assignments` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `delivery_boy_id` bigint UNSIGNED NOT NULL,
  `order_item_id` bigint UNSIGNED DEFAULT NULL,
  `return_id` bigint UNSIGNED DEFAULT NULL,
  `assignment_type` enum('delivery','return_pickup') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'delivery' COMMENT 'delivery, pickup',
  `assigned_at` timestamp NOT NULL,
  `status` enum('assigned','in_progress','completed','canceled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'assigned',
  `base_fee` decimal(10,2) DEFAULT NULL,
  `per_store_pickup_fee` decimal(10,2) DEFAULT NULL,
  `distance_based_fee` decimal(10,2) DEFAULT NULL,
  `per_order_incentive` decimal(10,2) DEFAULT NULL,
  `total_earnings` decimal(10,2) DEFAULT NULL,
  `payment_status` enum('pending','paid') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `cod_cash_collected` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT 'Cash collected by delivery boy for COD orders',
  `cod_cash_submitted` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT 'Cash submitted by delivery boy to admin',
  `cod_submission_status` enum('pending','submitted','partially_submitted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT 'Status of cash submission to admin',
  `paid_at` timestamp NULL DEFAULT NULL,
  `transaction_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_boy_cash_transactions`
--

CREATE TABLE `delivery_boy_cash_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `delivery_boy_assignment_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `delivery_boy_id` bigint UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `transaction_type` enum('collected','submitted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_date` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_boy_locations`
--

CREATE TABLE `delivery_boy_locations` (
  `id` bigint UNSIGNED NOT NULL,
  `delivery_boy_id` bigint UNSIGNED NOT NULL,
  `latitude` decimal(10,8) NOT NULL,
  `longitude` decimal(11,8) NOT NULL,
  `recorded_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_boy_withdrawal_requests`
--

CREATE TABLE `delivery_boy_withdrawal_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `delivery_boy_id` bigint UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL COMMENT 'Amount requested for withdrawal',
  `status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `request_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'Note from delivery boy',
  `admin_remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'Remark from admin',
  `processed_at` timestamp NULL DEFAULT NULL COMMENT 'When the request was processed',
  `processed_by` bigint UNSIGNED DEFAULT NULL COMMENT 'Admin who processed the request',
  `transaction_id` bigint UNSIGNED DEFAULT NULL COMMENT 'Related wallet transaction ID',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_feedback`
--

CREATE TABLE `delivery_feedback` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `delivery_boy_id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `rating` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_time_slots`
--

CREATE TABLE `delivery_time_slots` (
  `id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `end_time` timestamp NULL DEFAULT NULL,
  `max_orders` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_zones`
--

CREATE TABLE `delivery_zones` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `center_latitude` decimal(10,8) NOT NULL,
  `center_longitude` decimal(11,8) NOT NULL,
  `radius_km` double NOT NULL,
  `rush_delivery_time_per_km` int DEFAULT NULL,
  `rush_delivery_charges` int DEFAULT NULL,
  `delivery_time_per_km` int NOT NULL,
  `regular_delivery_charges` int NOT NULL,
  `free_delivery_amount` int DEFAULT NULL,
  `distance_based_delivery_charges` int DEFAULT NULL,
  `per_store_drop_off_fee` int DEFAULT NULL,
  `handling_charges` int DEFAULT NULL,
  `delivery_boy_base_fee` decimal(10,2) DEFAULT NULL,
  `delivery_boy_per_store_pickup_fee` decimal(10,2) DEFAULT NULL,
  `delivery_boy_distance_based_fee` decimal(10,2) DEFAULT NULL,
  `delivery_boy_per_order_incentive` decimal(10,2) DEFAULT NULL,
  `buffer_time` int NOT NULL,
  `boundary_json` json DEFAULT NULL,
  `rush_delivery_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `delivery_zones`
--

INSERT INTO `delivery_zones` (`id`, `name`, `slug`, `center_latitude`, `center_longitude`, `radius_km`, `rush_delivery_time_per_km`, `rush_delivery_charges`, `delivery_time_per_km`, `regular_delivery_charges`, `free_delivery_amount`, `distance_based_delivery_charges`, `per_store_drop_off_fee`, `handling_charges`, `delivery_boy_base_fee`, `delivery_boy_per_store_pickup_fee`, `delivery_boy_distance_based_fee`, `delivery_boy_per_order_incentive`, `buffer_time`, `boundary_json`, `rush_delivery_enabled`, `status`, `created_at`, `updated_at`) VALUES
(1, 'indore', 'indore-1', 22.70211615, 75.90201444, 45.095, 5, 5, 2, 10, 100, 10, 10, 10, 10.00, 10.00, 10.00, 10.00, 1, '[{\"lat\": 22.886833142134613, \"lng\": 75.87454861494142}, {\"lat\": 22.86152721588557, \"lng\": 76.02286404462892}, {\"lat\": 22.72479387052868, \"lng\": 76.11624783369142}, {\"lat\": 22.592995422055335, \"lng\": 76.07230252119142}, {\"lat\": 22.567635071585908, \"lng\": 75.95145291181642}, {\"lat\": 22.567635071585908, \"lng\": 75.81412381025392}, {\"lat\": 22.713393241223375, \"lng\": 75.46256131025392}]', 1, 'active', '2026-06-10 09:39:30', '2026-06-13 13:43:51'),
(2, 'Phyllis Riggs', 'phyllis-riggs', 40.76584516, -73.98145911, 1.125, 3, 31, 75, 44, 35, 48, 82, 54, 41.00, 52.00, 36.00, 98.00, 66, '[{\"lat\": 40.77060690496238, \"lng\": -73.99199482543946}, {\"lat\": 40.770086885571864, \"lng\": -73.96933552368165}, {\"lat\": 40.76293620626522, \"lng\": -73.97294041259767}, {\"lat\": 40.75975065596196, \"lng\": -73.99156567199708}]', 1, 'active', '2026-06-13 13:32:55', '2026-06-13 13:32:55'),
(3, 'Tamara Serrano', 'tamara-serrano', 40.77146686, -73.95694547, 0.318, 53, 42, 0, 25, 93, 53, 76, 16, 82.00, 86.00, 96.00, 95.00, 17, '[{\"lat\": 40.77151692910302, \"lng\": -73.95955082519532}, {\"lat\": 40.77365187491082, \"lng\": -73.95669937133789}, {\"lat\": 40.76923178293146, \"lng\": -73.95458620797605}]', 1, 'active', '2026-06-13 13:46:46', '2026-06-13 13:46:46'),
(4, 'Warren Russo', 'warren-russo', 40.77257627, -73.99835986, 0.316, 30, 71, 72, 64, 98, 14, 52, 80, 94.00, 93.00, 99.00, 59.00, 37, '[{\"lat\": 40.77159218162967, \"lng\": -73.99957653647317}, {\"lat\": 40.77247098904824, \"lng\": -73.99985688596625}, {\"lat\": 40.77507095201081, \"lng\": -73.9965524044599}, {\"lat\": 40.77117096941307, \"lng\": -73.99745362668891}]', 0, 'inactive', '2026-07-03 12:16:36', '2026-07-03 12:16:36');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint UNSIGNED NOT NULL,
  `question` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `featured_sections`
--

CREATE TABLE `featured_sections` (
  `id` bigint UNSIGNED NOT NULL,
  `scope_type` enum('global','category') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'global',
  `scope_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `style` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `background_type` enum('image','color') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `background_color` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `text_color` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#000000',
  `section_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `featured_sections`
--

INSERT INTO `featured_sections` (`id`, `scope_type`, `scope_id`, `title`, `slug`, `short_description`, `style`, `background_type`, `background_color`, `text_color`, `section_type`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'global', NULL, 'Newly Added', 'newly-added', 'test', 'with_background', NULL, '#000000', '#000000', 'newly_added', 0, 'active', '2026-06-13 13:40:30', '2026-06-13 13:41:22'),
(2, 'global', NULL, 'Top Rated', 'top-rated', 'test', 'with_background', NULL, '#000000', '#000000', 'top_rated', 0, 'active', '2026-06-13 13:41:55', '2026-06-13 13:41:55'),
(3, 'category', 3, 'Featured', 'featured', NULL, 'with_background', NULL, '#000000', '#000000', 'featured', 0, 'active', '2026-06-13 13:43:45', '2026-06-13 13:43:45');

-- --------------------------------------------------------

--
-- Table structure for table `following_sellers`
--

CREATE TABLE `following_sellers` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `seller_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_seller_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gift_cards`
--

CREATE TABLE `gift_cards` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `title` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `barcode` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `end_time` timestamp NULL DEFAULT NULL,
  `minimum_order_amount` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) NOT NULL,
  `used` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `global_product_attributes`
--

CREATE TABLE `global_product_attributes` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(350) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `swatche_type` enum('text','color','image') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `global_product_attributes`
--

INSERT INTO `global_product_attributes` (`id`, `seller_id`, `title`, `slug`, `label`, `swatche_type`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Size', 'size', 'Size', 'text', NULL, '2026-06-10 11:16:04', '2026-06-10 11:16:04'),
(2, 1, 'weight', 'weight', 'weight', 'text', NULL, '2026-06-10 11:17:09', '2026-06-10 11:17:09');

-- --------------------------------------------------------

--
-- Table structure for table `global_product_attribute_values`
--

CREATE TABLE `global_product_attribute_values` (
  `id` bigint UNSIGNED NOT NULL,
  `global_attribute_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `swatche_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `global_product_attribute_values`
--

INSERT INTO `global_product_attribute_values` (`id`, `global_attribute_id`, `title`, `swatche_value`, `created_at`, `updated_at`) VALUES
(1, 1, 'M', 'M', '2026-06-10 11:16:52', '2026-06-10 11:16:52'),
(2, 1, 'L', 'L', '2026-06-10 11:16:52', '2026-06-10 11:16:52'),
(3, 1, 'XL', 'XL', '2026-06-10 11:16:52', '2026-06-10 11:16:52'),
(4, 2, '1KG', '1KG', '2026-06-10 11:17:42', '2026-06-10 11:17:42'),
(5, 2, '500G', '500G', '2026-06-10 11:17:42', '2026-06-10 11:17:42'),
(6, 2, '250G', '250G', '2026-06-10 11:17:42', '2026-06-10 11:17:42');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"f30aab83-f551-4a11-b3f1-bed07395eaea\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"ad804441-7c7c-4a19-9fcb-2550fbed7d82\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781089997,\"delay\":null}', 0, NULL, 1781089997, 1781089997),
(2, 'default', '{\"uuid\":\"6ae08059-6118-4a15-beb0-9ea14523507b\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"ad804441-7c7c-4a19-9fcb-2550fbed7d82\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781089997,\"delay\":null}', 0, NULL, 1781089997, 1781089997),
(3, 'default', '{\"uuid\":\"21474b6a-0ebc-4adc-80ae-7548622e95d9\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"ad804441-7c7c-4a19-9fcb-2550fbed7d82\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1781089997,\"delay\":null}', 0, NULL, 1781089997, 1781089997),
(4, 'default', '{\"uuid\":\"63a2ae02-1755-494a-83e6-59ce9533e44d\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"01733749-d415-417d-95fa-24b8a574f310\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781089997,\"delay\":null}', 0, NULL, 1781089997, 1781089997),
(5, 'default', '{\"uuid\":\"f4fc268c-16e2-4ee4-9c05-23886a957698\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"01733749-d415-417d-95fa-24b8a574f310\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781089997,\"delay\":null}', 0, NULL, 1781089997, 1781089997),
(6, 'default', '{\"uuid\":\"fad3da6c-1fb1-4331-b32e-440faada4a74\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"01733749-d415-417d-95fa-24b8a574f310\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1781089997,\"delay\":null}', 0, NULL, 1781089997, 1781089997),
(7, 'default', '{\"uuid\":\"47c218e2-2385-4eee-a947-ec8dbfe44964\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"3059da85-a93b-4646-97fb-660a02709800\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(8, 'default', '{\"uuid\":\"8d2011e7-08d0-4a61-8952-c7dc80755c50\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"3059da85-a93b-4646-97fb-660a02709800\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(9, 'default', '{\"uuid\":\"b87742d2-c979-400c-b3de-d7752c3809e8\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"3059da85-a93b-4646-97fb-660a02709800\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(10, 'default', '{\"uuid\":\"a35ff96c-d754-4134-9649-a05983b02bb0\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"e78f1a88-b060-47c1-9afd-d2db9b42c950\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(11, 'default', '{\"uuid\":\"c179abe9-7581-42f3-9561-dd0e00dc546f\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"e78f1a88-b060-47c1-9afd-d2db9b42c950\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(12, 'default', '{\"uuid\":\"b4d9bf91-a45b-45f8-8e7b-2e2613727665\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"e78f1a88-b060-47c1-9afd-d2db9b42c950\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(13, 'default', '{\"uuid\":\"25480f2d-e244-41f7-ae39-2109f9487523\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:13:\\\"oldVisibility\\\";E:47:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:DRAFT\\\";s:13:\\\"newVisibility\\\";E:49:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:VISIBLE\\\";s:2:\\\"id\\\";s:36:\\\"d936b2ec-98ef-4084-86b5-0db3d5d9bdd2\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(14, 'default', '{\"uuid\":\"3b2c9fbe-5a7f-4f1b-b560-f5fba1b37a3d\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:13:\\\"oldVisibility\\\";E:47:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:DRAFT\\\";s:13:\\\"newVisibility\\\";E:49:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:VISIBLE\\\";s:2:\\\"id\\\";s:36:\\\"d936b2ec-98ef-4084-86b5-0db3d5d9bdd2\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(15, 'default', '{\"uuid\":\"37e4c5ac-93a3-448c-b40f-918fce5b22fa\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:13:\\\"oldVisibility\\\";E:47:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:DRAFT\\\";s:13:\\\"newVisibility\\\";E:49:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:VISIBLE\\\";s:2:\\\"id\\\";s:36:\\\"d936b2ec-98ef-4084-86b5-0db3d5d9bdd2\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1781090097,\"delay\":null}', 0, NULL, 1781090097, 1781090097),
(16, 'default', '{\"uuid\":\"a918e678-cb1a-4fbe-8a17-d3a9f039ab41\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781099757,\"delay\":null}', 0, NULL, 1781099757, 1781099757),
(17, 'default', '{\"uuid\":\"0b70e130-495f-4889-8244-50638f48c584\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:48:\\\"App\\\\Listeners\\\\Product\\\\ProductCreatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:37:\\\"App\\\\Events\\\\Product\\\\ProductAfterCreate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781099764,\"delay\":null}', 0, NULL, 1781099764, 1781099764),
(18, 'default', '{\"uuid\":\"2d8c954f-e3ff-4c86-b1e9-51453253b984\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781349479,\"delay\":null}', 0, NULL, 1781349479, 1781349479),
(19, 'default', '{\"uuid\":\"831c7173-ca5d-4360-bca9-0ee8e17ca77a\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781349916,\"delay\":null}', 0, NULL, 1781349916, 1781349916),
(20, 'default', '{\"uuid\":\"3af9a48b-50a0-43c5-a7b5-aa26d25dac9f\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:4;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781350471,\"delay\":null}', 0, NULL, 1781350471, 1781350471),
(21, 'default', '{\"uuid\":\"7c648ed0-1741-4654-a53c-f3e5b7a9e193\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:5;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781350619,\"delay\":null}', 0, NULL, 1781350619, 1781350619),
(22, 'default', '{\"uuid\":\"23104641-f3a7-4041-98c0-5b2203ff9f7f\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781350737,\"delay\":null}', 0, NULL, 1781350737, 1781350737),
(23, 'default', '{\"uuid\":\"a7aec235-5d8e-472a-8b55-b6e77d1500cf\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:7;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781350917,\"delay\":null}', 0, NULL, 1781350917, 1781350917),
(24, 'default', '{\"uuid\":\"2abee98d-3c93-4a44-aac7-1c4efa5a56ca\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:8;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781351250,\"delay\":null}', 0, NULL, 1781351250, 1781351250),
(25, 'default', '{\"uuid\":\"6e656bc9-fad9-4eb7-bb50-bb952ff69078\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781351787,\"delay\":null}', 0, NULL, 1781351787, 1781351787),
(26, 'default', '{\"uuid\":\"36c73c66-34d5-483b-ac3f-8afec5307751\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781351928,\"delay\":null}', 0, NULL, 1781351928, 1781351928),
(27, 'default', '{\"uuid\":\"8256585b-fe23-4c74-be73-e1cea86b13f2\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1781352041,\"delay\":null}', 0, NULL, 1781352041, 1781352041),
(28, 'default', '{\"uuid\":\"df27b410-62cd-42c8-b36f-d35b2613f7b1\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:11;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1783060676,\"delay\":null}', 0, NULL, 1783060676, 1783060676),
(29, 'default', '{\"uuid\":\"73b12367-c056-4140-9a9f-8beed3fb07d6\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:48:\\\"App\\\\Listeners\\\\Product\\\\ProductCreatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:37:\\\"App\\\\Events\\\\Product\\\\ProductAfterCreate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:11;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1783060676,\"delay\":null}', 0, NULL, 1783060676, 1783060676),
(30, 'default', '{\"uuid\":\"a29811e1-80c1-4b82-b937-133752e1de3a\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:6:\\\"online\\\";s:9:\\\"newStatus\\\";s:7:\\\"offline\\\";s:2:\\\"id\\\";s:36:\\\"bce7c5e5-4e43-412d-aa68-c60edcfb26c5\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783070794,\"delay\":null}', 0, NULL, 1783070794, 1783070794),
(31, 'default', '{\"uuid\":\"9176285f-f7c0-4cfb-a6e6-8f29b947edee\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:6:\\\"online\\\";s:9:\\\"newStatus\\\";s:7:\\\"offline\\\";s:2:\\\"id\\\";s:36:\\\"bce7c5e5-4e43-412d-aa68-c60edcfb26c5\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783070794,\"delay\":null}', 0, NULL, 1783070794, 1783070794);
INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(32, 'default', '{\"uuid\":\"2dfde8a0-cd28-4e78-af12-b7ee36c5c625\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:6:\\\"online\\\";s:9:\\\"newStatus\\\";s:7:\\\"offline\\\";s:2:\\\"id\\\";s:36:\\\"bce7c5e5-4e43-412d-aa68-c60edcfb26c5\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783070794,\"delay\":null}', 0, NULL, 1783070794, 1783070794),
(33, 'default', '{\"uuid\":\"176d6269-5ad0-4086-9359-33dbcba058c1\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:7:\\\"offline\\\";s:9:\\\"newStatus\\\";s:6:\\\"online\\\";s:2:\\\"id\\\";s:36:\\\"d3900a8a-3a17-48b2-bbab-f6061746487e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783070799,\"delay\":null}', 0, NULL, 1783070799, 1783070799),
(34, 'default', '{\"uuid\":\"f017101a-80cc-417b-873c-3f668982cf60\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:7:\\\"offline\\\";s:9:\\\"newStatus\\\";s:6:\\\"online\\\";s:2:\\\"id\\\";s:36:\\\"d3900a8a-3a17-48b2-bbab-f6061746487e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783070799,\"delay\":null}', 0, NULL, 1783070799, 1783070799),
(35, 'default', '{\"uuid\":\"2ed0bd7e-60ca-4b7f-b162-cf1cb9516fb4\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:7:\\\"offline\\\";s:9:\\\"newStatus\\\";s:6:\\\"online\\\";s:2:\\\"id\\\";s:36:\\\"d3900a8a-3a17-48b2-bbab-f6061746487e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783070799,\"delay\":null}', 0, NULL, 1783070799, 1783070799),
(36, 'default', '{\"uuid\":\"f79d58d6-6eaa-401d-8f6d-f8f2720720c7\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:6:\\\"online\\\";s:9:\\\"newStatus\\\";s:7:\\\"offline\\\";s:2:\\\"id\\\";s:36:\\\"7ba681df-e1a6-4fec-8bc5-9602cd05ef51\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783070802,\"delay\":null}', 0, NULL, 1783070802, 1783070802),
(37, 'default', '{\"uuid\":\"34011b16-518f-4659-b134-eae948bd8ae1\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:6:\\\"online\\\";s:9:\\\"newStatus\\\";s:7:\\\"offline\\\";s:2:\\\"id\\\";s:36:\\\"7ba681df-e1a6-4fec-8bc5-9602cd05ef51\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783070802,\"delay\":null}', 0, NULL, 1783070802, 1783070802),
(38, 'default', '{\"uuid\":\"e207ba64-165a-4bc7-987e-3e8e1ae2c9f9\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:6:\\\"online\\\";s:9:\\\"newStatus\\\";s:7:\\\"offline\\\";s:2:\\\"id\\\";s:36:\\\"7ba681df-e1a6-4fec-8bc5-9602cd05ef51\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783070802,\"delay\":null}', 0, NULL, 1783070802, 1783070802),
(39, 'default', '{\"uuid\":\"f75f07bd-dcd7-4210-b079-66e1ad7b07f1\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:7:\\\"offline\\\";s:9:\\\"newStatus\\\";s:6:\\\"online\\\";s:2:\\\"id\\\";s:36:\\\"6abc1479-9983-48fe-a3f6-42f21b0b73a7\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783071272,\"delay\":null}', 0, NULL, 1783071272, 1783071272),
(40, 'default', '{\"uuid\":\"71cdc4e6-fe5a-472b-9ab8-1916e1089b01\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:7:\\\"offline\\\";s:9:\\\"newStatus\\\";s:6:\\\"online\\\";s:2:\\\"id\\\";s:36:\\\"6abc1479-9983-48fe-a3f6-42f21b0b73a7\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783071272,\"delay\":null}', 0, NULL, 1783071272, 1783071272),
(41, 'default', '{\"uuid\":\"5bdf6c56-4c9c-4751-aa6f-a4b56dce36b2\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:7:\\\"offline\\\";s:9:\\\"newStatus\\\";s:6:\\\"online\\\";s:2:\\\"id\\\";s:36:\\\"6abc1479-9983-48fe-a3f6-42f21b0b73a7\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783071272,\"delay\":null}', 0, NULL, 1783071272, 1783071272),
(42, 'default', '{\"uuid\":\"08f8dd3d-a244-4c37-a80e-bd20ab76ef94\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:11;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1783086896,\"delay\":null}', 0, NULL, 1783086896, 1783086896),
(43, 'default', '{\"uuid\":\"33229624-e928-4d54-b518-0654426d03b3\",\"displayName\":\"App\\\\Notifications\\\\WalletTransactionOccurred\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\WalletTransactionOccurred\\\":2:{s:14:\\\"\\u0000*\\u0000transaction\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\WalletTransaction\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:4:\\\"user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"6c333818-acf2-43bb-b5ea-fd794cb09c85\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783317830,\"delay\":null}', 0, NULL, 1783317830, 1783317830),
(44, 'default', '{\"uuid\":\"ad10eaee-62a7-42c4-a776-5fd419f5fd40\",\"displayName\":\"App\\\\Notifications\\\\WalletTransactionOccurred\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\WalletTransactionOccurred\\\":2:{s:14:\\\"\\u0000*\\u0000transaction\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\WalletTransaction\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:4:\\\"user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"6c333818-acf2-43bb-b5ea-fd794cb09c85\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783317830,\"delay\":null}', 0, NULL, 1783317830, 1783317830),
(45, 'default', '{\"uuid\":\"2b8844a3-2d4c-4635-86a4-02a6d533f787\",\"displayName\":\"App\\\\Notifications\\\\WalletTransactionOccurred\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:43:\\\"App\\\\Notifications\\\\WalletTransactionOccurred\\\":2:{s:14:\\\"\\u0000*\\u0000transaction\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:28:\\\"App\\\\Models\\\\WalletTransaction\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:1:{i:0;s:4:\\\"user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"6c333818-acf2-43bb-b5ea-fd794cb09c85\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783317830,\"delay\":null}', 0, NULL, 1783317830, 1783317830),
(46, 'default', '{\"uuid\":\"d1f0c886-55a2-46b0-96f3-678954c8dbce\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"2bfb2624-fa76-489f-9c8d-ee642b65b045\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783318803,\"delay\":null}', 0, NULL, 1783318803, 1783318803),
(47, 'default', '{\"uuid\":\"90ab9285-a3be-4561-9d34-8422acc1565d\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"2bfb2624-fa76-489f-9c8d-ee642b65b045\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783318803,\"delay\":null}', 0, NULL, 1783318803, 1783318803),
(48, 'default', '{\"uuid\":\"f40f90a5-b4ed-4f17-9a96-c57603fa880d\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"2bfb2624-fa76-489f-9c8d-ee642b65b045\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783318803,\"delay\":null}', 0, NULL, 1783318803, 1783318803),
(49, 'default', '{\"uuid\":\"e4dc066a-f579-4225-bb83-37ed4b7041f9\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b70328eb-b5ec-4e9e-b5af-5a6665a38d24\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783318803,\"delay\":null}', 0, NULL, 1783318803, 1783318803),
(50, 'default', '{\"uuid\":\"ee168bfe-2dac-45a0-a448-dc767af15ab1\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b70328eb-b5ec-4e9e-b5af-5a6665a38d24\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783318803,\"delay\":null}', 0, NULL, 1783318803, 1783318803),
(51, 'default', '{\"uuid\":\"e20b4232-2001-44fb-8c63-a93d20cde988\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:51:\\\"App\\\\Notifications\\\\Store\\\\NewStoreCreatedNotification\\\":2:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"b70328eb-b5ec-4e9e-b5af-5a6665a38d24\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783318803,\"delay\":null}', 0, NULL, 1783318803, 1783318803),
(52, 'default', '{\"uuid\":\"f7531243-2538-4fd4-ab39-6dfc961bd89d\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:54:\\\"App\\\\Listeners\\\\Product\\\\ProductStatusUpdatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:43:\\\"App\\\\Events\\\\Product\\\\ProductStatusAfterUpdate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1783320243,\"delay\":null}', 0, NULL, 1783320243, 1783320243),
(53, 'default', '{\"uuid\":\"0e92d828-f6f5-4a21-9b9e-6ec5ccd8338e\",\"displayName\":\"App\\\\Listeners\\\\Product\\\\ProductCreatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Events\\\\CallQueuedListener\",\"command\":\"O:36:\\\"Illuminate\\\\Events\\\\CallQueuedListener\\\":26:{s:5:\\\"class\\\";s:48:\\\"App\\\\Listeners\\\\Product\\\\ProductCreatedNotification\\\";s:6:\\\"method\\\";s:6:\\\"handle\\\";s:4:\\\"data\\\";a:1:{i:0;O:37:\\\"App\\\\Events\\\\Product\\\\ProductAfterCreate\\\":1:{s:7:\\\"product\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:18:\\\"App\\\\Models\\\\Product\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}}}s:5:\\\"tries\\\";N;s:13:\\\"maxExceptions\\\";N;s:7:\\\"backoff\\\";N;s:10:\\\"retryUntil\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"failOnTimeout\\\";b:0;s:17:\\\"shouldBeEncrypted\\\";b:0;s:14:\\\"shouldBeUnique\\\";b:0;s:29:\\\"shouldBeUniqueUntilProcessing\\\";b:0;s:8:\\\"uniqueId\\\";N;s:9:\\\"uniqueFor\\\";N;s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1783320243,\"delay\":null}', 0, NULL, 1783320243, 1783320243),
(54, 'default', '{\"uuid\":\"772e6934-fa9e-4993-9b21-f8ea94efb9ce\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"85d53771-1c25-43ed-8a82-1311f0813b5b\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783321360,\"delay\":null}', 0, NULL, 1783321360, 1783321360),
(55, 'default', '{\"uuid\":\"20178c6e-5efa-40ca-8935-b0cb8404c643\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"85d53771-1c25-43ed-8a82-1311f0813b5b\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783321360,\"delay\":null}', 0, NULL, 1783321360, 1783321360),
(56, 'default', '{\"uuid\":\"f07fc225-6fae-4ecc-8ebe-a3e864d1155d\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"85d53771-1c25-43ed-8a82-1311f0813b5b\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783321360,\"delay\":null}', 0, NULL, 1783321360, 1783321360),
(57, 'default', '{\"uuid\":\"e0441d45-3acd-485d-9f08-dd16b3148cf4\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"01d3de7c-edc8-4327-b347-fc49f1db7b0c\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783321360,\"delay\":null}', 0, NULL, 1783321360, 1783321360),
(58, 'default', '{\"uuid\":\"841333a2-20da-4c88-a5f7-011c1e9332d1\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"01d3de7c-edc8-4327-b347-fc49f1db7b0c\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783321360,\"delay\":null}', 0, NULL, 1783321360, 1783321360),
(59, 'default', '{\"uuid\":\"e9cbba82-aeab-42c7-9e80-6fac30a182e0\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:60:\\\"App\\\\Notifications\\\\Store\\\\StoreVerificationUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:9:\\\"oldStatus\\\";s:12:\\\"not_approved\\\";s:9:\\\"newStatus\\\";s:8:\\\"approved\\\";s:2:\\\"id\\\";s:36:\\\"01d3de7c-edc8-4327-b347-fc49f1db7b0c\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783321360,\"delay\":null}', 0, NULL, 1783321360, 1783321360),
(60, 'default', '{\"uuid\":\"1098945d-02c0-4eb8-b55f-53fe11e52086\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:13:\\\"oldVisibility\\\";E:47:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:DRAFT\\\";s:13:\\\"newVisibility\\\";E:49:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:VISIBLE\\\";s:2:\\\"id\\\";s:36:\\\"eb4a4bf6-e6f8-489d-831f-a8bb92c6c2dc\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1783321383,\"delay\":null}', 0, NULL, 1783321383, 1783321383),
(61, 'default', '{\"uuid\":\"94bda1cf-a76c-4fc9-95dc-3c7608f213ed\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:13:\\\"oldVisibility\\\";E:47:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:DRAFT\\\";s:13:\\\"newVisibility\\\";E:49:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:VISIBLE\\\";s:2:\\\"id\\\";s:36:\\\"eb4a4bf6-e6f8-489d-831f-a8bb92c6c2dc\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\",\"batchId\":null},\"createdAt\":1783321383,\"delay\":null}', 0, NULL, 1783321383, 1783321383),
(62, 'default', '{\"uuid\":\"52ab4706-7d86-4960-95d2-c8335ce2c0df\",\"displayName\":\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:54:\\\"App\\\\Notifications\\\\Store\\\\StoreStatusUpdatedNotification\\\":4:{s:5:\\\"store\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Store\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:2:{i:0;s:6:\\\"seller\\\";i:1;s:11:\\\"seller.user\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:13:\\\"oldVisibility\\\";E:47:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:DRAFT\\\";s:13:\\\"newVisibility\\\";E:49:\\\"App\\\\Enums\\\\Store\\\\StoreVisibilityStatusEnum:VISIBLE\\\";s:2:\\\"id\\\";s:36:\\\"eb4a4bf6-e6f8-489d-831f-a8bb92c6c2dc\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:32:\\\"App\\\\Broadcasting\\\\FirebaseChannel\\\";}}\",\"batchId\":null},\"createdAt\":1783321383,\"delay\":null}', 0, NULL, 1783321383, 1783321383);

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `collection_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disk` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversions_disk` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint UNSIGNED NOT NULL,
  `manipulations` json NOT NULL,
  `custom_properties` json NOT NULL,
  `generated_conversions` json NOT NULL,
  `responsive_images` json NOT NULL,
  `order_column` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media`
--

INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Seller', 1, 'dde05572-7399-4451-aa45-011ec8e1f8e8', 'business_license', 'bottega-logo', 'bottega-logo.png', 'image/png', 'public', 'public', 429330, '[]', '[]', '[]', '[]', 1, '2026-06-09 12:56:26', '2026-06-09 12:56:26'),
(2, 'App\\Models\\Seller', 1, '8e7c3070-9168-4286-84f0-6a8373cd11e4', 'articles_of_incorporation', 'bottega-logo', 'bottega-logo.png', 'image/png', 'public', 'public', 429330, '[]', '[]', '[]', '[]', 2, '2026-06-09 12:56:26', '2026-06-09 12:56:26'),
(3, 'App\\Models\\Seller', 1, '13909534-bb59-4c5d-b8da-a56c2beb2906', 'national_identity_card', 'bottega-logo', 'bottega-logo.png', 'image/png', 'public', 'public', 429330, '[]', '[]', '[]', '[]', 3, '2026-06-09 12:56:26', '2026-06-09 12:56:26'),
(4, 'App\\Models\\Seller', 1, '6cb07af4-9216-4bff-93b3-b7e3901de7bb', 'authorized_signature', 'bottega-logo', 'bottega-logo.png', 'image/png', 'public', 'public', 429330, '[]', '[]', '[]', '[]', 4, '2026-06-09 12:56:26', '2026-06-09 12:56:26'),
(6, 'App\\Models\\Brand', 1, '39e3d731-e7c5-4b90-94fe-cf8e76553006', 'brand', 'Skybags_Logo-2-247x150', 'Skybags_Logo-2-247x150.webp', 'image/webp', 'public', 'public', 9110, '[]', '[]', '[]', '[]', 2, '2026-06-10 09:43:00', '2026-06-10 09:43:00'),
(7, 'App\\Models\\Category', 1, '40bf1000-afda-4b86-b580-bb59bd4ce529', 'image', 'Fruits-and-Veggies-Category-8', 'Fruits-and-Veggies-Category-8.webp', 'image/webp', 'public', 'public', 30584, '[]', '[]', '[]', '[]', 1, '2026-06-10 09:57:39', '2026-06-10 09:57:39'),
(8, 'App\\Models\\Category', 2, 'b4001dbe-d0c3-4473-adbc-50c20d026d4d', 'image', 'stationery-books', 'stationery-books.webp', 'image/webp', 'public', 'public', 281996, '[]', '[]', '[]', '[]', 1, '2026-06-10 09:58:05', '2026-06-10 09:58:05'),
(13, 'App\\Models\\Category', 3, 'c7955716-8660-4200-9f13-6600d275c0ae', 'image', 'grocery-main', 'grocery-main.webp', 'image/webp', 'public', 'public', 39480, '[]', '[]', '[]', '[]', 1, '2026-06-10 10:16:15', '2026-06-10 10:16:15'),
(22, 'App\\Models\\Seller', 2, 'dc65c78c-67dc-4499-a2a8-b3bd465db4cb', 'business_license', 'scaled_1000000874', 'scaled_1000000874.jpg', 'image/jpeg', 'public', 'public', 73497, '[]', '[]', '[]', '[]', 13, '2026-06-10 10:17:55', '2026-06-10 10:17:55'),
(23, 'App\\Models\\Seller', 2, 'f0e85ccc-e400-4ed8-8387-13dc275948cf', 'articles_of_incorporation', 'scaled_1000000870', 'scaled_1000000870.jpg', 'image/jpeg', 'public', 'public', 105243, '[]', '[]', '[]', '[]', 14, '2026-06-10 10:17:55', '2026-06-10 10:17:55'),
(24, 'App\\Models\\Seller', 2, '082ecaa4-6213-47f2-8c02-daed668f045b', 'national_identity_card', 'scaled_1000000869', 'scaled_1000000869.jpg', 'image/jpeg', 'public', 'public', 55048, '[]', '[]', '[]', '[]', 15, '2026-06-10 10:17:55', '2026-06-10 10:17:55'),
(25, 'App\\Models\\Seller', 2, 'a99f00a7-0838-4155-90a0-7b70c3ffc94d', 'authorized_signature', 'scaled_1000000868', 'scaled_1000000868.jpg', 'image/jpeg', 'public', 'public', 61839, '[]', '[]', '[]', '[]', 16, '2026-06-10 10:17:55', '2026-06-10 10:17:55'),
(27, 'App\\Models\\Brand', 2, '5c662dd9-3fb8-4361-82a0-ad8a056e9b16', 'brand', 'Campus-with-swoosh-Logo-RGB_3-copy-5', 'Campus-with-swoosh-Logo-RGB_3-copy-5.webp', 'image/webp', 'public', 'public', 38056, '[]', '[]', '[]', '[]', 1, '2026-06-10 10:27:40', '2026-06-10 10:27:40'),
(29, 'App\\Models\\Category', 6, '2ff52b11-b41f-4102-b055-dcbcbc340268', 'image', 'image-Photoroom-(62)', 'image-Photoroom-(62).webp', 'image/webp', 'public', 'public', 117438, '[]', '[]', '[]', '[]', 1, '2026-06-10 11:12:48', '2026-06-10 11:12:48'),
(30, 'App\\Models\\Store', 1, '1e1204cb-c0f4-4472-b280-675b5a6738d0', 'store_logo', 'bottega-logo', 'bottega-logo.png', 'image/png', 'public', 'public', 429330, '[]', '[]', '[]', '[]', 1, '2026-06-10 11:13:17', '2026-06-10 11:13:17'),
(31, 'App\\Models\\Store', 1, '8ed7958b-31eb-4a1b-ad18-f2af973450ed', 'store_banner', 'Campus-with-swoosh-Logo-RGB_3-copy-5', 'campus-with-swoosh-logo-rgb-3-copy-5.webp', 'image/webp', 'public', 'public', 38056, '[]', '[]', '[]', '[]', 2, '2026-06-10 11:13:17', '2026-06-10 11:13:17'),
(32, 'App\\Models\\Store', 1, '0877468a-76e1-4a7d-8a6c-1c9740ba9bb8', 'address_proof', 'Campus-with-swoosh-Logo-RGB_3-copy-5', 'campus-with-swoosh-logo-rgb-3-copy-5.webp', 'image/webp', 'public', 'public', 38056, '[]', '[]', '[]', '[]', 3, '2026-06-10 11:13:17', '2026-06-10 11:13:17'),
(33, 'App\\Models\\Store', 1, '5245b520-53d5-4217-bb82-80870f1f457c', 'voided_check', 'Campus-with-swoosh-Logo-RGB_3-copy-5', 'campus-with-swoosh-logo-rgb-3-copy-5.webp', 'image/webp', 'public', 'public', 38056, '[]', '[]', '[]', '[]', 4, '2026-06-10 11:13:17', '2026-06-10 11:13:17'),
(34, 'App\\Models\\Category', 7, '026c71bf-22e6-4e59-8c4b-f6a1a5710d46', 'image', 'image-1834', 'image-1834.webp', 'image/webp', 'public', 'public', 21366, '[]', '[]', '[]', '[]', 1, '2026-06-10 11:25:00', '2026-06-10 11:25:00'),
(35, 'App\\Models\\Category', 8, '57ae0f35-ce5f-4de9-92a9-95104e7d3680', 'image', 'image-Photoroom-(13)-1', 'image-Photoroom-(13)-1.webp', 'image/webp', 'public', 'public', 20432, '[]', '[]', '[]', '[]', 1, '2026-06-10 11:42:31', '2026-06-10 11:42:31'),
(36, 'App\\Models\\Category', 9, 'cea85984-05ad-4586-9c7f-86e418e55b65', 'image', 'image-Photoroom-(81)', 'image-Photoroom-(81).webp', 'image/webp', 'public', 'public', 28884, '[]', '[]', '[]', '[]', 1, '2026-06-10 13:02:50', '2026-06-10 13:02:50'),
(37, 'App\\Models\\Category', 10, '0005c6ba-fc90-4544-ba18-9995d81183ea', 'image', 'Bread-&-Buns', 'Bread-&-Buns.webp', 'image/webp', 'public', 'public', 170464, '[]', '[]', '[]', '[]', 1, '2026-06-10 13:03:39', '2026-06-10 13:03:39'),
(38, 'App\\Models\\Category', 11, '21cee725-3388-449a-850a-a7f9217699bc', 'image', 'eggs', 'eggs.webp', 'image/webp', 'public', 'public', 6964, '[]', '[]', '[]', '[]', 1, '2026-06-10 13:05:04', '2026-06-10 13:05:04'),
(39, 'App\\Models\\Category', 12, '4dfd7059-e1f1-4d45-8f58-f9d0c9766119', 'image', 'Screenshot-from-2025-11-12-14-58-38', 'Screenshot-from-2025-11-12-14-58-38.webp', 'image/webp', 'public', 'public', 212258, '[]', '[]', '[]', '[]', 1, '2026-06-10 13:07:11', '2026-06-10 13:07:11'),
(40, 'App\\Models\\Category', 5, '6c9093d0-cb60-42e1-968c-e192023709a2', 'image', 'image-Photoroom-(65)', 'image-Photoroom-(65).webp', 'image/webp', 'public', 'public', 119532, '[]', '[]', '[]', '[]', 2, '2026-06-10 13:08:04', '2026-06-10 13:08:04'),
(43, 'App\\Models\\Category', 13, '00e7fa13-c085-4f70-b656-5b0552bfd5cd', 'image', 'image-Photoroom-(48)', 'image-Photoroom-(48).webp', 'image/webp', 'public', 'public', 55282, '[]', '[]', '[]', '[]', 3, '2026-06-10 13:09:29', '2026-06-10 13:09:29'),
(44, 'App\\Models\\Category', 14, '6cb59b84-f313-48ab-a308-01e64a59020f', 'image', 'image-Photoroom-(75)', 'image-Photoroom-(75).webp', 'image/webp', 'public', 'public', 54680, '[]', '[]', '[]', '[]', 1, '2026-06-10 13:10:34', '2026-06-10 13:10:34'),
(45, 'App\\Models\\Seller', 3, '60ae7709-a01a-494e-b0fc-e019dd783108', 'business_license', 'scaled_6390dd7d-bafc-4aa1-afe7-b57de05a78f57445032008850117626', 'scaled_6390dd7d-bafc-4aa1-afe7-b57de05a78f57445032008850117626.jpg', 'image/jpeg', 'public', 'public', 1998947, '[]', '[]', '[]', '[]', 1, '2026-06-10 13:37:09', '2026-06-10 13:37:09'),
(46, 'App\\Models\\Seller', 3, 'd2dec76e-9243-4cf5-92ea-a8dcd4945395', 'articles_of_incorporation', 'scaled_464e4a73-faf8-477e-8a14-b168e85c15f81728895307169770273', 'scaled_464e4a73-faf8-477e-8a14-b168e85c15f81728895307169770273.jpg', 'image/jpeg', 'public', 'public', 2006688, '[]', '[]', '[]', '[]', 2, '2026-06-10 13:37:09', '2026-06-10 13:37:09'),
(47, 'App\\Models\\Seller', 3, '3ffed640-3a71-4db8-8e76-8fd012d52377', 'national_identity_card', '1781098579109_compressed', '1781098579109_compressed.jpg', 'image/jpeg', 'public', 'public', 1409071, '[]', '[]', '[]', '[]', 3, '2026-06-10 13:37:09', '2026-06-10 13:37:09'),
(48, 'App\\Models\\Seller', 3, 'c8089ae9-6973-4c9b-bf79-4e1553041950', 'authorized_signature', '1781098585454_compressed', '1781098585454_compressed.jpg', 'image/jpeg', 'public', 'public', 1357424, '[]', '[]', '[]', '[]', 4, '2026-06-10 13:37:09', '2026-06-10 13:37:09'),
(50, 'App\\Models\\Product', 1, 'e8958cf2-97b7-4c75-bae2-9990308981e3', 'product_additional_image', 'scaled_c6ed45fd-e23e-4635-af59-3dd06ad6a6ad6519039509796166050', 'scaled-c6ed45fd-e23e-4635-af59-3dd06ad6a6ad6519039509796166050.jpg', 'image/jpeg', 'public', 'public', 1611944, '[]', '[]', '[]', '[]', 2, '2026-06-10 13:55:57', '2026-06-10 13:55:57'),
(51, 'App\\Models\\Product', 1, '3a743feb-fdc8-46b0-9882-543d310be4c3', 'product_additional_image', 'scaled_6675a57a-e12a-4020-ab52-c081eee495a0137902074117262404', 'scaled-6675a57a-e12a-4020-ab52-c081eee495a0137902074117262404.jpg', 'image/jpeg', 'public', 'public', 1570418, '[]', '[]', '[]', '[]', 3, '2026-06-10 13:55:57', '2026-06-10 13:55:57'),
(52, 'App\\Models\\Product', 1, '6c0a0663-cdef-4817-b7f0-5005da877ea3', 'product_additional_image', 'scaled_f4cf7c50-118b-4f02-adef-cc71388ce6e38339629704510997278', 'scaled-f4cf7c50-118b-4f02-adef-cc71388ce6e38339629704510997278.jpg', 'image/jpeg', 'public', 'public', 1586775, '[]', '[]', '[]', '[]', 4, '2026-06-10 13:55:57', '2026-06-10 13:55:57'),
(53, 'App\\Models\\Seller', 4, 'fe47ab37-c27e-42f6-9427-897c95473d48', 'business_license', 'scaled_0ec70426-9ce1-44a2-b4bc-f0429d4533858491340944743838917', 'scaled_0ec70426-9ce1-44a2-b4bc-f0429d4533858491340944743838917.jpg', 'image/jpeg', 'public', 'public', 1144933, '[]', '[]', '[]', '[]', 1, '2026-06-10 14:24:06', '2026-06-10 14:24:06'),
(54, 'App\\Models\\Seller', 4, 'c2ae1486-b994-44ae-ab11-330e3cf10bd8', 'articles_of_incorporation', 'scaled_85b54924-271b-4c26-a70e-844d31d814ab5391137594767420041', 'scaled_85b54924-271b-4c26-a70e-844d31d814ab5391137594767420041.jpg', 'image/jpeg', 'public', 'public', 1030956, '[]', '[]', '[]', '[]', 2, '2026-06-10 14:24:06', '2026-06-10 14:24:06'),
(55, 'App\\Models\\Seller', 4, '85898907-402d-47aa-b723-654722934a7c', 'national_identity_card', 'scaled_8b021942-d37e-48b9-a99c-5e9b0ff1158c7187250984934775163', 'scaled_8b021942-d37e-48b9-a99c-5e9b0ff1158c7187250984934775163.jpg', 'image/jpeg', 'public', 'public', 998420, '[]', '[]', '[]', '[]', 3, '2026-06-10 14:24:06', '2026-06-10 14:24:06'),
(56, 'App\\Models\\Seller', 4, 'fa5d45f9-6527-47bd-a11d-4770deb72717', 'authorized_signature', 'scaled_0b3dab72-19f4-4837-8494-59d3cec4d69a719429541626437555', 'scaled_0b3dab72-19f4-4837-8494-59d3cec4d69a719429541626437555.jpg', 'image/jpeg', 'public', 'public', 1043941, '[]', '[]', '[]', '[]', 4, '2026-06-10 14:24:06', '2026-06-10 14:24:06'),
(57, 'App\\Models\\Product', 2, 'dd88a442-2db8-4de2-927e-decf25fb56a0', 'main_image', 'Fruits-&-Vegetables', 'fruits-vegetables.webp', 'image/webp', 'public', 'public', 124624, '[]', '[]', '[]', '[]', 1, '2026-06-13 11:17:59', '2026-06-13 11:17:59'),
(58, 'App\\Models\\Product', 3, '4a3fbad1-d7dc-41ad-b660-453d86dd18e1', 'main_image', 'Screenshot-from-2025-11-12-14-58-38', 'screenshot-from-2025-11-12-14-58-38.webp', 'image/webp', 'public', 'public', 212258, '[]', '[]', '[]', '[]', 1, '2026-06-13 11:25:16', '2026-06-13 11:25:16'),
(59, 'App\\Models\\Product', 4, 'a95cfeac-69bc-4457-acd2-fbb567234b70', 'main_image', 'Bread-&-Buns', 'bread-buns.webp', 'image/webp', 'public', 'public', 170464, '[]', '[]', '[]', '[]', 1, '2026-06-13 11:34:31', '2026-06-13 11:34:31'),
(60, 'App\\Models\\Product', 5, '01218ce0-8bd1-46b8-9bc4-e3a11e0b9de1', 'main_image', 'image-Photoroom-(81)', 'image-photoroom-81.webp', 'image/webp', 'public', 'public', 28884, '[]', '[]', '[]', '[]', 1, '2026-06-13 11:36:59', '2026-06-13 11:36:59'),
(61, 'App\\Models\\Product', 6, '47ffd7a1-2004-456f-b47a-859183acc8d8', 'main_image', 'image-Photoroom-(75)', 'image-photoroom-75.webp', 'image/webp', 'public', 'public', 54680, '[]', '[]', '[]', '[]', 1, '2026-06-13 11:38:57', '2026-06-13 11:38:57'),
(62, 'App\\Models\\Product', 7, 'fa8be2ca-9359-433f-afd7-c207ad0e8644', 'main_image', 'eggs', 'eggs.webp', 'image/webp', 'public', 'public', 6964, '[]', '[]', '[]', '[]', 1, '2026-06-13 11:41:57', '2026-06-13 11:41:57'),
(63, 'App\\Models\\Product', 8, 'b09b9526-0c88-42a1-bfec-f2b5d7ca0d7b', 'main_image', 'image-Photoroom-(9)-1', 'image-photoroom-9-1.webp', 'image/webp', 'public', 'public', 19846, '[]', '[]', '[]', '[]', 1, '2026-06-13 11:47:30', '2026-06-13 11:47:30'),
(64, 'App\\Models\\Product', 1, '76cbe124-8fe5-4856-9482-3b167f4f24c2', 'main_image', 'image-Photoroom-(62)', 'image-photoroom-62.webp', 'image/webp', 'public', 'public', 117438, '[]', '[]', '[]', '[]', 5, '2026-06-13 11:56:27', '2026-06-13 11:56:27'),
(65, 'App\\Models\\Product', 9, '77978b42-7286-4a01-b767-238604a1305e', 'main_image', 'image-Photoroom-(48)', 'image-photoroom-48.webp', 'image/webp', 'public', 'public', 55282, '[]', '[]', '[]', '[]', 1, '2026-06-13 11:58:48', '2026-06-13 11:58:48'),
(66, 'App\\Models\\Product', 10, '55eb1a43-0e06-47d0-9195-cc080c3f977f', 'main_image', 'image-Photoroom-(65)', 'image-photoroom-65.webp', 'image/webp', 'public', 'public', 119532, '[]', '[]', '[]', '[]', 1, '2026-06-13 12:00:41', '2026-06-13 12:00:41'),
(68, 'App\\Models\\Banner', 1, 'ddccd81f-3a03-47f0-90d7-e32d4f2fe48d', 'banner_image', '10117511-34', '10117511-34.png', 'image/png', 'public', 'public', 139584, '[]', '[]', '[]', '[]', 2, '2026-06-13 14:12:38', '2026-06-13 14:12:38'),
(70, 'App\\Models\\Product', 11, 'ddb23c2d-f70d-42af-95a9-d02711ae6453', 'main_image', 'scaled-1000000939', 'scaled-1000000939.jpg', 'image/jpeg', 'public', 'public', 88270, '[]', '[]', '[]', '[]', 1, '2026-07-03 13:54:56', '2026-07-03 13:54:56'),
(75, 'App\\Models\\Seller', 5, '23e86daf-f300-4105-92fa-71e4de5d6cb6', 'business_license', '1783317181004_compressed', '1783317181004_compressed.jpg', 'image/jpeg', 'public', 'public', 1536359, '[]', '[]', '[]', '[]', 5, '2026-07-06 06:03:31', '2026-07-06 06:03:31'),
(76, 'App\\Models\\Seller', 5, 'f384d718-85f1-4015-b02e-a9df0d0c8fbd', 'articles_of_incorporation', '1783317188761_compressed', '1783317188761_compressed.jpg', 'image/jpeg', 'public', 'public', 1589412, '[]', '[]', '[]', '[]', 6, '2026-07-06 06:03:32', '2026-07-06 06:03:32'),
(77, 'App\\Models\\Seller', 5, '9618a3fb-0e09-40e0-9f23-9d6e901dfb71', 'national_identity_card', '1783317196132_compressed', '1783317196132_compressed.jpg', 'image/jpeg', 'public', 'public', 1821654, '[]', '[]', '[]', '[]', 7, '2026-07-06 06:03:32', '2026-07-06 06:03:32'),
(78, 'App\\Models\\Seller', 5, 'bcb2d502-7745-4443-ab96-6f349a697e09', 'authorized_signature', '1783317202597_compressed', '1783317202597_compressed.jpg', 'image/jpeg', 'public', 'public', 1520581, '[]', '[]', '[]', '[]', 8, '2026-07-06 06:03:32', '2026-07-06 06:03:32'),
(79, 'App\\Models\\Store', 2, '24adf99d-b55c-4f46-8c29-47e78d2f228a', 'store_logo', '1783318725872_compressed', '1783318725872-compressed.jpg', 'image/jpeg', 'public', 'public', 733901, '[]', '[]', '[]', '[]', 1, '2026-07-06 06:20:03', '2026-07-06 06:20:03'),
(80, 'App\\Models\\Store', 2, '3714af44-deef-458f-b8f6-bd3e479cf923', 'store_banner', '1783318731709_compressed', '1783318731709-compressed.jpg', 'image/jpeg', 'public', 'public', 846711, '[]', '[]', '[]', '[]', 2, '2026-07-06 06:20:03', '2026-07-06 06:20:03'),
(81, 'App\\Models\\Store', 2, '94bc8f8e-cd10-4cb1-84b3-46a4bb446d6f', 'address_proof', '1783318744881_compressed', '1783318744881-compressed.jpg', 'image/jpeg', 'public', 'public', 1953079, '[]', '[]', '[]', '[]', 3, '2026-07-06 06:20:03', '2026-07-06 06:20:03'),
(82, 'App\\Models\\Store', 2, 'c2dde25c-70ce-47b1-b286-babd13f4701f', 'voided_check', '1783318749926_compressed', '1783318749926-compressed.jpg', 'image/jpeg', 'public', 'public', 2032667, '[]', '[]', '[]', '[]', 4, '2026-07-06 06:20:03', '2026-07-06 06:20:03'),
(83, 'App\\Models\\Product', 12, 'f5ad10ce-9388-43dd-a09a-2c05b52afb98', 'main_image', '1783320165627_compressed', '1783320165627-compressed.jpg', 'image/jpeg', 'public', 'public', 1581862, '[]', '[]', '[]', '[]', 1, '2026-07-06 06:44:03', '2026-07-06 06:44:03'),
(84, 'App\\Models\\Product', 12, '290b08a6-fa08-4826-bc4e-81eac9282813', 'product_video', 'VID_2026-07-06 12-13-001592866640', 'vid-2026-07-06-12-13-001592866640.mp4', 'video/mp4', 'public', 'public', 959964, '[]', '[]', '[]', '[]', 2, '2026-07-06 06:44:03', '2026-07-06 06:44:03'),
(85, 'App\\Models\\Seller', 6, '4ea44c28-14d9-459c-9ec3-3950d8a8bfff', 'business_license', 'scaled_d9ff3564-423a-4e2a-89f0-f4c389752e6a7324285841589353440', 'scaled_d9ff3564-423a-4e2a-89f0-f4c389752e6a7324285841589353440.jpg', 'image/jpeg', 'public', 'public', 411117, '[]', '[]', '[]', '[]', 1, '2026-07-06 08:50:20', '2026-07-06 08:50:20'),
(86, 'App\\Models\\Seller', 6, '11e4206b-a03d-4d2c-a357-a3d86abb3fe1', 'articles_of_incorporation', 'scaled_1000000939', 'scaled_1000000939.jpg', 'image/jpeg', 'public', 'public', 88270, '[]', '[]', '[]', '[]', 2, '2026-07-06 08:50:20', '2026-07-06 08:50:20'),
(87, 'App\\Models\\Seller', 6, '90729b72-36f5-42f1-a2e6-e2cfb2febc20', 'national_identity_card', 'scaled_1000000934', 'scaled_1000000934.jpg', 'image/jpeg', 'public', 'public', 134378, '[]', '[]', '[]', '[]', 3, '2026-07-06 08:50:20', '2026-07-06 08:50:20'),
(88, 'App\\Models\\Seller', 6, '9d61cdf7-4226-44e8-822a-d53b385b32c2', 'authorized_signature', 'scaled_1000000934', 'scaled_1000000934.jpg', 'image/jpeg', 'public', 'public', 134378, '[]', '[]', '[]', '[]', 4, '2026-07-06 08:50:20', '2026-07-06 08:50:20');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_05_05_112622_update_users_table', 1),
(5, '2025_05_05_121106_create_wallets_table', 1),
(6, '2025_05_05_122900_create_delivery_zones_table', 1),
(7, '2025_05_05_122901_create_sellers_table', 1),
(8, '2025_05_05_122902_create_stores_table', 1),
(9, '2025_05_05_122903_create_following_sellers_table', 1),
(10, '2025_05_05_122904_create_delivery_boys_table', 1),
(11, '2025_05_05_122905_add_fields_to_delivery_boys_table', 1),
(12, '2025_05_05_122905_create_delivery_boy_locations_table', 1),
(13, '2025_05_06_043058_create_categories_table', 1),
(14, '2025_05_06_043059_create_brands_table', 1),
(15, '2025_05_06_043505_create_product_conditions_table', 1),
(16, '2025_05_06_043506_create_products_table', 1),
(17, '2025_05_06_043507_create_product_variants_table', 1),
(18, '2025_05_06_053735_create_store_product_variants_table', 1),
(19, '2025_05_06_053745_create_store_inventory_logs_table', 1),
(20, '2025_05_06_055246_create_category_products_table', 1),
(21, '2025_05_06_055324_create_category_product_conditions_table', 1),
(22, '2025_05_06_055404_create_collections_table', 1),
(23, '2025_05_06_055445_create_carts_table', 1),
(24, '2025_05_06_055533_create_cart_items_table', 1),
(25, '2025_05_06_055819_create_wishlists_table', 1),
(26, '2025_05_06_055846_create_wishlist_items_table', 1),
(27, '2025_05_06_055900_create_delivery_time_slots_table', 1),
(28, '2025_05_06_055951_create_orders_table', 1),
(29, '2025_05_06_060344_create_order_items_table', 1),
(30, '2025_05_06_060450_create_seller_orders_table', 1),
(31, '2025_05_06_060519_create_seller_order_items_table', 1),
(32, '2025_05_06_061307_create_delivery_boy_assignments_table', 1),
(33, '2025_05_06_061340_create_shipping_parcels_table', 1),
(34, '2025_05_06_061449_create_shipping_parcel_items_table', 1),
(35, '2025_05_06_061530_create_addresses_table', 1),
(36, '2025_05_06_061651_create_reviews_table', 1),
(37, '2025_05_06_061718_create_seller_feedback_table', 1),
(38, '2025_05_06_061748_create_gift_cards_table', 1),
(39, '2025_05_06_061904_create_support_ticket_types_table', 1),
(40, '2025_05_06_062000_create_support_tickets_table', 1),
(41, '2025_05_06_062030_create_support_ticket_messages_table', 1),
(42, '2025_05_06_062302_create_settings_table', 1),
(43, '2025_05_06_062338_create_countries_table', 1),
(44, '2025_05_06_062411_create_faqs_table', 1),
(45, '2025_05_06_062437_create_product_faqs_table', 1),
(46, '2025_05_07_043060_add_commission_to_categories_table', 1),
(47, '2025_05_15_000000_add_otp_fields_to_products_and_order_items_tables', 1),
(48, '2025_05_15_000000_create_delivery_boy_cash_transactions_table', 1),
(49, '2025_05_15_100405_create_media_table', 1),
(50, '2025_05_16_000000_create_delivery_boy_withdrawal_requests_table', 1),
(51, '2025_05_16_114622_modify_categories_table', 1),
(52, '2025_05_17_000000_create_seller_withdrawal_requests_table', 1),
(53, '2025_05_17_062421_remove_image_colunms_from_tables', 1),
(54, '2025_05_19_091414_modify_brands_table', 1),
(55, '2025_05_20_091322_update_seller_table', 1),
(56, '2025_05_21_062058_create_tax_classes_table', 1),
(57, '2025_05_21_062132_create_tax_rates_table', 1),
(58, '2025_05_21_101700_create_table_tax_class_tax_rate', 1),
(59, '2025_05_27_113402_modify_users_table', 1),
(60, '2025_05_27_122053_create_permission_tables', 1),
(61, '2025_05_30_121905_create_seller_user', 1),
(62, '2025_05_31_124117_add_column_team_id_in_roles_table', 1),
(63, '2025_06_03_063244_update_stores_table', 1),
(64, '2025_06_11_123229_create_global_product_attributes_table', 1),
(65, '2025_06_11_123306_create_global_product_attribute_values_table', 1),
(66, '2025_06_11_123323_create_product_variant_attributes_table', 1),
(67, '2025_06_13_090459_update_product_table', 1),
(68, '2025_06_17_050536_create_personal_access_tokens_table', 1),
(69, '2025_06_18_083334_update_product_table', 1),
(70, '2025_06_18_085314_update_product_variant_table', 1),
(71, '2025_06_19_044813_add_soft_delete_in_tables', 1),
(72, '2025_06_21_060509_update_product_table', 1),
(73, '2025_06_21_083854_create_table_product_taxes', 1),
(74, '2025_06_25_075558_create_wallet_transactions_table', 1),
(75, '2025_06_25_112436_create_banners_table', 1),
(76, '2025_06_26_093708_update_users_table', 1),
(77, '2025_06_30_042142_add_field_in_users_table', 1),
(78, '2025_07_03_115318_update_stores_table', 1),
(79, '2025_07_03_115411_create_store_zone_table', 1),
(80, '2025_07_07_053035_update_delivery_zones_table', 1),
(81, '2025_07_07_053256_update_product_table', 1),
(82, '2025_07_08_054216_update_wishlist_items_table', 1),
(83, '2025_07_08_075253_create_table_featured_sections', 1),
(84, '2025_07_08_075511_create_category_featured_section_table', 1),
(85, '2025_07_12_062506_update_table_delivery_zones', 1),
(86, '2025_07_16_061649_add_product_id_to_product_variant_attributes_table', 1),
(87, '2025_07_17_063223_update_seller_orders_table', 1),
(88, '2025_07_17_102140_update_order_table', 1),
(89, '2025_07_17_103322_update_order_items_table', 1),
(90, '2025_07_17_161135_update_seller_order_items_table', 1),
(91, '2025_07_18_095508_update_orders_table', 1),
(92, '2025_07_22_120022_update_delivery_boy_location_table', 1),
(93, '2025_07_22_124047_update_orders_table', 1),
(94, '2025_07_24_053056_add_delivery_boy_earnings_fields_to_delivery_zones_table', 1),
(95, '2025_07_24_054345_update_delivery_boy_earnings_fields_to_decimal', 1),
(96, '2025_07_24_072733_add_earnings_fields_to_delivery_boy_assignments_table', 1),
(97, '2025_07_24_074553_add_payment_status_to_delivery_boy_assignments_table', 1),
(98, '2025_07_24_124902_update_delivery_boy_assignments_table', 1),
(99, '2025_07_26_050411_update_wallet_table', 1),
(100, '2025_07_31_112317_create_delivery_feedback_table', 1),
(101, '2025_08_04_044211_update_order_table', 1),
(102, '2025_08_12_063618_update_wishlists_table', 1),
(103, '2025_08_14_101202_create_promo_table', 1),
(104, '2025_08_14_101225_create_order_promo_line_table', 1),
(105, '2025_08_14_101245_add_promo_discount_to_order_items_table', 1),
(106, '2025_08_19_054507_update_banners_table', 1),
(107, '2025_08_19_085237_update_featured_sections', 1),
(108, '2025_08_20_120000_add_background_fields_to_categories_table', 1),
(109, '2025_08_20_124931_create_notifications_table', 1),
(110, '2025_08_23_101900_update_brands_table', 1),
(111, '2025_08_23_120000_add_font_color_to_categories_table', 1),
(112, '2025_08_25_084408_user_fcm_tokens', 1),
(113, '2025_09_08_091650_create_order_payment_transactions_table', 1),
(114, '2025_09_11_054945_add_column_in_products_table', 1),
(115, '2025_10_15_055036_remove_time_slot_config_add_status_to_stores_table', 1),
(116, '2025_10_28_053033_update_wallet_transactions_table', 1),
(117, '2025_11_12_160339_update_featured_sections_table', 1),
(118, '2025_11_13_104908_create_order_item_returns_table', 1),
(119, '2025_11_13_111623_update_order_items_table', 1),
(120, '2025_11_13_174710_update_delivery_boy_assignments_table', 1),
(121, '2025_11_14_115800_create_seller_statements_table', 1),
(122, '2025_11_14_123500_update_seller_statements_add_settlement_fields', 1),
(123, '2025_11_15_101749_update_featured_sections_table', 1),
(124, '2025_11_15_103927_update_reviews_table', 1),
(125, '2025_11_15_130945_update_seller_feedback_table', 1),
(126, '2025_11_21_113500_update_orders_add_handling_and_drop_fee', 1),
(127, '2025_11_25_152515_update_roles_table', 1),
(128, '2025_12_05_104800_add_image_fit_to_products_table', 1),
(129, '2025_12_19_000000_create_system_updates_table', 1),
(130, '2026_01_15_115753_update_reviews_table', 1),
(131, '2026_01_16_000001_add_custom_fields_to_products_table', 1),
(132, '2026_01_23_193900_add_sort_order_to_categories_table', 1),
(133, '2026_02_10_095734_add_home_category_to_categories_table', 1),
(134, '2026_02_11_130500_create_custom_product_sections_table', 1),
(135, '2026_02_11_130510_create_custom_product_fields_table', 1),
(136, '2026_02_11_130520_create_custom_product_section_field_table', 1),
(137, '2026_02_17_101111_create_user_otps_table', 1),
(138, '2026_02_20_144800_fix_notifications_tables', 1),
(139, '2026_03_06_104219_create_subscription_plans_table', 1),
(140, '2026_03_06_104224_create_subscription_plan_limits_table', 1),
(141, '2026_03_06_104229_create_seller_subscriptions_table', 1),
(142, '2026_03_06_104233_create_seller_subscription_snapshots_table', 1),
(143, '2026_03_06_104238_create_seller_subscription_usages_table', 1),
(144, '2026_03_06_104242_create_subscription_transactions_table', 1),
(145, '2026_06_18_164421_add_email_to_user_otps_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(2, 'App\\Models\\User', 3),
(2, 'App\\Models\\User', 4),
(2, 'App\\Models\\User', 5),
(2, 'App\\Models\\User', 11),
(2, 'App\\Models\\User', 13);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` json NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('019eb116-7c49-7208-9b62-8b830aecac36', 'payment', 'App\\Models\\User', 2, '{\"title\": \"Subscription purchase initiated\", \"message\": \"Your purchase for plan \\\"basic\\\" (0.00 FREE) is completed.\", \"sent_to\": \"seller\", \"user_id\": 2, \"metadata\": {\"amount\": \"0.00\", \"status\": \"completed\", \"plan_id\": 1, \"transaction_id\": null, \"payment_gateway\": \"FREE\", \"seller_subscription_id\": 1, \"subscription_transaction_id\": 1}, \"order_id\": null, \"store_id\": null}', NULL, '2026-06-10 10:31:41', '2026-06-10 10:31:41'),
('019eb116-7c4d-7148-8875-c01a70870b2d', 'payment', 'App\\Models\\User', 0, '{\"title\": \"Seller subscription purchase initiated\", \"message\": \"Seller #1 started purchase for plan \\\"basic\\\". Status: completed.\", \"sent_to\": \"admin\", \"user_id\": null, \"metadata\": {\"amount\": \"0.00\", \"status\": \"completed\", \"plan_id\": 1, \"seller_id\": 1, \"transaction_id\": null, \"payment_gateway\": \"FREE\", \"subscription_transaction_id\": 1}, \"order_id\": null, \"store_id\": null}', NULL, '2026-06-10 10:31:41', '2026-06-10 10:31:41'),
('019eb11a-3d25-70c3-87ea-4087f0671e9d', 'payment', 'App\\Models\\User', 3, '{\"title\": \"Subscription purchase initiated\", \"message\": \"Your purchase for plan \\\"basic\\\" (0.00 FREE) is completed.\", \"sent_to\": \"seller\", \"user_id\": 3, \"metadata\": {\"amount\": \"0.00\", \"status\": \"completed\", \"plan_id\": 1, \"transaction_id\": null, \"payment_gateway\": \"FREE\", \"seller_subscription_id\": 2, \"subscription_transaction_id\": 2}, \"order_id\": null, \"store_id\": null}', NULL, '2026-06-10 10:35:47', '2026-06-10 10:35:47'),
('019eb11a-3d28-70ec-889f-250c5ddfe4db', 'payment', 'App\\Models\\User', 0, '{\"title\": \"Seller subscription purchase initiated\", \"message\": \"Seller #2 started purchase for plan \\\"basic\\\". Status: completed.\", \"sent_to\": \"admin\", \"user_id\": null, \"metadata\": {\"amount\": \"0.00\", \"status\": \"completed\", \"plan_id\": 1, \"seller_id\": 2, \"transaction_id\": null, \"payment_gateway\": \"FREE\", \"subscription_transaction_id\": 2}, \"order_id\": null, \"store_id\": null}', NULL, '2026-06-10 10:35:47', '2026-06-10 10:35:47'),
('019f3606-9bc8-73a4-8f8b-6fa8bf8fe903', 'payment', 'App\\Models\\User', 11, '{\"title\": \"Subscription purchase initiated\", \"message\": \"Your purchase for plan \\\"basic\\\" (0.00 wallet) is completed.\", \"sent_to\": \"seller\", \"user_id\": 11, \"metadata\": {\"amount\": \"0.00\", \"status\": \"completed\", \"plan_id\": 1, \"transaction_id\": null, \"payment_gateway\": \"wallet\", \"seller_subscription_id\": 3, \"subscription_transaction_id\": 3}, \"order_id\": null, \"store_id\": null}', NULL, '2026-07-06 06:03:50', '2026-07-06 06:03:50'),
('019f3606-9bcb-7229-a470-04fd7510b7a8', 'payment', 'App\\Models\\User', 0, '{\"title\": \"Seller subscription purchase initiated\", \"message\": \"Seller #5 started purchase for plan \\\"basic\\\". Status: completed.\", \"sent_to\": \"admin\", \"user_id\": null, \"metadata\": {\"amount\": \"0.00\", \"status\": \"completed\", \"plan_id\": 1, \"seller_id\": 5, \"transaction_id\": null, \"payment_gateway\": \"wallet\", \"subscription_transaction_id\": 3}, \"order_id\": null, \"store_id\": null}', NULL, '2026-07-06 06:03:50', '2026-07-06 06:03:50');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `currency_rate` decimal(10,6) NOT NULL,
  `payment_method` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fulfillment_type` enum('hyperlocal','regular') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'hyperlocal',
  `is_rush_order` tinyint(1) NOT NULL DEFAULT '0',
  `estimated_delivery_time` int DEFAULT NULL,
  `delivery_time_slot_id` bigint UNSIGNED DEFAULT NULL,
  `delivery_boy_id` bigint UNSIGNED DEFAULT NULL,
  `delivery_zone_id` bigint UNSIGNED NOT NULL,
  `wallet_balance` decimal(12,2) NOT NULL,
  `promo_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `promo_discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `gift_card` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gift_card_discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `delivery_charge` decimal(10,2) NOT NULL DEFAULT '0.00',
  `handling_charges` decimal(10,2) NOT NULL DEFAULT '0.00',
  `per_store_drop_off_fee` decimal(10,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(12,2) NOT NULL,
  `total_payable` decimal(12,2) NOT NULL,
  `final_total` decimal(12,2) NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `billing_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_address_1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_address_2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `billing_landmark` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_zip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_address_type` enum('home','office','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_latitude` decimal(10,8) NOT NULL,
  `billing_longitude` decimal(11,8) NOT NULL,
  `billing_city` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_state` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_country` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_country_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_address_1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_address_2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `shipping_landmark` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_zip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_address_type` enum('home','office','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_latitude` decimal(10,8) NOT NULL,
  `shipping_longitude` decimal(11,8) NOT NULL,
  `shipping_city` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_state` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_country` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_country_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `variant_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `gift_card_discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `admin_commission_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `seller_commission_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `commission_settled` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `return_eligible` tinyint(1) NOT NULL DEFAULT '0',
  `return_deadline` date DEFAULT NULL,
  `returnable_days` tinyint NOT NULL DEFAULT '0',
  `discounted_price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `promo_discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tax_amount` decimal(10,2) DEFAULT NULL,
  `tax_percent` decimal(5,2) DEFAULT NULL,
  `sku` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp_verified` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_item_returns`
--

CREATE TABLE `order_item_returns` (
  `id` bigint UNSIGNED NOT NULL,
  `order_item_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `delivery_boy_id` bigint UNSIGNED DEFAULT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `refund_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `seller_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `pickup_status` enum('pending','assigned','picked_up','delivered_to_seller','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `return_status` enum('cancelled','requested','seller_approved','seller_rejected','pickup_assigned','picked_up','received_by_seller','refund_processed','completed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'requested',
  `seller_approved_at` timestamp NULL DEFAULT NULL,
  `picked_up_at` timestamp NULL DEFAULT NULL,
  `received_at` timestamp NULL DEFAULT NULL,
  `refund_processed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Tracks each return request for individual order items';

-- --------------------------------------------------------

--
-- Table structure for table `order_payment_transactions`
--

CREATE TABLE `order_payment_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `transaction_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_method` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_status` enum('pending','completed','failed','refunded','partially_refunded') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payment_details` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_promo_line`
--

CREATE TABLE `order_promo_line` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `promo_id` bigint UNSIGNED NOT NULL,
  `promo_code` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL,
  `cashback_flag` tinyint(1) NOT NULL DEFAULT '0',
  `is_awarded` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'dashboard.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(2, 'category.create', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(3, 'category.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(4, 'category.delete', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(5, 'category.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(6, 'brand.create', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(7, 'brand.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(8, 'brand.delete', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(9, 'brand.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(10, 'seller.create', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(11, 'seller.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(12, 'seller.delete', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(13, 'seller.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(14, 'setting.view.all', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(15, 'setting.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(16, 'setting.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(17, 'setting.system.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(18, 'setting.system.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(19, 'setting.storage.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(20, 'setting.storage.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(21, 'setting.email.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(22, 'setting.email.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(23, 'setting.payment.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(24, 'setting.payment.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(25, 'setting.authentication.view', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(26, 'setting.authentication.edit', 'admin', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(27, 'setting.notification.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(28, 'setting.notification.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(29, 'setting.web.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(30, 'setting.web.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(31, 'setting.app.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(32, 'setting.app.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(33, 'setting.delivery_boy.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(34, 'setting.delivery_boy.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(35, 'setting.home_general_settings.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(36, 'setting.home_general_settings.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(37, 'role.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(38, 'role.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(39, 'role.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(40, 'role.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(41, 'role.permission.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(42, 'role.permission.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(43, 'tax_class.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(44, 'tax_class.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(45, 'tax_class.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(46, 'tax_class.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(47, 'system_user.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(48, 'system_user.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(49, 'system_user.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(50, 'system_user.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(51, 'faq.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(52, 'faq.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(53, 'faq.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(54, 'faq.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(55, 'banner.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(56, 'banner.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(57, 'banner.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(58, 'banner.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(59, 'delivery_zone.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(60, 'delivery_zone.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(61, 'delivery_zone.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(62, 'delivery_zone.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(63, 'featured_section.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(64, 'featured_section.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(65, 'featured_section.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(66, 'featured_section.sorting_modify', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(67, 'featured_section.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(68, 'featured_section.sorting_view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(69, 'delivery_boy.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(70, 'delivery_boy.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(71, 'delivery_boy.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(72, 'delivery_boy_earning.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(73, 'delivery_boy_earning.process_payment', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(74, 'delivery_boy_cash_collection.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(75, 'delivery_boy_cash_collection.process', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(76, 'delivery_boy_withdrawal.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(77, 'delivery_boy_withdrawal.process', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(78, 'seller_withdrawal.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(79, 'seller_withdrawal.process', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(80, 'commission.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(81, 'commission.settle', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(82, 'orders.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(83, 'return.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(84, 'product.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(85, 'product.status_update', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(86, 'product_faqs.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(87, 'promo.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(88, 'promo.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(89, 'promo.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(90, 'promo.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(91, 'notification.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(92, 'notification.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(93, 'notification.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(94, 'notification.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(95, 'subscription_plan.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(96, 'subscription_plan.create', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(97, 'subscription_plan.edit', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(98, 'subscription_plan.delete', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(99, 'subscription_subscriber.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(100, 'store.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(101, 'store.verify', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(102, 'customer.view', 'admin', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(103, 'dashboard.view', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(104, 'role.view', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(105, 'role.create', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(106, 'role.edit', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(107, 'role.delete', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(108, 'role.permission.view', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(109, 'role.permission.edit', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(110, 'system_user.create', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(111, 'system_user.edit', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(112, 'system_user.delete', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(113, 'system_user.view', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(114, 'store.view', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(115, 'store.create', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(116, 'store.edit', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(117, 'store.delete', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(118, 'attribute.view', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(119, 'attribute.create', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(120, 'attribute.edit', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(121, 'attribute.delete', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(122, 'product_condition.create', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(123, 'product_condition.edit', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(124, 'product_condition.delete', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(125, 'product.view', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(126, 'product.create', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(127, 'product.edit', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(128, 'product.delete', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(129, 'product_faq.view', 'seller', '2026-06-08 09:33:37', '2026-06-08 09:33:37'),
(130, 'product_faq.create', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(131, 'product_faq.edit', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(132, 'product_faq.delete', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(133, 'order.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(134, 'order.edit', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(135, 'order.update_status', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(136, 'earning.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(137, 'notification.create', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(138, 'notification.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(139, 'notification.edit', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(140, 'notification.delete', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(141, 'tax_rate.create', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(142, 'tax_rate.edit', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(143, 'tax_rate.delete', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(144, 'tax_rate.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(145, 'wallet.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(146, 'withdrawal.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(147, 'withdrawal.request', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(148, 'return.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(149, 'return.decide', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(150, 'category.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(151, 'brand.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(152, 'subscription.view', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38'),
(153, 'subscription.buy', 'seller', '2026-06-08 09:33:38', '2026-06-08 09:33:38');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'bottega@gmail.com', '8e3e2abfc43bfead3ff94dcbe81dedd9ef73920afd708d4aa7eef374563969ec', '[\"*\"]', NULL, NULL, '2026-06-08 12:36:37', '2026-06-08 12:36:37'),
(2, 'App\\Models\\User', 1, 'bottega@gmail.com', 'fb650502066a5c3ca925c5f665ee3451a6276b93a4492510e56fdedbfa697e30', '[\"*\"]', NULL, NULL, '2026-06-09 11:07:25', '2026-06-09 11:07:25'),
(3, 'App\\Models\\User', 1, 'bottega@gmail.com', 'ee2423a680d3b09963cf883b7d051a6a0b95bbbef8632eac7bcccce6f4da1cf4', '[\"*\"]', NULL, NULL, '2026-06-09 11:56:18', '2026-06-09 11:56:18'),
(4, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', '13376816e3fd95e3cb9a0b691fda63f4d7cecf0a2f7a3ef162c294a666ead2b2', '[\"*\"]', NULL, NULL, '2026-06-09 12:59:14', '2026-06-09 12:59:14'),
(5, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', '16cc4a575917525604b6ea8c5fd5f0f1c35155fe19d5bd6dcf6249159fada7fc', '[\"*\"]', NULL, NULL, '2026-06-09 13:01:49', '2026-06-09 13:01:49'),
(6, 'App\\Models\\User', 1, 'bottega@gmail.com', 'b8da5253bd1fe3316860650ba8ebefbd04a5a67cc7f9c5d43247f5a58ae8ca36', '[\"*\"]', NULL, NULL, '2026-06-09 13:02:40', '2026-06-09 13:02:40'),
(7, 'App\\Models\\User', 1, 'bottega@gmail.com', 'e250cfbbe1714a254b8c4767aef71f07c6c60ed39314f28bc2f044c2f6f5dc9c', '[\"*\"]', NULL, NULL, '2026-06-09 13:08:30', '2026-06-09 13:08:30'),
(8, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', 'aac2bec884d4ee8389ae258cc234758e55507007ff7eee8ff32bd306b5988316', '[\"*\"]', NULL, NULL, '2026-06-09 13:10:50', '2026-06-09 13:10:50'),
(9, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', '1dd0760caae29969043ce6ff472a33bb3996e13d789412cf62cb92feb3399121', '[\"*\"]', NULL, NULL, '2026-06-09 13:13:50', '2026-06-09 13:13:50'),
(10, 'App\\Models\\User', 1, 'bottega@gmail.com', '64091be7ac8157f4f79ead4c88320e26b7a94fc3ee4eba78085e4325fc518dd8', '[\"*\"]', NULL, NULL, '2026-06-09 13:30:11', '2026-06-09 13:30:11'),
(11, 'App\\Models\\User', 1, 'bottega@gmail.com', '88cf692157370da57bf3a666508eef9b46e2af24e3dd37d5cf5e268a3849424b', '[\"*\"]', NULL, NULL, '2026-06-10 06:47:44', '2026-06-10 06:47:44'),
(12, 'App\\Models\\User', 1, 'bottega@gmail.com', 'd306cf2c0e16e302ce9494ab731eb3989dd8f6e06e10379d5a32c9141fc441ea', '[\"*\"]', NULL, NULL, '2026-06-10 10:16:09', '2026-06-10 10:16:09'),
(13, 'App\\Models\\User', 3, 'devesh.shrinkcom@gmail.com', '3f6d01006cfd46d3c88f39448872dc5e70554e5de35dcb07ec52720a8ea697f5', '[\"*\"]', '2026-06-10 10:19:47', NULL, '2026-06-10 10:19:33', '2026-06-10 10:19:47'),
(14, 'App\\Models\\User', 3, 'devesh.shrinkcom@gmail.com', '09e3ce59453e60d3664400a8afda717f8682a2682fef5278b37290f72056ac5e', '[\"*\"]', '2026-06-10 10:52:52', NULL, '2026-06-10 10:27:12', '2026-06-10 10:52:52'),
(15, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', 'e69e52ff95bd034ac28ee99220bf3080c04190539298c5bfce30667ec734d34f', '[\"*\"]', NULL, NULL, '2026-06-10 10:31:30', '2026-06-10 10:31:30'),
(16, 'App\\Models\\User', 3, 'devesh.shrinkcom@gmail.com', '8dd781fa0940356eaeab4c7409815f3b9c31790fdadf7d2cacfb847c03eb8025', '[\"*\"]', NULL, NULL, '2026-06-10 10:35:38', '2026-06-10 10:35:38'),
(17, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', '79e8054b87a89b70cd994aa28f00cdc9e42da04deb5b8d42662d4bad632143aa', '[\"*\"]', NULL, NULL, '2026-06-10 10:58:42', '2026-06-10 10:58:42'),
(18, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', '40307f95d5731424854f74f7a0e3d38fe3029dd6d00d8a9b26302d94a6eba5a8', '[\"*\"]', NULL, NULL, '2026-06-10 11:01:17', '2026-06-10 11:01:17'),
(19, 'App\\Models\\User', 1, 'bottega@gmail.com', '732b3f144a43d0c8dd51e5c36af191c48ef53e3aeee16ede6917fef680e62b86', '[\"*\"]', NULL, NULL, '2026-06-10 11:08:32', '2026-06-10 11:08:32'),
(20, 'App\\Models\\User', 1, 'bottega@gmail.com', 'e14ec645ae6e416522779bbb03c55f7b33189768fbcbb292de0dbe9f712c9380', '[\"*\"]', NULL, NULL, '2026-06-10 11:14:52', '2026-06-10 11:14:52'),
(22, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', '0c1865154551c2510f18ced6dd00d4cbdb5834f0cc500a4e914a03102f218fac', '[\"*\"]', '2026-06-10 14:03:40', NULL, '2026-06-10 13:47:28', '2026-06-10 14:03:40'),
(23, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', 'd78300aafea36fef1aa6af285c21e80ca148b84fd85ebf488c858f20fbb4ed42', '[\"*\"]', NULL, NULL, '2026-06-10 13:50:53', '2026-06-10 13:50:53'),
(26, 'App\\Models\\User', 1, 'bottega@gmail.com', 'd997d02e7256d4734e081c0a3e1158eace6d453983a2c6545e660b78b0f359c5', '[\"*\"]', NULL, NULL, '2026-06-11 06:19:37', '2026-06-11 06:19:37'),
(27, 'App\\Models\\User', 6, 'soni@gmail.com', 'e9f044d59f127eb8282cf34e272432dbcccaf00861e85d1204feada1c7a42272', '[\"*\"]', '2026-06-12 09:05:30', NULL, '2026-06-12 08:55:17', '2026-06-12 09:05:30'),
(30, 'App\\Models\\User', 6, 'soni@gmail.com', 'ec7223abc4869044da9e6ddd647cbc26b076b5aa3064b507c83df8bf6e4bb9b5', '[\"*\"]', '2026-06-13 11:01:56', NULL, '2026-06-13 05:38:38', '2026-06-13 11:01:56'),
(31, 'App\\Models\\User', 1, 'bottega@gmail.com', 'e183313a7adb77680880d7c6d6ebc6054670e3d3137e56a4e44cbfad24b67d82', '[\"*\"]', NULL, NULL, '2026-06-13 11:00:12', '2026-06-13 11:00:12'),
(32, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', '061c05fd75063a7be3d17e3f1ecc4c78d385d8143c107ad44a14d8acdb34181b', '[\"*\"]', NULL, NULL, '2026-06-13 11:04:03', '2026-06-13 11:04:03'),
(34, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', 'c21d078425b8597108f975defdb112f5139ccfa31391e4fe4690049b54560cf6', '[\"*\"]', NULL, NULL, '2026-06-13 11:07:48', '2026-06-13 11:07:48'),
(35, 'App\\Models\\User', 1, 'bottega@gmail.com', '1b9d12a4330cbfd2b7a1024f8f2e64bdba7f60d840c41b9e2d3f81ca8e2b539c', '[\"*\"]', NULL, NULL, '2026-06-13 11:48:11', '2026-06-13 11:48:11'),
(36, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', '984d790777427a58176734c94bec2be8bd992fe70ba6e0d71a78bdadd1dc5ad7', '[\"*\"]', NULL, NULL, '2026-06-13 11:54:46', '2026-06-13 11:54:46'),
(38, 'App\\Models\\User', 1, 'bottega@gmail.com', '01fed934b6a6f73f4a63be0ef639c6057c989c468c5d01c337dea462434b975d', '[\"*\"]', NULL, NULL, '2026-06-13 13:24:47', '2026-06-13 13:24:47'),
(40, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', 'c1d582883dc495d6b6e580060f75597776ccd5d0185c8c76e031dbf700f7ad08', '[\"*\"]', NULL, NULL, '2026-06-16 06:02:35', '2026-06-16 06:02:35'),
(41, 'App\\Models\\User', 1, 'bottega@gmail.com', '62b836d9c7914d71c61780c672730b161dd77378bc1d68bc155d53068b23bd2a', '[\"*\"]', NULL, NULL, '2026-06-16 06:10:53', '2026-06-16 06:10:53'),
(51, 'App\\Models\\User', 1, 'bottega@gmail.com', 'a33e1b64284d586f2dbbc5d52197f58ea7a692043d92107669e313e99d68eebc', '[\"*\"]', NULL, NULL, '2026-06-18 07:37:59', '2026-06-18 07:37:59'),
(52, 'App\\Models\\User', 7, 'praveen123@gmail.com', '850fdf387b855a3b0381a75396c5f9423cd6f19db5b57abe4114ece504853e02', '[\"*\"]', NULL, NULL, '2026-06-18 08:20:30', '2026-06-18 08:20:30'),
(53, 'App\\Models\\User', 7, 'praveen123@gmail.com', '9f2caa64e75fce457f7c71b3cdbe50eb8dd1a6b4746aa13a2cc25e8e97aa9936', '[\"*\"]', NULL, NULL, '2026-06-18 08:23:16', '2026-06-18 08:23:16'),
(54, 'App\\Models\\User', 7, 'praveen123@gmail.com', 'e25ef81a8c7c9689f819dc2258201d398ad14a7ddcdd78bde0d1a290a0618a76', '[\"*\"]', NULL, NULL, '2026-06-18 08:26:26', '2026-06-18 08:26:26'),
(55, 'App\\Models\\User', 8, 'praveen1234@gmail.com', 'f99b6480a5c9c30edbd999ebe1631db2ab0edcfb5b61d4500f0e26ae12370e7e', '[\"*\"]', NULL, NULL, '2026-06-18 08:26:49', '2026-06-18 08:26:49'),
(56, 'App\\Models\\User', 1, 'bottega@gmail.com', 'cbcfe823ae796eeb2288a43aaa9823b00f14423a8be943eaa691b3e5c3389d96', '[\"*\"]', NULL, NULL, '2026-06-18 09:04:40', '2026-06-18 09:04:40'),
(57, 'App\\Models\\User', 9, 'praveenshrinkcom2025@gmail.com', '5d52888f9da4b02425dd0d79c7120294cf0e2d4bb710d00c8e14627e0c6568bd', '[\"*\"]', NULL, NULL, '2026-06-18 10:22:59', '2026-06-18 10:22:59'),
(58, 'App\\Models\\User', 9, 'praveenshrinkcom2025@gmail.com', '21371badb9ca2558803f4396a874342feee9e2393e51c3b4c8f3431144af1697', '[\"*\"]', NULL, NULL, '2026-06-18 10:23:38', '2026-06-18 10:23:38'),
(59, 'App\\Models\\User', 9, 'praveenshrinkcom2025@gmail.com', '3a03e39c00b58da10f198c59583c511a1a095fb1dc12537ffd504cb65c0366c3', '[\"*\"]', NULL, NULL, '2026-06-18 11:48:24', '2026-06-18 11:48:24'),
(60, 'App\\Models\\User', 9, 'praveenshrinkcom2025@gmail.com', '02fd7f6c95f7da7e9a9f52999eaff022e330027b1c0a94716ec774c0a2df5d0b', '[\"*\"]', NULL, NULL, '2026-06-18 11:49:52', '2026-06-18 11:49:52'),
(64, 'App\\Models\\User', 6, 'soni@gmail.com', '10607c9f7a613b9fcfbaa8084e8a5ad3a9a608b008bea1dea6836ed0a88d6db9', '[\"*\"]', '2026-07-02 11:01:45', NULL, '2026-06-22 06:46:49', '2026-07-02 11:01:45'),
(65, 'App\\Models\\User', 6, 'soni@gmail.com', 'c7e02c64e6eac26bdde342c2d30bac5f542ee23332c633aa6ae1b4df78f3ebbb', '[\"*\"]', '2026-07-01 06:26:19', NULL, '2026-06-27 10:35:26', '2026-07-01 06:26:19'),
(66, 'App\\Models\\User', 6, 'soni@gmail.com', '06475a427d773c8f0b6e79b9340206cfdd07fea13026f92b1865424c8b872a27', '[\"*\"]', '2026-06-30 11:52:14', NULL, '2026-06-30 11:52:08', '2026-06-30 11:52:14'),
(67, 'App\\Models\\User', 6, 'soni@gmail.com', 'f2b205a5719a2c365551586875b95c6fbb468c4b1b5021f2c1f7f2c5a9090211', '[\"*\"]', '2026-07-01 12:35:16', NULL, '2026-07-01 05:26:45', '2026-07-01 12:35:16'),
(71, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', 'eab88c7213e54c2a7919adce0843cfc90b60c840d4b1a03f2313543dab2a462f', '[\"*\"]', '2026-07-03 08:52:19', NULL, '2026-07-03 05:42:42', '2026-07-03 08:52:19'),
(73, 'App\\Models\\User', 6, 'soni@gmail.com', '865059ea1a0ffc83c6f6adb01fe333d3f2caaf556d5985f2bbef4edce6fc495c', '[\"*\"]', '2026-07-03 06:53:32', NULL, '2026-07-03 06:17:10', '2026-07-03 06:53:32'),
(74, 'App\\Models\\User', 10, 'praveenshrinkcom2026@gmail.com', 'ab07e83a05416511e635ebafb772c25d31185bc231b56a1c598b4bad93e0083c', '[\"*\"]', NULL, NULL, '2026-07-03 08:41:06', '2026-07-03 08:41:06'),
(75, 'App\\Models\\User', 1, 'bottega@gmail.com', 'ed256f51e6a5a4299e73c341ba16e35fb149e09d78f1240fe682c6b6d94c818b', '[\"*\"]', NULL, NULL, '2026-07-03 09:18:11', '2026-07-03 09:18:11'),
(77, 'App\\Models\\User', 6, 'soni@gmail.com', '13d2f82df7a2fe999e2595cbd2895d540f09ccef0ce2cfe89e1b1bc8cc83e383', '[\"*\"]', '2026-07-06 04:59:21', NULL, '2026-07-03 12:21:48', '2026-07-06 04:59:21'),
(78, 'App\\Models\\User', 1, 'bottega@gmail.com', '3ac52971555e2b7a31ec98faf175c4370846c644ca9054871588284eefc4bcba', '[\"*\"]', NULL, NULL, '2026-07-03 14:04:06', '2026-07-03 14:04:06'),
(79, 'App\\Models\\User', 6, 'soni@gmail.com', 'caa3fd50fdbb28c8c8c683e0b1d9980adf7bc64b38fc3649f6f715c13986e7dd', '[\"*\"]', '2026-07-05 06:58:00', NULL, '2026-07-05 06:56:42', '2026-07-05 06:58:00'),
(80, 'App\\Models\\User', 1, 'bottega@gmail.com', '2e03eef53632cae2cd04895df22b13a618dacf1b71180544a46d42ad31c078be', '[\"*\"]', NULL, NULL, '2026-07-06 05:08:07', '2026-07-06 05:08:07'),
(81, 'App\\Models\\User', 1, 'bottega@gmail.com', '14679d2f352c38edfb88fce2265ad51d8e81767733bd5d0cd60aefe16c130578', '[\"*\"]', NULL, NULL, '2026-07-06 05:56:02', '2026-07-06 05:56:02'),
(82, 'App\\Models\\User', 11, 'akashshrinkcom@gmail.com', '86bee5dce3c00fcf9fc668cf8b702536808d780d1c1935c531b18b067dfc38e2', '[\"*\"]', '2026-07-06 08:51:46', NULL, '2026-07-06 06:03:36', '2026-07-06 08:51:46'),
(83, 'App\\Models\\User', 6, 'soni@gmail.com', 'a91bdd0ad0dfcb8133539e29b3a859fb8d0852787cfef1536cb2123022e026ba', '[\"*\"]', '2026-07-06 08:16:25', NULL, '2026-07-06 06:49:38', '2026-07-06 08:16:25'),
(84, 'App\\Models\\User', 6, 'soni@gmail.com', '9db29077f06d68188d9bbafb0566013b7a85806704b5f04c98fc479a08879e5f', '[\"*\"]', '2026-07-06 08:18:26', NULL, '2026-07-06 06:57:34', '2026-07-06 08:18:26'),
(86, 'App\\Models\\User', 12, 'praveenshrinkcom2029@gmail.com', 'f3658ca87ce69a068cc487f7fd5ba62ba54368d51b3d2f66d3dcda7faf47d175', '[\"*\"]', NULL, NULL, '2026-07-06 08:44:50', '2026-07-06 08:44:50'),
(87, 'App\\Models\\User', 2, 'shrinkcom.seller@bottega.com', 'fe43ec9ef7b435826038ce8de8cdcb4d46967a09f19782e913ef79c9dc42cc2a', '[\"*\"]', NULL, NULL, '2026-07-06 08:47:51', '2026-07-06 08:47:51');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `brand_id` bigint UNSIGNED DEFAULT NULL,
  `product_condition_id` bigint UNSIGNED DEFAULT NULL,
  `provider` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_product_id` bigint UNSIGNED DEFAULT NULL,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_identity` int DEFAULT NULL,
  `type` enum('simple','variant','digital') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `indicator` enum('veg','non_veg') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `download_allowed` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `download_link` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `minimum_order_quantity` int NOT NULL DEFAULT '1',
  `quantity_step_size` int NOT NULL DEFAULT '1',
  `total_allowed_quantity` int NOT NULL DEFAULT '1',
  `is_inclusive_tax` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `is_returnable` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `returnable_days` int DEFAULT NULL,
  `is_cancelable` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `cancelable_till` enum('pending','awaiting_store_response','accepted','preparing') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_attachment_required` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `base_prep_time` int NOT NULL,
  `status` enum('active','draft') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `verification_status` enum('pending_verification','rejected','approved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'approved',
  `rejection_reason` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requires_otp` tinyint(1) NOT NULL DEFAULT '0',
  `featured` enum('0','1') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `video_type` enum('self_hosted','youtube','vimeo') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `video_link` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cloned_from_id` bigint UNSIGNED DEFAULT NULL,
  `tags` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_fields` json DEFAULT NULL,
  `warranty_period` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guarantee_period` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `made_in` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `image_fit` enum('cover','contain') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'contain',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `hsn_code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `uuid`, `seller_id`, `category_id`, `brand_id`, `product_condition_id`, `provider`, `provider_product_id`, `slug`, `title`, `product_identity`, `type`, `short_description`, `description`, `indicator`, `download_allowed`, `download_link`, `minimum_order_quantity`, `quantity_step_size`, `total_allowed_quantity`, `is_inclusive_tax`, `is_returnable`, `returnable_days`, `is_cancelable`, `cancelable_till`, `is_attachment_required`, `base_prep_time`, `status`, `verification_status`, `rejection_reason`, `requires_otp`, `featured`, `video_type`, `video_link`, `cloned_from_id`, `tags`, `custom_fields`, `warranty_period`, `guarantee_period`, `made_in`, `metadata`, `image_fit`, `deleted_at`, `created_at`, `updated_at`, `hsn_code`) VALUES
(1, '75d6c551-8b72-4f38-80f2-6ed6e76d8ba7', 1, 3, NULL, NULL, NULL, NULL, 'green-herbal-tea', 'Green & Herbal Tea', NULL, 'simple', 'Green tea', '<p>Green tea</p>', NULL, '0', NULL, 2, 2, 8, '0', '0', 0, '0', NULL, '0', 25, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, '7 Days', '30 Days', NULL, NULL, 'cover', NULL, '2026-06-10 13:55:57', '2026-06-13 11:56:27', NULL),
(2, 'e9f96472-6313-4930-a350-d794b37c271c', 1, 3, NULL, NULL, NULL, NULL, 'vegetable', 'Vegetable', NULL, 'simple', 'Fresh vegetable', '<p>Fresh vegetable</p>', 'veg', '0', NULL, 2, 3, 3, '0', '0', NULL, '0', NULL, '0', 25, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', NULL, '2026-06-13 11:17:59', '2026-06-13 11:17:59', NULL),
(3, '569e10b7-e00c-476a-a73b-04e99917ca6f', 1, 12, NULL, NULL, NULL, NULL, 'fish', 'Fish', NULL, 'simple', 'Fresh non-veg', '<p>Fresh non-veg</p>', NULL, '0', NULL, 5, 6, 10, '0', '0', NULL, '0', NULL, '0', 25, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', '2026-06-22 06:26:15', '2026-06-13 11:25:16', '2026-06-22 06:26:15', NULL),
(4, 'bd7d1298-1805-492a-adf8-7df450cf43d6', 1, 1, NULL, NULL, NULL, NULL, 'bread', 'Bread', NULL, 'simple', 'Pav&Bread', '<p>Pav&amp;Bread</p>', NULL, '0', NULL, 5, 7, 15, '0', '0', NULL, '0', NULL, '0', 30, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', NULL, '2026-06-13 11:34:31', '2026-06-13 11:34:31', NULL),
(5, 'd21c724e-d8c8-48b9-a1ee-ad6ba484d78f', 1, 8, NULL, NULL, NULL, NULL, 'chocolate', 'Chocolate', NULL, 'simple', 'Dairy milk', '<p>Dairy milk</p>', NULL, '0', NULL, 10, 20, 40, '0', '0', NULL, '0', NULL, '0', 30, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', NULL, '2026-06-13 11:36:59', '2026-06-13 11:36:59', NULL),
(6, '2dccee9b-669b-4f28-9be8-48b34815d753', 1, 1, NULL, NULL, NULL, NULL, 'wheat', 'Wheat', NULL, 'simple', 'Grain', '<p>Grain</p>', NULL, '0', NULL, 5, 7, 11, '0', '0', NULL, '0', NULL, '0', 20, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', NULL, '2026-06-13 11:38:57', '2026-06-13 11:38:57', NULL),
(7, '55ebd51d-d65c-4159-8abb-5fc48678732e', 1, 12, NULL, NULL, NULL, NULL, 'eggs', 'Eggs', NULL, 'simple', 'eggs', '<p>eggs</p>', NULL, '0', NULL, 33, 44, 50, '0', '0', NULL, '0', NULL, '0', 45, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', NULL, '2026-06-13 11:41:57', '2026-06-13 11:41:57', NULL),
(8, 'b7ac5adc-18d1-4c7e-939d-000112dbeb14', 1, 3, NULL, NULL, NULL, NULL, 'wheat-flour', 'wheat flour', NULL, 'simple', 'Wheat flour', '<p>Wheat flour</p>', NULL, '0', NULL, 7, 8, 10, '0', '0', NULL, '0', NULL, '0', 34, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', NULL, '2026-06-13 11:47:30', '2026-06-13 11:47:30', NULL),
(9, 'c83760d7-bda6-4954-aa61-be88c0693cba', 1, 13, NULL, NULL, NULL, NULL, 'frozen-vegetable', 'Frozen vegetable', NULL, 'simple', 'Frozen items', '<p>Frozen items</p>', NULL, '0', NULL, 22, 33, 35, '0', '0', NULL, '0', NULL, '0', 20, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', NULL, '2026-06-13 11:58:48', '2026-06-13 11:58:48', NULL),
(10, '8316823d-5825-4a7e-a391-325ac6225ecd', 1, 3, NULL, NULL, NULL, NULL, 'food-items', 'Food items', NULL, 'simple', 'All items', '<p>All items</p>', NULL, '0', NULL, 5, 6, 10, '0', '0', NULL, '0', NULL, '0', 40, 'active', 'approved', NULL, 0, '0', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, NULL, 'cover', NULL, '2026-06-13 12:00:41', '2026-06-13 12:00:41', NULL),
(11, 'efadb6c4-7bf1-4068-b276-ce23e7af92bc', 1, 13, 1, NULL, NULL, NULL, 'fresh-vegetables', 'fresh vegetables', NULL, 'simple', 'fresh healthy vegetables', '<p>Xfhvvvbvvvfgg fghhhju</p>', 'veg', '0', NULL, 1, 1, 2, '0', '1', 2, '1', 'accepted', '1', 20, 'active', 'approved', NULL, 1, '1', NULL, NULL, NULL, '[]', NULL, '6 Month', '5 Month', 'Argentina', NULL, 'cover', NULL, '2026-07-03 06:37:56', '2026-07-03 06:37:56', NULL),
(12, '7617159e-a435-43ae-b96c-ad2ac614ee2f', 5, 1, 2, NULL, NULL, NULL, 'gggg', 'gggg', NULL, 'simple', 'ghhh', '<p>Ghhh</p>', 'veg', '0', NULL, 1, 1, 2, '0', '1', 2, '1', 'accepted', '1', 20, 'active', 'approved', NULL, 1, '1', 'self_hosted', NULL, NULL, '[]', NULL, '2 Days', '2 Month', 'Indonesia', NULL, 'cover', NULL, '2026-07-06 06:44:03', '2026-07-06 06:44:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_conditions`
--

CREATE TABLE `product_conditions` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alignment` enum('strip') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_faqs`
--

CREATE TABLE `product_faqs` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `question` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_taxes`
--

CREATE TABLE `product_taxes` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `tax_class_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `weight` double DEFAULT NULL,
  `height` double DEFAULT NULL,
  `breadth` double DEFAULT NULL,
  `length` double DEFAULT NULL,
  `availability` tinyint(1) NOT NULL,
  `provider` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'self',
  `provider_product_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_json` json DEFAULT NULL,
  `barcode` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `visibility` enum('published','draft') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_default` tinyint(1) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `uuid`, `product_id`, `title`, `slug`, `weight`, `height`, `breadth`, `length`, `availability`, `provider`, `provider_product_id`, `provider_json`, `barcode`, `visibility`, `is_default`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '02f81124-f2ae-4c5e-9c6b-802063a4c592', 1, 'Green & Herbal Tea', 'green-herbal-tea', 1, 25, 22, 12, 1, 'self', NULL, NULL, '475757', 'published', 1, NULL, '2026-06-10 13:55:57', '2026-06-13 11:56:27'),
(2, 'f4c43521-cbfa-4c4d-92bd-3b46c5fc1bc5', 2, 'Vegetable', 'vegetable', 43, 13, 13, 342, 1, 'self', NULL, NULL, '23', 'published', 1, NULL, '2026-06-13 11:17:59', '2026-06-13 11:17:59'),
(3, '25e4d0cb-b989-4364-b8a8-e92e9c82fe57', 3, 'Fish', 'fish', 44, 43, 12, 25, 1, 'self', NULL, NULL, '45', 'published', 1, '2026-06-22 06:26:15', '2026-06-13 11:25:16', '2026-06-22 06:26:15'),
(4, 'c615f2ff-6c7b-4831-8d6a-70de36056662', 4, 'Bread', 'bread', 21, 33, 23, 24, 1, 'self', NULL, NULL, '23', 'published', 1, NULL, '2026-06-13 11:34:31', '2026-06-13 11:34:31'),
(5, '9313575d-f9e0-458c-8900-774ed77ebafc', 5, 'Chocolate', 'chocolate', 22, 44, 44, 55, 1, 'self', NULL, NULL, '23', 'published', 1, NULL, '2026-06-13 11:36:59', '2026-06-13 11:36:59'),
(6, 'ebe4c696-7ad2-4d9d-864d-49b61727f505', 6, 'Wheat', 'wheat', 34, 7, 34, 73, 1, 'self', NULL, NULL, '65', 'published', 1, NULL, '2026-06-13 11:38:57', '2026-06-13 11:38:57'),
(7, 'a4bd2fcc-74b0-4c3d-aa10-aadab8dddcab', 7, 'Eggs', 'eggs', 21, 11, 11, 22, 1, 'self', NULL, NULL, '33', 'published', 1, NULL, '2026-06-13 11:41:57', '2026-06-13 11:41:57'),
(8, '7677454c-d727-4937-979e-8502ca6bbb8b', 8, 'wheat flour', 'wheat-flour', 22, 33, 22, 22, 1, 'self', NULL, NULL, '43', 'published', 1, NULL, '2026-06-13 11:47:30', '2026-06-13 11:47:30'),
(9, '38fc118d-81d4-441b-8d78-345545cfd8b6', 9, 'Frozen vegetable', 'frozen-vegetable', 22, 44, 22, 22, 1, 'self', NULL, NULL, '44', 'published', 1, NULL, '2026-06-13 11:58:48', '2026-06-13 11:58:48'),
(10, '994414be-cff5-4e28-a2c6-07e996af8f45', 10, 'Food items', 'food-items', 22, 33, 11, 11, 1, 'self', NULL, NULL, '33', 'published', 1, NULL, '2026-06-13 12:00:41', '2026-06-13 12:00:41'),
(11, '73e9b913-1e7f-401b-804b-81efb33b1ba1', 11, 'fresh vegetables', 'fresh-vegetables', 2, 2, 5, 5, 1, 'self', NULL, NULL, 'w273374', 'published', 1, NULL, '2026-07-03 06:37:56', '2026-07-03 13:54:56'),
(12, '5975f142-2bb8-4431-94a6-bf61c7079cdc', 12, 'gggg', 'gggg', 1, 120, 120, 120, 1, 'self', NULL, NULL, 'fhhchhffgg', 'published', 1, NULL, '2026-07-06 06:44:03', '2026-07-06 06:44:03');

-- --------------------------------------------------------

--
-- Table structure for table `product_variant_attributes`
--

CREATE TABLE `product_variant_attributes` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED NOT NULL,
  `global_attribute_id` bigint UNSIGNED NOT NULL,
  `global_attribute_value_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promo`
--

CREATE TABLE `promo` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `start_date` timestamp NULL DEFAULT NULL,
  `end_date` timestamp NULL DEFAULT NULL,
  `discount_type` enum('free_shipping','flat','percent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `promo_mode` enum('instant','cashback') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'instant',
  `usage_count` int NOT NULL DEFAULT '0',
  `individual_use` int NOT NULL DEFAULT '0',
  `max_total_usage` int DEFAULT NULL,
  `max_usage_per_user` int DEFAULT NULL,
  `min_order_total` decimal(10,2) DEFAULT NULL,
  `max_discount_value` decimal(10,2) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `order_item_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `rating` int NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Review title',
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `team_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `team_id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Super Admin', 'admin', '2026-06-08 09:33:35', '2026-06-08 09:33:35'),
(2, NULL, 'seller', 'seller', '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(3, NULL, 'customer', 'web', '2026-06-08 09:33:36', '2026-06-08 09:33:36');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sellers`
--

CREATE TABLE `sellers` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `landmark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `zipcode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `verification_status` enum('approved','not_approved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadata` json DEFAULT NULL,
  `visibility_status` enum('visible','draft') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sellers`
--

INSERT INTO `sellers` (`id`, `user_id`, `address`, `city`, `landmark`, `state`, `zipcode`, `country`, `country_code`, `latitude`, `longitude`, `verification_status`, `metadata`, `visibility_status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 2, 'indore', 'indore', 'indore', 'Madhya pradesh', '452001', 'India', '91', NULL, NULL, 'approved', NULL, 'visible', NULL, '2026-06-09 12:56:26', '2026-06-09 12:56:26'),
(2, 3, 'Atulya IT Park, Bhanwar Kuwa, Indore', 'Indore', 'Bhanwar Kuwa', 'Madhya Pradesh', '452001', 'India', '91', 22.68696410, 75.87122290, 'approved', NULL, 'visible', NULL, '2026-06-10 10:13:19', '2026-06-10 10:17:55'),
(3, 4, 'Atulya IT Park, Bhanwar Kuwa, Indore', 'Indore', 'Bhanwar Kuwa', 'Madhya Pradesh', '452001', 'India', '91', 22.68699060, 75.87123290, '', NULL, '', NULL, '2026-06-10 13:37:09', '2026-06-10 13:37:09'),
(4, 5, 'Atulya IT Park, Bhanwar Kuwa, Indore', 'Indore', 'Bhanwar Kuwa', 'Madhya Pradesh', '452001', 'India', '91', 22.68698920, 75.87123220, '', NULL, '', NULL, '2026-06-10 14:24:06', '2026-06-10 14:24:06'),
(5, 11, 'Atulya IT Park, Bhanwar Kuwa, Indore', 'Indore', 'Bhanwar Kuwa', 'Madhya Pradesh', '452001', 'India', '91', 22.68700100, 75.87125800, 'approved', NULL, 'draft', NULL, '2026-07-06 05:53:37', '2026-07-06 06:03:31'),
(6, 13, 'Atulya IT Park, Bhanwar Kuwa, Indore', 'Indore', 'Bhanwar Kuwa', 'Madhya Pradesh', '452001', 'India', '91', 22.68698000, 75.87122400, '', NULL, '', NULL, '2026-07-06 08:50:20', '2026-07-06 08:50:20');

-- --------------------------------------------------------

--
-- Table structure for table `seller_feedback`
--

CREATE TABLE `seller_feedback` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `order_item_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED DEFAULT NULL,
  `rating` int NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seller_orders`
--

CREATE TABLE `seller_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seller_order_items`
--

CREATE TABLE `seller_order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED NOT NULL,
  `order_item_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seller_statements`
--

CREATE TABLE `seller_statements` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `order_item_id` bigint UNSIGNED DEFAULT NULL,
  `return_id` bigint UNSIGNED DEFAULT NULL,
  `entry_type` enum('credit','debit') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'credit adds to seller balance, debit subtracts',
  `amount` decimal(12,2) NOT NULL,
  `currency_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'e.g., order, return, adjustment',
  `reference_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta` json DEFAULT NULL,
  `posted_at` timestamp NULL DEFAULT NULL,
  `settlement_status` enum('pending','settled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `settled_at` timestamp NULL DEFAULT NULL,
  `settlement_reference` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'payment reference / batch ID',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seller_subscriptions`
--

CREATE TABLE `seller_subscriptions` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `plan_id` bigint UNSIGNED NOT NULL,
  `status` enum('active','expired','cancelled','pending') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `start_date` datetime NOT NULL,
  `end_date` datetime DEFAULT NULL,
  `price_paid` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seller_subscriptions`
--

INSERT INTO `seller_subscriptions` (`id`, `seller_id`, `plan_id`, `status`, `start_date`, `end_date`, `price_paid`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'active', '2026-06-10 16:01:41', NULL, 0.00, '2026-06-10 10:31:41', '2026-06-10 10:31:41'),
(2, 2, 1, 'active', '2026-06-10 16:05:47', NULL, 0.00, '2026-06-10 10:35:47', '2026-06-10 10:35:47'),
(3, 5, 1, 'active', '2026-07-06 11:33:50', NULL, 0.00, '2026-07-06 06:03:50', '2026-07-06 06:03:50');

-- --------------------------------------------------------

--
-- Table structure for table `seller_subscription_snapshots`
--

CREATE TABLE `seller_subscription_snapshots` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_subscription_id` bigint UNSIGNED NOT NULL,
  `plan_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration_days` int DEFAULT NULL,
  `limits_json` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seller_subscription_snapshots`
--

INSERT INTO `seller_subscription_snapshots` (`id`, `seller_subscription_id`, `plan_name`, `price`, `duration_days`, `limits_json`, `created_at`, `updated_at`) VALUES
(1, 1, 'basic', 0.00, NULL, '{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}', '2026-06-10 10:31:41', '2026-06-10 10:31:41'),
(2, 2, 'basic', 0.00, NULL, '{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}', '2026-06-10 10:35:47', '2026-06-10 10:35:47'),
(3, 3, 'basic', 0.00, NULL, '{\"role_limit\": 2, \"store_limit\": 1, \"product_limit\": 10, \"system_user_limit\": 1}', '2026-07-06 06:03:50', '2026-07-06 06:03:50');

-- --------------------------------------------------------

--
-- Table structure for table `seller_subscription_usages`
--

CREATE TABLE `seller_subscription_usages` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `key` enum('store_limit','product_limit','role_limit','system_user_limit','variation_product_limit') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `used` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seller_subscription_usages`
--

INSERT INTO `seller_subscription_usages` (`id`, `seller_id`, `key`, `used`, `created_at`, `updated_at`) VALUES
(1, 1, 'store_limit', 1, '2026-06-10 11:13:17', '2026-06-10 11:13:17'),
(2, 1, 'product_limit', 10, '2026-06-10 13:56:04', '2026-07-03 06:37:56'),
(3, 5, 'store_limit', 1, '2026-07-06 06:20:03', '2026-07-06 06:20:03'),
(4, 5, 'product_limit', 1, '2026-07-06 06:44:03', '2026-07-06 06:44:03');

-- --------------------------------------------------------

--
-- Table structure for table `seller_user`
--

CREATE TABLE `seller_user` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seller_withdrawal_requests`
--

CREATE TABLE `seller_withdrawal_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL COMMENT 'Amount requested for withdrawal',
  `status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `request_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'Note from seller',
  `admin_remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'Remark from admin',
  `processed_at` timestamp NULL DEFAULT NULL COMMENT 'When the request was processed',
  `processed_by` bigint UNSIGNED DEFAULT NULL COMMENT 'Admin who processed the request',
  `transaction_id` bigint UNSIGNED DEFAULT NULL COMMENT 'Related wallet transaction ID',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('aRJ8MRM4Y10neOrR52wNAUP6rJ3FkwcP7NdiRfT4', 2, '104.23.216.35', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo1OntzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czo1NzoiaHR0cHM6Ly9ib3R0ZWdhLnNocmlua2NvbS5jb20vcHVibGljL2NvdW50cmllcz9maW5kPUluZGlhIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjY6Il90b2tlbiI7czo0MDoiTkxCc3RVMXliM2o4V1JGb1RGNU5sRmFCOWliV0N2cExDYVF0UlhRTiI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MjtzOjIyOiJQSFBERUJVR0JBUl9TVEFDS19EQVRBIjthOjA6e319', 1783327935),
('eH6im5TtjTZS66oQxAqSkJZxZhAudgFbHqrMn88J', 1, '104.23.216.34', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoia1Q3RXVza1pUamxaMXFzV01qaDlwSmVSQnRZdms4U1BkTnFnM2E5diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHBzOi8vYm90dGVnYS5zaHJpbmtjb20uY29tL2FkbWluL3NlbGxlcnMvc3RvcmUvMiI7czo1OiJyb3V0ZSI7czoyNDoiYWRtaW4uc2VsbGVycy5zdG9yZS5zaG93Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjIyOiJQSFBERUJVR0JBUl9TVEFDS19EQVRBIjthOjA6e319', 1783321383),
('eVFl1CAcSZNtyqmnyc37Og1pVXCCESnRBfxg6efB', 11, '104.23.216.35', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTjJmM3E2ZGgzeGM1eXdPSEJERjFoOUlnUGtNWEdnRVhrT1pzellOeCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTE7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTk6Imh0dHBzOi8vYm90dGVnYS5zaHJpbmtjb20uY29tL3NlbGxlci9zdG9yZXMvMi9jb25maWd1cmF0aW9uIjtzOjU6InJvdXRlIjtzOjI3OiJzZWxsZXIuc3RvcmVzLmNvbmZpZ3VyYXRpb24iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1783319724);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `variable` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`variable`, `value`, `created_at`, `updated_at`) VALUES
('authentication', '{\"customSms\":false,\"customSmsUrl\":\"\",\"customSmsMethod\":\"\",\"googleRecaptchaSiteKey\":\"\",\"customSmsTokenAccountSid\":\"\",\"customSmsAuthToken\":\"\",\"customSmsTextFormatData\":\"\",\"customSmsHeaderKey\":[],\"customSmsHeaderValue\":[],\"customSmsParamsKey\":[],\"customSmsParamsValue\":[],\"customSmsBodyKey\":[],\"customSmsBodyValue\":[],\"firebase\":true,\"fireBaseApiKey\":\"AIzaSyAOeTX26g8nUfPD6FBM59F5DXplnHmpo98\",\"fireBaseAuthDomain\":\"bottega-flutter-app.firebaseapp.com\",\"fireBaseDatabaseURL\":\"https:\\/\\/bottega-flutter-app-default-rtdb.firebaseio.com\",\"fireBaseProjectId\":\"bottega-flutter-app\",\"fireBaseStorageBucket\":\"bottega-flutter-app.firebasestorage.app\",\"fireBaseMessagingSenderId\":\"779957576924\",\"fireBaseAppId\":\"1:779957576924:web:27280069dad76a2b4ac019\",\"fireBaseMeasurementId\":\"G-N4Q8ZJRDLS\",\"appleLogin\":true,\"googleLogin\":true,\"facebookLogin\":false,\"googleApiKey\":\"AIzaSyBb731kbZuwAtV2BzNH-zcxbeujTzyJIUM\",\"smsGateway\":\"\"}', '2026-06-09 11:56:54', '2026-06-18 10:18:15'),
('email', '{\"smtpHost\":\"smtp.gmail.com\",\"smtpPort\":\"465\",\"smtpEmail\":\"shrinkcomparag@gmail.com\",\"smtpPassword\":\"glgt ztki zvkn azif\",\"smtpEncryption\":\"ssl\",\"smtpContentType\":\"text\"}', '2026-06-18 11:44:13', '2026-06-18 11:44:13'),
('home_general_settings', '{\"title\":\"popular search\",\"searchLabels\":[\"search_for_electronics\",\"search_for_furniture\",\"search_for_daily_essentials\"],\"backgroundType\":\"\",\"backgroundColor\":\"#135345\",\"backgroundImage\":\"\",\"fontColor\":\"#ebede7\",\"icon\":\"settings\\/6a33a0ca6c140-6a2905ae0ab30-bottega-favicon-96x96.png\",\"activeIcon\":\"settings\\/6a33a0ca75a34-6a2905ae0f82e-bottega-favicon-96x96.png\"}', '2026-06-10 06:35:26', '2026-06-18 07:39:54'),
('notification', '{\"firebaseProjectId\":\"bottega-flutter-app\",\"serviceAccountFile\":\"settings\\/service-account-file.json\",\"vapIdKey\":\"\"}', '2026-06-10 06:38:45', '2026-06-10 06:38:45'),
('payment', '{\"stripePayment\":false,\"stripePaymentMode\":\"test\",\"stripePublishableKey\":\"\",\"stripeSecretKey\":\"\",\"stripePaymentEndpointUrl\":\"https:\\/\\/bottega.shrinkcom.com\\/api\\/stripe\\/webhook\",\"stripeWebhookSecretKey\":\"\",\"stripeCurrencyCode\":\"USD\",\"razorpayPayment\":false,\"razorpayPaymentMode\":\"test\",\"razorpayKeyId\":\"\",\"razorpaySecretKey\":\"\",\"razorpayWebhookSecret\":\"\",\"paystackPayment\":false,\"paystackPaymentMode\":\"test\",\"paystackPublicKey\":\"\",\"paystackSecretKey\":\"\",\"paystackWebhookSecret\":\"\",\"paystackCurrencyCode\":\"NGN\",\"walletPayment\":true,\"cod\":true,\"directBankTransfer\":false,\"bankAccountName\":\"\",\"bankAccountNumber\":\"\",\"bankName\":\"\",\"bankCode\":\"\",\"bankExtraNote\":\"\",\"flutterwavePayment\":false,\"flutterwavePaymentMode\":\"test\",\"flutterwavePublicKey\":\"\",\"flutterwaveSecretKey\":\"\",\"flutterwaveEncryptionKey\":\"\",\"flutterwaveWebhookSecret\":\"\",\"flutterwaveCurrencyCode\":\"NGN\"}', '2026-06-09 13:03:14', '2026-06-09 13:03:19'),
('subscription', '{\"enableSubscription\":true,\"subscriptionHeading\":\"\",\"subscriptionDescription\":\"\"}', '2026-06-08 12:57:22', '2026-06-08 12:57:22'),
('system', '{\"appName\":\"Bottega\",\"sellerSupportNumber\":\"+1234567890\",\"sellerSupportEmail\":\"support@bottega.com\",\"systemTimezone\":\"Asia\\/Kolkata\",\"copyrightDetails\":\"@2026 Bottega, All Rights reserved\",\"logo\":\"settings\\/logo-1781015521.png\",\"favicon\":\"settings\\/favicon-1781015521.png\",\"companyAddress\":\"\",\"adminSignature\":\"\",\"enableThirdPartyStoreSync\":false,\"Shopify\":false,\"Woocommerce\":false,\"etsy\":false,\"checkoutType\":\"single_store\",\"minimumCartAmount\":100,\"maximumItemsAllowedInCart\":10,\"lowStockLimit\":\"4\",\"maximumDistanceToNearestStore\":\"\",\"enableWallet\":false,\"welcomeWalletBalanceAmount\":0,\"sellerAppMaintenanceMode\":false,\"sellerAppMaintenanceMessage\":\"We are having an ongoing Maintenance, please wait for sometime\",\"webMaintenanceMode\":false,\"webMaintenanceMessage\":\"We are having an ongoing Maintenance, please wait for sometime\",\"demoMode\":false,\"adminDemoModeMessage\":\"\",\"sellerDemoModeMessage\":\"\",\"customerDemoModeMessage\":\"\",\"customerLocationDemoModeMessage\":\"\",\"deliveryBoyDemoModeMessage\":\"\",\"referEarnStatus\":false,\"referEarnMethodUser\":\"\",\"referEarnBonusUser\":\"\",\"referEarnMaximumBonusAmountUser\":\"\",\"referEarnMethodReferral\":\"\",\"referEarnBonusReferral\":\"\",\"referEarnMaximumBonusAmountReferral\":\"\",\"referEarnMinimumOrderAmount\":\"\",\"referEarnNumberOfTimesBonus\":\"\",\"currency\":\"USD\",\"currencySymbol\":\"$\",\"systemVendorType\":\"multiple\"}', '2026-06-08 12:36:51', '2026-06-09 14:32:01'),
('web', '{\"siteName\":\"Bottega\",\"siteCopyright\":\"@ 2026 bottega all right reserved\",\"customerWebUrl\":\"https:\\/\\/bottega.shrinkcom.com\\/\",\"supportNumber\":\"+1234567890\",\"supportEmail\":\"support@bottega.com\",\"address\":\"test\",\"shortDescription\":\"test\",\"siteHeaderLogo\":\"settings\\/site-header-logo-1781357682.png\",\"siteHeaderDarkLogo\":\"settings\\/site-header-dark-logo-1781357682.png\",\"siteFooterLogo\":\"settings\\/site-footer-logo-1781357682.png\",\"siteFavicon\":\"settings\\/site-favicon-1781357682.png\",\"headerScript\":\"\",\"footerScript\":\"\",\"googleMapKey\":\"AIzaSyBb731kbZuwAtV2BzNH-zcxbeujTzyJIUM\",\"mapIframe\":\"\",\"appDownloadSection\":false,\"appSectionTitle\":\"\",\"appSectionTagline\":\"\",\"appSectionPlaystoreLink\":\"\",\"appSectionAppstoreLink\":\"\",\"appSectionShortDescription\":\"\",\"facebookLink\":\"\",\"instagramLink\":\"\",\"xLink\":\"\",\"youtubeLink\":\"\",\"shippingFeatureSection\":\"\",\"shippingFeatureSectionTitle\":\"\",\"shippingFeatureSectionDescription\":\"\",\"returnFeatureSection\":\"\",\"returnFeatureSectionTitle\":\"\",\"returnFeatureSectionDescription\":\"\",\"safetySecurityFeatureSection\":\"\",\"safetySecurityFeatureSectionTitle\":\"\",\"safetySecurityFeatureSectionDescription\":\"\",\"supportFeatureSection\":\"\",\"supportFeatureSectionTitle\":\"\",\"supportFeatureSectionDescription\":\"\",\"metaKeywords\":\"\",\"metaDescription\":\"\",\"allowedCountries\":[],\"enableCountryValidation\":false,\"defaultLongitude\":\"75.85970502989699\",\"defaultLatitude\":\"22.706875116354368\",\"returnRefundPolicy\":\"\",\"shippingPolicy\":\"\",\"privacyPolicy\":\"\",\"termsCondition\":\"\",\"aboutUs\":\"\",\"pwaName\":\"Bottega\",\"pwaDescription\":\"Bottega\",\"pwaLogo192x192\":\"\",\"pwaLogo512x512\":\"\",\"pwaLogo144x144\":\"\"}', '2026-06-09 11:23:33', '2026-06-13 13:34:42');

-- --------------------------------------------------------

--
-- Table structure for table `shipping_parcels`
--

CREATE TABLE `shipping_parcels` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `delivery_boy_id` bigint UNSIGNED DEFAULT NULL,
  `shipment_id` bigint UNSIGNED DEFAULT NULL,
  `external_shipment_id` bigint UNSIGNED DEFAULT NULL,
  `carrier_id` bigint UNSIGNED DEFAULT NULL,
  `manifest_id` bigint UNSIGNED DEFAULT NULL,
  `manifest_url` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service_code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label_id` bigint UNSIGNED DEFAULT NULL,
  `label_url` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invoice_url` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tracking_id` bigint UNSIGNED NOT NULL,
  `tracking_url` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipment_cost_currency` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipment_cost` decimal(10,2) NOT NULL,
  `weight` double DEFAULT NULL,
  `height` double DEFAULT NULL,
  `breadth` double DEFAULT NULL,
  `length` double DEFAULT NULL,
  `status` enum('pending','shipped','out_for_delivery','delivered') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shipping_parcel_items`
--

CREATE TABLE `shipping_parcel_items` (
  `id` bigint UNSIGNED NOT NULL,
  `parcel_id` bigint UNSIGNED NOT NULL,
  `order_item_id` bigint UNSIGNED NOT NULL,
  `quantity_shipped` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stores`
--

CREATE TABLE `stores` (
  `id` bigint UNSIGNED NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `landmark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `zipcode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `contact_email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `timing` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_number` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_branch_code` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_holder_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `routing_number` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_account_type` enum('checking','savings') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `max_delivery_distance` double NOT NULL DEFAULT '10',
  `order_preparation_time` int NOT NULL DEFAULT '15',
  `promotional_text` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `about_us` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `return_replacement_policy` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `refund_policy` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `terms_and_conditions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `delivery_policy` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `domestic_shipping_charges` decimal(10,2) DEFAULT NULL,
  `international_shipping_charges` decimal(10,2) DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `verification_status` enum('approved','not_approved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `visibility_status` enum('visible','draft') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `fulfillment_type` enum('hyperlocal','regular','both') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'hyperlocal',
  `status` enum('online','offline') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'online',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stores`
--

INSERT INTO `stores` (`id`, `seller_id`, `name`, `slug`, `address`, `city`, `landmark`, `state`, `zipcode`, `country`, `country_code`, `latitude`, `longitude`, `contact_email`, `contact_number`, `description`, `timing`, `tax_name`, `tax_number`, `bank_name`, `bank_branch_code`, `account_holder_name`, `account_number`, `routing_number`, `bank_account_type`, `currency_code`, `max_delivery_distance`, `order_preparation_time`, `promotional_text`, `about_us`, `return_replacement_policy`, `refund_policy`, `terms_and_conditions`, `delivery_policy`, `domestic_shipping_charges`, `international_shipping_charges`, `metadata`, `verification_status`, `visibility_status`, `fulfillment_type`, `status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Shrinkcom Store', 'shrinkcom-store', '22.686770872687838, 75.87145864963531', 'indore', 'near crystal IT park', 'Madhya pradesh', '452001', 'India', '91', 22.68677087, 75.87145865, 'shrinkcom@gmail.com', '1234567889', '<p>testing</p>', 'Mon-Sun 9am-11pm', 'shrinkcom store', '1234567890', 'SBI', 'SBI102462', 'shrinkcom', '1234567890', '1234', 'savings', 'INR', 0, 15, '<p>test</p>', '<p>testing</p>', '<p>test</p>', '<p>test</p>', '<p>test</p>', '<p>test</p>', NULL, NULL, NULL, 'approved', 'visible', 'hyperlocal', 'online', NULL, '2026-06-10 11:13:17', '2026-07-06 08:49:48'),
(2, 5, 'test', 'test', 'Atulya IT Park, Bhanwar Kuwa, Indore', 'Indore', 'Bhanwar Kuwa', 'Madhya Pradesh', '452001', 'India', '91', 22.68702730, 75.87118280, 'akashshrinkcom@gmail.com', '5454864844', NULL, NULL, 'Test', '6373738373', 'Bank of Baroda', 'hdhdhhdhdhdhdhsbj', '162737373773737373773', '2558465956565956565665655', '12', 'savings', 'INR', 10, 15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'approved', 'visible', 'hyperlocal', 'online', NULL, '2026-07-06 06:20:03', '2026-07-06 07:03:03');

-- --------------------------------------------------------

--
-- Table structure for table `store_inventory_logs`
--

CREATE TABLE `store_inventory_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED NOT NULL,
  `change_type` enum('add','remove','adjust') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `reason` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_inventory_logs`
--

INSERT INTO `store_inventory_logs` (`id`, `store_id`, `product_variant_id`, `change_type`, `quantity`, `reason`, `created_at`) VALUES
(1, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-13 11:11:43'),
(2, 1, 1, 'remove', 2, 'Removed from cart by user 6', '2026-06-13 11:11:44'),
(3, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-13 11:11:46'),
(4, 1, 1, 'add', 4, 'Added to cart by user 6', '2026-06-13 11:11:49'),
(5, 1, 1, 'remove', 2, 'Removed from cart by user 6', '2026-06-13 11:11:55'),
(6, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-13 11:12:07'),
(7, 1, 1, 'remove', 2, 'Removed from cart by user 6', '2026-06-13 11:12:28'),
(8, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-13 11:12:34'),
(9, 1, 1, 'remove', 2, 'Removed from cart by user 6', '2026-06-13 11:12:38'),
(10, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-13 11:12:41'),
(11, 1, 1, 'add', 6, 'Added to cart by user 6', '2026-06-13 11:12:43'),
(12, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-13 13:00:19'),
(13, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-06-13 13:03:19'),
(14, 1, 8, 'add', 8, 'Added to cart by user 6', '2026-06-13 13:03:29'),
(15, 1, 8, 'remove', 8, 'Removed from cart by user 6', '2026-06-13 13:04:55'),
(16, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-13 13:08:51'),
(17, 1, 6, 'add', 7, 'Added to cart by user 6', '2026-06-13 13:08:54'),
(18, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-13 13:19:48'),
(19, 1, 6, 'add', 7, 'Added to cart by user 6', '2026-06-13 13:19:48'),
(20, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-16 06:29:20'),
(21, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-16 06:37:13'),
(22, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-16 06:42:03'),
(23, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-06-16 06:42:10'),
(24, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-16 06:42:27'),
(25, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-16 06:42:58'),
(26, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-16 06:52:19'),
(27, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-06-16 06:52:27'),
(28, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-16 06:52:50'),
(29, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-06-16 06:52:56'),
(30, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-16 06:53:08'),
(31, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-06-16 06:54:05'),
(32, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-16 06:59:47'),
(33, 1, 8, 'add', 8, 'Added to cart by user 6', '2026-06-16 07:06:18'),
(34, 1, 6, 'add', 7, 'Added to cart by user 6', '2026-06-16 07:12:32'),
(35, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-16 07:14:52'),
(36, 1, 1, 'remove', 2, 'Removed from cart by user 6', '2026-06-16 07:15:03'),
(37, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-16 07:15:14'),
(38, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-16 09:11:30'),
(39, 1, 1, 'remove', 2, 'Removed from cart by user 6', '2026-06-16 09:11:35'),
(40, 1, 1, 'remove', 2, 'Removed from cart by user 6', '2026-06-16 09:11:37'),
(41, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-16 09:11:42'),
(42, 1, 1, 'add', 2, 'Added to cart by user 6', '2026-06-22 06:46:52'),
(43, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-06-22 06:48:57'),
(44, 1, 8, 'add', 8, 'Added to cart by user 6', '2026-06-30 12:30:42'),
(45, 1, 8, 'remove', 8, 'Removed from cart by user 6', '2026-07-02 07:14:30'),
(46, 1, 8, 'add', 8, 'Added to cart by user 6', '2026-07-02 07:14:43'),
(47, 1, 8, 'remove', 8, 'Removed from cart by user 6', '2026-07-02 07:28:25'),
(48, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-07-02 08:28:33'),
(49, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-07-02 08:28:36'),
(50, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-07-02 08:28:43'),
(51, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-07-02 09:26:15'),
(52, 1, 8, 'add', 8, 'Added to cart by user 6', '2026-07-02 09:26:22'),
(53, 1, 8, 'remove', 8, 'Removed from cart by user 6', '2026-07-02 09:26:25'),
(54, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-07-02 10:41:50'),
(55, 1, 1, 'remove', 2, 'Removed from cart by user 6', '2026-07-02 10:41:50'),
(56, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-07-02 10:50:12'),
(57, 1, 8, 'add', 8, 'Added to cart by user 6', '2026-07-02 12:43:16'),
(58, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-07-03 05:26:29'),
(59, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-07-03 05:26:36'),
(60, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-07-03 05:26:38'),
(61, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-07-03 05:26:41'),
(62, 1, 8, 'remove', 8, 'Removed from cart by user 6', '2026-07-03 05:37:43'),
(63, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-07-03 05:37:54'),
(64, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-07-03 05:38:08'),
(65, 1, 8, 'add', 8, 'Added to cart by user 6', '2026-07-03 05:38:30'),
(66, 1, 8, 'remove', 8, 'Removed from cart by user 6', '2026-07-03 05:38:33'),
(67, 1, 8, 'add', 8, 'Added to cart by user 6', '2026-07-03 05:38:37'),
(68, 1, 8, 'remove', 8, 'Removed from cart by user 6', '2026-07-03 05:38:47'),
(69, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-07-03 05:38:55'),
(70, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-07-03 05:39:12'),
(71, 1, 11, 'add', 1, 'Added to cart by user 6', '2026-07-03 09:34:52'),
(72, 1, 10, 'add', 6, 'Added to cart by user 6', '2026-07-03 09:36:58'),
(73, 1, 10, 'remove', 6, 'Removed from cart by user 6', '2026-07-03 09:37:22'),
(74, 1, 11, 'add', 2, 'Added to cart by user 6', '2026-07-03 12:21:51'),
(75, 1, 11, 'remove', 1, 'Removed from cart by user 6', '2026-07-05 06:56:58'),
(76, 2, 12, 'add', 1, 'Added to cart by user 6', '2026-07-06 07:04:05'),
(77, 2, 12, 'remove', 1, 'Removed from cart by user 6', '2026-07-06 07:21:59'),
(78, 1, 11, 'add', 1, 'Added to cart by user 6', '2026-07-06 07:28:15');

-- --------------------------------------------------------

--
-- Table structure for table `store_product_variants`
--

CREATE TABLE `store_product_variants` (
  `id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `sku` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `special_price` decimal(10,2) NOT NULL,
  `cost` decimal(10,2) NOT NULL,
  `stock` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_product_variants`
--

INSERT INTO `store_product_variants` (`id`, `product_variant_id`, `store_id`, `sku`, `price`, `special_price`, `cost`, `stock`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 2, 1, '22', 300.00, 300.00, 250.00, 2, '2026-06-13 11:17:59', '2026-06-13 11:17:59', NULL),
(3, 3, 1, '56', 600.00, 600.00, 400.00, 3, '2026-06-13 11:25:16', '2026-06-22 06:26:15', '2026-06-22 06:26:15'),
(4, 4, 1, '33', 65.00, 65.00, 50.00, 5, '2026-06-13 11:34:31', '2026-06-13 11:34:31', NULL),
(5, 5, 1, '22', 600.00, 600.00, 40.00, 10, '2026-06-13 11:36:59', '2026-06-13 11:36:59', NULL),
(6, 6, 1, '33', 400.00, 400.00, 100.00, 23, '2026-06-13 11:38:57', '2026-06-13 11:38:57', NULL),
(7, 7, 1, '44', 500.00, 500.00, 44.00, 4, '2026-06-13 11:41:57', '2026-06-13 11:41:57', NULL),
(8, 8, 1, '23', 580.00, 580.00, 58.00, 10, '2026-06-13 11:47:30', '2026-06-13 11:47:30', NULL),
(9, 1, 1, '344', 500.00, 500.00, 2500.00, 25, '2026-06-13 11:56:27', '2026-06-13 11:56:27', NULL),
(10, 9, 1, '33', 400.00, 400.00, 34.00, 11, '2026-06-13 11:58:48', '2026-06-13 11:58:48', NULL),
(11, 10, 1, '55', 700.00, 700.00, 50.00, 33, '2026-06-13 12:00:41', '2026-06-13 12:00:41', NULL),
(13, 11, 1, '20', 20.00, 10.00, 20.00, 20, '2026-07-03 13:54:56', '2026-07-03 13:54:56', NULL),
(14, 12, 2, 'ghgff', 250.00, 100.00, 250.00, 25, '2026-07-06 06:44:03', '2026-07-06 06:44:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `store_zone`
--

CREATE TABLE `store_zone` (
  `id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `zone_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_zone`
--

INSERT INTO `store_zone` (`id`, `store_id`, `zone_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL),
(2, 2, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `duration_type` enum('unlimited','days') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unlimited',
  `duration_days` int DEFAULT NULL,
  `is_free` tinyint(1) NOT NULL DEFAULT '0',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `is_recommended` tinyint(1) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_plans`
--

INSERT INTO `subscription_plans` (`id`, `name`, `description`, `price`, `duration_type`, `duration_days`, `is_free`, `is_default`, `is_recommended`, `status`, `created_at`, `updated_at`) VALUES
(1, 'basic', 'basic plan', 0.00, 'unlimited', NULL, 1, 0, 0, 1, '2026-06-09 13:04:26', '2026-06-09 13:04:26'),
(2, 'Tasha Best54654', 'Quam non quod deleni', 0.00, 'days', 6, 1, 0, 1, 1, '2026-07-03 10:30:39', '2026-07-03 10:30:55');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plan_limits`
--

CREATE TABLE `subscription_plan_limits` (
  `id` bigint UNSIGNED NOT NULL,
  `plan_id` bigint UNSIGNED NOT NULL,
  `key` enum('store_limit','product_limit','role_limit','system_user_limit','variation_product_limit') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_plan_limits`
--

INSERT INTO `subscription_plan_limits` (`id`, `plan_id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 1, 'store_limit', 1, NULL, NULL),
(2, 1, 'product_limit', 10, NULL, NULL),
(3, 1, 'role_limit', 2, NULL, NULL),
(4, 1, 'system_user_limit', 1, NULL, NULL),
(9, 2, 'store_limit', 28, NULL, NULL),
(10, 2, 'product_limit', 29, NULL, NULL),
(11, 2, 'role_limit', 25, NULL, NULL),
(12, 2, 'system_user_limit', 79, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subscription_transactions`
--

CREATE TABLE `subscription_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `seller_id` bigint UNSIGNED NOT NULL,
  `seller_subscription_id` bigint UNSIGNED NOT NULL,
  `plan_id` bigint UNSIGNED NOT NULL,
  `payment_gateway` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','completed','failed','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_transactions`
--

INSERT INTO `subscription_transactions` (`id`, `uuid`, `seller_id`, `seller_subscription_id`, `plan_id`, `payment_gateway`, `transaction_id`, `amount`, `status`, `created_at`, `updated_at`) VALUES
(1, 'ee44567d-7245-4441-999b-6e938cec898d', 1, 1, 1, 'FREE', 'FREE', 0.00, 'completed', '2026-06-10 10:31:41', '2026-06-10 10:31:41'),
(2, 'a0969ff4-7f90-4953-b67b-8070342ffb8d', 2, 2, 1, 'FREE', 'FREE', 0.00, 'completed', '2026-06-10 10:35:47', '2026-06-10 10:35:47'),
(3, '56538954-498e-4a74-95be-4f26cc109e8b', 5, 3, 1, 'wallet', 'FREE', 0.00, 'completed', '2026-07-06 06:03:50', '2026-07-06 06:03:50');

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint UNSIGNED NOT NULL,
  `ticket_type_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `subject` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('open','in_progress','reopen','pending_review','resolved','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_ticket_messages`
--

CREATE TABLE `support_ticket_messages` (
  `id` bigint UNSIGNED NOT NULL,
  `send_by` enum('admin','user') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `ticket_id` bigint UNSIGNED NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_ticket_types`
--

CREATE TABLE `support_ticket_types` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_updates`
--

CREATE TABLE `system_updates` (
  `id` bigint UNSIGNED NOT NULL,
  `version` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `package_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `checksum` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','applied','failed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `applied_by` bigint UNSIGNED DEFAULT NULL,
  `applied_at` timestamp NULL DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `log` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tax_classes`
--

CREATE TABLE `tax_classes` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tax_class_tax_rate`
--

CREATE TABLE `tax_class_tax_rate` (
  `id` bigint UNSIGNED NOT NULL,
  `tax_class_id` bigint UNSIGNED NOT NULL,
  `tax_rate_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tax_rates`
--

CREATE TABLE `tax_rates` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `referral_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `friends_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reward_points` decimal(10,2) NOT NULL DEFAULT '0.00',
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iso_2` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `access_panel` enum('web','admin','seller') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'web' COMMENT 'Defines the access panel for the user: web, admin, or seller',
  `password` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `mobile`, `referral_code`, `friends_code`, `reward_points`, `status`, `name`, `email`, `country`, `iso_2`, `email_verified_at`, `access_panel`, `password`, `remember_token`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '1234567890', NULL, NULL, 0.00, 'active', 'Bottega', 'bottega@gmail.com', NULL, NULL, NULL, 'admin', '$2y$12$FER2jkjMZX27F/lyow6B8uyhDOIY.8dHXf7w9kBMlg/3Xh8Wbz7by', NULL, NULL, '2026-06-08 09:33:36', '2026-06-08 09:33:36'),
(2, '7894561230', NULL, NULL, 0.00, 'active', 'Shrinkcom', 'shrinkcom.seller@bottega.com', NULL, NULL, NULL, 'seller', '$2y$12$N90RI.2IIMFNhS1LTDQepOQMDFknHRoClWwCG6Sinhp1P66w4npOW', NULL, NULL, '2026-06-09 12:56:26', '2026-06-09 12:56:26'),
(3, '+918319220996', NULL, NULL, 0.00, 'active', 'Test', 'devesh.shrinkcom@gmail.com', NULL, NULL, NULL, 'seller', '$2y$12$tl1/XiZLF6mbEZ.2IWSZvOTgRZcUGj.yR4zczQY8SGH2shviDcfFe', NULL, NULL, '2026-06-10 10:13:19', '2026-06-10 10:13:19'),
(4, '+918383835355', NULL, NULL, 0.00, 'active', 'Gary', 'shivani1998rai@gmail.com', NULL, NULL, NULL, 'seller', '$2y$12$BzGS0tQ9Ko3.hNNxJknkmugt9eYM0ChrRi74zFcsmIrMeGFYZna9O', NULL, NULL, '2026-06-10 13:37:09', '2026-06-10 13:37:09'),
(5, '+912536418542', NULL, NULL, 0.00, 'active', 'Hshhs', 'reaujdj@123gmail.com', NULL, NULL, NULL, 'seller', '$2y$12$z4mlg.2iXur1c7LL5avX6.U0/bXc8ndllV/yR8wMQQLI.2ne/eDpS', NULL, NULL, '2026-06-10 14:24:06', '2026-06-10 14:24:06'),
(6, '+918989500336', NULL, NULL, 0.00, 'active', 'shubhanshu', 'soni@gmail.com', NULL, NULL, '2026-06-12 08:51:54', 'web', '$2y$12$FER2jkjMZX27F/lyow6B8uyhDOIY.8dHXf7w9kBMlg/3Xh8Wbz7by', NULL, NULL, '2026-06-12 08:51:54', '2026-06-12 08:51:54'),
(7, '98765893210', NULL, NULL, 0.00, 'active', 'Praveen', 'praveen123@gmail.com', 'India', 'IN', NULL, 'web', '$2y$12$.CZhEr8JZMCA0eincxEzbeWj.1SALZ1vUJ59OZT7Yw7rXVBqnHZWa', NULL, NULL, '2026-06-18 08:20:30', '2026-06-18 08:20:30'),
(8, '987658210', NULL, NULL, 0.00, 'active', 'Praveen', 'praveen1234@gmail.com', 'India', 'IN', NULL, 'web', '$2y$12$AoOdE0JulrpP/MnwcrAjruG9LNGSo2nNk9GqfbpBJouDyZTDpgBPS', NULL, NULL, '2026-06-18 08:26:49', '2026-06-18 08:26:49'),
(9, '6266323139', NULL, NULL, 0.00, 'active', 'Praveen', 'praveenshrinkcom2025@gmail.com', 'India', 'IN', NULL, 'web', '$2y$12$Uv2xR3cMdOnF5AGHcIePieSow.M6KTPFrbKQh8PQ2c/B7EY3GLIx2', NULL, NULL, '2026-06-18 10:22:59', '2026-06-18 10:22:59'),
(10, '6266323138', NULL, NULL, 0.00, 'active', 'Praveen', 'praveenshrinkcom2026@gmail.com', 'India', 'IN', NULL, 'web', '$2y$12$eAj6H.0sAxIM7JsOa29.6uAL3c5O5RoyEhxejBTdROpQoeh5Uj6zS', NULL, NULL, '2026-07-03 08:41:06', '2026-07-03 08:41:06'),
(11, '+919424858697', NULL, NULL, 0.00, 'active', 'Akash', 'akashshrinkcom@gmail.com', NULL, NULL, NULL, 'seller', '$2y$12$DMxb4ZJXXfPpDJiJivx7iOfbMajb38rJnXotJdzy67xQA0NKrm3Bu', NULL, NULL, '2026-07-06 05:53:37', '2026-07-06 05:53:37'),
(12, '6265323139', NULL, NULL, 0.00, 'active', 'Praveen', 'praveenshrinkcom2029@gmail.com', 'India', 'IN', NULL, 'web', '$2y$12$gcZAiJ18KvFy.zlO.b5SOuCq2L0VBMVYbm0i2vwX1F9U7ALDDSi9S', NULL, NULL, '2026-07-06 08:44:50', '2026-07-06 08:44:50'),
(13, '+919685859685', NULL, NULL, 0.00, 'active', 'Shrinkcom Test', 'nirbhikashrinkcom@gmail.com', NULL, NULL, NULL, 'seller', '$2y$12$w0PfF/kzsLJslu/OVgoFBey/YjUXTwSlSrvg5CWn3Bo5ENkqsALLS', NULL, NULL, '2026-07-06 08:50:20', '2026-07-06 08:50:20');

-- --------------------------------------------------------

--
-- Table structure for table `user_fcm_tokens`
--

CREATE TABLE `user_fcm_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `fcm_token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_type` enum('android','ios','web') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_fcm_tokens`
--

INSERT INTO `user_fcm_tokens` (`id`, `user_id`, `fcm_token`, `device_type`, `created_at`, `updated_at`) VALUES
(1, 3, 'eFZWx104RlqJ19h-Mu-W7f:APA91bHmvX3UFu0AbTpPNP3KZgsTC4eO5NXdvefpZ5Nopyrvk75CvcPUUBf41vjL9Tt_bUk9lUv7RjJmggONc_lthNf8IatMQM2qzzYsbcZl32cBZXVBex0', 'android', '2026-06-10 10:19:33', '2026-06-10 10:19:33'),
(2, 3, 'cRcLlZ39QGqB5iO7DFJa6x:APA91bGG2E8Vz2uTVv8IKBKI6vr9BY1J2pesDwIuM2S1PPTDFcPGnTHGp4zElVOMXfIqEJiM4hjlWvq2_b3rpxzc6BmN5nrl2Iqj88QhUs_gsg1SAKXcTnQ', 'android', '2026-06-10 10:27:12', '2026-06-10 10:27:12'),
(3, 2, 'eLbV1uOtRQmYJeY_l8x39k:APA91bE97q1k4OcdsKRgh6e-ZDmAKaPc7LyfUoOuxyk4etjZbuvd-pAQq0fkDS2OjcnBdJhjsSDML3JSS_kuKMtHbH0hxvApusBv2Vc9WB0KJqjjnFdqej8', 'android', '2026-06-10 13:37:42', '2026-06-10 13:47:28'),
(4, 2, 'd3Uwm1ADRaae5hO1Fs06jX:APA91bHG1_SC2yocsdq2aS0zd-KPXwM9NccKypz5GbDmE24F_bS_yM_3TF9NcgOsWSTF3vs_RApmM2XhIhlTnJeA_jjUyLh9nqwLicGA09PPdgRRZewx_dQ', 'android', '2026-06-10 14:56:51', '2026-06-10 14:56:51'),
(5, 6, 'cZiAHLjMQe-vr7zJH5-Twj:APA91bEDtDaqn4UiCWO9oz5AHP4e0GfqOBeg6D5sO3j-uEyN8WdPKP7VR49CxeiNF41YGna1hAJ4GK0G8LfbeXrvBywneW6RHl2yDKvl9a4qC_1zaROcEz8', 'android', '2026-06-12 08:55:17', '2026-06-12 08:55:17'),
(6, 3, 'djcuGFuTTA2XRXgZXoBBs6:APA91bEyyCHiS-fLIb4ss8sLRKLCBPo-pp8inEYanA9VwO2CVpBXtE4akFuDZckBhomif5_4wfY9Q2JhV5UqR9kIqU1Q1lnI_yWYwG2Kchl9OUqHjYdun8I', 'android', '2026-06-12 10:07:15', '2026-06-19 08:23:34'),
(7, 6, 'eeOf7gbQTjSOXpPtyB3dhV:APA91bGyMIniCl5ejMCJHMo-k_F8Ylq36jxHilmu04Qe87gCmXjpZPO6Po4ZfZuWDfqXA73Tmj7K8sUtezFjN_Sf-xKyiToP69sDBHgmHns4lQMZrDOti_s', 'android', '2026-06-13 11:06:51', '2026-06-13 11:06:51'),
(8, 6, 'fuPHPfDzQXehoCEbpSg8h7:APA91bHdH1dt_G0VB15qcctbmBmWevV36ZNqAwsxJ7P4OXcRC-nEHARMzU17M2OLodsxIVXHc7WR3qU6NdSWDGebpjRoYqtmzNHmmhTJqTikN__T4-jUQ-E', 'android', '2026-06-13 13:30:32', '2026-06-13 13:30:32'),
(9, 6, 'dh48rhLTQRuAsMq5YUEEmb:APA91bG541lfiOqjVuYot-XDWaijifAv16C1v3dF6NU3nwCB1LE5RVv72mItWURwSdqj31rV0ltT-yX2bOM--w--FU75P2L9idZj11JUoIRpytboFmUcxOw', 'android', '2026-06-27 10:35:26', '2026-06-27 10:35:26'),
(10, 6, 'emPw0tvQTVGevfaZsebWNk:APA91bELicdDYV7xjFihQ3WCq2gcjS4nljDhAc3F-xze6xOblIoSfUTf1Y91zS0boe1F7l1-S0KWRGPsBDwRo_BVXuY817ahoTeWJdE43OqK2Sf7rw7H9D4', 'android', '2026-06-30 11:52:08', '2026-06-30 11:52:08'),
(11, 6, 'dVri9UMRQ5mtyS5TWFRqmE:APA91bEy8gy7BuaMrY3bKSe6a3dmYtgis5O-Ut_cVCqM_gJiXfrK3uJ_3Ld6pY5tMKIoEZ56STg7WfFKvPf9BxNt8ytWQlmZp_Sl0BMPQJEIh0sHjD1-N5U', 'android', '2026-07-01 05:26:45', '2026-07-01 05:26:45'),
(12, 6, 'fPRRc_GjSgOLEufEmJum9X:APA91bG5UN5OMRUuHGzHMmcACUGsKWfudi78KnC2wRQ4T8yN4U1UmWcA3oJ0q5x7Z4YOlAQQrV01G101k0PY4SYX2MouG1nECCj7tNTVNJIIE7X4r7bJ5CA', 'android', '2026-07-01 12:57:01', '2026-07-01 12:57:01'),
(13, 6, 'cMjp83xeRX604u_BwqkLts:APA91bHh1FytEFZ2UIJX855Vs6-pWV3CT96ESqxIinULYRV6wJmMRqf0YVXJHfpkacBbmpPDuXyhq43hK4JZOPGnYE7opeN4cYbPjjj6WpdVG-V__Mje4EM', 'android', '2026-07-02 06:59:06', '2026-07-02 06:59:06'),
(14, 6, 'ewtFbpB7S1aY4oaUcE3FPD:APA91bHo8r032Rqxzta9wv78p_bcHsQWkRD2L91Yv80DgcZCbyWDMbQKWbcR1_kWC2dklcpGOps9udWTo5ZfDugKz-6HpKTnbej4dB_w_aKmtvP0mUxpW2I', 'android', '2026-07-03 05:20:46', '2026-07-03 05:20:46'),
(15, 2, 'eSEX1IsERR-trrK3n0IaGm:APA91bHiSauuFz0eKKbZ6wqQFQiyIAsoZPMFEojh00pwKsC_8wqBzJkFS2vHZUwll8yRQh_dSreWsZ3s2vf_mfiiZNPTVoXxw7VTkOMwpBMRHvYrGC2XbPk', 'android', '2026-07-03 05:44:49', '2026-07-03 05:44:49'),
(16, 6, 'ea10_6GwSxu6loWnD98KcY:APA91bGXN4QV6frCUSuV5TX9qQy0_Y7Hf55_7ypgFoTViOCn3FCw-hZuZhD7lTxSWi4CC-nrmWTDw-Zwd7EpYeBWnfzNlDacGoRcbxQicEvr292pkkRT1mk', 'android', '2026-07-03 09:33:17', '2026-07-03 09:33:17'),
(17, 6, 'fc8KYO8GQW-pGIspjGOUl6:APA91bFa7rQPZmZ8VWbmbfeDm5y2KUbQGCSscUSIm4cy7JxE6zcrzbizkieiKzzXg1vgb23YMzOeuhkAxJK1MUWAQNbEQSgxciKePQcfCn-rbPd6hYLCsGc', 'android', '2026-07-05 06:56:42', '2026-07-05 06:56:42'),
(18, 11, 'f0utuI_7SbG6VLd5rhrEru:APA91bGVG-_YwbFAaOI3pKpTMvwdnyVPgfli-XQW_y9lIgaq-foH5DBcO4B3bNy8tyYtzpl3TkN8Px4KMSCKKK7oPMS8shOnXIs-4iy7WsvqbWuCqV0PieY', 'android', '2026-07-06 06:03:36', '2026-07-06 06:03:36'),
(19, 6, 'ek9nITy5S4WCNisG28AXlv:APA91bGbpSt-57zPPQmJdlBBMkwF5BRxdw00RIMlq_xcHvoKZ9sgSHElLhKFBM_D2m8iKCyCGVwNB5plQIZReKz1vPPj06A_vnGUzM2Ey3HYZuvEX47DHtc', 'android', '2026-07-06 06:49:38', '2026-07-06 06:49:38');

-- --------------------------------------------------------

--
-- Table structure for table `user_otps`
--

CREATE TABLE `user_otps` (
  `id` bigint UNSIGNED NOT NULL,
  `mobile` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` timestamp NOT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `attempts` tinyint UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_otps`
--

INSERT INTO `user_otps` (`id`, `mobile`, `email`, `otp`, `expires_at`, `verified_at`, `attempts`, `created_at`, `updated_at`) VALUES
(1, '8319220996', NULL, '878325', '2026-06-10 15:30:22', NULL, 0, '2026-06-10 15:20:22', '2026-06-10 15:20:22'),
(2, '5675686868', NULL, '394326', '2026-06-11 06:37:04', NULL, 0, '2026-06-11 06:27:04', '2026-06-11 06:27:04'),
(3, '6263882639', NULL, '700193', '2026-06-16 06:34:08', NULL, 0, '2026-06-11 06:27:16', '2026-06-16 06:24:08'),
(4, '8989500336', NULL, '548442', '2026-06-11 12:17:44', NULL, 0, '2026-06-11 12:07:44', '2026-06-11 12:07:44'),
(5, '6266323139', NULL, '730633', '2026-06-18 10:35:03', NULL, 1, '2026-06-18 07:03:03', '2026-06-18 10:25:23'),
(6, '', 'praveenshrinkcom2025@gmail.com', '104847', '2026-06-18 13:06:11', NULL, 0, '2026-06-18 11:49:12', '2026-06-18 12:56:11'),
(7, '2025', NULL, '273445', '2026-06-18 12:01:43', NULL, 1, '2026-06-18 11:51:43', '2026-06-18 11:52:59'),
(8, '', '8978978090', '226217', '2026-06-18 13:07:58', NULL, 0, '2026-06-18 12:57:58', '2026-06-18 12:57:58'),
(9, '', 'devesh.shrinkcom@gmail.com', '249761', '2026-06-19 08:30:24', '2026-06-19 08:21:39', 0, '2026-06-19 08:20:24', '2026-06-19 08:21:39'),
(10, '', 'cjcj', '882043', '2026-07-03 06:12:37', NULL, 0, '2026-07-03 06:02:37', '2026-07-03 06:02:37'),
(11, '', 'hchchcj', '867108', '2026-07-03 06:18:59', NULL, 0, '2026-07-03 06:08:33', '2026-07-03 06:08:59'),
(12, '', 'raishivi@gmail.com', '670232', '2026-07-05 07:06:06', NULL, 0, '2026-07-05 06:56:06', '2026-07-05 06:56:06'),
(13, '', 'shivani.shrinkcom@gmail.com', '236334', '2026-07-06 05:04:42', '2026-07-06 04:55:33', 0, '2026-07-06 04:42:03', '2026-07-06 04:55:33'),
(14, '', 'shrinkcomnirbhika@gmail.com', '269699', '2026-07-06 06:42:33', NULL, 0, '2026-07-06 05:05:15', '2026-07-06 06:32:33');

-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `balance` decimal(10,2) NOT NULL,
  `blocked_balance` decimal(15,2) NOT NULL DEFAULT '0.00',
  `currency_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallets`
--

INSERT INTO `wallets` (`id`, `user_id`, `balance`, `blocked_balance`, `currency_code`, `created_at`, `updated_at`) VALUES
(1, 2, 0.00, 0.00, 'USD', '2026-06-09 12:59:17', '2026-06-09 12:59:17'),
(2, 3, 0.00, 0.00, 'USD', '2026-06-10 10:19:36', '2026-06-10 10:19:36'),
(3, 6, 0.00, 0.00, 'USD', '2026-06-13 11:11:49', '2026-06-13 11:11:49'),
(4, 11, 0.00, 0.00, 'USD', '2026-07-06 06:03:41', '2026-07-06 06:03:41');

-- --------------------------------------------------------

--
-- Table structure for table `wallet_transactions`
--

CREATE TABLE `wallet_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `wallet_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `store_id` bigint UNSIGNED DEFAULT NULL,
  `transaction_type` enum('deposit','payment','refund','adjustment') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_method` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `status` enum('pending','completed','failed','cancelled','refunded','partially_refunded') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `transaction_reference` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Transaction ID from payment gateway',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallet_transactions`
--

INSERT INTO `wallet_transactions` (`id`, `wallet_id`, `user_id`, `order_id`, `store_id`, `transaction_type`, `payment_method`, `amount`, `currency_code`, `status`, `transaction_reference`, `description`, `created_at`, `updated_at`) VALUES
(1, 4, 11, NULL, NULL, 'payment', 'wallet', 0.00, 'USD', 'completed', NULL, 'Subscription purchase: basic', '2026-07-06 06:03:50', '2026-07-06 06:03:50');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `user_id`, `title`, `slug`, `created_at`, `updated_at`) VALUES
(3, 6, 'food', 'food', '2026-06-16 06:44:08', '2026-06-16 06:44:08'),
(5, 6, 'grocery', 'grocery', '2026-06-16 09:13:25', '2026-06-16 09:13:25');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist_items`
--

CREATE TABLE `wishlist_items` (
  `id` bigint UNSIGNED NOT NULL,
  `wishlist_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `product_variant_id` bigint UNSIGNED DEFAULT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlist_items`
--

INSERT INTO `wishlist_items` (`id`, `wishlist_id`, `product_id`, `product_variant_id`, `store_id`, `created_at`, `updated_at`) VALUES
(3, 3, 6, 6, 1, '2026-06-16 07:12:09', '2026-06-16 07:12:09'),
(11, 5, 10, 10, 1, '2026-07-03 05:25:18', '2026-07-03 05:25:18'),
(12, 5, 9, 9, 1, '2026-07-03 05:26:11', '2026-07-03 05:26:11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_user_id_foreign` (`user_id`);

--
-- Indexes for table `app_notifications`
--
ALTER TABLE `app_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`),
  ADD KEY `notifications_store_id_foreign` (`store_id`),
  ADD KEY `notifications_order_id_foreign` (`order_id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `banners_slug_unique` (`slug`),
  ADD KEY `banners_product_id_foreign` (`product_id`),
  ADD KEY `banners_category_id_foreign` (`category_id`),
  ADD KEY `banners_brand_id_foreign` (`brand_id`),
  ADD KEY `banners_scope_id_foreign` (`scope_id`),
  ADD KEY `banners_scope_type_scope_id_index` (`scope_type`,`scope_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_uuid_unique` (`uuid`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`),
  ADD KEY `brands_scope_id_foreign` (`scope_id`),
  ADD KEY `brands_scope_type_scope_id_index` (`scope_type`,`scope_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `carts_uuid_unique` (`uuid`),
  ADD KEY `carts_user_id_foreign` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_cart_id_foreign` (`cart_id`),
  ADD KEY `cart_items_product_id_foreign` (`product_id`),
  ADD KEY `cart_items_product_variant_id_foreign` (`product_variant_id`),
  ADD KEY `cart_items_store_id_foreign` (`store_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_uuid_unique` (`uuid`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`),
  ADD KEY `categories_sort_order_index` (`sort_order`);

--
-- Indexes for table `category_featured_section`
--
ALTER TABLE `category_featured_section`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_featured_section_category_id_featured_section_id_unique` (`category_id`,`featured_section_id`),
  ADD KEY `category_featured_section_category_id_index` (`category_id`),
  ADD KEY `category_featured_section_featured_section_id_index` (`featured_section_id`);

--
-- Indexes for table `category_product`
--
ALTER TABLE `category_product`
  ADD PRIMARY KEY (`category_id`,`product_id`),
  ADD KEY `category_product_product_id_foreign` (`product_id`);

--
-- Indexes for table `category_product_conditions`
--
ALTER TABLE `category_product_conditions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_product_conditions_category_id_foreign` (`category_id`),
  ADD KEY `category_product_conditions_product_condition_id_foreign` (`product_condition_id`);

--
-- Indexes for table `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `collections_uuid_unique` (`uuid`),
  ADD UNIQUE KEY `collections_slug_unique` (`slug`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custom_product_fields`
--
ALTER TABLE `custom_product_fields`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `custom_product_fields_uuid_unique` (`uuid`);

--
-- Indexes for table `custom_product_sections`
--
ALTER TABLE `custom_product_sections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `custom_product_sections_uuid_unique` (`uuid`),
  ADD KEY `custom_product_sections_product_id_sort_order_index` (`product_id`,`sort_order`);

--
-- Indexes for table `custom_product_section_field`
--
ALTER TABLE `custom_product_section_field`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `custom_section_field_unique` (`custom_product_section_id`,`custom_product_field_id`),
  ADD KEY `custom_product_section_field_custom_product_field_id_foreign` (`custom_product_field_id`),
  ADD KEY `cpsf_section_sort_idx` (`custom_product_section_id`,`sort_order`);

--
-- Indexes for table `delivery_boys`
--
ALTER TABLE `delivery_boys`
  ADD PRIMARY KEY (`id`),
  ADD KEY `delivery_boys_delivery_zone_id_foreign` (`delivery_zone_id`);

--
-- Indexes for table `delivery_boy_assignments`
--
ALTER TABLE `delivery_boy_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `delivery_boy_assignments_order_id_foreign` (`order_id`),
  ADD KEY `delivery_boy_assignments_delivery_boy_id_foreign` (`delivery_boy_id`),
  ADD KEY `delivery_boy_assignments_transaction_id_foreign` (`transaction_id`),
  ADD KEY `delivery_boy_assignments_order_item_id_foreign` (`order_item_id`),
  ADD KEY `delivery_boy_assignments_return_id_foreign` (`return_id`);

--
-- Indexes for table `delivery_boy_cash_transactions`
--
ALTER TABLE `delivery_boy_cash_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_dbc_assignment` (`delivery_boy_assignment_id`),
  ADD KEY `fk_dbc_order` (`order_id`),
  ADD KEY `fk_dbc_boy` (`delivery_boy_id`);

--
-- Indexes for table `delivery_boy_locations`
--
ALTER TABLE `delivery_boy_locations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `delivery_boy_locations_delivery_boy_id_unique` (`delivery_boy_id`);

--
-- Indexes for table `delivery_boy_withdrawal_requests`
--
ALTER TABLE `delivery_boy_withdrawal_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `delivery_boy_withdrawal_requests_processed_by_foreign` (`processed_by`),
  ADD KEY `delivery_boy_withdrawal_requests_user_id_index` (`user_id`),
  ADD KEY `delivery_boy_withdrawal_requests_delivery_boy_id_index` (`delivery_boy_id`),
  ADD KEY `delivery_boy_withdrawal_requests_status_index` (`status`);

--
-- Indexes for table `delivery_feedback`
--
ALTER TABLE `delivery_feedback`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `delivery_feedback_slug_unique` (`slug`),
  ADD KEY `delivery_feedback_user_id_foreign` (`user_id`),
  ADD KEY `delivery_feedback_order_id_foreign` (`order_id`),
  ADD KEY `delivery_feedback_delivery_boy_id_foreign` (`delivery_boy_id`);

--
-- Indexes for table `delivery_time_slots`
--
ALTER TABLE `delivery_time_slots`
  ADD PRIMARY KEY (`id`),
  ADD KEY `delivery_time_slots_store_id_foreign` (`store_id`);

--
-- Indexes for table `delivery_zones`
--
ALTER TABLE `delivery_zones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `delivery_zones_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `featured_sections`
--
ALTER TABLE `featured_sections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `featured_sections_slug_unique` (`slug`),
  ADD KEY `featured_sections_sort_order_index` (`sort_order`),
  ADD KEY `featured_sections_slug_index` (`slug`),
  ADD KEY `featured_sections_section_type_index` (`section_type`),
  ADD KEY `featured_sections_scope_id_foreign` (`scope_id`);

--
-- Indexes for table `following_sellers`
--
ALTER TABLE `following_sellers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gift_cards`
--
ALTER TABLE `gift_cards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `gift_cards_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `global_product_attributes`
--
ALTER TABLE `global_product_attributes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `global_product_attributes_slug_unique` (`slug`),
  ADD KEY `global_product_attributes_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `global_product_attribute_values`
--
ALTER TABLE `global_product_attribute_values`
  ADD PRIMARY KEY (`id`),
  ADD KEY `global_product_attribute_values_global_attribute_id_foreign` (`global_attribute_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_order_column_index` (`order_column`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_uuid_unique` (`uuid`),
  ADD UNIQUE KEY `orders_slug_unique` (`slug`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_delivery_time_slot_id_foreign` (`delivery_time_slot_id`),
  ADD KEY `orders_delivery_boy_id_foreign` (`delivery_boy_id`),
  ADD KEY `orders_delivery_zone_id_foreign` (`delivery_zone_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`),
  ADD KEY `order_items_product_variant_id_foreign` (`product_variant_id`),
  ADD KEY `order_items_store_id_foreign` (`store_id`);

--
-- Indexes for table `order_item_returns`
--
ALTER TABLE `order_item_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_item_returns_order_item_id_foreign` (`order_item_id`),
  ADD KEY `order_item_returns_order_id_foreign` (`order_id`),
  ADD KEY `order_item_returns_user_id_foreign` (`user_id`),
  ADD KEY `order_item_returns_seller_id_foreign` (`seller_id`),
  ADD KEY `order_item_returns_store_id_foreign` (`store_id`),
  ADD KEY `order_item_returns_delivery_boy_id_foreign` (`delivery_boy_id`);

--
-- Indexes for table `order_payment_transactions`
--
ALTER TABLE `order_payment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_payment_transactions_uuid_unique` (`uuid`),
  ADD KEY `order_payment_transactions_order_id_foreign` (`order_id`),
  ADD KEY `order_payment_transactions_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_promo_line`
--
ALTER TABLE `order_promo_line`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_promo_line_order_id_foreign` (`order_id`),
  ADD KEY `order_promo_line_promo_id_foreign` (`promo_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_uuid_unique` (`uuid`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD UNIQUE KEY `products_product_identity_unique` (`product_identity`),
  ADD KEY `products_seller_id_foreign` (`seller_id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_product_condition_id_foreign` (`product_condition_id`);

--
-- Indexes for table `product_conditions`
--
ALTER TABLE `product_conditions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_conditions_uuid_unique` (`uuid`),
  ADD UNIQUE KEY `product_conditions_slug_unique` (`slug`),
  ADD KEY `product_conditions_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_faqs`
--
ALTER TABLE `product_faqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_faqs_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_taxes`
--
ALTER TABLE `product_taxes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_taxes_product_id_foreign` (`product_id`),
  ADD KEY `product_taxes_tax_class_id_foreign` (`tax_class_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_variants_slug_unique` (`slug`),
  ADD KEY `product_variants_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_variant_attributes`
--
ALTER TABLE `product_variant_attributes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_variant_attributes_product_variant_id_foreign` (`product_variant_id`),
  ADD KEY `product_variant_attributes_global_attribute_id_foreign` (`global_attribute_id`),
  ADD KEY `product_variant_attributes_global_attribute_value_id_foreign` (`global_attribute_value_id`),
  ADD KEY `product_variant_attributes_product_id_foreign` (`product_id`);

--
-- Indexes for table `promo`
--
ALTER TABLE `promo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `promo_code_unique` (`code`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reviews_slug_unique` (`slug`),
  ADD UNIQUE KEY `reviews_order_item_id_unique` (`order_item_id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_team_id_guard_name_name_unique` (`team_id`,`guard_name`,`name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sellers`
--
ALTER TABLE `sellers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seller_feedback`
--
ALTER TABLE `seller_feedback`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `seller_feedback_slug_unique` (`slug`),
  ADD UNIQUE KEY `seller_feedback_order_item_id_unique` (`order_item_id`),
  ADD KEY `seller_feedback_user_id_foreign` (`user_id`),
  ADD KEY `seller_feedback_seller_id_foreign` (`seller_id`),
  ADD KEY `seller_feedback_order_id_foreign` (`order_id`),
  ADD KEY `seller_feedback_store_id_foreign` (`store_id`);

--
-- Indexes for table `seller_orders`
--
ALTER TABLE `seller_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_orders_order_id_foreign` (`order_id`),
  ADD KEY `seller_orders_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `seller_order_items`
--
ALTER TABLE `seller_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_order_items_seller_order_id_foreign` (`seller_order_id`),
  ADD KEY `seller_order_items_product_id_foreign` (`product_id`),
  ADD KEY `seller_order_items_product_variant_id_foreign` (`product_variant_id`),
  ADD KEY `seller_order_items_order_item_id_foreign` (`order_item_id`);

--
-- Indexes for table `seller_statements`
--
ALTER TABLE `seller_statements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_statements_seller_id_posted_at_index` (`seller_id`,`posted_at`),
  ADD KEY `seller_statements_order_id_index` (`order_id`),
  ADD KEY `seller_statements_order_item_id_index` (`order_item_id`),
  ADD KEY `seller_statements_return_id_index` (`return_id`),
  ADD KEY `seller_statements_entry_type_index` (`entry_type`),
  ADD KEY `seller_statements_seller_id_settlement_status_index` (`seller_id`,`settlement_status`),
  ADD KEY `seller_statements_settlement_status_posted_at_index` (`settlement_status`,`posted_at`);

--
-- Indexes for table `seller_subscriptions`
--
ALTER TABLE `seller_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_subscriptions_seller_id_foreign` (`seller_id`),
  ADD KEY `seller_subscriptions_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `seller_subscription_snapshots`
--
ALTER TABLE `seller_subscription_snapshots`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_subscription_snapshots_seller_subscription_id_foreign` (`seller_subscription_id`);

--
-- Indexes for table `seller_subscription_usages`
--
ALTER TABLE `seller_subscription_usages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_subscription_usages_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `seller_user`
--
ALTER TABLE `seller_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_seller_user` (`user_id`,`seller_id`),
  ADD KEY `seller_user_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `seller_withdrawal_requests`
--
ALTER TABLE `seller_withdrawal_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_withdrawal_requests_processed_by_foreign` (`processed_by`),
  ADD KEY `seller_withdrawal_requests_user_id_index` (`user_id`),
  ADD KEY `seller_withdrawal_requests_seller_id_index` (`seller_id`),
  ADD KEY `seller_withdrawal_requests_status_index` (`status`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`variable`);

--
-- Indexes for table `shipping_parcels`
--
ALTER TABLE `shipping_parcels`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shipping_parcels_order_id_foreign` (`order_id`),
  ADD KEY `shipping_parcels_store_id_foreign` (`store_id`),
  ADD KEY `shipping_parcels_delivery_boy_id_foreign` (`delivery_boy_id`);

--
-- Indexes for table `shipping_parcel_items`
--
ALTER TABLE `shipping_parcel_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shipping_parcel_items_parcel_id_foreign` (`parcel_id`),
  ADD KEY `shipping_parcel_items_order_item_id_foreign` (`order_item_id`);

--
-- Indexes for table `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stores_slug_unique` (`slug`),
  ADD KEY `stores_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `store_inventory_logs`
--
ALTER TABLE `store_inventory_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_inventory_logs_store_id_foreign` (`store_id`),
  ADD KEY `store_inventory_logs_product_variant_id_foreign` (`product_variant_id`);

--
-- Indexes for table `store_product_variants`
--
ALTER TABLE `store_product_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_product_variants_product_variant_id_foreign` (`product_variant_id`),
  ADD KEY `store_product_variants_store_id_foreign` (`store_id`);

--
-- Indexes for table `store_zone`
--
ALTER TABLE `store_zone`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_zone_store_id_foreign` (`store_id`),
  ADD KEY `store_zone_zone_id_foreign` (`zone_id`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscription_plan_limits`
--
ALTER TABLE `subscription_plan_limits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscription_plan_limits_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `subscription_transactions`
--
ALTER TABLE `subscription_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscription_transactions_uuid_unique` (`uuid`),
  ADD KEY `subscription_transactions_seller_id_foreign` (`seller_id`),
  ADD KEY `subscription_transactions_seller_subscription_id_foreign` (`seller_subscription_id`),
  ADD KEY `subscription_transactions_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `support_tickets_slug_unique` (`slug`),
  ADD KEY `support_tickets_ticket_type_id_foreign` (`ticket_type_id`),
  ADD KEY `support_tickets_user_id_foreign` (`user_id`);

--
-- Indexes for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `support_ticket_messages_user_id_foreign` (`user_id`),
  ADD KEY `support_ticket_messages_ticket_id_foreign` (`ticket_id`);

--
-- Indexes for table `support_ticket_types`
--
ALTER TABLE `support_ticket_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_updates`
--
ALTER TABLE `system_updates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `system_updates_version_index` (`version`);

--
-- Indexes for table `tax_classes`
--
ALTER TABLE `tax_classes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tax_class_tax_rate`
--
ALTER TABLE `tax_class_tax_rate`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tax_class_tax_rate_tax_class_id_tax_rate_id_unique` (`tax_class_id`,`tax_rate_id`),
  ADD KEY `tax_class_tax_rate_tax_rate_id_foreign` (`tax_rate_id`);

--
-- Indexes for table `tax_rates`
--
ALTER TABLE `tax_rates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_mobile_unique` (`mobile`);

--
-- Indexes for table `user_fcm_tokens`
--
ALTER TABLE `user_fcm_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_fcm_tokens_fcm_token_unique` (`fcm_token`),
  ADD KEY `user_fcm_tokens_user_id_foreign` (`user_id`);

--
-- Indexes for table `user_otps`
--
ALTER TABLE `user_otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_otps_mobile_expires_at_index` (`mobile`,`expires_at`),
  ADD KEY `user_otps_mobile_index` (`mobile`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallets_user_id_foreign` (`user_id`);

--
-- Indexes for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wallet_transactions_transaction_reference_unique` (`transaction_reference`),
  ADD KEY `wallet_transactions_wallet_id_foreign` (`wallet_id`),
  ADD KEY `wallet_transactions_user_id_foreign` (`user_id`),
  ADD KEY `wallet_transactions_order_id_foreign` (`order_id`),
  ADD KEY `wallet_transactions_store_id_foreign` (`store_id`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wishlists_user_id_slug_unique` (`user_id`,`slug`);

--
-- Indexes for table `wishlist_items`
--
ALTER TABLE `wishlist_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wishlist_items_wishlist_id_foreign` (`wishlist_id`),
  ADD KEY `wishlist_items_product_id_foreign` (`product_id`),
  ADD KEY `wishlist_items_product_variant_id_foreign` (`product_variant_id`),
  ADD KEY `wishlist_items_store_id_foreign` (`store_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `app_notifications`
--
ALTER TABLE `app_notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `category_featured_section`
--
ALTER TABLE `category_featured_section`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `category_product_conditions`
--
ALTER TABLE `category_product_conditions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `collections`
--
ALTER TABLE `collections`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=251;

--
-- AUTO_INCREMENT for table `custom_product_fields`
--
ALTER TABLE `custom_product_fields`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_product_sections`
--
ALTER TABLE `custom_product_sections`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_product_section_field`
--
ALTER TABLE `custom_product_section_field`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_boys`
--
ALTER TABLE `delivery_boys`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_boy_assignments`
--
ALTER TABLE `delivery_boy_assignments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_boy_cash_transactions`
--
ALTER TABLE `delivery_boy_cash_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_boy_locations`
--
ALTER TABLE `delivery_boy_locations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_boy_withdrawal_requests`
--
ALTER TABLE `delivery_boy_withdrawal_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_feedback`
--
ALTER TABLE `delivery_feedback`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_time_slots`
--
ALTER TABLE `delivery_time_slots`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_zones`
--
ALTER TABLE `delivery_zones`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `featured_sections`
--
ALTER TABLE `featured_sections`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `following_sellers`
--
ALTER TABLE `following_sellers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gift_cards`
--
ALTER TABLE `gift_cards`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `global_product_attributes`
--
ALTER TABLE `global_product_attributes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `global_product_attribute_values`
--
ALTER TABLE `global_product_attribute_values`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=146;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_item_returns`
--
ALTER TABLE `order_item_returns`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_payment_transactions`
--
ALTER TABLE `order_payment_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_promo_line`
--
ALTER TABLE `order_promo_line`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `product_conditions`
--
ALTER TABLE `product_conditions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_faqs`
--
ALTER TABLE `product_faqs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_taxes`
--
ALTER TABLE `product_taxes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `product_variant_attributes`
--
ALTER TABLE `product_variant_attributes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `promo`
--
ALTER TABLE `promo`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sellers`
--
ALTER TABLE `sellers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `seller_feedback`
--
ALTER TABLE `seller_feedback`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seller_orders`
--
ALTER TABLE `seller_orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seller_order_items`
--
ALTER TABLE `seller_order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seller_statements`
--
ALTER TABLE `seller_statements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seller_subscriptions`
--
ALTER TABLE `seller_subscriptions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `seller_subscription_snapshots`
--
ALTER TABLE `seller_subscription_snapshots`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `seller_subscription_usages`
--
ALTER TABLE `seller_subscription_usages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `seller_user`
--
ALTER TABLE `seller_user`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seller_withdrawal_requests`
--
ALTER TABLE `seller_withdrawal_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipping_parcels`
--
ALTER TABLE `shipping_parcels`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipping_parcel_items`
--
ALTER TABLE `shipping_parcel_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stores`
--
ALTER TABLE `stores`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `store_inventory_logs`
--
ALTER TABLE `store_inventory_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `store_product_variants`
--
ALTER TABLE `store_product_variants`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `store_zone`
--
ALTER TABLE `store_zone`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `subscription_plan_limits`
--
ALTER TABLE `subscription_plan_limits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `subscription_transactions`
--
ALTER TABLE `subscription_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_ticket_types`
--
ALTER TABLE `support_ticket_types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_updates`
--
ALTER TABLE `system_updates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tax_classes`
--
ALTER TABLE `tax_classes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tax_class_tax_rate`
--
ALTER TABLE `tax_class_tax_rate`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tax_rates`
--
ALTER TABLE `tax_rates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `user_fcm_tokens`
--
ALTER TABLE `user_fcm_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `user_otps`
--
ALTER TABLE `user_otps`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `wishlist_items`
--
ALTER TABLE `wishlist_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `app_notifications`
--
ALTER TABLE `app_notifications`
  ADD CONSTRAINT `notifications_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `notifications_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `banners`
--
ALTER TABLE `banners`
  ADD CONSTRAINT `banners_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `banners_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `banners_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `banners_scope_id_foreign` FOREIGN KEY (`scope_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `brands`
--
ALTER TABLE `brands`
  ADD CONSTRAINT `brands_scope_id_foreign` FOREIGN KEY (`scope_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `category_featured_section`
--
ALTER TABLE `category_featured_section`
  ADD CONSTRAINT `category_featured_section_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `category_featured_section_featured_section_id_foreign` FOREIGN KEY (`featured_section_id`) REFERENCES `featured_sections` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `category_product`
--
ALTER TABLE `category_product`
  ADD CONSTRAINT `category_product_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `category_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `category_product_conditions`
--
ALTER TABLE `category_product_conditions`
  ADD CONSTRAINT `category_product_conditions_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `category_product_conditions_product_condition_id_foreign` FOREIGN KEY (`product_condition_id`) REFERENCES `product_conditions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `custom_product_sections`
--
ALTER TABLE `custom_product_sections`
  ADD CONSTRAINT `custom_product_sections_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `custom_product_section_field`
--
ALTER TABLE `custom_product_section_field`
  ADD CONSTRAINT `custom_product_section_field_custom_product_field_id_foreign` FOREIGN KEY (`custom_product_field_id`) REFERENCES `custom_product_fields` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `custom_product_section_field_custom_product_section_id_foreign` FOREIGN KEY (`custom_product_section_id`) REFERENCES `custom_product_sections` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `delivery_boys`
--
ALTER TABLE `delivery_boys`
  ADD CONSTRAINT `delivery_boys_delivery_zone_id_foreign` FOREIGN KEY (`delivery_zone_id`) REFERENCES `delivery_zones` (`id`);

--
-- Constraints for table `delivery_boy_assignments`
--
ALTER TABLE `delivery_boy_assignments`
  ADD CONSTRAINT `delivery_boy_assignments_delivery_boy_id_foreign` FOREIGN KEY (`delivery_boy_id`) REFERENCES `delivery_boys` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_boy_assignments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_boy_assignments_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_boy_assignments_return_id_foreign` FOREIGN KEY (`return_id`) REFERENCES `order_item_returns` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_boy_assignments_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `wallet_transactions` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `delivery_boy_cash_transactions`
--
ALTER TABLE `delivery_boy_cash_transactions`
  ADD CONSTRAINT `fk_dbc_assignment` FOREIGN KEY (`delivery_boy_assignment_id`) REFERENCES `delivery_boy_assignments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_dbc_boy` FOREIGN KEY (`delivery_boy_id`) REFERENCES `delivery_boys` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_dbc_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `delivery_boy_withdrawal_requests`
--
ALTER TABLE `delivery_boy_withdrawal_requests`
  ADD CONSTRAINT `delivery_boy_withdrawal_requests_delivery_boy_id_foreign` FOREIGN KEY (`delivery_boy_id`) REFERENCES `delivery_boys` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_boy_withdrawal_requests_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `delivery_boy_withdrawal_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `delivery_feedback`
--
ALTER TABLE `delivery_feedback`
  ADD CONSTRAINT `delivery_feedback_delivery_boy_id_foreign` FOREIGN KEY (`delivery_boy_id`) REFERENCES `delivery_boys` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_feedback_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_feedback_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `delivery_time_slots`
--
ALTER TABLE `delivery_time_slots`
  ADD CONSTRAINT `delivery_time_slots_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `featured_sections`
--
ALTER TABLE `featured_sections`
  ADD CONSTRAINT `featured_sections_scope_id_foreign` FOREIGN KEY (`scope_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `gift_cards`
--
ALTER TABLE `gift_cards`
  ADD CONSTRAINT `gift_cards_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `global_product_attributes`
--
ALTER TABLE `global_product_attributes`
  ADD CONSTRAINT `global_product_attributes_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`);

--
-- Constraints for table `global_product_attribute_values`
--
ALTER TABLE `global_product_attribute_values`
  ADD CONSTRAINT `global_product_attribute_values_global_attribute_id_foreign` FOREIGN KEY (`global_attribute_id`) REFERENCES `global_product_attributes` (`id`);

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_delivery_boy_id_foreign` FOREIGN KEY (`delivery_boy_id`) REFERENCES `delivery_boys` (`id`),
  ADD CONSTRAINT `orders_delivery_time_slot_id_foreign` FOREIGN KEY (`delivery_time_slot_id`) REFERENCES `delivery_time_slots` (`id`),
  ADD CONSTRAINT `orders_delivery_zone_id_foreign` FOREIGN KEY (`delivery_zone_id`) REFERENCES `delivery_zones` (`id`),
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_item_returns`
--
ALTER TABLE `order_item_returns`
  ADD CONSTRAINT `order_item_returns_delivery_boy_id_foreign` FOREIGN KEY (`delivery_boy_id`) REFERENCES `delivery_boys` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `order_item_returns_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_item_returns_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_item_returns_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_item_returns_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_item_returns_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_payment_transactions`
--
ALTER TABLE `order_payment_transactions`
  ADD CONSTRAINT `order_payment_transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_payment_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_promo_line`
--
ALTER TABLE `order_promo_line`
  ADD CONSTRAINT `order_promo_line_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_promo_line_promo_id_foreign` FOREIGN KEY (`promo_id`) REFERENCES `promo` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_product_condition_id_foreign` FOREIGN KEY (`product_condition_id`) REFERENCES `product_conditions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_conditions`
--
ALTER TABLE `product_conditions`
  ADD CONSTRAINT `product_conditions_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_faqs`
--
ALTER TABLE `product_faqs`
  ADD CONSTRAINT `product_faqs_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_taxes`
--
ALTER TABLE `product_taxes`
  ADD CONSTRAINT `product_taxes_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_taxes_tax_class_id_foreign` FOREIGN KEY (`tax_class_id`) REFERENCES `tax_classes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variant_attributes`
--
ALTER TABLE `product_variant_attributes`
  ADD CONSTRAINT `product_variant_attributes_global_attribute_id_foreign` FOREIGN KEY (`global_attribute_id`) REFERENCES `global_product_attributes` (`id`),
  ADD CONSTRAINT `product_variant_attributes_global_attribute_value_id_foreign` FOREIGN KEY (`global_attribute_value_id`) REFERENCES `global_product_attribute_values` (`id`),
  ADD CONSTRAINT `product_variant_attributes_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `product_variant_attributes_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_feedback`
--
ALTER TABLE `seller_feedback`
  ADD CONSTRAINT `seller_feedback_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `seller_feedback_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_feedback_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_feedback_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `seller_feedback_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_orders`
--
ALTER TABLE `seller_orders`
  ADD CONSTRAINT `seller_orders_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_orders_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_order_items`
--
ALTER TABLE `seller_order_items`
  ADD CONSTRAINT `seller_order_items_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_order_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_order_items_seller_order_id_foreign` FOREIGN KEY (`seller_order_id`) REFERENCES `seller_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_statements`
--
ALTER TABLE `seller_statements`
  ADD CONSTRAINT `seller_statements_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `seller_statements_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `seller_statements_return_id_foreign` FOREIGN KEY (`return_id`) REFERENCES `order_item_returns` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `seller_statements_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_subscriptions`
--
ALTER TABLE `seller_subscriptions`
  ADD CONSTRAINT `seller_subscriptions_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `seller_subscriptions_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_subscription_snapshots`
--
ALTER TABLE `seller_subscription_snapshots`
  ADD CONSTRAINT `seller_subscription_snapshots_seller_subscription_id_foreign` FOREIGN KEY (`seller_subscription_id`) REFERENCES `seller_subscriptions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_subscription_usages`
--
ALTER TABLE `seller_subscription_usages`
  ADD CONSTRAINT `seller_subscription_usages_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_user`
--
ALTER TABLE `seller_user`
  ADD CONSTRAINT `seller_user_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seller_withdrawal_requests`
--
ALTER TABLE `seller_withdrawal_requests`
  ADD CONSTRAINT `seller_withdrawal_requests_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `seller_withdrawal_requests_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seller_withdrawal_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shipping_parcels`
--
ALTER TABLE `shipping_parcels`
  ADD CONSTRAINT `shipping_parcels_delivery_boy_id_foreign` FOREIGN KEY (`delivery_boy_id`) REFERENCES `delivery_boys` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shipping_parcels_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shipping_parcels_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shipping_parcel_items`
--
ALTER TABLE `shipping_parcel_items`
  ADD CONSTRAINT `shipping_parcel_items_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shipping_parcel_items_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `shipping_parcels` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stores`
--
ALTER TABLE `stores`
  ADD CONSTRAINT `stores_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `store_inventory_logs`
--
ALTER TABLE `store_inventory_logs`
  ADD CONSTRAINT `store_inventory_logs_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `store_inventory_logs_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `store_product_variants`
--
ALTER TABLE `store_product_variants`
  ADD CONSTRAINT `store_product_variants_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `store_product_variants_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `store_zone`
--
ALTER TABLE `store_zone`
  ADD CONSTRAINT `store_zone_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `store_zone_zone_id_foreign` FOREIGN KEY (`zone_id`) REFERENCES `delivery_zones` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subscription_plan_limits`
--
ALTER TABLE `subscription_plan_limits`
  ADD CONSTRAINT `subscription_plan_limits_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subscription_transactions`
--
ALTER TABLE `subscription_transactions`
  ADD CONSTRAINT `subscription_transactions_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `subscription_transactions_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subscription_transactions_seller_subscription_id_foreign` FOREIGN KEY (`seller_subscription_id`) REFERENCES `seller_subscriptions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `support_tickets_ticket_type_id_foreign` FOREIGN KEY (`ticket_type_id`) REFERENCES `support_ticket_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `support_tickets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  ADD CONSTRAINT `support_ticket_messages_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `support_ticket_messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tax_class_tax_rate`
--
ALTER TABLE `tax_class_tax_rate`
  ADD CONSTRAINT `tax_class_tax_rate_tax_class_id_foreign` FOREIGN KEY (`tax_class_id`) REFERENCES `tax_classes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tax_class_tax_rate_tax_rate_id_foreign` FOREIGN KEY (`tax_rate_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_fcm_tokens`
--
ALTER TABLE `user_fcm_tokens`
  ADD CONSTRAINT `user_fcm_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wallets`
--
ALTER TABLE `wallets`
  ADD CONSTRAINT `wallets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD CONSTRAINT `wallet_transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `wallet_transactions_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  ADD CONSTRAINT `wallet_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `wallet_transactions_wallet_id_foreign` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`id`);

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlist_items`
--
ALTER TABLE `wishlist_items`
  ADD CONSTRAINT `wishlist_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_items_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_items_wishlist_id_foreign` FOREIGN KEY (`wishlist_id`) REFERENCES `wishlists` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
