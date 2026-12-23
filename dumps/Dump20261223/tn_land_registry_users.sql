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
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `address` text,
  `government_id` varchar(100) DEFAULT NULL,
  `kyc_status` enum('PENDING','VERIFIED','REJECTED') DEFAULT 'PENDING',
  `password_hash` varchar(255) NOT NULL,
  `role` enum('SELLER','BUYER') NOT NULL,
  `verification_status` enum('PENDING','VERIFIED','REJECTED') NOT NULL DEFAULT 'PENDING',
  `wallet_address` varchar(42) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Test Seller','seller@test.com','9876543210',NULL,NULL,'PENDING','$2b$12$Qulka46HvqyjkOBmMXGfVewn4aTx/3MctfG8EZYNZcWaXEkHP7znO','SELLER','VERIFIED','0x1234567890123456789012345678901234567890','2026-08-17 10:43:05','2026-08-17 15:49:18'),(2,'Test Buyer','buyer@test.com','9876543211',NULL,NULL,'PENDING','$2b$12$NoHm3PXPI5BcT0qWST1wIeZrkGsRuUPQ8MvaowSA2oZg91ipFMvtu','BUYER','VERIFIED','0x2234567890123456789012345678901234567890','2026-08-17 12:34:10','2026-08-17 15:50:02'),(3,'Pratika Marennavar','marennavarpattu0@gmail.com','8722558847','at post:yelimunoli,tq:hukkeri,dis:belagavi pincode:591309',NULL,'PENDING','$2b$12$FF5fr96TurZhvWJ9vO6ZJOqEEJLFv2quctHpomtWuYcW8A1o2UUDi','SELLER','VERIFIED','0x3407a5bdf2b1f31a2f202f81969323180368d490','2026-08-20 13:54:11','2026-09-23 10:25:56'),(4,'Pratiksha Marennavar','marennavar@gmail.com','8722558841',NULL,NULL,'PENDING','$2b$12$A38sptraGA14x0e22sHITeVYnGdwljrf87Ff6iZlnTDObklMv9bm6','SELLER','VERIFIED',NULL,'2026-08-21 02:14:55','2026-08-21 03:06:14'),(5,'Pratika','marennavarp@gmail.com','7896321453',NULL,NULL,'PENDING','$2b$12$ueSDA9HIllUYPFZhKy9bNuf7jjn2ruvYYjbi8O7h2Oi0.jiwlyhIC','SELLER','VERIFIED',NULL,'2026-08-21 09:12:10','2026-08-21 09:12:44'),(6,'Anuradha K','anuradha@gmail.com','9874563252','yellimunoli,tq:hukkeri,dis:belagavi,pincode:591309','872564598215','PENDING','$2b$12$lxuEeDdCJSCGBkmv1GD/C.N8//isudxRYe4YS/aLWfglBtNth1TE6','SELLER','VERIFIED',NULL,'2026-08-24 14:53:28','2026-08-24 14:53:43'),(7,'Savita Marennavar','marennavarsavit@gmail.com','8792382536','',NULL,'PENDING','$2b$12$Oc/ULqN9yslpHlI/u5ADmuRk.TfPcAw.rWYC0WnwtGWE793KiC6FS','BUYER','VERIFIED','0x54c0870268f7c15e229d38f213419792d19ce7fc','2026-09-12 06:43:57','2026-09-26 05:39:57'),(8,'Rahul Sharma','rahulsharma@gmail.com','9876543210',NULL,NULL,'PENDING','$2b$12$6zQCkKOGRqiRid7RQPGwI.F3oJ4KhUYABYh2n8H3mSf4U1SEEW4J.','BUYER','VERIFIED',NULL,'2026-09-22 13:34:45','2026-09-22 13:35:00');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-23 11:40:40
