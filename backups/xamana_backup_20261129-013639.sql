-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: xamana
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `atributo`
--

DROP TABLE IF EXISTS `atributo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `atributo` (
  `id_atributo` bigint(10) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(255) NOT NULL,
  `size` int(10) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `id_fragmento` bigint(10) DEFAULT NULL,
  `descriptor` tinyint(1) DEFAULT NULL,
  `multimedia` tinyint(1) DEFAULT NULL,
  `id_tabla` bigint(10) DEFAULT NULL,
  `gridfsBucket` varchar(255) DEFAULT NULL,
  `pk` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_atributo`),
  KEY `FKAtributo35522` (`id_fragmento`),
  KEY `id_tabla` (`id_tabla`),
  CONSTRAINT `FKAtributo35522` FOREIGN KEY (`id_fragmento`) REFERENCES `fragmento` (`id_fragmento`),
  CONSTRAINT `atributo_ibfk_1` FOREIGN KEY (`id_tabla`) REFERENCES `tabla` (`id_tabla`)
) ENGINE=InnoDB AUTO_INCREMENT=596 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atributo`
--

LOCK TABLES `atributo` WRITE;
/*!40000 ALTER TABLE `atributo` DISABLE KEYS */;
INSERT INTO `atributo` VALUES (442,'string',72,'_id',NULL,0,0,41,NULL,1),(495,'string',64,'SeriesDescription',210,0,0,NULL,NULL,0),(496,'string',64,'MediaStorageSOPInstanceUID',210,0,0,NULL,NULL,0),(497,'int',2,'HighBit',210,0,0,NULL,NULL,0),(498,'date',8,'StudyDate',210,0,0,NULL,NULL,0),(499,'string',64,'PatientID',210,0,0,NULL,NULL,0),(500,'string',72,'_id',210,0,0,NULL,NULL,1),(501,'int',12,'InstanceNumber',211,0,0,NULL,NULL,0),(502,'int',2,'SamplesPerPixel',211,0,0,NULL,NULL,0),(503,'string',16,'BodyPartExamined',211,0,0,NULL,NULL,0),(504,'string',64,'FrameOfReferenceUID',211,0,0,NULL,NULL,0),(505,'string',16,'Modality',211,0,0,NULL,NULL,0),(506,'string',72,'_id',211,0,0,NULL,NULL,1),(507,'string',16,'SpecificCharacterSet',212,0,0,NULL,NULL,0),(508,'int',2,'BitsStored',212,0,0,NULL,NULL,0),(509,'int',2,'Rows',212,0,0,NULL,NULL,0),(510,'string',16,'StudyID',212,0,0,NULL,NULL,0),(511,'int',16,'RescaleSlope',212,0,0,NULL,NULL,0),(512,'string',72,'_id',212,0,0,NULL,NULL,1),(513,'string',64,'SeriesInstanceUID',213,0,0,NULL,NULL,0),(514,'array',96,'ImageOrientationPatient',213,0,0,NULL,NULL,0),(515,'string',64,'SOPInstanceUID',213,0,0,NULL,NULL,0),(516,'int',16,'RescaleIntercept',213,0,0,NULL,NULL,0),(517,'object',64,'PatientName',213,0,0,NULL,NULL,0),(518,'array',32,'PixelSpacing',213,0,0,NULL,NULL,0),(519,'string',72,'_id',213,0,0,NULL,NULL,1),(520,'string',64,'ImplementationClassUID',214,0,0,NULL,NULL,0),(521,'string',64,'PrivateCreatorID',214,0,0,NULL,NULL,0),(522,'string',64,'SOPClassUID',214,0,0,NULL,NULL,0),(523,'string',64,'InstitutionName',214,0,0,NULL,NULL,0),(524,'string',14,'StudyTime',214,0,0,NULL,NULL,0),(525,'string',72,'_id',214,0,0,NULL,NULL,1),(526,'string',64,'StudyDescription',215,0,0,NULL,NULL,0),(527,'int',2,'BitsAllocated',215,0,0,NULL,NULL,0),(528,'string',16,'PhotometricInterpretation',215,0,0,NULL,NULL,0),(529,'string',64,'TransferSyntaxUID',215,0,0,NULL,NULL,0),(530,'int',2,'Columns',215,0,0,NULL,NULL,0),(531,'binData',64,'Tag_0013_1010',215,0,0,NULL,NULL,0),(532,'string',72,'_id',215,0,0,NULL,NULL,1),(533,'array',48,'ImageType',216,0,0,NULL,NULL,0),(534,'string',2,'FileMetaInformationVersion',216,0,0,NULL,NULL,0),(535,'string',16,'ConversionType',216,0,0,NULL,NULL,0),(536,'string',64,'MediaStorageSOPClassUID',216,0,0,NULL,NULL,0),(537,'string',64,'Tag_0013_1013',216,0,0,NULL,NULL,0),(538,'string',72,'_id',216,0,0,NULL,NULL,1),(539,'string',64,'StudyInstanceUID',217,0,0,NULL,NULL,0),(540,'int',2,'PixelRepresentation',217,0,0,NULL,NULL,0),(541,'string',16,'ImplementationVersionName',217,0,0,NULL,NULL,0),(542,'array',48,'ImagePositionPatient',217,0,0,NULL,NULL,0),(543,'string',72,'_id',217,0,0,NULL,NULL,1),(544,'objectId',525522,'PixelData',218,0,1,NULL,'fs',0),(545,'string',72,'_id',218,0,0,NULL,NULL,1),(546,'string',72,'_id',NULL,0,0,43,NULL,1),(547,'string',16,'SpecificCharacterSet',219,0,0,NULL,NULL,0),(548,'int',2,'BitsStored',219,0,0,NULL,NULL,0),(549,'int',2,'Rows',219,0,0,NULL,NULL,0),(550,'string',16,'StudyID',219,0,0,NULL,NULL,0),(551,'double',16,'RescaleSlope',219,0,0,NULL,NULL,0),(552,'string',72,'_id',219,0,0,NULL,NULL,1),(553,'string',64,'ImplementationClassUID',220,0,0,NULL,NULL,0),(554,'string',64,'PrivateCreatorID',220,0,0,NULL,NULL,0),(555,'string',64,'SOPClassUID',220,0,0,NULL,NULL,0),(556,'string',64,'InstitutionName',220,0,0,NULL,NULL,0),(557,'string',14,'StudyTime',220,0,0,NULL,NULL,0),(558,'string',72,'_id',220,0,0,NULL,NULL,1),(559,'int',12,'InstanceNumber',221,0,0,NULL,NULL,0),(560,'int',2,'SamplesPerPixel',221,0,0,NULL,NULL,0),(561,'string',16,'BodyPartExamined',221,0,0,NULL,NULL,0),(562,'string',64,'FrameOfReferenceUID',221,0,0,NULL,NULL,0),(563,'string',16,'Modality',221,0,0,NULL,NULL,0),(564,'string',72,'_id',221,0,0,NULL,NULL,1),(565,'string',64,'SeriesInstanceUID',222,0,0,NULL,NULL,0),(566,'array',96,'ImageOrientationPatient',222,0,0,NULL,NULL,0),(567,'string',64,'SOPInstanceUID',222,0,0,NULL,NULL,0),(568,'double',16,'RescaleIntercept',222,0,0,NULL,NULL,0),(569,'object',64,'PatientName',222,0,0,NULL,NULL,0),(570,'array',32,'PixelSpacing',222,0,0,NULL,NULL,0),(571,'string',72,'_id',222,0,0,NULL,NULL,1),(572,'string',64,'StudyDescription',223,0,0,NULL,NULL,0),(573,'int',2,'BitsAllocated',223,0,0,NULL,NULL,0),(574,'string',16,'PhotometricInterpretation',223,0,0,NULL,NULL,0),(575,'string',64,'TransferSyntaxUID',223,0,0,NULL,NULL,0),(576,'int',2,'Columns',223,0,0,NULL,NULL,0),(577,'binData',64,'Tag_0013_1010',223,0,0,NULL,NULL,0),(578,'string',72,'_id',223,0,0,NULL,NULL,1),(579,'string',64,'SeriesDescription',224,0,0,NULL,NULL,0),(580,'string',64,'MediaStorageSOPInstanceUID',224,0,0,NULL,NULL,0),(581,'int',2,'HighBit',224,0,0,NULL,NULL,0),(582,'date',8,'StudyDate',224,0,0,NULL,NULL,0),(583,'string',64,'PatientID',224,0,0,NULL,NULL,0),(584,'string',72,'_id',224,0,0,NULL,NULL,1),(585,'string',64,'StudyInstanceUID',225,0,0,NULL,NULL,0),(586,'int',2,'PixelRepresentation',225,0,0,NULL,NULL,0),(587,'string',16,'ImplementationVersionName',225,0,0,NULL,NULL,0),(588,'array',48,'ImagePositionPatient',225,0,0,NULL,NULL,0),(589,'string',72,'_id',225,0,0,NULL,NULL,1),(590,'array',48,'ImageType',226,0,0,NULL,NULL,0),(591,'binData',2,'FileMetaInformationVersion',226,0,0,NULL,NULL,0),(592,'string',16,'ConversionType',226,0,0,NULL,NULL,0),(593,'string',64,'MediaStorageSOPClassUID',226,0,0,NULL,NULL,0),(594,'binData',64,'Tag_0013_1013',226,0,0,NULL,NULL,0),(595,'string',72,'_id',226,0,0,NULL,NULL,1);
/*!40000 ALTER TABLE `atributo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `atributo_crud`
--

