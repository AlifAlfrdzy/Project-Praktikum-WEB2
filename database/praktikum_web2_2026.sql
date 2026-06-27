-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               10.4.32-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for praktikum_web2_2026
CREATE DATABASE IF NOT EXISTS `praktikum_web2_2026` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `praktikum_web2_2026`;

-- Dumping structure for table praktikum_web2_2026.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table praktikum_web2_2026.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table praktikum_web2_2026.mahasiswas
CREATE TABLE IF NOT EXISTS `mahasiswas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `nim` varchar(255) NOT NULL,
  `jenis_kelamin` varchar(255) NOT NULL,
  `tempat_lahir` varchar(255) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `alamat` text NOT NULL,
  `jurusan` varchar(255) NOT NULL,
  `foto` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mahasiswas_nim_unique` (`nim`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table praktikum_web2_2026.mahasiswas: ~7 rows (approximately)
INSERT INTO `mahasiswas` (`id`, `name`, `nim`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `alamat`, `jurusan`, `foto`, `created_at`, `updated_at`) VALUES
	(1, 'Muhammad Alif Alfaridzi', '2310010303', 'Laki-laki', 'Banjarbaru', '2005-02-11', 'Jl. Landasan Ulin Liang Anggang KM. 23', 'Teknik Informatika', NULL, '2026-06-27 11:42:23', '2026-06-27 11:42:23'),
	(2, 'Muhammad Hafidz Anshari', '2310010487', 'Laki-laki', 'Kandangan', '2004-09-24', 'Jl. Rahayu', 'Teknik Informatika', NULL, '2026-06-27 12:47:15', '2026-06-27 12:47:15'),
	(3, 'Muhammad Dian Atqia', '2310010398', 'Laki-laki', 'Martapura', '2005-02-25', 'Jl. Sungai Ulin', 'Teknik Informatika', NULL, '2026-06-27 12:48:04', '2026-06-27 12:48:04'),
	(4, 'Ahmad Ridha', '2310010579', 'Laki-laki', 'Martapura', '2005-10-25', 'Kalampayan', 'Teknik Informatika', NULL, '2026-06-27 12:49:06', '2026-06-27 12:49:06'),
	(5, 'Ahmad Ervan Habibi', '23100010439', 'Laki-laki', 'Martapura', '2005-03-10', 'Jl. Kalampayan', 'Teknik Informatika', NULL, '2026-06-27 12:50:00', '2026-06-27 12:50:00'),
	(6, 'Ahmad Paisal', '2310010999', 'Laki-laki', 'Martapura', '2005-05-17', 'Kalampayan', 'Teknik Informatika', NULL, '2026-06-27 12:51:16', '2026-06-27 12:51:16'),
	(7, 'Muhammad Nabil Zaky', '2310010768', 'Laki-laki', 'Buntok', '2005-02-07', 'Kayutangi', 'Teknik Informatika', NULL, '2026-06-27 12:52:06', '2026-06-27 12:52:06');

-- Dumping structure for table praktikum_web2_2026.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table praktikum_web2_2026.migrations: ~6 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2014_10_12_000000_create_users_table', 1),
	(2, '2014_10_12_100000_create_password_resets_table', 1),
	(3, '2019_08_19_000000_create_failed_jobs_table', 1),
	(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
	(5, '2026_06_27_190027_create_mahasiswas_table', 1),
	(6, '2026_06_27_194649_create_nilais_table', 2);

-- Dumping structure for table praktikum_web2_2026.nilais
CREATE TABLE IF NOT EXISTS `nilais` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mahasiswa_id` bigint(20) unsigned NOT NULL,
  `mata_kuliah` varchar(255) NOT NULL,
  `nilai` int(11) NOT NULL,
  `klasifikasi` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `nilais_mahasiswa_id_foreign` (`mahasiswa_id`),
  CONSTRAINT `nilais_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table praktikum_web2_2026.nilais: ~7 rows (approximately)
INSERT INTO `nilais` (`id`, `mahasiswa_id`, `mata_kuliah`, `nilai`, `klasifikasi`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Pemrograman Visual 2', 87, 'A', '2026-06-27 12:46:06', '2026-06-27 12:46:06'),
	(2, 2, 'Pemrograman Web 2', 100, 'A', '2026-06-27 12:52:31', '2026-06-27 12:52:31'),
	(3, 3, 'Sistem Basis Data', 100, 'A', '2026-06-27 12:52:43', '2026-06-27 12:52:43'),
	(4, 4, 'Algoritma 1', 100, 'A', '2026-06-27 12:52:59', '2026-06-27 12:52:59'),
	(5, 5, 'Algoritma 2', 100, 'A', '2026-06-27 12:53:09', '2026-06-27 12:53:09'),
	(6, 6, 'Pemrograman Web 3', 100, 'A', '2026-06-27 12:53:26', '2026-06-27 12:53:26'),
	(7, 7, 'Pemrograman Web 1', 100, 'A', '2026-06-27 12:53:41', '2026-06-27 12:53:41');

-- Dumping structure for table praktikum_web2_2026.password_resets
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table praktikum_web2_2026.password_resets: ~0 rows (approximately)

-- Dumping structure for table praktikum_web2_2026.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table praktikum_web2_2026.personal_access_tokens: ~0 rows (approximately)

-- Dumping structure for table praktikum_web2_2026.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table praktikum_web2_2026.users: ~1 rows (approximately)
INSERT INTO `users` (`id`, `name`, `username`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Muhammad Alif Alfaridzi', 'alfar11', '$2y$10$7XZIidaw4xjlT.AaO4aIGug26ARn7sa6kYm3D1Q4pxLsGJ.FRMqnu', NULL, '2026-06-27 11:40:45', '2026-06-27 11:40:45');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
