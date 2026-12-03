-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom037
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_userpassword` varbinary(255) NOT NULL,
  `admin_useraddress` tinytext NOT NULL,
  `admin_profile_image` varchar(20) DEFAULT NULL,
  `admin_phone_no` varchar(12) DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary 'öç¿ª\„\ÒéP $LÜA$','Anusha','anusha@codegnan.com',_binary '$2b$12$WAYAz7A7Ogmf2bb0QB4OW.1XDVX3L.LBzzzPlguAk/jFeAbiX50cO','ABC Colony vijayawada',NULL,NULL,NULL,NULL,'active'),(_binary '¢°Ÿ°\‰∑\Òè] $LÜA$','manmohan','miryalkarmanmohan007@gmail.com',_binary '$2b$12$2t4RlHoolM/Mox4ERV054e3jLtM9LO1Q70qdh.f/xKBNVDgFyf5I6','abc colony',NULL,NULL,NULL,NULL,'active'),(_binary '\ŸG¶\‰∞\Òè] $LÜA$','siri','atlurisiri2005@gmail.com',_binary '$2b$12$GjVRcR.foluuio9kIL.rm.iweaVxJcAhj3I/XhOw1m5KdqmY47c5e','abc colony',NULL,NULL,'Z7cH1c','2026-11-20 12:47:07','inactive');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` longtext,
  `item_description` longtext,
  `item_about` longtext,
  `item_price` decimal(20,4) NOT NULL,
  `item_stock` int unsigned DEFAULT '1',
  `item_imagename` varchar(20) NOT NULL,
  `item_category` enum('home_appliences','fashion','toys','Electronics','sports','grocery') DEFAULT NULL,
  `added_by` binary(16) NOT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_imagename` (`item_imagename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '4i\Óé\Á\Œ\Ò¥: $LÜA$','TOYTONIC R','Here\'s a quick summary of what it offers:\r\n‚Ä¢\r\n400 games pre-loaded ‚Äî arcade, racing, adventure, puzzle, and sports classics\r\n‚Ä¢\r\n3.5-inch LCD screen with a compact, pocket-sized design\r\n‚Ä¢\r\nTV Output via AV cable ‚Äî connect to your TV for big-screen retro gaming\r\n‚Ä¢\r\nTwo-player support with external controller compatibility','About this item\r\n400-in-1 Retro Gaming Library Pre-loaded with 400 classic arcade, racing, adventure, puzzle, and sports games, offering a nostalgic handheld gaming experience for kids and adults alike.',597.0000,2,'E9cB4c.png','toys',_binary 'öç¿ª\„\ÒéP $LÜA$'),(_binary 'MEÑ\Ì\Á\œ\Ò¥: $LÜA$','GoSriKi Women\'s Viscose Printed Straight Kurta with Pant and Dupatta | Ethnic Kurta Set for Women Stylish Indian Traditional Suit Set Designer Ethnic Outfit Clothing Wear','Colour	Rust\r\nPattern	Floral\r\nSleeve Type	3/4 Sleeve\r\nBottom Style	Straight, Pants\r\nStyle Name	Straight\r\nNeck Style	V-Slit Round Neck\r\nDesign Name	Printed\r\nFit Type	Regular\r\nOccasion	Anniversary, Bachelor Party, Birthday, Diwali, Holi\r\nClosure Type	Pull On','About this item\r\nPremium Viscose Fabric: Crafted from quality viscose fabric, this kurta set for women offers a soft texture, breathable comfort and graceful drape. The lightweight construction enhances ease of movement while maintaining a refined ethnic appearance, making it suitable for extended wear with lasting comfort.',739.0000,0,'G1tL2d.png','fashion',_binary 'öç¿ª\„\ÒéP $LÜA$'),(_binary 'ûPm\–\Á\“\Ò¥: $LÜA$','The Better Home Fumato Mini Personal Clip Rechargeable Fan 10 W | 3 Speed USB C Charging | BLDC Silent Motor | 2000 mAh Battery | Up to 6 Hour Backup | Pastel Blue','Long Lasting Battery | Built in 2000 mAh rechargeable battery provides up to 6 hours of backup on a full charge\r\nBLDC Silent Motor | Energy efficient motor delivers smooth airflow with low noise, ideal for work, study, or sleep\r\nUSB C Charging & Portable | Convenient USB C cable charging with lightweight compact design makes it perfect for travel, office, and home use\r\nStrong Clip On Design | Secure clip base attaches easily to desks, beds, tables, strollers, or shelves for convenient hands free cooling anywhere\r\n‚Ä∫ See more product details\r\n','About this item\r\n3 Adjustable Speed Modes | Choose from three airflow levels to suit your comfort, from gentle breeze to powerful cooling',999.0000,2,'V7xI9r.png','Electronics',_binary 'öç¿ª\„\ÒéP $LÜA$'),(_binary '\’\∆\“\ƒ\Á\Œ\Ò¥: $LÜA$','Slurrp Farm Choco Crunch Chocolate Cereal | No Maida, No Refined Sugar, No Added Colour | Ragi Stars and Moons | Healthy Breakfast for Kids | 300 g','A few other highlights from the product page:\r\n‚Ä¢\r\nNo maida, refined sugar, wheat flour, or palm oil\r\n‚Ä¢\r\nSweetened with raw unrefined sugar\r\n‚Ä¢\r\nGluten-free millets as the base\r\n‚Ä¢\r\nNo preservatives, artificial flavours, or colours','About this item\r\nNo maida, refined sugar, wheat flour and palm oil\r\nHealthy and nourishing solid breakfast for the little ones that makes milk chocolaty and delicious',299.0000,2,'J1gL2w.png','grocery',_binary 'öç¿ª\„\ÒéP $LÜA$');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_details_id` int NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `itemname` longtext,
  `itemprice` decimal(10,2) DEFAULT NULL,
  `itemquantity` int DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `itemcategory` enum('home_appliences','fashion','toys','Electronics','sports','grocery') DEFAULT NULL,
  `itemimage` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_details_id`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,_binary 'MEÑ\Ì\Á\œ\Ò¥: $LÜA$','GoSriKi Women\'s Viscose Printed Straight Kurta with Pant and Dupatta | Ethnic Kurta Set for Women Stylish Indian Traditional Suit Set Designer Ethnic Outfit Clothing Wear',739.00,2,1478.00,'fashion','G1tL2d.png'),(2,1,_binary '4i\Óé\Á\Œ\Ò¥: $LÜA$','TOYTONIC R',597.00,1,597.00,'toys','E9cB4c.png'),(3,2,_binary '4i\Óé\Á\Œ\Ò¥: $LÜA$','TOYTONIC R',597.00,2,1194.00,'toys','E9cB4c.png'),(4,2,_binary 'MEÑ\Ì\Á\œ\Ò¥: $LÜA$','GoSriKi Women\'s Viscose Printed Straight Kurta with Pant and Dupatta | Ethnic Kurta Set for Women Stylish Indian Traditional Suit Set Designer Ethnic Outfit Clothing Wear',739.00,1,739.00,'fashion','G1tL2d.png'),(5,3,_binary '\’\∆\“\ƒ\Á\Œ\Ò¥: $LÜA$','Slurrp Farm Choco Crunch Chocolate Cereal | No Maida, No Refined Sugar, No Added Colour | Ragi Stars and Moons | Healthy Breakfast for Kids | 300 g',299.00,1,299.00,'grocery','J1gL2w.png');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(255) DEFAULT NULL,
  `razorpay_paymentid` varchar(255) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `delivery` int DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `sub_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(10) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_U5ViwJy4rrAcFa','pay_U5VjHXIVHNqGcU',2218.7500,40,103.75,_binary '\ﬁ\˜\Ë§\Ò¥: $LÜA$',2075.0000,'paid','2026-11-28 12:51:00'),(2,'order_U5Vp3UGId5EJiI','pay_U5VpleeSSU1zzr',2069.6500,40,96.65,_binary '\ﬁ\˜\Ë§\Ò¥: $LÜA$',1933.0000,'paid','2026-11-28 12:57:07'),(3,'order_U75iXactwZDxvA','pay_U75jJGA6PxZ9Sl',353.9500,40,14.95,_binary '\ﬁ\˜\Ë§\Ò¥: $LÜA$',299.0000,'paid','2026-12-02 12:42:57');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `useraddress` varchar(70) NOT NULL,
  `userphone` varchar(20) DEFAULT NULL,
  `userpassword` varbinary(255) NOT NULL,
  `usergender` enum('Male','Female','others') DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('inactive','active') DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `userphone` (`userphone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary '\ﬁ\˜\Ë§\Ò¥: $LÜA$','siri','atlurisiri2005@gmail.com','abc colony','1234567890',_binary '$2b$12$AGSR2Qx6ZbTe.rXheJDXQOmpggSDsEMZGFR1uNQWepAZUxmohGoki','Female',NULL,NULL,'active'),(_binary 'Y\Ï\‹\n\Ó\Â\Òòˇ $LÜA$','anusha','anusha@codegnan.com','abc colony','1212121212',_binary '$2b$12$UJb7wLrdKZFH0Yd2CenDsOlfyAyGinoy/cjTkiCWdOrHntR1PD6Je','Female',NULL,NULL,'active');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 12:59:23
