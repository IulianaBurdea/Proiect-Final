CREATE DATABASE  IF NOT EXISTS `shop_online_manager_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `shop_online_manager_db`;
-- MySQL dump 10.13  Distrib 8.0.40, for macos14 (x86_64)
--
-- Host: localhost    Database: shop_online_manager_db
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `commands`
--

DROP TABLE IF EXISTS `commands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commands` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `details` text NOT NULL,
  `payment_status` enum('CANCELLED','CONFIRMED','PENDING','REJECTED') DEFAULT NULL,
  `total` double NOT NULL,
  `customer_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK2q4ikcys21qcquhxcxsjajm56` (`customer_id`),
  CONSTRAINT `FK2q4ikcys21qcquhxcxsjajm56` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commands`
--

LOCK TABLES `commands` WRITE;
/*!40000 ALTER TABLE `commands` DISABLE KEYS */;
/*!40000 ALTER TABLE `commands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commands_products`
--

DROP TABLE IF EXISTS `commands_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commands_products` (
  `command_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  KEY `FKql5521art8gmvf5ylg7ca427s` (`product_id`),
  KEY `FK45hfrj12aky6jkdkwbim2c707` (`command_id`),
  CONSTRAINT `FK45hfrj12aky6jkdkwbim2c707` FOREIGN KEY (`command_id`) REFERENCES `commands` (`id`),
  CONSTRAINT `FKql5521art8gmvf5ylg7ca427s` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commands_products`
--

LOCK TABLES `commands_products` WRITE;
/*!40000 ALTER TABLE `commands_products` DISABLE KEYS */;
/*!40000 ALTER TABLE `commands_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `images`
--

DROP TABLE IF EXISTS `images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `image_url` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `images`
--

LOCK TABLES `images` WRITE;
/*!40000 ALTER TABLE `images` DISABLE KEYS */;
INSERT INTO `images` VALUES (1,'https://www.spinmaster.com/static/9a69aef63b877b64074c5458f6a3b8d5/lez4cjez0kceit1pltzm.jpg'),(2,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/s/0/s00061061_0050211610611_masina_de_teren_4x4_cu_telecomanda_new_bright_snake_bite_1_.jpg'),(3,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/s/0/s01025053_8005125250530_1_.jpg'),(4,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/n/0/n00028683_8001011286836_1_.jpg'),(5,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/n/0/n00028683_8001011286836_3_.jpg'),(6,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/6/4/6422324034204_srtv0390-1_001_tricicleta_transformabila_in_bicicleta_1_.jpg'),(7,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/6/4/6422324034204_srtv0390-1_001_tricicleta_transformabila_in_bicicleta_2_.jpg'),(8,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/s/0/s00035545_8005125355457_4_.jpg'),(9,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/2/0/2062k_s00004555_rosu_1_.jpg'),(10,'https://noriel.ro/media/catalog/product/cache/c682e6120e627a95f4ce21a5b384118b/1/0/105733289_001_papusa_steffi_love_cu_accesorii_de_vacanta_travel_fun_1_.jpg');
/*!40000 ALTER TABLE `images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `deleted` bit(1) NOT NULL,
  `description` text NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,_binary '\0','Perfecta pentru dezvoltarea limbajului si a coordonarii motorii, Dance with Me Dora este un cadou ideal pentru micii exploratori care iubesc muzica, miscarea si povestile cu Dora Exploratoarea.  Inaltime papusa: 30 cm','Papusa Dora Exploratoarea',349.99),(2,_binary '\0','Masina 4×4 RC Snake Bite la scara 1:10 are un design detaliat reprezentand cel mai nou membru al echipei BigFoot! Aceasta masina Snake Bite Monster Truck cu functii complete este echipata cu anvelope de cauciuc supradimensionate si lumini LED pentru a putea lumina drumurile dificile! ','Masina de teren 4x4 cu telecomanda',599.99),(3,_binary '\0','Alatura-te lui Mickey, Minnie, Donald si prietenii lor intr-o aventura plina de voie buna cu acest puzzle Clementoni de 104 piese! Inspirat din universul Disney Junior, puzzle-ul este ideal pentru copiii care adora personajele clasice Disney si isi doresc o activitate distractiva si educativa.','Puzzle Disney Junior',49.99),(4,_binary '\0','Descopera magia aventurii pe doua roti cu trotineta pliabila din aluminiu Mondo, inspirata de indragitul univers Disney Frozen II! Aceasta trotineta este perfecta pentru copiii care adora sa exploreze lumea inconjuratoare si sa se bucure de distractie in aer liber alaturi de personajele lor preferate din Frozen II.','Trotineta pliabila din aluminiu',249.99),(5,_binary '\0','Tricicleta pentru copii mici are un cadru rezistent din otel, roti mari si pline, silentioase ce face tricicleta utilizabila atat in in interior cat si in exterior. Manerele si scaunul sunt moi si confortabile.','Tricicleta transformabila in bicicleta fara pedale',119.99),(6,_binary '\0','Pregateste-te pentru un strop de distractie si culoare cu puzzle-ul The Funny Dalmatian de la Clementoni! Cu 500 de piese si o imagine adorabila a unui dalmatian simpatic „pictat” in culori vesele, acest puzzle combina umorul si creativitatea intr-o experienta relaxanta si captivanta.','Puzzle The Funny Dalmatian',19.99),(7,_binary '\0','Cu o lungime impresionanta de 74 cm, aceasta barca de curse redefineste performanta pe apa, oferind o experienta plina de adrenalina pentru toti pasionatii, indiferent de nivelul de experienta.','Barca cu telecomanda',449.99),(8,_binary '\0','Faceti cunostinta cu Lola, papusa fermecatoare din lemn, realizata manual cu drag, pentru a locui in casa de papusi Mulberry. Lola este creata din lemn de cauciuc provenit din surse sustenabile, poate sta singura in picioare si are brate si picioare mobile, oferindu-i flexibilitate.','Papusa Lola',299.99);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_images`
--

DROP TABLE IF EXISTS `products_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_images` (
  `product_id` bigint NOT NULL,
  `images_id` int NOT NULL,
  UNIQUE KEY `UK68u3rm4tfmsixwa8nyfjg36xa` (`images_id`),
  KEY `FKgt41wyswrex82sy6iwdup2eak` (`product_id`),
  CONSTRAINT `FK1y02706a7p37urafhqnn3c0l9` FOREIGN KEY (`images_id`) REFERENCES `images` (`id`),
  CONSTRAINT `FKgt41wyswrex82sy6iwdup2eak` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_images`
--

LOCK TABLES `products_images` WRITE;
/*!40000 ALTER TABLE `products_images` DISABLE KEYS */;
INSERT INTO `products_images` VALUES (1,1),(2,2),(3,3),(4,4),(4,5),(5,6),(5,7),(6,8),(7,9),(8,10);
/*!40000 ALTER TABLE `products_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` text NOT NULL,
  `deleted` bit(1) NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `user_role` enum('ADMIN','CUSTOMER') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin',_binary '\0','admin@admin.com','admin','$2a$10$1oOwyRhYqF.4tsV3.DsMnOgSVku8ZroBMY57uvQ5jshQg5cT2MEJi','0712345678','CUSTOMER');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'shop_online_manager_db'
--

--
-- Dumping routines for database 'shop_online_manager_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-07 11:46:23
