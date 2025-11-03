-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.33 - MySQL Community Server - GPL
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


-- Dumping database structure for speed60
CREATE DATABASE IF NOT EXISTS `speed60` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `speed60`;

-- Dumping structure for table speed60.address_users
CREATE TABLE IF NOT EXISTS `address_users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title_address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recipients_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `district` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subdistrict` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `province` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `postal_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recipients_phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `additional_address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_main` tinyint(1) NOT NULL DEFAULT '0',
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `address_users_user_id_foreign` (`user_id`),
  CONSTRAINT `address_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.address_users: ~0 rows (approximately)
DELETE FROM `address_users`;
INSERT INTO `address_users` (`id`, `title_address`, `recipients_name`, `address`, `city`, `district`, `subdistrict`, `province`, `postal_code`, `recipients_phone`, `additional_address`, `is_main`, `user_id`, `created_at`, `updated_at`) VALUES
	(4, 'RUMAH', 'Ziaurrahman Athaya', 'Jl.Putat no.26 Rt03/05', 'BEKASI', 'MUSTIKA JAYA', 'CIMUNING', 'JAWA BARAT', '17155', '088976972688', '', 1, 5, '2025-09-20 01:20:09', '2025-09-20 01:20:09'),
	(5, 'Rumah', 'Budi Santoso', 'Di bumi ', 'JAKARTA BARAT', 'GROGOL PETAMBURAN', 'JELAMBAR BARU', 'DKI JAKARTA', '11460', '01298391289382', '', 1, 6, '2025-09-26 07:32:21', '2025-09-26 07:32:21');

-- Dumping structure for table speed60.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.cache: ~5 rows (approximately)
DELETE FROM `cache`;
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('ac3478d69a3c81fa62e60f5c3696165a4e5e6ac4', 'i:1;', 1759032297),
	('ac3478d69a3c81fa62e60f5c3696165a4e5e6ac4:timer', 'i:1759032297;', 1759032297),
	('haru|127.0.0.1', 'i:1;', 1759032539),
	('haru|127.0.0.1:timer', 'i:1759032539;', 1759032539),
	('raja.provinces', 'a:2:{s:4:"meta";a:3:{s:7:"message";s:20:"Success Get Province";s:4:"code";i:200;s:6:"status";s:7:"success";}s:4:"data";a:34:{i:0;a:2:{s:2:"id";i:1;s:4:"name";s:25:"NUSA TENGGARA BARAT (NTB)";}i:1;a:2:{s:2:"id";i:2;s:4:"name";s:6:"MALUKU";}i:2;a:2:{s:2:"id";i:3;s:4:"name";s:18:"KALIMANTAN SELATAN";}i:3;a:2:{s:2:"id";i:4;s:4:"name";s:17:"KALIMANTAN TENGAH";}i:4;a:2:{s:2:"id";i:5;s:4:"name";s:10:"JAWA BARAT";}i:5;a:2:{s:2:"id";i:6;s:4:"name";s:8:"BENGKULU";}i:6;a:2:{s:2:"id";i:7;s:4:"name";s:16:"KALIMANTAN TIMUR";}i:7;a:2:{s:2:"id";i:8;s:4:"name";s:14:"KEPULAUAN RIAU";}i:8;a:2:{s:2:"id";i:9;s:4:"name";s:30:"NANGGROE ACEH DARUSSALAM (NAD)";}i:9;a:2:{s:2:"id";i:10;s:4:"name";s:11:"DKI JAKARTA";}i:10;a:2:{s:2:"id";i:11;s:4:"name";s:6:"BANTEN";}i:11;a:2:{s:2:"id";i:12;s:4:"name";s:11:"JAWA TENGAH";}i:12;a:2:{s:2:"id";i:13;s:4:"name";s:5:"JAMBI";}i:13;a:2:{s:2:"id";i:14;s:4:"name";s:5:"PAPUA";}i:14;a:2:{s:2:"id";i:15;s:4:"name";s:4:"BALI";}i:15;a:2:{s:2:"id";i:16;s:4:"name";s:14:"SUMATERA UTARA";}i:16;a:2:{s:2:"id";i:17;s:4:"name";s:9:"GORONTALO";}i:17;a:2:{s:2:"id";i:18;s:4:"name";s:10:"JAWA TIMUR";}i:18;a:2:{s:2:"id";i:19;s:4:"name";s:13:"DI YOGYAKARTA";}i:19;a:2:{s:2:"id";i:20;s:4:"name";s:17:"SULAWESI TENGGARA";}i:20;a:2:{s:2:"id";i:21;s:4:"name";s:25:"NUSA TENGGARA TIMUR (NTT)";}i:21;a:2:{s:2:"id";i:22;s:4:"name";s:14:"SULAWESI UTARA";}i:22;a:2:{s:2:"id";i:23;s:4:"name";s:14:"SUMATERA BARAT";}i:23;a:2:{s:2:"id";i:24;s:4:"name";s:15:"BANGKA BELITUNG";}i:24;a:2:{s:2:"id";i:25;s:4:"name";s:4:"RIAU";}i:25;a:2:{s:2:"id";i:26;s:4:"name";s:16:"SUMATERA SELATAN";}i:26;a:2:{s:2:"id";i:27;s:4:"name";s:15:"SULAWESI TENGAH";}i:27;a:2:{s:2:"id";i:28;s:4:"name";s:16:"KALIMANTAN BARAT";}i:28;a:2:{s:2:"id";i:29;s:4:"name";s:11:"PAPUA BARAT";}i:29;a:2:{s:2:"id";i:30;s:4:"name";s:7:"LAMPUNG";}i:30;a:2:{s:2:"id";i:31;s:4:"name";s:16:"KALIMANTAN UTARA";}i:31;a:2:{s:2:"id";i:32;s:4:"name";s:12:"MALUKU UTARA";}i:32;a:2:{s:2:"id";i:33;s:4:"name";s:16:"SULAWESI SELATAN";}i:33;a:2:{s:2:"id";i:34;s:4:"name";s:14:"SULAWESI BARAT";}}}', 1759635175);

-- Dumping structure for table speed60.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.cache_locks: ~0 rows (approximately)
DELETE FROM `cache_locks`;

