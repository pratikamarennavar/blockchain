-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: tn_land_registry
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `lands`
--

DROP TABLE IF EXISTS `lands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lands` (
  `id` int NOT NULL AUTO_INCREMENT,
  `seller_id` int NOT NULL,
  `owner_name` varchar(150) DEFAULT NULL,
  `owner_mobile` varchar(20) DEFAULT NULL,
  `owner_count` int NOT NULL DEFAULT '1',
  `land_id` varchar(50) NOT NULL,
  `district` varchar(100) NOT NULL,
  `state` varchar(100) DEFAULT NULL,
  `taluk` varchar(100) NOT NULL,
  `village` varchar(100) NOT NULL,
  `survey_number` varchar(50) NOT NULL,
  `subdivision_number` varchar(50) DEFAULT NULL,
  `area` decimal(10,2) NOT NULL,
  `area_unit` varchar(20) NOT NULL DEFAULT 'ACRES',
  `sale_amount` decimal(15,2) DEFAULT NULL,
  `land_type` varchar(100) NOT NULL,
  `usage_type` varchar(100) NOT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `document_hash` varchar(255) DEFAULT NULL,
  `document_path` varchar(255) DEFAULT NULL,
  `verification_status` enum('PENDING','VERIFIED','REJECTED') NOT NULL DEFAULT 'PENDING',
  `verified_by` int DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `current_owner_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `number_of_owners` int NOT NULL DEFAULT '1',
  `land_amount` decimal(15,2) DEFAULT NULL,
  `blockchain_land_id` bigint DEFAULT NULL,
  `blockchain_tx_hash` varchar(100) DEFAULT NULL,
  `blockchain_block_number` bigint DEFAULT NULL,
  `blockchain_network` varchar(50) DEFAULT NULL,
  `registration_number` varchar(100) DEFAULT NULL,
  `registration_date` date DEFAULT NULL,
  `address` text,
  `pincode` varchar(10) DEFAULT NULL,
  `description` text,
  `owner_names` json DEFAULT NULL,
  `wallet_address` varchar(42) DEFAULT NULL,
  `land_images` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `land_id` (`land_id`),
  KEY `fk_land_seller` (`seller_id`),
  KEY `fk_land_owner` (`current_owner_id`),
  KEY `fk_land_verifier` (`verified_by`),
  CONSTRAINT `fk_land_owner` FOREIGN KEY (`current_owner_id`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_land_seller` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_land_verifier` FOREIGN KEY (`verified_by`) REFERENCES `admins` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lands`
--

LOCK TABLES `lands` WRITE;
/*!40000 ALTER TABLE `lands` DISABLE KEYS */;
INSERT INTO `lands` VALUES (1,3,'Savita Marennavar','8722558841',1,'KA-LAND-2001','Bengaluru Urban',NULL,'Anekal','Jigani','142/3B','101/2A',1.20,'ACRES',324999.95,'Agricultural','Agriculture',12.76880000,77.74990000,'a65477742aca4909db7992d34ff99f2f030dedfc95c8eca53bcc29648cd0cfe6','/uploads/land-documents/1788065086835-772188.pdf','VERIFIED',1,'2026-08-30 04:46:00',7,'2026-08-30 04:44:46','2026-09-28 16:53:58',1,NULL,8,'0x7dc172220e2059010c1c3028497803d7bcd1c40face19cc3140268b883af1ebf',26,'Ganache Local',NULL,NULL,NULL,NULL,NULL,NULL,'0x54c0870268f7c15e229d38f213419792d19ce7fc',NULL),(2,3,'Savita Marennavar','8722558863',1,'LAND-KA-BGM-0001','Belagavi','Karnataka','Hukkeri','Hukkeri','45/2A','2A',2.50,'ACRES',1250000.00,'Agricultural','Agriculture',16.15000000,74.60000000,'a65477742aca4909db7992d34ff99f2f030dedfc95c8eca53bcc29648cd0cfe6','/uploads/land-documents/1788664862953-578467.pdf','VERIFIED',1,'2026-09-06 03:21:15',7,'2026-09-06 03:21:03','2026-09-28 09:30:06',1,1250000.00,7,'0x4f6c08af32478146aa62bfab465a014cdf5f1875b646ba7e6529c67ce2e966bf',23,'Ganache Local','REG-KA-BGM-2026-0001','2026-09-06','Survey No. 45/2A, Hukkeri Village, Hukkeri Taluk, Belagavi District, Karnataka – 591000','591000','Agricultural land measuring 2.50 acres situated at Samplegaon Village, Hukkeri Taluk, Belagavi District, Karnataka, under Survey No. 45/2A. The property is intended for agricultural use and is submitted for ownership and land-record verification.','[\"Pratika Marennavar\"]','0x54c0870268f7c15e229d38f213419792d19ce7fc',NULL),(3,3,'Savita Marennavar','8765432109',1,'LAND-KA-BGM-0002','Belagavi','Karnataka','Chikkodi','Greenfield','78/3B','3B',1.75,'ACRES',1875000.00,'Residential','Residential',16.43000000,74.59000000,'a65477742aca4909db7992d34ff99f2f030dedfc95c8eca53bcc29648cd0cfe6','/uploads/land-documents/1788669451489-311787.pdf','VERIFIED',1,'2026-09-06 08:30:00',7,'2026-09-06 04:37:31','2026-09-26 12:28:41',1,1875000.00,6,'0x9f1c6523db26bb6c101f727491bd3c66c83a44924255a7f526a9aaee55776a7d',21,'Ganache Local','REG-KA-BGM-2026-0002','2026-09-06','Survey No. 78/3B, Greenfield Village, Chikkodi Taluk, Belagavi District, Karnataka – 591201','591201','Residential land measuring 1.75 acres situated at Greenfield Village, Chikkodi Taluk, Belagavi District, Karnataka, under Survey No. 78/3B. The property is intended for residential development and has been submitted for land and ownership verification.','[\"Amit Desai\"]','0x54c0870268f7c15e229d38f213419792d19ce7fc',NULL),(4,3,'Vijay Kulkarni','7654321098',1,'LAND-KA-BGM-0003','Belagavi','Karnataka','Gokak','Shantinagar','112/4A','4A',3.00,'ACRES',2150000.00,'Agricultural','Agriculture',16.17000000,74.83000000,'a65477742aca4909db7992d34ff99f2f030dedfc95c8eca53bcc29648cd0cfe6','/uploads/land-documents/1788873125282-54970.pdf','VERIFIED',1,'2026-09-21 13:42:51',3,'2026-09-08 13:12:05','2026-09-23 13:28:23',1,2150000.00,3,'0x7f3e777e8b1e71f0d4284426fa4191912916a2fa5081d44de0a09b7bba5db7fd',6,'Ganache Local','REG-KA-BGM-2026-0003','2026-09-08','Survey No. 112/4A, Shantinagar Village, Gokak Taluk, Belagavi District, Karnataka – 591307','591307','Agricultural land measuring 3.00 acres situated at Shantinagar Village, Gokak Taluk, Belagavi District, Karnataka, under Survey No. 112/4A. The property is intended for agricultural use and has been submitted for ownership and land-record verification.','[\"Vijay Kulkarni\"]','0x3407a5bdf2b1f31a2f202f81969323180368d490',NULL),(5,3,'Savita Marennavar','9876501234',1,'LAND-DEMO-001','Dharwad','Karnataka','Dharwad','Narendra','DW-2026-1045','1045/2A',2400.00,'SQ_FT',2400000.00,'Residential','Residential',15.45890000,75.00780000,'552457d6b056c30bb5f9821a888d8058f18044989dd405dafff83f74333d6101','/uploads/land-documents/1790612825292-718700.pdf','VERIFIED',1,'2026-09-29 02:47:09',7,'2026-09-28 16:27:05','2026-10-17 12:48:53',1,2400000.00,9,'0x9940317f774712950682daf824afedbe97811778c27e0876d17efc88878262fc',34,'Ganache Local','REG-DWD-2026-00127','2026-09-28','Survey No. 1045/2A, Narendra Village, Dharwad Taluk, Dharwad District, Karnataka – 580005','580005','Residential property measuring 2400 sq.ft, located at Survey No. 1045/2A, Narendra Village, Dharwad Taluk, Dharwad District, Karnataka.','[\"Rahul Patil\"]','0x54c0870268f7c15e229d38f213419792d19ce7fc',NULL),(6,3,'Rahul Sharma','9000000734',1,'LR-2026-0734','Pune','Maharashtra','Haveli','Wagholi','214/5C','5C',2.25,'ACRES',2000000.00,'Residential','Residential',NULL,NULL,'58142abf261968f07ed6d7c049e3e0db7a203d795c224e74a5053946a887b1ff','/uploads/land-documents/1791382210732-245041.pdf','VERIFIED',1,'2026-10-07 14:11:04',3,'2026-10-07 14:10:10','2026-10-07 14:11:59',1,2000000.00,10,'0x009f42868e9ca4d0735a58c83432417030d251d221a8ec9f8b25a1914bb2ee96',28,'Ganache Local','REG-73426','2026-10-07','18, Green Valley Road, Wagholi, Haveli, Pune, Maharashtra','412207','esidential land parcel with road access and basic utilities.','[\"Rahul Sharma\"]','0x3407a5bdf2b1f31a2f202f81969323180368d490',NULL),(7,3,'Savita Marennavar','8722556596',1,'LAND-1002','VIJAYAPURA','Karnataka','VIJAYAPURA','HONAWAD','178/2A','2A',1200.00,'SQ_FT',800000.00,'Residential','Residential',NULL,NULL,'58142abf261968f07ed6d7c049e3e0db7a203d795c224e74a5053946a887b1ff','/uploads/land-documents/1791696781797-471825.pdf','VERIFIED',1,'2026-10-11 05:33:34',7,'2026-10-11 05:33:02','2026-10-27 07:20:45',1,800000.00,11,'0x808354684753adb99f70f23d307ab24ee50006443af41cbe00c622419965e2f2',47,'Ganache Local','REG-2006-TEST-1002','2026-10-11','plot no .25,honawad village,vijayapura taluk,vijayapura district,krantaka-586119','586119','Residential plot suitable for house construction','[\"Suresh Desai\"]','0x54c0870268f7c15e229d38f213419792d19ce7fc',NULL),(8,3,'Savita Marennavar','8722558841',1,'tn-land-0001','ballari','Karnataka','ballari','hosahalli','test-sur-2026-001','101/A1',2.50,'ACRES',1200000.03,'Agricultural','Agriculture',15.13940000,76.92140000,'e3b70a89b85f5114439d70806b08ad3c2675d49768ca09e48a570ece7bd87e28','/uploads/land-documents/1792242038248-582720.pdf','VERIFIED',1,'2026-10-17 13:00:58',7,'2026-10-17 13:00:39','2026-10-22 13:17:19',1,1200000.03,12,'0x3b6c5ca95c99e8d8489befa26b5c1894716a044ee52455d46c959d0d8cea087a',38,'Ganache Local','demo-reg-2026-001','2026-10-17','hosahalli,ballari,karnataka','583101','fictional agricultural parcel land','[\"Ramesh Kumar\"]','0x54c0870268f7c15e229d38f213419792d19ce7fc',NULL),(9,3,'Ananya Rao','9823654125',1,'TN-LAND-0002','Ballari','Karnataka','Siruguppa','Demo Nagar (fictional)','TEST-SUR-2026-002','202/2B',2400.00,'SQ_FT',850000.00,'Residential','Residential',15.63000000,76.89000000,'cd701225a7f252ca253ef6d873f0192d266a27c3cde67fd2a6eed32aafeedf09','/uploads/land-documents/1792996381195-747336.pdf','VERIFIED',1,'2026-10-26 06:33:36',3,'2026-10-26 06:33:01','2026-10-26 06:35:34',1,850000.00,13,'0x0ef9f7aacebfa099cd18880a43609f60016ae172e3e261669e2839124052cf0f',39,'Ganache Local','DEMO-REG-2026-002','2026-10-10','Demo Residential Plot 2, Demo Nagar, Siruguppa Taluk, Ballari District,\r\nKarnataka','583121','Fictional residential plot for testing form validation and admin review.','[\" Ananya Rao \"]','0x3407a5bdf2b1f31a2f202f81969323180368d490',NULL),(10,3,'Meena Desai','9814140264',1,'DEMO-LAND-0004','Belagavi','Karnataka','Belagavi','Lakshmipur','TEST-SUR-2026-004','7/4D',1800.00,'SQ_FT',2400000.00,'Commercial','Commercial',15.84970000,74.49770000,'a49b8560309145082e00ffccfbaab22c681d4ed00830faae0940ee50e8134b07','/uploads/land-documents/1792997631089-619001.pdf','VERIFIED',1,'2026-10-27 07:16:38',3,'2026-10-26 06:53:51','2026-10-27 07:17:39',1,2400000.00,14,'0x9b0f5054ca2b52263603386648681d505da6b85a08dfd70cf1c58241e970d0b0',44,'Ganache Local','DEMO-REG-2026-004','2026-10-20','Demo Parcel 2, Chandapur Village, Vijayapura, Karnataka','586000','Fictional commercial plot for testing land registration, listing, and\r\nbuyer-request workflows.','[\"Meena Desai \"]','0x3407a5bdf2b1f31a2f202f81969323180368d490',NULL);
/*!40000 ALTER TABLE `lands` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-23 11:40:42
