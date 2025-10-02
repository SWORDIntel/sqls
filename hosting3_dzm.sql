/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.13-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: hosting3_dzm
-- ------------------------------------------------------
-- Server version	10.11.13-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `hosting3_dzm`
--


--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(250) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` (`id`, `name`) VALUES (12,'Anti Mosquito Screen / Insect Screen Doors & Windows'),
(13,'Security Mesh Screen for Doors & Windows'),
(14,'Solid Aluminium Grille with Mosquito Netting'),
(16,'Others');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  `email` varchar(250) NOT NULL,
  `phone` varchar(32) NOT NULL,
  `subject` varchar(250) NOT NULL,
  `message` text NOT NULL,
  `date_created` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact`
--

LOCK TABLES `contact` WRITE;
/*!40000 ALTER TABLE `contact` DISABLE KEYS */;
INSERT INTO `contact` (`id`, `name`, `email`, `phone`, `subject`, `message`, `date_created`) VALUES (0,'ddd','aku@yopmail.com','24141411','sfsfs','sgsgsg','2017-05-22 19:54:34');
/*!40000 ALTER TABLE `contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `desc_photos`
--

DROP TABLE IF EXISTS `desc_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `desc_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `photo_id` varchar(32) NOT NULL,
  `main` varchar(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `desc_photos`
--

LOCK TABLES `desc_photos` WRITE;
/*!40000 ALTER TABLE `desc_photos` DISABLE KEYS */;
INSERT INTO `desc_photos` (`id`, `product_id`, `photo_id`, `main`) VALUES (2,1632,'371357','0');
/*!40000 ALTER TABLE `desc_photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_categories`
--

DROP TABLE IF EXISTS `job_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(250) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_categories`
--

LOCK TABLES `job_categories` WRITE;
/*!40000 ALTER TABLE `job_categories` DISABLE KEYS */;
INSERT INTO `job_categories` (`id`, `name`) VALUES (5,'Category 1'),
(6,'Category 2'),
(7,'Category 3'),
(12,'Category 4');
/*!40000 ALTER TABLE `job_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_references`
--

DROP TABLE IF EXISTS `job_references`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_references` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` varchar(32) NOT NULL DEFAULT '',
  `code` varchar(32) NOT NULL DEFAULT '',
  `name` varchar(250) NOT NULL DEFAULT '',
  `location` varchar(250) NOT NULL,
  `description` text NOT NULL,
  `category_id` varchar(11) NOT NULL DEFAULT '',
  `featured` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_references`
--

LOCK TABLES `job_references` WRITE;
/*!40000 ALTER TABLE `job_references` DISABLE KEYS */;
INSERT INTO `job_references` (`id`, `job_id`, `code`, `name`, `location`, `description`, `category_id`, `featured`) VALUES (10,'8233','test v01 ','job name v01','3','<p>job description testing v01</p>','',NULL),
(13,'8516','002','Desa Parkcity-Adiva','6','','',NULL);
/*!40000 ALTER TABLE `job_references` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `location` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `location_id` varchar(32) NOT NULL,
  `location` varchar(150) NOT NULL,
  `city` varchar(45) NOT NULL,
  `postcode` varchar(32) NOT NULL,
  `state` varchar(45) NOT NULL,
  `country` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location`
--

LOCK TABLES `location` WRITE;
/*!40000 ALTER TABLE `location` DISABLE KEYS */;
INSERT INTO `location` (`id`, `location_id`, `location`, `city`, `postcode`, `state`, `country`) VALUES (2,'41169','sunway velocity','cheras','58100','kuala lumpur','Malaysia'),
(3,'20340','Cheras','','','',''),
(6,'21740','Kepong','Kepong','','Kuala Lumpur','Malaysia');
/*!40000 ALTER TABLE `location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pdf_details`
--

DROP TABLE IF EXISTS `pdf_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pdf_details` (
  `pdf_file_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_details_id` int(11) DEFAULT NULL,
  `news_id` varchar(255) NOT NULL,
  `title` varchar(100) NOT NULL DEFAULT '',
  `pdf_name` varchar(150) DEFAULT NULL,
  `pdf_size` varchar(100) DEFAULT NULL,
  `date_created` datetime DEFAULT NULL,
  PRIMARY KEY (`pdf_file_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pdf_details`
--

LOCK TABLES `pdf_details` WRITE;
/*!40000 ALTER TABLE `pdf_details` DISABLE KEYS */;
INSERT INTO `pdf_details` (`pdf_file_id`, `product_details_id`, `news_id`, `title`, `pdf_name`, `pdf_size`, `date_created`) VALUES (2,6722,'','xxx','./assets/MT-08022017_FINAL_LO_-1.pdf','1556989','2017-05-08 16:11:08'),
(3,2372,'','','./assets/MX-12012017_FINAL-FA-RE_LO_.pdf','11925472','2017-05-08 16:14:01'),
(4,3112,'','','./assets/Brochure-GD-GDS-W_FA-HR.pdf.pdf','7790378','2017-05-08 16:19:49'),
(5,3435,'','','./assets/Genius-GPT-catalogue.pdf','1665137','2017-05-08 16:22:41'),
(6,9177,'','','./assets/Brochure-GKS-W_FA2.pdf','7902268','2017-05-08 16:24:04'),
(7,1406,'','','./assets/Genius-GPC-catalogue-2015.pdf','2538623','2017-05-08 16:25:18'),
(8,1592,'','','./assets/C67A-Genius-MT-Approval-Letter-R0.pdf','174972','2017-05-09 10:40:50'),
(9,5546,'','','./assets/C67B-Genius-MX-Approval-Letter-R0.pdf','158046','2017-05-09 10:58:31');
/*!40000 ALTER TABLE `pdf_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `photos`
--

DROP TABLE IF EXISTS `photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `photo_id` varchar(32) NOT NULL DEFAULT '',
  `main` varchar(11) DEFAULT NULL,
  `image_type` varchar(50) DEFAULT NULL,
  `popup_flag` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=157 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `photos`
--

LOCK TABLES `photos` WRITE;
/*!40000 ALTER TABLE `photos` DISABLE KEYS */;
INSERT INTO `photos` (`id`, `product_id`, `photo_id`, `main`, `image_type`, `popup_flag`) VALUES (36,8162,'1390981248','','',''),
(37,8163,'1390981248','','',''),
(38,8164,'1390981248','','',''),
(35,8161,'1390981248','','',''),
(39,3888,'1315845972',NULL,NULL,NULL),
(40,8870,'1230136195',NULL,NULL,NULL),
(46,6151,'1207060004',NULL,NULL,NULL),
(47,3429,'2053756672','0',NULL,NULL),
(48,5959,'3878060065','0',NULL,NULL),
(49,1039,'1134075561','0',NULL,NULL),
(50,4118,'5620455429','0',NULL,NULL),
(51,6980,'8610458397','0',NULL,NULL),
(52,3276,'1019257376','0',NULL,NULL),
(53,1220,'6877503948','0',NULL,NULL),
(54,3433,'8634757170','0',NULL,NULL),
(55,6583,'7028148633','0',NULL,NULL),
(56,2973,'5324350572','0',NULL,NULL),
(57,5937,'8982831654','0',NULL,NULL),
(58,3112,'3003844877','0',NULL,NULL),
(59,3772,'8197635291','0',NULL,NULL),
(60,7353,'2073575037','0',NULL,NULL),
(61,9574,'2864364594','0',NULL,NULL),
(62,8273,'5351815365','0',NULL,NULL),
(63,5735,'9869195179','0',NULL,NULL),
(64,4837,'9008705893','0',NULL,NULL),
(65,9416,'7537246682','0',NULL,NULL),
(66,3754,'1589014750','0',NULL,NULL),
(68,8417,'8466007662','0',NULL,NULL),
(70,6254,'8454229227',NULL,NULL,NULL),
(71,2745,'1462596272','0',NULL,NULL),
(72,2254,'2869138553','0',NULL,NULL),
(73,9429,'5452447602','0',NULL,NULL),
(74,3873,'2904831752','0',NULL,NULL),
(75,6485,'3910639831','0',NULL,NULL),
(76,8059,'6069032281','0',NULL,NULL),
(77,6231,'5598297734','0',NULL,NULL),
(78,2839,'8007498196','0',NULL,NULL),
(79,8473,'9521369922','0',NULL,NULL),
(80,9727,'1626209048','0',NULL,NULL),
(81,5060,'3767853897','0',NULL,NULL),
(82,6422,'6005903642','0',NULL,NULL),
(83,7330,'9835466673','0',NULL,NULL),
(89,8681,'1063325115',NULL,NULL,NULL),
(90,5889,'3164103236',NULL,NULL,NULL),
(91,1237,'2124460871',NULL,NULL,NULL),
(92,5173,'2639022215',NULL,NULL,NULL),
(93,8975,'1254482932','0',NULL,NULL),
(94,9017,'2017228699','0',NULL,NULL),
(95,2449,'6063197428','0',NULL,NULL),
(96,2273,'1059960740','0',NULL,NULL),
(97,7686,'9511056367','0',NULL,NULL),
(98,7672,'2647271898','0',NULL,NULL),
(99,8313,'2968558846','0',NULL,NULL),
(100,3486,'2852013947','0',NULL,NULL),
(101,7997,'7922300861','0',NULL,NULL),
(102,3133,'3434639098','0',NULL,NULL),
(103,7629,'4845951344','0',NULL,NULL),
(104,3330,'8122095535','0',NULL,NULL),
(105,7228,'5474382934','0',NULL,NULL),
(108,1936,'3029543484',NULL,NULL,NULL),
(107,4225,'1461018570',NULL,NULL,NULL),
(109,5493,'','0',NULL,NULL),
(121,9304,'4735146172','0',NULL,NULL),
(120,9304,'3595786221','0',NULL,NULL),
(119,9304,'7615531892','1',NULL,NULL),
(122,9897,'4099802034','1',NULL,NULL),
(133,8233,'5254706005','1',NULL,NULL),
(126,6349,'1394572824','1',NULL,NULL),
(127,6349,'1349534207','0',NULL,NULL),
(128,6349,'1303444397','0',NULL,NULL),
(129,7548,'1165625478','1',NULL,NULL),
(130,7548,'1196823386','0',NULL,NULL),
(145,5858,'7218251479','0',NULL,NULL),
(136,8233,'2109883742','0',NULL,NULL),
(144,1937,'3487328814',NULL,NULL,NULL),
(143,4343,'8890184245',NULL,NULL,NULL),
(139,8233,'6849597941','0',NULL,NULL),
(142,8516,'8147558639','1',NULL,NULL),
(146,1361,'3120464400',NULL,NULL,NULL),
(147,4151,'3444962841','0',NULL,NULL),
(148,2273,'4375327443',NULL,NULL,NULL),
(149,1632,'6732360340','0',NULL,NULL),
(150,1632,'7036593321',NULL,NULL,NULL),
(151,1632,'2580395039',NULL,NULL,NULL);
/*!40000 ALTER TABLE `photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` varchar(32) DEFAULT NULL,
  `code` varchar(32) DEFAULT NULL,
  `name` varchar(250) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `category_id` varchar(11) DEFAULT NULL,
  `sub_category_id` varchar(15) DEFAULT NULL,
  `sub_category_level_2` varchar(15) DEFAULT NULL,
  `video_link` varchar(100) DEFAULT NULL,
  `featured` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=64 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` (`id`, `product_id`, `code`, `name`, `description`, `category_id`, `sub_category_id`, `sub_category_level_2`, `video_link`, `featured`) VALUES (25,'6254','020','50 sliding type insect screen','','12','','','',0),
(26,'8417','021','product 21','','12','','','',0),
(27,'2745','022','product 22','','12','','','',0),
(28,'2254','023','product 23','','14','','','',0),
(29,'9429','024','product 24','','14','','','',0),
(6,'5959','001','product 1','','13','','','',0),
(7,'1039','002','product 2','','14','','','',0),
(8,'4118','003','product 3','','13','','','',0),
(9,'6980','004','product 4','','14','','','',0),
(10,'3276','005','product 5','','13','','','',0),
(11,'1220','006','product 6','','14','','','',0),
(12,'3433','007','product 7','','13','','','',0),
(13,'6583','008','product 8','','13','','','',0),
(14,'2973','009','product 9','','13','','','',0),
(16,'3112','011','product 11','','13','','','',0),
(17,'3772','012','product 12','','13','','','',0),
(18,'7353','013','product 13','','12','','','',0),
(19,'9574','014','product 14','','12','','','',0),
(20,'8273','015','product 15','','12','','','',0),
(21,'5735','016','product 16','','13','','','',0),
(22,'4837','017','product 17','','14','','','',0),
(23,'9416','018','product 18','','14','','','',0),
(24,'3754','019','product 19','','14','','','',0),
(30,'3873','025','product 25','','14','','','',0),
(31,'6485','026','50 sliding type insect screen','<p>50 single type insect screen suitable for doors and windows.</p>','12','','','',0),
(32,'8059','027','Fix screen mosquito net','','12','','','',0),
(33,'6231','028','product 28','','12','','','',0),
(34,'2839','029','product 29','','12','','','',0),
(35,'8473','030','product 30','','13','','','',0),
(36,'9727','031','product 31','','12','','','',0),
(37,'5060','032','product 32','','12','','','',0),
(38,'6422','033','product 33','','14','','','',0),
(40,'8681','035','product 35','','14','','','',0),
(41,'5889','036','product 36','','14','','','',0),
(42,'1237','037','G4 anti-cut Section screen','<p>Section screen with stainless steel mesh</p>','13','','','',0),
(43,'5173','038','Folding Screen','<p>Folding type mosquito screen suitable for doors and windows</p>','12','','','',0),
(44,'8975','039','product 39','','12','','','',0),
(45,'9017','040','Two way folding screen','<p>This type of folding screen could be use for 2 usage.&nbsp;</p>','12','','','',0),
(47,'2273','042','Low rail folding screen','<p>Product feacture:</p>\r\n<p>- Retractable netting</p>\r\n<p>- Removable framing</p>\r\n<p>- Extremely low bottom rail (2mm)</p>','12','','','https://www.youtube.com/embed/cRR9YZKnCGs',0),
(48,'7686','043','Rolling Screen','<p>Rolling type mosquito screen.&nbsp;</p>','12','','','https://youtu.be/QvuzUQ5mMm4',0),
(49,'7672','044','product 44','','14','','','',0),
(50,'8313','045','product 45','','14','','','',0),
(51,'3486','046','product 46','','14','','','',0),
(52,'7997','047','product 47','','14','','','',0),
(53,'3133','048','product 48','','16','','','',0),
(54,'7629','049','Invisible grille','<p>Product Feature:</p>\r\n<p>- Made of stainless steel&nbsp;</p>\r\n<p>- Provide protection to the children from higher floor</p>\r\n<p>&nbsp;</p>','16','','','',0),
(55,'3330','050','product 50','','16','','','',0),
(56,'7228','051','product 51','<p>Hhihihihoiohih</p>\r\n<p>Joijihoih</p>\r\n<p>hihhoi</p>','16','','','https://www.youtube.com/embed/9D7KQFF76Lk',0);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `projects` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` varchar(32) NOT NULL DEFAULT '',
  `code` int(11) NOT NULL,
  `name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=29 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` (`id`, `project_id`, `code`, `name`) VALUES (1,'1',0,'Hitachi Bangi'),
(2,'2',0,'Subang Parade'),
(3,'3',0,'Holiday Inn Johor'),
(4,'4',0,'Aeon Melaka'),
(5,'5',0,'Kompleks Institut Penyelidikan Kesihatan Bersepadu (IPKB), Setia Alam'),
(6,'6',0,'Binh Duong Province Administrative Center, Vietnam'),
(7,'7',0,'Vincom Mega Mall Times City, Vietnam'),
(8,'8',0,'Crowne Plaza Vientiane Complex Hotel, Vietnam'),
(9,'9',0,'Phillips Singapore'),
(10,'10',0,'Kossan Rubber Industries Bhd'),
(11,'11',0,'Imperial Hotel & Permaisuri Imperial City Mall, Miri'),
(12,'12',0,'Vincom Thao Dien Mega Mall, Vietnam'),
(13,'13',0,'Boulevard Shopping Mall Kuching'),
(14,'14',0,'KWSP Sabah'),
(15,'15',0,'Empire City'),
(16,'16',0,'Hilton Puchong'),
(17,'17',0,'Wheelock Place Singapore'),
(18,'18',0,'Centarus Pakistan'),
(19,'19',0,'Wisma Consplant Tower 2, Subangjaya'),
(20,'20',0,'Mydin Senawang'),
(21,'21',0,'Hotel Istana'),
(22,'22',0,'Aeon Kuching'),
(23,'23',0,'Bank Negara Terengganu'),
(24,'24',0,'Econsave Various Outlets'),
(25,'25',0,'Resort World Kijal, Terengganu'),
(26,'26',0,'Kuala Terengganu Specialist Hospital'),
(27,'27',0,'Wisma Negeri Terengganu'),
(28,'28',0,'Vincom Mega Mall Royal City, Vietnam');
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub_categories`
--

DROP TABLE IF EXISTS `sub_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub_categories`
--

LOCK TABLES `sub_categories` WRITE;
/*!40000 ALTER TABLE `sub_categories` DISABLE KEYS */;
INSERT INTO `sub_categories` (`id`, `parent_id`, `name`) VALUES (1,5,'Sub Category 1'),
(2,5,'Sub Category 2');
/*!40000 ALTER TABLE `sub_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub_categories_level_2`
--

DROP TABLE IF EXISTS `sub_categories_level_2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub_categories_level_2` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` varchar(11) NOT NULL DEFAULT '',
  `name` varchar(250) NOT NULL DEFAULT '',
  `name_cn` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub_categories_level_2`
--

LOCK TABLES `sub_categories_level_2` WRITE;
/*!40000 ALTER TABLE `sub_categories_level_2` DISABLE KEYS */;
INSERT INTO `sub_categories_level_2` (`id`, `parent_id`, `name`, `name_cn`) VALUES (1,'1','Sub Category 1',''),
(2,'1','Sub Category 2',''),
(3,'1','Sub Category 3','');
/*!40000 ALTER TABLE `sub_categories_level_2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_name` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `token` varchar(10) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `user_name`, `password`, `token`) VALUES (4,'dzm_admin','042943120ff37f0c43b0a98f150ece5d','7180561'),
(5,'admin','admin','4869319'),
(6,'admin','c80e999bdba0e8956428491050529392','4869319'),
(7,'admin','6c9b8b27dea1ddb845f96aa2567c6754','4869319'),
(8,'dzmadmin','89c82c46b0c013f1a07b0e204c946c64','1042230');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `videos`
--

DROP TABLE IF EXISTS `videos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `videos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `video_id` varchar(32) NOT NULL DEFAULT '',
  `name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `videos`
--

LOCK TABLES `videos` WRITE;
/*!40000 ALTER TABLE `videos` DISABLE KEYS */;
INSERT INTO `videos` (`id`, `video_id`, `name`) VALUES (1,'1','https://www.youtube.com/embed/JGwWNGJdvx8'),
(2,'2','https://www.youtube.com/embed/papuvlVeZg8'),
(3,'3','https://www.youtube.com/embed/JGwWNGJdvx8'),
(5,'9121','https://www.youtube.com/embed/papuvlVeZg8');
/*!40000 ALTER TABLE `videos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'hosting3_dzm'
--

--
-- Dumping routines for database 'hosting3_dzm'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-05  6:21:05
