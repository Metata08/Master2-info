-- MySQL dump 10.13  Distrib 8.4.0, for Linux (x86_64)
--
-- Host: localhost    Database: biblio_uad
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.28-MariaDB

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
-- Table structure for table `AUTEUR`
--

DROP TABLE IF EXISTS `AUTEUR`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AUTEUR` (
  `NumAut` int(11) NOT NULL,
  `NomAut` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`NumAut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `EMPLOYE`
--

DROP TABLE IF EXISTS `EMPLOYE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EMPLOYE` (
  `NumEmp` int(11) NOT NULL,
  `NomEmp` varchar(50) DEFAULT NULL,
  `AdresseEmp` varchar(100) DEFAULT NULL,
  `Statut` varchar(30) DEFAULT NULL,
  `Bibliotheque` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`NumEmp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ETUDIANT`
--

DROP TABLE IF EXISTS `ETUDIANT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ETUDIANT` (
  `NumEtud` int(11) NOT NULL,
  `NomEtud` varchar(50) DEFAULT NULL,
  `AdresseEtud` varchar(100) DEFAULT NULL,
  `Universite` varchar(10) DEFAULT NULL,
  `Specialite` varchar(50) DEFAULT NULL,
  `nbreEmprunts` int(11) DEFAULT 0,
  PRIMARY KEY (`NumEtud`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `OUVRAGE`
--

DROP TABLE IF EXISTS `OUVRAGE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OUVRAGE` (
  `NumOuv` int(11) NOT NULL,
  `Titre` varchar(100) DEFAULT NULL,
  `Auteur` int(11) DEFAULT NULL,
  `Editeur` varchar(50) DEFAULT NULL,
  `Annee` int(11) DEFAULT NULL,
  `Domaine` varchar(50) DEFAULT NULL,
  `Stock` int(11) DEFAULT NULL,
  `Site` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`NumOuv`),
  KEY `Auteur` (`Auteur`),
  CONSTRAINT `OUVRAGE_ibfk_1` FOREIGN KEY (`Auteur`) REFERENCES `AUTEUR` (`NumAut`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `PRET`
--

DROP TABLE IF EXISTS `PRET`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PRET` (
  `NumOuv` int(11) NOT NULL,
  `NumEtud` int(11) NOT NULL,
  `DateEmprunt` date NOT NULL,
  `DateRetour` date DEFAULT NULL,
  PRIMARY KEY (`NumOuv`,`NumEtud`,`DateEmprunt`),
  KEY `NumEtud` (`NumEtud`),
  CONSTRAINT `PRET_ibfk_1` FOREIGN KEY (`NumOuv`) REFERENCES `OUVRAGE` (`NumOuv`),
  CONSTRAINT `PRET_ibfk_2` FOREIGN KEY (`NumEtud`) REFERENCES `ETUDIANT` (`NumEtud`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-10 16:05:04