-- Dumping structure for table speed60.carts
CREATE TABLE IF NOT EXISTS `carts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `quantity` int NOT NULL,
  `product_variant_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `checked` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `carts_user_id_foreign` (`user_id`),
  KEY `carts_product_variant_id_foreign` (`product_variant_id`),
  CONSTRAINT `carts_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.carts: ~3 rows (approximately)
DELETE FROM `carts`;
INSERT INTO `carts` (`id`, `quantity`, `product_variant_id`, `user_id`, `created_at`, `updated_at`, `checked`) VALUES
	(19, 2, 95, 4, '2025-06-30 04:25:01', '2025-06-30 04:25:01', 1),
	(20, 1, 93, 4, '2025-06-30 04:25:33', '2025-06-30 04:25:33', 1),
	(21, 1, 90, 4, '2025-06-30 04:26:15', '2025-06-30 04:26:15', 1);

-- Dumping structure for table speed60.failed_jobs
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.failed_jobs: ~0 rows (approximately)
DELETE FROM `failed_jobs`;
INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
	(1, 'b4adf050-c456-4e40-8171-bc51e56a3d47', 'database', 'default', '{"uuid":"b4adf050-c456-4e40-8171-bc51e56a3d47","displayName":"App\\\\Notifications\\\\LoginInfoNotification","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\\\Notifications\\\\SendQueuedNotifications","command":"O:48:\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\":3:{s:11:\\"notifiables\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:15:\\"App\\\\Models\\\\User\\";s:2:\\"id\\";a:1:{i:0;i:5;}s:9:\\"relations\\";a:0:{}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:12:\\"notification\\";O:39:\\"App\\\\Notifications\\\\LoginInfoNotification\\":4:{s:2:\\"ip\\";s:9:\\"127.0.0.1\\";s:5:\\"agent\\";s:7:\\"Symfony\\";s:4:\\"when\\";s:19:\\"2025-09-22 11:01:50\\";s:2:\\"id\\";s:36:\\"d1bc3dbf-b6d6-44da-a54b-c33263338516\\";}s:8:\\"channels\\";a:1:{i:0;s:4:\\"mail\\";}}"}}', 'Symfony\\Component\\Mailer\\Exception\\UnexpectedResponseException: Expected response code "354" but got code "550", with message "550 5.7.0 Too many emails per second. Please upgrade your plan https://mailtrap.io/billing/plans/testing". in D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\SmtpTransport.php:342\nStack trace:\n#0 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\SmtpTransport.php(198): Symfony\\Component\\Mailer\\Transport\\Smtp\\SmtpTransport->assertResponseCode(\'550 5.7.0 Too m...\', Array)\n#1 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\EsmtpTransport.php(134): Symfony\\Component\\Mailer\\Transport\\Smtp\\SmtpTransport->executeCommand(\'DATA\\r\\n\', Array)\n#2 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\SmtpTransport.php(220): Symfony\\Component\\Mailer\\Transport\\Smtp\\EsmtpTransport->executeCommand(\'DATA\\r\\n\', Array)\n#3 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\AbstractTransport.php(69): Symfony\\Component\\Mailer\\Transport\\Smtp\\SmtpTransport->doSend(Object(Symfony\\Component\\Mailer\\SentMessage))\n#4 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\SmtpTransport.php(138): Symfony\\Component\\Mailer\\Transport\\AbstractTransport->send(Object(Symfony\\Component\\Mime\\Email), Object(Symfony\\Component\\Mailer\\DelayedEnvelope))\n#5 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(585): Symfony\\Component\\Mailer\\Transport\\Smtp\\SmtpTransport->send(Object(Symfony\\Component\\Mime\\Email), Object(Symfony\\Component\\Mailer\\DelayedEnvelope))\n#6 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(332): Illuminate\\Mail\\Mailer->sendSymfonyMessage(Object(Symfony\\Component\\Mime\\Email))\n#7 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\Channels\\MailChannel.php(67): Illuminate\\Mail\\Mailer->send(Object(Closure), Array, Object(Closure))\n#8 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\NotificationSender.php(148): Illuminate\\Notifications\\Channels\\MailChannel->send(Object(App\\Models\\User), Object(App\\Notifications\\LoginInfoNotification))\n#9 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\NotificationSender.php(106): Illuminate\\Notifications\\NotificationSender->sendToNotifiable(Object(App\\Models\\User), \'ff640b85-951f-4...\', Object(App\\Notifications\\LoginInfoNotification), \'mail\')\n#10 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Support\\Traits\\Localizable.php(19): Illuminate\\Notifications\\NotificationSender->Illuminate\\Notifications\\{closure}()\n#11 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\NotificationSender.php(101): Illuminate\\Notifications\\NotificationSender->withLocale(NULL, Object(Closure))\n#12 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\ChannelManager.php(54): Illuminate\\Notifications\\NotificationSender->sendNow(Object(Illuminate\\Database\\Eloquent\\Collection), Object(App\\Notifications\\LoginInfoNotification), Array)\n#13 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\SendQueuedNotifications.php(119): Illuminate\\Notifications\\ChannelManager->sendNow(Object(Illuminate\\Database\\Eloquent\\Collection), Object(App\\Notifications\\LoginInfoNotification), Array)\n#14 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Notifications\\SendQueuedNotifications->handle(Object(Illuminate\\Notifications\\ChannelManager))\n#15 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#16 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(95): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#17 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#18 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(696): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#19 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(126): Illuminate\\Container\\Container->call(Array)\n#20 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}(Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#21 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#22 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#23 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow(Object(Illuminate\\Notifications\\SendQueuedNotifications), false)\n#24 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}(Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#25 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#26 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#27 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#28 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Array)\n#29 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#30 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(392): Illuminate\\Queue\\Worker->process(\'database\', Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(Illuminate\\Queue\\WorkerOptions))\n#31 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(178): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), \'database\', Object(Illuminate\\Queue\\WorkerOptions))\n#32 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon(\'database\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#33 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'database\', \'default\')\n#34 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#35 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#36 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(95): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#37 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#38 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(696): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#39 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(213): Illuminate\\Container\\Container->call(Array)\n#40 D:\\Freelance-project\\Speed60\\vendor\\symfony\\console\\Command\\Command.php(279): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#41 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(182): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#42 D:\\Freelance-project\\Speed60\\vendor\\symfony\\console\\Application.php(1094): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#43 D:\\Freelance-project\\Speed60\\vendor\\symfony\\console\\Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#44 D:\\Freelance-project\\Speed60\\vendor\\symfony\\console\\Application.php(193): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#45 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(198): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#46 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#47 D:\\Freelance-project\\Speed60\\artisan(13): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#48 {main}', '2025-09-22 04:02:06'),
	(2, '7efa3e69-7f0d-4fae-ace5-3f3c509faa0a', 'database', 'default', '{"uuid":"7efa3e69-7f0d-4fae-ace5-3f3c509faa0a","displayName":"App\\\\Notifications\\\\LoginInfoNotification","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\\\Notifications\\\\SendQueuedNotifications","command":"O:48:\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\":3:{s:11:\\"notifiables\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:15:\\"App\\\\Models\\\\User\\";s:2:\\"id\\";a:1:{i:0;i:6;}s:9:\\"relations\\";a:0:{}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:12:\\"notification\\";O:39:\\"App\\\\Notifications\\\\LoginInfoNotification\\":4:{s:2:\\"ip\\";s:9:\\"127.0.0.1\\";s:5:\\"agent\\";s:7:\\"Symfony\\";s:4:\\"when\\";s:19:\\"2025-09-26 14:29:41\\";s:2:\\"id\\";s:36:\\"c654e696-c44f-49ff-9b80-fb67a923ec2d\\";}s:8:\\"channels\\";a:1:{i:0;s:4:\\"mail\\";}}"}}', 'Symfony\\Component\\Mailer\\Exception\\UnexpectedResponseException: Expected response code "354" but got code "550", with message "550 5.7.0 Too many emails per second. Please upgrade your plan https://mailtrap.io/billing/plans/testing". in D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\SmtpTransport.php:342\nStack trace:\n#0 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\SmtpTransport.php(198): Symfony\\Component\\Mailer\\Transport\\Smtp\\SmtpTransport->assertResponseCode(\'550 5.7.0 Too m...\', Array)\n#1 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\EsmtpTransport.php(134): Symfony\\Component\\Mailer\\Transport\\Smtp\\SmtpTransport->executeCommand(\'DATA\\r\\n\', Array)\n#2 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\SmtpTransport.php(220): Symfony\\Component\\Mailer\\Transport\\Smtp\\EsmtpTransport->executeCommand(\'DATA\\r\\n\', Array)\n#3 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\AbstractTransport.php(69): Symfony\\Component\\Mailer\\Transport\\Smtp\\SmtpTransport->doSend(Object(Symfony\\Component\\Mailer\\SentMessage))\n#4 D:\\Freelance-project\\Speed60\\vendor\\symfony\\mailer\\Transport\\Smtp\\SmtpTransport.php(138): Symfony\\Component\\Mailer\\Transport\\AbstractTransport->send(Object(Symfony\\Component\\Mime\\Email), Object(Symfony\\Component\\Mailer\\DelayedEnvelope))\n#5 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(585): Symfony\\Component\\Mailer\\Transport\\Smtp\\SmtpTransport->send(Object(Symfony\\Component\\Mime\\Email), Object(Symfony\\Component\\Mailer\\DelayedEnvelope))\n#6 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(332): Illuminate\\Mail\\Mailer->sendSymfonyMessage(Object(Symfony\\Component\\Mime\\Email))\n#7 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\Channels\\MailChannel.php(67): Illuminate\\Mail\\Mailer->send(Object(Closure), Array, Object(Closure))\n#8 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\NotificationSender.php(148): Illuminate\\Notifications\\Channels\\MailChannel->send(Object(App\\Models\\User), Object(App\\Notifications\\LoginInfoNotification))\n#9 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\NotificationSender.php(106): Illuminate\\Notifications\\NotificationSender->sendToNotifiable(Object(App\\Models\\User), \'1800839b-6a54-4...\', Object(App\\Notifications\\LoginInfoNotification), \'mail\')\n#10 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Support\\Traits\\Localizable.php(19): Illuminate\\Notifications\\NotificationSender->Illuminate\\Notifications\\{closure}()\n#11 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\NotificationSender.php(101): Illuminate\\Notifications\\NotificationSender->withLocale(NULL, Object(Closure))\n#12 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\ChannelManager.php(54): Illuminate\\Notifications\\NotificationSender->sendNow(Object(Illuminate\\Database\\Eloquent\\Collection), Object(App\\Notifications\\LoginInfoNotification), Array)\n#13 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Notifications\\SendQueuedNotifications.php(119): Illuminate\\Notifications\\ChannelManager->sendNow(Object(Illuminate\\Database\\Eloquent\\Collection), Object(App\\Notifications\\LoginInfoNotification), Array)\n#14 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Notifications\\SendQueuedNotifications->handle(Object(Illuminate\\Notifications\\ChannelManager))\n#15 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#16 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(95): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#17 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#18 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(696): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#19 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(126): Illuminate\\Container\\Container->call(Array)\n#20 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(170): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}(Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#21 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#22 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(130): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#23 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(126): Illuminate\\Bus\\Dispatcher->dispatchNow(Object(Illuminate\\Notifications\\SendQueuedNotifications), false)\n#24 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(170): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}(Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#25 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(127): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#26 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(121): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#27 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(69): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(Illuminate\\Notifications\\SendQueuedNotifications))\n#28 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Array)\n#29 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(442): Illuminate\\Queue\\Jobs\\Job->fire()\n#30 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(392): Illuminate\\Queue\\Worker->process(\'database\', Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(Illuminate\\Queue\\WorkerOptions))\n#31 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(178): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), \'database\', Object(Illuminate\\Queue\\WorkerOptions))\n#32 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(149): Illuminate\\Queue\\Worker->daemon(\'database\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#33 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(132): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'database\', \'default\')\n#34 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#35 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#36 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(95): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#37 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#38 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(696): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#39 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(213): Illuminate\\Container\\Container->call(Array)\n#40 D:\\Freelance-project\\Speed60\\vendor\\symfony\\console\\Command\\Command.php(279): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#41 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(182): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#42 D:\\Freelance-project\\Speed60\\vendor\\symfony\\console\\Application.php(1094): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#43 D:\\Freelance-project\\Speed60\\vendor\\symfony\\console\\Application.php(342): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#44 D:\\Freelance-project\\Speed60\\vendor\\symfony\\console\\Application.php(193): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#45 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(198): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#46 D:\\Freelance-project\\Speed60\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#47 D:\\Freelance-project\\Speed60\\artisan(13): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#48 {main}', '2025-09-26 07:29:47');

-- Dumping structure for table speed60.jobs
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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.jobs: ~6 rows (approximately)
DELETE FROM `jobs`;
INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
	(20, 'default', '{"uuid":"3488df36-535b-4940-97f1-b20678065720","displayName":"App\\\\Listeners\\\\SendLoginInfoEmail","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\\\Events\\\\CallQueuedListener","command":"O:36:\\"Illuminate\\\\Events\\\\CallQueuedListener\\":20:{s:5:\\"class\\";s:32:\\"App\\\\Listeners\\\\SendLoginInfoEmail\\";s:6:\\"method\\";s:6:\\"handle\\";s:4:\\"data\\";a:1:{i:0;O:28:\\"Illuminate\\\\Auth\\\\Events\\\\Login\\":3:{s:5:\\"guard\\";s:3:\\"web\\";s:4:\\"user\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:15:\\"App\\\\Models\\\\User\\";s:2:\\"id\\";i:5;s:9:\\"relations\\";a:0:{}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:8:\\"remember\\";b:0;}}s:5:\\"tries\\";N;s:13:\\"maxExceptions\\";N;s:7:\\"backoff\\";N;s:10:\\"retryUntil\\";N;s:7:\\"timeout\\";N;s:13:\\"failOnTimeout\\";b:0;s:17:\\"shouldBeEncrypted\\";b:0;s:3:\\"job\\";N;s:10:\\"connection\\";N;s:5:\\"queue\\";N;s:5:\\"delay\\";N;s:11:\\"afterCommit\\";N;s:10:\\"middleware\\";a:0:{}s:7:\\"chained\\";a:0:{}s:15:\\"chainConnection\\";N;s:10:\\"chainQueue\\";N;s:19:\\"chainCatchCallbacks\\";N;}"}}', 0, NULL, 1759027337, 1759027337),
	(21, 'default', '{"uuid":"23a74238-8d04-4f21-8cdb-5ba6bd69fa82","displayName":"App\\\\Notifications\\\\LoginInfoNotification","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\\\Notifications\\\\SendQueuedNotifications","command":"O:48:\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\":3:{s:11:\\"notifiables\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:15:\\"App\\\\Models\\\\User\\";s:2:\\"id\\";a:1:{i:0;i:5;}s:9:\\"relations\\";a:0:{}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:12:\\"notification\\";O:39:\\"App\\\\Notifications\\\\LoginInfoNotification\\":4:{s:2:\\"ip\\";s:9:\\"127.0.0.1\\";s:5:\\"agent\\";s:111:\\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/140.0.0.0 Safari\\/537.36\\";s:4:\\"when\\";s:19:\\"2025-09-28 02:42:18\\";s:2:\\"id\\";s:36:\\"b3b6c574-1ae6-4911-9281-0bfeb44a4319\\";}s:8:\\"channels\\";a:1:{i:0;s:4:\\"mail\\";}}"}}', 0, NULL, 1759027339, 1759027339),
	(22, 'default', '{"uuid":"3f331fe1-519b-461e-92e2-e315bcef2e7c","displayName":"App\\\\Listeners\\\\SendLoginInfoEmail","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\\\Events\\\\CallQueuedListener","command":"O:36:\\"Illuminate\\\\Events\\\\CallQueuedListener\\":20:{s:5:\\"class\\";s:32:\\"App\\\\Listeners\\\\SendLoginInfoEmail\\";s:6:\\"method\\";s:6:\\"handle\\";s:4:\\"data\\";a:1:{i:0;O:28:\\"Illuminate\\\\Auth\\\\Events\\\\Login\\":3:{s:5:\\"guard\\";s:3:\\"web\\";s:4:\\"user\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:15:\\"App\\\\Models\\\\User\\";s:2:\\"id\\";i:1;s:9:\\"relations\\";a:0:{}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:8:\\"remember\\";b:0;}}s:5:\\"tries\\";N;s:13:\\"maxExceptions\\";N;s:7:\\"backoff\\";N;s:10:\\"retryUntil\\";N;s:7:\\"timeout\\";N;s:13:\\"failOnTimeout\\";b:0;s:17:\\"shouldBeEncrypted\\";b:0;s:3:\\"job\\";N;s:10:\\"connection\\";N;s:5:\\"queue\\";N;s:5:\\"delay\\";N;s:11:\\"afterCommit\\";N;s:10:\\"middleware\\";a:0:{}s:7:\\"chained\\";a:0:{}s:15:\\"chainConnection\\";N;s:10:\\"chainQueue\\";N;s:19:\\"chainCatchCallbacks\\";N;}"}}', 0, NULL, 1759032490, 1759032490),
	(23, 'default', '{"uuid":"ffb80cef-2dc5-4f14-b37e-1563921c3209","displayName":"App\\\\Notifications\\\\LoginInfoNotification","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\\\Notifications\\\\SendQueuedNotifications","command":"O:48:\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\":3:{s:11:\\"notifiables\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:15:\\"App\\\\Models\\\\User\\";s:2:\\"id\\";a:1:{i:0;i:1;}s:9:\\"relations\\";a:0:{}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:12:\\"notification\\";O:39:\\"App\\\\Notifications\\\\LoginInfoNotification\\":4:{s:2:\\"ip\\";s:9:\\"127.0.0.1\\";s:5:\\"agent\\";s:111:\\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/140.0.0.0 Safari\\/537.36\\";s:4:\\"when\\";s:19:\\"2025-09-28 04:08:10\\";s:2:\\"id\\";s:36:\\"4a573215-eb5d-443e-975c-5da720959400\\";}s:8:\\"channels\\";a:1:{i:0;s:4:\\"mail\\";}}"}}', 0, NULL, 1759032490, 1759032490),
	(24, 'default', '{"uuid":"0b187e56-6f6c-40a9-bb87-cef18ef6fe28","displayName":"App\\\\Listeners\\\\SendLoginInfoEmail","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\\\Events\\\\CallQueuedListener","command":"O:36:\\"Illuminate\\\\Events\\\\CallQueuedListener\\":20:{s:5:\\"class\\";s:32:\\"App\\\\Listeners\\\\SendLoginInfoEmail\\";s:6:\\"method\\";s:6:\\"handle\\";s:4:\\"data\\";a:1:{i:0;O:28:\\"Illuminate\\\\Auth\\\\Events\\\\Login\\":3:{s:5:\\"guard\\";s:3:\\"web\\";s:4:\\"user\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:15:\\"App\\\\Models\\\\User\\";s:2:\\"id\\";i:5;s:9:\\"relations\\";a:0:{}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:8:\\"remember\\";b:0;}}s:5:\\"tries\\";N;s:13:\\"maxExceptions\\";N;s:7:\\"backoff\\";N;s:10:\\"retryUntil\\";N;s:7:\\"timeout\\";N;s:13:\\"failOnTimeout\\";b:0;s:17:\\"shouldBeEncrypted\\";b:0;s:3:\\"job\\";N;s:10:\\"connection\\";N;s:5:\\"queue\\";N;s:5:\\"delay\\";N;s:11:\\"afterCommit\\";N;s:10:\\"middleware\\";a:0:{}s:7:\\"chained\\";a:0:{}s:15:\\"chainConnection\\";N;s:10:\\"chainQueue\\";N;s:19:\\"chainCatchCallbacks\\";N;}"}}', 0, NULL, 1759038896, 1759038896),
	(25, 'default', '{"uuid":"610efc14-1a7d-4bb9-b521-ce82284ca6e9","displayName":"App\\\\Notifications\\\\LoginInfoNotification","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\\\Notifications\\\\SendQueuedNotifications","command":"O:48:\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\":3:{s:11:\\"notifiables\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:15:\\"App\\\\Models\\\\User\\";s:2:\\"id\\";a:1:{i:0;i:5;}s:9:\\"relations\\";a:0:{}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:12:\\"notification\\";O:39:\\"App\\\\Notifications\\\\LoginInfoNotification\\":4:{s:2:\\"ip\\";s:9:\\"127.0.0.1\\";s:5:\\"agent\\";s:111:\\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/140.0.0.0 Safari\\/537.36\\";s:4:\\"when\\";s:19:\\"2025-09-28 05:54:56\\";s:2:\\"id\\";s:36:\\"6b2cd03c-ab7c-4595-9e55-ee179b1b3573\\";}s:8:\\"channels\\";a:1:{i:0;s:4:\\"mail\\";}}"}}', 0, NULL, 1759038896, 1759038896);

-- Dumping structure for table speed60.job_batches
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

-- Dumping data for table speed60.job_batches: ~0 rows (approximately)
DELETE FROM `job_batches`;

-- Dumping structure for view speed60.list_product_details
-- Creating temporary table to overcome VIEW dependency errors
CREATE TABLE `list_product_details` (
	`product_id` BIGINT UNSIGNED NOT NULL,
	`name` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`description` TEXT NULL COLLATE 'utf8mb4_unicode_ci',
	`condition` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`product_type` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`variant_id` BIGINT UNSIGNED NOT NULL,
	`color` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`base_price` DOUBLE NOT NULL,
	`purchase_unit` ENUM('set','pcs') NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`unit_per_set` INT NULL COMMENT 'units of the product that can be bought per set, null if purchase_unit is set to pcs',
	`main_image` VARCHAR(1) NULL COLLATE 'utf8mb4_unicode_ci',
	`reviews_count` BIGINT NOT NULL,
	`reviews_avg_rating` DECIMAL(14,4) NULL
) ENGINE=MyISAM;

-- Dumping structure for table speed60.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.migrations: ~38 rows (approximately)
DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_02_14_170347_update_users_table_add_auth_fields', 1),
	(5, '2025_02_15_015357_create_role_table', 1),
	(6, '2025_02_15_015458_add_relation_usert_to_role', 1),
	(7, '2025_02_15_051213_update_user_table', 1),
	(8, '2025_02_15_083425_alter_few_user_table', 1),
	(9, '2025_03_27_034632_create_product_type_table', 1),
	(10, '2025_03_27_034643_create_product_table', 1),
	(11, '2025_03_27_034713_create_product_images_table', 1),
	(12, '2025_03_27_034724_create_reviews_table', 1),
	(13, '2025_03_27_042510_create_carts_table', 1),
	(14, '2025_04_16_021522_alter_table_user_add_profile_image', 1),
	(15, '2025_05_11_234750_create_vouchers_table', 1),
	(16, '2025_05_19_022547_remove_stock_and_price_from_products_table', 2),
	(17, '2025_05_19_022820_create_product_variants_table', 2),
	(18, '2025_05_19_162257_change_product_id_to_variant_id_in_carts_table', 2),
	(19, '2025_05_20_024210_create_transactions_table', 2),
	(20, '2025_05_20_025213_add_checked_status_to_carts_table', 2),
	(21, '2025_05_20_025340_create_transaction_details_table', 2),
	(22, '2025_06_09_135425_alter_table_transactions_add_promo_id', 3),
	(23, '2025_06_09_140419_alter_table_reviews_add_transaction_detail_id', 3),
	(24, '2025_06_09_144019_alter_table_transaction_details_add_product_id', 4),
	(25, '2025_06_09_144710_create_product_detail_views', 5),
	(26, '2025_06_10_023450_create_motor_category_table', 6),
	(27, '2025_06_10_025157_create_motor_category_product_table', 6),
	(28, '2025_06_11_020554_alter_table_motor_category_add_code_field', 7),
	(29, '2025_06_11_025642_alter_table_products_add_material_enum_field', 8),
	(32, '2025_06_11_154242_create_transaction_address_table', 9),
	(33, '2025_06_11_155223_alter_table_transaction_add_price_detail', 9),
	(34, '2025_06_11_181513_create_transaction_information_steps_table', 10),
	(35, '2025_06_14_031726_alter_table_transactions_add_proceed_at_field', 10),
	(36, '2025_06_25_141322_alter_table_product_images_add_color_code', 11),
	(37, '2025_06_25_142553_alter_table_product_variants_modify_column_color_code', 12),
	(39, '2025_06_30_113306_alter_vouchers_table_add_voucher_type', 13),
	(40, '2025_06_30_123409_create_user_vouchers_table', 14),
	(42, '2025_06_30_125137_create_signup_voucher_info_table', 15),
	(43, '2025_06_30_133248_alter_table_signup_voucher_info_table', 16),
	(45, '2025_07_07_094827_alter_table_user_add_last_name_field', 17),
	(46, '2025_07_07_115648_alter_table_product_details_add_has_reviewed_field', 18),
	(47, '2025_07_07_133125_create_review_images_table', 19),
	(48, '2025_07_27_075126_create_sub_product_type_table', 20),
	(49, '2025_07_27_075226_alter_table_products_add_sub_product_type_id', 20),
	(50, '2025_09_18_034852_create_order_table', 21),
	(51, '2025_09_18_121621_alter_table_orders_add_relation_to_transactions', 22),
	(52, '2025_09_19_085219_create_address_user_table', 23),
	(53, '2025_09_20_075136_alter_table_address_users_add_district', 24),
	(54, '2025_09_22_101235_alter_table_orders_add_ext_id', 25),
	(55, '2025_09_22_110704_add_paid_notified_at_to_orders_table', 26);

-- Dumping structure for table speed60.motor_category
CREATE TABLE IF NOT EXISTS `motor_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.motor_category: ~20 rows (approximately)
DELETE FROM `motor_category`;
INSERT INTO `motor_category` (`id`, `name`, `code`, `created_at`, `updated_at`) VALUES
	(21, 'NMAX', 'nmax', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(22, 'AEROX', 'aerox', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(23, 'MIO M3', 'mio-m3', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(24, 'LEXI', 'lexi', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(25, 'XMAX', 'xmax', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(26, 'VARIO 125', 'vario-125', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(27, 'VARIO 160', 'vario-160', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(28, 'BEAT', 'beat', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(29, 'SCOOPY', 'scoopy', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(30, 'PCX 160', 'pcx-160', '2025-06-10 19:10:57', '2025-06-10 19:10:57'),
	(31, 'ADV 160', 'adv-160', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(32, 'CB150R', 'cb150r', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(33, 'CBR150R', 'cbr150r', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(34, 'CBR250RR', 'cbr250rr', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(35, 'MT-15', 'mt-15', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(36, 'R15', 'r15', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(37, 'GSX-R150', 'gsx-r150', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(38, 'SATRIA FU', 'satria-fu', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(39, 'KLX 150', 'klx-150', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(40, 'W175', 'w175', '2025-06-10 19:10:58', '2025-06-10 19:10:58'),
	(41, 'RX KING', 'rx-king', NULL, NULL);

-- Dumping structure for table speed60.motor_category_product
CREATE TABLE IF NOT EXISTS `motor_category_product` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `motor_category_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `motor_category_product_product_id_foreign` (`product_id`),
  KEY `motor_category_product_motor_category_id_foreign` (`motor_category_id`),
  CONSTRAINT `motor_category_product_motor_category_id_foreign` FOREIGN KEY (`motor_category_id`) REFERENCES `motor_category` (`id`) ON DELETE CASCADE,
  CONSTRAINT `motor_category_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.motor_category_product: ~6 rows (approximately)
DELETE FROM `motor_category_product`;
INSERT INTO `motor_category_product` (`id`, `product_id`, `motor_category_id`, `created_at`, `updated_at`) VALUES
	(32, 38, 21, NULL, NULL),
	(33, 38, 22, NULL, NULL),
	(34, 39, 21, NULL, NULL),
	(35, 39, 23, NULL, NULL),
	(36, 39, 22, NULL, NULL),
	(37, 39, 24, NULL, NULL);

-- Dumping structure for table speed60.orders
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint NOT NULL,
  `currency` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IDR',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `transaction_id` bigint unsigned DEFAULT NULL,
  `xendit_invoice_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `xendit_invoice_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `paid_notified_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_xendit_invoice_id_index` (`xendit_invoice_id`),
  KEY `orders_transaction_id_foreign` (`transaction_id`),
  KEY `orders_external_id_index` (`external_id`),
  KEY `orders_paid_notified_at_index` (`paid_notified_at`),
  CONSTRAINT `orders_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.orders: ~17 rows (approximately)
DELETE FROM `orders`;
INSERT INTO `orders` (`id`, `customer_name`, `customer_email`, `amount`, `currency`, `status`, `transaction_id`, `xendit_invoice_id`, `external_id`, `xendit_invoice_url`, `created_at`, `updated_at`, `paid_notified_at`) VALUES
	(1, 'Haru Kazumoto', 'haru@gmail.com', 96426, 'IDR', 'PENDING', NULL, '68cb95d19ece35127c38a80a', NULL, 'https://checkout-staging.xendit.co/web/68cb95d19ece35127c38a80a', '2025-09-17 22:17:06', '2025-09-17 22:17:06', NULL),
	(2, 'Haru Kazumoto', 'haru@gmail.com', 96426, 'IDR', 'PENDING', 27, '68cb962ff18a8399d7d35e2e', NULL, 'https://checkout-staging.xendit.co/web/68cb962ff18a8399d7d35e2e', '2025-09-17 22:18:40', '2025-09-17 22:18:40', NULL),
	(3, 'Haru Kazumoto', 'haru@gmail.com', 201893, 'IDR', 'PENDING', 28, '68cb98aaf18a8399d7d360db', NULL, 'https://checkout-staging.xendit.co/web/68cb98aaf18a8399d7d360db', '2025-09-17 22:29:15', '2025-09-17 22:29:15', NULL),
	(4, 'Haru Kazumoto', 'haru@gmail.com', 66376, 'IDR', 'PENDING', 29, '68cb9da89ece35127c38b07e', NULL, 'https://checkout-staging.xendit.co/web/68cb9da89ece35127c38b07e', '2025-09-17 22:50:34', '2025-09-17 22:50:34', NULL),
	(5, 'Haru Kazumoto', 'haru@gmail.com', 69190, 'IDR', 'PENDING', 30, '68cbfb95f18a8399d7d3dcc0', NULL, 'https://checkout-staging.xendit.co/web/68cbfb95f18a8399d7d3dcc0', '2025-09-18 05:31:18', '2025-09-18 05:31:18', NULL),
	(6, 'Haru Kazumoto', 'haru@gmail.com', 56547, 'IDR', 'PENDING', 31, '68cc00299ece35127c3930fb', NULL, 'https://checkout-staging.xendit.co/web/68cc00299ece35127c3930fb', '2025-09-18 05:50:51', '2025-09-18 05:50:51', NULL),
	(7, 'Haru Kazumoto', 'haru@gmail.com', 94245, 'IDR', 'PENDING', 32, '68cc01cb9ece35127c393307', NULL, 'https://checkout-staging.xendit.co/web/68cc01cb9ece35127c393307', '2025-09-18 05:57:49', '2025-09-18 05:57:49', NULL),
	(8, 'Haru', 'haru@gmail.com', 270374, 'IDR', 'PENDING', 35, '68cd2f689ece35127c3a8da1', NULL, 'https://checkout-staging.xendit.co/web/68cd2f689ece35127c3a8da1', '2025-09-19 03:24:45', '2025-09-19 03:24:45', NULL),
	(9, 'Ziaurrahman', 'haru@gmail.com', 67854, 'IDR', 'PENDING', 40, '68ce7cc69ece35127c3bcfc9', NULL, 'https://checkout-staging.xendit.co/web/68ce7cc69ece35127c3bcfc9', '2025-09-20 03:07:06', '2025-09-20 03:07:06', NULL),
	(10, 'Ziaurrahman', 'haru@gmail.com', 298277, 'IDR', 'PENDING', 42, '68d11d148df011ee543beaef', NULL, 'https://checkout-staging.xendit.co/web/68d11d148df011ee543beaef', '2025-09-22 02:55:36', '2025-09-22 02:55:36', NULL),
	(11, 'Ziaurrahman', 'haru@gmail.com', 298277, 'IDR', 'PENDING', 43, '68d11ed98df011ee543bed5d', NULL, 'https://checkout-staging.xendit.co/web/68d11ed98df011ee543bed5d', '2025-09-22 03:03:07', '2025-09-22 03:03:07', NULL),
	(12, 'Ziaurrahman', 'haru@gmail.com', 298277, 'IDR', 'COMPLETED', 44, '68d121f1e440bb8862b1d0f7', 'TRX0000000018', 'https://checkout-staging.xendit.co/web/68d121f1e440bb8862b1d0f7', '2025-09-22 03:16:19', '2025-09-22 03:31:54', NULL),
	(13, 'Ziaurrahman', 'haru@gmail.com', 513734, 'IDR', 'COMPLETED', 45, '68d122568df011ee543bf222', 'TRX0000000019', 'https://checkout-staging.xendit.co/web/68d122568df011ee543bf222', '2025-09-22 03:18:00', '2025-09-22 03:33:53', NULL),
	(14, 'Ziaurrahman', 'haru@gmail.com', 276605, 'IDR', 'COMPLETED', 46, '68d122cd8df011ee543bf2b4', 'TRX0000000020', 'https://checkout-staging.xendit.co/web/68d122cd8df011ee543bf2b4', '2025-09-22 03:20:02', '2025-09-22 03:35:53', NULL),
	(15, 'Ziaurrahman', 'haru@gmail.com', 247561, 'IDR', 'COMPLETED', 47, '68d12333e440bb8862b1d256', 'TRX0000000021', 'https://checkout-staging.xendit.co/web/68d12333e440bb8862b1d256', '2025-09-22 03:21:42', '2025-09-22 03:21:50', NULL),
	(16, 'Ziaurrahman', 'haru@gmail.com', 720678, 'IDR', 'COMPLETED', 48, '68d12e4be440bb8862b1ddef', 'TRX0000000022', 'https://checkout-staging.xendit.co/web/68d12e4be440bb8862b1ddef', '2025-09-22 04:09:01', '2025-09-22 04:09:10', '2025-09-22 04:09:10'),
	(17, 'Ziaurrahman', 'haru@gmail.com', 313312, 'IDR', 'COMPLETED', 49, '68d1319de440bb8862b1e12c', 'TRX0000000023', 'https://checkout-staging.xendit.co/web/68d1319de440bb8862b1e12c', '2025-09-22 04:23:11', '2025-09-22 04:23:26', '2025-09-22 04:23:26'),
	(18, 'Ziaurrahman', 'haru@gmail.com', 313312, 'IDR', 'PENDING', 49, '68d131a48df011ee543c0189', 'TRX0000000023', 'https://checkout-staging.xendit.co/web/68d131a48df011ee543c0189', '2025-09-22 04:23:19', '2025-09-22 04:23:19', NULL),
	(19, 'Budi', 'budi_santoso@gmaill.com', 365807, 'IDR', 'PENDING', 51, '68d6a41aebedfc79f5ddee6f', 'TRX0000000025', 'https://checkout-staging.xendit.co/web/68d6a41aebedfc79f5ddee6f', '2025-09-26 07:33:01', '2025-09-26 07:33:01', NULL);

-- Dumping structure for table speed60.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.password_reset_tokens: ~0 rows (approximately)
DELETE FROM `password_reset_tokens`;

-- Dumping structure for table speed60.products
CREATE TABLE IF NOT EXISTS `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `condition` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `material` enum('TITANIUM','STAINLESS','OTHER') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  `product_type_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sub_product_type_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_created_by_foreign` (`created_by`),
  KEY `products_product_type_id_foreign` (`product_type_id`),
  KEY `products_sub_product_type_id_foreign` (`sub_product_type_id`),
  CONSTRAINT `products_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `products_product_type_id_foreign` FOREIGN KEY (`product_type_id`) REFERENCES `product_types` (`id`) ON DELETE CASCADE,
  CONSTRAINT `products_sub_product_type_id_foreign` FOREIGN KEY (`sub_product_type_id`) REFERENCES `sub_product_type` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.products: ~9 rows (approximately)
DELETE FROM `products`;
INSERT INTO `products` (`id`, `name`, `description`, `condition`, `material`, `created_by`, `product_type_id`, `created_at`, `updated_at`, `sub_product_type_id`) VALUES
	(27, 'AS RODA', '<p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Brand : King Nut Thailand 🇹🇭 </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚨Product : Titan M 6 x 20 Drat 10 x 20 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🔩 Type : P1 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚦Color : Artemis, Iris, Triton, Helios, Venus, Zeus </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🎲 Quantity : 1 pc </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🛠 MAU DETAILING BAUT ? </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Solusinya ! </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Supplier Baut Probolt terlengkap di E-commerce. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Made in Thailand. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Reputasi 4.9 / 5.0 ( Dari 150.000++ review ). </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Stainless Produk Grade 304. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Titanium Produk Grade 5. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">NOTE PENTING HARAP DIBACA : </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Produk yang dijual adalah sesuai standar ukuran baut. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Set Produk Motor yang dijual sudah disesuaikan dengan part original motor. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Area motor yang sudah diganti aksesoris / berbeda dari foto produk bisa ditanyakan dulu ke Admin Speed60, karena jika produk tidak bisa dipasang bukan menjadi tanggung jawab kami. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Foto dari warna Baut Titanium telah kami usahakan semirip mungkin dengan warna asli. Warna baut Titanium sangat berpengaruh dengan pencahayaan, sehingga akan sedikit berbeda jika dilihat dengan cahaya redup. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Tidak menerima komplain atau retur karena kami telah mengirimkan produk sesuai pesanan. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Order produk berarti setuju dengan ketentuan diatas dari Speed60. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Happy Shopping! Jika ada pertanyaan, silahkan langsung tanyakan ke kami. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Terimakasih! :)</span></p>', 'new', 'STAINLESS', 1, 3, '2025-06-17 06:52:26', '2025-06-17 06:52:26', NULL),
	(28, 'BAUT DRAT 8', '<p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Brand : King Nut Thailand 🇹🇭 </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚨Product : Titan M 6 x 20 Drat 10 x 20 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🔩 Type : P1 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚦Color : Artemis, Iris, Triton, Helios, Venus, Zeus </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🎲 Quantity : 1 pc </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🛠 MAU DETAILING BAUT ? </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Solusinya ! </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Supplier Baut Probolt terlengkap di E-commerce. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Made in Thailand. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Reputasi 4.9 / 5.0 ( Dari 150.000++ review ). </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Stainless Produk Grade 304. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Titanium Produk Grade 5. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">NOTE PENTING HARAP DIBACA : </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Produk yang dijual adalah sesuai standar ukuran baut. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Set Produk Motor yang dijual sudah disesuaikan dengan part original motor. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Area motor yang sudah diganti aksesoris / berbeda dari foto produk bisa ditanyakan dulu ke Admin Speed60, karena jika produk tidak bisa dipasang bukan menjadi tanggung jawab kami. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Foto dari warna Baut Titanium telah kami usahakan semirip mungkin dengan warna asli. Warna baut Titanium sangat berpengaruh dengan pencahayaan, sehingga akan sedikit berbeda jika dilihat dengan cahaya redup. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Tidak menerima komplain atau retur karena kami telah mengirimkan produk sesuai pesanan. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Order produk berarti setuju dengan ketentuan diatas dari Speed60. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Happy Shopping! Jika ada pertanyaan, silahkan langsung tanyakan ke kami. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Terimakasih! :)</span></p>', 'new', 'TITANIUM', 1, 1, '2025-06-17 06:52:26', '2025-06-17 06:52:26', NULL),
	(29, 'BAUT DRAT 10', '<p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Brand : King Nut Thailand 🇹🇭 </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚨Product : Titan M 6 x 20 Drat 10 x 20 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🔩 Type : P1 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚦Color : Artemis, Iris, Triton, Helios, Venus, Zeus </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🎲 Quantity : 1 pc </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🛠 MAU DETAILING BAUT ? </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Solusinya ! </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Supplier Baut Probolt terlengkap di E-commerce. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Made in Thailand. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Reputasi 4.9 / 5.0 ( Dari 150.000++ review ). </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Stainless Produk Grade 304. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Titanium Produk Grade 5. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">NOTE PENTING HARAP DIBACA : </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Produk yang dijual adalah sesuai standar ukuran baut. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Set Produk Motor yang dijual sudah disesuaikan dengan part original motor. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Area motor yang sudah diganti aksesoris / berbeda dari foto produk bisa ditanyakan dulu ke Admin Speed60, karena jika produk tidak bisa dipasang bukan menjadi tanggung jawab kami. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Foto dari warna Baut Titanium telah kami usahakan semirip mungkin dengan warna asli. Warna baut Titanium sangat berpengaruh dengan pencahayaan, sehingga akan sedikit berbeda jika dilihat dengan cahaya redup. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Tidak menerima komplain atau retur karena kami telah mengirimkan produk sesuai pesanan. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Order produk berarti setuju dengan ketentuan diatas dari Speed60. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Happy Shopping! Jika ada pertanyaan, silahkan langsung tanyakan ke kami. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Terimakasih! :)</span></p>', 'new', 'TITANIUM', 1, 1, '2025-06-17 06:52:26', '2025-06-17 06:52:26', NULL),
	(30, 'BAUT DRAT 14', '<p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Brand : King Nut Thailand 🇹🇭 </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚨Product : Titan M 6 x 20 Drat 10 x 20 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🔩 Type : P1 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚦Color : Artemis, Iris, Triton, Helios, Venus, Zeus </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🎲 Quantity : 1 pc </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🛠 MAU DETAILING BAUT ? </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Solusinya ! </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Supplier Baut Probolt terlengkap di E-commerce. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Made in Thailand. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Reputasi 4.9 / 5.0 ( Dari 150.000++ review ). </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Stainless Produk Grade 304. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Titanium Produk Grade 5. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">NOTE PENTING HARAP DIBACA : </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Produk yang dijual adalah sesuai standar ukuran baut. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Set Produk Motor yang dijual sudah disesuaikan dengan part original motor. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Area motor yang sudah diganti aksesoris / berbeda dari foto produk bisa ditanyakan dulu ke Admin Speed60, karena jika produk tidak bisa dipasang bukan menjadi tanggung jawab kami. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Foto dari warna Baut Titanium telah kami usahakan semirip mungkin dengan warna asli. Warna baut Titanium sangat berpengaruh dengan pencahayaan, sehingga akan sedikit berbeda jika dilihat dengan cahaya redup. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Tidak menerima komplain atau retur karena kami telah mengirimkan produk sesuai pesanan. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Order produk berarti setuju dengan ketentuan diatas dari Speed60. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Happy Shopping! Jika ada pertanyaan, silahkan langsung tanyakan ke kami. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Terimakasih! :)</span></p>', 'new', 'TITANIUM', 1, 1, '2025-06-17 06:52:26', '2025-06-17 06:52:26', NULL),
	(31, 'BAUT KALIPER', '<p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Brand : King Nut Thailand 🇹🇭 </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚨Product : Titan M 6 x 20 Drat 10 x 20 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🔩 Type : P1 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚦Color : Artemis, Iris, Triton, Helios, Venus, Zeus </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🎲 Quantity : 1 pc </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🛠 MAU DETAILING BAUT ? </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Solusinya ! </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Supplier Baut Probolt terlengkap di E-commerce. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Made in Thailand. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Reputasi 4.9 / 5.0 ( Dari 150.000++ review ). </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Stainless Produk Grade 304. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Titanium Produk Grade 5. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">NOTE PENTING HARAP DIBACA : </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Produk yang dijual adalah sesuai standar ukuran baut. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Set Produk Motor yang dijual sudah disesuaikan dengan part original motor. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Area motor yang sudah diganti aksesoris / berbeda dari foto produk bisa ditanyakan dulu ke Admin Speed60, karena jika produk tidak bisa dipasang bukan menjadi tanggung jawab kami. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Foto dari warna Baut Titanium telah kami usahakan semirip mungkin dengan warna asli. Warna baut Titanium sangat berpengaruh dengan pencahayaan, sehingga akan sedikit berbeda jika dilihat dengan cahaya redup. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Tidak menerima komplain atau retur karena kami telah mengirimkan produk sesuai pesanan. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Order produk berarti setuju dengan ketentuan diatas dari Speed60. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Happy Shopping! Jika ada pertanyaan, silahkan langsung tanyakan ke kami. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Terimakasih! :)</span></p>', 'new', 'TITANIUM', 1, 1, '2025-06-17 06:52:26', '2025-06-17 06:52:26', NULL),
	(32, 'GARNISH VISOR', '<p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Brand : King Nut Thailand 🇹🇭 </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚨Product : Titan M 6 x 20 Drat 10 x 20 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🔩 Type : P1 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚦Color : Artemis, Iris, Triton, Helios, Venus, Zeus </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🎲 Quantity : 1 pc </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🛠 MAU DETAILING BAUT ? </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Solusinya ! </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Supplier Baut Probolt terlengkap di E-commerce. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Made in Thailand. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Reputasi 4.9 / 5.0 ( Dari 150.000++ review ). </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Stainless Produk Grade 304. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Titanium Produk Grade 5. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">NOTE PENTING HARAP DIBACA : </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Produk yang dijual adalah sesuai standar ukuran baut. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Set Produk Motor yang dijual sudah disesuaikan dengan part original motor. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Area motor yang sudah diganti aksesoris / berbeda dari foto produk bisa ditanyakan dulu ke Admin Speed60, karena jika produk tidak bisa dipasang bukan menjadi tanggung jawab kami. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Foto dari warna Baut Titanium telah kami usahakan semirip mungkin dengan warna asli. Warna baut Titanium sangat berpengaruh dengan pencahayaan, sehingga akan sedikit berbeda jika dilihat dengan cahaya redup. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Tidak menerima komplain atau retur karena kami telah mengirimkan produk sesuai pesanan. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Order produk berarti setuju dengan ketentuan diatas dari Speed60. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Happy Shopping! Jika ada pertanyaan, silahkan langsung tanyakan ke kami. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Terimakasih! :)</span></p>', 'new', 'OTHER', 1, 1, '2025-06-17 06:52:26', '2025-06-17 06:52:26', NULL),
	(33, 'PER STANDAR', '<p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Brand : King Nut Thailand 🇹🇭 </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚨Product : Titan M 6 x 20 Drat 10 x 20 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🔩 Type : P1 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚦Color : Artemis, Iris, Triton, Helios, Venus, Zeus </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🎲 Quantity : 1 pc </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🛠 MAU DETAILING BAUT ? </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Solusinya ! </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Supplier Baut Probolt terlengkap di E-commerce. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Made in Thailand. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Reputasi 4.9 / 5.0 ( Dari 150.000++ review ). </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Stainless Produk Grade 304. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Titanium Produk Grade 5. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">NOTE PENTING HARAP DIBACA : </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Produk yang dijual adalah sesuai standar ukuran baut. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Set Produk Motor yang dijual sudah disesuaikan dengan part original motor. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Area motor yang sudah diganti aksesoris / berbeda dari foto produk bisa ditanyakan dulu ke Admin Speed60, karena jika produk tidak bisa dipasang bukan menjadi tanggung jawab kami. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Foto dari warna Baut Titanium telah kami usahakan semirip mungkin dengan warna asli. Warna baut Titanium sangat berpengaruh dengan pencahayaan, sehingga akan sedikit berbeda jika dilihat dengan cahaya redup. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Tidak menerima komplain atau retur karena kami telah mengirimkan produk sesuai pesanan. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Order produk berarti setuju dengan ketentuan diatas dari Speed60. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Happy Shopping! Jika ada pertanyaan, silahkan langsung tanyakan ke kami. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Terimakasih! :)</span></p>', 'new', 'STAINLESS', 1, 1, '2025-06-17 06:52:26', '2025-06-17 06:52:26', NULL),
	(34, 'KABEL GAS', '<p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Brand : King Nut Thailand 🇹🇭 </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚨Product : Titan M 6 x 20 Drat 10 x 20 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🔩 Type : P1 </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🚦Color : Artemis, Iris, Triton, Helios, Venus, Zeus </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🎲 Quantity : 1 pc </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">🛠 MAU DETAILING BAUT ? </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Solusinya ! </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ SPEED60 Supplier Baut Probolt terlengkap di E-commerce. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Made in Thailand. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Reputasi 4.9 / 5.0 ( Dari 150.000++ review ). </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Stainless Produk Grade 304. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">+ Titanium Produk Grade 5. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">NOTE PENTING HARAP DIBACA : </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Produk yang dijual adalah sesuai standar ukuran baut. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Set Produk Motor yang dijual sudah disesuaikan dengan part original motor. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Area motor yang sudah diganti aksesoris / berbeda dari foto produk bisa ditanyakan dulu ke Admin Speed60, karena jika produk tidak bisa dipasang bukan menjadi tanggung jawab kami. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Foto dari warna Baut Titanium telah kami usahakan semirip mungkin dengan warna asli. Warna baut Titanium sangat berpengaruh dengan pencahayaan, sehingga akan sedikit berbeda jika dilihat dengan cahaya redup. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Tidak menerima komplain atau retur karena kami telah mengirimkan produk sesuai pesanan. </span></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">- Order produk berarti setuju dengan ketentuan diatas dari Speed60. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Happy Shopping! Jika ada pertanyaan, silahkan langsung tanyakan ke kami. </span></p><p><br></p><p><span style="background-color: rgb(255, 255, 255); color: rgba(0, 0, 0, 0.8);">Terimakasih! :)</span></p>', 'new', 'OTHER', 1, 1, '2025-06-17 06:52:26', '2025-06-17 06:52:26', NULL),
	(38, 'test', '<p>asdasdfasdf</p>', 'NEW', 'STAINLESS', 1, 1, '2025-06-25 08:07:29', '2025-06-25 08:07:29', NULL),
	(39, 'test product', '<p>a</p>', 'NEW', 'STAINLESS', 1, 1, '2025-07-27 01:29:44', '2025-07-27 01:32:40', 7);

-- Dumping structure for table speed60.product_images
CREATE TABLE IF NOT EXISTS `product_images` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_main` tinyint(1) NOT NULL DEFAULT '0',
  `product_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_images_product_id_foreign` (`product_id`),
  CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.product_images: ~8 rows (approximately)
DELETE FROM `product_images`;
INSERT INTO `product_images` (`id`, `image_path`, `color_code`, `is_main`, `product_id`, `created_at`, `updated_at`) VALUES
	(30, 'product_images/as_roda.jpg', NULL, 1, 27, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(31, 'product_images/baut_drat_8.jpg', NULL, 1, 28, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(32, 'product_images/baut_drat_10.jpg', NULL, 1, 29, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(33, 'product_images/baut_drat_14.jpg', NULL, 1, 30, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(34, 'product_images/baut_kaliper.jpg', NULL, 1, 31, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(35, 'product_images/garnish_visor.jpg', NULL, 1, 32, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(36, 'product_images/per_standar.jpg', NULL, 1, 33, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(37, 'product_images/throttle_cable.jpg', NULL, 1, 34, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(41, 'product_images/vwSje25WMKjA8nJGOnUfgP8VYJRqP4jltFdXLO6w.jpg', NULL, 1, 38, '2025-06-25 08:07:29', '2025-06-25 08:07:29'),
	(42, 'product_images/SnDrnCD9oeh5HG8KlUA0LubeHyO29I6r2oRbxLYN.jpg', 'red', 0, 38, '2025-06-25 08:07:29', '2025-06-25 08:07:29'),
	(43, 'product_images/Bk8ecdCTynbBZS07qYTxyyJwyTR84BwxbOsv1eck.jpg', NULL, 1, 39, '2025-07-27 01:29:44', '2025-07-27 01:29:44'),
	(44, 'product_images/yU9woRk7Ut8OsR0nsqvxUYMMqyXe3GWP89iLyHui.jpg', 'blue', 0, 39, '2025-07-27 01:29:44', '2025-07-27 01:29:44');

-- Dumping structure for table speed60.product_types
CREATE TABLE IF NOT EXISTS `product_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.product_types: ~20 rows (approximately)
DELETE FROM `product_types`;
INSERT INTO `product_types` (`id`, `name`, `created_at`, `updated_at`) VALUES
	(1, 'Baut', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(2, 'Mur', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(3, 'Kunci Inggris', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(4, 'Obeng Minus', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(5, 'Obeng Plus', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(6, 'Kunci Ring', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(7, 'Kunci Pas', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(8, 'Tang Kombinasi', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(9, 'Tang Potong', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(10, 'Dongkrak Mobil', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(11, 'Kunci L', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(12, 'Seal Tape', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(13, 'Amplas', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(14, 'Lem Besi', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(15, 'Tutup Pentil', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(16, 'Selang Rem', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(17, 'Kabel Aki', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(18, 'Lakban Hitam', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(19, 'Minyak Rem', '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(20, 'Oli Mesin', '2025-05-17 23:21:24', '2025-05-17 23:21:24');

-- Dumping structure for table speed60.product_variants
CREATE TABLE IF NOT EXISTS `product_variants` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_stock` int NOT NULL,
  `price` double NOT NULL,
  `purchase_unit` enum('set','pcs') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pcs',
  `unit_per_set` int DEFAULT NULL COMMENT 'units of the product that can be bought per set, null if purchase_unit is set to pcs',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_variants_product_id_foreign` (`product_id`),
  CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.product_variants: ~24 rows (approximately)
DELETE FROM `product_variants`;
INSERT INTO `product_variants` (`id`, `product_id`, `color`, `color_code`, `current_stock`, `price`, `purchase_unit`, `unit_per_set`, `created_at`, `updated_at`) VALUES
	(76, 27, 'Zeus', '#2A2F4A', 321, 88969, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(77, 27, 'Artemis', '#5E8D74', 417, 53022, 'pcs', NULL, '2025-06-17 06:52:26', '2025-07-07 03:29:56'),
	(78, 27, 'Iris', '#7F5AF0', 381, 76304, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(79, 28, 'Zeus', '#2A2F4A', 240, 43435, 'pcs', NULL, '2025-06-17 06:52:26', '2025-09-22 03:31:54'),
	(80, 28, 'Artemis', '#5E8D74', 210, 90943, 'pcs', NULL, '2025-06-17 06:52:26', '2025-09-22 03:33:53'),
	(81, 28, 'Iris', '#7F5AF0', 220, 71239, 'pcs', NULL, '2025-06-17 06:52:26', '2025-09-22 04:09:10'),
	(82, 29, 'Zeus', '#2A2F4A', 310, 80362, 'pcs', NULL, '2025-06-17 06:52:26', '2025-09-22 03:35:53'),
	(83, 29, 'Artemis', '#5E8D74', 471, 60895, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(84, 29, 'Iris', '#7F5AF0', 330, 39165, 'pcs', NULL, '2025-06-17 06:52:26', '2025-09-22 04:23:26'),
	(85, 30, 'Zeus', '#2A2F4A', 350, 53730, 'pcs', NULL, '2025-06-17 06:52:26', '2025-09-22 03:21:50'),
	(86, 30, 'Artemis', '#5E8D74', 245, 16981, 'pcs', NULL, '2025-06-17 06:52:26', '2025-07-07 03:29:56'),
	(87, 30, 'Iris', '#7F5AF0', 201, 44971, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(88, 31, 'Zeus', '#2A2F4A', 469, 36252, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(89, 31, 'Artemis', '#5E8D74', 260, 20481, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(90, 31, 'Iris', '#7F5AF0', 353, 33814, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(91, 32, 'Zeus', '#2A2F4A', 359, 97881, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(92, 32, 'Artemis', '#5E8D74', 367, 39264, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(93, 32, 'Iris', '#7F5AF0', 499, 81730, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(94, 33, 'Zeus', '#2A2F4A', 444, 99683, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(95, 33, 'Artemis', '#5E8D74', 488, 62333, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(96, 33, 'Iris', '#7F5AF0', 375, 59798, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(97, 34, 'Zeus', '#2A2F4A', 407, 71901, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(98, 34, 'Artemis', '#5E8D74', 429, 44747, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(99, 34, 'Iris', '#7F5AF0', 471, 70699, 'pcs', NULL, '2025-06-17 06:52:26', '2025-06-17 06:52:26'),
	(102, 38, 'red', NULL, 10, 146666, 'pcs', NULL, '2025-06-25 08:07:29', '2025-07-07 03:29:56'),
	(104, 39, 'blue', NULL, 100, 150000, 'pcs', NULL, '2025-07-27 01:32:40', '2025-07-27 01:32:40');

-- Dumping structure for table speed60.reviews
CREATE TABLE IF NOT EXISTS `reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating_point` int NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `transaction_detail_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reviews_product_id_foreign` (`product_id`),
  KEY `reviews_user_id_foreign` (`user_id`),
  KEY `reviews_transaction_detail_id_foreign` (`transaction_detail_id`),
  CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_transaction_detail_id_foreign` FOREIGN KEY (`transaction_detail_id`) REFERENCES `transaction_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.reviews: ~0 rows (approximately)
DELETE FROM `reviews`;
INSERT INTO `reviews` (`id`, `content`, `rating_point`, `product_id`, `user_id`, `transaction_detail_id`, `created_at`, `updated_at`) VALUES
	(8, 'KEREN BANGET BAJINGAN', 5, 38, 2, 22, '2025-07-07 07:10:48', '2025-07-07 07:10:48'),
	(9, 'KEREN BANGET EUYYYY', 5, 27, 5, 19, '2025-09-27 21:04:07', '2025-09-27 21:04:07');

-- Dumping structure for table speed60.review_images
CREATE TABLE IF NOT EXISTS `review_images` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `review_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `review_images_review_id_foreign` (`review_id`),
  CONSTRAINT `review_images_review_id_foreign` FOREIGN KEY (`review_id`) REFERENCES `reviews` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.review_images: ~8 rows (approximately)
DELETE FROM `review_images`;
INSERT INTO `review_images` (`id`, `image_path`, `review_id`, `created_at`, `updated_at`) VALUES
	(13, 'review_images/VUSNbcZNR5K5RxdVblKbYR98nWxpCP2jEOlb0ppe.jpg', 8, '2025-07-07 07:10:48', '2025-07-07 07:10:48'),
	(14, 'review_images/pT987KPog9m3PcTj27RWhb5pju90Uqgx9X11CK76.jpg', 8, '2025-07-07 07:10:48', '2025-07-07 07:10:48'),
	(15, 'review_images/ryjEfrt6MIu2ayM81o0B1a08hUahREwOI3xiR6s8.jpg', 8, '2025-07-07 07:10:48', '2025-07-07 07:10:48'),
	(16, 'review_images/gahWdQAtheEm5gYv5NR4U12QcJlf0QqAnxD5Dfuk.jpg', 8, '2025-07-07 07:10:48', '2025-07-07 07:10:48'),
	(17, 'review_images/diHcAwkapa45G43TuM6C9qgZVBlcgNrFCt0bvg2n.png', 9, '2025-09-27 21:04:07', '2025-09-27 21:04:07'),
	(18, 'review_images/rmsWLrQ4GkOKgtBuHdpCCdoNPoSKA7aYU62cCyiC.png', 9, '2025-09-27 21:04:07', '2025-09-27 21:04:07'),
	(19, 'review_images/PXdiPnp6TIOn2jmCPYUDKzL4JA7Z3cPA4daOECdr.png', 9, '2025-09-27 21:04:07', '2025-09-27 21:04:07'),
	(20, 'review_images/fRhm6EfuNnuCdHfh6TRuS9gD4TYHGr3F8KyMz1ah.png', 9, '2025-09-27 21:04:07', '2025-09-27 21:04:07');

-- Dumping structure for table speed60.role
CREATE TABLE IF NOT EXISTS `role` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` tinyint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.role: ~2 rows (approximately)
DELETE FROM `role`;
INSERT INTO `role` (`id`, `name`, `level`, `created_at`, `updated_at`) VALUES
	(1, 'SUPERADMIN', 1, '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(2, 'ADMIN', 2, '2025-05-17 23:21:24', '2025-05-17 23:21:24'),
	(3, 'USER', 3, '2025-05-17 23:21:24', '2025-05-17 23:21:24');

-- Dumping structure for table speed60.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.sessions: ~1 rows (approximately)
DELETE FROM `sessions`;
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('2NN7sos7b9JkkV8qt2Y6YBObIV3qwv2qvGxAmOtU', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUNnZVJRRE5wRUZsNWZSMlkwOXA0S0Rka3ptS3NsSmg3cnBaejZnTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly9zcGVlZDYwLnRlc3QvZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760694424);

-- Dumping structure for table speed60.signup_voucher_info
CREATE TABLE IF NOT EXISTS `signup_voucher_info` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `voucher_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `signup_voucher_info_email_unique` (`email`),
  KEY `signup_voucher_info_voucher_id_foreign` (`voucher_id`),
  KEY `signup_voucher_info_user_id_foreign` (`user_id`),
  CONSTRAINT `signup_voucher_info_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `signup_voucher_info_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.signup_voucher_info: ~0 rows (approximately)
DELETE FROM `signup_voucher_info`;
INSERT INTO `signup_voucher_info` (`id`, `email`, `first_name`, `last_name`, `phone_number`, `voucher_id`, `created_at`, `updated_at`, `user_id`) VALUES
	(5, 'jiaathaya@gmail.com', 'jiaw', 'athaya', '91283982198329', 5, '2025-06-30 06:56:31', '2025-06-30 06:56:31', 2);

-- Dumping structure for table speed60.sub_product_type
CREATE TABLE IF NOT EXISTS `sub_product_type` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sub_product_type_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.sub_product_type: ~10 rows (approximately)
DELETE FROM `sub_product_type`;
INSERT INTO `sub_product_type` (`id`, `code`, `name`, `created_at`, `updated_at`) VALUES
	(1, 'B_M1', 'M1 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(2, 'B_M2', 'M2 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(3, 'B_M3', 'M3 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(4, 'B_M4', 'M4 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(5, 'B_M5', 'M5 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(6, 'B_M6', 'M6 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(7, 'B_M7', 'M7 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(8, 'B_M8', 'M8 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(9, 'B_M9', 'M9 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49'),
	(10, 'B_M10', 'M10 Hardware Size', '2025-07-27 01:01:49', '2025-07-27 01:01:49');

-- Dumping structure for table speed60.transactions
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `transaction_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_user` bigint unsigned NOT NULL,
  `transaction_status` enum('pending','cancelled','paid','refund','completed') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_total` decimal(15,2) DEFAULT NULL,
  `shipping_price` decimal(15,2) DEFAULT NULL,
  `tax_price` decimal(15,2) DEFAULT NULL,
  `discount_price` decimal(15,2) DEFAULT NULL,
  `grand_total` decimal(15,2) DEFAULT NULL,
  `voucher_id` bigint unsigned DEFAULT NULL,
  `proceed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `transactions_transaction_number_unique` (`transaction_number`),
  KEY `transactions_transaction_user_foreign` (`transaction_user`),
  KEY `transactions_voucher_id_foreign` (`voucher_id`),
  CONSTRAINT `transactions_transaction_user_foreign` FOREIGN KEY (`transaction_user`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.transactions: ~22 rows (approximately)
DELETE FROM `transactions`;
INSERT INTO `transactions` (`id`, `transaction_number`, `transaction_user`, `transaction_status`, `sub_total`, `shipping_price`, `tax_price`, `discount_price`, `grand_total`, `voucher_id`, `proceed_at`, `created_at`, `updated_at`) VALUES
	(23, 'TRX0000000001', 2, 'completed', 1035540.00, 0.00, 113909.40, NULL, 1149449.40, NULL, '2025-07-07 10:29:56', '2025-07-07 02:19:04', '2025-07-07 03:29:56'),
	(26, 'TRX0000000002', 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-07-07 04:13:06', '2025-07-07 04:13:06'),
	(27, 'TRX0000000003', 5, 'pending', 86870.00, 0.00, 9555.70, NULL, 96425.70, NULL, '2025-09-18 05:18:40', '2025-09-17 21:19:42', '2025-09-17 22:18:40'),
	(28, 'TRX0000000004', 5, 'pending', 181886.00, 0.00, 20007.46, NULL, 201893.46, NULL, '2025-09-18 05:29:15', '2025-09-17 22:28:51', '2025-09-17 22:29:15'),
	(29, 'TRX0000000005', 5, 'pending', 59798.00, 0.00, 6577.78, NULL, 66375.78, NULL, '2025-09-18 05:50:34', '2025-09-17 22:49:57', '2025-09-17 22:50:34'),
	(30, 'TRX0000000006', 5, 'pending', 62333.00, 0.00, 6856.63, NULL, 69189.63, NULL, '2025-09-18 12:31:18', '2025-09-18 05:23:56', '2025-09-18 05:31:18'),
	(31, 'TRX0000000007', 5, 'pending', 50943.00, 0.00, 5603.73, NULL, 56546.73, NULL, '2025-09-18 12:50:51', '2025-09-18 05:50:38', '2025-09-18 05:50:51'),
	(32, 'TRX0000000008', 5, 'pending', 84905.00, 0.00, 9339.55, NULL, 94244.55, NULL, '2025-09-18 12:57:49', '2025-09-18 05:57:38', '2025-09-18 05:57:49'),
	(34, 'TRX0000000009', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-19 02:51:45', '2025-09-19 02:51:45'),
	(35, 'TRX0000000010', 5, 'pending', 243580.00, 0.00, 26793.80, NULL, 270373.80, NULL, '2025-09-19 10:24:45', '2025-09-19 02:52:03', '2025-09-19 03:24:45'),
	(36, 'TRX0000000011', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-20 01:24:11', '2025-09-20 01:24:11'),
	(37, 'TRX0000000012', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-20 01:24:30', '2025-09-20 01:24:30'),
	(39, 'TRX0000000013', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-20 02:02:49', '2025-09-20 02:02:49'),
	(40, 'TRX0000000014', 5, 'pending', 53022.00, 9000.00, 5832.00, NULL, 67854.00, NULL, '2025-09-20 10:07:06', '2025-09-20 02:03:12', '2025-09-20 03:07:06'),
	(41, 'TRX0000000015', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-20 03:07:59', '2025-09-20 03:07:59'),
	(42, 'TRX0000000016', 5, 'pending', 260610.00, 9000.00, 28667.00, NULL, 298277.00, NULL, '2025-09-22 09:55:36', '2025-09-22 02:55:17', '2025-09-22 02:55:36'),
	(43, 'TRX0000000017', 5, 'pending', 260610.00, 9000.00, 28667.00, NULL, 298277.00, NULL, '2025-09-22 10:03:07', '2025-09-22 03:02:56', '2025-09-22 03:03:07'),
	(44, 'TRX0000000018', 5, 'completed', 260610.00, 9000.00, 28667.00, NULL, 298277.00, NULL, '2025-09-22 10:16:19', '2025-09-22 03:16:09', '2025-09-22 03:31:54'),
	(45, 'TRX0000000019', 5, 'completed', 454715.00, 9000.00, 50019.00, NULL, 513734.00, NULL, '2025-09-22 10:18:00', '2025-09-22 03:17:51', '2025-09-22 03:33:53'),
	(46, 'TRX0000000020', 5, 'completed', 241086.00, 9000.00, 26519.00, NULL, 276605.00, NULL, '2025-09-22 10:20:00', '2025-09-22 03:19:41', '2025-09-22 03:35:53'),
	(47, 'TRX0000000021', 5, 'completed', 214920.00, 9000.00, 23641.00, NULL, 247561.00, NULL, '2025-09-22 10:21:41', '2025-09-22 03:21:31', '2025-09-22 03:21:50'),
	(48, 'TRX0000000022', 5, 'completed', 641151.00, 9000.00, 70527.00, NULL, 720678.00, NULL, '2025-09-22 11:09:01', '2025-09-22 04:08:51', '2025-09-22 04:09:10'),
	(49, 'TRX0000000023', 5, 'completed', 274155.00, 9000.00, 30157.00, NULL, 313312.00, NULL, '2025-09-22 11:23:18', '2025-09-22 04:16:02', '2025-09-22 04:23:26'),
	(50, 'TRX0000000024', 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-26 07:27:53', '2025-09-26 07:27:53'),
	(51, 'TRX0000000025', 6, 'pending', 321448.00, 9000.00, 35359.00, NULL, 365807.00, NULL, '2025-09-26 14:33:01', '2025-09-26 07:30:55', '2025-09-26 07:33:01');

-- Dumping structure for table speed60.transaction_address
CREATE TABLE IF NOT EXISTS `transaction_address` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `province` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `postal_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `transaction_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transaction_address_transaction_id_foreign` (`transaction_id`),
  CONSTRAINT `transaction_address_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.transaction_address: ~21 rows (approximately)
DELETE FROM `transaction_address`;
INSERT INTO `transaction_address` (`id`, `first_name`, `last_name`, `company_name`, `address`, `province`, `city`, `postal_code`, `email`, `phone`, `description`, `transaction_id`, `created_at`, `updated_at`) VALUES
	(6, 'Ziaurrahman', 'Athaya', NULL, 'Jl. Putat no. 26 Cimuning Mustikajaya', 'Jawa Barat', 'Bekasi', '14155', 'jiaathaya@gmail.com', '088976972688', 'jangan lama lama bang gw mau pake nih', 23, '2025-07-07 03:29:56', '2025-07-07 03:29:56'),
	(7, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '17155', 'haru@gmail.com', '088976972688', 'di depan sawah persis ya bang', 27, '2025-09-17 21:55:29', '2025-09-17 21:55:29'),
	(8, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '17155', 'haru@gmail.com', '088976972688', 'di depan sawa persis ya bang', 27, '2025-09-17 22:00:36', '2025-09-17 22:00:36'),
	(9, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '17155', 'haru@gmail.com', '088976972688', 'di depan sawah persis ', 27, '2025-09-17 22:01:09', '2025-09-17 22:01:09'),
	(10, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '17155', 'haru@gmail.com', '088976972688', '', 27, '2025-09-17 22:17:05', '2025-09-17 22:17:05'),
	(11, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '17155', 'haru@gmail.com', '088976972688', '', 27, '2025-09-17 22:18:38', '2025-09-17 22:18:38'),
	(12, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '17155', 'haru@gmail.com', '088976972688', 'rumahnya yang elit banget bro', 28, '2025-09-17 22:29:13', '2025-09-17 22:29:13'),
	(13, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '17155', 'haru@gmail.com', '088976972688', '', 29, '2025-09-17 22:50:32', '2025-09-17 22:50:32'),
	(14, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '34343', 'haru@gmail.com', '088976972688', '', 30, '2025-09-18 05:24:09', '2025-09-18 05:24:09'),
	(15, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '23434', 'haru@gmail.com', '088976972688', '', 30, '2025-09-18 05:31:16', '2025-09-18 05:31:16'),
	(16, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '45678', 'haru@gmail.com', '088976972688', '', 31, '2025-09-18 05:50:49', '2025-09-18 05:50:49'),
	(17, 'Haru Kazumoto', NULL, NULL, 'jl. putat no.26 ', 'jawa barat', 'bekasi', '876', 'haru@gmail.com', '088976972688', '', 32, '2025-09-18 05:57:46', '2025-09-18 05:57:46'),
	(18, 'Haru', 'Kazumoto', NULL, 'Jl.Putat no.26 rt03/05 cimuning, mustikajaya', 'Jawa Barat', 'Kota Bekasi', '17155', 'haru@gmail.com', '088976972688', 'depan sawah persis', 35, '2025-09-19 03:24:39', '2025-09-19 03:24:39'),
	(19, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 40, '2025-09-20 03:07:00', '2025-09-20 03:07:00'),
	(20, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 42, '2025-09-22 02:55:33', '2025-09-22 02:55:33'),
	(21, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 43, '2025-09-22 03:03:06', '2025-09-22 03:03:06'),
	(22, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 44, '2025-09-22 03:16:18', '2025-09-22 03:16:18'),
	(23, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 45, '2025-09-22 03:17:59', '2025-09-22 03:17:59'),
	(24, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 46, '2025-09-22 03:19:50', '2025-09-22 03:19:50'),
	(25, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 47, '2025-09-22 03:21:40', '2025-09-22 03:21:40'),
	(26, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 48, '2025-09-22 04:09:00', '2025-09-22 04:09:00'),
	(27, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 49, '2025-09-22 04:23:06', '2025-09-22 04:23:06'),
	(28, 'Ziaurrahman', 'Athaya', NULL, 'Jl.Putat no.26 Rt03/05', 'JAWA BARAT', 'BEKASI', '17155', 'haru@gmail.com', '088976972688', '', 49, '2025-09-22 04:23:16', '2025-09-22 04:23:16'),
	(29, 'Budi', 'Santoso', NULL, 'Di bumi ', 'DKI JAKARTA', 'JAKARTA BARAT', '11460', 'budi_santoso@gmaill.com', '01298391289382', '', 51, '2025-09-26 07:32:57', '2025-09-26 07:32:57');

-- Dumping structure for table speed60.transaction_details
CREATE TABLE IF NOT EXISTS `transaction_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `detail_master` bigint unsigned NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `has_reviewed` tinyint(1) NOT NULL DEFAULT '0',
  `detail_variant` bigint unsigned NOT NULL,
  `detail_qty` int NOT NULL,
  `detail_subtotal` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transaction_details_detail_master_foreign` (`detail_master`),
  KEY `transaction_details_detail_variant_foreign` (`detail_variant`),
  KEY `transaction_details_product_id_foreign` (`product_id`),
  CONSTRAINT `transaction_details_detail_master_foreign` FOREIGN KEY (`detail_master`) REFERENCES `transactions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transaction_details_detail_variant_foreign` FOREIGN KEY (`detail_variant`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transaction_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.transaction_details: ~27 rows (approximately)
DELETE FROM `transaction_details`;
INSERT INTO `transaction_details` (`id`, `detail_master`, `product_id`, `has_reviewed`, `detail_variant`, `detail_qty`, `detail_subtotal`, `created_at`, `updated_at`) VALUES
	(19, 23, 29, 1, 77, 3, 159066, '2025-07-07 02:19:04', '2025-09-27 21:04:07'),
	(20, 23, 31, 0, 80, 3, 272829, '2025-07-07 02:19:04', '2025-07-07 02:19:04'),
	(21, 23, 32, 0, 86, 1, 16981, '2025-07-07 02:19:04', '2025-07-07 02:19:04'),
	(22, 23, 34, 1, 102, 4, 586664, '2025-07-07 02:19:04', '2025-07-07 07:10:48'),
	(23, 26, 30, 0, 86, 5, 84905, '2025-07-07 04:13:06', '2025-07-07 04:13:06'),
	(24, 26, 31, 0, 88, 3, 108756, '2025-07-07 04:13:06', '2025-07-07 04:13:06'),
	(25, 27, 28, 0, 79, 2, 86870, '2025-09-17 21:19:42', '2025-09-17 21:19:42'),
	(26, 28, 28, 0, 80, 2, 181886, '2025-09-17 22:28:51', '2025-09-17 22:28:51'),
	(27, 29, 33, 0, 96, 1, 59798, '2025-09-17 22:49:57', '2025-09-17 22:49:57'),
	(28, 30, 33, 0, 95, 1, 62333, '2025-09-18 05:23:56', '2025-09-18 05:23:56'),
	(29, 31, 30, 0, 86, 3, 50943, '2025-09-18 05:50:38', '2025-09-18 05:50:38'),
	(30, 32, 30, 0, 86, 5, 84905, '2025-09-18 05:57:38', '2025-09-18 05:57:38'),
	(33, 34, 29, 0, 83, 4, 243580, '2025-09-19 02:51:45', '2025-09-19 02:51:45'),
	(34, 35, 29, 0, 83, 4, 243580, '2025-09-19 02:52:03', '2025-09-19 02:52:03'),
	(35, 36, 28, 0, 80, 4, 363772, '2025-09-20 01:24:11', '2025-09-20 01:24:11'),
	(36, 37, 28, 0, 81, 5, 356195, '2025-09-20 01:24:30', '2025-09-20 01:24:30'),
	(38, 39, 29, 0, 83, 9, 548055, '2025-09-20 02:02:49', '2025-09-20 02:02:49'),
	(39, 40, 27, 0, 77, 1, 53022, '2025-09-20 02:03:12', '2025-09-20 02:03:12'),
	(40, 41, 27, 0, 77, 1, 53022, '2025-09-20 03:07:59', '2025-09-20 03:07:59'),
	(41, 42, 28, 0, 79, 6, 260610, '2025-09-22 02:55:17', '2025-09-22 02:55:17'),
	(42, 43, 28, 0, 79, 6, 260610, '2025-09-22 03:02:56', '2025-09-22 03:02:56'),
	(43, 44, 28, 0, 79, 6, 260610, '2025-09-22 03:16:09', '2025-09-22 03:16:09'),
	(44, 45, 28, 0, 80, 5, 454715, '2025-09-22 03:17:51', '2025-09-22 03:17:51'),
	(45, 46, 29, 0, 82, 3, 241086, '2025-09-22 03:19:41', '2025-09-22 03:19:41'),
	(46, 47, 30, 0, 85, 4, 214920, '2025-09-22 03:21:31', '2025-09-22 03:21:31'),
	(47, 48, 28, 0, 81, 9, 641151, '2025-09-22 04:08:51', '2025-09-22 04:08:51'),
	(48, 49, 29, 0, 84, 7, 274155, '2025-09-22 04:16:02', '2025-09-22 04:16:02'),
	(49, 50, 27, 0, 76, 4, 355876, '2025-09-26 07:27:53', '2025-09-26 07:27:53'),
	(50, 51, 29, 0, 82, 4, 321448, '2025-09-26 07:30:55', '2025-09-26 07:30:55');

-- Dumping structure for table speed60.transaction_information_steps
CREATE TABLE IF NOT EXISTS `transaction_information_steps` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `confirmed_at` datetime NOT NULL,
  `pic_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transaction_information_steps_pic_id_foreign` (`pic_id`),
  CONSTRAINT `transaction_information_steps_pic_id_foreign` FOREIGN KEY (`pic_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.transaction_information_steps: ~0 rows (approximately)
DELETE FROM `transaction_information_steps`;

-- Dumping structure for table speed60.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `province` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `district` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `block` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rw` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role_id` bigint unsigned DEFAULT NULL,
  `birth_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_role_id_foreign` (`role_id`),
  CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.users: ~3 rows (approximately)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `name`, `last_name`, `username`, `email`, `phone_number`, `address`, `province`, `city`, `postal_code`, `district`, `block`, `rt`, `rw`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role_id`, `birth_date`) VALUES
	(1, 'jiaw', NULL, 'jia', NULL, NULL, 'bekasi', 'bekasi', 'bekasi', NULL, 'bekasi', '01', '01', '01', NULL, '$2y$12$n.fhrXKvkmqxMPHBs31vIu0hO7ig1ZzpR6AGRt0xfKp68z.Yo1hY.', NULL, '2025-05-17 23:22:41', '2025-05-17 23:22:41', 2, NULL),
	(2, 'Ziaurrahman', NULL, 'jiaw', 'jiaathaya@gmail.com', '088976972688', 'Jl. Putat no. 26 Cimuning Mustikajaya', 'Jawa Barat', 'Bekasi', NULL, 'bekasi', '01', '01', '01', NULL, '$2y$12$uDJ2FG3pvBaxhfG9ZaheyeIsznfKQyC.4U1W2bPvb0I.tpoaDSK8a', NULL, '2025-05-17 23:27:29', '2025-09-22 01:50:12', 3, NULL),
	(4, 'haru', NULL, 'haru', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '$2y$12$qk0YJVmQQiuC38v9TV44CuFwQuGrliu/RL8a1zfV4QS0CrG5GIKca', NULL, '2025-06-30 04:23:06', '2025-06-30 04:23:06', 3, NULL),
	(5, 'Haru Kazumoto', NULL, 'kazumoto', 'haru@gmail.com', '088976972688', 'jl. putat no.26 ', 'jawa barat', 'bekasi', NULL, NULL, NULL, NULL, NULL, NULL, '$2y$12$n.fhrXKvkmqxMPHBs31vIu0hO7ig1ZzpR6AGRt0xfKp68z.Yo1hY.', NULL, '2025-09-17 21:15:23', '2025-09-22 01:56:29', 3, NULL),
	(6, 'Santoso', NULL, 'Budi', 'budi_santoso@gmaill.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '$2y$12$2m/1prwOcZJt8KvfIRfz3euQb65GJEejHxUhGIEmrwI3FwB3DVdD.', NULL, '2025-09-26 07:21:13', '2025-09-26 07:21:13', 3, NULL);

-- Dumping structure for table speed60.user_vouchers
CREATE TABLE IF NOT EXISTS `user_vouchers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `voucher_id` bigint unsigned NOT NULL,
  `is_used` tinyint(1) NOT NULL DEFAULT '0',
  `used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_vouchers_user_id_foreign` (`user_id`),
  KEY `user_vouchers_voucher_id_foreign` (`voucher_id`),
  CONSTRAINT `user_vouchers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `user_vouchers_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.user_vouchers: ~0 rows (approximately)
DELETE FROM `user_vouchers`;

-- Dumping structure for table speed60.vouchers
CREATE TABLE IF NOT EXISTS `vouchers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `voucher_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `voucher_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `voucher_minimum_transaction` double NOT NULL DEFAULT '0',
  `voucher_is_disabled` tinyint(1) NOT NULL DEFAULT '0',
  `voucher_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `voucher_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `voucher_discount_percentage` double NOT NULL,
  `voucher_start_date` date NOT NULL DEFAULT '2025-05-18',
  `voucher_end_date` date DEFAULT NULL,
  `voucher_created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vouchers_voucher_code_unique` (`voucher_code`),
  KEY `vouchers_voucher_created_by_foreign` (`voucher_created_by`),
  CONSTRAINT `vouchers_voucher_created_by_foreign` FOREIGN KEY (`voucher_created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speed60.vouchers: ~6 rows (approximately)
DELETE FROM `vouchers`;
INSERT INTO `vouchers` (`id`, `voucher_code`, `voucher_name`, `voucher_minimum_transaction`, `voucher_is_disabled`, `voucher_description`, `voucher_type`, `voucher_discount_percentage`, `voucher_start_date`, `voucher_end_date`, `voucher_created_by`, `created_at`, `updated_at`) VALUES
	(5, 'DISC10', 'Diskon 10%', 10, 0, 'Diskon sebesar 10% untuk transaksi di atas Rp50.000', 'SIGNUP', 10, '2025-06-25', '2025-07-30', 1, '2025-06-30 05:10:21', '2025-06-30 05:10:21'),
	(6, 'WELCOME15', 'Voucher Pengguna Baru', 0, 0, 'Diskon 15% untuk pengguna baru', 'REGULER', 15, '2025-06-28', '2025-08-29', 1, '2025-06-30 05:10:21', '2025-06-30 05:10:21'),
	(7, 'HEMAT20', 'Voucher HEMAT 20%', 24, 0, 'Diskon 20% untuk pembelian minimal Rp100.000', 'REGULER', 20, '2025-06-30', '2025-08-14', 1, '2025-06-30 05:10:21', '2025-06-30 05:10:21'),
	(8, 'MIDSALE', 'Mid Year Sale', 12, 0, 'Voucher mid year sale khusus bulan ini', 'REGULER', 25, '2025-06-29', '2025-07-10', 1, '2025-06-30 05:10:21', '2025-06-30 05:10:21'),
	(9, 'DISABLE50', 'Voucher Tidak Aktif', 11, 1, 'Voucher ini sudah tidak aktif', 'REGULER', 50, '2025-06-20', '2025-07-05', 1, '2025-06-30 05:10:21', '2025-06-30 05:10:21');

-- Removing temporary table and create final VIEW structure
DROP TABLE IF EXISTS `list_product_details`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `list_product_details` AS select `p`.`id` AS `product_id`,`p`.`name` AS `name`,`p`.`description` AS `description`,`p`.`condition` AS `condition`,`pt`.`name` AS `product_type`,`pv`.`id` AS `variant_id`,`pv`.`color` AS `color`,`pv`.`price` AS `base_price`,`pv`.`purchase_unit` AS `purchase_unit`,`pv`.`unit_per_set` AS `unit_per_set`,`pi`.`image_path` AS `main_image`,count(distinct `r`.`id`) AS `reviews_count`,avg(`r`.`rating_point`) AS `reviews_avg_rating` from ((((`products` `p` join `product_types` `pt` on((`p`.`product_type_id` = `pt`.`id`))) join `product_variants` `pv` on((`pv`.`product_id` = `p`.`id`))) left join `reviews` `r` on((`r`.`product_id` = `p`.`id`))) left join `product_images` `pi` on(((`pi`.`product_id` = `p`.`id`) and (`pi`.`is_main` = 1)))) group by `p`.`id`,`p`.`name`,`p`.`description`,`p`.`condition`,`pt`.`name`,`pv`.`id`,`pv`.`color`,`pv`.`price`,`pv`.`purchase_unit`,`pv`.`unit_per_set`,`pi`.`image_path` order by `p`.`id` desc;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
