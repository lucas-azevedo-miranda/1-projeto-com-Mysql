-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: projeto_steam
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `avaliacoes`
--

DROP TABLE IF EXISTS `avaliacoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avaliacoes` (
  `id_review` int NOT NULL AUTO_INCREMENT,
  `id_jogo` int DEFAULT NULL,
  `nota_metacritic` int DEFAULT NULL,
  `percentual_positivo` int DEFAULT NULL,
  `total_reviews` int DEFAULT NULL,
  PRIMARY KEY (`id_review`),
  KEY `id_jogo` (`id_jogo`),
  CONSTRAINT `avaliacoes_ibfk_1` FOREIGN KEY (`id_jogo`) REFERENCES `jogos` (`id_jogo`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avaliacoes`
--

LOCK TABLES `avaliacoes` WRITE;
/*!40000 ALTER TABLE `avaliacoes` DISABLE KEYS */;
INSERT INTO `avaliacoes` VALUES (1,1,87,90,45000),(2,2,84,96,120000),(3,3,76,78,25000),(4,4,85,80,5000),(5,5,90,95,30000),(6,6,80,85,65000),(7,7,91,94,110000),(8,8,88,92,40000),(9,9,81,95,200000),(11,11,92,98,15000),(12,12,85,95,10000),(13,13,93,96,85000),(14,14,94,95,60000),(15,15,90,92,140000),(16,16,84,88,12000),(17,17,91,93,40000),(18,18,93,97,180000),(19,19,87,91,55000),(20,20,85,93,30000),(21,21,97,98,500000),(22,22,92,94,80000),(23,23,96,96,600000),(25,25,83,75,200000),(26,26,90,97,300000),(27,27,91,95,120000),(28,28,90,96,70000),(29,29,93,95,110000),(30,30,92,94,140000),(31,31,90,90,45000),(32,32,88,93,130000),(33,33,87,88,55000),(34,34,95,97,65000),(35,35,87,85,20000),(36,36,80,89,40000),(37,37,93,96,30000),(38,38,92,91,75000),(39,39,82,93,100000),(40,40,82,90,150000),(41,41,91,97,180000),(42,42,83,92,40000),(43,43,90,98,50000),(44,44,90,95,250000),(45,45,92,96,150000),(46,46,92,94,85000),(47,47,89,91,95000),(48,48,87,89,80000),(49,49,83,85,40000),(50,50,89,92,70000),(51,51,89,94,60000),(52,52,80,88,25000),(53,53,82,90,30000),(54,54,89,92,120000),(55,55,88,94,50000),(56,56,87,96,90000),(57,57,88,97,30000),(58,58,87,91,220000),(59,59,86,94,60000),(60,60,81,92,55000),(61,61,87,90,45000),(62,62,88,87,50000),(63,63,87,92,35000),(64,64,88,94,25000),(65,65,89,96,80000),(66,66,86,95,45000),(67,67,80,88,30000),(68,68,85,94,40000),(69,69,86,92,35000),(70,70,81,90,20000),(71,71,90,95,20000),(74,74,96,95,1200000),(75,75,92,91,50000),(76,76,95,98,5000),(77,77,85,90,18000),(78,78,91,96,35000),(79,79,82,88,400000),(80,80,90,97,85000),(81,81,76,89,250000),(83,83,88,91,110000),(84,84,87,94,200000),(85,85,91,95,180000),(87,87,91,96,30000),(88,88,86,98,200000),(89,89,91,96,150000),(90,90,88,94,80000),(91,91,94,96,55000),(92,92,98,97,1200000),(93,93,91,94,12000),(94,94,88,85,8000),(95,95,96,99,45000),(96,96,92,95,30000),(97,97,93,92,25000),(98,98,90,94,18000),(99,99,85,89,5000),(100,100,89,91,22000);
/*!40000 ALTER TABLE `avaliacoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jogos`
--

DROP TABLE IF EXISTS `jogos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jogos` (
  `id_jogo` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `preco` decimal(10,2) DEFAULT NULL,
  `desenvolvedora` varchar(50) DEFAULT NULL,
  `data_lancamento` date DEFAULT NULL,
  PRIMARY KEY (`id_jogo`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jogos`
--

LOCK TABLES `jogos` WRITE;
/*!40000 ALTER TABLE `jogos` DISABLE KEYS */;
INSERT INTO `jogos` VALUES (1,'Dragon Ball Z: Kakarot',159.90,'CyberConnect2','2020-01-17'),(2,'Naruto Shippuden: Ultimate Ninja Storm 4',79.00,'CyberConnect2','2016-02-04'),(3,'One Piece Odyssey',259.00,'ILCA','2023-01-12'),(4,'Blue Protocol',0.00,'Bandai Namco','2024-06-01'),(5,'Persona 3 Reload',349.00,'Atlus','2024-02-02'),(6,'Lies of P',230.00,'Neowiz Games','2023-09-19'),(7,'Armored Core VI',257.00,'FromSoftware','2023-08-25'),(8,'Final Fantasy XVI',349.90,'Square Enix','2024-09-17'),(9,'Black Myth: Wukong',229.00,'Game Science','2024-08-20'),(11,'Chrono Trigger',50.00,'Square Enix','1995-03-11'),(12,'Bloodborne (Demake)',0.00,'Fan Made','2022-01-31'),(13,'Disco Elysium',75.00,'ZA/UM','2019-10-15'),(14,'The Elder Scrolls IV: Oblivion',49.00,'Bethesda','2006-03-20'),(15,'Mass Effect Legendary Edition',249.00,'BioWare','2021-05-14'),(16,'Dragon Age: The Veilguard',299.00,'BioWare','2024-10-31'),(17,'Baldur\'s Gate 2',37.00,'BioWare','2000-09-21'),(18,'Divinity: Original Sin 2',90.00,'Larian Studios','2017-09-14'),(19,'Tales of Arise',150.00,'Bandai Namco','2021-09-10'),(20,'Ni no Kuni: Wrath of the White Witch',95.00,'Level-5','2011-11-17'),(21,'The Legend of Zelda: Breath of the Wild',299.00,'Nintendo','2017-03-03'),(22,'Final Fantasy VII Rebirth',349.90,'Square Enix','2024-02-29'),(23,'Baldur\'s Gate 3',199.99,'Larian Studios','2023-08-03'),(25,'Starfield',299.00,'Bethesda','2023-09-06'),(26,'Hollow Knight',27.99,'Team Cherry','2017-02-24'),(27,'Ghost of Tsushima',249.90,'Sucker Punch','2020-07-17'),(28,'Spider-Man 2',349.90,'Insomniac Games','2023-10-20'),(29,'Resident Evil 4 Remake',199.00,'Capcom','2023-03-24'),(30,'Street Fighter 6',249.00,'Capcom','2023-06-02'),(31,'Tekken 8',269.00,'Bandai Namco','2024-01-26'),(32,'Monster Hunter Rise',129.00,'Capcom','2021-03-26'),(33,'Dragon\'s Dogma 2',299.00,'Capcom','2024-03-22'),(34,'Persona 5 Royal',249.00,'Atlus','2019-10-31'),(35,'Shin Megami Tensei V',299.00,'Atlus','2021-11-12'),(36,'Granblue Fantasy: Relink',299.00,'Cygames','2024-02-01'),(37,'Metaphor: ReFantazio',349.00,'Atlus','2024-10-11'),(38,'Alan Wake 2',225.00,'Remedy','2023-10-27'),(39,'Control',129.00,'Remedy','2019-08-27'),(40,'Death Stranding',159.00,'Kojima Productions','2019-11-08'),(41,'Nier Automata',107.00,'PlatinumGames','2017-02-23'),(42,'Nier Replicant',249.00,'Toylogic','2021-04-22'),(43,'Hades II',88.00,'Supergiant Games','2024-05-06'),(44,'Sekiro: Shadows Die Twice',199.00,'FromSoftware','2019-03-22'),(45,'Bloodborne',99.00,'FromSoftware','2015-03-24'),(46,'Demon\'s Souls',349.00,'Bluepoint Games','2020-11-12'),(47,'Dark Souls Remastered',155.00,'FromSoftware','2018-05-24'),(48,'Dark Souls II: Scholar',150.00,'FromSoftware','2015-04-01'),(49,'Kingdom Hearts III',249.00,'Square Enix','2019-01-25'),(50,'Yakuza: Like a Dragon',149.00,'SEGA','2020-01-16'),(51,'Like a Dragon: Infinite Wealth',349.00,'SEGA','2024-01-26'),(52,'Judgment',199.00,'SEGA','2018-12-13'),(53,'Lost Judgment',249.00,'SEGA','2021-09-24'),(54,'Cyberpunk 2077: Phantom Liberty',99.00,'CD Projekt Red','2023-09-26'),(55,'The Witcher 2',36.00,'CD Projekt Red','2011-05-17'),(56,'Guilty Gear Strive',129.00,'Arc System Works','2021-06-11'),(57,'BlazBlue: Central Fiction',75.00,'Arc System Works','2015-11-19'),(58,'Dragon Ball FighterZ',149.00,'Arc System Works','2018-01-26'),(59,'Tales of Berseria',129.00,'Bandai Namco','2016-08-18'),(60,'Tales of Vesperia',139.00,'Bandai Namco','2019-01-11'),(61,'Scarlet Nexus',249.00,'Bandai Namco','2021-06-25'),(62,'Code Vein',149.00,'Bandai Namco','2019-09-27'),(63,'Astral Chain',299.00,'PlatinumGames','2019-08-30'),(64,'Bayonetta 3',299.00,'PlatinumGames','2022-10-28'),(65,'Xenoblade Chronicles 3',299.00,'Monolith Soft','2022-07-29'),(66,'Octopath Traveler II',299.00,'Square Enix','2023-02-24'),(67,'Bravely Default II',249.00,'Square Enix','2021-02-26'),(68,'Triangle Strategy',249.00,'Square Enix','2022-03-04'),(69,'Tactics Ogre: Reborn',249.00,'Square Enix','2022-11-11'),(70,'Live A Live',249.00,'Square Enix','2022-07-22'),(71,'Monster Hunter Wilds',279.00,'Capcom','2025-02-28'),(74,'Grand Theft Auto V',69.90,'Rockstar North','2015-04-14'),(75,'Final Fantasy VII Rebirth',349.90,'Square Enix','2024-02-29'),(76,'Hollow Knight: Silksong',0.00,'Team Cherry','2026-12-31'),(77,'Dragon Ball: Sparking! ZERO',282.45,'Spike Chunsoft','2024-10-11'),(78,'Sea of Stars',99.99,'Sabotage Studio','2023-08-29'),(79,'Helldivers 2',199.50,'Arrowhead Game','2024-02-08'),(80,'Dave the Diver',59.99,'MINTROCKET','2023-06-28'),(81,'Palworld',88.99,'Pocketpair','2024-01-19'),(83,'It Takes Two',179.00,'Hazelight Studios','2021-03-26'),(84,'Batman: Arkham Knight',36.99,'Rocksteady Studios','2015-06-23'),(85,'Nier: Automata',107.00,'PlatinumGames','2017-03-17'),(87,'Spelunky 2',37.99,'Mossmouth','2020-09-29'),(88,'Vampire Survivors',12.99,'poncle','2022-10-20'),(89,'Subnautica',57.99,'Unknown Worlds','2018-01-23'),(90,'Phasmophobia',44.99,'Kinetic Games','2020-09-18'),(91,'Monster Hunter Wilds',279.90,'Capcom','2025-02-28'),(92,'Grand Theft Auto VI',349.90,'Rockstar Games','2025-11-20'),(93,'Metaphor: ReFantazio',299.00,'Atlus','2024-10-11'),(94,'Civilization VII',249.00,'Firaxis Games','2025-02-11'),(95,'Hollow Knight: Silksong',120.00,'Team Cherry','2025-06-15'),(96,'Doom: The Dark Ages',199.00,'id Software','2025-08-12'),(97,'Death Stranding 2',349.90,'Kojima Productions','2025-12-01'),(98,'Ghost of Yotei',299.00,'Sucker Punch','2025-10-15'),(99,'South of Midnight',179.00,'Compulsion Games','2025-05-20'),(100,'Fable',249.00,'Playground Games','2025-09-30'),(101,'jogo teste procedure',99.00,'estudio MySQL','2001-12-12');
/*!40000 ALTER TABLE `jogos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requisitos_hardware`
--

DROP TABLE IF EXISTS `requisitos_hardware`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `requisitos_hardware` (
  `id_req` int NOT NULL AUTO_INCREMENT,
  `id_jogo` int DEFAULT NULL,
  `cpu_minima` varchar(50) DEFAULT NULL,
  `gpu_minima` varchar(50) DEFAULT NULL,
  `ram_gb` int DEFAULT NULL,
  PRIMARY KEY (`id_req`),
  KEY `id_jogo` (`id_jogo`),
  CONSTRAINT `requisitos_hardware_ibfk_1` FOREIGN KEY (`id_jogo`) REFERENCES `jogos` (`id_jogo`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requisitos_hardware`
--

LOCK TABLES `requisitos_hardware` WRITE;
/*!40000 ALTER TABLE `requisitos_hardware` DISABLE KEYS */;
INSERT INTO `requisitos_hardware` VALUES (1,1,'Intel Core i5-2400','GTX 660',8),(2,2,'Intel Core i3-530','GTX 460',4),(3,3,'Intel Core i5-4460','GTX 1060',8),(4,4,'Intel Core i5-7600K','RTX 2060',16),(5,5,'Intel Core i7-6700','GTX 1060 6GB',16),(6,6,'Intel Core i5-8400','GTX 1060 6GB',16),(7,7,'Intel Core i7-7700K','RTX 2070',16),(8,8,'Intel Core i7-10700K','RTX 3060 Ti',16),(9,9,'Intel Core i5-8400','GTX 1060 6GB',16),(11,11,'Intel Core i3-2100','GTX 460',2),(12,12,'Intel Core i3-2100','GTX 460',4),(13,13,'Intel Core i5-4690','GTX 970',8),(14,14,'Intel Core 2 Duo','Nvidia 6800',2),(15,15,'Intel Core i7-4790','GTX 1060',16),(16,16,'Intel Core i7-8700K','RTX 3070',16),(17,17,'Intel Core i5-2400','GTX 560 Ti',4),(18,18,'Intel Core i5-2400','GTX 760',8),(19,19,'Intel Core i5-4460','GTX 970',8),(20,20,'Intel Core i3-2100','GTX 650',4),(21,21,'Switch SoC','Switch GPU',4),(22,22,'Intel i5-6400','GTX 1050',8),(23,23,'Intel i5-4690','GTX 970',8),(25,25,'Intel i7-6800K','RTX 2070',16),(26,26,'Intel Core 2 Duo','Nvidia 8800',4),(27,27,'Intel i3-2100','GTX 750',8),(28,28,'Intel i5-2500K','GTX 960',8),(29,29,'Intel i5-7500','GTX 1050 Ti',8),(30,30,'Intel i5-4460','GTX 1060',8),(31,31,'Intel i5-6600','GTX 1660',8),(32,32,'Intel i3-4130','GTX 760',8),(33,33,'Intel i5-10600','RTX 2080',16),(34,34,'Intel i5-3470','GTX 760',8),(35,35,'Intel i5-3470','GTX 760',8),(36,36,'Intel i5-4460','GTX 1060',8),(37,37,'Intel i7-3770','GTX 1060',16),(38,38,'Intel i5-7600K','RTX 3060',16),(39,39,'Intel i5-4690','GTX 1060',8),(40,40,'Intel i7-3770','GTX 1060',8),(41,41,'Intel i3-2100','GTX 770',4),(42,42,'Intel i5-3470','GTX 960',8),(43,43,'Dual Core 2.4GHz','GTX 950',4),(44,44,'Intel i3-2100','GTX 760',4),(45,45,'Intel i5-2500K','GTX 760',4),(46,46,'Intel i5-8400','GTX 1060',16),(47,47,'Intel i3-2100','GTX 460',4),(48,48,'Intel i3-2100','GTX 460',4),(49,49,'Intel i5-2500K','GTX 770',8),(50,50,'Intel i5-3470','GTX 1060',8),(51,51,'Intel i5-6600','RTX 2060',12),(52,52,'Intel i3-2100','GTX 760',4),(53,53,'Intel i5-3470','GTX 760',8),(54,54,'Intel i7-6700','GTX 1060',16),(55,55,'Intel i5-3570','GTX 760',8),(56,56,'Intel i3-2100','GTX 660',4),(57,57,'Intel i3-2100','GTX 650',4),(58,58,'Intel i5-4460','GTX 660',4),(59,59,'Intel i5-2400','GTX 750',4),(60,60,'Intel i5-3470','GTX 760',8),(61,61,'Intel i5-4460','GTX 1060',8),(62,62,'Intel i5-4690','GTX 1060',8),(63,63,'Intel i5-6600','GTX 1060',8),(64,64,'Intel i5-4670','GTX 1060',8),(65,65,'Intel i5-6600','GTX 1060',8),(66,66,'Intel i5-3570','GTX 1060',8),(67,67,'Intel i3-2100','GTX 760',4),(68,68,'Intel i5-2500K','GTX 950',4),(69,69,'Intel i3-2100','GTX 460',4),(70,70,'Intel i3-2100','GTX 460',4),(71,71,'Ryzen 5 3600','RTX 2060',16),(74,74,'Core i5-2500K','GTX 660',8),(75,75,'Ryzen 7 3700X','RTX 3060',16),(76,76,'Core i3-3225','GTX 760',8),(77,77,'Ryzen 5 2600','GTX 980',8),(78,78,'Core i7-4770','GTX 970',8),(79,79,'Ryzen 5 1500X','GTX 1050 Ti',12),(80,80,'Core i3-8100','GTX 750 Ti',8),(81,81,'Ryzen 5 2600','GTX 1050',16),(83,83,'Core i3-2100','GTX 660',8),(84,84,'Core i5-3570','GTX 660',6),(85,85,'Core i5-4690','GTX 770',8),(87,87,'Core i3-7100','GTX 750 Ti',4),(88,88,'Dual Core','Integrated',4),(89,89,'Core i3-4130','GTX 550 Ti',4),(90,90,'Core i5-4590','GTX 970',8),(91,91,'Ryzen 5 3600','RTX 2060',16),(92,92,'Ryzen 7 3700X','RTX 3070',32),(93,93,'Core i5-6600','GTX 1060',8),(94,94,'Ryzen 3 1200','GTX 1050',8),(95,95,'Core i3-3225','GTX 950',8),(96,96,'Ryzen 5 2600','RTX 2060',16),(97,97,'Ryzen 5 3600','RTX 2070',16),(98,98,'Ryzen 5 3600','RTX 2060',16),(99,99,'Ryzen 5 1600','GTX 1060',12),(100,100,'Ryzen 5 3600','RTX 2060',16);
/*!40000 ALTER TABLE `requisitos_hardware` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_performance_jogos`
--

DROP TABLE IF EXISTS `v_performance_jogos`;
/*!50001 DROP VIEW IF EXISTS `v_performance_jogos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_performance_jogos` AS SELECT 
 1 AS `nome`,
 1 AS `desenvolvedora`,
 1 AS `preco`,
 1 AS `nota_metacritic`,
 1 AS `percentual_positivo`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_performance_jogos`
--

/*!50001 DROP VIEW IF EXISTS `v_performance_jogos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_performance_jogos` AS select `j`.`nome` AS `nome`,`j`.`desenvolvedora` AS `desenvolvedora`,`j`.`preco` AS `preco`,`a`.`nota_metacritic` AS `nota_metacritic`,`a`.`percentual_positivo` AS `percentual_positivo` from (`jogos` `j` join `avaliacoes` `a` on((`j`.`id_jogo` = `a`.`id_jogo`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-02 22:36:10
