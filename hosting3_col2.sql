/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.13-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: hosting3_col2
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
-- Current Database: `hosting3_col2`
--


--
-- Table structure for table `career`
--

DROP TABLE IF EXISTS `career`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `career` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `career_id` int(11) NOT NULL,
  `position` varchar(50) NOT NULL,
  `description` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `career`
--

LOCK TABLES `career` WRITE;
/*!40000 ALTER TABLE `career` DISABLE KEYS */;
/*!40000 ALTER TABLE `career` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `career_photos`
--

DROP TABLE IF EXISTS `career_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `career_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `career_id` int(11) NOT NULL,
  `photo_id` varchar(32) NOT NULL,
  `main` varchar(32) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `career_photos`
--

LOCK TABLES `career_photos` WRITE;
/*!40000 ALTER TABLE `career_photos` DISABLE KEYS */;
INSERT INTO `career_photos` (`id`, `career_id`, `photo_id`, `main`) VALUES (1,964126,'860418','0'),
(3,665981,'359008','0'),
(4,470982,'564390','0'),
(5,873839,'253556','0'),
(6,313219,'905603','0'),
(7,880704,'903951','0'),
(8,340606,'595150','0');
/*!40000 ALTER TABLE `career_photos` ENABLE KEYS */;
UNLOCK TABLES;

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
) ENGINE=MyISAM AUTO_INCREMENT=19 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` (`id`, `name`) VALUES (17,' COL Â® Transparent V Polycarbonate Roller Shutter'),
(16,'COL Â® Fire Resistant Roller Shutter'),
(14,'COL Â® Perforated Pin Hole Roller Shutter'),
(13,'COL Â® Light & Heavy Duty Roller Shutter'),
(12,'COL Â® Tru V Roller Shutter'),
(11,'COL Â® Folding Door'),
(10,'COL Â® Aluminium Insulated Roller Shutter'),
(9,'COL Â® Aluminium Grille Roller Shutter'),
(7,'COL Â® High speed door'),
(6,'COL Â® Safety Guardrail'),
(5,'COL Â® Anti Climb Fencing'),
(8,'COL Â® Col A Door Roller Shutter');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category_photos`
--

