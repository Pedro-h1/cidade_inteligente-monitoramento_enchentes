CREATE DATABASE  IF NOT EXISTS `cidade_inteligente_enchentes` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `cidade_inteligente_enchentes`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: cidade_inteligente_enchentes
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
-- Table structure for table `alertas`
--

DROP TABLE IF EXISTS `alertas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alertas` (
  `id_alerta` int NOT NULL AUTO_INCREMENT,
  `id_medicao` bigint NOT NULL,
  `tipo_alerta` enum('ATENCAO','PERIGO') COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_hora_abertura` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `data_hora_encerramento` datetime DEFAULT NULL,
  `status_alerta` enum('ABERTO','EM_ATENDIMENTO','RESOLVIDO') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ABERTO',
  `descricao_ocorrencia` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_alerta`),
  UNIQUE KEY `id_medicao` (`id_medicao`),
  CONSTRAINT `fk_alerta_medicao` FOREIGN KEY (`id_medicao`) REFERENCES `medicoes` (`id_medicao`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alertas`
--

LOCK TABLES `alertas` WRITE;
/*!40000 ALTER TABLE `alertas` DISABLE KEYS */;
INSERT INTO `alertas` VALUES (1,2,'ATENCAO','2026-11-20 15:00:00','2026-11-20 18:30:00','RESOLVIDO','Nível de ATENÇÃO atingido (165.00 cm) na região Centro Histórico'),(2,3,'PERIGO','2026-11-20 16:00:00',NULL,'ABERTO','Nível de PERIGO atingido (235.00 cm) na região Centro Histórico'),(3,4,'ATENCAO','2026-11-20 15:30:00','2026-11-20 18:30:00','RESOLVIDO','Nível de ATENÇÃO atingido (320.00 cm) na região Vila Industrial'),(4,5,'PERIGO','2026-11-21 18:00:00','2026-11-23 15:31:04','RESOLVIDO','Nível de PERIGO atingido (190.00 cm) na região Jardim das Águas'),(5,6,'ATENCAO','2026-11-22 10:00:00',NULL,'ABERTO','Nível de ATENÇÃO atingido (55.00 cm) na região Parque Novo Mundo');
/*!40000 ALTER TABLE `alertas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alertas_equipes`
--

DROP TABLE IF EXISTS `alertas_equipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alertas_equipes` (
  `id_alerta` int NOT NULL,
  `id_equipe` int NOT NULL,
  `data_hora_acionamento` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `acao_executada` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_alerta`,`id_equipe`),
  KEY `fk_ae_equipe` (`id_equipe`),
  CONSTRAINT `fk_ae_alerta` FOREIGN KEY (`id_alerta`) REFERENCES `alertas` (`id_alerta`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ae_equipe` FOREIGN KEY (`id_equipe`) REFERENCES `equipes_resposta` (`id_equipe`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alertas_equipes`
--

LOCK TABLES `alertas_equipes` WRITE;
/*!40000 ALTER TABLE `alertas_equipes` DISABLE KEYS */;
INSERT INTO `alertas_equipes` VALUES (1,1,'2026-11-20 15:10:00','Vistoria preventiva das comportas.'),(2,1,'2026-11-20 16:05:00','Isolamento da área e sirene de evacuação.'),(2,3,'2026-11-20 16:08:00','Bloqueio de tráfego na ponte central.'),(3,2,'2026-11-20 15:40:00','Acionamento de bombas de recalque.'),(4,2,'2026-11-23 15:31:04','Limpeza de galerias pluviais e escoamento normalizado.');
/*!40000 ALTER TABLE `alertas_equipes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipes_resposta`
--

DROP TABLE IF EXISTS `equipes_resposta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipes_resposta` (
  `id_equipe` int NOT NULL AUTO_INCREMENT,
  `nome_equipe` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orgao_responsavel` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone_plantao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_equipe`),
  UNIQUE KEY `nome_equipe` (`nome_equipe`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipes_resposta`
--

LOCK TABLES `equipes_resposta` WRITE;
/*!40000 ALTER TABLE `equipes_resposta` DISABLE KEYS */;
INSERT INTO `equipes_resposta` VALUES (1,'Equipe Alfa - Defesa Civil','Defesa Civil Municipal','(11) 99999-0101'),(2,'Equipe Bravo - Drenagem','Secretaria de Obras','(11) 99999-0202'),(3,'Equipe Charlie - Trânsito','Departamento de Mobilidade','(11) 99999-0303');
/*!40000 ALTER TABLE `equipes_resposta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicoes`
--

DROP TABLE IF EXISTS `medicoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicoes` (
  `id_medicao` bigint NOT NULL AUTO_INCREMENT,
  `id_sensor` int NOT NULL,
  `data_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `nivel_agua_cm` decimal(6,2) NOT NULL COMMENT 'Nível da água medido em centímetros (RN03)',
  `volume_chuva_mm` decimal(5,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_medicao`),
  KEY `fk_medicao_sensor` (`id_sensor`),
  KEY `idx_medicoes_data_nivel` (`data_hora`,`nivel_agua_cm`),
  CONSTRAINT `fk_medicao_sensor` FOREIGN KEY (`id_sensor`) REFERENCES `sensores` (`id_sensor`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_medicao_positiva` CHECK (((`nivel_agua_cm` >= 0) and (`volume_chuva_mm` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicoes`
--

LOCK TABLES `medicoes` WRITE;
/*!40000 ALTER TABLE `medicoes` DISABLE KEYS */;
INSERT INTO `medicoes` VALUES (1,1,'2026-11-20 14:00:00',95.00,5.20),(2,1,'2026-11-20 15:00:00',165.00,28.40),(3,1,'2026-11-20 16:00:00',235.00,45.00),(4,2,'2026-11-20 15:30:00',320.00,31.00),(5,3,'2026-11-21 18:00:00',190.00,52.10),(6,4,'2026-11-22 10:00:00',55.00,18.50),(7,3,'2026-11-22 19:00:00',80.00,2.00);
/*!40000 ALTER TABLE `medicoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regioes`
--

DROP TABLE IF EXISTS `regioes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `regioes` (
  `id_regiao` int NOT NULL AUTO_INCREMENT,
  `nome_regiao` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zona` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nivel_atencao_cm` decimal(6,2) NOT NULL COMMENT 'Nível de atenção em centímetros (RN03)',
  `nivel_perigo_cm` decimal(6,2) NOT NULL COMMENT 'Nível de perigo em centímetros (RN03)',
  PRIMARY KEY (`id_regiao`),
  UNIQUE KEY `uq_regiao_zona` (`nome_regiao`,`zona`),
  CONSTRAINT `chk_niveis_regiao` CHECK (((`nivel_perigo_cm` > `nivel_atencao_cm`) and (`nivel_atencao_cm` > 0)))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regioes`
--

LOCK TABLES `regioes` WRITE;
/*!40000 ALTER TABLE `regioes` DISABLE KEYS */;
INSERT INTO `regioes` VALUES (1,'Centro Histórico','Centro',150.00,220.00),(2,'Vila Industrial','Leste',300.00,450.00),(3,'Jardim das Águas','Sul',120.00,180.00),(4,'Parque Novo Mundo','Norte',40.00,80.00),(5,'Vila Assunção','Oeste',80.00,130.00);
/*!40000 ALTER TABLE `regioes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sensores`
--

DROP TABLE IF EXISTS `sensores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sensores` (
  `id_sensor` int NOT NULL AUTO_INCREMENT,
  `id_regiao` int NOT NULL,
  `codigo_patrimonio` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `local_instalacao` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_operacional` enum('ATIVO','MANUTENCAO','INATIVO') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ATIVO',
  PRIMARY KEY (`id_sensor`),
  UNIQUE KEY `codigo_patrimonio` (`codigo_patrimonio`),
  KEY `fk_sensor_regiao` (`id_regiao`),
  CONSTRAINT `fk_sensor_regiao` FOREIGN KEY (`id_regiao`) REFERENCES `regioes` (`id_regiao`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sensores`
--

LOCK TABLES `sensores` WRITE;
/*!40000 ALTER TABLE `sensores` DISABLE KEYS */;
INSERT INTO `sensores` VALUES (1,1,'SNS-001','Ultrassônico MaxBotix WR','Ponte Central - Córrego Tamanduateí','ATIVO'),(2,2,'SNS-002','Radar Hidrológico VegaPuls','Piscinão Vila Industrial','ATIVO'),(3,3,'SNS-003','Ultrassônico MaxBotix WR','Passarela Sul - Ribeirão dos Meninos','ATIVO'),(4,4,'SNS-004','Pressão Hidrostática Keller','Passagem Subterrânea Viaduto Norte','ATIVO'),(5,5,'SNS-005','Ultrassônico MaxBotix WR','Galeria Pluvial Praça da Matriz','MANUTENCAO');
/*!40000 ALTER TABLE `sensores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'cidade_inteligente_enchentes'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_historico_regiao` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_historico_regiao`(IN p_nome_regiao VARCHAR(100))
BEGIN
    SELECT 
        r.nome_regiao,
        s.codigo_patrimonio,
        m.data_hora,
        m.nivel_agua_cm,
        COALESCE(a.tipo_alerta, 'NORMAL') AS classificacao,
        COALESCE(a.status_alerta, 'SEM ALERTA') AS status_alerta
    FROM regioes r
    INNER JOIN sensores s ON r.id_regiao = s.id_regiao
    INNER JOIN medicoes m ON s.id_sensor = m.id_sensor
    LEFT JOIN alertas a ON m.id_medicao = a.id_medicao
    WHERE r.nome_regiao = p_nome_regiao
    ORDER BY m.data_hora DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_resolver_alerta` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_resolver_alerta`(
    IN p_id_alerta INT,
    IN p_id_equipe INT,
    IN p_acao VARCHAR(255)
)
BEGIN
    DECLARE v_status VARCHAR(20);
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT status_alerta INTO v_status FROM alertas WHERE id_alerta = p_id_alerta;
    
    IF v_status IS NULL OR v_status = 'RESOLVIDO' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Alerta inválido ou já resolvido.';
    END IF;

    -- Alteração 1: Tabela associativa alertas_equipes
    INSERT INTO alertas_equipes (id_alerta, id_equipe, data_hora_acionamento, acao_executada)
    VALUES (p_id_alerta, p_id_equipe, NOW(), p_acao);

    -- Alteração 2: Tabela alertas
    UPDATE alertas 
    SET status_alerta = 'RESOLVIDO', data_hora_encerramento = NOW()
    WHERE id_alerta = p_id_alerta;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01  9:29:03