DROP TABLE IF EXISTS `atributo_crud`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `atributo_crud` (
  `id_atributo` bigint(10) NOT NULL,
  `id_CRUD` bigint(10) NOT NULL,
  PRIMARY KEY (`id_atributo`,`id_CRUD`),
  KEY `FKAtributo_C398973` (`id_CRUD`),
  CONSTRAINT `FKAtributo_C398973` FOREIGN KEY (`id_CRUD`) REFERENCES `crud` (`id_CRUD`),
  CONSTRAINT `FKAtributo_C771807` FOREIGN KEY (`id_atributo`) REFERENCES `atributo` (`id_atributo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atributo_crud`
--

LOCK TABLES `atributo_crud` WRITE;
/*!40000 ALTER TABLE `atributo_crud` DISABLE KEYS */;
/*!40000 ALTER TABLE `atributo_crud` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bd`
--

DROP TABLE IF EXISTS `bd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bd` (
  `id_BD` bigint(10) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `puerto` varchar(255) NOT NULL,
  `gestor` varchar(255) NOT NULL,
  `usr` varchar(255) DEFAULT NULL,
  `psw` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_BD`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bd`
--

LOCK TABLES `bd` WRITE;
/*!40000 ALTER TABLE `bd` DISABLE KEYS */;
INSERT INTO `bd` VALUES (4,'prueba','127.0.0.1:3306','','a','root',NULL),(5,'Prueba','127.0.0.1','3306','a','root',NULL),(6,'Prueba','127.0.0.1','3306','a','root',NULL),(7,'Prueba','127.0.0.1','3306','a','root',NULL),(8,'Prueba','127.0.0.1','3306','a','root',NULL),(9,'prueba','127.0.0.1','3306','a','root',NULL),(10,'prueba','127.0.0.1','3306','a','root',NULL),(11,'Ejemplo2','127.0.0.1','5432','b','postgres','sunny_4teamo'),(12,'Ejemplo2','127.0.0.1','5432','c','postgres','sunny_4teamo'),(13,'Ejemplo2','127.0.0.1','5432','c','postgres','sunny_4teamo'),(14,'Ejemplo2','127.0.0.1','5432','c','postgres','sunny_4teamo'),(15,'Ejemplo2','127.0.0.1','5432','c','postgres','sunny_4teamo'),(16,'Ejemplo2','127.0.0.1','5432','b','postgres','sunny_4teamo'),(17,'Ejemplo2','127.0.0.1','5432','b','postgres','sunny_4teamo'),(18,'Ejemplo2','127.0.0.1','5432','b','postgres','sunny_4teamo'),(19,'Ejemplo2','127.0.0.1','5432','c','postgres','sunny_4teamo'),(20,'Ejemplo2','192.168.200.5','5432','c','postgres','sunny_4teamo'),(21,'Ejemplo2','192.168.200.5','5432','c','postgres','sunny_4teamo'),(22,'Ejemplo2','192.168.200.5','5432','c','postgres','sunny_4teamo'),(23,'Ejemplo2','192.168.200.5','5432','c','postgres','sunny_4teamo'),(24,'Ejemplo2','192.168.200.5','5432','c','postgres','sunny_4teamo'),(25,'Ejemplo2','192.168.200.5','5432','c','postgres','sunny_4teamo'),(26,'prueba','192.168.200.5','3306','a','root',NULL),(27,'Ejemplo2','192.168.200.5','5432','c','postgres','sunny_4teamo'),(28,'prueba','192.168.200.5','3306','a','root',NULL),(29,'HITO_simple','127.0.0.1','27017','d',NULL,NULL),(30,'HITO_simple','127.0.0.1','27017','d',NULL,NULL),(31,'HITO_simple','127.0.0.1','27017','d',NULL,NULL),(45,'pancreas_test','127.0.0.1','27017','d',NULL,NULL),(47,'pancreas_test','127.0.0.1','27017','d',NULL,NULL),(48,'pancreas_ct_tcia','192.168.100.14','27017','d',NULL,NULL);
/*!40000 ALTER TABLE `bd` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crud`
--

DROP TABLE IF EXISTS `crud`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `crud` (
  `id_CRUD` bigint(10) NOT NULL AUTO_INCREMENT,
  `costo_operacion` smallint(2) NOT NULL,
  `tipo` smallint(2) NOT NULL,
  `b_basado_en_contenido` smallint(2) NOT NULL,
  `id_sitio` bigint(10) NOT NULL,
  PRIMARY KEY (`id_CRUD`),
  KEY `FKCRUD500906` (`id_sitio`),
  CONSTRAINT `FKCRUD500906` FOREIGN KEY (`id_sitio`) REFERENCES `sitio` (`id_sitio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crud`
--

LOCK TABLES `crud` WRITE;
/*!40000 ALTER TABLE `crud` DISABLE KEYS */;
/*!40000 ALTER TABLE `crud` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fragmento`
--

DROP TABLE IF EXISTS `fragmento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fragmento` (
  `id_fragmento` bigint(10) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `id_tabla` bigint(10) NOT NULL,
  `id_sitio` bigint(10) NOT NULL,
  `noperaciones` decimal(10,2) DEFAULT NULL,
  `ndesempenio` decimal(10,2) DEFAULT NULL,
  `isCBIR` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_fragmento`),
  KEY `FKFragmento645433` (`id_tabla`),
  KEY `FKFragmento641509` (`id_sitio`),
  CONSTRAINT `FKFragmento641509` FOREIGN KEY (`id_sitio`) REFERENCES `sitio` (`id_sitio`),
  CONSTRAINT `FKFragmento645433` FOREIGN KEY (`id_tabla`) REFERENCES `tabla` (`id_tabla`)
) ENGINE=InnoDB AUTO_INCREMENT=227 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fragmento`
--

LOCK TABLES `fragmento` WRITE;
/*!40000 ALTER TABLE `fragmento` DISABLE KEYS */;
INSERT INTO `fragmento` VALUES (31,'tabla1_f1',3,9,850.00,NULL,0),(32,'tabla1_f2',3,9,200.00,NULL,0),(33,'tabla1_f3',3,9,200.00,NULL,0),(39,'tabla1_f2_1',3,9,100.00,NULL,0),(40,'tabla1_f2_2',3,9,100.00,NULL,0),(41,'tabla1_f3_1',3,9,100.00,NULL,0),(42,'tabla1_f1',7,11,0.00,NULL,0),(43,'tabla1_f2',7,11,0.00,NULL,0),(44,'tabla1_f3',7,11,0.00,NULL,0),(45,'tabla1_f1',8,12,24.00,NULL,0),(46,'tabla1_f2',8,12,24.00,NULL,0),(47,'tabla1_f3',8,12,12.00,NULL,0),(48,'tabla1_f1',9,13,24.00,NULL,0),(49,'tabla1_f2',9,13,24.00,NULL,0),(50,'tabla1_f3',9,13,12.00,NULL,0),(51,'tabla1_f1',17,19,1.00,NULL,0),(52,'tabla1_f2',17,19,1.00,NULL,0),(53,'tabla1_f3',17,19,1.00,NULL,0),(54,'tabla1_f1',18,20,1.00,NULL,0),(55,'tabla1_f2',18,20,1.00,NULL,0),(56,'tabla1_f3',18,20,1.00,NULL,0),(57,'tabla1_f1',19,22,1.00,NULL,0),(58,'tabla1_f2',19,22,1.00,NULL,0),(59,'tabla1_f3',19,22,0.00,NULL,0),(60,'tabla1_f1',21,24,1.00,1.00,0),(61,'tabla1_f2',21,24,1.00,1.00,0),(62,'tabla1_f3',21,24,0.00,0.00,0),(63,'tabla1_f1',23,26,0.72,0.88,0),(64,'tabla1_f2',23,26,0.72,0.88,0),(65,'tabla1_f3',23,26,0.36,0.44,0),(66,'tabla1_f1_2',18,28,0.50,NULL,0),(67,'tabla1_f1_2',18,28,0.50,NULL,0),(68,'tabla1_f1_2',18,28,0.50,NULL,0),(69,'tabla1_f1_2',18,28,0.50,NULL,0),(70,'tabla1_f1_2',18,28,0.50,NULL,0),(71,'tabla1_f1_2',18,28,0.50,NULL,0),(72,'tabla1_f1_2',18,28,0.50,NULL,0),(73,'tabla1_f1',24,30,0.48,0.88,0),(74,'tabla1_f2',24,30,0.48,0.88,0),(75,'tabla1_f3',24,30,0.24,0.44,0),(76,'tabla1_f1_2',24,28,50.00,200.00,0),(77,'tabla1_f1_2_1',24,28,100.00,300.00,0),(78,'tabla1_f1',25,31,0.48,2.40,0),(79,'tabla1_f2',25,31,0.48,2.40,0),(80,'tabla1_f3',25,31,0.24,1.20,0),(81,'tabla1_f1_2',25,28,0.24,NULL,0),(82,'tabla1_f1',26,32,0.48,0.88,0),(83,'tabla1_f2',26,32,0.48,0.88,0),(84,'tabla1_f3',26,32,0.24,0.44,0),(85,'tabla1_f1_2',26,28,5.00,20.00,0),(86,'tabla1_f1_2_1',26,28,10.00,35.00,0),(87,'tabla1_f1',27,33,0.48,2.40,0),(88,'tabla1_f2',27,33,0.48,2.40,0),(89,'tabla1_f3',27,33,0.24,1.20,0),(90,'tabla1_f1_2',27,28,0.24,NULL,0),(91,'multimedia_records_f1',28,34,12.00,51978.00,0),(92,'multimedia_records_f2',28,34,9.00,41758.00,0),(93,'multimedia_records_f3',28,34,10.00,51972.00,0),(94,'multimedia_records_f4',28,34,9.00,51966.00,0),(210,'instances_1',43,36,0.00,55028.00,0),(211,'instances_2',43,11,0.00,43196.00,0),(212,'instances_3',43,36,0.00,13480.00,0),(213,'instances_4',43,36,0.00,97952.00,0),(214,'instances_5',43,11,0.00,112500.00,0),(215,'instances_6',43,11,0.00,82816.00,0),(216,'instances_7',43,11,0.00,77736.00,0),(217,'instances_8',43,36,0.00,35460.00,0),(218,'instances_9',43,36,0.00,42041760.00,1),(219,'instances_1',44,37,0.00,64172.00,0),(220,'instances_2',44,38,0.00,548714.00,0),(221,'instances_3',44,38,0.00,223958.00,0),(222,'instances_4',44,37,0.00,478080.00,0),(223,'instances_5',44,38,0.00,444988.00,0),(224,'instances_6',44,37,0.00,282944.00,0),(225,'instances_7',44,37,0.00,171136.00,0),(226,'instances_8',44,38,0.00,379964.00,0);
/*!40000 ALTER TABLE `fragmento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fragmento_predicado`
--

DROP TABLE IF EXISTS `fragmento_predicado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fragmento_predicado` (
  `id_fragmento` bigint(10) NOT NULL,
  `id_predicado` bigint(10) NOT NULL,
  PRIMARY KEY (`id_fragmento`,`id_predicado`),
  KEY `FKFragmento_207667` (`id_predicado`),
  CONSTRAINT `FKFragmento_207667` FOREIGN KEY (`id_predicado`) REFERENCES `predicado` (`id_predicado`),
  CONSTRAINT `FKFragmento_87642` FOREIGN KEY (`id_fragmento`) REFERENCES `fragmento` (`id_fragmento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fragmento_predicado`
--

LOCK TABLES `fragmento_predicado` WRITE;
/*!40000 ALTER TABLE `fragmento_predicado` DISABLE KEYS */;
/*!40000 ALTER TABLE `fragmento_predicado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `predicado`
--

DROP TABLE IF EXISTS `predicado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `predicado` (
  `id_predicado` bigint(10) NOT NULL AUTO_INCREMENT,
  `frecuencia` int(10) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `nTuplas` int(10) NOT NULL,
  PRIMARY KEY (`id_predicado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `predicado`
--

LOCK TABLES `predicado` WRITE;
/*!40000 ALTER TABLE `predicado` DISABLE KEYS */;
/*!40000 ALTER TABLE `predicado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `predicado_crud`
--

DROP TABLE IF EXISTS `predicado_crud`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `predicado_crud` (
  `id_predicado` bigint(10) NOT NULL,
  `id_CRUD` bigint(10) NOT NULL,
  PRIMARY KEY (`id_predicado`,`id_CRUD`),
  KEY `FKPredicado_697576` (`id_CRUD`),
  CONSTRAINT `FKPredicado_489125` FOREIGN KEY (`id_predicado`) REFERENCES `predicado` (`id_predicado`),
  CONSTRAINT `FKPredicado_697576` FOREIGN KEY (`id_CRUD`) REFERENCES `crud` (`id_CRUD`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `predicado_crud`
--

LOCK TABLES `predicado_crud` WRITE;
/*!40000 ALTER TABLE `predicado_crud` DISABLE KEYS */;
/*!40000 ALTER TABLE `predicado_crud` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sitio`
--

DROP TABLE IF EXISTS `sitio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sitio` (
  `id_sitio` bigint(10) NOT NULL AUTO_INCREMENT,
  `direccion` varchar(255) NOT NULL,
  PRIMARY KEY (`id_sitio`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sitio`
--

LOCK TABLES `sitio` WRITE;
/*!40000 ALTER TABLE `sitio` DISABLE KEYS */;
INSERT INTO `sitio` VALUES (9,'127.0.0.1:3306'),(10,'127.0.0.1:3306'),(11,'127.0.0.1'),(12,'127.0.0.1'),(13,'127.0.0.1'),(14,'127.0.0.1'),(15,'127.0.0.1'),(16,'127.0.0.1'),(17,'127.0.0.1'),(18,'127.0.0.1'),(19,'127.0.0.1'),(20,'192.168.200.5'),(21,'187.190.29.200'),(22,'192.168.200.5'),(23,'192.168.200.5'),(24,'192.168.200.5'),(25,'192.168.200.5'),(26,'192.168.200.5'),(27,'192.168.200.32'),(28,'192.168.200.33'),(29,'192.168.200.33'),(30,'192.168.200.5'),(31,'192.168.200.5'),(32,'192.168.200.5'),(33,'192.168.200.5'),(34,'127.0.0.1'),(35,'192.168.100.149'),(36,'127.0.0.2'),(37,'192.168.100.10'),(38,'192.168.100.14');
/*!40000 ALTER TABLE `sitio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sitio_conexion`
--

DROP TABLE IF EXISTS `sitio_conexion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sitio_conexion` (
  `direccion` varchar(255) NOT NULL,
  `puerto` varchar(255) DEFAULT NULL,
  `basedatos` varchar(255) DEFAULT NULL,
  `gestor` varchar(2) DEFAULT NULL,
  `usuario` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`direccion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sitio_conexion`
--

LOCK TABLES `sitio_conexion` WRITE;
/*!40000 ALTER TABLE `sitio_conexion` DISABLE KEYS */;
INSERT INTO `sitio_conexion` VALUES ('127.0.0.1','27017','pancreas_test','d','',''),('127.0.0.2','27018','pancreas_test','d','',''),('192.168.100.10','27017','pancreas_ct_tcia','d','',''),('192.168.100.14','27017','pancreas_ct_tcia','d','',''),('192.168.100.20','27017','HITO','d','',''),('192.168.100.3','27017','HITO','d','','');
/*!40000 ALTER TABLE `sitio_conexion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tabla`
--

DROP TABLE IF EXISTS `tabla`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tabla` (
  `id_tabla` bigint(10) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `umbral_op` int(10) NOT NULL,
  `umbral_des` int(10) NOT NULL,
  `tipo_frag` varchar(2) NOT NULL,
  `id_BD` bigint(10) NOT NULL,
  `ndesempenio` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_tabla`),
  KEY `FKTabla649936` (`id_BD`),
  CONSTRAINT `FKTabla649936` FOREIGN KEY (`id_BD`) REFERENCES `bd` (`id_BD`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tabla`
--

LOCK TABLES `tabla` WRITE;
/*!40000 ALTER TABLE `tabla` DISABLE KEYS */;
INSERT INTO `tabla` VALUES (3,'tabla1',-99,-98,'a',4,NULL),(4,'tabla1',23,-43,'a',5,NULL),(5,'tabla1',32,-31,'a',6,NULL),(6,'tabla1',32,-31,'a',7,NULL),(7,'tabla1',41,-76,'a',8,NULL),(8,'tabla1',42,-66,'a',9,NULL),(9,'tabla1',33,-64,'a',10,NULL),(10,'tabla1',13,-20,'a',11,NULL),(11,'tabla1',21,-37,'a',12,NULL),(12,'tabla1',21,-37,'a',13,NULL),(13,'tabla1',21,-37,'a',14,NULL),(14,'tabla1',18,-27,'a',15,NULL),(15,'tabla1',18,-56,'a',16,NULL),(16,'tabla1',23,-36,'a',17,NULL),(17,'tabla1',17,-29,'a',18,NULL),(18,'tabla1',20,-28,'a',19,NULL),(19,'tabla1',20,24,'a',20,NULL),(20,'tabla1',20,24,'a',21,NULL),(21,'tabla1',20,24,'a',22,NULL),(22,'tabla1',20,24,'a',23,NULL),(23,'tabla1',20,24,'a',24,NULL),(24,'tabla1',20,24,'a',25,NULL),(25,'tabla1',20,24,'a',26,NULL),(26,'tabla1',20,24,'a',27,NULL),(27,'tabla1',20,24,'a',28,NULL),(28,'multimedia_records',43,59,'a',29,NULL),(29,'multimedia_records',43,59,'a',30,NULL),(30,'multimedia_records',43,59,'a',31,NULL),(41,'instances',50,50,'b',45,NULL),(43,'instances',50,50,'b',47,42559928.00),(44,'instances',50,50,'b',48,NULL);
/*!40000 ALTER TABLE `tabla` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tupla`
--

DROP TABLE IF EXISTS `tupla`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tupla` (
  `id_local` bigint(10) NOT NULL AUTO_INCREMENT,
  `id_remoto` varchar(255) NOT NULL,
  `id_fragmento` bigint(10) NOT NULL,
  PRIMARY KEY (`id_local`),
  KEY `FKTupla358862` (`id_fragmento`),
  CONSTRAINT `FKTupla358862` FOREIGN KEY (`id_fragmento`) REFERENCES `fragmento` (`id_fragmento`)
) ENGINE=InnoDB AUTO_INCREMENT=1947 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tupla`
--

LOCK TABLES `tupla` WRITE;
/*!40000 ALTER TABLE `tupla` DISABLE KEYS */;
INSERT INTO `tupla` VALUES (12,'1.0',31),(13,'2.0',31),(14,'3.0',40),(15,'4.0',39),(16,'5.0',41),(17,'1.0',42),(18,'2.0',42),(19,'3.0',43),(20,'4.0',43),(21,'5.0',44),(22,'1.0',45),(23,'2.0',45),(24,'3.0',46),(25,'4.0',46),(26,'5.0',47),(27,'1.0',48),(28,'2.0',48),(29,'3.0',49),(30,'4.0',49),(31,'5.0',50),(32,'1',51),(33,'2',51),(34,'3',52),(35,'4',52),(36,'5',53),(37,'1',54),(38,'2',72),(39,'3',55),(40,'4',55),(41,'5',56),(42,'1',57),(43,'2',57),(44,'3',58),(45,'4',58),(46,'5',59),(47,'1',60),(48,'2',60),(49,'3',61),(50,'4',61),(51,'5',62),(52,'1',63),(53,'2',63),(54,'3',64),(55,'4',64),(56,'5',65),(57,'1',73),(58,'2',77),(59,'3',74),(60,'4',74),(61,'5',75),(62,'1.0',78),(63,'2.0',81),(64,'3.0',79),(65,'4.0',79),(66,'5.0',80),(67,'1',82),(68,'2',86),(69,'3',83),(70,'4',83),(71,'5',84),(72,'1.0',87),(73,'2.0',90),(74,'3.0',88),(75,'4.0',88),(76,'5.0',89),(77,'615e967cf0f0e30bc461306d',91),(78,'615e9680f0f0e30bc4613070',91),(79,'615e967cf0f0e30bc461306c',91),(80,'615e967ff0f0e30bc461306f',91),(81,'615e967af0f0e30bc461306b',91),(82,'615e967df0f0e30bc461306e',91),(83,'615e9680f0f0e30bc4613071',91),(84,'615e9680f0f0e30bc4613072',91),(85,'615e9680f0f0e30bc4613073',91),(86,'615e9680f0f0e30bc4613074',91),(87,'615e9681f0f0e30bc4613075',91),(88,'615e9682f0f0e30bc4613076',91),(89,'615e9682f0f0e30bc4613077',91),(90,'615e9682f0f0e30bc4613078',91),(91,'615e9682f0f0e30bc4613079',91),(92,'615e9683f0f0e30bc461307a',91),(93,'615e9684f0f0e30bc461307b',91),(94,'615e9684f0f0e30bc461307c',91),(95,'615e9684f0f0e30bc461307d',91),(96,'615e9685f0f0e30bc461307e',91),(97,'615e9687f0f0e30bc461307f',91),(98,'615e968ef0f0e30bc4613080',91),(99,'615e968ff0f0e30bc4613081',91),(100,'615e968ff0f0e30bc4613082',91),(101,'615e9690f0f0e30bc4613083',91),(102,'615e9690f0f0e30bc4613084',91),(103,'615e9690f0f0e30bc4613085',91),(104,'615e9690f0f0e30bc4613087',91),(105,'615e969ff0f0e30bc4613097',91),(106,'615e96a1f0f0e30bc4613098',91),(107,'615e96a1f0f0e30bc4613099',91),(108,'615e96a2f0f0e30bc461309a',91),(109,'615e96a2f0f0e30bc461309c',91),(110,'615e96a2f0f0e30bc461309d',91),(111,'615e96a2f0f0e30bc461309f',91),(112,'615e96a2f0f0e30bc46130a1',91),(113,'615e96a2f0f0e30bc46130a3',91),(114,'615e96a5f0f0e30bc46130a4',91),(115,'615e96b0f0f0e30bc46130a6',91),(116,'615e96b8f0f0e30bc46130a8',91),(117,'615e96b9f0f0e30bc46130aa',91),(118,'615e96c5f0f0e30bc46130ad',91),(119,'615e96c9f0f0e30bc46130b3',91),(120,'615e96ccf0f0e30bc46130bc',91),(121,'615e96d9f0f0e30bc46130c2',91),(122,'615e96d9f0f0e30bc46130c5',91),(123,'615e96dbf0f0e30bc46130cb',91),(124,'615e96dff0f0e30bc46130d2',91),(125,'615e96ebf0f0e30bc46130da',91),(126,'615e96f1f0f0e30bc46130e2',91),(127,'615e970bf0f0e30bc46130ea',91),(128,'615e970cf0f0e30bc46130f2',91),(129,'615e970ef0f0e30bc46130fa',91),(130,'615e9726f0f0e30bc4613102',91),(131,'615e9740f0f0e30bc461310e',91),(132,'615e9799f0f0e30bc4613116',91),(133,'615e97a0f0f0e30bc461311e',91),(134,'615e97a3f0f0e30bc4613126',91),(135,'615e97acf0f0e30bc461312e',91),(136,'615e97aff0f0e30bc4613136',91),(137,'615e97c2f0f0e30bc461313e',91),(138,'615e97c7f0f0e30bc4613146',91),(139,'615e97cff0f0e30bc461314e',91),(140,'615e97d0f0f0e30bc4613156',91),(141,'615e96c6f0f0e30bc46130af',91),(142,'615e96c9f0f0e30bc46130b5',91),(143,'615e96ccf0f0e30bc46130be',91),(144,'615e96d9f0f0e30bc46130c1',91),(145,'615e96d9f0f0e30bc46130c7',91),(146,'615e96dbf0f0e30bc46130cd',91),(147,'615e96e8f0f0e30bc46130d4',91),(148,'615e96eff0f0e30bc46130e0',91),(149,'615e970bf0f0e30bc46130e8',91),(150,'615e970bf0f0e30bc46130ec',91),(151,'615e970cf0f0e30bc46130f0',91),(152,'615e970ef0f0e30bc46130f8',91),(153,'615e9724f0f0e30bc4613100',91),(154,'615e9728f0f0e30bc4613104',91),(155,'615e973ff0f0e30bc461310c',91),(156,'615e9762f0f0e30bc4613114',91),(157,'615e979cf0f0e30bc461311c',91),(158,'615e97a5f0f0e30bc4613128',91),(159,'615e97adf0f0e30bc4613130',91),(160,'615e97bcf0f0e30bc4613138',91),(161,'615e97c3f0f0e30bc4613140',91),(162,'615e97cff0f0e30bc4613150',91),(163,'615e96c9f0f0e30bc46130b1',91),(164,'615e96c9f0f0e30bc46130b7',91),(165,'615e96ccf0f0e30bc46130ba',91),(166,'615e96ccf0f0e30bc46130bd',91),(167,'615e96d3f0f0e30bc46130c0',91),(168,'615e96d9f0f0e30bc46130c6',91),(169,'615e96ddf0f0e30bc46130cf',91),(170,'615e96ebf0f0e30bc46130d7',91),(171,'615e96f2f0f0e30bc46130e3',91),(172,'615e970bf0f0e30bc46130eb',91),(173,'615e970cf0f0e30bc46130ef',91),(174,'615e970cf0f0e30bc46130f3',91),(175,'615e970df0f0e30bc46130f7',91),(176,'615e97d2f0f0e30bc4613158',91),(177,'615e97d5f0f0e30bc461315e',91),(178,'615e97ddf0f0e30bc4613161',91),(179,'615e97def0f0e30bc4613167',91),(180,'615e97e4f0f0e30bc461316d',91),(181,'615e97fef0f0e30bc4613176',91),(182,'615e9805f0f0e30bc4613182',91),(183,'615e9805f0f0e30bc4613188',91),(184,'615e9806f0f0e30bc461318b',91),(185,'615e9808f0f0e30bc4613193',91),(186,'615e970ef0f0e30bc46130fb',91),(187,'615e9726f0f0e30bc4613103',91),(188,'615e972af0f0e30bc4613107',91),(189,'615e973bf0f0e30bc461310b',91),(190,'615e975ef0f0e30bc4613113',91),(191,'615e979bf0f0e30bc461311b',91),(192,'615e97a2f0f0e30bc4613123',91),(193,'615e97a4f0f0e30bc4613127',91),(194,'615e97adf0f0e30bc461312f',91),(195,'615e97b8f0f0e30bc4613137',91),(196,'615e97c2f0f0e30bc461313f',91),(197,'615e97ccf0f0e30bc4613147',91),(198,'615e97cff0f0e30bc461314f',91),(199,'615e96ebf0f0e30bc46130d5',91),(200,'615e96eef0f0e30bc46130dd',91),(201,'615e96f2f0f0e30bc46130e5',91),(202,'615e970bf0f0e30bc46130ed',91),(203,'615e970df0f0e30bc46130f5',91),(204,'615e970ef0f0e30bc46130fd',91),(205,'615e972af0f0e30bc4613105',91),(206,'615e9740f0f0e30bc461310d',91),(207,'615e9765f0f0e30bc4613115',91),(208,'615e97a2f0f0e30bc4613121',91),(209,'615e97d1f0f0e30bc4613157',91),(210,'615e97d5f0f0e30bc461315d',91),(211,'615e97def0f0e30bc4613163',91),(212,'615e97e0f0f0e30bc4613169',91),(213,'615e97eff0f0e30bc461316f',91),(214,'615e9801f0f0e30bc4613178',91),(215,'615e9804f0f0e30bc461317e',91),(216,'615e9805f0f0e30bc4613181',91),(217,'615e9805f0f0e30bc4613187',91),(218,'615e9806f0f0e30bc461318e',91),(219,'615e980af0f0e30bc4613199',91),(220,'615e97aef0f0e30bc4613135',91),(221,'615e97c0f0f0e30bc461313d',91),(222,'615e97ccf0f0e30bc4613149',91),(223,'615e97cff0f0e30bc4613151',91),(224,'615e97d2f0f0e30bc4613159',91),(225,'615e97d3f0f0e30bc461315c',91),(226,'615e97d6f0f0e30bc461315f',91),(227,'615e9690f0f0e30bc4613086',91),(228,'615e9692f0f0e30bc4613088',91),(229,'615e9692f0f0e30bc4613089',91),(230,'615e9694f0f0e30bc461308a',91),(231,'615e9694f0f0e30bc461308b',91),(232,'615e9694f0f0e30bc461308c',91),(233,'615e9694f0f0e30bc461308d',91),(234,'615e9695f0f0e30bc461308e',91),(235,'615e9695f0f0e30bc461308f',91),(236,'615e9696f0f0e30bc4613090',91),(237,'615e9696f0f0e30bc4613091',91),(238,'615e9697f0f0e30bc4613092',91),(239,'615e9697f0f0e30bc4613093',91),(240,'615e9697f0f0e30bc4613094',91),(241,'615e969df0f0e30bc4613095',91),(242,'615e969ff0f0e30bc4613096',91),(243,'615e96a2f0f0e30bc461309b',91),(244,'615e96a2f0f0e30bc461309e',91),(245,'615e96a2f0f0e30bc46130a0',91),(246,'615e96a2f0f0e30bc46130a2',91),(247,'615e96a6f0f0e30bc46130a5',91),(248,'615e96b3f0f0e30bc46130a7',91),(249,'615e96b8f0f0e30bc46130a9',91),(250,'615e96bef0f0e30bc46130ab',91),(251,'615e96c1f0f0e30bc46130ac',91),(252,'615e96c6f0f0e30bc46130b0',91),(253,'615e96c9f0f0e30bc46130b6',91),(254,'615e96caf0f0e30bc46130b9',91),(255,'615e96cff0f0e30bc46130bf',91),(256,'615e96daf0f0e30bc46130c8',91),(257,'615e96dcf0f0e30bc46130ce',91),(258,'615e96ebf0f0e30bc46130d6',91),(259,'615e96eff0f0e30bc46130de',91),(260,'615e96f3f0f0e30bc46130e6',91),(261,'615e970cf0f0e30bc46130ee',91),(262,'615e970df0f0e30bc46130f6',91),(263,'615e970ef0f0e30bc46130fe',91),(264,'615e972af0f0e30bc4613106',91),(265,'615e973bf0f0e30bc461310a',91),(266,'615e9753f0f0e30bc4613112',91),(267,'615e979bf0f0e30bc461311a',91),(268,'615e97a2f0f0e30bc4613122',91),(269,'615e97a8f0f0e30bc461312a',91),(270,'615e97adf0f0e30bc4613132',91),(271,'615e97bcf0f0e30bc461313a',91),(272,'615e97c4f0f0e30bc4613142',91),(273,'615e97ccf0f0e30bc461314a',91),(274,'615e97cff0f0e30bc4613152',91),(275,'615e96c9f0f0e30bc46130b2',91),(276,'615e96caf0f0e30bc46130b8',91),(277,'615e96ccf0f0e30bc46130bb',91),(278,'615e96d9f0f0e30bc46130c4',91),(279,'615e96daf0f0e30bc46130ca',91),(280,'615e96ddf0f0e30bc46130d0',91),(281,'615e96ebf0f0e30bc46130d8',91),(282,'615e96edf0f0e30bc46130dc',91),(283,'615e96f2f0f0e30bc46130e4',91),(284,'615e970cf0f0e30bc46130f4',91),(285,'615e970ef0f0e30bc46130fc',91),(286,'615e9730f0f0e30bc4613108',91),(287,'615e9744f0f0e30bc4613110',91),(288,'615e9799f0f0e30bc4613118',91),(289,'615e97a2f0f0e30bc4613120',91),(290,'615e97a2f0f0e30bc4613124',91),(291,'615e97a9f0f0e30bc461312c',91),(292,'615e97aef0f0e30bc4613134',91),(293,'615e97bcf0f0e30bc461313c',91),(294,'615e97c7f0f0e30bc4613144',91),(295,'615e97ccf0f0e30bc4613148',91),(296,'615e97cdf0f0e30bc461314c',91),(297,'615e96c5f0f0e30bc46130ae',91),(298,'615e96c9f0f0e30bc46130b4',91),(299,'615e96d9f0f0e30bc46130c3',91),(300,'615e96daf0f0e30bc46130c9',91),(301,'615e96dbf0f0e30bc46130cc',91),(302,'615e96dff0f0e30bc46130d3',91),(303,'615e96ecf0f0e30bc46130db',91),(304,'615e96eff0f0e30bc46130df',91),(305,'615e970af0f0e30bc46130e7',91),(306,'615e97cff0f0e30bc4613154',91),(307,'615e97d3f0f0e30bc461315b',91),(308,'615e97def0f0e30bc4613164',91),(309,'615e97e0f0f0e30bc461316a',91),(310,'615e97f2f0f0e30bc4613170',91),(311,'615e97fdf0f0e30bc4613173',91),(312,'615e9802f0f0e30bc4613179',91),(313,'615e9803f0f0e30bc461317c',91),(314,'615e9804f0f0e30bc461317f',91),(315,'615e9805f0f0e30bc4613185',91),(316,'615e9806f0f0e30bc461318f',91),(317,'615e9722f0f0e30bc46130ff',91),(318,'615e9742f0f0e30bc461310f',91),(319,'615e9799f0f0e30bc4613117',91),(320,'615e97a1f0f0e30bc461311f',91),(321,'615e97a9f0f0e30bc461312b',91),(322,'615e97aef0f0e30bc4613133',91),(323,'615e97bcf0f0e30bc461313b',91),(324,'615e97c4f0f0e30bc4613143',91),(325,'615e97ccf0f0e30bc461314b',91),(326,'615e97cff0f0e30bc4613153',91),(327,'615e96ddf0f0e30bc46130d1',91),(328,'615e96ebf0f0e30bc46130d9',91),(329,'615e96f1f0f0e30bc46130e1',91),(330,'615e970bf0f0e30bc46130e9',91),(331,'615e970cf0f0e30bc46130f1',91),(332,'615e970ef0f0e30bc46130f9',91),(333,'615e9726f0f0e30bc4613101',91),(334,'615e9732f0f0e30bc4613109',91),(335,'615e9748f0f0e30bc4613111',91),(336,'615e979bf0f0e30bc4613119',91),(337,'615e979ef0f0e30bc461311d',91),(338,'615e97a3f0f0e30bc4613125',91),(339,'615e97d3f0f0e30bc461315a',91),(340,'615e97dcf0f0e30bc4613160',91),(341,'615e97def0f0e30bc4613166',91),(342,'615e97e4f0f0e30bc461316c',91),(343,'615e97fdf0f0e30bc4613172',91),(344,'615e97fdf0f0e30bc4613175',91),(345,'615e9803f0f0e30bc461317b',91),(346,'615e9805f0f0e30bc4613184',91),(347,'615e9806f0f0e30bc461318a',91),(348,'615e9808f0f0e30bc4613192',91),(349,'615e980af0f0e30bc4613196',91),(350,'615e980bf0f0e30bc461319c',91),(351,'615e980cf0f0e30bc461319f',91),(352,'615e980df0f0e30bc46131a2',91),(353,'615e980df0f0e30bc46131a5',91),(354,'615e980ef0f0e30bc46131a8',91),(355,'615e9810f0f0e30bc46131ab',91),(356,'615e97a8f0f0e30bc4613129',91),(357,'615e97a9f0f0e30bc461312d',91),(358,'615e97adf0f0e30bc4613131',91),(359,'615e97bcf0f0e30bc4613139',91),(360,'615e97c4f0f0e30bc4613141',91),(361,'615e97c7f0f0e30bc4613145',91),(362,'615e97cff0f0e30bc461314d',91),(363,'615e97d0f0f0e30bc4613155',91),(364,'615e97ddf0f0e30bc4613162',91),(365,'615e97def0f0e30bc4613165',91),(366,'615e97dff0f0e30bc4613168',91),(367,'615e97e3f0f0e30bc461316b',91),(368,'615e97e4f0f0e30bc461316e',91),(369,'615e97fcf0f0e30bc4613171',91),(370,'615e97fdf0f0e30bc4613174',91),(371,'615e9800f0f0e30bc4613177',91),(372,'615e9803f0f0e30bc461317a',91),(373,'615e9804f0f0e30bc461317d',91),(374,'615e9805f0f0e30bc4613180',91),(375,'615e9805f0f0e30bc4613183',91),(376,'615e9805f0f0e30bc4613186',91),(377,'615e9805f0f0e30bc4613189',91),(378,'615e9806f0f0e30bc461318c',91),(379,'615e9807f0f0e30bc4613190',91),(380,'615e9808f0f0e30bc4613194',91),(381,'615e980af0f0e30bc4613197',91),(382,'615e980bf0f0e30bc461319a',91),(383,'615e980cf0f0e30bc461319d',91),(384,'615e980df0f0e30bc46131a0',91),(385,'615e980df0f0e30bc46131a3',91),(386,'615e980df0f0e30bc46131a6',91),(387,'615e9810f0f0e30bc46131a9',91),(388,'615e9811f0f0e30bc46131ac',91),(389,'615e9811f0f0e30bc46131ae',91),(390,'615e9811f0f0e30bc46131b0',91),(391,'615e9811f0f0e30bc46131b2',91),(392,'615e9812f0f0e30bc46131b4',91),(393,'615e9812f0f0e30bc46131b6',91),(394,'615e9812f0f0e30bc46131b8',91),(395,'615e9815f0f0e30bc46131ba',91),(396,'615e9806f0f0e30bc461318d',91),(397,'615e9807f0f0e30bc4613191',91),(398,'615e980af0f0e30bc4613195',91),(399,'615e980af0f0e30bc4613198',91),(400,'615e980bf0f0e30bc461319b',91),(401,'615e980cf0f0e30bc461319e',91),(402,'615e980df0f0e30bc46131a1',91),(403,'615e980df0f0e30bc46131a4',91),(404,'615e980df0f0e30bc46131a7',91),(405,'615e9810f0f0e30bc46131aa',91),(406,'615e9811f0f0e30bc46131ad',91),(407,'615e9811f0f0e30bc46131af',91),(408,'615e9811f0f0e30bc46131b1',91),(409,'615e9812f0f0e30bc46131b3',91),(410,'615e9812f0f0e30bc46131b5',91),(411,'615e9812f0f0e30bc46131b7',91),(412,'615e9812f0f0e30bc46131b9',91),(413,'615e9815f0f0e30bc46131bb',91),(414,'615e9815f0f0e30bc46131bd',91),(415,'615e9815f0f0e30bc46131bf',91),(416,'615e9815f0f0e30bc46131c1',91),(417,'615e9816f0f0e30bc46131c3',91),(418,'615e981ef0f0e30bc46131c5',91),(419,'615e9828f0f0e30bc46131c7',91),(420,'615e9830f0f0e30bc46131c9',91),(421,'615e9836f0f0e30bc46131cb',91),(422,'615e9836f0f0e30bc46131cd',91),(423,'615e9847f0f0e30bc46131cf',91),(424,'615e984df0f0e30bc46131d1',91),(425,'615e9888f0f0e30bc46131d3',91),(426,'615e9889f0f0e30bc46131d6',91),(427,'615e988bf0f0e30bc46131d9',91),(428,'615e988cf0f0e30bc46131dc',91),(429,'615e9897f0f0e30bc46131df',91),(430,'615e98aaf0f0e30bc46131e2',91),(431,'615e98abf0f0e30bc46131e5',91),(432,'615e98b8f0f0e30bc46131e9',91),(433,'615e98baf0f0e30bc46131ed',91),(434,'615e98c5f0f0e30bc46131f1',91),(435,'615e98d4f0f0e30bc46131f5',91),(436,'615e98dcf0f0e30bc46131f9',91),(437,'615e98f3f0f0e30bc46131fd',91),(438,'615e98f4f0f0e30bc4613201',91),(439,'615e98faf0f0e30bc4613205',91),(440,'615e98fcf0f0e30bc4613209',91),(441,'615e98fdf0f0e30bc461320d',91),(442,'615e98fdf0f0e30bc4613211',91),(443,'615e9902f0f0e30bc4613215',91),(444,'615e9902f0f0e30bc4613219',91),(445,'615e9904f0f0e30bc461321d',91),(446,'615e9905f0f0e30bc4613221',91),(447,'615e9906f0f0e30bc4613225',91),(448,'615e991df0f0e30bc4613229',91),(449,'615e991ff0f0e30bc461322d',91),(450,'615e9921f0f0e30bc4613231',91),(451,'615e9921f0f0e30bc4613235',91),(452,'615e9923f0f0e30bc4613239',91),(453,'615e9929f0f0e30bc461323d',91),(454,'615e9929f0f0e30bc4613241',91),(455,'615e992af0f0e30bc4613245',91),(456,'615e992af0f0e30bc4613249',91),(457,'615e992cf0f0e30bc461324d',91),(458,'615e9815f0f0e30bc46131bc',91),(459,'615e9815f0f0e30bc46131be',91),(460,'615e9815f0f0e30bc46131c0',91),(461,'615e9815f0f0e30bc46131c2',91),(462,'615e981bf0f0e30bc46131c4',91),(463,'615e9824f0f0e30bc46131c6',91),(464,'615e982cf0f0e30bc46131c8',91),(465,'615e9835f0f0e30bc46131ca',91),(466,'615e9836f0f0e30bc46131cc',91),(467,'615e983ef0f0e30bc46131ce',91),(468,'615e984df0f0e30bc46131d0',91),(469,'615e9858f0f0e30bc46131d2',91),(470,'615e9889f0f0e30bc46131d4',91),(471,'615e988af0f0e30bc46131d7',91),(472,'615e988bf0f0e30bc46131da',91),(473,'615e988cf0f0e30bc46131dd',91),(474,'615e989ef0f0e30bc46131e0',91),(475,'615e98aaf0f0e30bc46131e3',91),(476,'615e98abf0f0e30bc46131e7',91),(477,'615e98b9f0f0e30bc46131eb',91),(478,'615e98baf0f0e30bc46131ef',91),(479,'615e98d0f0f0e30bc46131f3',91),(480,'615e98d5f0f0e30bc46131f7',91),(481,'615e98e1f0f0e30bc46131fb',91),(482,'615e98f4f0f0e30bc46131ff',91),(483,'615e98f7f0f0e30bc4613203',91),(484,'615e98fbf0f0e30bc4613207',91),(485,'615e98fdf0f0e30bc461320b',91),(486,'615e98fdf0f0e30bc461320f',91),(487,'615e9901f0f0e30bc4613213',91),(488,'615e9902f0f0e30bc4613217',91),(489,'615e9904f0f0e30bc461321b',91),(490,'615e9889f0f0e30bc46131d5',91),(491,'615e9905f0f0e30bc461321f',91),(492,'615e9906f0f0e30bc4613223',91),(493,'615e988af0f0e30bc46131d8',91),(494,'615e991df0f0e30bc4613227',91),(495,'615e988bf0f0e30bc46131db',91),(496,'615e9891f0f0e30bc46131de',91),(497,'615e991ff0f0e30bc461322b',91),(498,'615e98a5f0f0e30bc46131e1',91),(499,'615e9921f0f0e30bc461322f',91),(500,'615e98aaf0f0e30bc46131e4',91),(501,'615e9921f0f0e30bc4613233',91),(502,'615e98b5f0f0e30bc46131e8',91),(503,'615e98baf0f0e30bc46131ec',91),(504,'615e9922f0f0e30bc4613237',91),(505,'615e9923f0f0e30bc461323b',91),(506,'615e98bef0f0e30bc46131f0',91),(507,'615e9929f0f0e30bc461323f',91),(508,'615e992af0f0e30bc4613243',91),(509,'615e992af0f0e30bc4613247',91),(510,'615e98d0f0f0e30bc46131f4',91),(511,'615e98d9f0f0e30bc46131f8',91),(512,'615e98f0f0f0e30bc46131fc',91),(513,'615e98f4f0f0e30bc4613200',91),(514,'615e98f7f0f0e30bc4613204',91),(515,'615e98fcf0f0e30bc4613208',91),(516,'615e98fdf0f0e30bc461320c',91),(517,'615e98fdf0f0e30bc4613210',91),(518,'615e9902f0f0e30bc4613214',91),(519,'615e9902f0f0e30bc4613218',91),(520,'615e9904f0f0e30bc461321c',91),(521,'615e992cf0f0e30bc461324b',91),(522,'615e9932f0f0e30bc461324f',91),(523,'615e9932f0f0e30bc4613252',91),(524,'615e9943f0f0e30bc4613255',91),(525,'615e9943f0f0e30bc4613258',91),(526,'615e9944f0f0e30bc461325b',91),(527,'615e9944f0f0e30bc461325e',91),(528,'615e9945f0f0e30bc4613261',91),(529,'615e9946f0f0e30bc4613264',91),(530,'615e9948f0f0e30bc4613267',91),(531,'615e994cf0f0e30bc461326a',91),(532,'615e994df0f0e30bc461326d',91),(533,'615e9950f0f0e30bc4613270',91),(534,'615e9953f0f0e30bc4613273',91),(535,'615e9954f0f0e30bc4613276',91),(536,'615e9957f0f0e30bc4613279',91),(537,'615e9964f0f0e30bc461327c',91),(538,'615e9965f0f0e30bc461327f',91),(539,'615e9968f0f0e30bc4613282',91),(540,'615e9969f0f0e30bc4613285',91),(541,'615e996bf0f0e30bc4613288',91),(542,'615e996df0f0e30bc461328b',91),(543,'615e996ff0f0e30bc461328e',91),(544,'615e9971f0f0e30bc4613291',91),(545,'615e9973f0f0e30bc4613294',91),(546,'615e9973f0f0e30bc4613297',91),(547,'615e9974f0f0e30bc461329a',91),(548,'615e9974f0f0e30bc461329d',91),(549,'615e9976f0f0e30bc46132a0',91),(550,'615e9977f0f0e30bc46132a3',91),(551,'615e9977f0f0e30bc46132a6',91),(552,'615e9978f0f0e30bc46132a9',91),(553,'615e9979f0f0e30bc46132ac',91),(554,'615e997af0f0e30bc46132af',91),(555,'615e997af0f0e30bc46132b3',91),(556,'615e997bf0f0e30bc46132b7',91),(557,'615e997cf0f0e30bc46132bb',91),(558,'615e997ff0f0e30bc46132bf',91),(559,'615e9981f0f0e30bc46132c3',91),(560,'615e9983f0f0e30bc46132c7',91),(561,'615e9995f0f0e30bc46132cb',91),(562,'615e9996f0f0e30bc46132cf',91),(563,'615e9996f0f0e30bc46132d3',91),(564,'615e9996f0f0e30bc46132d7',91),(565,'615e9997f0f0e30bc46132db',91),(566,'615e9997f0f0e30bc46132df',91),(567,'615e9997f0f0e30bc46132e3',91),(568,'615e98abf0f0e30bc46131e6',91),(569,'615e9998f0f0e30bc46132e7',91),(570,'615e9998f0f0e30bc46132eb',91),(571,'615e9999f0f0e30bc46132ef',91),(572,'615e9999f0f0e30bc46132f3',91),(573,'615e98b8f0f0e30bc46131ea',91),(574,'615e98baf0f0e30bc46131ee',91),(575,'615e9999f0f0e30bc46132f7',91),(576,'615e999af0f0e30bc46132fb',91),(577,'615e999cf0f0e30bc46132ff',91),(578,'615e999df0f0e30bc4613303',91),(579,'615e98c9f0f0e30bc46131f2',91),(580,'615e999df0f0e30bc4613307',91),(581,'615e999df0f0e30bc461330b',91),(582,'615e999df0f0e30bc461330f',91),(583,'615e99a6f0f0e30bc4613313',91),(584,'615e98d5f0f0e30bc46131f6',91),(585,'615e99a6f0f0e30bc4613317',91),(586,'615e99a6f0f0e30bc461331b',91),(587,'615e99a7f0f0e30bc461331f',91),(588,'615e99a8f0f0e30bc4613323',91),(589,'615e98def0f0e30bc46131fa',91),(590,'615e99a8f0f0e30bc4613327',91),(591,'615e99a9f0f0e30bc461332b',91),(592,'615e98f4f0f0e30bc46131fe',91),(593,'615e98f6f0f0e30bc4613202',91),(594,'615e9905f0f0e30bc4613220',91),(595,'615e98fbf0f0e30bc4613206',91),(596,'615e98fdf0f0e30bc461320a',91),(597,'615e9906f0f0e30bc4613224',91),(598,'615e98fdf0f0e30bc461320e',91),(599,'615e991df0f0e30bc4613228',91),(600,'615e9901f0f0e30bc4613212',91),(601,'615e991ff0f0e30bc461322c',91),(602,'615e9902f0f0e30bc4613216',91),(603,'615e9921f0f0e30bc4613230',91),(604,'615e9904f0f0e30bc461321a',91),(605,'615e9921f0f0e30bc4613234',91),(606,'615e9905f0f0e30bc461321e',91),(607,'615e9922f0f0e30bc4613238',91),(608,'615e9905f0f0e30bc4613222',91),(609,'615e9923f0f0e30bc461323c',91),(610,'615e991af0f0e30bc4613226',91),(611,'615e9929f0f0e30bc4613240',91),(612,'615e991df0f0e30bc461322a',91),(613,'615e992af0f0e30bc4613244',91),(614,'615e992af0f0e30bc4613248',91),(615,'615e9921f0f0e30bc461322e',91),(616,'615e992cf0f0e30bc461324c',91),(617,'615e9921f0f0e30bc4613232',91),(618,'615e9922f0f0e30bc4613236',91),(619,'615e9932f0f0e30bc4613250',91),(620,'615e9923f0f0e30bc461323a',91),(621,'615e9942f0f0e30bc4613253',91),(622,'615e9929f0f0e30bc461323e',91),(623,'615e9943f0f0e30bc4613256',91),(624,'615e9943f0f0e30bc4613259',91),(625,'615e9944f0f0e30bc461325c',91),(626,'615e9945f0f0e30bc461325f',91),(627,'615e9945f0f0e30bc4613262',91),(628,'615e9946f0f0e30bc4613265',91),(629,'615e9948f0f0e30bc4613268',91),(630,'615e994cf0f0e30bc461326b',91),(631,'615e997af0f0e30bc46132b0',91),(632,'615e997af0f0e30bc46132b4',91),(633,'615e997bf0f0e30bc46132b8',91),(634,'615e997df0f0e30bc46132bc',91),(635,'615e997ff0f0e30bc46132c0',91),(636,'615e9981f0f0e30bc46132c4',91),(637,'615e9984f0f0e30bc46132c8',91),(638,'615e9995f0f0e30bc46132cc',91),(639,'615e9996f0f0e30bc46132d0',91),(640,'615e9996f0f0e30bc46132d4',91),(641,'615e9997f0f0e30bc46132d8',91),(642,'615e9997f0f0e30bc46132dc',91),(643,'615e9997f0f0e30bc46132e0',91),(644,'615e9998f0f0e30bc46132e4',91),(645,'615e9998f0f0e30bc46132e8',91),(646,'615e9998f0f0e30bc46132ec',91),(647,'615e9999f0f0e30bc46132f0',91),(648,'615e9999f0f0e30bc46132f4',91),(649,'615e9999f0f0e30bc46132f8',91),(650,'615e999cf0f0e30bc46132fc',91),(651,'615e999cf0f0e30bc4613300',91),(652,'615e999df0f0e30bc4613304',91),(653,'615e999df0f0e30bc4613308',91),(654,'615e999df0f0e30bc461330c',91),(655,'615e999ef0f0e30bc4613310',91),(656,'615e99a6f0f0e30bc4613314',91),(657,'615e99a6f0f0e30bc4613318',91),(658,'615e99a7f0f0e30bc461331c',91),(659,'615e99a8f0f0e30bc4613320',91),(660,'615e99a8f0f0e30bc4613324',91),(661,'615e99a9f0f0e30bc4613328',91),(662,'615e99a9f0f0e30bc461332c',91),(663,'615e99a9f0f0e30bc461332f',91),(664,'615e99a9f0f0e30bc4613332',91),(665,'615e99a9f0f0e30bc4613335',91),(666,'615e99a9f0f0e30bc4613338',91),(667,'615e99a9f0f0e30bc461333b',91),(668,'615e99aaf0f0e30bc461333e',91),(669,'615e99aaf0f0e30bc4613341',91),(670,'615e99aaf0f0e30bc4613342',91),(671,'615e99aaf0f0e30bc4613343',91),(672,'615e99aaf0f0e30bc4613344',91),(673,'615e99abf0f0e30bc4613347',91),(674,'615e99abf0f0e30bc461334a',91),(675,'615e99acf0f0e30bc461334e',91),(676,'615e99acf0f0e30bc461334f',91),(677,'615e99acf0f0e30bc4613350',91),(678,'615e99acf0f0e30bc4613353',91),(679,'615e99acf0f0e30bc4613354',91),(680,'615e99acf0f0e30bc4613355',91),(681,'615e99adf0f0e30bc461335b',91),(682,'615e99aef0f0e30bc4613361',91),(683,'615e99aff0f0e30bc4613367',91),(684,'615e99aff0f0e30bc461336a',91),(685,'615e99aff0f0e30bc461336d',91),(686,'615e99aff0f0e30bc4613375',91),(687,'615e99b0f0f0e30bc4613378',91),(688,'615e99b0f0f0e30bc4613379',91),(689,'615e99b1f0f0e30bc461337a',91),(690,'615e99b1f0f0e30bc461337d',91),(691,'615e99b2f0f0e30bc461337e',91),(692,'615e99b2f0f0e30bc461337f',91),(693,'615e99b2f0f0e30bc4613380',91),(694,'615e99b3f0f0e30bc4613381',91),(695,'615e99b6f0f0e30bc4613384',91),(696,'615e99b6f0f0e30bc4613388',91),(697,'615e99b7f0f0e30bc461338e',91),(698,'615e99b7f0f0e30bc4613391',91),(699,'615e99b7f0f0e30bc4613394',91),(700,'615e99b7f0f0e30bc461339b',91),(701,'615e99b7f0f0e30bc461339e',91),(702,'615e99b7f0f0e30bc46133a1',91),(703,'615e99b8f0f0e30bc46133a4',91),(704,'615e99b8f0f0e30bc46133a7',91),(705,'615e99b8f0f0e30bc46133aa',91),(706,'615e99b8f0f0e30bc46133ab',91),(707,'615e99b8f0f0e30bc46133ae',91),(708,'615e99b9f0f0e30bc46133b1',91),(709,'615e99b9f0f0e30bc46133b6',91),(710,'615e99b9f0f0e30bc46133b9',91),(711,'615e99bef0f0e30bc46133bc',91),(712,'615e99bef0f0e30bc46133be',91),(713,'615e99bef0f0e30bc46133c0',91),(714,'615e99bff0f0e30bc46133c2',91),(715,'615e99bff0f0e30bc46133c4',91),(716,'615e99bff0f0e30bc46133c6',91),(717,'615e99c9f0f0e30bc46133c8',91),(718,'615e99c9f0f0e30bc46133ca',91),(719,'615e99c9f0f0e30bc46133cb',91),(720,'615e99c9f0f0e30bc46133cc',91),(721,'615e99d1f0f0e30bc46133cd',91),(722,'615e994ef0f0e30bc461326e',91),(723,'615e9950f0f0e30bc4613271',91),(724,'615e9954f0f0e30bc4613274',91),(725,'615e99d1f0f0e30bc46133ce',91),(726,'615e9955f0f0e30bc4613277',91),(727,'615e9957f0f0e30bc461327a',91),(728,'615e9965f0f0e30bc461327d',91),(729,'615e9966f0f0e30bc4613280',91),(730,'615e9968f0f0e30bc4613283',91),(731,'615e996af0f0e30bc4613286',91),(732,'615e99d2f0f0e30bc46133cf',91),(733,'615e99d2f0f0e30bc46133d0',91),(734,'615e996bf0f0e30bc4613289',91),(735,'615e996ef0f0e30bc461328c',91),(736,'615e996ff0f0e30bc461328f',91),(737,'615e9971f0f0e30bc4613292',91),(738,'615e99d2f0f0e30bc46133d1',91),(739,'615e9973f0f0e30bc4613295',91),(740,'615e9973f0f0e30bc4613298',91),(741,'615e9974f0f0e30bc461329b',91),(742,'615e9975f0f0e30bc461329e',91),(743,'615e99d2f0f0e30bc46133d2',91),(744,'615e9976f0f0e30bc46132a1',91),(745,'615e9977f0f0e30bc46132a4',91),(746,'615e9929f0f0e30bc4613242',91),(747,'615e9978f0f0e30bc46132a7',91),(748,'615e9978f0f0e30bc46132aa',91),(749,'615e99d2f0f0e30bc46133d3',91),(750,'615e99d4f0f0e30bc46133d4',91),(751,'615e997af0f0e30bc46132ad',91),(752,'615e997af0f0e30bc46132b1',91),(753,'615e992af0f0e30bc4613246',91),(754,'615e997af0f0e30bc46132b5',91),(755,'615e997bf0f0e30bc46132b9',91),(756,'615e997ef0f0e30bc46132bd',91),(757,'615e9980f0f0e30bc46132c1',91),(758,'615e9982f0f0e30bc46132c5',91),(759,'615e992cf0f0e30bc461324a',91),(760,'615e9995f0f0e30bc46132c9',91),(761,'615e9930f0f0e30bc461324e',91),(762,'615e9995f0f0e30bc46132cd',91),(763,'615e9996f0f0e30bc46132d1',91),(764,'615e9932f0f0e30bc4613251',91),(765,'615e9996f0f0e30bc46132d5',91),(766,'615e9997f0f0e30bc46132d9',91),(767,'615e9942f0f0e30bc4613254',91),(768,'615e9997f0f0e30bc46132dd',91),(769,'615e9997f0f0e30bc46132e1',91),(770,'615e9943f0f0e30bc4613257',91),(771,'615e9998f0f0e30bc46132e5',91),(772,'615e9998f0f0e30bc46132e9',91),(773,'615e9943f0f0e30bc461325a',91),(774,'615e9999f0f0e30bc46132ed',91),(775,'615e9999f0f0e30bc46132f1',91),(776,'615e9999f0f0e30bc46132f5',91),(777,'615e9999f0f0e30bc46132f9',91),(778,'615e9944f0f0e30bc461325d',91),(779,'615e999cf0f0e30bc46132fd',91),(780,'615e999cf0f0e30bc4613301',91),(781,'615e9945f0f0e30bc4613260',91),(782,'615e999df0f0e30bc4613305',91),(783,'615e999df0f0e30bc4613309',91),(784,'615e999df0f0e30bc461330d',91),(785,'615e999ef0f0e30bc4613311',91),(786,'615e9946f0f0e30bc4613263',91),(787,'615e99a6f0f0e30bc4613315',91),(788,'615e99a6f0f0e30bc4613319',91),(789,'615e9947f0f0e30bc4613266',91),(790,'615e994af0f0e30bc4613269',91),(791,'615e99a7f0f0e30bc461331d',91),(792,'615e99a8f0f0e30bc4613321',91),(793,'615e994df0f0e30bc461326c',91),(794,'615e994ff0f0e30bc461326f',91),(795,'615e99a8f0f0e30bc4613325',91),(796,'615e9951f0f0e30bc4613272',91),(797,'615e9954f0f0e30bc4613275',91),(798,'615e9956f0f0e30bc4613278',91),(799,'615e9964f0f0e30bc461327b',91),(800,'615e99a9f0f0e30bc4613329',91),(801,'615e99a9f0f0e30bc461332d',91),(802,'615e9965f0f0e30bc461327e',91),(803,'615e9967f0f0e30bc4613281',91),(804,'615e99a9f0f0e30bc4613330',91),(805,'615e99a9f0f0e30bc4613333',91),(806,'615e9968f0f0e30bc4613284',91),(807,'615e996bf0f0e30bc4613287',91),(808,'615e99a9f0f0e30bc4613336',91),(809,'615e99a9f0f0e30bc4613339',91),(810,'615e996cf0f0e30bc461328a',91),(811,'615e996ff0f0e30bc461328d',91),(812,'615e9970f0f0e30bc4613290',91),(813,'615e99a9f0f0e30bc461333c',91),(814,'615e9972f0f0e30bc4613293',91),(815,'615e9973f0f0e30bc4613296',91),(816,'615e9974f0f0e30bc4613299',91),(817,'615e9974f0f0e30bc461329c',91),(818,'615e99aaf0f0e30bc461333f',91),(819,'615e99aaf0f0e30bc4613345',91),(820,'615e99abf0f0e30bc4613348',91),(821,'615e99abf0f0e30bc461334b',91),(822,'615e99abf0f0e30bc461334c',91),(823,'615e99acf0f0e30bc4613351',91),(824,'615e99adf0f0e30bc4613356',91),(825,'615e99aef0f0e30bc461335c',91),(826,'615e99aef0f0e30bc4613362',91),(827,'615e99aff0f0e30bc4613368',91),(828,'615e9975f0f0e30bc461329f',91),(829,'615e9976f0f0e30bc46132a2',91),(830,'615e9977f0f0e30bc46132a5',91),(831,'615e9978f0f0e30bc46132a8',91),(832,'615e99aff0f0e30bc461336b',91),(833,'615e99aff0f0e30bc461336e',91),(834,'615e99aff0f0e30bc4613376',91),(835,'615e99b1f0f0e30bc461337b',91),(836,'615e99b6f0f0e30bc4613382',91),(837,'615e99b6f0f0e30bc4613385',91),(838,'615e99b6f0f0e30bc4613386',91),(839,'615e99b6f0f0e30bc4613389',91),(840,'615e99b6f0f0e30bc461338a',91),(841,'615e99b6f0f0e30bc461338b',91),(842,'615e99b6f0f0e30bc461338c',91),(843,'615e99b7f0f0e30bc461338f',91),(844,'615e9978f0f0e30bc46132ab',91),(845,'615e997af0f0e30bc46132ae',91),(846,'615e997af0f0e30bc46132b2',91),(847,'615e99b7f0f0e30bc4613392',91),(848,'615e99b7f0f0e30bc4613395',91),(849,'615e99b7f0f0e30bc461339c',91),(850,'615e99b7f0f0e30bc461339f',91),(851,'615e99b7f0f0e30bc46133a2',91),(852,'615e99b8f0f0e30bc46133a5',91),(853,'615e99b8f0f0e30bc46133a8',91),(854,'615e99b8f0f0e30bc46133ac',91),(855,'615e99b8f0f0e30bc46133af',91),(856,'615e99b9f0f0e30bc46133b2',91),(857,'615e99b9f0f0e30bc46133b7',91),(858,'615e997bf0f0e30bc46132b6',91),(859,'615e997cf0f0e30bc46132ba',91),(860,'615e997ef0f0e30bc46132be',91),(861,'615e9980f0f0e30bc46132c2',91),(862,'615e9982f0f0e30bc46132c6',91),(863,'615e9995f0f0e30bc46132ca',91),(864,'615e9996f0f0e30bc46132ce',91),(865,'615e9996f0f0e30bc46132d2',91),(866,'615e9996f0f0e30bc46132d6',91),(867,'615e99bef0f0e30bc46133ba',91),(868,'615e9997f0f0e30bc46132da',91),(869,'615e9997f0f0e30bc46132de',91),(870,'615e9997f0f0e30bc46132e2',91),(871,'615e9998f0f0e30bc46132e6',91),(872,'615e9998f0f0e30bc46132ea',91),(873,'615e9999f0f0e30bc46132ee',91),(874,'615e9999f0f0e30bc46132f2',91),(875,'615e9999f0f0e30bc46132f6',91),(876,'615e9999f0f0e30bc46132fa',91),(877,'615e999cf0f0e30bc46132fe',91),(878,'615e999df0f0e30bc4613302',91),(879,'615e999df0f0e30bc4613306',91),(880,'615e999df0f0e30bc461330a',91),(881,'615e999df0f0e30bc461330e',91),(882,'615e999ef0f0e30bc4613312',91),(883,'615e99a6f0f0e30bc4613316',91),(884,'615e99a6f0f0e30bc461331a',91),(885,'615e99a7f0f0e30bc461331e',91),(886,'615e99a8f0f0e30bc4613322',91),(887,'615e99a8f0f0e30bc4613326',91),(888,'615e99a9f0f0e30bc461332a',91),(889,'615e99a9f0f0e30bc461332e',91),(890,'615e99a9f0f0e30bc4613331',91),(891,'615e99a9f0f0e30bc4613334',91),(892,'615e99a9f0f0e30bc4613337',91),(893,'615e99a9f0f0e30bc461333a',91),(894,'615e99aaf0f0e30bc461333d',91),(895,'615e99aaf0f0e30bc4613340',91),(896,'615e99abf0f0e30bc4613346',91),(897,'615e99abf0f0e30bc4613349',91),(898,'615e99abf0f0e30bc461334d',91),(899,'615e99acf0f0e30bc4613352',91),(900,'615e99adf0f0e30bc4613357',91),(901,'615e99adf0f0e30bc4613358',91),(902,'615e99adf0f0e30bc4613359',91),(903,'615e99adf0f0e30bc461335a',91),(904,'615e99aef0f0e30bc461335d',91),(905,'615e99aef0f0e30bc461335e',91),(906,'615e99aef0f0e30bc461335f',91),(907,'615e99aef0f0e30bc4613360',91),(908,'615e99aef0f0e30bc4613363',91),(909,'615e99aef0f0e30bc4613364',91),(910,'615e99aff0f0e30bc4613365',91),(911,'615e99aff0f0e30bc4613366',91),(912,'615e99aff0f0e30bc4613369',91),(913,'615e99aff0f0e30bc461336c',91),(914,'615e99aff0f0e30bc461336f',91),(915,'615e99aff0f0e30bc4613370',91),(916,'615e99aff0f0e30bc4613371',91),(917,'615e99aff0f0e30bc4613372',91),(918,'615e99aff0f0e30bc4613373',91),(919,'615e99aff0f0e30bc4613374',91),(920,'615e99b0f0f0e30bc4613377',91),(921,'615e99b1f0f0e30bc461337c',91),(922,'615e99b6f0f0e30bc4613383',91),(923,'615e99b6f0f0e30bc4613387',91),(924,'615e99b6f0f0e30bc461338d',91),(925,'615e99b7f0f0e30bc4613390',91),(926,'615e99b7f0f0e30bc4613393',91),(927,'615e99b7f0f0e30bc4613396',91),(928,'615e99b7f0f0e30bc4613397',91),(929,'615e99b7f0f0e30bc4613398',91),(930,'615e99b7f0f0e30bc4613399',91),(931,'615e99b7f0f0e30bc461339a',91),(932,'615e99b7f0f0e30bc461339d',91),(933,'615e99b7f0f0e30bc46133a0',91),(934,'615e99b7f0f0e30bc46133a3',91),(935,'615e99b8f0f0e30bc46133a6',91),(936,'615e99b8f0f0e30bc46133a9',91),(937,'615e99b8f0f0e30bc46133ad',91),(938,'615e99b8f0f0e30bc46133b0',91),(939,'615e99b9f0f0e30bc46133b3',91),(940,'615e99b9f0f0e30bc46133b4',91),(941,'615e99b9f0f0e30bc46133b5',91),(942,'615e99b9f0f0e30bc46133b8',91),(943,'615e99bef0f0e30bc46133bb',91),(944,'615e99bef0f0e30bc46133bd',91),(945,'615e99bef0f0e30bc46133bf',91),(946,'615e99bff0f0e30bc46133c1',91),(947,'615e99bff0f0e30bc46133c3',91),(948,'615e99bff0f0e30bc46133c5',91),(949,'615e99c3f0f0e30bc46133c7',91),(950,'615e99c9f0f0e30bc46133c9',91),(951,'6f257ea2',92),(952,'IMG1662',92),(953,'IMG1663',92),(954,'IMG1664',92),(955,'IMG1789',92),(956,'IMG1665',92),(957,'IMG1780',92),(958,'IMG1782',92),(959,'IMG1793',92),(960,'IMG1799',92),(961,'IMG1803',92),(962,'IMG1808',92),(963,'IMG1812',92),(964,'IMG1785',92),(965,'IMG1816',92),(966,'IMG1788',92),(967,'IMG1820',92),(968,'IMG1792',92),(969,'IMG1824',92),(970,'IMG1796',92),(971,'IMG1828',92),(972,'IMG1802',92),(973,'IMG1807',92),(974,'IMG1811',92),(975,'IMG1832',92),(976,'IMG1836',92),(977,'IMG1815',92),(978,'IMG1840',92),(979,'IMG1819',92),(980,'IMG1687',92),(981,'IMG1781',92),(982,'IMG1844',92),(983,'IMG1823',92),(984,'IMG1783',92),(985,'IMG1848',92),(986,'IMG1827',92),(987,'IMG1784',92),(988,'IMG1786',92),(989,'IMG1831',92),(990,'IMG1787',92),(991,'IMG1835',92),(992,'IMG1790',92),(993,'IMG1839',92),(994,'IMG1794',92),(995,'IMG1852',92),(996,'IMG1791',92),(997,'IMG1843',92),(998,'IMG1800',92),(999,'IMG1856',92),(1000,'IMG1804',92),(1001,'IMG1795',92),(1002,'IMG1860',92),(1003,'IMG1847',92),(1004,'IMG1809',92),(1005,'IMG1801',92),(1006,'IMG1864',92),(1007,'IMG1868',92),(1008,'IMG1805',92),(1009,'IMG1851',92),(1010,'IMG1872',92),(1011,'IMG1876',92),(1012,'IMG1813',92),(1013,'IMG1810',92),(1014,'IMG1880',92),(1015,'IMG1884',92),(1016,'IMG1855',92),(1017,'IMG1814',92),(1018,'IMG1888',92),(1019,'IMG1817',92),(1020,'IMG1892',92),(1021,'IMG1821',92),(1022,'IMG1896',92),(1023,'IMG1818',92),(1024,'IMG1825',92),(1025,'IMG1829',92),(1026,'IMG1833',92),(1027,'IMG1822',92),(1028,'IMG1837',92),(1029,'IMG1841',92),(1030,'IMG1826',92),(1031,'IMG1830',92),(1032,'IMG1845',92),(1033,'IMG1834',92),(1034,'IMG1849',92),(1035,'IMG1838',92),(1036,'IMG1853',92),(1037,'IMG1842',92),(1038,'IMG1857',92),(1039,'IMG1861',92),(1040,'IMG1846',92),(1041,'IMG1865',92),(1042,'IMG1869',92),(1043,'IMG1873',92),(1044,'IMG1850',92),(1045,'IMG1877',92),(1046,'IMG1881',92),(1047,'IMG1885',92),(1048,'IMG1854',92),(1049,'IMG1889',92),(1050,'IMG1858',92),(1051,'IMG1862',92),(1052,'IMG1866',92),(1053,'IMG1870',92),(1054,'IMG1874',92),(1055,'IMG1878',92),(1056,'IMG1882',92),(1057,'IMG1886',92),(1058,'IMG1890',92),(1059,'IMG1894',92),(1060,'IMG1898',92),(1061,'IMG1902',92),(1062,'IMG1859',92),(1063,'IMG1863',92),(1064,'IMG1867',92),(1065,'IMG1871',92),(1066,'IMG1875',92),(1067,'IMG1879',92),(1068,'IMG1883',92),(1069,'IMG1887',92),(1070,'IMG1891',92),(1071,'IMG1895',92),(1072,'IMG1899',92),(1073,'IMG1904',92),(1074,'IMG1911',92),(1075,'IMG1915',92),(1076,'IMG1919',92),(1077,'IMG1923',92),(1078,'IMG1927',92),(1079,'IMG1931',92),(1080,'IMG726',92),(1081,'IMG820',92),(1082,'IMG865',92),(1083,'d872b657',92),(1084,'IMG1900',92),(1085,'IMG1905',92),(1086,'IMG1912',92),(1087,'IMG1916',92),(1088,'IMG1910',92),(1089,'IMG1920',92),(1090,'IMG1914',92),(1091,'IMG1893',92),(1092,'IMG1924',92),(1093,'IMG1897',92),(1094,'IMG1918',92),(1095,'IMG1901',92),(1096,'IMG1909',92),(1097,'IMG1922',92),(1098,'IMG1928',92),(1099,'IMG1913',92),(1100,'IMG1917',92),(1101,'IMG450',92),(1102,'IMG1926',92),(1103,'IMG1921',92),(1104,'IMG1930',92),(1105,'IMG1925',92),(1106,'IMG739',92),(1107,'IMG1929',92),(1108,'IMG725',92),(1109,'IMG492',92),(1110,'IMG830',92),(1111,'IMG812',92),(1112,'IMG841',92),(1113,'IMG819',92),(1114,'IMG860',92),(1115,'IMG959',92),(1116,'IMG968',92),(1117,'IMG967',92),(1118,'IMG1790000',92),(1119,'IMG102',93),(1120,'IMG106',93),(1121,'IMG110',93),(1122,'IMG114',93),(1123,'IMG118',93),(1124,'IMG138',93),(1125,'IMG142',93),(1126,'IMG146',93),(1127,'IMG150',93),(1128,'IMG1547',93),(1129,'IMG1551',93),(1130,'IMG1555',93),(1131,'IMG1562',93),(1132,'IMG1566',93),(1133,'IMG1570',93),(1134,'IMG1574',93),(1135,'IMG1',93),(1136,'IMG101',93),(1137,'IMG105',93),(1138,'IMG100',93),(1139,'IMG109',93),(1140,'IMG113',93),(1141,'IMG117',93),(1142,'IMG121',93),(1143,'IMG141',93),(1144,'IMG103',93),(1145,'IMG107',93),(1146,'IMG145',93),(1147,'IMG104',93),(1148,'IMG108',93),(1149,'IMG149',93),(1150,'IMG1546',93),(1151,'IMG1550',93),(1152,'IMG111',93),(1153,'IMG112',93),(1154,'IMG1554',93),(1155,'IMG1561',93),(1156,'IMG115',93),(1157,'IMG119',93),(1158,'IMG116',93),(1159,'IMG120',93),(1160,'IMG140',93),(1161,'IMG139',93),(1162,'IMG143',93),(1163,'IMG144',93),(1164,'IMG147',93),(1165,'IMG151',93),(1166,'IMG1548',93),(1167,'IMG148',93),(1168,'IMG152',93),(1169,'IMG1578',93),(1170,'IMG1565',93),(1171,'IMG1549',93),(1172,'IMG1552',93),(1173,'IMG1582',93),(1174,'IMG1553',93),(1175,'IMG1569',93),(1176,'IMG1560',93),(1177,'IMG1586',93),(1178,'IMG1556',93),(1179,'IMG1564',93),(1180,'IMG1590',93),(1181,'IMG1573',93),(1182,'IMG1563',93),(1183,'IMG1568',93),(1184,'IMG1594',93),(1185,'IMG1567',93),(1186,'IMG1598',93),(1187,'IMG1572',93),(1188,'IMG1577',93),(1189,'IMG1571',93),(1190,'IMG1602',93),(1191,'IMG1576',93),(1192,'IMG1581',93),(1193,'IMG1575',93),(1194,'IMG1606',93),(1195,'IMG1585',93),(1196,'IMG1580',93),(1197,'IMG1610',93),(1198,'IMG1589',93),(1199,'IMG1584',93),(1200,'IMG1593',93),(1201,'IMG1614',93),(1202,'IMG1597',93),(1203,'IMG1588',93),(1204,'IMG1592',93),(1205,'IMG1601',93),(1206,'IMG1618',93),(1207,'IMG1622',93),(1208,'IMG1605',93),(1209,'IMG1626',93),(1210,'IMG1630',93),(1211,'IMG1642',93),(1212,'IMG1646',93),(1213,'IMG1650',93),(1214,'IMG1654',93),(1215,'IMG1658',93),(1216,'IMG1666',93),(1217,'IMG1670',93),(1218,'IMG1674',93),(1219,'IMG1679',93),(1220,'IMG1683',93),(1221,'IMG1688',93),(1222,'IMG1692',93),(1223,'IMG1696',93),(1224,'IMG1700',93),(1225,'IMG1704',93),(1226,'IMG1708',93),(1227,'IMG1712',93),(1228,'IMG1717',93),(1229,'IMG1721',93),(1230,'IMG1725',93),(1231,'IMG1609',93),(1232,'IMG1613',93),(1233,'IMG1579',93),(1234,'IMG1617',93),(1235,'IMG1583',93),(1236,'IMG1596',93),(1237,'IMG1621',93),(1238,'IMG1587',93),(1239,'IMG1600',93),(1240,'IMG1625',93),(1241,'IMG1591',93),(1242,'IMG1604',93),(1243,'IMG1608',93),(1244,'IMG1629',93),(1245,'IMG1595',93),(1246,'IMG1612',93),(1247,'IMG1641',93),(1248,'IMG1599',93),(1249,'IMG1616',93),(1250,'IMG1645',93),(1251,'IMG1649',93),(1252,'IMG1620',93),(1253,'IMG1603',93),(1254,'IMG1653',93),(1255,'IMG1657',93),(1256,'IMG1607',93),(1257,'IMG1624',93),(1258,'IMG1661',93),(1259,'IMG1611',93),(1260,'IMG1628',93),(1261,'IMG1669',93),(1262,'IMG1615',93),(1263,'IMG1632',93),(1264,'IMG1673',93),(1265,'IMG1619',93),(1266,'IMG1678',93),(1267,'IMG1644',93),(1268,'IMG1682',93),(1269,'IMG1623',93),(1270,'IMG1686',93),(1271,'IMG1648',93),(1272,'IMG1627',93),(1273,'IMG1691',93),(1274,'IMG1652',93),(1275,'IMG1631',93),(1276,'IMG1656',93),(1277,'IMG1695',93),(1278,'IMG1643',93),(1279,'IMG1660',93),(1280,'IMG1699',93),(1281,'IMG1647',93),(1282,'IMG1703',93),(1283,'IMG1668',93),(1284,'IMG1651',93),(1285,'IMG1707',93),(1286,'IMG1672',93),(1287,'IMG1655',93),(1288,'IMG1711',93),(1289,'IMG1677',93),(1290,'IMG1716',93),(1291,'IMG1681',93),(1292,'IMG1659',93),(1293,'IMG1720',93),(1294,'IMG1685',93),(1295,'IMG1724',93),(1296,'IMG1667',93),(1297,'IMG1690',93),(1298,'IMG1728',93),(1299,'IMG1671',93),(1300,'IMG1694',93),(1301,'IMG1730',93),(1302,'IMG1675',93),(1303,'IMG1698',93),(1304,'IMG1732',93),(1305,'IMG1680',93),(1306,'IMG1702',93),(1307,'IMG1734',93),(1308,'IMG1706',93),(1309,'IMG1684',93),(1310,'IMG1736',93),(1311,'IMG1710',93),(1312,'IMG1689',93),(1313,'IMG1693',93),(1314,'IMG1737',93),(1315,'IMG1715',93),(1316,'IMG1719',93),(1317,'IMG1738',93),(1318,'IMG1697',93),(1319,'IMG1723',93),(1320,'IMG1701',93),(1321,'IMG1727',93),(1322,'IMG1705',93),(1323,'IMG1729',93),(1324,'IMG1709',93),(1325,'IMG1731',93),(1326,'IMG1713',93),(1327,'IMG1733',93),(1328,'IMG1718',93),(1329,'IMG1735',93),(1330,'IMG1722',93),(1331,'IMG1726',93),(1332,'IMG1739',93),(1333,'IMG1740',93),(1334,'IMG1741',93),(1335,'IMG1742',93),(1336,'IMG1743',93),(1337,'IMG1744',93),(1338,'IMG1745',93),(1339,'IMG1746',93),(1340,'IMG1747',93),(1341,'IMG1748',93),(1342,'IMG1749',93),(1343,'IMG1750',93),(1344,'IMG1751',93),(1345,'IMG1752',93),(1346,'IMG1753',93),(1347,'IMG1754',93),(1348,'IMG1755',93),(1349,'IMG1756',93),(1350,'IMG1757',93),(1351,'IMG1758',93),(1352,'IMG1759',93),(1353,'IMG1760',93),(1354,'IMG1761',93),(1355,'IMG1762',93),(1356,'IMG1763',93),(1357,'IMG1764',93),(1358,'IMG1765',93),(1359,'IMG1766',93),(1360,'IMG1767',93),(1361,'IMG1768',93),(1362,'IMG1769',93),(1363,'IMG1770',93),(1364,'IMG1771',93),(1365,'IMG1772',93),(1366,'IMG1773',93),(1367,'IMG1774',93),(1368,'IMG1775',93),(1369,'IMG1776',93),(1370,'IMG1777',93),(1371,'IMG1778',93),(1372,'IMG1779',93),(1373,'IMG1797',93),(1374,'IMG1798',93),(1375,'IMG1903',93),(1376,'IMG1906',93),(1377,'IMG1907',93),(1378,'IMG1908',93),(1379,'IMG360',93),(1380,'IMG362',93),(1381,'IMG364',93),(1382,'IMG368',93),(1383,'IMG372',93),(1384,'IMG376',93),(1385,'IMG380',93),(1386,'IMG384',93),(1387,'IMG388',93),(1388,'IMG394',93),(1389,'IMG398',93),(1390,'IMG403',93),(1391,'IMG407',93),(1392,'IMG411',93),(1393,'IMG415',93),(1394,'IMG419',93),(1395,'IMG425',93),(1396,'IMG429',93),(1397,'IMG433',93),(1398,'IMG437',93),(1399,'IMG442',93),(1400,'IMG446',93),(1401,'IMG451',93),(1402,'IMG455',93),(1403,'IMG459',93),(1404,'IMG464',93),(1405,'IMG468',93),(1406,'IMG472',93),(1407,'IMG476',93),(1408,'IMG489',93),(1409,'IMG502',93),(1410,'IMG506',93),(1411,'IMG510',93),(1412,'IMG514',93),(1413,'IMG518',93),(1414,'IMG522',93),(1415,'IMG607',93),(1416,'IMG611',93),(1417,'IMG615',93),(1418,'IMG619',93),(1419,'IMG623',93),(1420,'IMG627',93),(1421,'IMG631',93),(1422,'IMG635',93),(1423,'IMG639',93),(1424,'IMG643',93),(1425,'IMG651',93),(1426,'IMG655',93),(1427,'IMG659',93),(1428,'IMG663',93),(1429,'IMG667',93),(1430,'IMG671',93),(1431,'IMG675',93),(1432,'IMG680',93),(1433,'IMG684',93),(1434,'IMG688',93),(1435,'IMG693',93),(1436,'IMG697',93),(1437,'IMG701',93),(1438,'IMG705',93),(1439,'IMG710',93),(1440,'IMG714',93),(1441,'IMG718',93),(1442,'IMG724',93),(1443,'IMG731',93),(1444,'IMG735',93),(1445,'IMG743',93),(1446,'IMG747',93),(1447,'IMG751',93),(1448,'IMG755',93),(1449,'IMG760',93),(1450,'IMG764',93),(1451,'IMG768',93),(1452,'IMG772',93),(1453,'IMG776',93),(1454,'IMG784',93),(1455,'IMG788',93),(1456,'IMG792',93),(1457,'IMG796',93),(1458,'IMG801',93),(1459,'IMG805',93),(1460,'IMG809',93),(1461,'IMG813',93),(1462,'IMG817',93),(1463,'IMG823',93),(1464,'IMG827',93),(1465,'IMG834',93),(1466,'IMG843',93),(1467,'IMG855',93),(1468,'IMG361',93),(1469,'IMG363',93),(1470,'IMG365',93),(1471,'IMG369',93),(1472,'IMG373',93),(1473,'IMG377',93),(1474,'IMG381',93),(1475,'IMG385',93),(1476,'IMG389',93),(1477,'IMG395',93),(1478,'IMG400',93),(1479,'IMG404',93),(1480,'IMG408',93),(1481,'IMG412',93),(1482,'IMG416',93),(1483,'IMG421',93),(1484,'IMG426',93),(1485,'IMG430',93),(1486,'IMG434',93),(1487,'IMG438',93),(1488,'IMG443',93),(1489,'IMG447',93),(1490,'IMG452',93),(1491,'IMG456',93),(1492,'IMG461',93),(1493,'IMG465',93),(1494,'IMG469',93),(1495,'IMG473',93),(1496,'IMG477',93),(1497,'IMG490',93),(1498,'IMG503',93),(1499,'IMG507',93),(1500,'IMG511',93),(1501,'IMG515',93),(1502,'IMG519',93),(1503,'IMG594',93),(1504,'IMG608',93),(1505,'IMG612',93),(1506,'IMG616',93),(1507,'IMG620',93),(1508,'IMG624',93),(1509,'IMG628',93),(1510,'IMG632',93),(1511,'IMG636',93),(1512,'IMG640',93),(1513,'IMG645',93),(1514,'IMG652',93),(1515,'IMG656',93),(1516,'IMG660',93),(1517,'IMG664',93),(1518,'IMG366',93),(1519,'IMG370',93),(1520,'IMG367',93),(1521,'IMG374',93),(1522,'IMG371',93),(1523,'IMG378',93),(1524,'IMG382',93),(1525,'IMG386',93),(1526,'IMG392',93),(1527,'IMG396',93),(1528,'IMG375',93),(1529,'IMG401',93),(1530,'IMG405',93),(1531,'IMG379',93),(1532,'IMG383',93),(1533,'IMG387',93),(1534,'IMG409',93),(1535,'IMG413',93),(1536,'IMG393',93),(1537,'IMG397',93),(1538,'IMG402',93),(1539,'IMG417',93),(1540,'IMG422',93),(1541,'IMG427',93),(1542,'IMG406',93),(1543,'IMG410',93),(1544,'IMG414',93),(1545,'IMG418',93),(1546,'IMG431',93),(1547,'IMG424',93),(1548,'IMG428',93),(1549,'IMG435',93),(1550,'IMG432',93),(1551,'IMG439',93),(1552,'IMG436',93),(1553,'IMG444',93),(1554,'IMG441',93),(1555,'IMG445',93),(1556,'IMG448',93),(1557,'IMG449',93),(1558,'IMG453',93),(1559,'IMG454',93),(1560,'IMG457',93),(1561,'IMG458',93),(1562,'IMG463',93),(1563,'IMG462',93),(1564,'IMG466',93),(1565,'IMG470',93),(1566,'IMG467',93),(1567,'IMG474',93),(1568,'IMG483',93),(1569,'IMG471',93),(1570,'IMG475',93),(1571,'IMG484',93),(1572,'IMG493',93),(1573,'IMG505',93),(1574,'IMG491',93),(1575,'IMG504',93),(1576,'IMG509',93),(1577,'IMG513',93),(1578,'IMG508',93),(1579,'IMG517',93),(1580,'IMG512',93),(1581,'IMG521',93),(1582,'IMG516',93),(1583,'IMG606',93),(1584,'IMG610',93),(1585,'IMG520',93),(1586,'IMG614',93),(1587,'IMG6',93),(1588,'IMG613',93),(1589,'IMG630',93),(1590,'IMG638',93),(1591,'IMG617',93),(1592,'IMG648',93),(1593,'IMG654',93),(1594,'IMG658',93),(1595,'IMG666',93),(1596,'IMG625',93),(1597,'IMG678',93),(1598,'IMG683',93),(1599,'IMG637',93),(1600,'IMG687',93),(1601,'IMG653',93),(1602,'IMG657',93),(1603,'IMG665',93),(1604,'IMG692',93),(1605,'IMG704',93),(1606,'IMG673',93),(1607,'IMG672',93),(1608,'IMG682',93),(1609,'IMG717',93),(1610,'IMG691',93),(1611,'IMG729',93),(1612,'IMG734',93),(1613,'IMG703',93),(1614,'IMG708',93),(1615,'IMG746',93),(1616,'IMG712',93),(1617,'IMG750',93),(1618,'IMG716',93),(1619,'IMG722',93),(1620,'IMG698',93),(1621,'IMG759',93),(1622,'IMG702',93),(1623,'IMG733',93),(1624,'IMG740',93),(1625,'IMG706',93),(1626,'IMG711',93),(1627,'IMG767',93),(1628,'IMG715',93),(1629,'IMG719',93),(1630,'IMG753',93),(1631,'IMG775',93),(1632,'IMG758',93),(1633,'IMG787',93),(1634,'IMG732',93),(1635,'IMG770',93),(1636,'IMG748',93),(1637,'IMG778',93),(1638,'IMG757',93),(1639,'IMG800',93),(1640,'IMG786',93),(1641,'IMG790',93),(1642,'IMG794',93),(1643,'IMG804',93),(1644,'IMG765',93),(1645,'IMG769',93),(1646,'IMG818',93),(1647,'IMG773',93),(1648,'IMG828',93),(1649,'IMG807',93),(1650,'IMG785',93),(1651,'IMG847',93),(1652,'IMG816',93),(1653,'IMG856',93),(1654,'IMG793',93),(1655,'IMG840',93),(1656,'IMG802',93),(1657,'IMG863',93),(1658,'IMG851',93),(1659,'IMG858',93),(1660,'IMG871',93),(1661,'IMG874',93),(1662,'IMG862',93),(1663,'IMG815',93),(1664,'IMG877',93),(1665,'IMG825',93),(1666,'IMG88',93),(1667,'IMG882',93),(1668,'IMG867',93),(1669,'IMG839',93),(1670,'IMG848',93),(1671,'IMG885',93),(1672,'IMG876',93),(1673,'IMG879',93),(1674,'IMG881',93),(1675,'IMG861',93),(1676,'IMG887',93),(1677,'IMG869',93),(1678,'IMG89',93),(1679,'IMG899',93),(1680,'IMG875',93),(1681,'IMG895',93),(1682,'IMG898',93),(1683,'IMG883',93),(1684,'IMG900',93),(1685,'IMG886',93),(1686,'IMG906',93),(1687,'IMG889',93),(1688,'IMG909',93),(1689,'IMG891',93),(1690,'IMG91',93),(1691,'IMG914',93),(1692,'IMG897',93),(1693,'IMG918',93),(1694,'IMG902',93),(1695,'IMG905',93),(1696,'IMG922',93),(1697,'IMG928',93),(1698,'IMG937',93),(1699,'IMG923',93),(1700,'IMG926',93),(1701,'IMG908',93),(1702,'IMG929',93),(1703,'IMG910',93),(1704,'IMG951',93),(1705,'IMG916',93),(1706,'IMG934',93),(1707,'IMG921',93),(1708,'IMG963',93),(1709,'IMG927',93),(1710,'IMG93',93),(1711,'IMG939',93),(1712,'IMG942',93),(1713,'IMG946',93),(1714,'IMG952',93),(1715,'IMG965',93),(1716,'IMG961',93),(1717,'IMG930',93),(1718,'IMG94',93),(1719,'IMG950',93),(1720,'IMG954',93),(1721,'IMG958',93),(1722,'IMG962',93),(1723,'IMG98',93),(1724,'IMG609',93),(1725,'IMG618',93),(1726,'IMG622',93),(1727,'IMG626',93),(1728,'IMG634',93),(1729,'IMG642',93),(1730,'IMG621',93),(1731,'IMG662',93),(1732,'IMG670',93),(1733,'IMG674',93),(1734,'IMG629',93),(1735,'IMG633',93),(1736,'IMG641',93),(1737,'IMG647',93),(1738,'IMG661',93),(1739,'IMG669',93),(1740,'IMG696',93),(1741,'IMG700',93),(1742,'IMG709',93),(1743,'IMG668',93),(1744,'IMG713',93),(1745,'IMG677',93),(1746,'IMG686',93),(1747,'IMG723',93),(1748,'IMG695',93),(1749,'IMG676',93),(1750,'IMG681',93),(1751,'IMG699',93),(1752,'IMG685',93),(1753,'IMG742',93),(1754,'IMG690',93),(1755,'IMG754',93),(1756,'IMG694',93),(1757,'IMG728',93),(1758,'IMG763',93),(1759,'IMG745',93),(1760,'IMG771',93),(1761,'IMG749',93),(1762,'IMG727',93),(1763,'IMG783',93),(1764,'IMG762',93),(1765,'IMG736',93),(1766,'IMG766',93),(1767,'IMG791',93),(1768,'IMG744',93),(1769,'IMG774',93),(1770,'IMG752',93),(1771,'IMG795',93),(1772,'IMG761',93),(1773,'IMG808',93),(1774,'IMG814',93),(1775,'IMG798',93),(1776,'IMG824',93),(1777,'IMG803',93),(1778,'IMG777',93),(1779,'IMG835',93),(1780,'IMG811',93),(1781,'IMG789',93),(1782,'IMG822',93),(1783,'IMG826',93),(1784,'IMG859',93),(1785,'IMG833',93),(1786,'IMG797',93),(1787,'IMG806',93),(1788,'IMG868',93),(1789,'IMG810',93),(1790,'IMG821',93),(1791,'IMG832',93),(1792,'IMG870',93),(1793,'IMG857',93),(1794,'IMG873',93),(1795,'IMG888',93),(1796,'IMG884',93),(1797,'IMG890',93),(1798,'IMG866',93),(1799,'IMG893',93),(1800,'IMG896',93),(1801,'IMG872',93),(1802,'IMG892',93),(1803,'IMG901',93),(1804,'IMG878',93),(1805,'IMG880',93),(1806,'IMG903',93),(1807,'IMG904',93),(1808,'IMG907',93),(1809,'IMG911',93),(1810,'IMG894',93),(1811,'IMG912',93),(1812,'IMG917',93),(1813,'IMG92',93),(1814,'IMG915',93),(1815,'IMG90',93),(1816,'IMG920',93),(1817,'IMG925',93),(1818,'IMG931',93),(1819,'IMG940',93),(1820,'IMG944',93),(1821,'IMG948',93),(1822,'IMG913',93),(1823,'IMG955',93),(1824,'IMG919',93),(1825,'IMG938',93),(1826,'IMG96',93),(1827,'IMG941',93),(1828,'IMG924',93),(1829,'IMG99',93),(1830,'IMG945',93),(1831,'IMG949',93),(1832,'IMG935',93),(1833,'IMG95',93),(1834,'IMG953',93),(1835,'IMG956',93),(1836,'IMG960',93),(1837,'IMG957',93),(1838,'IMG97',93),(1839,'IMG936',93),(1840,'IMG943',93),(1841,'IMG947',93),(1842,'IMG179999',93),(1843,'IMG1559',94),(1844,'IMG1640',94),(1845,'615e94da92bd5f6ac041f434',94),(1846,'IMG1557',94),(1847,'615e94e492bd5f6ac041f438',94),(1848,'615e94d292bd5f6ac041f431',94),(1849,'IMG1638',94),(1850,'615e94da92bd5f6ac041f435',94),(1851,'615e94ec92bd5f6ac041f43e',94),(1852,'615e94ef92bd5f6ac041f441',94),(1853,'615e94f092bd5f6ac041f442',94),(1854,'615e94fa92bd5f6ac041f445',94),(1855,'615e94fb92bd5f6ac041f449',94),(1856,'615e94fc92bd5f6ac041f44d',94),(1857,'615e94fc92bd5f6ac041f44a',94),(1858,'615e94fe92bd5f6ac041f451',94),(1859,'615e94fb92bd5f6ac041f448',94),(1860,'615e94fd92bd5f6ac041f450',94),(1861,'615e950092bd5f6ac041f455',94),(1862,'615e950192bd5f6ac041f459',94),(1863,'615e950192bd5f6ac041f458',94),(1864,'615e950292bd5f6ac041f45c',94),(1865,'615e950392bd5f6ac041f45e',94),(1866,'615e950692bd5f6ac041f460',94),(1867,'615e950992bd5f6ac041f465',94),(1868,'615e950992bd5f6ac041f464',94),(1869,'615e950c92bd5f6ac041f466',94),(1870,'615e951a92bd5f6ac041f471',94),(1871,'615e950c92bd5f6ac041f468',94),(1872,'615e950d92bd5f6ac041f46c',94),(1873,'615e951792bd5f6ac041f46e',94),(1874,'615e951a92bd5f6ac041f472',94),(1875,'615e951b92bd5f6ac041f476',94),(1876,'615e951a92bd5f6ac041f470',94),(1877,'615e951b92bd5f6ac041f475',94),(1878,'615e951d92bd5f6ac041f479',94),(1879,'615e951d92bd5f6ac041f47a',94),(1880,'615e951d92bd5f6ac041f47e',94),(1881,'615e951b92bd5f6ac041f474',94),(1882,'615e951d92bd5f6ac041f478',94),(1883,'615e951d92bd5f6ac041f47d',94),(1884,'615e951d92bd5f6ac041f481',94),(1885,'615e951d92bd5f6ac041f482',94),(1886,'615e951e92bd5f6ac041f486',94),(1887,'615e951e92bd5f6ac041f485',94),(1888,'615e951d92bd5f6ac041f47c',94),(1889,'IMG1558',94),(1890,'615e951e92bd5f6ac041f489',94),(1891,'615e951f92bd5f6ac041f48c',94),(1892,'615e951d92bd5f6ac041f480',94),(1893,'615e951e92bd5f6ac041f484',94),(1894,'615e951e92bd5f6ac041f488',94),(1895,'IMG1635',94),(1896,'615e951f92bd5f6ac041f48b',94),(1897,'IMG1639',94),(1898,'615e94d892bd5f6ac041f433',94),(1899,'615e94dc92bd5f6ac041f437',94),(1900,'615e94ea92bd5f6ac041f43b',94),(1901,'615e94ed92bd5f6ac041f43f',94),(1902,'615e94fa92bd5f6ac041f443',94),(1903,'615e94fa92bd5f6ac041f447',94),(1904,'615e94fc92bd5f6ac041f44b',94),(1905,'615e94fd92bd5f6ac041f44f',94),(1906,'615e94ff92bd5f6ac041f453',94),(1907,'615e950092bd5f6ac041f457',94),(1908,'615e950292bd5f6ac041f45b',94),(1909,'615e950392bd5f6ac041f45f',94),(1910,'615e950792bd5f6ac041f463',94),(1911,'615e950c92bd5f6ac041f467',94),(1912,'615e950c92bd5f6ac041f46b',94),(1913,'615e951a92bd5f6ac041f46f',94),(1914,'615e951a92bd5f6ac041f473',94),(1915,'615e951b92bd5f6ac041f477',94),(1916,'615e951d92bd5f6ac041f47b',94),(1917,'615e951d92bd5f6ac041f47f',94),(1918,'615e951d92bd5f6ac041f483',94),(1919,'615e951e92bd5f6ac041f487',94),(1920,'615e951f92bd5f6ac041f48a',94),(1921,'IMG1636',94),(1922,'387869be',94),(1923,'IMG1633',94),(1924,'IMG1637',94),(1925,'IMG1634',94),(1926,'615e94d892bd5f6ac041f432',94),(1927,'615e94dc92bd5f6ac041f436',94),(1928,'615e94e892bd5f6ac041f439',94),(1929,'615e94ea92bd5f6ac041f43a',94),(1930,'615e94eb92bd5f6ac041f43d',94),(1931,'615e94eb92bd5f6ac041f43c',94),(1932,'615e94ef92bd5f6ac041f440',94),(1933,'615e94fa92bd5f6ac041f446',94),(1934,'615e94fa92bd5f6ac041f444',94),(1935,'615e94fc92bd5f6ac041f44c',94),(1936,'615e94fc92bd5f6ac041f44e',94),(1937,'615e950092bd5f6ac041f454',94),(1938,'615e94fe92bd5f6ac041f452',94),(1939,'615e950092bd5f6ac041f456',94),(1940,'615e950392bd5f6ac041f45d',94),(1941,'615e950192bd5f6ac041f45a',94),(1942,'615e950792bd5f6ac041f461',94),(1943,'615e950792bd5f6ac041f462',94),(1944,'615e950c92bd5f6ac041f469',94),(1945,'615e950d92bd5f6ac041f46d',94),(1946,'615e950c92bd5f6ac041f46a',94);
/*!40000 ALTER TABLE `tupla` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tupla_sitio`
--

DROP TABLE IF EXISTS `tupla_sitio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tupla_sitio` (
  `id_local` bigint(10) NOT NULL,
  `id_sitio` bigint(10) NOT NULL,
  `freq_acceso` int(10) NOT NULL,
  `desempenio` int(10) NOT NULL,
  PRIMARY KEY (`id_local`,`id_sitio`),
  KEY `FKTupla_Siti187453` (`id_sitio`),
  CONSTRAINT `FKTupla_Siti187453` FOREIGN KEY (`id_sitio`) REFERENCES `sitio` (`id_sitio`),
  CONSTRAINT `FKTupla_Siti515194` FOREIGN KEY (`id_local`) REFERENCES `tupla` (`id_local`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tupla_sitio`
--

LOCK TABLES `tupla_sitio` WRITE;
/*!40000 ALTER TABLE `tupla_sitio` DISABLE KEYS */;
INSERT INTO `tupla_sitio` VALUES (12,9,2,0),(12,10,3,0),(13,9,2,0),(13,10,2,0),(14,9,5,0),(15,9,3,0),(16,9,10,0),(16,10,4,0),(38,21,100,0),(38,28,532,2108),(38,29,30,120),(53,27,102,0),(58,28,200,600),(63,28,130,520),(68,28,20,70),(73,28,100,600);
/*!40000 ALTER TABLE `tupla_sitio` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29  1:36:39
