-- phpMyAdmin SQL Dump
-- version 4.5.4.1deb2ubuntu2.1
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Feb 16, 2021 at 07:56 AM
-- Server version: 5.7.31-0ubuntu0.16.04.1
-- PHP Version: 7.4.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `elsok`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `categorie_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categorie_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categorie_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categorie_picture` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categorie_description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `categorie_title`, `categorie_url`, `categorie_type`, `categorie_picture`, `categorie_description`, `created_at`, `updated_at`) VALUES
(1, 'boots', 'boots', 'boots', 'boots.jpg', 'this is boots category', '2020-07-29 18:55:50', '2020-07-29 18:55:50'),
(2, 'الالكترونيات', 'electronics', '', '', '', '2020-08-24 15:27:52', '2020-08-24 15:27:52'),
(3, 'سيارات', 'cars', '', '', '', NULL, NULL),
(4, 'الموضة', 'fashion', '', '', '', NULL, NULL),
(5, 'الجوالات', 'mobiles', '', '', '', NULL, NULL),
(6, 'الكمبيوتر ومستلزماته', 'pcs&accessories', '', '', '', NULL, NULL),
(7, 'عقارات', 'immovables', '', '', '', NULL, NULL),
(8, 'البحث عن', 'find-it', '', '', '', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `landing_pages`
--

CREATE TABLE `landing_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `page_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `page_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2016_06_01_000001_create_oauth_auth_codes_table', 1),
(3, '2016_06_01_000002_create_oauth_access_tokens_table', 1),
(4, '2016_06_01_000003_create_oauth_refresh_tokens_table', 1),
(5, '2016_06_01_000004_create_oauth_clients_table', 1),
(6, '2016_06_01_000005_create_oauth_personal_access_clients_table', 1),
(7, '2019_08_19_000000_create_failed_jobs_table', 1),
(8, '2020_04_20_111509_create_sellers_table', 1),
(9, '2020_04_20_111652_create_categories_table', 1),
(10, '2020_04_20_111719_create_products_table', 1),
(11, '2020_04_20_112917_create_product_images_table', 1),
(12, '2020_04_22_093828_create_permissions_table', 1),
(13, '2020_04_22_094851_create_shop_owners_table', 1),
(14, '2020_04_22_094917_create_shops_table', 1),
(15, '2020_04_22_094942_create_shop_products_table', 1),
(16, '2020_04_22_095013_create_shop_product_images_table', 1),
(17, '2020_04_22_095043_create_landing_pages_table', 1),
(18, '2020_04_22_125831_create_user_permissions_table', 1),
(19, '2020_04_28_135252_create_profiles_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_access_tokens`
--

INSERT INTO `oauth_access_tokens` (`id`, `user_id`, `client_id`, `name`, `scopes`, `revoked`, `created_at`, `updated_at`, `expires_at`) VALUES
('10a4b32b943780b098eb889feca6c500b776aa16b3edf761122c7c3057ae515d8aaa111bcf6500f7', 6, 1, 'user_app', '[]', 0, '2020-08-21 09:33:52', '2020-08-21 09:33:52', '2021-08-21 12:33:52'),
('10f795c639b47cc275eda83319082619b34e64630a0b83720deca70ec709bbbe3626879eba04a906', 7, 1, 'user_app', '[]', 0, '2020-08-29 08:21:24', '2020-08-29 08:21:24', '2021-08-29 11:21:24'),
('15bf1d4bfa10b935518ffd5dc0f5e1b98ed489ea7cb6092dc1da167ff47c76919db3865fb61fc737', 1, 1, 'user_app', '[]', 0, '2020-06-12 09:05:16', '2020-06-12 09:05:16', '2021-06-12 12:05:16'),
('1bbb495dc6e3a49b70432eaacc4a79463fbae36431c5621b27e59f7b9b164e4311dc36c03efb773a', 4, 1, 'user_app', '[]', 0, '2020-07-29 05:35:29', '2020-07-29 05:35:29', '2021-07-29 08:35:29'),
('2439e4cfeccdb48cfe3c97889d937ea661bddd939a5d93097ac9cc51cd4909c733403c8276fcd5c9', 11, 3, 'user_app', '[]', 0, '2020-11-23 00:14:22', '2020-11-23 00:14:22', '2021-11-22 17:14:22'),
('2927224221a2d7d3eedfa0deb417c398ae78fd8a1f167b3bcfbb50ef57a58e175b8a794249220eca', 10, 3, 'user_app', '[]', 0, '2020-11-20 04:48:09', '2020-11-20 04:48:09', '2021-11-19 21:48:09'),
('295ecc00bd1df46f7925a62b8704ac3302042204bfc60cb5f5fc6552470b1897ac384498e95d110e', 9, 3, 'user_app', '[]', 0, '2020-09-11 01:41:20', '2020-09-11 01:41:20', '2021-09-10 18:41:20'),
('52642a38660da81f162c38a3ceef7a25f71e8037edbd4b7fd17d6b6c413e299fcda1954b8512b3bc', 5, 1, 'user_app', '[]', 0, '2020-08-10 07:58:35', '2020-08-10 07:58:35', '2021-08-10 10:58:35'),
('63f884c5037001f40779d9dcd8d25b5482c794e5b12500760a00c0c6e79ef46394e09b22c23d7380', 15, 3, 'user_app', '[]', 0, '2020-12-21 02:45:30', '2020-12-21 02:45:30', '2021-12-20 19:45:30'),
('7193d50fe2bc04f211f3ab7c9bb93b169b290786c0b8b796b7c92ae0cd0ab80f293ecdd9510e2399', 2, 1, 'user_app', '[]', 0, '2020-06-12 09:07:09', '2020-06-12 09:07:09', '2021-06-12 12:07:09'),
('794e529c4ace2f5c2d171c980fba9960a003d6dacde79ce1a370b93aa29b43609e4fabae43c5c835', 13, 3, 'user_app', '[]', 0, '2020-11-23 00:24:14', '2020-11-23 00:24:14', '2021-11-22 17:24:14'),
('a323bb3daf38365a6d4abad0cef68d0a4a522e93965fdee9b9723cd7bb73ae8e4d8fe8c98623a3b2', 3, 1, 'user_app', '[]', 0, '2020-06-12 09:46:03', '2020-06-12 09:46:03', '2021-06-12 12:46:03'),
('b6ff4c00abb74f7eaedad2a9c231dcfcb741c22c83fe37fff0091063ab644c2c0f47e3b6239aa257', 14, 3, 'user_app', '[]', 0, '2020-11-23 20:19:11', '2020-11-23 20:19:11', '2021-11-23 13:19:11'),
('d9e464231c889ca81b7d85da32e7591ee6e23057f20463654a19e9def12eb06885b44b228970d87f', 12, 3, 'user_app', '[]', 0, '2020-11-23 00:16:50', '2020-11-23 00:16:50', '2021-11-22 17:16:50'),
('de100d3dae24a9af0c400870c6f219d6a7c2b0b54c6a8b611ce6de2de553b4cacd6f19a894fa78bb', 8, 1, 'user_app', '[]', 0, '2020-08-30 09:08:01', '2020-08-30 09:08:01', '2021-08-30 12:08:01');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_clients`
--

INSERT INTO `oauth_clients` (`id`, `user_id`, `name`, `secret`, `redirect`, `personal_access_client`, `password_client`, `revoked`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Laravel Personal Access Client', 'gCqWQpUrmUKGymLwqj57JRjp4PujYoPmxxcWfcCm', 'http://localhost', 1, 0, 0, '2020-05-19 08:59:35', '2020-05-19 08:59:35'),
(2, NULL, 'Laravel Password Grant Client', 'Dry8gIhe9y7OmYnZtIudItaKXdOzsQDP7FX0ZR1Z', 'http://localhost', 0, 1, 0, '2020-05-19 08:59:35', '2020-05-19 08:59:35'),
(3, NULL, 'Laravel Personal Access Client', 'UTf2ieBhvqP172MwUnNAiO1y75fPEqbrDjVLVWvr', 'http://localhost', 1, 0, 0, '2020-09-10 22:55:59', '2020-09-10 22:55:59'),
(4, NULL, 'Laravel Password Grant Client', 'qONmMHByczotWwVxQA1YjZyzEchnocYz3bZgYdHc', 'http://localhost', 0, 1, 0, '2020-09-10 22:55:59', '2020-09-10 22:55:59');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_personal_access_clients`
--

INSERT INTO `oauth_personal_access_clients` (`id`, `client_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2020-05-19 08:59:35', '2020-05-19 08:59:35'),
(2, 3, '2020-09-10 22:55:59', '2020-09-10 22:55:59');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `access_token_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `role`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', NULL, NULL),
(2, 'Shop Owner', NULL, NULL),
(3, 'Seller', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `seller_id` bigint(20) UNSIGNED NOT NULL,
  `categorie_id` bigint(20) UNSIGNED NOT NULL,
  `product_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_price` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `seller_id`, `categorie_id`, `product_title`, `product_description`, `product_price`, `created_at`, `updated_at`) VALUES
(30, 5, 4, 'assa', 'assa', 12.00, '2020-09-02 13:58:18', '2020-09-02 13:58:18'),
(32, 5, 6, 'hp', 'hp pavilon', 654.00, '2020-09-03 04:26:14', '2020-09-03 04:26:14'),
(33, 2, 3, 'lambo', 'lambo fire', 321221.00, '2020-09-03 04:34:36', '2020-09-03 04:34:36'),
(34, 2, 5, 'samsung', 'galaxy note 8', 4581.00, '2020-09-04 04:27:08', '2020-09-04 04:27:08'),
(35, 2, 5, 'iphone', 'x max 200', 7800.00, '2020-09-04 04:28:24', '2020-09-04 04:28:24'),
(36, 6, 5, 'galaxy', 'galaxy s20', 32154.00, '2020-09-11 01:48:01', '2020-09-11 01:48:01'),
(37, 6, 4, 'asas', 'asas', 1212.00, '2020-09-11 01:58:35', '2020-09-11 01:58:35'),
(40, 6, 2, 'new3', 'new3', 321321.00, '2020-09-11 02:40:27', '2020-09-11 02:40:27'),
(41, 6, 2, 'asus2', 'asusu rog2', 123.00, '2020-09-12 22:50:40', '2020-09-12 22:50:40'),
(42, 6, 2, 'david', 'david br product', 1233.00, '2020-09-13 16:57:25', '2020-09-13 16:57:25'),
(43, 6, 3, 'ads', 'asd', 123.00, '2020-09-13 16:58:56', '2020-09-13 16:58:56'),
(47, 6, 4, 'asdsa', 'assada', 12312.00, '2020-12-21 03:44:04', '2020-12-21 03:44:04');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `img_src` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `img_src`, `created_at`, `updated_at`) VALUES
(15, 30, '02.09.2020.16.58.18-4lgvg2.png', '2020-09-02 13:58:18', '2020-09-02 13:58:18'),
(16, 30, '02.09.2020.16.58.18-4lr5oy.jpg', '2020-09-02 13:58:18', '2020-09-02 13:58:18'),
(20, 32, '03.09.2020.07.26.14-p8dmrj.jpg', '2020-09-03 04:26:14', '2020-09-03 04:26:14'),
(21, 32, '03.09.2020.07.26.14-qd33xr.jpg', '2020-09-03 04:26:14', '2020-09-03 04:26:14'),
(22, 33, '03.09.2020.07.34.36-4xx1ko.jpg', '2020-09-03 04:34:36', '2020-09-03 04:34:36'),
(23, 33, '03.09.2020.07.34.36-4yrk2k.jpg', '2020-09-03 04:34:36', '2020-09-03 04:34:36'),
(24, 34, '04.09.2020.07.27.08-qd33xr.jpg', '2020-09-04 04:27:08', '2020-09-04 04:27:08'),
(25, 34, '04.09.2020.07.27.08-yj2e6l.png', '2020-09-04 04:27:08', '2020-09-04 04:27:08'),
(26, 34, '04.09.2020.07.27.08-yj7v8l.jpg', '2020-09-04 04:27:08', '2020-09-04 04:27:08'),
(27, 35, '04.09.2020.07.28.24-ROG_Stone_Metal_InnervateD_2013_2560x1440.jpg', '2020-09-04 04:28:24', '2020-09-04 04:28:24'),
(28, 35, '04.09.2020.07.28.24-rog_wallpaper-final.jpg', '2020-09-04 04:28:24', '2020-09-04 04:28:24'),
(29, 36, '10.09.2020.18.48.01-01wzxw.jpg', '2020-09-11 01:48:01', '2020-09-11 01:48:01'),
(30, 36, '10.09.2020.18.48.01-2e8gx6.jpg', '2020-09-11 01:48:01', '2020-09-11 01:48:01'),
(31, 37, '10.09.2020.18.58.35-2eqgyx.jpg', '2020-09-11 01:58:35', '2020-09-11 01:58:35'),
(32, 40, '10.09.2020.19.40.27-2eqgyx.jpg', '2020-09-11 02:40:27', '2020-09-11 02:40:27'),
(33, 41, '12.09.2020.15.50.40-2evp8x.jpg', '2020-09-12 22:50:40', '2020-09-12 22:50:40'),
(34, 41, '12.09.2020.15.50.40-4lr5oy.jpg', '2020-09-12 22:50:40', '2020-09-12 22:50:40'),
(35, 41, '12.09.2020.15.50.40-4oz2dm.jpg', '2020-09-12 22:50:40', '2020-09-12 22:50:40'),
(36, 42, '13.09.2020.09.57.25-rog_red_chrome_by_mullet-d7u5rnl.jpg', '2020-09-13 16:57:25', '2020-09-13 16:57:25'),
(37, 42, '13.09.2020.09.57.25-ROG_Stone_Metal_InnervateD_2013_2560x1440.jpg', '2020-09-13 16:57:25', '2020-09-13 16:57:25'),
(38, 42, '13.09.2020.09.57.25-ubuntu-plasma-wallpaper.jpg', '2020-09-13 16:57:25', '2020-09-13 16:57:25'),
(39, 43, '13.09.2020.09.58.56-4oz2dm.jpg', '2020-09-13 16:58:56', '2020-09-13 16:58:56'),
(40, 43, '13.09.2020.09.58.56-4ozv37.jpg', '2020-09-13 16:58:56', '2020-09-13 16:58:56'),
(41, 43, '13.09.2020.09.58.56-4vqgl3.jpg', '2020-09-13 16:58:56', '2020-09-13 16:58:56'),
(42, 47, '20.12.2020.20.44.04-Capture.PNG', '2020-12-21 03:44:04', '2020-12-21 03:44:04');

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `identity` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` int(11) NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profiles`
--

INSERT INTO `profiles` (`id`, `user_id`, `identity`, `name`, `mobile`, `address`, `created_at`, `updated_at`) VALUES
(3, 4, 200734472, 'jack', 522264702, 'kryat ono', '2020-07-29 05:36:03', '2020-07-29 05:36:03'),
(4, 5, 200734498, 'david', 522264778, 'usa Texas', '2020-08-10 08:05:05', '2020-08-10 08:05:05'),
(5, 3, 200734471, 'ahmad', 522264702, 'biena', '2020-08-21 09:32:23', '2020-08-21 09:32:23'),
(6, 6, 200734473, 'janis', 522264702, 'biena', '2020-08-21 09:34:08', '2020-08-21 09:34:08'),
(7, 7, 203932023, 'obayda', 522264702, 'taybe', '2020-08-29 08:22:12', '2020-08-29 08:22:12'),
(8, 8, 78458745, 'david brawn', 522264711, 'bear sheva', '2020-08-30 09:09:24', '2020-08-30 09:09:24'),
(9, 9, 123123212, 'jack', 123213, 'qweqwe', '2020-09-11 01:41:40', '2020-09-11 01:41:40'),
(10, 13, 211795576, 'ahmad', 522264702, 'biena', '2020-11-23 02:58:32', '2020-11-23 02:58:32'),
(14, 14, 900876687, 'majsd', 522264787, 'assssaaa', '2020-11-23 20:19:43', '2020-11-23 20:19:43'),
(15, 15, 200734488, 'phebe', 522264702, 'biena mailbox 1038', '2020-12-21 02:45:57', '2020-12-21 02:45:57');

-- --------------------------------------------------------

--
-- Table structure for table `sellers`
--

CREATE TABLE `sellers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sellers`
--

INSERT INTO `sellers` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(2, 3, '2020-08-21 09:32:23', '2020-08-21 09:32:23'),
(3, 6, '2020-08-21 09:34:08', '2020-08-21 09:34:08'),
(4, 7, '2020-08-29 08:22:12', '2020-08-29 08:22:12'),
(5, 8, '2020-08-30 09:09:24', '2020-08-30 09:09:24'),
(6, 9, '2020-09-11 01:41:40', '2020-09-11 01:41:40'),
(7, 13, '2020-11-23 02:58:32', '2020-11-23 02:58:32'),
(8, 9, '2020-11-23 19:50:24', '2020-11-23 19:50:24'),
(9, 9, '2020-11-23 19:52:19', '2020-11-23 19:52:19'),
(10, 14, '2020-11-23 20:19:43', '2020-11-23 20:19:43'),
(11, 15, '2020-12-21 02:45:57', '2020-12-21 02:45:57');

-- --------------------------------------------------------

--
-- Table structure for table `shops`
--

CREATE TABLE `shops` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_owner_id` bigint(20) UNSIGNED NOT NULL,
  `company` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shops`
--

INSERT INTO `shops` (`id`, `shop_owner_id`, `company`, `shop_type`, `shop_description`, `shop_url`, `created_at`, `updated_at`) VALUES
(1, 1, 'nike', 'boots shop', 'this is nike shop', 'nike.com', NULL, NULL),
(2, 1, 'toyota', 'car shop', 'toyota cars shop is the best', 'toyota.com', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `shop_owners`
--

CREATE TABLE `shop_owners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shop_owners`
--

INSERT INTO `shop_owners` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 3, '2020-06-12 09:46:31', '2020-06-12 09:46:31'),
(2, 4, '2020-07-29 05:36:03', '2020-07-29 05:36:03'),
(3, 5, '2020-08-10 08:05:05', '2020-08-10 08:05:05');

-- --------------------------------------------------------

--
-- Table structure for table `shop_products`
--

CREATE TABLE `shop_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `categorie_id` bigint(20) UNSIGNED NOT NULL,
  `product_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_price` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shop_products`
--

INSERT INTO `shop_products` (`id`, `shop_id`, `categorie_id`, `product_title`, `product_description`, `product_price`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'nike shox', 'nike shox 46"', 2500.00, '2020-07-29 18:56:29', '2020-07-29 18:56:29'),
(2, 1, 1, 'nike air', 'this is nike air boots', 3000.00, '2020-07-29 18:56:29', '2020-07-29 18:56:29'),
(3, 1, 1, 'puma', 'puma s200', 600.00, '2020-07-30 13:29:56', '2020-07-30 13:29:56'),
(4, 1, 1, 'puma dust', 'puma with dust', 900.00, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `shop_product_images`
--

CREATE TABLE `shop_product_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_product_id` bigint(20) UNSIGNED NOT NULL,
  `img_src` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(3, 'ahmad@gmail.com', NULL, '$2y$10$u4H4pLZvV0dIsPBqZl5IEObdMV2Err.pG7l6CZLgeG7TMjPEx4IAu', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiYTMyM2JiM2RhZjM4MzY1YTZkNGFiYWQwY2VmNjhkMGE0YTUyMmU5Mzk2NWZkZWU5Yjk3MjNjZDdiYjczYWU4ZTRkOGZlOGM5ODYyM2EzYjIiLCJpYXQiOjE1OTE5NjU5NjMsIm5iZiI6MTU5MTk2NTk2MywiZXhwIjoxNjIzNTAxOTYzLCJzdWIiOiIzIiwic2NvcGVzIjpbXX0.pIitp-zLrPP7G6_T7zUYmkyRaVQqt8iAsx4b-VAV8MVepY_3lYo26ry5QdQeOS11Oh8ewGH9_0a7Ix3lbxJs_ZmTGs9JhG1XFz1qz_WO3u1AYmZQ2MGxtvFs_IPmBh1Xzx8lJpjyMz56uQuFRtiKt6_DfuPmwb60NG6OC_wEj5aiif_MGAcgi8FjZBfdV_ybHRYmknpHdHssK-LS55BspvTcqIIgYQTddEh9VD3GOgypcKKHJWWpVj3Wz89TflNyrtkiWVZbGqqmb02uQa_ARdzqtVyvKLemO3QBZjQdmbwTsj-Ktfact5zk3G2iWiCxy-Duo9SfzF8c-jMiKd5TnkSefyB9TfMUIrYt08am06u3jJt2vk4VwIXKtBW3ZkRWgxJ8mOK1d0Ryt9ytQejv9gZXGcNWMFmkyr0PFAyI_k628zD0JOOBUAayFl3gH3GwqcFhWM1R2EL3PJf__stSEhjIShc32T7QjEOMyL46zXu3rSxserzGhmp7E6me4ciYn3geB7knjTrKB3CV49QHo01bJjOtVtk1vwfDUJWAOynLgXNkJmLnNliTn5yY9SZSno00VP1o2w9muKcVg9pEXrEE3uh7GpFDomLl2hSa29Y7WdtPZgV2hGcKVwP7EsOKXaJraxMFb9McSzGz8srUB_1X5mc55UsxIgr2rQYpq1M', '2020-06-12 09:46:03', '2020-06-12 09:46:03'),
(4, 'jack@gmail.com', NULL, '$2y$10$3AK2d0a3Yd4hQzZN.1dGkuD9OcDf8qBUr57FceVdpfAzhuobY9Je.', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiMWJiYjQ5NWRjNmUzYTQ5YjcwNDMyZWFhY2M0YTc5NDYzZmJhZTM2NDMxYzU2MjFiMjdlNTlmN2I5YjE2NGU0MzExZGMzNmMwM2VmYjc3M2EiLCJpYXQiOjE1OTYwMTE3MjksIm5iZiI6MTU5NjAxMTcyOSwiZXhwIjoxNjI3NTQ3NzI5LCJzdWIiOiI0Iiwic2NvcGVzIjpbXX0.dbnE1nsmQEbmjzndpe8KzaRoVdCW2MOjzjAjFrhB2vRhVrcADhqxpQoGrxBGXty20KA7ytjoX32TMWdxydv_3Gn_K1tiZkk-0S4ICIv6dnfucnNZNgkDoHUdhNsj__SWVXdiUNVang_Ly9ZeTGzVQaiLKiU5nIOwDc1QXEpwuEL0B1C3RA6Wh66pUADTwwbvpoJfSvTz2R8TIVsQsyVzAvzv1akQ-4yuR4kem-zZDnCpi7-gckIimxUabRK8_YMnZaiyYLIeGNeEWJzjyisJO2O7fr4KQP8c3gRbh2W10NYA8CuQ-al0E43P2DYjdxsIz-V2pqIPUsPNfMIsQ_she1_9EWnS1OtwemhQiU7yoilk-aMxIbyTNMc-1oobeo_m53zTcJZk02XRDaPnfMRQOhEG15iHFP0sEx53xyxzKeND2Siz-XFbE5pRYg2UJVhKQbTb0ll6kNDoBcCh9Qfxup7Hpg2NTF2PyYykenvpz54SK86y3qaI1hWUa0sQHsQVQPExF5XNgtcCRYS5NbHrmDZ_Uw8X6KZL77ko12Xo1PX0aSVTB58io4b-MEraznonyVv-E-Pl11sWDSzMm8QlV-vQ2NyAqYSx-HNr3U6u9JL0uAJfZBgyDoQGu_6OgG17dQPYCAvCevjEHtg_eaOrOcF5EenlcD_Pr0o8a3jtbvU', '2020-07-29 05:35:28', '2020-07-29 05:35:29'),
(5, 'david@gmail.com', NULL, '$2y$10$BGmJPVPmqYvdUDn9/ldVaeAFqJqVMz7Ivnr8evqQOq.f/445GEg5W', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiNTI2NDJhMzg2NjBkYTgxZjE2MmMzOGEzY2VlZjdhMjVmNzFlODAzN2VkYmQ0YjdmZDE3ZDZiNmM0MTNlMjk5ZmNkYTE5NTRiODUxMmIzYmMiLCJpYXQiOjE1OTcwNTcxMTUsIm5iZiI6MTU5NzA1NzExNSwiZXhwIjoxNjI4NTkzMTE1LCJzdWIiOiI1Iiwic2NvcGVzIjpbXX0.fX7yOGipQ4XpnQtaxG-GCnT9cAedrqJ1b9FhSuwrm-KCZBCUFzpRXzlWC-_P4JmxC0f9lmX_uWtO9zWgCcQawZFeVTeS5gO8Gr37f1xFHhh6edwCvb14nbP_KDHscXqXw79CHHUsP4tgEdtZ1lD8Yd212dK6acvrl6FcmBuYZ20QB0XlOTl8XFuhBsYVKod0-NiK1_f3pnKQcDdnK98ShGQK16XmGA5Zk1kCCfvNSVPCtAorzxVdTJPPp9EG0M3RyxiEeNbrrt-gbBAc1mhklEtwleJJihC6sL3AaP7cXDWuYJmI9JNcdlpnmWsnM-fH6UXeaVJeO48v3HKpGzGgPVVyPCxmKTnWUqWIu6YIutqY4ukfRuoraZLcisHGew8wzlDKJDo7WkCBTHUka-_-kjzssV5B6ceOKohrGvsvni3694Dxi6OojEqyeRXAZpR_p02BmQf23_wK4tXSb4lR3-pvoDfu0FViJYXdysoxzE7meURqJjUpmfgUe85XHuQ_KuMCRRhquf5YxnvdErUhgmp7Evqx73rXbBH9q0S_mikONkydZp0qpSkxUyfuWXxanuI7Gajc3U4PUbCYViLR4iSrDcV9YQbn_G1pgpeSmVaQd1Z3tziCQxZiVGvmCZM8s-POz69TwEM6_MjIc-yMr8p8ArlRoMwA-RDLpDnk9j4', '2020-08-10 07:58:34', '2020-08-10 07:58:35'),
(6, 'janis@gmail.com', NULL, '$2y$10$NvkEUTl/eDdkhUuGYB.tjeqBi77PkTr3IIRCmR430dduI/ulirsWq', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiMTBhNGIzMmI5NDM3ODBiMDk4ZWI4ODlmZWNhNmM1MDBiNzc2YWExNmIzZWRmNzYxMTIyYzdjMzA1N2FlNTE1ZDhhYWExMTFiY2Y2NTAwZjciLCJpYXQiOjE1OTgwMTMyMzIsIm5iZiI6MTU5ODAxMzIzMiwiZXhwIjoxNjI5NTQ5MjMyLCJzdWIiOiI2Iiwic2NvcGVzIjpbXX0.TwyTJE4-Enc9tJUzHjTwVryA7og5YhmjiUXPsXnnDY8O8Muw-igvvjCfeRhuLMTzhXOG2Rl9WAYGWanVTjlT1M4zglE0WjC2p4vwT8S5f5TkWFghGep0jDwKpsStsU86WZmLo4IgRwxn4FSIWjHgPJizM4-WOT5mBkjE_lnlBrERsqVJT4rXG5r2OqrV29t4gxQI55VFJhlILTUjMHKTaGz5qgquYbPxb1T9FT88g1SKxuqwYxS6rDUpzo8V1_fpN9YzAFPQIaxmYtsqbcqA8g4TpI1aH2FBdWhHF3PceajB6hJyCxj8MJP7srcL2ixWGqD4vj_LKeGGe5Batdp8EsZBGUcfGmcrTyru-3CRxAdLoO9KPlFHH-epd0Tp2SoJsuaJEuWpRzr-ejE0xC1VWr6qQlncF4UvKInuuq_0kFEkHLUMjEqXs8c_VNh3Bo92MebinQRzcUbsYDJfZkKP5iSgCOc4YlccyGoHgxxvGx82G4ldTHLh1u35R9syx4jhbwTe-soD8SdcjggLMEsWs4dwyPAu7Mbo193-2fpgaQQkXVqGJA1-6hMEhmoTl8-C8uC_lBUyF1mN3vNPmiYAUwVNLwlrQWShIMNeIKN7qGsAZs4DTNuGfgsCsmrvUqKb7yp0gPAFZTPEMuqccMuIndTFUjy4EqpadjxPrGFoHKA', '2020-08-21 09:33:51', '2020-08-21 09:33:52'),
(7, 'obayda@gmail.com', NULL, '$2y$10$LHFtDdchadktjkQAW0jyueizGREZ3.JicoClAArHWOcpdTODW2JZu', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiMTBmNzk1YzYzOWI0N2NjMjc1ZWRhODMzMTkwODI2MTliMzRlNjQ2MzBhMGI4MzcyMGRlY2E3MGVjNzA5YmJiZTM2MjY4NzllYmEwNGE5MDYiLCJpYXQiOjE1OTg3MDAwODQsIm5iZiI6MTU5ODcwMDA4NCwiZXhwIjoxNjMwMjM2MDg0LCJzdWIiOiI3Iiwic2NvcGVzIjpbXX0.XzuCsHARHZFl912KPqU8lR-xAMefbiKzUKl-Q0cXDgJytTgAEFx1cMbi2NCgZquN3U5h0HTY86eCPdRfLUF8I0frIgbJlPL_6CwYFFoM0fGC-FQeQWk_y2Ii2SY3b5LOL8U8X-256srsC2WHG-OhP_8hsE6CnuDVZQIEtHa1IXctVmamluW87v8RfPnTAlYvtOD_psW3Uene9ybu4zuOU_hHwpbpPL9W-RQ3uXBhGQKXZh5u9qjbBpHKJigMGZDj6zGS4JY9LoCiH5CF-6zvlIsbvnxp0C8j348iWCXT7xFeAwYHtFX5KF8MnLQ5cE2qQFevQHrM5Va9YH3DoP1Myy-knroGm61813-tM2_og5_A-rdFtyJg9iXZKoIkP0fTB84heRJJ6V_dePEpO7oYe0q3eKSoDXlBwf0wY10lyvPsVHFJHlQoIGfoagh9ZJdherfqXElH_cpD2QwdQ4246_r01CJ9y3-Jb7TgYJaF0EVZyXcuNXtq083x3t_ske27Wv0gt9wzlKbeYxTJq00XL4Ifl5tB4xQhuEteDNA9ZqrzSuIcKgaKIlrJTuBuB6utJ9336HgY9CPYS_vhwgkKBpQawISdemjrFbBj2tL3HpmZqEClOP2drt-hSh8SqEjlMr2_-PcSUOtwvv_43W0LNp1bCj8GpjNam8mTGdKUNkE', '2020-08-29 08:21:24', '2020-08-29 08:21:24'),
(8, 'davidbr@gmail.com', NULL, '$2y$10$PxIoHChHesrnzZSZ7x2KZuYqkBUBkkN6J70TRqu.npMZXOFoixqTq', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiZGUxMDBkM2RhZTI0YTlhZjBjNDAwODcwYzZmMjE5ZDZhN2MyYjBiNTRjNmE4YjYxMWNlNmRlMmRlNTUzYjRjYWNkNmYxOWE4OTRmYTc4YmIiLCJpYXQiOjE1OTg3ODkyODEsIm5iZiI6MTU5ODc4OTI4MSwiZXhwIjoxNjMwMzI1MjgxLCJzdWIiOiI4Iiwic2NvcGVzIjpbXX0.J1kUmRfMh0K9TJzf1GOcNm3DsVetU_iFL-t33z1vKvcKmSYCzktr9pLDDIpMg9wXZ8lTs-F_5LqvihMtbC7bwUgW0pMaXSxQOxmmopFC7pKavZ3r86_AWlbKTvWcBnv1I94ExNP-XJUfYQQgc_8RwU5Zq_JS3GdNyMlH89RKnJvynKBUQNC1uFusiqMRN26JMFgtAj0Pis42x1ZccomLnu-ZLIPxBzydyo89-QSf-dqgZqYO0GEAgJxaLDxnmGC-ueP5EMV-vr8uYQgDMs9knbKb0IvEFG5YVP70YOUPUXirNXDA3cqYazB5pI2zYKO-mBy_2EVI9G2VP5owjx3mYqnkX32CA6Mb3Ft9mktfK_ENHTHeorvuyrVOXU6zYraTZU-_9wIMRc0ApUWUKv8Jpz9HGn9HcAbqjYaYTQ2nRkh665JPxSNpaSsHIDUkAGWjOEI6M6SgrHelQHxSGtF_Ub0lbfmC0_qThggMYW2XLtI0_Dq6qYUAr7O6bY4uT0MC1GGH_wfAczJCAp952QPVwd-L0cUwE5-VU2wQOvZAWDv2qtWz5WzKIXlVhaM_RaKYw4g1cs8jitKPRvNaudLnIH8RO5X4Sp6QFSP5rodzV_8vLrZNZnIrjB_HSpIwBfzucPHf3l7809Z4oHiyhy4XcVkoheIKoqLicURZU1JADz8', '2020-08-30 09:08:01', '2020-08-30 09:08:01'),
(9, 'ahmad2@gmail.com', NULL, '$2y$10$Kz2v.swmAWM9gleZ1KbjX.LyOueoG5oDl6xmEhMwiuCMg9xk0sWtS', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIzIiwianRpIjoiMjk1ZWNjMDBiZDFkZjQ2Zjc5MjVhNjJiODcwNGFjMzMwMjA0MjIwNGJmYzYwY2I1ZjVmYzY1NTI0NzBiMTg5N2FjMzg0NDk4ZTk1ZDExMGUiLCJpYXQiOjE1OTk3NjMyODAsIm5iZiI6MTU5OTc2MzI4MCwiZXhwIjoxNjMxMjk5MjgwLCJzdWIiOiI5Iiwic2NvcGVzIjpbXX0.vl8WX-dQ292XYNzO0Ee_rcQDC-5RL4dHD95bc-gSCcwXUJCysq5bkECLOk3PDAYs_op3eGVA_bnGpoOsvQYjfSi8_8VElhVogV9dtEKn12wht6DDnrXu7-ZO6B7CZKmhr8HDERp2Vscm5XmV78GJaUECIV6l1NWLMzFIRHAXzTupRCq6C83X6zbz3pst8Cp68gfb1qTTmpg_3Jmt2acxBvOnasiMD7rO1YMiocF-BK7rC8CfK0jbmd2dU91OeFzBwNb4pFEJSljuUz6GjZ_GCpllE-Zo22PPe7FFsUs-9x_0ouMKY1SXrVlC6Cp57hky5VHURSQ4x3l2LTSxfdX-CMchQ18j3r_3gBRZoGSQcMBet9OMmRQvKotqeoNiRxspWQEagCIPorKEfqUkjNfbiGH2TlEDgKrZbUu47ZToM1bxsrdVNdWwQgtVyrZKeyfDPdxRZ6XP4c-aq2uPVNe3AWRlJTmDM4neeIas1eu2STO1hhoZxm9a72f1zxRdQGZLbqnTXVN8Zr858mLCDlZ7fO8Gs5wdyQuAuQKGxQOR3aAIouvY-fZfZ3PM-Ym8UE5FrzWnd-yZKlYkPK05kL0VPASMigYV_731gkC1MD1KLdRlC4pcMF1Tm7YCkbP1n82gbpPgylO17a5Ro9glkx0ouzExR7yC8rv7xVor1stsRy8', '2020-09-11 01:41:20', '2020-09-11 01:41:20'),
(12, 'test1@gmail.com', NULL, '$2y$10$iKHVC5QE6LvnC3J1kHOhwOAyRee3LUcU8MOdxhvDwlLF09QLLonsm', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIzIiwianRpIjoiZDllNDY0MjMxYzg4OWNhODFiN2Q4NWRhMzJlNzU5MWVlNmUyMzA1N2YyMDQ2MzY1NGExOWU5ZGVmMTJlYjA2ODg1YjQ0YjIyODk3MGQ4N2YiLCJpYXQiOjE2MDYwNjU0MTAsIm5iZiI6MTYwNjA2NTQxMCwiZXhwIjoxNjM3NjAxNDEwLCJzdWIiOiIxMiIsInNjb3BlcyI6W119.0I_QmVciCp0viReYxnqsBCeb3LTd6njzAaknrPrtUdspbY8iLAQngSGOPTCuhTsN3DXBQArlCxrZgoYRX9qBdW67pSoWukP2Nai198wdaHf7evzDv48pGKcbquLZEOiCH0-1RjAiC7sAyNjX6aiVNq-viwoB8p-VHoC7Z48L15chKl1MGbQNSUh4RH1AvyDjs1lDPWcPQkNy8aoURXtYM0BxAKJVXhQVm3dHTGhGT-IqgzDK7v5ytSHfw3pTiohHOwvk-dZV7jqlosLXS0ARk2Ixb33jjfzVjXzcON6xn76bIsiMSfvk0jfZfWO5OX6sQ_g9NePBI38ls3BKAJ_x0VL4vlP2xGgd5x3DHJJNyyfSF05NuDQOL_qbMZYBPsEhnGghDVSD-rCR_Gbw2yqtkMVGT8bexmvSP6LUeezlJsq9Xh7_TzRr5qU4NDuM1j5McgoHM7unrt2_x1TE27_NbkmaOFEIxv5CDWGTihLocck9Zd6hwawWLZAMz6esjntzvEPDLO3SV98XKCeXufi18vWtTh2t1ek05nZlMB4Gie6OBDjgRia3M8Dy3-Wx4l403mDBaq2sBZgcRfw06I2L_UYZY95AOtK5Z3BnX6AFyd_Nngbnu0TS8rEhW9uxGXwLH684NXYpuAmr97uxv5PtcYwwm5GLvaLTSfQ3alQiA58', '2020-11-23 00:16:50', '2020-11-23 00:16:50'),
(13, 'test2@gmail.com', NULL, '$2y$10$CvlXyhuzL0vVzpqc1LuKA.9SOFC0qw3knO5zK3agH2V0LGx.KhyeK', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIzIiwianRpIjoiNzk0ZTUyOWM0YWNlMmY1YzJkMTcxYzk4MGZiYTk5NjBhMDAzZDZkYWNkZTc5Y2UxYTM3MGI5M2FhMjliNDM2MDllNGZhYmFlNDNjNWM4MzUiLCJpYXQiOjE2MDYwNjU4NTQsIm5iZiI6MTYwNjA2NTg1NCwiZXhwIjoxNjM3NjAxODU0LCJzdWIiOiIxMyIsInNjb3BlcyI6W119.MedUQo3_HxhTQvVDV_9BDwYiBjh_kOva34WWXW2Qjg0kqyihoULfo97DI9RsBa1hV8V4JJWTym-L5VLadq92uquYkbli9r2F4JPANqa95piJTxRVaBY7InQLx8x59BJ3ZIUS773h1Dbr1SA2bFFaaCjtqVS2J3dcddtos-4F13utvgESKMej-uG5UD1QsmlwehHc6oIrQLDZHItoTalAKC-3T7OMLLACPW8QolI-_S7PTO_xs5uge4mcjGFo3T_PURCYmFsc4NqQXnrVG84wfigckbCgVke7FtU9PLXD5nVgwzizHDGAI4VL98FGByNnEJLWlTDV0r1Gkzc5ukSOU321nAos04L4J6TrPGEdfpgrDfU450kym67AErJMV6vvkB4Pfh3T87bebmUjx83YV0LMYSBmLLjuYucw32Ho_U_MIrz5TaNzNSmRI21MTYen_3js3cVKUawHxPFvCEmimO1Jjm37NVtGoBI_w0IPVzOmJVMaFlQ740965teZRF5g5bROuXfs5zDzQ2-ze8QR_pfDtGBgJxg1SAXvR8k2xmTkE4Vmxe-1h0_ddYUWcLC2d6muKrmWZVyFQE1ahhHCJd6aABIM_z76WcxRb-jvx8aFCO4ch0D9CqXrePeHQLIgiB7gOrj0g0mquU3m6wuW3JWwaWGm20U1KIIeJF0JuIA', '2020-11-23 00:24:14', '2020-11-23 00:24:14'),
(14, 'test3@gmail.com', NULL, '$2y$10$mBUf8.rhZ7EJf5zae1TMEecHc2EeA5/WWBOenCwshSp8SxAARMjli', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIzIiwianRpIjoiYjZmZjRjMDBhYmI3NGY3ZWFlZGFkMmE5YzIzMWRjZmNiNzQxYzIyYzgzZmUzN2ZmZjAwOTEwNjNhYjY0NGMyYzBmNDdlM2I2MjM5YWEyNTciLCJpYXQiOjE2MDYxMzc1NTEsIm5iZiI6MTYwNjEzNzU1MSwiZXhwIjoxNjM3NjczNTUxLCJzdWIiOiIxNCIsInNjb3BlcyI6W119.Wf_h0j8SuPx8bFpEKFF-YEw3BKpV6dXEh9Lhy6MmSMEFgk8v8KcCenlvxje-SxNyHJWkP8zYxx7XmowG80rXy4q-Dmkcoyxo-ASqd67twZQlr-6yvz4cPoNVRVbu5oEd_0SdeOZOCczR-wKcNGEX6ECdIdizQ0Puc1XppAdpYsqTx9R2d9FwqxqG3aw-PM4DF00iX3PFawHL6CT0pteah0hOlv_4Vxh9exa-6bI9cl6BOQf3xt8gJ2bd7LlepRzlvQ594s0ZVl3eBVH1r5dcZPHE7qul1A4R2k92XTmQiqCobhNYdVLTs2NUNkvjixOIMbYqP7KHUCbXpNTVGKGc0vyv3l6WcHhAdo0jY72jmqXGuKA-jJyuIjDb8gZNngMivvdoH3EcS--Kg1XZeD_eSGAo3afpHiy3qoP6GTWZXmqI3V5BhQRZD3YUFRnrMWf5IuTEuPeG4ihInZ8n_k8mjH9yb8EW-Px3ZCduyRYlvrzd_LcPfj1h28d4E8w7qLjm0mMwScoUV761grrRtfjrxgnYPZvDxOUyax1sFj1B0bRJrs6EaPc3-c55KlAzwv-TYm4uPmEI4SGDEugwklwAufsAF-otpMIyfd2THvNVWuu4C-x5Poxs29laBqss9cZvISjZrr6H_cEUu9m7crm514bFL8pnFwoF5NqiMFKf0Dk', '2020-11-23 20:19:11', '2020-11-23 20:19:11'),
(15, 'phebe@gmail.com', NULL, '$2y$10$IUHjKX.XIfolntPZeGhRaegKvpuRGvaRLOcRBSSFh5IJUiyrEBy5i', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIzIiwianRpIjoiNjNmODg0YzUwMzcwMDFmNDA3NzlkOWRjZDhkMjViNTQ4MmM3OTRlNWIxMjUwMDc2MGEwMGMwYzZlNzllZjQ2Mzk0ZTA5YjIyYzIzZDczODAiLCJpYXQiOjE2MDg0OTM1MzAsIm5iZiI6MTYwODQ5MzUzMCwiZXhwIjoxNjQwMDI5NTMwLCJzdWIiOiIxNSIsInNjb3BlcyI6W119.cw2OR_3me7bhDts4S7a4gKlcDBXWVpRkj3j7pbm3BYDu0d7d35DGjnZbG_iVuboVM9pa25XnVFOqjz7cMryFuQyZYdPTIDaVgbh7Lwyn6bXdQGdYFVwO5apdb_U3ZH8CJEwBcaFgQa73iMjlCjmB1S9JuCY53O33tDm-JhdKo39yQxUv6hPvM7nXhVsNmj_ZMk-zolnQsWncz8rB-x4WaQnYA5sjckj0TAV6rjHF0LwAmEc479WDDaNoCbYocu6Qn5K1FtcjWGhnCJUdn1YSAv4K1BFZFxUzJsk9QbNFx8kMPuXSJxCrOloilfZDKTBchx5OJHqyeVK_zNMS-ooMz1YGclwh2mMEZbLptYjt3u_rTh7ekoFSfSEzE2Gw6rsPUT3pZCAzSW1mzcTMrhx7B8jIwya3Jh5WOH4fEEiUc9UR03-nkN-hjQAsRNyU2am5-ZS4O36W5eaOhrEFrezWAZa8WlvoCS5toveiGiFRCkiDlsMDbSJw9lQ_o7ghduI56M3su7la9qwQRSLR7Jw-clR9GFfR5F0PBop8P0yBgs5Q21RT3MUFjqPh-Dwjh6qZvI67LckFCTGChQIqrTLCf786skH-LnZPm8bGpOjh5WNe65ZOmf53QBcPYO0CQi2xZb1p5f1esVACMlRZ_JwFO8wJzVnAeLqaqZeuhsq3Fng', '2020-12-21 02:45:30', '2020-12-21 02:45:30');

-- --------------------------------------------------------

--
-- Table structure for table `user_permissions`
--

CREATE TABLE `user_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_permissions`
--

INSERT INTO `user_permissions` (`id`, `user_id`, `permission_id`, `created_at`, `updated_at`) VALUES
(2, 3, 2, '2020-06-12 09:46:31', '2020-06-12 09:46:31'),
(3, 3, 3, '2020-06-12 09:46:31', '2020-06-12 09:46:31'),
(4, 4, 2, '2020-07-29 05:36:03', '2020-07-29 05:36:03'),
(5, 4, 3, '2020-07-29 05:36:03', '2020-07-29 05:36:03'),
(6, 5, 2, '2020-08-10 08:05:05', '2020-08-10 08:05:05'),
(7, 5, 3, '2020-08-10 08:05:05', '2020-08-10 08:05:05'),
(8, 3, 3, '2020-08-21 09:32:23', '2020-08-21 09:32:23'),
(9, 6, 3, '2020-08-21 09:34:08', '2020-08-21 09:34:08'),
(10, 7, 3, '2020-08-29 08:22:12', '2020-08-29 08:22:12'),
(11, 8, 3, '2020-08-30 09:09:24', '2020-08-30 09:09:24'),
(12, 9, 3, '2020-09-11 01:41:40', '2020-09-11 01:41:40'),
(13, 13, 3, '2020-11-23 02:58:32', '2020-11-23 02:58:32'),
(14, 9, 3, '2020-11-23 19:50:24', '2020-11-23 19:50:24'),
(15, 9, 3, '2020-11-23 19:52:19', '2020-11-23 19:52:19'),
(16, 14, 3, '2020-11-23 20:19:43', '2020-11-23 20:19:43'),
(17, 15, 3, '2020-12-21 02:45:57', '2020-12-21 02:45:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `landing_pages`
--
ALTER TABLE `landing_pages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `landing_pages_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_access_tokens`
--
ALTER TABLE `oauth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_access_tokens_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_auth_codes`
--
ALTER TABLE `oauth_auth_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_auth_codes_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_clients_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_seller_id_foreign` (`seller_id`),
  ADD KEY `products_categorie_id_foreign` (`categorie_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_images_product_id_foreign` (`product_id`);

--
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `identity` (`identity`),
  ADD KEY `profiles_user_id_foreign` (`user_id`);

--
-- Indexes for table `sellers`
--
ALTER TABLE `sellers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sellers_user_id_foreign` (`user_id`);

--
-- Indexes for table `shops`
--
ALTER TABLE `shops`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shops_shop_owner_id_foreign` (`shop_owner_id`);

--
-- Indexes for table `shop_owners`
--
ALTER TABLE `shop_owners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shop_owners_user_id_foreign` (`user_id`);

--
-- Indexes for table `shop_products`
--
ALTER TABLE `shop_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shop_products_shop_id_foreign` (`shop_id`),
  ADD KEY `shop_products_categorie_id_foreign` (`categorie_id`);

--
-- Indexes for table `shop_product_images`
--
ALTER TABLE `shop_product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shop_product_images_shop_product_id_foreign` (`shop_product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_permissions_user_id_foreign` (`user_id`),
  ADD KEY `user_permissions_permission_id_foreign` (`permission_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `landing_pages`
--
ALTER TABLE `landing_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
--
-- AUTO_INCREMENT for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;
--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;
--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
--
-- AUTO_INCREMENT for table `sellers`
--
ALTER TABLE `sellers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
--
-- AUTO_INCREMENT for table `shops`
--
ALTER TABLE `shops`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `shop_owners`
--
ALTER TABLE `shop_owners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT for table `shop_products`
--
ALTER TABLE `shop_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `shop_product_images`
--
ALTER TABLE `shop_product_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
--
-- AUTO_INCREMENT for table `user_permissions`
--
ALTER TABLE `user_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;
--
-- Constraints for dumped tables
--

--
-- Constraints for table `landing_pages`
--
ALTER TABLE `landing_pages`
  ADD CONSTRAINT `landing_pages_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_categorie_id_foreign` FOREIGN KEY (`categorie_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `sellers` (`id`);

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `sellers`
--
ALTER TABLE `sellers`
  ADD CONSTRAINT `sellers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `shops`
--
ALTER TABLE `shops`
  ADD CONSTRAINT `shops_shop_owner_id_foreign` FOREIGN KEY (`shop_owner_id`) REFERENCES `shop_owners` (`id`);

--
-- Constraints for table `shop_owners`
--
ALTER TABLE `shop_owners`
  ADD CONSTRAINT `shop_owners_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `shop_products`
--
ALTER TABLE `shop_products`
  ADD CONSTRAINT `shop_products_categorie_id_foreign` FOREIGN KEY (`categorie_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `shop_products_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`);

--
-- Constraints for table `shop_product_images`
--
ALTER TABLE `shop_product_images`
  ADD CONSTRAINT `shop_product_images_shop_product_id_foreign` FOREIGN KEY (`shop_product_id`) REFERENCES `shop_products` (`id`);

--
-- Constraints for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD CONSTRAINT `user_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`),
  ADD CONSTRAINT `user_permissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
