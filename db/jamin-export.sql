-- MySQL dump 10.13  Distrib 9.1.0, for Win64 (x86_64)
--
-- Host: localhost    Database: jamin
-- ------------------------------------------------------
-- Server version	9.1.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `jamin`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `jamin` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `jamin`;

--
-- Table structure for table `allergeen`
--

DROP TABLE IF EXISTS `allergeen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allergeen` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Omschrijving` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allergeen`
--

LOCK TABLES `allergeen` WRITE;
/*!40000 ALTER TABLE `allergeen` DISABLE KEYS */;
INSERT INTO `allergeen` VALUES (1,'Gluten','Dit product bevat gluten',_binary '',NULL,'2026-12-13 15:55:13.176655','2026-12-13 15:55:13.176658'),(2,'Gelatine','Dit product bevat gelatine',_binary '',NULL,'2026-12-13 15:55:13.176708','2026-12-13 15:55:13.176708'),(3,'AZO-Kleurstof','Dit product bevat AZO-kleurstoffen',_binary '',NULL,'2026-12-13 15:55:13.176721','2026-12-13 15:55:13.176721'),(4,'Lactose','Dit product bevat lactose',_binary '',NULL,'2026-12-13 15:55:13.176725','2026-12-13 15:55:13.176725'),(5,'Soja','Dit product bevat soja',_binary '',NULL,'2026-12-13 15:55:13.176728','2026-12-13 15:55:13.176728');
/*!40000 ALTER TABLE `allergeen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Straat` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Huisnummer` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Postcode` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Stad` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact`
--

LOCK TABLES `contact` WRITE;
/*!40000 ALTER TABLE `contact` DISABLE KEYS */;
INSERT INTO `contact` VALUES (1,'Van Gilslaan','34','1045CB','Hilvarenbeek',_binary '',NULL,'2026-12-13 15:55:13.198600','2026-12-13 15:55:13.198605'),(2,'Den Dolderpad','2','1067RC','Utrecht',_binary '',NULL,'2026-12-13 15:55:13.198665','2026-12-13 15:55:13.198665'),(3,'Fredo Raalteweg','257','1236OP','Nijmegen',_binary '',NULL,'2026-12-13 15:55:13.198684','2026-12-13 15:55:13.198684'),(4,'Bertrand Russellhof','21','2034AP','Den Haag',_binary '',NULL,'2026-12-13 15:55:13.198690','2026-12-13 15:55:13.198690'),(5,'Leon van Bonstraat','213','145XC','Lunteren',_binary '',NULL,'2026-12-13 15:55:13.198694','2026-12-13 15:55:13.198694'),(6,'Bea van Lingenlaan','234','2197FG','Sint Pancras',_binary '',NULL,'2026-12-13 15:55:13.198699','2026-12-13 15:55:13.198699');
/*!40000 ALTER TABLE `contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leverancier`
--

DROP TABLE IF EXISTS `leverancier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leverancier` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ContactPersoon` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `LeverancierNummer` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Mobiel` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ContactId` tinyint unsigned DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_Leverancier_ContactId_Contact_Id` (`ContactId`),
  CONSTRAINT `FK_Leverancier_ContactId_Contact_Id` FOREIGN KEY (`ContactId`) REFERENCES `contact` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leverancier`
--

LOCK TABLES `leverancier` WRITE;
/*!40000 ALTER TABLE `leverancier` DISABLE KEYS */;
INSERT INTO `leverancier` VALUES (1,'Venco','Bert van Linge','L1029384719','06-28493827',1,_binary '',NULL,'2026-12-13 15:55:13.235779','2026-12-13 15:55:13.235784'),(2,'Astra Sweets','Jasper del Monte','L1029284315','06-39398734',2,_binary '',NULL,'2026-12-13 15:55:13.235920','2026-12-13 15:55:13.235921'),(3,'Haribo','Sven Stalman','L1029324748','06-24383291',3,_binary '',NULL,'2026-12-13 15:55:13.235938','2026-12-13 15:55:13.235938'),(4,'Basset','Joyce Stelterberg','L1023845773','06-48293823',4,_binary '',NULL,'2026-12-13 15:55:13.235946','2026-12-13 15:55:13.235946'),(5,'De Bron','Remco Veenstra','L1023857736','06-34291234',5,_binary '',NULL,'2026-12-13 15:55:13.235953','2026-12-13 15:55:13.235954'),(6,'Quality Street','Johan Nooij','L1029234586','06-23458456',6,_binary '',NULL,'2026-12-13 15:55:13.235961','2026-12-13 15:55:13.235961'),(7,'Hom Ken Food','Hom Ken','L1029234599','06-23458477',NULL,_binary '',NULL,'2026-12-13 15:55:13.235972','2026-12-13 15:55:13.235972');
/*!40000 ALTER TABLE `leverancier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `magazijn`
--

DROP TABLE IF EXISTS `magazijn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `magazijn` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `ProductId` tinyint unsigned NOT NULL,
  `VerpakkingsEenheidInKilogram` decimal(4,1) NOT NULL,
  `AantalAanwezig` smallint unsigned DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_Magazijn_ProductId_Product_Id` (`ProductId`),
  CONSTRAINT `FK_Magazijn_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `magazijn`
--

LOCK TABLES `magazijn` WRITE;
/*!40000 ALTER TABLE `magazijn` DISABLE KEYS */;
INSERT INTO `magazijn` VALUES (1,1,5.0,453,_binary '',NULL,'2026-12-13 15:55:13.280047','2026-12-13 15:55:13.280051'),(2,2,2.5,400,_binary '',NULL,'2026-12-13 15:55:13.280197','2026-12-13 15:55:13.280198'),(3,3,5.0,1,_binary '',NULL,'2026-12-13 15:55:13.280218','2026-12-13 15:55:13.280218'),(4,4,1.0,800,_binary '',NULL,'2026-12-13 15:55:13.280225','2026-12-13 15:55:13.280225'),(5,5,3.0,234,_binary '',NULL,'2026-12-13 15:55:13.280231','2026-12-13 15:55:13.280231'),(6,6,2.0,345,_binary '',NULL,'2026-12-13 15:55:13.280237','2026-12-13 15:55:13.280238'),(7,7,1.0,795,_binary '',NULL,'2026-12-13 15:55:13.280243','2026-12-13 15:55:13.280243'),(8,8,10.0,233,_binary '',NULL,'2026-12-13 15:55:13.280254','2026-12-13 15:55:13.280254'),(9,9,2.5,123,_binary '',NULL,'2026-12-13 15:55:13.280261','2026-12-13 15:55:13.280261'),(10,10,3.0,NULL,_binary '',NULL,'2026-12-13 15:55:13.280267','2026-12-13 15:55:13.280267'),(11,11,2.0,367,_binary '',NULL,'2026-12-13 15:55:13.280273','2026-12-13 15:55:13.280273'),(12,12,1.0,467,_binary '',NULL,'2026-12-13 15:55:13.280278','2026-12-13 15:55:13.280279'),(13,13,5.0,20,_binary '',NULL,'2026-12-13 15:55:13.280284','2026-12-13 15:55:13.280285');
/*!40000 ALTER TABLE `magazijn` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_09_23_000001_add_rol_to_users_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Barcode` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'Mintnopjes','8719587231278',_binary '',NULL,'2026-12-13 15:55:13.151381','2026-12-13 15:55:13.151386'),(2,'Schoolkrijt','8719587326713',_binary '',NULL,'2026-12-13 15:55:13.151486','2026-12-13 15:55:13.151487'),(3,'Honingdrop','8719587327836',_binary '',NULL,'2026-12-13 15:55:13.151502','2026-12-13 15:55:13.151503'),(4,'Zure Beren','8719587321441',_binary '',NULL,'2026-12-13 15:55:13.151506','2026-12-13 15:55:13.151506'),(5,'Cola Flesjes','8719587321237',_binary '',NULL,'2026-12-13 15:55:13.151509','2026-12-13 15:55:13.151509'),(6,'Turtles','8719587322245',_binary '',NULL,'2026-12-13 15:55:13.151511','2026-12-13 15:55:13.151511'),(7,'Witte Muizen','8719587328256',_binary '',NULL,'2026-12-13 15:55:13.151514','2026-12-13 15:55:13.151514'),(8,'Reuzen Slangen','8719587325641',_binary '',NULL,'2026-12-13 15:55:13.151516','2026-12-13 15:55:13.151516'),(9,'Zoute Rijen','8719587322739',_binary '',NULL,'2026-12-13 15:55:13.151520','2026-12-13 15:55:13.151520'),(10,'Winegums','8719587327527',_binary '',NULL,'2026-12-13 15:55:13.151547','2026-12-13 15:55:13.151547'),(11,'Drop Munten','8719587322345',_binary '',NULL,'2026-12-13 15:55:13.151549','2026-12-13 15:55:13.151549'),(12,'Kruis Drop','8719587322265',_binary '',NULL,'2026-12-13 15:55:13.151552','2026-12-13 15:55:13.151552'),(13,'Zoute Ruitjes','8719587323256',_binary '',NULL,'2026-12-13 15:55:13.151631','2026-12-13 15:55:13.151632'),(14,'Drop ninja\'s','8719587323277',_binary '',NULL,'2026-12-13 15:55:13.151648','2026-12-13 15:55:13.151648');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productperallergeen`
--

DROP TABLE IF EXISTS `productperallergeen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productperallergeen` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `ProductId` tinyint unsigned NOT NULL,
  `AllergeenId` tinyint unsigned NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_ProductPerAllergeen_ProductId_Product_Id` (`ProductId`),
  KEY `FK_ProductPerAllergeen_AllergeenId_Allergeen_Id` (`AllergeenId`),
  CONSTRAINT `FK_ProductPerAllergeen_AllergeenId_Allergeen_Id` FOREIGN KEY (`AllergeenId`) REFERENCES `allergeen` (`Id`),
  CONSTRAINT `FK_ProductPerAllergeen_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productperallergeen`
--

LOCK TABLES `productperallergeen` WRITE;
/*!40000 ALTER TABLE `productperallergeen` DISABLE KEYS */;
INSERT INTO `productperallergeen` VALUES (1,1,2,_binary '',NULL,'2026-12-13 15:55:13.327377','2026-12-13 15:55:13.327395'),(2,1,1,_binary '',NULL,'2026-12-13 15:55:13.327513','2026-12-13 15:55:13.327514'),(3,1,3,_binary '',NULL,'2026-12-13 15:55:13.327541','2026-12-13 15:55:13.327542'),(4,3,4,_binary '',NULL,'2026-12-13 15:55:13.327553','2026-12-13 15:55:13.327553'),(5,6,5,_binary '',NULL,'2026-12-13 15:55:13.327562','2026-12-13 15:55:13.327562'),(6,9,2,_binary '',NULL,'2026-12-13 15:55:13.327572','2026-12-13 15:55:13.327573'),(7,9,5,_binary '',NULL,'2026-12-13 15:55:13.327589','2026-12-13 15:55:13.327589'),(8,10,2,_binary '',NULL,'2026-12-13 15:55:13.327598','2026-12-13 15:55:13.327598'),(9,12,4,_binary '',NULL,'2026-12-13 15:55:13.327608','2026-12-13 15:55:13.327609'),(10,13,1,_binary '',NULL,'2026-12-13 15:55:13.327622','2026-12-13 15:55:13.327622'),(11,13,4,_binary '',NULL,'2026-12-13 15:55:13.327630','2026-12-13 15:55:13.327630'),(12,13,5,_binary '',NULL,'2026-12-13 15:55:13.327638','2026-12-13 15:55:13.327638'),(13,14,5,_binary '',NULL,'2026-12-13 15:55:13.327653','2026-12-13 15:55:13.327653');
/*!40000 ALTER TABLE `productperallergeen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productperleverancier`
--

DROP TABLE IF EXISTS `productperleverancier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productperleverancier` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `LeverancierId` tinyint unsigned NOT NULL,
  `ProductId` tinyint unsigned NOT NULL,
  `DatumLevering` date NOT NULL,
  `Aantal` smallint unsigned NOT NULL,
  `DatumEerstVolgendeLevering` date DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_ProductPerLeverancier_LeverancierId_Leverancier_Id` (`LeverancierId`),
  KEY `FK_ProductPerLeverancier_ProductId_Product_Id` (`ProductId`),
  CONSTRAINT `FK_ProductPerLeverancier_LeverancierId_Leverancier_Id` FOREIGN KEY (`LeverancierId`) REFERENCES `leverancier` (`Id`),
  CONSTRAINT `FK_ProductPerLeverancier_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productperleverancier`
--

LOCK TABLES `productperleverancier` WRITE;
/*!40000 ALTER TABLE `productperleverancier` DISABLE KEYS */;
INSERT INTO `productperleverancier` VALUES (1,1,1,'2023-04-09',23,'2023-04-16',_binary '',NULL,'2026-12-13 15:55:13.379418','2026-12-13 15:55:13.379425'),(2,1,1,'2023-04-18',21,'2023-04-25',_binary '',NULL,'2026-12-13 15:55:13.379504','2026-12-13 15:55:13.379505'),(3,1,2,'2023-04-09',12,'2023-04-16',_binary '',NULL,'2026-12-13 15:55:13.379522','2026-12-13 15:55:13.379522'),(4,1,3,'2023-04-10',11,'2023-04-17',_binary '',NULL,'2026-12-13 15:55:13.379530','2026-12-13 15:55:13.379531'),(5,2,4,'2023-04-14',16,'2023-04-21',_binary '',NULL,'2026-12-13 15:55:13.379538','2026-12-13 15:55:13.379538'),(6,2,4,'2023-04-21',23,'2023-04-28',_binary '',NULL,'2026-12-13 15:55:13.379546','2026-12-13 15:55:13.379546'),(7,2,5,'2023-04-14',45,'2023-04-21',_binary '',NULL,'2026-12-13 15:55:13.379554','2026-12-13 15:55:13.379554'),(8,2,6,'2023-04-14',30,'2023-04-21',_binary '',NULL,'2026-12-13 15:55:13.379565','2026-12-13 15:55:13.379565'),(9,3,7,'2023-04-12',12,'2023-04-19',_binary '',NULL,'2026-12-13 15:55:13.379572','2026-12-13 15:55:13.379572'),(10,3,7,'2023-04-19',23,'2023-04-26',_binary '',NULL,'2026-12-13 15:55:13.379580','2026-12-13 15:55:13.379581'),(11,3,8,'2023-04-10',12,'2023-04-17',_binary '',NULL,'2026-12-13 15:55:13.379588','2026-12-13 15:55:13.379588'),(12,3,9,'2023-04-11',1,'2023-04-18',_binary '',NULL,'2026-12-13 15:55:13.379602','2026-12-13 15:55:13.379602'),(13,4,10,'2023-04-16',24,'2023-04-30',_binary '',NULL,'2026-12-13 15:55:13.379610','2026-12-13 15:55:13.379610'),(14,5,11,'2023-04-10',47,'2023-04-17',_binary '',NULL,'2026-12-13 15:55:13.379618','2026-12-13 15:55:13.379618'),(15,5,11,'2023-04-19',60,'2023-04-26',_binary '',NULL,'2026-12-13 15:55:13.379626','2026-12-13 15:55:13.379626'),(16,5,12,'2023-04-11',45,NULL,_binary '',NULL,'2026-12-13 15:55:13.379633','2026-12-13 15:55:13.379633'),(17,5,13,'2023-04-12',23,NULL,_binary '',NULL,'2026-12-13 15:55:13.379641','2026-12-13 15:55:13.379641'),(18,7,14,'2023-04-14',20,NULL,_binary '',NULL,'2026-12-13 15:55:13.379649','2026-12-13 15:55:13.379649');
/*!40000 ALTER TABLE `productperleverancier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('1MWX2q47JHZsjtpMsWeI4HYXlAXRmYkm5OCPO7pj',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','eyJfdG9rZW4iOiI2c0RMbVpqdm5IcUVZQTl0UXBmOWVQenZkTmF3czNqUlF5a2F6UFVxIiwidXJsIjpbXSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwXC9hbGxlcmdlbmVuP2FsbGVyZ2VlbklkPTUiLCJyb3V0ZSI6ImFsbGVyZ2VuZW4uaW5kZXgifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6M30=',1797196183);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'gebruiker',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin Jamin','admin@jamin.nl','admin','2026-12-13 13:55:52','$2y$12$B059g1Eh1Hh.rh6n6DhMmeZsDb0kdJIOqrWDzX1RUQroz6z60sEL6',NULL,'2026-12-13 13:55:54','2026-12-13 13:55:54'),(2,'Magazijnmedewerker','magazijn@jamin.nl','magazijnmedewerker','2026-12-13 13:55:54','$2y$12$mH/VTBXMsqqTbkqu1igxB.1EdfVwAL75muVJK/Sq0CAUtGBa6dmfy',NULL,'2026-12-13 13:55:54','2026-12-13 13:55:54'),(3,'Manager Jamin','manager@jamin.nl','manager','2026-12-13 13:55:54','$2y$12$./OVt4N8cOo9hvSfxEk8W.xpH3oofSXYXvCU0KvGIWFKbgUyQZQ/m',NULL,'2026-12-13 13:55:54','2026-12-13 13:55:54'),(4,'Gebruiker Jamin','gebruiker@jamin.nl','gebruiker','2026-12-13 13:55:54','$2y$12$Uaz3ZtChN2nlqkzi6dyQsOOx1wYwi2eCRbjpD1eUs/QHJ9hqqXTU2',NULL,'2026-12-13 13:55:54','2026-12-13 13:55:54');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'jamin'
--
/*!50003 DROP PROCEDURE IF EXISTS `spCountLeveranciers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCountLeveranciers`()
BEGIN
    SELECT COUNT(*) AS Totaal
    FROM   Leverancier
    WHERE  IsActief = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spGetLeverancierById` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spGetLeverancierById`(
    IN p_Id INT
)
BEGIN
    SELECT  LEVE.Id
           ,LEVE.Naam
           ,LEVE.ContactPersoon
           ,LEVE.LeverancierNummer
           ,LEVE.Mobiel
           ,CONT.Id          AS ContactId
           ,CONT.Straat
           ,CONT.Huisnummer
           ,CONT.Postcode
           ,CONT.Stad
    FROM    Leverancier AS LEVE
    INNER JOIN Contact  AS CONT ON CONT.Id = LEVE.ContactId
    WHERE   LEVE.Id = p_Id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spGetLeveranciersPaged` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spGetLeveranciersPaged`(
    IN p_Offset INT,
    IN p_Limit  INT
)
BEGIN
    SELECT  LEVE.Id
           ,LEVE.Naam
           ,LEVE.ContactPersoon
           ,LEVE.LeverancierNummer
           ,LEVE.Mobiel
    FROM    Leverancier AS LEVE
    WHERE   LEVE.IsActief = 1
    ORDER BY LEVE.Id ASC
    LIMIT   p_Limit OFFSET p_Offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spUpdateLeverancier` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spUpdateLeverancier`(
    IN p_Id                 INT,
    IN p_Naam               VARCHAR(60),
    IN p_ContactPersoon     VARCHAR(60),
    IN p_LeverancierNummer  VARCHAR(11),
    IN p_Mobiel             VARCHAR(11),
    IN p_Straat             VARCHAR(60),
    IN p_Huisnummer         SMALLINT UNSIGNED,
    IN p_Postcode           VARCHAR(6),
    IN p_Stad               VARCHAR(60)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF p_Postcode NOT REGEXP '^[1-9][0-9]{3}[A-Za-z]{2}$' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ongeldige postcode in contactgegevens';
    END IF;

    UPDATE Leverancier
    SET    Naam              = p_Naam
          ,ContactPersoon    = p_ContactPersoon
          ,LeverancierNummer = p_LeverancierNummer
          ,Mobiel            = p_Mobiel
          ,DatumGewijzigd    = SYSDATE(6)
    WHERE  Id = p_Id;

    UPDATE Contact AS CONT
    INNER JOIN Leverancier AS LEVE ON LEVE.ContactId = CONT.Id
    SET    CONT.Straat         = p_Straat
          ,CONT.Huisnummer     = p_Huisnummer
          ,CONT.Postcode       = UPPER(p_Postcode)
          ,CONT.Stad           = p_Stad
          ,CONT.DatumGewijzigd = SYSDATE(6)
    WHERE  LEVE.Id = p_Id;

    COMMIT;

    SELECT ROW_COUNT() AS Resultaat;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_CountProductenMetAllergenen` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_CountProductenMetAllergenen`(
     IN p_AllergeenId   TINYINT UNSIGNED
)
BEGIN
    SELECT  COUNT(*) AS Aantal
    FROM    ProductPerAllergeen AS PPAL
    INNER JOIN Product AS PROD
            ON PROD.Id = PPAL.ProductId
    WHERE   PPAL.IsActief = 1
      AND   PROD.IsActief = 1
      AND   (p_AllergeenId IS NULL OR p_AllergeenId = 0 OR PPAL.AllergeenId = p_AllergeenId);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_GetAllAllergenen` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GetAllAllergenen`()
BEGIN
    SELECT  ALLE.Id
           ,ALLE.Naam
           ,ALLE.Omschrijving
    FROM    Allergeen AS ALLE
    WHERE   ALLE.IsActief = 1
    ORDER BY ALLE.Naam ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_GetLeverancierByProductId` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GetLeverancierByProductId`(
     IN p_ProductId     TINYINT UNSIGNED
)
BEGIN
    SELECT  DISTINCT
            PROD.Naam              AS ProductNaam
           ,LEVE.Id                AS LeverancierId
           ,LEVE.Naam              AS LeverancierNaam
           ,LEVE.ContactPersoon
           ,LEVE.Mobiel
           ,CONT.Stad
           ,CONT.Straat
           ,CONT.Huisnummer
    FROM    ProductPerLeverancier AS PPLE
    INNER JOIN Product AS PROD
            ON PROD.Id = PPLE.ProductId
    INNER JOIN Leverancier AS LEVE
            ON LEVE.Id = PPLE.LeverancierId
    LEFT JOIN Contact AS CONT
            ON CONT.Id = LEVE.ContactId
    WHERE   PPLE.ProductId = p_ProductId
    LIMIT 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_GetProductenMetAllergenen` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GetProductenMetAllergenen`(
     IN p_AllergeenId   TINYINT UNSIGNED
    ,IN p_Offset        INT UNSIGNED
    ,IN p_Limit         INT UNSIGNED
)
BEGIN
    SELECT  PROD.Id                        AS ProductId
           ,PROD.Naam                      AS ProductNaam
           ,ALLE.Id                        AS AllergeenId
           ,ALLE.Naam                      AS AllergeenNaam
           ,ALLE.Omschrijving
           ,IFNULL(MAGA.AantalAanwezig, 0) AS AantalAanwezig
    FROM    ProductPerAllergeen AS PPAL
    INNER JOIN Product AS PROD
            ON PROD.Id = PPAL.ProductId
    INNER JOIN Allergeen AS ALLE
            ON ALLE.Id = PPAL.AllergeenId
    LEFT JOIN Magazijn AS MAGA
            ON MAGA.ProductId = PROD.Id
    WHERE   PPAL.IsActief = 1
      AND   PROD.IsActief = 1
      AND   (p_AllergeenId IS NULL OR p_AllergeenId = 0 OR PPAL.AllergeenId = p_AllergeenId)
    ORDER BY PROD.Naam ASC, ALLE.Naam ASC
    LIMIT p_Offset, p_Limit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 22:16:39
