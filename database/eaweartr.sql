-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: eawear
-- ------------------------------------------------------
-- Server version	9.3.0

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
-- Table structure for table `giderler`
--

DROP TABLE IF EXISTS `giderler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `giderler` (
  `gider_id` int NOT NULL AUTO_INCREMENT,
  `aciklama` varchar(255) DEFAULT NULL,
  `tutar` double NOT NULL,
  `gider_tarihi` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`gider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `giderler`
--

LOCK TABLES `giderler` WRITE;
/*!40000 ALTER TABLE `giderler` DISABLE KEYS */;
INSERT INTO `giderler` VALUES (1,'Çift taraflı bant ',100,'2025-09-06 07:06:09'),(2,'Yakıt',500,'2025-09-25 07:12:56'),(3,'Led',400,'2025-09-25 07:13:06');
/*!40000 ALTER TABLE `giderler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategoriler`
--

DROP TABLE IF EXISTS `kategoriler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategoriler` (
  `kategori_id` int NOT NULL AUTO_INCREMENT,
  `kategori_adi` varchar(100) NOT NULL,
  PRIMARY KEY (`kategori_id`),
  UNIQUE KEY `kategori_adi` (`kategori_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategoriler`
--

LOCK TABLES `kategoriler` WRITE;
/*!40000 ALTER TABLE `kategoriler` DISABLE KEYS */;
INSERT INTO `kategoriler` VALUES (2,'Şort'),(3,'Telefon'),(1,'Tişört');
/*!40000 ALTER TABLE `kategoriler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `raporlar`
--

DROP TABLE IF EXISTS `raporlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `raporlar` (
  `rapor_id` int NOT NULL AUTO_INCREMENT,
  `rapor_tarihi` date NOT NULL,
  `toplam_satis` decimal(10,2) DEFAULT NULL,
  `toplam_gider` decimal(10,2) DEFAULT NULL,
  `toplam_kar` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`rapor_id`),
  UNIQUE KEY `rapor_tarihi` (`rapor_tarihi`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `raporlar`
--

LOCK TABLES `raporlar` WRITE;
/*!40000 ALTER TABLE `raporlar` DISABLE KEYS */;
INSERT INTO `raporlar` VALUES (1,'2025-09-25',6700.00,900.00,2757.00),(5,'2025-09-27',2600.00,0.00,1248.00);
/*!40000 ALTER TABLE `raporlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `satislar`
--

DROP TABLE IF EXISTS `satislar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `satislar` (
  `satis_id` int NOT NULL AUTO_INCREMENT,
  `urun_id` int NOT NULL,
  `beden` varchar(5) DEFAULT NULL,
  `renk` varchar(20) DEFAULT NULL,
  `adet` int NOT NULL,
  `satis_fiyati` double NOT NULL,
  `odeme_tipi` varchar(20) DEFAULT NULL,
  `satis_tarihi` datetime DEFAULT NULL,
  PRIMARY KEY (`satis_id`),
  KEY `urun_id` (`urun_id`),
  CONSTRAINT `satislar_ibfk_1` FOREIGN KEY (`urun_id`) REFERENCES `urunler` (`urun_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `satislar`
--

LOCK TABLES `satislar` WRITE;
/*!40000 ALTER TABLE `satislar` DISABLE KEYS */;
INSERT INTO `satislar` VALUES (1,1,'XL','Mavi',1,150,'Nakit','2025-09-06 10:05:39'),(3,6,'S','Beyaz',1,400,'Nakit','2025-09-07 21:44:13'),(4,6,'M','Siyah',1,400,'Kredi Kartı','2025-09-23 12:56:22'),(8,10,'M','Beyaz Baskılı',2,500,'Nakit','2025-09-23 13:41:28'),(9,12,'M','Beyaz-Yeşil',2,400,'Kredi Kartı','2025-09-23 14:03:41'),(10,17,'S','Mavi',2,800,'Nakit','2025-09-23 14:29:17'),(11,42,'M','Lacivert',2,600,'Nakit','2025-09-24 16:16:41'),(12,52,'S','Mavi',2,450,'Nakit','2025-09-25 10:12:01'),(13,55,'XL','Mavi',2,450,'Nakit','2025-09-25 10:12:12'),(14,50,'XL','Krem',2,450,'Nakit','2025-09-25 10:12:16'),(15,49,'L','Krem',2,450,'Nakit','2025-09-25 10:12:20'),(16,56,'XXL','Mavi',2,450,'Kredi Kartı','2025-09-25 10:13:27'),(17,58,'M','Lacivert',2,700,'Kredi Kartı','2025-09-25 10:33:24'),(18,62,'L','Yeşil',1,800,'Kredi Kartı','2025-09-25 11:56:13'),(19,48,'M','Krem',1,400,'Kredi Kartı','2025-09-27 17:10:02'),(20,48,'M','Krem',1,400,'Kredi Kartı','2025-09-27 17:11:46'),(21,65,'42','Siyah-Beyaz',1,900,'Kredi Kartı','2025-09-27 17:20:54'),(22,64,'41','Gri-Beyaz',1,900,'Kredi Kartı','2025-09-27 17:22:35');
/*!40000 ALTER TABLE `satislar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `urunler`
--

DROP TABLE IF EXISTS `urunler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `urunler` (
  `urun_id` int NOT NULL AUTO_INCREMENT,
  `urun_adi` varchar(100) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `beden` varchar(20) DEFAULT NULL,
  `renk` varchar(20) DEFAULT NULL,
  `alis_fiyati` double NOT NULL,
  `stok` int NOT NULL,
  `aktif_durum` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`urun_id`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `urunler`
--

LOCK TABLES `urunler` WRITE;
/*!40000 ALTER TABLE `urunler` DISABLE KEYS */;
INSERT INTO `urunler` VALUES (1,'Nike Tech','Tişört','L','Siyah',120,2,1),(2,'Adidas','Eşofman','M','Siyah-Beyaz Çizgili',250,5,1),(6,'Polo ','Tişört','L','Siyah',120,0,1),(7,'Lacoste','Tişört','L','Beyaz',130,2,1),(10,'Polo Ayıcık','Tişört','M','Beyaz Baskılı',140,0,1),(11,'Polo Ayıcık','Tişört','XL','Siyah Baskılı',140,2,1),(12,'Lacoste Polo','Tişört','M','Beyaz-Yeşil',120,0,1),(13,'Lacoste Polo','Tişört','L','Beyaz-Yeşil',120,2,1),(14,'Lacoste Polo','Tişört','XL','Beyaz-Yeşil',120,2,1),(17,'Ralph Lauren','SweatShirt','S','Mavi',300,0,1),(18,'Ralph Lauren','SweatShirt','M','Beyaz',300,2,1),(19,'Ralph Lauren','SweatShirt','L','Mavi',300,2,0),(20,'Ralph Lauren','SweatShirt','XL','Mavi',300,2,1),(21,'Ralph Lauren','SweatShirt','XXL','Mavi',300,2,1),(28,'Lacoste Örme ','SweatShirt','S','Beyaz',300,2,1),(29,'Lacoste Polo','Tişört','S','Siyah',120,1,1),(31,'Lacoste Çizgili','Eşofman','L','Siyah',400,2,1),(37,'Lacoste Çizgili','Eşofman','XXL','Beyaz',300,2,1),(38,'Lacoste Çizgili','Eşofman','XXL','Yeşil-Mavi',300,2,1),(42,'Lacoste V yaka','Tişört','M','Lacivert',130,0,1),(44,'Tommy Hilfiger','Eşofman','XL','Açık Mavi',400,2,1),(47,'Zara','Tişört','S','Krem',200,2,1),(48,'Zara','Tişört','M','Krem',200,0,1),(49,'Zara','Tişört','L','Krem',200,0,1),(50,'Zara','Tişört','XL','Krem',200,0,1),(51,'Zara','Tişört','XXL','Krem',200,2,1),(52,'Zara','Tişört','S','Mavi',200,0,0),(53,'Zara','Tişört','M','Mavi',200,2,1),(54,'Zara','Tişört','L','Mavi',200,2,1),(55,'Zara','Tişört','XL','Mavi',200,0,0),(56,'Zara','Tişört','XXL','Mavi',200,0,1),(57,'US Polo','Eşofman','S','Bordo',350,2,1),(58,'US Polo','Eşofman','M','Lacivert',350,0,1),(59,'Zara V Yaka','Tişört','L','Siyah',300,2,0),(62,'Tommy Hilfiger','SweatShirt','L','Yeşil',250,1,1),(63,'Yeni Ürün','Kemer','S','Beyaz',0,0,0),(64,'Nike Dunk','Ayakkabı','41','Gri-Beyaz',450,0,0),(65,'Nike Dunk','Ayakkabı','42','Siyah-Beyaz',450,0,0);
/*!40000 ALTER TABLE `urunler` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-27 18:34:14