DROP TABLE IF EXISTS `category_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `category_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `photo_id` varchar(32) NOT NULL,
  `main` varchar(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category_photos`
--

LOCK TABLES `category_photos` WRITE;
/*!40000 ALTER TABLE `category_photos` DISABLE KEYS */;
/*!40000 ALTER TABLE `category_photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `news` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `news_id` varchar(32) NOT NULL,
  `name` varchar(32) NOT NULL,
  `category` varchar(32) NOT NULL,
  `date` date NOT NULL,
  `description` varchar(5000) NOT NULL,
  `featured` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news_photos`
--

DROP TABLE IF EXISTS `news_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `news_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `news_id` int(11) NOT NULL,
  `photo_id` varchar(32) NOT NULL DEFAULT '',
  `main` varchar(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news_photos`
--

LOCK TABLES `news_photos` WRITE;
/*!40000 ALTER TABLE `news_photos` DISABLE KEYS */;
INSERT INTO `news_photos` (`id`, `news_id`, `photo_id`, `main`) VALUES (1,350291,'261764','0'),
(3,123584,'798650','0'),
(4,123584,'849196','0'),
(5,350291,'676376','0'),
(6,743587,'856002','0'),
(7,985450,'611119','0'),
(8,603841,'897748','0');
/*!40000 ALTER TABLE `news_photos` ENABLE KEYS */;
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
  `pdf_name` varchar(150) DEFAULT NULL,
  `pdf_size` varchar(45) DEFAULT NULL,
  `date_created` datetime DEFAULT NULL,
  PRIMARY KEY (`pdf_file_id`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pdf_details`
--

LOCK TABLES `pdf_details` WRITE;
/*!40000 ALTER TABLE `pdf_details` DISABLE KEYS */;
INSERT INTO `pdf_details` (`pdf_file_id`, `product_details_id`, `pdf_name`, `pdf_size`, `date_created`) VALUES (98,879827,'./assets/AM-850SH-AmView-15.pdf','1133726','2018-03-29 14:34:12'),
(99,986468,'./assets/PICA-DIV12E4-8.pdf','557073','2018-03-29 14:45:56'),
(103,879827,'./assets/PICA-DI36A.pdf','387710','2018-04-02 10:41:42'),
(104,943985,'./assets/Reply_Form-1.pdf','448165','2018-04-02 10:43:17');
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
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=285 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `photos`
--

LOCK TABLES `photos` WRITE;
/*!40000 ALTER TABLE `photos` DISABLE KEYS */;
INSERT INTO `photos` (`id`, `product_id`, `photo_id`, `main`) VALUES (180,722793,'759278','0'),
(141,696719,'143485','0'),
(140,696719,'392151','0'),
(123,881614,'631312','0'),
(137,619327,'762430','0'),
(139,255289,'901347','0'),
(138,255289,'100341','0'),
(136,264480,'803949','0'),
(143,868656,'869772','0'),
(144,479894,'555138','0'),
(145,980603,'596425','0'),
(148,253882,'119316','0'),
(179,722793,'118126','1'),
(149,334607,'854067','0'),
(150,883712,'216697','0'),
(151,419147,'119811','0'),
(261,387240,'317018','1'),
(153,658839,'225432','0'),
(154,873411,'191657','0'),
(155,714162,'836003','1'),
(251,987009,'270558','0'),
(244,671646,'216206','0'),
(163,134276,'782488','0'),
(162,134276,'520822','0'),
(164,134276,'481256','0'),
(167,374996,'611887','0'),
(241,801604,'256123','0'),
(250,722793,'891815','0'),
(246,714162,'655988','0'),
(262,387240,'633489','0'),
(178,987009,'177955','0'),
(177,987009,'571261','0'),
(182,407953,'573315','0'),
(184,671646,'181994','0'),
(186,671646,'761184','0'),
(187,671646,'126002','0'),
(188,671646,'323803','1'),
(189,671646,'536243','0'),
(242,801604,'188329','1'),
(191,671646,'684679','0'),
(243,671646,'720279','0'),
(194,869067,'950806','1'),
(195,869067,'417866','0'),
(239,801604,'495106','0'),
(240,801604,'461514','0'),
(202,987009,'742294','0'),
(200,334607,'619384','0'),
(201,334607,'677388','1'),
(203,722793,'267115','0'),
(204,722793,'366881','0'),
(205,722793,'264058','0'),
(247,722793,'979368','0'),
(208,722793,'738048','0'),
(209,722793,'465168','0'),
(248,722793,'459146','0'),
(211,722793,'750483','0'),
(213,714162,'623370','0'),
(249,722793,'733972','0'),
(215,714162,'531074','0'),
(220,198624,'240369','1'),
(264,387240,'504209','0'),
(221,198624,'766219','0'),
(252,334607,'272387','0'),
(223,198624,'932379','0'),
(224,198624,'138575','0'),
(225,136285,'365430','0'),
(226,136285,'876897','0'),
(227,136285,'180402','0'),
(228,136285,'314880','1'),
(229,134276,'576894','1'),
(230,754075,'691207','0'),
(231,754075,'239913','0'),
(232,754075,'458450','0'),
(233,754075,'900645','0'),
(234,754075,'694269','1'),
(235,754075,'326396','0'),
(236,754075,'378364','0'),
(237,754075,'880267','0'),
(260,387240,'376562','0'),
(259,387240,'857605','0'),
(258,387240,'573808','0'),
(265,387240,'605618','0'),
(266,387240,'879873','0'),
(267,714162,'133034','0'),
(269,722793,'582453','0'),
(270,714162,'761999','0'),
(271,387240,'145966','0'),
(272,387240,'200865','0'),
(273,387240,'834780','0'),
(274,722793,'167539','0'),
(275,671646,'342800','0'),
(278,671646,'487672','0'),
(277,671646,'203591','0'),
(279,722793,'308961','0'),
(280,671646,'315215','0'),
(281,987009,'736163','1'),
(282,987009,'582953','0');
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
  `name` varchar(300) NOT NULL,
  `details` varchar(10000) NOT NULL,
  `additional` varchar(10000) NOT NULL,
  `description` varchar(10000) NOT NULL,
  `category_id` varchar(11) DEFAULT NULL,
  `featured` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=30 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` (`id`, `product_id`, `name`, `details`, `additional`, `description`, `category_id`, `featured`) VALUES (9,'801604','COL Â® Aluminium Insulated Roller Shutter','<p>COL<sup>&reg;</sup> Aluminium Insulated Roller Shutter is ideally designed as a security barrier that provides adequate level of insulation. It is best to be installed at entrances where access is regular but keeping the building with constant temperature is significant. This type of roller shutter also allows you to control the light, heat and noise from entering your premises.</p>\r\n<p>&nbsp;</p>\r\n<p>Aluminium Insulated Roller Shutter is widely used in the commercial and industrial market especially industries and businesses with cold storage, where temperature retaining is significant to preserve their goods. It can also be installed at entrances that need to keep out wind, heat, cold, dust and at the same time act as antitheft security barrier.</p>','<p><strong>Advantages&nbsp;</strong></p>\r\n<ul>\r\n<li>Preventing Strong Cold and Heat</li>\r\n<li>Increase Burglary Protection</li>\r\n<li>Thermal Insulation</li>\r\n<li>Noise Reduction</li>\r\n<li>Wind Pressure Resistance</li>\r\n<li>Low Maintenance</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Operation Method</strong></p>\r\n<p>COL<sup>&reg;</sup> Aluminium Insulated Roller Shutter is preferably to be operated in Motorised Operation.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Design Specification</strong></p>\r\n<p>COL<sup>&reg;</sup> Aluminium Insulated Roller Shutter is constructed with foam filled double skinned aluminium curtains with an attractive with smooth surface in order to enhance your premises.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Finishing</strong></p>\r\n<p>COL<sup>&reg;</sup> Aluminium Insulated Roller Shutter is available in the standard Natural Anodised finish.</p>','<p>COL<sup>&reg;</sup> Aluminium Insulated Roller Shutter is ideally designed as a security barrier that provides adequate level of insulation. It is best to be installed at entrances where access is regular but keeping the building with constant temperature is significant. This type of roller shutter also allows you to control the light, heat and noise from entering your premises.</p>\r\n<p>&nbsp;</p>\r\n<p>Aluminium Insulated Roller Shutter is widely used in the commercial and industrial market especially industries and businesses with cold storage, where temperature retaining is significant to preserve their goods. It can also be installed at entrances that need to keep out wind, heat, cold, dust and at the same time act as antitheft security barrier.</p>','10',0),
(27,'198624','COL Â® Folding Door','<p>COL<sup>&reg;</sup> Folding Door is designed uniquely with Bi-Fold function. It is the ultimate solution to maximize visibility for diverged spaces within premises. The extraordinary look of folding door can easily be blended into living spaces as a divider where access control is needed. Folding Door is compiled with the highest flexibility as well as ease of operation. COL<sup>&reg;</sup> Folding Door is perfectly designed with large opening views that allow your living spaces to be filled with natural light and but simultaneously to foil from unwanted intruders.</p>\r\n<p>&nbsp;</p>\r\n<p>COL<sup>&reg;</sup> Folding Door is well suited for all kinds of commercial or retail premises, which include retail shops, cafe, restaurants, clubs, bars, coffee shops to name a few. Nevertheless, it\'s stunning design is likely to be the perfect solution for enhancing the residential entrances where security is essential.</p>','<p><strong>Advantages</strong></p>\r\n<ul>\r\n<li>Occupy little space for wider opening</li>\r\n<li>Versatile opening with seamless transition in space</li>\r\n<li>Modern and stylish appearance</li>\r\n<li>Space divider with stunning appearance</li>\r\n<li>With minimal and easy maintenance</li>\r\n<li>Illusion of wider space</li>\r\n<li>Light weight</li>\r\n<li>High visibility with slim profile</li>\r\n<li>Silent operation</li>\r\n<li>Minimal cost of maintenance</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Operation Method</strong></p>\r\n<p>COL<sup>&reg;</sup> Folding Door is operating in a manual system, users could get access by folding the panels manually to the size, which only utilizes a small fraction of total space, hereafter creating a panoramic view wih the merge of internal and external spaces.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Design Specification</strong></p>\r\n<p>COL<sup>&reg;</sup> Folding Door is constructed by aluminium frame with inserted polycarbonate plate that provides incredible durability with elegant appearance.</p>\r\n<p>&nbsp;</p>\r\n<p><em>COL - 300 Aluminium Folding Door</em>:</p>\r\n<ul>\r\n<li>300mm (width) for each panel</li>\r\n<li>1.5mm (thickness) for polycarbonate plate</li>\r\n<li>250mm (width) polycarbonate plate inserted to aluminium frame</li>\r\n<li>Maximum height up to 3.5meter</li>\r\n<li>Manually operated</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Finishing</strong></p>\r\n<p>The frame of Folding Door are available in various finishing to best suit customer\'s desires:</p>\r\n<ul>\r\n<li>Natural Anodised</li>\r\n<li>Powder Coated (Available in various standard powder coating colours)</li>\r\n</ul>','<p>COL&reg; Folding Door is designed uniquely with Bi-Fold function. It is the ultimate solution to maximize visibility for diverged spaces within premises. The extraordinary look of folding door can easily be blended into living spaces as a divider where access control is needed. Folding Door is compiled with the highest flexibility as well as ease of operation. COL&reg; Folding Door is perfectly designed with large opening views that allow your living spaces to be filled with natural light and but simultaneously to foil from unwanted intruders.</p>\r\n<p>&nbsp;</p>\r\n<p>COL&reg; Folding Door is well suited for all kinds of commercial or retail premises, which include retail shops, cafe, restaurants, clubs, bars, coffee shops to name a few. Nevertheless, it\'s stunning design is likely to be the perfect solution for enhancing the residential entrances where security is essential.</p>','11',0),
(11,'869067','COL Â® High Speed Door','<p>COL<sup>&reg;</sup> High Speed Door is the ideal safety solution with advanced technology to divide critical sectors for premises. It is designed for entrances where fast speed and safety features are essential. It can also act as a security barrier with advanced function of keeping the internal spaces of the building at safe controlled temperature.</p>\r\n<p>&nbsp;</p>\r\n<p>COL<sup>&reg;</sup> High Speed Door is widely used in food, chemical, textile, refrigeration, electronic, logistic and any other industry which require high performance logistics, due to the special feature of tight sealing with fast opening and closing operation that minimizes the spread of airborne particles.</p>','<p><strong>COL<sup>&reg;</sup> High Speed Door</strong></p>\r\n<ul>\r\n<li>High Speed Operation</li>\r\n<li>Silent Operation</li>\r\n<li>Low Maintenance</li>\r\n<li>Energy Efficiency</li>\r\n<li>Minimise Contamination risks</li>\r\n<li>Wind Resistant</li>\r\n<li>Stability Control precision</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Operation Method</strong></p>\r\n<p>COL<sup>&reg;</sup> High Speed Door is available in German SEW Motorised operation in conjunction with control panel. Furthermore, the high speed door can be commanded by radar sensor, remote control as well as push button (internal and external). It is compliance with airbag safety system or autonics photocell sensor, which allows emergency stop while obstacles are detected during the operation. The opening and closing speed for high speed door is approximately from 0.6 to 1.5 meter per second and the opening frequency can goes up to 1500 times per day.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Design Specification</strong></p>\r\n<p>COL<sup>&reg;</sup> High Speed Door is designed with the integration of high-density environmental polyester fiber and transparent PVC window at the thickness of 0.9mm to 1.0mm, that are available in various colours to suit customers preference. The door frame of high speed door is constructed by 1.5mm thick stainless steel and seal brushes will be installed at the guides to improve operational efficiency. The bottom part of high speed door is designed perfectly to lay on any uneven surface.</p>','<p>COL&reg; High Speed Door is the ideal safety solution with advanced technology to divide critical sectors for premises. It is designed for entrances where fast speed and safety features are essential. It can also act as a security barrier with advanced function of keeping the internal spaces of the building at safe controlled temperature.</p>\r\n<p>&nbsp;</p>\r\n<p>COL&reg; High Speed Door is widely used in food, chemical, textile, refrigeration, electronic, logistic and any other industry which require high performance logistics, due to the special feature of tight sealing with fast opening and closing operation that minimizes the spread of airborne particles.</p>','7',0),
(5,'722793','COL Â® Light & Heavy Duty Roller Shutter','<p>COL<sup>&reg;</sup> Light Duty &amp; Heavy Duty Roller Shutter are widely use in the market to fit over various kind of openings. There are several configurations of roller shutter available for selection to ideally meet customer\'s preference with particular concerns.</p>\r\n<p>&nbsp;</p>\r\n<p>COL<sup>&reg;</sup> light Duty &amp; Heavy Duty Roller Shutter are commonly installed at places not limited to commercial building, industrial factories and residential premises, while it is all the time preference for shopfronts, stadiums, general storage rooms, refuse chamber, garages and more.</p>','<p><strong>Advantages&nbsp;</strong></p>\r\n<p>COL<sup>&reg;</sup> Light Duty Roller Shutter</p>\r\n<ul>\r\n<li>Quick and Easy Operation</li>\r\n<li>Timeless Design</li>\r\n<li>Low Maintenance</li>\r\n<li>High level of Security Protection</li>\r\n<li>Asset Longevity</li>\r\n<li>Guard against theft</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p>COL<sup>&reg;</sup> Heavy Duty Roller Shutter</p>\r\n<ul>\r\n<li>Durable</li>\r\n<li>Cost-effective product with high level of security</li>\r\n<li>Durable safety barrier that supports larger opening</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Operation Method</strong></p>\r\n<p>COL<sup>&reg;</sup> Light Duty &amp; Heavy Duty Roller Shutter are available in Manual operation, Motorised operation or Chain Hoist operation.</p>\r\n<p>Note: There are two kinds of motor system available as choice to suits customer preference. Single-phase motor will be supplied as COL\'s standard specification of roller shutter, however, Three-phase motor can be supplied as an optional item upon request.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Design Specification</strong></p>\r\n<p>COL<sup>&reg;</sup> Light Duty &amp; Heavy Duty Roller Shutter curtain is constructed by interlocking custom design with continuous slats that available in various range of profiles as preference tailored to suit customer\'s requirements.</p>\r\n<p>&nbsp;</p>\r\n<p>COL<sup>&reg;</sup> Light Duty &amp; Heavy Duty Roller Shutter can be fabricated using steel or aluminum profiles.</p>\r\n<p>&nbsp;</p>\r\n<p>Steel Profiles that are available as choice are:</p>\r\n<ul>\r\n<li>Pre-painted Galvanized Steel (a.k.a. Colourbond)</li>\r\n<li>Galvanized Steel</li>\r\n<li>Pre-painted Zincalume Steel (a.k.a. Colourbond)</li>\r\n<li>Zincalume Steel</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p>Futhermore, there are various thickness of slats available to cater customer\'s preference.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Finishing</strong></p>\r\n<p>COL<sup>&reg;</sup> Light Duty &amp; Heavy Duty Roller Shutter has a variety of finishing available as option:</p>\r\n<ul>\r\n<li>The standard Galvanized finish</li>\r\n<li>Pre-painted finish in one of our Standard Colours (Colourbond)</li>\r\n<li>Powder Coated (Available in various standard powder coating colours)</li>\r\n</ul>','<p>COL&reg; Light Duty &amp; Heavy Duty Roller Shutter are widely use in the market to fit over various kind of openings. There are several configurations of roller shutter available for selection to ideally meet customer\'s preference with particular concerns. COL&reg; light Duty &amp; Heacy Duty Roller Shutter are commonly installed at places not limited to commercial building, industrial factories and residential premises, while it is all the time preference for shopfronts, stadiums, general storage rooms, refuse chamber, garages and more.</p>','13',0),
(28,'136285','COL Â® Safety Guardrail','<p><strong>Introduction</strong></p>\r\n<ul>\r\n<li>Installed on highways and main roads all around Malaysia</li>\r\n<li>Unique road protection offered by corrugated steel beam system</li>\r\n<li>Has applications wherever life or property requires protection</li>\r\n<li>Conforms to Malaysian Public Works Department (JKR) standard requirements</li>\r\n<li>Material used is certified by SIRIM</li>\r\n</ul>','<p><strong>Advantages</strong></p>\r\n<ul>\r\n<li>Prevents vehicles from running off the road in the case of an emergency</li>\r\n<li>Highly visible, making it suitable to mark boundaries and form protective barriers in parking areas</li>\r\n<li>Hot dip galvanized according to ISO, BS standards to ensure corrosion resistance</li>\r\n<li>Continuous beam design ensures that impact load will be transformed through the high strength joint to adjacent sections</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Finishing</strong></p>\r\n<ul>\r\n<li>Galvanized Iron</li>\r\n</ul>','','6',0),
(29,'754075','COL Â® Anti Climb Fencing','<p><strong>Introductio</strong><strong>n</strong></p>\r\n<ul>\r\n<li>Manufactured to MS 144 (Grade 500) specification</li>\r\n<li>Can be found in gated communities, industrial areas, pedestrian walkways, commercial buildings atc.</li>\r\n<li>More durable and rigid compared to conventional fencing systems</li>\r\n<li>Material used is certified by SIRIM</li>\r\n</ul>','<p><strong>Advantages</strong></p>\r\n<ul>\r\n<li>Enhances the safety and increases the aesthetic value of the premises</li>\r\n<li>Made from recycled steel</li>\r\n<li>Prevents unauthorized scaling of the fence due to the small wire spacing</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Finishing</strong></p>\r\n<ul>\r\n<li>Galvanized Iron</li>\r\n</ul>','','5',0),
(6,'987009','COL Â® Tru V Roller Shutter','<p class=\"p1\"><span class=\"s1\">COL <sup>&reg;</sup> Tru V Roller Shutter is constructed from neatly arranged extruded aluminium flat slats with ventilation holes to maximised the visibility through the roller shutter. The roller shutter allows approximately 65% of tranparency which enable vision from both inside and outsite even after the roller shutter are fully closed. COL <sup>&reg;</sup> Tru V Roller Shutter can be formed in various design,<span class=\"Apple-converted-space\">&nbsp; </span>either with inserted arcylic poly sheet or without arcylic poly sheet. It can also be constructed with or without ventilation holes depending on customer preference. </span></p>\r\n<p class=\"p1\">&nbsp;</p>\r\n<p class=\"p1\"><span class=\"s1\">COL <sup>&reg;</sup> Tru V Roller Shutter is ideally to be installed at shop fronts, shopping malls, bars, restaurants, airports, entrances and commercial buildings, where segregation of indoor and outdoor without compromising the view is needed.</span></p>','<p class=\"p1\"><span class=\"s1\"><strong>Mode of Operation Method</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Manually Spring Operation</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Motorised Operation</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Chain hoist Operation</span></li>\r\n</ul>\r\n<p class=\"p1\"><span class=\"s1\"><strong>Finishing</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Powder Coated (Available in various powder coating colours)</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Aluminium Natural Anordised</span></li>\r\n</ul>\r\n<p class=\"p2\"><span class=\"s1\"><strong>Advantages</strong></span></p>\r\n<ul>\r\n<li class=\"li2\"><span class=\"s1\">Additional advertising effect to display the goods and products 24 hours/7days </span></li>\r\n<li class=\"li1\"><span class=\"s1\">Better air circulation and ventilation </span></li>\r\n<li class=\"li1\"><span class=\"s1\">Economical but durable </span></li>\r\n<li class=\"li1\"><span class=\"s1\">Security barrier in modern design</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Easy to operate</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Silent in operation</span></li>\r\n</ul>','<p class=\"p1\"><span class=\"s1\">COL &reg; Tru V Roller Shutter is constructed from neatly arranged extruded aluminium flat slats with ventilation holes to maximised the visibility through the roller shutter. The roller shutter allows approximately 65% of tranparency which enable vision from both inside and outsite even after the roller shutter are fully closed. COL &reg; Tru V Roller Shutter can be formed in various design,<span class=\"Apple-converted-space\">&nbsp; </span>either with inserted arcylic poly sheet or without arcylic poly sheet. It can also be constructed with or without ventilation holes depending on customer preference. COL &reg; Tru V Roller Shutter is ideally to be installed at shop fronts, shopping malls, bars, restaurants, airports, entrances and commercial buildings, where segregation of indoor and outdoor without compromising the view is needed.</span></p>','12',0),
(8,'334607','COL Â® Col A Door Roller Shutter','<p>COL<sup>&reg;</sup> COL-A-Door is constructed with the latest technology which provide the features of quiet and smooth operation.</p>\r\n<p>&nbsp;</p>\r\n<p>COL<sup>&reg;</sup> COL-A-Door is created to enhance the overall output by operating in high speed for opening and closing. It is an ideal application suited for commercial, industrial and residential premises where the internal climate or environment needed to be controlled.</p>','<p><strong>Advantages&nbsp;</strong></p>\r\n<ul>\r\n<li>High Speed Operation</li>\r\n<li>Silent Operation</li>\r\n<li>Secure and Durable</li>\r\n<li>Low Maintenance</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Operation Method</strong></p>\r\n<p>COL<sup>&reg;</sup> COL-A-Door is available in Manual operation or Motorised operation</p>\r\n<p><em>Note: COL<sup>&reg;</sup> COL-A-Door has dual functions, it can be switched from electrical to manual operation when it is needed by users during emergency</em></p>\r\n<p><em>&nbsp;</em></p>\r\n<p><strong>Design Specification</strong></p>\r\n<p>COL<sup>&reg;</sup> COL-A-Door is specially constructed with light weight single layered extruded steel sheets.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Finishing</strong></p>\r\n<p>COL<sup>&reg;</sup> COL-A-Door slats is available in pre-painted profile (which is also known as Colourbond), with smooth and trendy appearance.</p>','<p>COL&reg; COL-A-Door is constructed with the latest technology which provide the features of quiet and smooth operation.</p>\r\n<p>COL&reg; COL-A-Door is created to enhance the overall output by operating in high speed for opening and closing. It is an ideal application suited for commercial, industrial and residential premises where the internal climate or environment needed to be controlled.</p>','8',0),
(3,'387240','COL Â® Fire Resistant Roller Shutter','<p class=\"p1\"><span class=\"s1\">COL <sup>&reg;</sup> Fire Resistant roller shutter designed and tested to be an extremely effective fire resistance barrier which could meet the stringent requirements of Malaysia Bomba as well as the architects. Fire Resistant roller shutter is to protect and preserve your properties and inventories at the same time in the event of fire. The fire resistance period could be extend from 1 hour up to 4 hours depending on customer&rsquo;s preference selection.</span></p>\r\n<p class=\"p1\">&nbsp;</p>\r\n<p class=\"p1\"><span class=\"s1\"> Fire Resistant Roller Shutter is ideally to be installed at Industrial area, Hospital, Shop Fronts, Shopping Malls, Bars, restaurants, Airports, Public Buildings and etc.</span></p>','<p class=\"p1\"><span class=\"s1\"><strong>Mode of Operation </strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Only Motorised c/w push button</span></li>\r\n</ul>\r\n<p class=\"p2\"><span class=\"s1\">Fire Shutter will be triggered by receiving signal from fusible link or 24V replay when heat has been detected. Fire Shutter will then roll down automatically, therefore act as a fire barrier and allows sufficient time to evacuate the building. However, it can be override by manual chain in the case of power failure.</span></p>\r\n<p class=\"p1\"><span class=\"s1\"><strong>Finishing</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Powder Coated (Available in various powder coating colours)</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Galvanised Iron/ Zincalume</span></li>\r\n</ul>\r\n<p class=\"p3\"><span class=\"s1\"><strong>Advantages:</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Maximised fire protection of your premises and assets</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Can withstand Fire from 1 hour up to 4 hours</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Reliable and strong profile</span></li>\r\n<li class=\"li1\"><span class=\"s1\">To prevent fire spread in the event of fire</span></li>\r\n<li class=\"li4\"><span class=\"s3\">Certified by </span><span class=\"s1\">SIRIM Malaysia (Quality assurance organization), BOMBA (a local fire-proved authority), British Standard &amp; EXOVA (the International Standard)</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Tested and approved by SIRIM</span></li>\r\n</ul>','<p class=\"p1\"><span class=\"s1\">COL &reg; Fire Resistant roller shutter designed and tested to be an extremely effective fire resistance barrier which could meet the stringent requirements of Malaysia Bomba as well as the architects. Fire Resistant roller shutter is to protect and preserve your properties and inventories at the same time in the event of fire. The fire resistance period could be extend from 1 hour up to 4 hours depending on customer&rsquo;s preference selection. Fire Resistant Roller Shutter is ideally to be installed at Industrial area, Hospital, Shop Fronts, Shopping Malls, Bars, restaurants, Airports, Public Buildings and etc.</span></p>','16',0),
(4,'714162','COL Â® Perforated Pin Hole Roller Shutter (MY02-00360)','<p class=\"p1\"><span class=\"s1\">COL <sup>&reg;</sup> Perforated PinHole Roller Shutter has 3mm diameter holes perforated on the surface of the curtain which allow the visibility of approximately 60% clear view from inside and outside through the interlocking lath. The edge of the slats are not perforated in which to strengthen the structure where support the persistence of Pin hole roller shutter. The function of perforated holes is to enable sufficient light to enhance the visibility of the interior of premise and allows air to circulate without allowing direct access to the enclosed space.</span></p>\r\n<p class=\"p1\">&nbsp;</p>\r\n<p class=\"p1\"><span class=\"s1\">COL <sup>&reg;</sup> Perforated PinHole Roller Shutter is suitable for Bank, Shop Fronts, Shopping Mall, Bars, restaurants, Airports, and Public Buildings where both security and great visibility for displaying products are the major concern at the same time. </span></p>','<p class=\"p1\"><span class=\"s1\"><strong>Mode of Operation Method</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Manually Spring Operation</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Motorised Operation</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Chain hoist Operation</span></li>\r\n</ul>\r\n<p class=\"p1\"><span class=\"s1\"><strong>Finishing</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Powder Coated (Available in various powder coating colours)</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Pre-painted finish in our standard colours. (Colourbond)</span></li>\r\n</ul>\r\n<p class=\"p2\"><span class=\"s1\"><strong>Advantages:</strong></span></p>\r\n<ul>\r\n<li class=\"li2\"><span class=\"s1\">High visibility to show and display the goods and products</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Better air circulation and ventilation </span></li>\r\n<li class=\"li1\"><span class=\"s1\">The trend of contemporary and modern design </span></li>\r\n<li class=\"li1\"><span class=\"s1\">Certified as Brand Industrial design by Intellectual Property Corporation of Malaysia</span></li>\r\n</ul>\r\n<p class=\"p1\"><span class=\"s1\"><strong>Certification</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">COL &reg; Perforated PinHole Roller Shutter has certified the license with the reference as Malaysia Industry Design MY02-00360.</span></li>\r\n</ul>\r\n<p>&nbsp;</p>','<p class=\"p1\"><span class=\"s1\">COL &reg; Perforated PinHole Roller Shutter has 3mm diameter holes perforated on the surface of the curtain which allow the visibility of approximately 50% clear view from inside and outside through the interlocking lath. The edge of the slats are not perforated in which to strengthen the structure where support the persistence of Pin hole roller shutter. The function of perforated holes is to enable sufficient light to enhance the visibility of the interior of premise and allows air to circulate without allowing direct access to the enclosed space.</span></p>\r\n<p class=\"p1\"><span class=\"s1\">COL &reg; Perforated PinHole Roller Shutter is suitable for Bank, Shop Fronts, Shopping Mall, Bars, restaurants, Airports, and Public Buildings where both security and great visibility for displaying products are the major concern at the same time. </span></p>','14',0),
(1,'671646','COL Â® Transparent V Polycarbonate Roller Shutter','<p class=\"p1\"><span class=\"s1\">COL <sup>&reg;</sup> Transparent V Polycarbonate allows a secure clear view with visibility of approximately 70%. It is ideally designed by combining the transparency of polycarbonate with proven technology to act as a see-through barrier that is versatile. The trendy design of the shutter creates a welcoming ambience and solid profile that consist of polycarbonate sheet with thickness of 3.5mm.</span></p>\r\n<p class=\"p1\">&nbsp;</p>\r\n<p class=\"p1\"><span class=\"s1\">COL <sup>&reg;</sup> Transparent V Polycarbonate is suitable for use in Bank, Shop Fronts, Shopping Arcades, Bars, restaurants, Airports, Public Buildings and any other entrances where security with 24 hours product display through the shutter is essential.</span></p>','<p class=\"p1\"><span class=\"s1\"><strong>Mode of Operation Method</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Manually Spring Operation</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Motorised Operation</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Chain hoist Operation </span></li>\r\n</ul>\r\n<p class=\"p1\"><span class=\"s1\"><strong>Finishing</strong></span></p>\r\n<ul>\r\n<li class=\"li1\"><span class=\"s1\">Powder Coated (Available in various Powder Coating Colours)</span></li>\r\n<li class=\"li1\"><span class=\"s1\">Aluminium Natural Anordised</span></li>\r\n</ul>\r\n<p class=\"p2\"><span class=\"s1\"><strong>Advantages: </strong></span></p>\r\n<ul>\r\n<li class=\"li2\"><span class=\"s1\">High visibility to present and display the products around-the-clock.</span></li>\r\n<li class=\"li2\"><span class=\"s1\">Long lasting with the performance of impact resistance.</span></li>\r\n<li class=\"li2\"><span class=\"s1\">Durable and sturdy</span></li>\r\n<li class=\"li2\"><span class=\"s1\">Practically silent in operation</span></li>\r\n</ul>','<p class=\"p1\"><span class=\"s1\">COL &reg; Transparent V Polycarbonate allows a secure clear view with visibility of approximately 67%. It is ideally designed by combining the transparency of polycarbonate with proven technology to act as a see-through barrier that is versatile. The trendy design of the shutter creates a welcoming ambience and solid profile that consist of polycarbonate sheet with thickness of 3.5mm.</span></p>\r\n<p class=\"p1\"><span class=\"s1\">COL &reg; Transparent V Polycarbonate is suitable for use in Bank, Shop Fronts, Shopping Arcades, Bars, restaurants, Airports, Public Buildings and any other entrances where security with 24 hours product display through the shutter is essential.</span></p>','17',0),
(10,'134276','COL Â® Aluminium Grille Roller Shutter','<p>COL<sup>&reg;</sup> Aluminium Grille Roller Shutter is ideally developed to maximize the security of places where public access are essential to be restricted. This safety advanced performance grille is built without sacrificing air circulation, visual access and light infiltration towards the interior of premises.</p>\r\n<p>&nbsp;</p>\r\n<p>Aluminium Grille Roller Shutter are widely used in commercial, industrial, residential, retail outlets, garages, serving counters, display units and any places where security, excellent vision, interruption free, and air ventilation are primary concerns.</p>','<p><strong>Advantages&nbsp;</strong></p>\r\n<ul>\r\n<li>Corrosion resistant</li>\r\n<li>Excellent Air Circulation and Ventilation</li>\r\n<li>High Level Visibility</li>\r\n<li>Low Maintenance</li>\r\n<li>High Level of Security Protection</li>\r\n<li>Solid appearance</li>\r\n<li>Asset Longevity</li>\r\n<li>Guard against theft</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<p><strong>Operation Method</strong></p>\r\n<p>COL<sup>&reg;</sup> Aluminium Grille Roller Shutter is available in Manual operation, Motorised operation or Chain Hoist operation.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Design Specification</strong></p>\r\n<p>COL<sup>&reg;</sup> Aluminium Grille Roller Shutter is formed with the connection of solid vertical Aluminium Flat Bars and horizontal Aluminium round tubes running the full width of the grille by steel rods to enable the roller shutter to span without sagging.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>Finishing</strong></p>\r\n<p>COL<sup>&reg;</sup> Aluminium Grille Roller Shutter has two options of finishing available as below:</p>\r\n<ul>\r\n<li>The standard Natural Anodised finish</li>\r\n<li>Powder Coater (Available in various standard powder coating colours)</li>\r\n</ul>','<p>COL&reg; Aluminium Grille Roller Shutter is ideally developed to maximize the security of places where public access are essential to be restricted. This safety advanced performance grille is built without sacrificing air circulation, visual access and light infiltration towards the interior of premises. Aluminium Grille Roller Shutter are widely used in commercial, industrial, residential, retail outlets, garages, serving counters, display units and any places where security, excellent vision, interruption free, and air ventilation are primary concerns.</p>','9',0);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_references`
--

DROP TABLE IF EXISTS `project_references`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_references` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `references_id` varchar(32) NOT NULL,
  `title` varchar(300) NOT NULL,
  `completion` varchar(150) NOT NULL,
  `main` varchar(300) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=39 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_references`
--

LOCK TABLES `project_references` WRITE;
/*!40000 ALTER TABLE `project_references` DISABLE KEYS */;
INSERT INTO `project_references` (`id`, `references_id`, `title`, `completion`, `main`) VALUES (1,'937116','Bank Islam Malaysia Berhad (2019)','Completed',''),
(2,'761996','Sunway Velocity, Phase 3A ','Completed',''),
(4,'344999','Bank Rakyat Malaysia (2019)','Completed',''),
(5,'912427','Sungai Tua, Sri Gombak','Completed',''),
(6,'359473','Eco World, Shah Alam','Completed',''),
(7,'805061','MRT, Sri Kembangan','Completed',''),
(8,'661178','Factory, Kerteh Terengganu','Completed',''),
(9,'476872','MRT, PMU Jinjang Kepong','Completed',''),
(10,'289139','Balai Bomba, Sibu Sarawak','Completed',''),
(11,'500571','Maybank Malaysia Berhad','Completed',''),
(12,'970567','Service Apartment, Bandar Saujana Putra','Completed',''),
(13,'513947','CIMB Bank HQ, Kuala Lumpur','Completed',''),
(14,'293026','MRT Cochrane (MRT 3)','Completed',''),
(15,'707660','Bank Islam Malaysia Berhad','Completed',''),
(16,'487756','Balai Bomba, Sungai Petani Kedah','Completed',''),
(17,'191863','KL East Quarza Mall, Melawati','Completed',''),
(18,'228289','Balai bomba, Tun Hussien Onn','Completed',''),
(19,'719700','Balai Bomba, Kuala Selangor','Completed',''),
(20,'751568','Hong Leong Bank HQ, Kuala Lumpur','Completed',''),
(21,'878923','Ikano Power Center, Mutiara  Damansara, Kuala Lumpur','Completed',''),
(22,'428103','Dataran Kuantan, Tanjung Lumpur','Completed',''),
(23,'197937','Balai Bomba, Kapar Klang','Completed',''),
(24,'283078','Skypark, Cyberjaya Selangor','Completed',''),
(25,'296118','Celcome Tower, Petaling Jaya','Completed',''),
(26,'124583','Saville Condominium , Kajang Selangor','Completed',''),
(27,'332200','Bank Simpanan Nasional , Malaysia','Completed',''),
(28,'985361','Sunway Velocity Mall (Phase 2)','Completed',''),
(29,'618478','Sunway Velocity Mall (Phase 3)','Completed',''),
(30,'571485','Menara Dayabumi, Kuala Lumpur','Completed',''),
(31,'445922','Skypark Serviced Apartment, Saujana Putra, Selangor','Completed',''),
(32,'522406','LRT Extension , Kelana Jaya','Completed',''),
(33,'544725','Tesco Jenjarom, Banting Selangor','Completed',''),
(34,'807544','Sunway Bus Rapid Transit Sunway Line Hall 1-6','Completed',''),
(35,'563353','Wisma Consplan , Subang Jaya Selangor','Completed',''),
(36,'548664','Project Hospital, Bera Pahang','Completed',''),
(37,'879146','KL East Quarza Mall, Melawati (Phase 2)','Completed',''),
(38,'294886','Balai Bomba, Putrajaya','Completed','');
/*!40000 ALTER TABLE `project_references` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recognition`
--

DROP TABLE IF EXISTS `recognition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `recognition` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `recognition_id` varchar(32) NOT NULL,
  `name` varchar(150) NOT NULL,
  `title` varchar(32) NOT NULL,
  `featured` varchar(32) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recognition`
--

LOCK TABLES `recognition` WRITE;
/*!40000 ALTER TABLE `recognition` DISABLE KEYS */;
INSERT INTO `recognition` (`id`, `recognition_id`, `name`, `title`, `featured`) VALUES (1,'721931','Company\'s Official Certificates','COC','0'),
(2,'258819','ISO Certificates ','ISO','0'),
(3,'910019','Malaysia Industrial Design Registration Certificates and Malaysia Trademark Certificates','TM','0'),
(4,'118584','Fire Resistant Assessment Certificates','TM','0');
/*!40000 ALTER TABLE `recognition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recognition_photos`
--

DROP TABLE IF EXISTS `recognition_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `recognition_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `photo_id` varchar(32) NOT NULL,
  `recognition_id` varchar(32) NOT NULL,
  `main` varchar(32) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recognition_photos`
--

LOCK TABLES `recognition_photos` WRITE;
/*!40000 ALTER TABLE `recognition_photos` DISABLE KEYS */;
INSERT INTO `recognition_photos` (`id`, `photo_id`, `recognition_id`, `main`) VALUES (2,'658483','721931','0'),
(3,'969636','721931','0'),
(4,'998191','258819','0'),
(5,'242618','258819','0'),
(6,'487554','910019','0'),
(7,'629232','910019','0'),
(8,'577336','910019','0'),
(9,'891567','910019','0'),
(24,'840380','910019','0'),
(26,'618115','910019','0'),
(31,'225248','118584','0'),
(30,'255052','118584','0'),
(29,'660412','118584','0'),
(28,'100902','118584','0'),
(27,'299155','910019','0');
/*!40000 ALTER TABLE `recognition_photos` ENABLE KEYS */;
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
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub_categories`
--

LOCK TABLES `sub_categories` WRITE;
/*!40000 ALTER TABLE `sub_categories` DISABLE KEYS */;
INSERT INTO `sub_categories` (`id`, `parent_id`, `name`) VALUES (1,1,'cat 1a'),
(2,2,'cat 2a'),
(3,1,'cat 1b');
/*!40000 ALTER TABLE `sub_categories` ENABLE KEYS */;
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
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `user_name`, `password`, `token`) VALUES (19,'admin','21232f297a57a5a743894a0e4a801fc3','7185105');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'hosting3_col2'
--

--
-- Dumping routines for database 'hosting3_col2'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-05  6:21:04
