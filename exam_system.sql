-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 29, 2025 at 06:48 AM
-- Server version: 8.0.43-0ubuntu0.24.04.1
-- PHP Version: 8.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `exam_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_29_045053_create_students_table', 1),
(5, '2025_08_29_045156_create_rooms_table', 1),
(6, '2025_08_29_045254_create_seat_allocations_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_seats` int NOT NULL,
  `rows` int NOT NULL,
  `cols` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `name`, `total_seats`, `rows`, `cols`, `created_at`, `updated_at`) VALUES
(1, 'Room A', 30, 5, 6, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(2, 'Room B', 25, 5, 5, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(3, 'Room C', 20, 4, 5, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(4, 'Room D', 25, 5, 5, '2025-08-29 05:34:51', '2025-08-29 05:34:51');

-- --------------------------------------------------------

--
-- Table structure for table `seat_allocations`
--

CREATE TABLE `seat_allocations` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `room_id` bigint UNSIGNED NOT NULL,
  `row_number` int NOT NULL,
  `column_number` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seat_allocations`
--

INSERT INTO `seat_allocations` (`id`, `student_id`, `room_id`, `row_number`, `column_number`, `created_at`, `updated_at`) VALUES
(1, 57, 1, 0, 0, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(2, 20, 1, 0, 1, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(3, 83, 1, 0, 2, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(4, 63, 1, 0, 3, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(5, 38, 1, 0, 4, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(6, 79, 1, 0, 5, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(7, 71, 1, 1, 0, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(8, 34, 1, 1, 1, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(9, 76, 1, 1, 2, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(10, 52, 1, 1, 3, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(11, 69, 1, 1, 4, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(12, 61, 1, 1, 5, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(13, 80, 1, 2, 0, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(14, 47, 1, 2, 1, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(15, 8, 1, 2, 2, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(16, 70, 1, 2, 3, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(17, 10, 1, 2, 4, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(18, 93, 1, 2, 5, '2025-08-29 05:58:01', '2025-08-29 05:58:01'),
(19, 11, 1, 3, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(20, 60, 1, 3, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(21, 19, 1, 3, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(22, 74, 1, 3, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(23, 99, 1, 3, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(24, 95, 1, 3, 5, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(25, 62, 1, 4, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(26, 54, 1, 4, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(27, 4, 1, 4, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(28, 73, 1, 4, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(29, 31, 1, 4, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(30, 81, 1, 4, 5, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(31, 18, 2, 0, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(32, 24, 2, 0, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(33, 32, 2, 0, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(34, 66, 2, 0, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(35, 92, 2, 0, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(36, 23, 2, 1, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(37, 77, 2, 1, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(38, 42, 2, 1, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(39, 65, 2, 1, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(40, 17, 2, 1, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(41, 39, 2, 2, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(42, 41, 2, 2, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(43, 16, 2, 2, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(44, 88, 2, 2, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(45, 100, 2, 2, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(46, 14, 2, 3, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(47, 96, 2, 3, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(48, 29, 2, 3, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(49, 87, 2, 3, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(50, 98, 2, 3, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(51, 68, 2, 4, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(52, 85, 2, 4, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(53, 75, 2, 4, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(54, 58, 2, 4, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(55, 78, 2, 4, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(56, 12, 3, 0, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(57, 5, 3, 0, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(58, 72, 3, 0, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(59, 30, 3, 0, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(60, 7, 3, 0, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(61, 55, 3, 1, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(62, 1, 3, 1, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(63, 48, 3, 1, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(64, 36, 3, 1, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(65, 2, 3, 2, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(66, 6, 3, 1, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(67, 43, 3, 2, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(68, 25, 3, 2, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(69, 86, 3, 2, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(70, 67, 3, 2, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(71, 27, 3, 3, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(72, 44, 3, 3, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(73, 15, 3, 3, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(74, 64, 3, 3, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(75, 84, 3, 3, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(76, 94, 4, 0, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(77, 26, 4, 0, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(78, 49, 4, 0, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(79, 56, 4, 0, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(80, 40, 4, 0, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(81, 37, 4, 1, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(82, 13, 4, 1, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(83, 21, 4, 1, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(84, 91, 4, 1, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(85, 53, 4, 1, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(86, 9, 4, 2, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(87, 45, 4, 2, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(88, 89, 4, 2, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(89, 35, 4, 2, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(90, 28, 4, 2, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(91, 46, 4, 3, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(92, 90, 4, 3, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(93, 50, 4, 3, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(94, 33, 4, 3, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(95, 59, 4, 3, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(96, 3, 4, 4, 0, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(97, 22, 4, 4, 1, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(98, 82, 4, 4, 2, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(99, 97, 4, 4, 3, '2025-08-29 05:58:02', '2025-08-29 05:58:02'),
(100, 51, 4, 4, 4, '2025-08-29 05:58:02', '2025-08-29 05:58:02');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('FcbROyxEcFrwtC1Vu42YGmq6OaAeNrWrc8wWylAP', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidU4zNllDYkhOMmFlZVF4S21DcDBSR0dubmRaYXBHa3Y4NzNhREloVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zZWF0aW5nLXByZXZpZXciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1756449932);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `roll_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` enum('M','F') COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `special_needs` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `roll_number`, `gender`, `department`, `subject_code`, `special_needs`, `created_at`, `updated_at`) VALUES
(1, 'Caleb Grady', 'R0001', 'M', 'ME', 'ME202', 1, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(2, 'Kacie Durgan', 'R0002', 'M', 'ME', 'ME202', 1, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(3, 'Ms. Magali Walter', 'R0003', 'M', 'EE', 'ME202', 1, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(4, 'Mr. Janick Reinger', 'R0004', 'M', 'CS', 'EE305', 1, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(5, 'Jaunita Windler', 'R0005', 'M', 'ME', 'EE305', 1, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(6, 'Nico Hermann', 'R0006', 'M', 'EE', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(7, 'Ardith Gulgowski', 'R0007', 'M', 'CS', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(8, 'Miss Heath Crona', 'R0008', 'M', 'CS', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(9, 'Mrs. Margarete Schaden II', 'R0009', 'M', 'CS', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(10, 'Ben Goldner MD', 'R0010', 'M', 'EE', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(11, 'Ms. Lizzie Hickle DVM', 'R0011', 'M', 'EE', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(12, 'Dr. Berenice Brakus Jr.', 'R0012', 'M', 'CS', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(13, 'Gerard Bogisich III', 'R0013', 'M', 'CS', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(14, 'Prof. Lizeth Dach', 'R0014', 'M', 'EE', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(15, 'Alexandrine Bayer', 'R0015', 'M', 'EE', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(16, 'Miss Yasmine Shanahan MD', 'R0016', 'M', 'ME', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(17, 'Mr. Mathew Hill IV', 'R0017', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(18, 'Roslyn Yost', 'R0018', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(19, 'Nathanael Kemmer', 'R0019', 'M', 'ME', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(20, 'Bette Mante', 'R0020', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(21, 'Miss Joanie Hoppe Sr.', 'R0021', 'M', 'ME', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(22, 'Kelly Cremin', 'R0022', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(23, 'Kayden Kassulke DVM', 'R0023', 'M', 'EE', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(24, 'Dr. Lois Abernathy', 'R0024', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(25, 'Toby Bruen', 'R0025', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(26, 'Yazmin Rice', 'R0026', 'M', 'EE', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(27, 'Prof. Alvah Runolfsdottir III', 'R0027', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(28, 'Mr. Bradley Abbott Jr.', 'R0028', 'M', 'CS', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(29, 'Dr. Dixie Botsford', 'R0029', 'M', 'ME', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(30, 'Joana Altenwerth', 'R0030', 'M', 'EE', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(31, 'Bridgette Abbott', 'R0031', 'M', 'CS', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(32, 'Dejuan Botsford', 'R0032', 'M', 'ME', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(33, 'Frederique Hansen', 'R0033', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(34, 'Alessandro Ward II', 'R0034', 'M', 'CS', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(35, 'Miss Nelle Mertz MD', 'R0035', 'M', 'CS', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(36, 'Erling Gerlach', 'R0036', 'M', 'CS', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(37, 'Prof. Albert Harvey DDS', 'R0037', 'M', 'ME', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(38, 'Dr. Lurline Considine', 'R0038', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(39, 'Modesta Paucek', 'R0039', 'M', 'EE', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(40, 'Austin Heller', 'R0040', 'M', 'CS', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(41, 'Edwardo Zemlak', 'R0041', 'M', 'ME', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(42, 'Nash Lind', 'R0042', 'M', 'ME', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(43, 'Addison Senger MD', 'R0043', 'M', 'CS', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(44, 'Lelia Greenfelder II', 'R0044', 'M', 'CS', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(45, 'Adelle Vandervort', 'R0045', 'M', 'CS', 'CS101', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(46, 'Mr. Destin Davis', 'R0046', 'M', 'EE', 'ME202', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(47, 'Prof. Weldon Kub', 'R0047', 'M', 'ME', 'EE305', 0, '2025-08-29 05:34:50', '2025-08-29 05:34:50'),
(48, 'Dr. Hans Hackett V', 'R0048', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(49, 'Luther Murazik', 'R0049', 'M', 'ME', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(50, 'Gloria Ziemann MD', 'R0050', 'M', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(51, 'Prof. Evert Kuhlman', 'R0051', 'M', 'CS', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(52, 'Berneice Kohler', 'R0052', 'M', 'CS', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(53, 'Hyman Robel', 'R0053', 'M', 'EE', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(54, 'Cedrick Mayer', 'R0054', 'M', 'ME', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(55, 'Jany Lang', 'R0055', 'M', 'CS', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(56, 'Mackenzie Steuber', 'R0056', 'M', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(57, 'Stanley Smitham DDS', 'R0057', 'M', 'ME', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(58, 'Adelle Kunde DVM', 'R0058', 'M', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(59, 'Andres Robel II', 'R0059', 'M', 'EE', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(60, 'Amanda Schmeler', 'R0060', 'M', 'CS', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(61, 'Kari Franecki', 'R0061', 'F', 'ME', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(62, 'Prof. Marty Funk Jr.', 'R0062', 'F', 'ME', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(63, 'Nova Lubowitz MD', 'R0063', 'F', 'CS', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(64, 'Mittie Schuster IV', 'R0064', 'F', 'ME', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(65, 'Jakob Emmerich', 'R0065', 'F', 'EE', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(66, 'Buck Upton IV', 'R0066', 'F', 'ME', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(67, 'Prof. Maggie Smith', 'R0067', 'F', 'EE', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(68, 'Dave Gottlieb', 'R0068', 'F', 'EE', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(69, 'Laurie Kshlerin', 'R0069', 'F', 'ME', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(70, 'Dr. Ewald Gulgowski', 'R0070', 'F', 'EE', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(71, 'Nannie Brekke Sr.', 'R0071', 'F', 'CS', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(72, 'Dr. Mitchell Konopelski I', 'R0072', 'F', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(73, 'Hassie O\'Connell', 'R0073', 'F', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(74, 'Clint Donnelly IV', 'R0074', 'F', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(75, 'Prof. Wilford Oberbrunner IV', 'R0075', 'F', 'CS', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(76, 'Zora Gusikowski', 'R0076', 'F', 'ME', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(77, 'Presley Hills', 'R0077', 'F', 'EE', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(78, 'Chaim Gislason', 'R0078', 'F', 'CS', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(79, 'Anne Schiller', 'R0079', 'F', 'CS', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(80, 'Agustin Ruecker', 'R0080', 'F', 'ME', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(81, 'Violet Leannon', 'R0081', 'F', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(82, 'Prof. Patrick Johns V', 'R0082', 'F', 'EE', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(83, 'Arianna Orn', 'R0083', 'F', 'EE', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(84, 'Wilburn Bernier I', 'R0084', 'F', 'EE', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(85, 'Rachelle Pfeffer', 'R0085', 'F', 'ME', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(86, 'Rylan Wiegand V', 'R0086', 'F', 'EE', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(87, 'Carlie Gaylord', 'R0087', 'F', 'EE', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(88, 'Audie Armstrong', 'R0088', 'F', 'CS', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(89, 'Margarete Bernier', 'R0089', 'F', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(90, 'Brad Auer I', 'R0090', 'F', 'EE', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(91, 'Dr. Natasha Jakubowski DDS', 'R0091', 'F', 'EE', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(92, 'Emanuel Macejkovic', 'R0092', 'F', 'CS', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(93, 'Maxime Rolfson', 'R0093', 'F', 'ME', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(94, 'Roger Haley PhD', 'R0094', 'F', 'EE', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(95, 'Dr. Sarina Jacobson III', 'R0095', 'F', 'ME', 'ME202', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(96, 'Jaime Leannon', 'R0096', 'F', 'CS', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(97, 'Idella Ritchie', 'R0097', 'F', 'CS', 'CS101', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(98, 'Mr. Richmond Crooks V', 'R0098', 'F', 'EE', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(99, 'Mr. Llewellyn Stokes', 'R0099', 'F', 'CS', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51'),
(100, 'Gerald Blick', 'R0100', 'F', 'EE', 'EE305', 0, '2025-08-29 05:34:51', '2025-08-29 05:34:51');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '2025-08-29 05:34:49', '$2y$12$JelGMlT1c2AQB8/MLgM7ReaPmZBchovUdX0IokkzzMNZC9XhM6yl6', 'gK6kBqHox2', '2025-08-29 05:34:50', '2025-08-29 05:34:50');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seat_allocations`
--
ALTER TABLE `seat_allocations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seat_allocations_student_id_foreign` (`student_id`),
  ADD KEY `seat_allocations_room_id_foreign` (`room_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_roll_number_unique` (`roll_number`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `seat_allocations`
--
ALTER TABLE `seat_allocations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `seat_allocations`
--
ALTER TABLE `seat_allocations`
  ADD CONSTRAINT `seat_allocations_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `seat_allocations_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
