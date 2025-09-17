-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: university
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Current Database: `university`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `university` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `university`;

--
-- Table structure for table `announcement`
--

DROP TABLE IF EXISTS `announcement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcement` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `scope` enum('GLOBAL','COURSE','SECTION') NOT NULL DEFAULT 'SECTION',
  `course_id` bigint DEFAULT NULL,
  `class_section_id` bigint DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `posted_by` bigint NOT NULL,
  `posted_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_announce_course` (`course_id`),
  KEY `idx_announce_section` (`class_section_id`),
  KEY `fk_announce_poster` (`posted_by`),
  CONSTRAINT `fk_announce_course` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_announce_poster` FOREIGN KEY (`posted_by`) REFERENCES `user_account` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_announce_section` FOREIGN KEY (`class_section_id`) REFERENCES `class_section` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcement`
--

LOCK TABLES `announcement` WRITE;
/*!40000 ALTER TABLE `announcement` DISABLE KEYS */;
INSERT INTO `announcement` VALUES (1,'SECTION',NULL,1,'오리엔테이션 공지','첫 수업은 강의실에서 출석 체크 후 강의계획 설명합니다.',2,'2025-09-16 07:13:49');
/*!40000 ALTER TABLE `announcement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attendance_record`
--

DROP TABLE IF EXISTS `attendance_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance_record` (
  `attendance_session_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  `status` enum('PRESENT','LATE','ABSENT','EXCUSED') NOT NULL DEFAULT 'PRESENT',
  `memo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`attendance_session_id`,`student_id`),
  KEY `fk_attendrec_student` (`student_id`),
  CONSTRAINT `fk_attendrec_session` FOREIGN KEY (`attendance_session_id`) REFERENCES `attendance_session` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_attendrec_student` FOREIGN KEY (`student_id`) REFERENCES `user_account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance_record`
--

LOCK TABLES `attendance_record` WRITE;
/*!40000 ALTER TABLE `attendance_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `attendance_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attendance_session`
--

DROP TABLE IF EXISTS `attendance_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance_session` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_section_id` bigint NOT NULL,
  `session_date` date NOT NULL,
  `topic` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_attend_session` (`class_section_id`,`session_date`),
  CONSTRAINT `fk_attendsess_section` FOREIGN KEY (`class_section_id`) REFERENCES `class_section` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance_session`
--

LOCK TABLES `attendance_session` WRITE;
/*!40000 ALTER TABLE `attendance_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `attendance_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` varchar(40) NOT NULL,
  `entity` varchar(40) NOT NULL,
  `entity_id` bigint DEFAULT NULL,
  `actor_id` bigint DEFAULT NULL,
  `detail` json DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_audit_entity` (`entity`,`entity_id`),
  KEY `idx_audit_actor` (`actor_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
INSERT INTO `audit_log` VALUES (1,'INSERT','grade_score',1,NULL,'{\"score\": 87.5, \"student_id\": 3, \"grade_item_id\": 1}','2025-09-16 08:27:22'),(2,'UPDATE','grade_score',1,NULL,'{\"after_score\": 87.5, \"before_score\": 87.5}','2025-09-16 08:27:32'),(3,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 1}, \"before\": {\"status\": \"OPEN\", \"capacity\": 50}}','2025-09-16 10:43:05'),(4,'UPDATE','enrollment',1,NULL,'{\"after_status\": \"DROPPED\", \"before_status\": \"ENROLLED\"}','2025-09-16 10:44:14'),(5,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 1}, \"before\": {\"status\": \"OPEN\", \"capacity\": 1}}','2025-09-16 10:46:29'),(6,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 1}, \"before\": {\"status\": \"OPEN\", \"capacity\": 1}}','2025-09-16 10:50:30'),(7,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 1}, \"before\": {\"status\": \"OPEN\", \"capacity\": 1}}','2025-09-16 10:53:52'),(8,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 1}, \"before\": {\"status\": \"OPEN\", \"capacity\": 1}}','2025-09-16 11:01:52'),(9,'UPDATE','enrollment',11,NULL,'{\"after_status\": \"DROPPED\", \"before_status\": \"ENROLLED\"}','2025-09-16 11:02:17'),(10,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 1}, \"before\": {\"status\": \"OPEN\", \"capacity\": 1}}','2025-09-16 11:07:02'),(11,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 2}, \"before\": {\"status\": \"OPEN\", \"capacity\": 1}}','2025-09-17 05:53:26'),(12,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 3}, \"before\": {\"status\": \"OPEN\", \"capacity\": 2}}','2025-09-17 05:55:59'),(13,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 5}, \"before\": {\"status\": \"OPEN\", \"capacity\": 3}}','2025-09-17 05:59:10'),(14,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 5}, \"before\": {\"status\": \"OPEN\", \"capacity\": 5}}','2025-09-17 06:11:32'),(15,'UPDATE','enrollment',13,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 06:11:37'),(16,'UPDATE','class_section',1,NULL,'{\"after\": {\"status\": \"OPEN\", \"capacity\": 1}, \"before\": {\"status\": \"OPEN\", \"capacity\": 5}}','2025-09-17 06:18:38'),(17,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:50:10'),(18,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:50:10'),(19,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(20,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(21,'INSERT','grade_score',2,NULL,'{\"score\": 80.00, \"student_id\": 3, \"grade_item_id\": 4}','2025-09-17 07:53:57'),(22,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(23,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(24,'INSERT','grade_score',3,NULL,'{\"score\": 70.00, \"student_id\": 3, \"grade_item_id\": 3}','2025-09-17 07:53:57'),(25,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(26,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(27,'UPDATE','grade_score',1,NULL,'{\"after_score\": 60.00, \"before_score\": 87.50}','2025-09-17 07:53:57'),(28,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(29,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(30,'INSERT','grade_score',5,NULL,'{\"score\": 50.00, \"student_id\": 3, \"grade_item_id\": 2}','2025-09-17 07:53:57'),(31,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(32,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:53:57'),(33,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:54:28'),(34,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:54:28'),(35,'UPDATE','grade_score',2,NULL,'{\"after_score\": 80.00, \"before_score\": 80.00}','2025-09-17 07:54:28'),(36,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(37,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(38,'UPDATE','grade_score',2,NULL,'{\"after_score\": 80.00, \"before_score\": 80.00}','2025-09-17 07:56:37'),(39,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(40,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(41,'UPDATE','grade_score',3,NULL,'{\"after_score\": 70.00, \"before_score\": 70.00}','2025-09-17 07:56:37'),(42,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(43,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(44,'UPDATE','grade_score',1,NULL,'{\"after_score\": 60.00, \"before_score\": 60.00}','2025-09-17 07:56:37'),(45,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(46,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(47,'UPDATE','grade_score',5,NULL,'{\"after_score\": 50.00, \"before_score\": 50.00}','2025-09-17 07:56:37'),(48,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(49,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(50,'INSERT','grade_score',11,NULL,'{\"score\": 90.00, \"student_id\": 6, \"grade_item_id\": 4}','2025-09-17 07:56:37'),(51,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(52,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(53,'INSERT','grade_score',12,NULL,'{\"score\": 85.00, \"student_id\": 6, \"grade_item_id\": 3}','2025-09-17 07:56:37'),(54,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(55,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(56,'INSERT','grade_score',13,NULL,'{\"score\": 88.00, \"student_id\": 6, \"grade_item_id\": 1}','2025-09-17 07:56:37'),(57,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(58,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(59,'INSERT','grade_score',14,NULL,'{\"score\": 92.00, \"student_id\": 6, \"grade_item_id\": 2}','2025-09-17 07:56:37'),(60,'UPDATE','enrollment',22,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37'),(61,'UPDATE','enrollment',23,NULL,'{\"after_status\": \"ENROLLED\", \"before_status\": \"ENROLLED\"}','2025-09-17 07:56:37');
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `building`
--

DROP TABLE IF EXISTS `building`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `building` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `building`
--

LOCK TABLES `building` WRITE;
/*!40000 ALTER TABLE `building` DISABLE KEYS */;
INSERT INTO `building` VALUES (1,'B01','공학관');
/*!40000 ALTER TABLE `building` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class_meeting`
--

DROP TABLE IF EXISTS `class_meeting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_meeting` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_section_id` bigint NOT NULL,
  `day_of_week` tinyint NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_meeting_section` (`class_section_id`),
  CONSTRAINT `fk_meeting_section` FOREIGN KEY (`class_section_id`) REFERENCES `class_section` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_meeting_time` CHECK ((`end_time` > `start_time`))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_meeting`
--

LOCK TABLES `class_meeting` WRITE;
/*!40000 ALTER TABLE `class_meeting` DISABLE KEYS */;
INSERT INTO `class_meeting` VALUES (1,1,1,'10:00:00','11:15:00'),(2,1,3,'10:00:00','11:15:00');
/*!40000 ALTER TABLE `class_meeting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class_section`
--

DROP TABLE IF EXISTS `class_section`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_section` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `course_id` bigint NOT NULL,
  `term_id` bigint NOT NULL,
  `section_code` varchar(10) NOT NULL,
  `professor_id` bigint DEFAULT NULL,
  `room_id` bigint DEFAULT NULL,
  `capacity` int NOT NULL DEFAULT '40',
  `status` enum('PLANNED','OPEN','CLOSED','CANCELLED') NOT NULL DEFAULT 'PLANNED',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_section_unique` (`course_id`,`term_id`,`section_code`),
  KEY `idx_section_prof` (`professor_id`),
  KEY `fk_section_term` (`term_id`),
  KEY `fk_section_room` (`room_id`),
  KEY `idx_section_deleted` (`deleted_at`),
  CONSTRAINT `fk_section_course` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_section_prof` FOREIGN KEY (`professor_id`) REFERENCES `user_account` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_section_room` FOREIGN KEY (`room_id`) REFERENCES `room` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_section_term` FOREIGN KEY (`term_id`) REFERENCES `term` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_section_capacity` CHECK ((`capacity` >= 1))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_section`
--

LOCK TABLES `class_section` WRITE;
/*!40000 ALTER TABLE `class_section` DISABLE KEYS */;
INSERT INTO `class_section` VALUES (1,1,1,'01',2,1,1,'OPEN',NULL,NULL);
/*!40000 ALTER TABLE `class_section` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_class_section_ai` AFTER INSERT ON `class_section` FOR EACH ROW BEGIN
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('INSERT','class_section',NEW.id,NULL,
    JSON_OBJECT('course_id',NEW.course_id,'term_id',NEW.term_id,'section_code',NEW.section_code,'status',NEW.status));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_class_section_au` AFTER UPDATE ON `class_section` FOR EACH ROW BEGIN
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('UPDATE','class_section',NEW.id,NULL,
    JSON_OBJECT('before', JSON_OBJECT('status',OLD.status,'capacity',OLD.capacity),
                'after',  JSON_OBJECT('status',NEW.status,'capacity',NEW.capacity)));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `department_id` bigint NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `credits` decimal(3,1) NOT NULL DEFAULT '3.0',
  `required_type` enum('REQUIRED','ELECTIVE') NOT NULL DEFAULT 'ELECTIVE',
  `description` text,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_course_dept_code` (`department_id`,`code`),
  KEY `idx_course_deleted` (`deleted_at`),
  CONSTRAINT `fk_course_department` FOREIGN KEY (`department_id`) REFERENCES `department` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES (1,1,'CS101','프로그래밍 입문',3.0,'REQUIRED','Python 기반 기초 프로그래밍',NULL,NULL),(2,1,'CS201','자료구조',3.0,'REQUIRED','리스트/스택/큐/트리/그래프',NULL,NULL),(3,2,'EE102','회로이론',3.0,'ELECTIVE','기초 회로 해석',NULL,NULL);
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_prerequisite`
--

DROP TABLE IF EXISTS `course_prerequisite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_prerequisite` (
  `course_id` bigint NOT NULL,
  `prereq_course_id` bigint NOT NULL,
  `min_grade` char(2) DEFAULT NULL,
  PRIMARY KEY (`course_id`,`prereq_course_id`),
  KEY `fk_prereq_reqcourse` (`prereq_course_id`),
  CONSTRAINT `fk_prereq_course` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_prereq_reqcourse` FOREIGN KEY (`prereq_course_id`) REFERENCES `course` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_prerequisite`
--

LOCK TABLES `course_prerequisite` WRITE;
/*!40000 ALTER TABLE `course_prerequisite` DISABLE KEYS */;
/*!40000 ALTER TABLE `course_prerequisite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `name_ko` varchar(200) NOT NULL,
  `name_en` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'CS','컴퓨터공학과','Computer Science','2025-09-16 07:01:40','2025-09-16 07:01:40'),(2,'EE','전자공학과','Electrical Engineering','2025-09-16 09:27:27','2025-09-16 09:27:27');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollment`
--

DROP TABLE IF EXISTS `enrollment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_section_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  `status` enum('ENROLLED','WAITLIST','DROPPED','WITHDRAWN') NOT NULL DEFAULT 'ENROLLED',
  `enrolled_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint DEFAULT NULL,
  `final_score` decimal(7,3) DEFAULT NULL,
  `letter_grade` char(2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_enrollment_unique` (`class_section_id`,`student_id`),
  KEY `idx_enroll_student` (`student_id`),
  KEY `idx_enroll_deleted` (`deleted_at`),
  CONSTRAINT `fk_enroll_section` FOREIGN KEY (`class_section_id`) REFERENCES `class_section` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_enroll_student` FOREIGN KEY (`student_id`) REFERENCES `user_account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollment`
--

LOCK TABLES `enrollment` WRITE;
/*!40000 ALTER TABLE `enrollment` DISABLE KEYS */;
INSERT INTO `enrollment` VALUES (22,1,3,'ENROLLED','2025-09-17 06:18:38',NULL,NULL,60.000,'D'),(23,1,6,'ENROLLED','2025-09-17 06:18:38',NULL,NULL,89.200,'B');
/*!40000 ALTER TABLE `enrollment` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_enrollment_before_update` BEFORE UPDATE ON `enrollment` FOR EACH ROW BEGIN
  DECLARE v_capacity INT DEFAULT 0;
  DECLARE v_status   VARCHAR(32) DEFAULT NULL;
  DECLARE v_cnt      INT DEFAULT 0;

  -- 변경이 있었고, 새 상태가 ENROLLED 인 경우에만 검증 진행
  IF
    NOT (
          ( (NEW.status = OLD.status) OR (NEW.status IS NULL AND OLD.status IS NULL) )
        AND
          ( (NEW.class_section_id = OLD.class_section_id) OR (NEW.class_section_id IS NULL AND OLD.class_section_id IS NULL) )
        )
    AND NEW.status = 'ENROLLED'
  THEN
      -- 분반 정보 로드
      SELECT capacity, status
        INTO v_capacity, v_status
      FROM class_section
      WHERE id = NEW.class_section_id;

      -- 잘못된 분반
      IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid class_section_id.';
      END IF;

      -- 분반이 OPEN 이어야 ENROLLED 허용
      IF v_status <> 'OPEN' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Section not open.';
      END IF;

      -- 현재 ENROLLED 인원(자기 자신 제외)
      SELECT COUNT(*) INTO v_cnt
      FROM enrollment
      WHERE class_section_id = NEW.class_section_id
        AND status = 'ENROLLED'
        AND id <> OLD.id;

      -- 정원 초과 방지
      IF v_cnt >= v_capacity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Section is full.';
      END IF;
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_enrollment_au` AFTER UPDATE ON `enrollment` FOR EACH ROW BEGIN
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('UPDATE','enrollment',NEW.id,NULL,
    JSON_OBJECT('before_status',OLD.status,'after_status',NEW.status));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `final_grade`
--

DROP TABLE IF EXISTS `final_grade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `final_grade` (
  `class_section_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  `letter_grade` varchar(2) NOT NULL,
  `points` decimal(4,2) NOT NULL,
  `calculated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`class_section_id`,`student_id`),
  KEY `fk_final_student` (`student_id`),
  CONSTRAINT `fk_final_section` FOREIGN KEY (`class_section_id`) REFERENCES `class_section` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_final_student` FOREIGN KEY (`student_id`) REFERENCES `user_account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `final_grade`
--

LOCK TABLES `final_grade` WRITE;
/*!40000 ALTER TABLE `final_grade` DISABLE KEYS */;
INSERT INTO `final_grade` VALUES (1,3,'D0',1.18,'2025-09-16 10:07:05');
/*!40000 ALTER TABLE `final_grade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grade_item`
--

DROP TABLE IF EXISTS `grade_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grade_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_section_id` bigint NOT NULL,
  `name` varchar(100) NOT NULL,
  `weight_pct` decimal(5,2) NOT NULL,
  `max_points` decimal(7,2) NOT NULL DEFAULT '100.00',
  `due_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_gradeitem_section` (`class_section_id`),
  CONSTRAINT `fk_gradeitem_section` FOREIGN KEY (`class_section_id`) REFERENCES `class_section` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_gradeitem_weight` CHECK (((`weight_pct` >= 0) and (`weight_pct` <= 100)))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grade_item`
--

LOCK TABLES `grade_item` WRITE;
/*!40000 ALTER TABLE `grade_item` DISABLE KEYS */;
INSERT INTO `grade_item` VALUES (1,1,'Midterm',30.00,100.00,'2025-10-20'),(2,1,'Final',40.00,100.00,'2025-12-15'),(3,1,'Assignments',20.00,100.00,NULL),(4,1,'ATTENDANCE',10.00,100.00,NULL);
/*!40000 ALTER TABLE `grade_item` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_grade_item_before_insert` BEFORE INSERT ON `grade_item` FOR EACH ROW BEGIN
  DECLARE v_sum DECIMAL(7,2);
  SELECT IFNULL(SUM(weight_pct),0) INTO v_sum
  FROM grade_item
  WHERE class_section_id = NEW.class_section_id;

  IF v_sum + NEW.weight_pct > 100.00 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total weight exceeds 100% for the section.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_grade_item_before_update` BEFORE UPDATE ON `grade_item` FOR EACH ROW BEGIN
  DECLARE v_sum DECIMAL(7,2);
  SELECT IFNULL(SUM(weight_pct),0) INTO v_sum
  FROM grade_item
  WHERE class_section_id = OLD.class_section_id
    AND id <> OLD.id;

  IF v_sum + NEW.weight_pct > 100.00 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total weight exceeds 100% for the section (update).';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `grade_score`
--

DROP TABLE IF EXISTS `grade_score`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grade_score` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `grade_item_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  `score` decimal(7,2) NOT NULL,
  `graded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `feedback` text,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_score_unique` (`grade_item_id`,`student_id`),
  UNIQUE KEY `uq_grade` (`student_id`,`grade_item_id`),
  KEY `idx_score_student` (`student_id`),
  KEY `idx_gscore_deleted` (`deleted_at`),
  CONSTRAINT `fk_score_item` FOREIGN KEY (`grade_item_id`) REFERENCES `grade_item` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_score_student` FOREIGN KEY (`student_id`) REFERENCES `user_account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_score_nonneg` CHECK ((`score` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grade_score`
--

LOCK TABLES `grade_score` WRITE;
/*!40000 ALTER TABLE `grade_score` DISABLE KEYS */;
INSERT INTO `grade_score` VALUES (1,1,3,60.00,'2025-09-16 08:27:22',NULL,'2025-09-16 08:27:32',NULL),(2,4,3,80.00,'2025-09-17 07:53:57',NULL,NULL,NULL),(3,3,3,70.00,'2025-09-17 07:53:57',NULL,NULL,NULL),(5,2,3,50.00,'2025-09-17 07:53:57',NULL,NULL,NULL),(11,4,6,90.00,'2025-09-17 07:56:37',NULL,NULL,NULL),(12,3,6,85.00,'2025-09-17 07:56:37',NULL,NULL,NULL),(13,1,6,88.00,'2025-09-17 07:56:37',NULL,NULL,NULL),(14,2,6,92.00,'2025-09-17 07:56:37',NULL,NULL,NULL);
/*!40000 ALTER TABLE `grade_score` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_grade_score_after_ins` AFTER INSERT ON `grade_score` FOR EACH ROW BEGIN
  DECLARE v_section_id BIGINT;
  SELECT class_section_id INTO v_section_id FROM grade_item WHERE id = NEW.grade_item_id;
  IF v_section_id IS NOT NULL THEN
    CALL sp_compute_final_grade_for_section(v_section_id);
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_grade_score_ai` AFTER INSERT ON `grade_score` FOR EACH ROW BEGIN
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('INSERT','grade_score',NEW.id,NULL,
    JSON_OBJECT('grade_item_id',NEW.grade_item_id,'student_id',NEW.student_id,'score',NEW.score));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_grade_score_after_upd` AFTER UPDATE ON `grade_score` FOR EACH ROW BEGIN
  DECLARE v_section_id BIGINT;
  SELECT class_section_id INTO v_section_id FROM grade_item WHERE id = NEW.grade_item_id;
  IF v_section_id IS NOT NULL THEN
    CALL sp_compute_final_grade_for_section(v_section_id);
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_grade_score_au` AFTER UPDATE ON `grade_score` FOR EACH ROW BEGIN
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('UPDATE','grade_score',NEW.id,NULL,
    JSON_OBJECT('before_score',OLD.score,'after_score',NEW.score));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_grade_score_after_del` AFTER DELETE ON `grade_score` FOR EACH ROW BEGIN
  DECLARE v_section_id BIGINT;
  SELECT class_section_id INTO v_section_id FROM grade_item WHERE id = OLD.grade_item_id;
  IF v_section_id IS NOT NULL THEN
    CALL sp_compute_final_grade_for_section(v_section_id);
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `major`
--

DROP TABLE IF EXISTS `major`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `major` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `department_id` bigint NOT NULL,
  `code` varchar(20) NOT NULL,
  `name_ko` varchar(200) NOT NULL,
  `name_en` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_major_dept_code` (`department_id`,`code`),
  CONSTRAINT `fk_major_department` FOREIGN KEY (`department_id`) REFERENCES `department` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `major`
--

LOCK TABLES `major` WRITE;
/*!40000 ALTER TABLE `major` DISABLE KEYS */;
/*!40000 ALTER TABLE `major` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission`
--

DROP TABLE IF EXISTS `permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(60) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission`
--

LOCK TABLES `permission` WRITE;
/*!40000 ALTER TABLE `permission` DISABLE KEYS */;
INSERT INTO `permission` VALUES (1,'COURSE_CREATE','교과목 생성'),(2,'COURSE_UPDATE','교과목 수정'),(3,'SECTION_OPEN','강좌 개설'),(4,'ENROLL_APPROVE','수강 승인'),(5,'GRADE_EDIT','성적 입력/수정'),(6,'COURSE_DELETE','교과목 삭제'),(7,'SECTION_DELETE','분반 삭제'),(8,'ENROLL_MANAGE','수강 상태 변경');
/*!40000 ALTER TABLE `permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `professor_profile`
--

DROP TABLE IF EXISTS `professor_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `professor_profile` (
  `user_id` bigint NOT NULL,
  `employee_no` varchar(30) NOT NULL,
  `position` varchar(60) DEFAULT NULL,
  `office_room_id` bigint DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `employee_no` (`employee_no`),
  KEY `fk_prof_office` (`office_room_id`),
  CONSTRAINT `fk_prof_office` FOREIGN KEY (`office_room_id`) REFERENCES `room` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_prof_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `professor_profile`
--

LOCK TABLES `professor_profile` WRITE;
/*!40000 ALTER TABLE `professor_profile` DISABLE KEYS */;
INSERT INTO `professor_profile` VALUES (2,'P-2025-001','Assistant Professor',1);
/*!40000 ALTER TABLE `professor_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(30) NOT NULL,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'ADMIN','관리자'),(2,'PROFESSOR','교수'),(3,'STUDENT','학생');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permission`
--

DROP TABLE IF EXISTS `role_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permission` (
  `role_id` bigint NOT NULL,
  `permission_id` bigint NOT NULL,
  PRIMARY KEY (`role_id`,`permission_id`),
  KEY `fk_roleperm_perm` (`permission_id`),
  CONSTRAINT `fk_roleperm_perm` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_roleperm_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permission`
--

LOCK TABLES `role_permission` WRITE;
/*!40000 ALTER TABLE `role_permission` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `building_id` bigint NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `capacity` int NOT NULL DEFAULT '40',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_room_building_code` (`building_id`,`code`),
  CONSTRAINT `fk_room_building` FOREIGN KEY (`building_id`) REFERENCES `building` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (1,1,'302','공학관 302',60);
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_class_meeting`
--

DROP TABLE IF EXISTS `stg_class_meeting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_class_meeting` (
  `course_code` varchar(20) DEFAULT NULL,
  `term_code` varchar(20) DEFAULT NULL,
  `section_code` varchar(10) DEFAULT NULL,
  `day_of_week` tinyint DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_class_meeting`
--

LOCK TABLES `stg_class_meeting` WRITE;
/*!40000 ALTER TABLE `stg_class_meeting` DISABLE KEYS */;
/*!40000 ALTER TABLE `stg_class_meeting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_class_section`
--

DROP TABLE IF EXISTS `stg_class_section`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_class_section` (
  `course_code` varchar(20) DEFAULT NULL,
  `term_code` varchar(20) DEFAULT NULL,
  `section_code` varchar(10) DEFAULT NULL,
  `professor_username` varchar(60) DEFAULT NULL,
  `room_building_code` varchar(20) DEFAULT NULL,
  `room_code` varchar(20) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_class_section`
--

LOCK TABLES `stg_class_section` WRITE;
/*!40000 ALTER TABLE `stg_class_section` DISABLE KEYS */;
/*!40000 ALTER TABLE `stg_class_section` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_course`
--

DROP TABLE IF EXISTS `stg_course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_course` (
  `dept_code` varchar(20) DEFAULT NULL,
  `course_code` varchar(20) DEFAULT NULL,
  `course_name` varchar(200) DEFAULT NULL,
  `credits` decimal(3,1) DEFAULT NULL,
  `required_type` varchar(20) DEFAULT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_course`
--

LOCK TABLES `stg_course` WRITE;
/*!40000 ALTER TABLE `stg_course` DISABLE KEYS */;
INSERT INTO `stg_course` VALUES ('CS','CS101','프로그래밍 입문',3.0,'REQUIRED','Python 기반 기초 프로그래밍'),('CS','CS201','자료구조',3.0,'REQUIRED','리스트/스택/큐/트리/그래프'),('EE','EE102','회로이론',3.0,'ELECTIVE','기초 회로 해석');
/*!40000 ALTER TABLE `stg_course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_department`
--

DROP TABLE IF EXISTS `stg_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_department` (
  `dept_code` varchar(20) DEFAULT NULL,
  `name_ko` varchar(200) DEFAULT NULL,
  `name_en` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_department`
--

LOCK TABLES `stg_department` WRITE;
/*!40000 ALTER TABLE `stg_department` DISABLE KEYS */;
INSERT INTO `stg_department` VALUES ('CS','컴퓨터공학과','Computer Science'),('EE','전자공학과','Electrical Engineering');
/*!40000 ALTER TABLE `stg_department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_enrollment`
--

DROP TABLE IF EXISTS `stg_enrollment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_enrollment` (
  `student_username` varchar(60) DEFAULT NULL,
  `course_code` varchar(20) DEFAULT NULL,
  `term_code` varchar(20) DEFAULT NULL,
  `section_code` varchar(10) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_enrollment`
--

LOCK TABLES `stg_enrollment` WRITE;
/*!40000 ALTER TABLE `stg_enrollment` DISABLE KEYS */;
/*!40000 ALTER TABLE `stg_enrollment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_grade_item`
--

DROP TABLE IF EXISTS `stg_grade_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_grade_item` (
  `course_code` varchar(20) DEFAULT NULL,
  `term_code` varchar(20) DEFAULT NULL,
  `section_code` varchar(10) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `weight_pct` decimal(5,2) DEFAULT NULL,
  `max_points` decimal(7,2) DEFAULT NULL,
  `due_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_grade_item`
--

LOCK TABLES `stg_grade_item` WRITE;
/*!40000 ALTER TABLE `stg_grade_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `stg_grade_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_grade_score`
--

DROP TABLE IF EXISTS `stg_grade_score`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_grade_score` (
  `course_code` varchar(20) DEFAULT NULL,
  `term_code` varchar(20) DEFAULT NULL,
  `section_code` varchar(10) DEFAULT NULL,
  `item_name` varchar(100) DEFAULT NULL,
  `student_username` varchar(60) DEFAULT NULL,
  `score` decimal(7,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_grade_score`
--

LOCK TABLES `stg_grade_score` WRITE;
/*!40000 ALTER TABLE `stg_grade_score` DISABLE KEYS */;
/*!40000 ALTER TABLE `stg_grade_score` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stg_user`
--

DROP TABLE IF EXISTS `stg_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stg_user` (
  `username` varchar(60) DEFAULT NULL,
  `full_name` varchar(120) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `user_type` varchar(20) DEFAULT NULL,
  `dept_code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stg_user`
--

LOCK TABLES `stg_user` WRITE;
/*!40000 ALTER TABLE `stg_user` DISABLE KEYS */;
INSERT INTO `stg_user` VALUES ('admin','시스템관리자','admin@example.com','','ADMIN','CS'),('prof_lee','이교수','prof.lee@example.com','010-1111-2222','PROFESSOR','CS'),('stu_kim','김학생','stu.kim@example.com','010-3333-4444','STUDENT','CS');
/*!40000 ALTER TABLE `stg_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_profile`
--

DROP TABLE IF EXISTS `student_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_profile` (
  `user_id` bigint NOT NULL,
  `student_no` varchar(30) NOT NULL,
  `admission_year` smallint NOT NULL,
  `major_id` bigint DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `student_no` (`student_no`),
  CONSTRAINT `fk_student_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_profile`
--

LOCK TABLES `student_profile` WRITE;
/*!40000 ALTER TABLE `student_profile` DISABLE KEYS */;
INSERT INTO `student_profile` VALUES (3,'20250001',2025,NULL);
/*!40000 ALTER TABLE `student_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `term`
--

DROP TABLE IF EXISTS `term`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `term` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `term`
--

LOCK TABLES `term` WRITE;
/*!40000 ALTER TABLE `term` DISABLE KEYS */;
INSERT INTO `term` VALUES (1,'2025FALL','2025학년도 2학기','2025-09-01','2025-12-20',1,'2025-09-16 07:01:38','2025-09-16 07:01:38');
/*!40000 ALTER TABLE `term` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_account`
--

DROP TABLE IF EXISTS `user_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_account` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(60) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `full_name` varchar(120) NOT NULL,
  `user_type` enum('STUDENT','PROFESSOR','ADMIN') NOT NULL,
  `department_id` bigint DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_user_department` (`department_id`),
  CONSTRAINT `fk_user_department` FOREIGN KEY (`department_id`) REFERENCES `department` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_account`
--

LOCK TABLES `user_account` WRITE;
/*!40000 ALTER TABLE `user_account` DISABLE KEYS */;
INSERT INTO `user_account` VALUES (1,'admin','$2y$10$abcdefghijklmnopqrstuv','admin@example.com','','시스템관리자','ADMIN',1,1,'2025-09-16 07:12:25','2025-09-16 09:31:55'),(2,'prof_lee','$2y$10$abcdefghijklmnopqrstuv','prof.lee@example.com','010-1111-2222','이교수','PROFESSOR',1,1,'2025-09-16 07:12:29','2025-09-16 07:12:29'),(3,'stu_kim','$2y$10$abcdefghijklmnopqrstuv','stu.kim@example.com','010-3333-4444','김학생','STUDENT',1,1,'2025-09-16 07:12:32','2025-09-16 07:12:32'),(6,'student1001','dummyhash','student1001@example.com',NULL,'테스트학생','STUDENT',NULL,1,'2025-09-17 05:57:38','2025-09-17 05:57:38');
/*!40000 ALTER TABLE `user_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role` (
  `user_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `fk_userrole_role` (`role_id`),
  CONSTRAINT `fk_userrole_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_userrole_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
INSERT INTO `user_role` VALUES (1,1),(2,2),(3,3);
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_catalog_courses`
--

DROP TABLE IF EXISTS `v_catalog_courses`;
/*!50001 DROP VIEW IF EXISTS `v_catalog_courses`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_catalog_courses` AS SELECT 
 1 AS `course_id`,
 1 AS `dept_code`,
 1 AS `dept_name`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `credits`,
 1 AS `required_type`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_class_section_alive`
--

DROP TABLE IF EXISTS `v_class_section_alive`;
/*!50001 DROP VIEW IF EXISTS `v_class_section_alive`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_class_section_alive` AS SELECT 
 1 AS `id`,
 1 AS `course_id`,
 1 AS `term_id`,
 1 AS `section_code`,
 1 AS `professor_id`,
 1 AS `room_id`,
 1 AS `capacity`,
 1 AS `status`,
 1 AS `deleted_at`,
 1 AS `deleted_by`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_course_alive`
--

DROP TABLE IF EXISTS `v_course_alive`;
/*!50001 DROP VIEW IF EXISTS `v_course_alive`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_course_alive` AS SELECT 
 1 AS `id`,
 1 AS `department_id`,
 1 AS `code`,
 1 AS `name`,
 1 AS `credits`,
 1 AS `required_type`,
 1 AS `description`,
 1 AS `deleted_at`,
 1 AS `deleted_by`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_enrollment_alive`
--

DROP TABLE IF EXISTS `v_enrollment_alive`;
/*!50001 DROP VIEW IF EXISTS `v_enrollment_alive`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_enrollment_alive` AS SELECT 
 1 AS `id`,
 1 AS `class_section_id`,
 1 AS `student_id`,
 1 AS `status`,
 1 AS `enrolled_at`,
 1 AS `deleted_at`,
 1 AS `deleted_by`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_enrollment_detail`
--

DROP TABLE IF EXISTS `v_enrollment_detail`;
/*!50001 DROP VIEW IF EXISTS `v_enrollment_detail`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_enrollment_detail` AS SELECT 
 1 AS `enrollment_id`,
 1 AS `student_name`,
 1 AS `student_login`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `department_name`,
 1 AS `term_code`,
 1 AS `section_code`,
 1 AS `enroll_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_grade_score_alive`
--

DROP TABLE IF EXISTS `v_grade_score_alive`;
/*!50001 DROP VIEW IF EXISTS `v_grade_score_alive`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_grade_score_alive` AS SELECT 
 1 AS `id`,
 1 AS `grade_item_id`,
 1 AS `student_id`,
 1 AS `score`,
 1 AS `graded_at`,
 1 AS `feedback`,
 1 AS `deleted_at`,
 1 AS `deleted_by`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_open_sections`
--

DROP TABLE IF EXISTS `v_open_sections`;
/*!50001 DROP VIEW IF EXISTS `v_open_sections`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_open_sections` AS SELECT 
 1 AS `section_id`,
 1 AS `term_code`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `section_code`,
 1 AS `current_enrolled`,
 1 AS `capacity`,
 1 AS `seats_left`,
 1 AS `status`,
 1 AS `schedule_str`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_professor_roster`
--

DROP TABLE IF EXISTS `v_professor_roster`;
/*!50001 DROP VIEW IF EXISTS `v_professor_roster`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_professor_roster` AS SELECT 
 1 AS `professor_id`,
 1 AS `section_id`,
 1 AS `student_id`,
 1 AS `student_name`,
 1 AS `username`,
 1 AS `enroll_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_professor_sections`
--

DROP TABLE IF EXISTS `v_professor_sections`;
/*!50001 DROP VIEW IF EXISTS `v_professor_sections`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_professor_sections` AS SELECT 
 1 AS `professor_id`,
 1 AS `professor_name`,
 1 AS `section_id`,
 1 AS `term_code`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `section_code`,
 1 AS `capacity`,
 1 AS `current_enrolled`,
 1 AS `status`,
 1 AS `schedule_str`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_section_gradebook`
--

DROP TABLE IF EXISTS `v_section_gradebook`;
/*!50001 DROP VIEW IF EXISTS `v_section_gradebook`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_section_gradebook` AS SELECT 
 1 AS `section_id`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `term_code`,
 1 AS `student_id`,
 1 AS `student_name`,
 1 AS `points_45`,
 1 AS `letter_grade`,
 1 AS `calculated_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_section_load`
--

DROP TABLE IF EXISTS `v_section_load`;
/*!50001 DROP VIEW IF EXISTS `v_section_load`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_section_load` AS SELECT 
 1 AS `section_id`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `term_code`,
 1 AS `section_code`,
 1 AS `capacity`,
 1 AS `current_enrolled`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_section_points_45`
--

DROP TABLE IF EXISTS `v_section_points_45`;
/*!50001 DROP VIEW IF EXISTS `v_section_points_45`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_section_points_45` AS SELECT 
 1 AS `class_section_id`,
 1 AS `student_id`,
 1 AS `points_45`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_section_schedule`
--

DROP TABLE IF EXISTS `v_section_schedule`;
/*!50001 DROP VIEW IF EXISTS `v_section_schedule`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_section_schedule` AS SELECT 
 1 AS `section_id`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `term_code`,
 1 AS `section_code`,
 1 AS `capacity`,
 1 AS `status`,
 1 AS `day_of_week`,
 1 AS `start_time`,
 1 AS `end_time`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_section_schedule_compact`
--

DROP TABLE IF EXISTS `v_section_schedule_compact`;
/*!50001 DROP VIEW IF EXISTS `v_section_schedule_compact`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_section_schedule_compact` AS SELECT 
 1 AS `section_id`,
 1 AS `schedule_str`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_section_weighted_points`
--

DROP TABLE IF EXISTS `v_section_weighted_points`;
/*!50001 DROP VIEW IF EXISTS `v_section_weighted_points`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_section_weighted_points` AS SELECT 
 1 AS `class_section_id`,
 1 AS `student_id`,
 1 AS `weighted_pct`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_student_enrollments`
--

DROP TABLE IF EXISTS `v_student_enrollments`;
/*!50001 DROP VIEW IF EXISTS `v_student_enrollments`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_student_enrollments` AS SELECT 
 1 AS `student_id`,
 1 AS `student_name`,
 1 AS `section_id`,
 1 AS `term_code`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `section_code`,
 1 AS `enroll_status`,
 1 AS `schedule_str`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_student_grades`
--

DROP TABLE IF EXISTS `v_student_grades`;
/*!50001 DROP VIEW IF EXISTS `v_student_grades`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_student_grades` AS SELECT 
 1 AS `student_id`,
 1 AS `full_name`,
 1 AS `section_id`,
 1 AS `term_code`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `points_45`,
 1 AS `letter_grade`,
 1 AS `calculated_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_transcript`
--

DROP TABLE IF EXISTS `v_transcript`;
/*!50001 DROP VIEW IF EXISTS `v_transcript`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_transcript` AS SELECT 
 1 AS `student_id`,
 1 AS `student_name`,
 1 AS `term_code`,
 1 AS `course_code`,
 1 AS `course_name`,
 1 AS `points_45`,
 1 AS `letter_grade`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'university'
--

--
-- Dumping routines for database 'university'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_has_permission` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_has_permission`(p_user_id BIGINT, p_perm_code VARCHAR(60)) RETURNS tinyint
    READS SQL DATA
    DETERMINISTIC
BEGIN
  RETURN EXISTS(
    SELECT 1
    FROM user_role ur
    JOIN role r            ON r.id = ur.role_id
    JOIN role_permission rp ON rp.role_id = r.id
    JOIN permission p       ON p.id = rp.permission_id
    WHERE ur.user_id = p_user_id
      AND p.code = p_perm_code
  );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_has_time_conflict` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_has_time_conflict`(p_student_id BIGINT, p_section_id BIGINT) RETURNS tinyint
    READS SQL DATA
    DETERMINISTIC
BEGIN
  DECLARE v_term_id BIGINT;
  
  SELECT term_id INTO v_term_id FROM class_section WHERE id = p_section_id;

  IF v_term_id IS NULL THEN
    RETURN 0; 
  END IF;

  
  
  
  
  
  IF EXISTS (
    SELECT 1
    FROM enrollment e_old
    JOIN class_section s_old ON s_old.id = e_old.class_section_id
    JOIN class_meeting m_old ON m_old.class_section_id = s_old.id
    JOIN class_meeting m_new ON m_new.class_section_id = p_section_id
    WHERE e_old.student_id = p_student_id
      AND e_old.status = 'ENROLLED'
      AND s_old.term_id = v_term_id
      AND s_old.id <> p_section_id
      AND m_old.day_of_week = m_new.day_of_week
      AND NOT (m_old.end_time <= m_new.start_time OR m_old.start_time >= m_new.end_time)
  ) THEN
    RETURN 1;
  END IF;

  RETURN 0;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_points_to_letter` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_points_to_letter`(p_points DECIMAL(4,2)) RETURNS varchar(2) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
  IF p_points IS NULL THEN RETURN NULL; END IF;
  IF p_points >= 4.3 THEN RETURN 'A+'; END IF;
  IF p_points >= 4.0 THEN RETURN 'A0'; END IF;
  IF p_points >= 3.5 THEN RETURN 'B+'; END IF;
  IF p_points >= 3.0 THEN RETURN 'B0'; END IF;
  IF p_points >= 2.5 THEN RETURN 'C+'; END IF;
  IF p_points >= 2.0 THEN RETURN 'C0'; END IF;
  IF p_points >= 1.5 THEN RETURN 'D+'; END IF;
  IF p_points >= 1.0 THEN RETURN 'D0'; END IF;
  RETURN 'F';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_round2` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_round2`(p DECIMAL(18,8)) RETURNS decimal(18,2)
    DETERMINISTIC
BEGIN
  IF p IS NULL THEN RETURN NULL; END IF;
  RETURN ROUND(p, 2);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_section_current_enrollment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_section_current_enrollment`(p_section_id BIGINT) RETURNS int
    READS SQL DATA
    DETERMINISTIC
BEGIN
  DECLARE v_cnt INT;
  SELECT COUNT(*) INTO v_cnt
  FROM enrollment
  WHERE class_section_id = p_section_id
    AND status IN ('ENROLLED','WAITLIST');
  RETURN v_cnt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_compute_final_grade_all` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_compute_final_grade_all`()
BEGIN
  DECLARE done INT DEFAULT 0;
  DECLARE v_section_id BIGINT;

  DECLARE cur CURSOR FOR
    SELECT DISTINCT class_section_id FROM grade_item;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  OPEN cur;
  loop_compute: LOOP
    FETCH cur INTO v_section_id;
    IF done = 1 THEN LEAVE loop_compute; END IF;
    CALL sp_compute_final_grade_for_section(v_section_id);
  END LOOP;
  CLOSE cur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_compute_final_grade_for_section` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_compute_final_grade_for_section`(IN p_section_id BIGINT)
BEGIN
  DECLARE done      INT DEFAULT 0;
  DECLARE v_student BIGINT;
  DECLARE v_att     DECIMAL(7,3) DEFAULT 0;
  DECLARE v_asg     DECIMAL(7,3) DEFAULT 0;
  DECLARE v_mid     DECIMAL(7,3) DEFAULT 0;
  DECLARE v_fin     DECIMAL(7,3) DEFAULT 0;
  DECLARE v_total   DECIMAL(7,3) DEFAULT 0;
  DECLARE v_grade   CHAR(2);

  DECLARE cur CURSOR FOR
    SELECT DISTINCT e.student_id
    FROM enrollment e
    WHERE e.class_section_id = p_section_id;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  OPEN cur;
  student_loop: LOOP
    FETCH cur INTO v_student;
    IF done = 1 THEN LEAVE student_loop; END IF;

    SET v_att=0, v_asg=0, v_mid=0, v_fin=0, v_total=0, v_grade=NULL;

    /* 출석 */
    SELECT IFNULL(100*SUM(gs.score)/NULLIF(SUM(gi.max_points),0),0)
      INTO v_att
      FROM grade_item gi
      JOIN grade_score gs ON gi.id = gs.grade_item_id
     WHERE gi.class_section_id = p_section_id
       AND UPPER(gi.name) = 'ATTENDANCE'
       AND gs.student_id = v_student;

    /* 과제 */
    SELECT IFNULL(100*SUM(gs.score)/NULLIF(SUM(gi.max_points),0),0)
      INTO v_asg
      FROM grade_item gi
      JOIN grade_score gs ON gi.id = gs.grade_item_id
     WHERE gi.class_section_id = p_section_id
       AND UPPER(gi.name) IN ('ASSIGNMENT','ASSIGNMENTS')
       AND gs.student_id = v_student;

    /* 중간 */
    SELECT IFNULL(100*SUM(gs.score)/NULLIF(SUM(gi.max_points),0),0)
      INTO v_mid
      FROM grade_item gi
      JOIN grade_score gs ON gi.id = gs.grade_item_id
     WHERE gi.class_section_id = p_section_id
       AND UPPER(gi.name) = 'MIDTERM'
       AND gs.student_id = v_student;

    /* 기말 */
    SELECT IFNULL(100*SUM(gs.score)/NULLIF(SUM(gi.max_points),0),0)
      INTO v_fin
      FROM grade_item gi
      JOIN grade_score gs ON gi.id = gs.grade_item_id
     WHERE gi.class_section_id = p_section_id
       AND UPPER(gi.name) = 'FINAL'
       AND gs.student_id = v_student;

    /* 가중합 */
    SET v_total = v_att*0.10 + v_asg*0.20 + v_mid*0.30 + v_fin*0.40;

    /* 등급컷 */
    SET v_grade = CASE
                    WHEN v_total >= 90 THEN 'A'
                    WHEN v_total >= 80 THEN 'B'
                    WHEN v_total >= 70 THEN 'C'
                    WHEN v_total >= 60 THEN 'D'
                    ELSE 'F'
                  END;

    /* 결과 반영 */
    UPDATE enrollment
       SET final_score = v_total,
           letter_grade = v_grade
     WHERE class_section_id = p_section_id
       AND student_id = v_student;
  END LOOP;
  CLOSE cur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_drop_enrollment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_drop_enrollment`(IN p_student_id BIGINT, IN p_section_id BIGINT)
BEGIN
  
  UPDATE enrollment
  SET status = 'DROPPED'
  WHERE student_id = p_student_id
    AND class_section_id = p_section_id
    AND status IN ('ENROLLED','WAITLIST');

  
  CALL sp_promote_waitlist_one(p_section_id);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_enroll_student` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_enroll_student`(IN p_student_id BIGINT, IN p_section_id BIGINT)
BEGIN
  DECLARE v_course_id BIGINT;
  DECLARE v_term_id   BIGINT;
  DECLARE v_required  INT;

  SELECT course_id, term_id INTO v_course_id, v_term_id
  FROM class_section WHERE id = p_section_id;
  IF v_course_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid section.';
  END IF;

  SELECT COUNT(*) INTO v_required
  FROM course_prerequisite
  WHERE course_id = v_course_id;

  IF v_required > 0 THEN
    IF EXISTS (
      SELECT 1
      FROM course_prerequisite pr
      LEFT JOIN class_section s2 ON s2.course_id = pr.prereq_course_id
      LEFT JOIN final_grade fg ON fg.class_section_id = s2.id
                               AND fg.student_id     = p_student_id
      WHERE pr.course_id = v_course_id
      GROUP BY pr.prereq_course_id
      HAVING SUM(CASE WHEN fg.student_id IS NOT NULL THEN 1 ELSE 0 END) = 0
    ) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Prerequisite not satisfied.';
    END IF;
  END IF;

  INSERT INTO enrollment (class_section_id, student_id, status)
  VALUES (p_section_id, p_student_id, 'ENROLLED');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_hard_delete_course` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_hard_delete_course`(IN p_actor_id BIGINT, IN p_course_id BIGINT)
BEGIN
  IF fn_has_permission(p_actor_id,'COURSE_DELETE')=0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No permission to hard delete course.';
  END IF;

  DELETE FROM course WHERE id = p_course_id;
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('DELETE','course',p_course_id,p_actor_id,JSON_OBJECT('course_id',p_course_id));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_merge_course` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_merge_course`()
BEGIN
  INSERT INTO course(department_id, code, name, credits, required_type, description)
  SELECT d.id, s.course_code, s.course_name,
         COALESCE(s.credits, 3.0),
         CASE UPPER(s.required_type)
           WHEN 'REQUIRED' THEN 'REQUIRED' ELSE 'ELECTIVE' END,
         s.description
  FROM stg_course s
  JOIN department d ON d.code = s.dept_code
  WHERE s.course_code IS NOT NULL AND TRIM(s.course_code) <> ''
  ON DUPLICATE KEY UPDATE
    name = VALUES(name),
    credits = VALUES(credits),
    required_type = VALUES(required_type),
    description = VALUES(description);

  
  INSERT INTO audit_log(action, entity, detail)
  SELECT 'WARN','stg_course_missing_dept',
         JSON_OBJECT('dept_code', s.dept_code, 'course_code', s.course_code)
  FROM stg_course s
  LEFT JOIN department d ON d.code = s.dept_code
  WHERE (d.id IS NULL) AND s.dept_code IS NOT NULL;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_merge_department` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_merge_department`()
BEGIN
  INSERT INTO department(code, name_ko, name_en)
  SELECT DISTINCT s.dept_code, COALESCE(NULLIF(s.name_ko,''), s.dept_code), s.name_en
  FROM stg_department s
  WHERE s.dept_code IS NOT NULL AND TRIM(s.dept_code) <> ''
  ON DUPLICATE KEY UPDATE
    name_ko = VALUES(name_ko),
    name_en = VALUES(name_en);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_merge_enrollment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_merge_enrollment`()
BEGIN
  INSERT INTO enrollment(class_section_id, student_id, status, enrolled_at)
  SELECT sct.id, stu.id,
         CASE UPPER(e.status)
           WHEN 'WAITLIST' THEN 'WAITLIST'
           WHEN 'DROPPED'  THEN 'DROPPED'
           WHEN 'WITHDRAWN'THEN 'WITHDRAWN'
           ELSE 'ENROLLED' END,
         NOW()
  FROM stg_enrollment e
  JOIN user_account stu ON stu.username = e.student_username
  JOIN class_section sct
    ON sct.section_code = e.section_code
   AND sct.course_id = (SELECT id FROM course WHERE code = e.course_code LIMIT 1)
   AND sct.term_id   = (SELECT id FROM term   WHERE code = e.term_code   LIMIT 1)
  ON DUPLICATE KEY UPDATE
    status = VALUES(status), enrolled_at = VALUES(enrolled_at);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_merge_grade_item_and_score` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_merge_grade_item_and_score`()
BEGIN
  
  INSERT INTO grade_item(class_section_id, name, weight_pct, max_points, due_date)
  SELECT sct.id, gi.name, gi.weight_pct, COALESCE(gi.max_points,100.00), gi.due_date
  FROM stg_grade_item gi
  JOIN class_section sct
    ON sct.section_code = gi.section_code
   AND sct.course_id = (SELECT id FROM course WHERE code = gi.course_code LIMIT 1)
   AND sct.term_id   = (SELECT id FROM term   WHERE code = gi.term_code   LIMIT 1)
  ON DUPLICATE KEY UPDATE
    weight_pct = VALUES(weight_pct), max_points = VALUES(max_points), due_date = VALUES(due_date);

  
  INSERT INTO grade_score(grade_item_id, student_id, score, graded_at)
  SELECT
    (SELECT id FROM grade_item gi2
      WHERE gi2.class_section_id = sct.id AND gi2.name = gs.item_name LIMIT 1) AS grade_item_id,
    stu.id, gs.score, NOW()
  FROM stg_grade_score gs
  JOIN class_section sct
    ON sct.section_code = gs.section_code
   AND sct.course_id = (SELECT id FROM course WHERE code = gs.course_code LIMIT 1)
   AND sct.term_id   = (SELECT id FROM term   WHERE code = gs.term_code   LIMIT 1)
  JOIN user_account stu ON stu.username = gs.student_username
  WHERE EXISTS (
    SELECT 1 FROM grade_item gi3
    WHERE gi3.class_section_id = sct.id AND gi3.name = gs.item_name
  )
  ON DUPLICATE KEY UPDATE
    score = VALUES(score), graded_at = VALUES(graded_at);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_merge_meeting` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_merge_meeting`()
BEGIN
  INSERT INTO class_meeting(class_section_id, day_of_week, start_time, end_time)
  SELECT sct.id, m.day_of_week, m.start_time, m.end_time
  FROM stg_class_meeting m
  JOIN class_section sct
    ON sct.section_code = m.section_code
   AND sct.course_id = (SELECT id FROM course WHERE code = m.course_code LIMIT 1)
   AND sct.term_id   = (SELECT id FROM term   WHERE code = m.term_code   LIMIT 1)
  ON DUPLICATE KEY UPDATE
    day_of_week = VALUES(day_of_week), start_time = VALUES(start_time), end_time = VALUES(end_time);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_merge_section` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_merge_section`()
BEGIN
  
  INSERT IGNORE INTO building(code, name)
  SELECT DISTINCT s.room_building_code, s.room_building_code
  FROM stg_class_section s
  WHERE s.room_building_code IS NOT NULL AND TRIM(s.room_building_code) <> '';

  INSERT IGNORE INTO room(building_id, code, name, capacity)
  SELECT b.id, s.room_code, s.room_code, COALESCE(s.capacity, 40)
  FROM stg_class_section s
  JOIN building b ON b.code = s.room_building_code
  WHERE s.room_code IS NOT NULL AND TRIM(s.room_code) <> '';

  
  INSERT INTO class_section(course_id, term_id, section_code, professor_id, room_id, capacity, status)
  SELECT c.id, t.id, s.section_code,
         p.id AS professor_id, r.id AS room_id,
         COALESCE(s.capacity, 40),
         CASE UPPER(s.status)
           WHEN 'OPEN' THEN 'OPEN'
           WHEN 'CLOSED' THEN 'CLOSED'
           WHEN 'CANCELLED' THEN 'CANCELLED'
           ELSE 'PLANNED' END
  FROM stg_class_section s
  JOIN course c ON c.code = s.course_code
  JOIN term t   ON t.code = s.term_code
  LEFT JOIN user_account p ON p.username = s.professor_username
  LEFT JOIN building b ON b.code = s.room_building_code
  LEFT JOIN room r ON r.code = s.room_code AND r.building_id = b.id
  WHERE TRIM(s.section_code) <> ''
  ON DUPLICATE KEY UPDATE
    professor_id = VALUES(professor_id),
    room_id      = VALUES(room_id),
    capacity     = VALUES(capacity),
    status       = VALUES(status);
    
    
  INSERT INTO audit_log(action, entity, detail)
  SELECT 'WARN','stg_section_missing_refs',
    JSON_OBJECT('course_code', s.course_code,'term_code', s.term_code,'section_code', s.section_code)
  FROM stg_class_section s
  LEFT JOIN course c ON c.code = s.course_code
  LEFT JOIN term t   ON t.code = s.term_code
  WHERE (c.id IS NULL OR t.id IS NULL);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_merge_user` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_merge_user`()
BEGIN
  INSERT INTO user_account(username, password_hash, email, phone, full_name, user_type, department_id)
  SELECT s.username,
         
         '$2y$10$abcdefghijklmnopqrstuv',
         s.email, s.phone, s.full_name,
         CASE UPPER(s.user_type)
           WHEN 'PROFESSOR' THEN 'PROFESSOR'
           WHEN 'ADMIN' THEN 'ADMIN'
           ELSE 'STUDENT' END,
         d.id
  FROM stg_user s
  LEFT JOIN department d ON d.code = s.dept_code
  WHERE s.username IS NOT NULL AND TRIM(s.username) <> ''
  ON DUPLICATE KEY UPDATE
    email = VALUES(email),
    phone = VALUES(phone),
    full_name = VALUES(full_name),
    user_type = VALUES(user_type),
    department_id = VALUES(department_id);

  
  INSERT IGNORE INTO user_role(user_id, role_id)
  SELECT ua.id, r.id
  FROM user_account ua
  JOIN stg_user s ON s.username = ua.username
  JOIN role r ON r.code = CASE UPPER(s.user_type)
    WHEN 'PROFESSOR' THEN 'PROFESSOR'
    WHEN 'ADMIN' THEN 'ADMIN'
    ELSE 'STUDENT' END;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_professor_gradebook` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_professor_gradebook`(IN p_professor_id BIGINT, IN p_term_code VARCHAR(20))
BEGIN
  SELECT
    ps.term_code, ps.course_code, ps.course_name, ps.section_code,
    u.id AS student_id, u.full_name AS student_name,
    g.points AS points_45,        
    g.letter_grade
  FROM v_professor_sections ps
  JOIN enrollment e
    ON e.class_section_id = ps.section_id
   AND e.status = 'ENROLLED'
  JOIN user_account u
    ON u.id = e.student_id
  LEFT JOIN final_grade g
    ON g.class_section_id = ps.section_id
   AND g.student_id = u.id
  WHERE ps.professor_id = p_professor_id
    AND (p_term_code IS NULL OR ps.term_code = p_term_code)
  ORDER BY ps.term_code, ps.course_code, ps.section_code, u.full_name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_promote_waitlist_all` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_promote_waitlist_all`()
BEGIN
  DECLARE done INT DEFAULT 0;
  DECLARE v_section_id BIGINT;
  DECLARE v_capacity INT;
  DECLARE v_cnt INT;
  DECLARE v_has_wait TINYINT;



  DECLARE cur CURSOR FOR
    SELECT s.id
    FROM class_section s
    WHERE s.status = 'OPEN';

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  OPEN cur;
  loop_promote: LOOP
    FETCH cur INTO v_section_id;
    IF done = 1 THEN LEAVE loop_promote; END IF;

    
    SELECT capacity INTO v_capacity FROM class_section WHERE id = v_section_id;
    
    
    inner_loop: WHILE TRUE DO
      
      SELECT COUNT(*) INTO v_cnt
      FROM enrollment
      WHERE class_section_id = v_section_id
        AND status = 'ENROLLED';

      
      SELECT EXISTS(
        SELECT 1 FROM enrollment
        WHERE class_section_id = v_section_id AND status = 'WAITLIST'
      ) INTO v_has_wait;

      IF v_cnt >= v_capacity OR v_has_wait = 0 THEN
        LEAVE inner_loop;
      END IF;

      CALL sp_promote_waitlist_one(v_section_id); 
      
    END WHILE;
  END LOOP;
  CLOSE cur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_promote_waitlist_one` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_promote_waitlist_one`(IN p_section_id BIGINT)
BEGIN
  DECLARE v_enroll_id BIGINT;

  
  SELECT e.id
    INTO v_enroll_id
  FROM enrollment e
  WHERE e.class_section_id = p_section_id
    AND e.status = 'WAITLIST'
  ORDER BY e.enrolled_at, e.id
  LIMIT 1;

  IF v_enroll_id IS NOT NULL THEN
    UPDATE enrollment
       SET status = 'ENROLLED'
     WHERE id = v_enroll_id;

    INSERT INTO audit_log(action, entity, entity_id, actor_id, detail)
    VALUES('PROMOTE','enrollment', v_enroll_id, NULL,
           JSON_OBJECT('section_id', p_section_id));
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_restore_course` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_restore_course`(IN p_actor_id BIGINT, IN p_course_id BIGINT)
BEGIN
  IF fn_has_permission(p_actor_id,'COURSE_UPDATE')=0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No permission to restore course.';
  END IF;

  UPDATE course SET deleted_at = NULL, deleted_by = NULL WHERE id = p_course_id;
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('RESTORE','course',p_course_id,p_actor_id,JSON_OBJECT('course_id',p_course_id));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_search_sections` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_search_sections`(
  IN p_term_code VARCHAR(20),     
  IN p_dept_code VARCHAR(20),     
  IN p_course_prefix VARCHAR(20), 
  IN p_status ENUM('PLANNED','OPEN','CLOSED','CANCELLED'), 
  IN p_only_has_seats TINYINT     
)
BEGIN
  SELECT *
  FROM v_open_sections v
  WHERE (p_term_code IS NULL OR v.term_code = p_term_code)
    AND (p_dept_code IS NULL OR v.course_code LIKE CONCAT(p_dept_code, '%'))
    AND (p_course_prefix IS NULL OR v.course_code LIKE CONCAT(p_course_prefix, '%'))
    AND (p_status IS NULL OR v.status = p_status)
    AND (p_only_has_seats = 0 OR (v.seats_left > 0))
  ORDER BY v.term_code, v.course_code, v.section_code;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_set_enrollment_status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_set_enrollment_status`(
  IN p_actor_id BIGINT, IN p_enroll_id BIGINT, IN p_new_status ENUM('ENROLLED','WAITLIST','DROPPED','WITHDRAWN')
)
BEGIN
  IF fn_has_permission(p_actor_id,'ENROLL_MANAGE')=0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No permission to manage enrollment.';
  END IF;

  UPDATE enrollment SET status = p_new_status
  WHERE id = p_enroll_id AND deleted_at IS NULL;

  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('UPSERT','enrollment',p_enroll_id,p_actor_id,JSON_OBJECT('enroll_id',p_enroll_id,'new_status',p_new_status));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_soft_delete_course` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_soft_delete_course`(IN p_actor_id BIGINT, IN p_course_id BIGINT)
BEGIN
  IF fn_has_permission(p_actor_id,'COURSE_UPDATE')=0 AND fn_has_permission(p_actor_id,'COURSE_DELETE')=0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No permission to delete course.';
  END IF;

  UPDATE course SET deleted_at = NOW(), deleted_by = p_actor_id WHERE id = p_course_id AND deleted_at IS NULL;
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('SOFT_DELETE','course',p_course_id,p_actor_id,JSON_OBJECT('course_id',p_course_id));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_staging_truncate_all` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_staging_truncate_all`()
BEGIN
  TRUNCATE TABLE stg_department;
  TRUNCATE TABLE stg_course;
  TRUNCATE TABLE stg_user;
  TRUNCATE TABLE stg_class_section;
  TRUNCATE TABLE stg_class_meeting;
  TRUNCATE TABLE stg_enrollment;
  TRUNCATE TABLE stg_grade_item;
  TRUNCATE TABLE stg_grade_score;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_student_schedule` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_student_schedule`(IN p_student_id BIGINT, IN p_term_code VARCHAR(20))
BEGIN
  SELECT *
  FROM v_student_enrollments
  WHERE student_id = p_student_id
    AND (p_term_code IS NULL OR term_code = p_term_code)
  ORDER BY term_code, course_code, section_code;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_upsert_grade_score` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_upsert_grade_score`(
  IN p_actor_id BIGINT, IN p_grade_item_id BIGINT, IN p_student_id BIGINT, IN p_score DECIMAL(7,2)
)
BEGIN
  IF fn_has_permission(p_actor_id,'GRADE_EDIT')=0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No permission to edit grades.';
  END IF;

  INSERT INTO grade_score(grade_item_id, student_id, score)
  VALUES(p_grade_item_id, p_student_id, p_score)
  ON DUPLICATE KEY UPDATE score = VALUES(score), graded_at = NOW();

  
  INSERT INTO audit_log(action,entity,entity_id,actor_id,detail)
  VALUES('UPSERT','grade_score',LAST_INSERT_ID(),
         p_actor_id, JSON_OBJECT('grade_item_id',p_grade_item_id,'student_id',p_student_id,'score',p_score));

  
  CALL sp_compute_final_grade_for_section( (SELECT class_section_id FROM grade_item WHERE id = p_grade_item_id) );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `university`
--

USE `university`;

--
-- Final view structure for view `v_catalog_courses`
--

/*!50001 DROP VIEW IF EXISTS `v_catalog_courses`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_catalog_courses` AS select `c`.`id` AS `course_id`,`d`.`code` AS `dept_code`,`d`.`name_ko` AS `dept_name`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`c`.`credits` AS `credits`,`c`.`required_type` AS `required_type` from (`course` `c` join `department` `d` on((`d`.`id` = `c`.`department_id`))) where (`c`.`deleted_at` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_class_section_alive`
--

/*!50001 DROP VIEW IF EXISTS `v_class_section_alive`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_class_section_alive` AS select `class_section`.`id` AS `id`,`class_section`.`course_id` AS `course_id`,`class_section`.`term_id` AS `term_id`,`class_section`.`section_code` AS `section_code`,`class_section`.`professor_id` AS `professor_id`,`class_section`.`room_id` AS `room_id`,`class_section`.`capacity` AS `capacity`,`class_section`.`status` AS `status`,`class_section`.`deleted_at` AS `deleted_at`,`class_section`.`deleted_by` AS `deleted_by` from `class_section` where (`class_section`.`deleted_at` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_course_alive`
--

/*!50001 DROP VIEW IF EXISTS `v_course_alive`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_course_alive` AS select `course`.`id` AS `id`,`course`.`department_id` AS `department_id`,`course`.`code` AS `code`,`course`.`name` AS `name`,`course`.`credits` AS `credits`,`course`.`required_type` AS `required_type`,`course`.`description` AS `description`,`course`.`deleted_at` AS `deleted_at`,`course`.`deleted_by` AS `deleted_by` from `course` where (`course`.`deleted_at` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_enrollment_alive`
--

/*!50001 DROP VIEW IF EXISTS `v_enrollment_alive`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_enrollment_alive` AS select `enrollment`.`id` AS `id`,`enrollment`.`class_section_id` AS `class_section_id`,`enrollment`.`student_id` AS `student_id`,`enrollment`.`status` AS `status`,`enrollment`.`enrolled_at` AS `enrolled_at`,`enrollment`.`deleted_at` AS `deleted_at`,`enrollment`.`deleted_by` AS `deleted_by` from `enrollment` where (`enrollment`.`deleted_at` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_enrollment_detail`
--

/*!50001 DROP VIEW IF EXISTS `v_enrollment_detail`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_enrollment_detail` AS select `e`.`id` AS `enrollment_id`,`u`.`full_name` AS `student_name`,`u`.`username` AS `student_login`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`d`.`name_ko` AS `department_name`,`t`.`code` AS `term_code`,`s`.`section_code` AS `section_code`,`e`.`status` AS `enroll_status` from (((((`enrollment` `e` join `user_account` `u` on((`u`.`id` = `e`.`student_id`))) join `class_section` `s` on((`s`.`id` = `e`.`class_section_id`))) join `course` `c` on((`c`.`id` = `s`.`course_id`))) left join `department` `d` on((`d`.`id` = `c`.`department_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_grade_score_alive`
--

/*!50001 DROP VIEW IF EXISTS `v_grade_score_alive`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_grade_score_alive` AS select `grade_score`.`id` AS `id`,`grade_score`.`grade_item_id` AS `grade_item_id`,`grade_score`.`student_id` AS `student_id`,`grade_score`.`score` AS `score`,`grade_score`.`graded_at` AS `graded_at`,`grade_score`.`feedback` AS `feedback`,`grade_score`.`deleted_at` AS `deleted_at`,`grade_score`.`deleted_by` AS `deleted_by` from `grade_score` where (`grade_score`.`deleted_at` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_open_sections`
--

/*!50001 DROP VIEW IF EXISTS `v_open_sections`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_open_sections` AS select `s`.`id` AS `section_id`,`t`.`code` AS `term_code`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`s`.`section_code` AS `section_code`,`fn_section_current_enrollment`(`s`.`id`) AS `current_enrolled`,`s`.`capacity` AS `capacity`,(`s`.`capacity` - `fn_section_current_enrollment`(`s`.`id`)) AS `seats_left`,`s`.`status` AS `status`,`v`.`schedule_str` AS `schedule_str` from (((`class_section` `s` join `course` `c` on((`c`.`id` = `s`.`course_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) left join `v_section_schedule_compact` `v` on((`v`.`section_id` = `s`.`id`))) where (`s`.`deleted_at` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_professor_roster`
--

/*!50001 DROP VIEW IF EXISTS `v_professor_roster`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_professor_roster` AS select `s`.`professor_id` AS `professor_id`,`e`.`class_section_id` AS `section_id`,`u`.`id` AS `student_id`,`u`.`full_name` AS `student_name`,`u`.`username` AS `username`,`e`.`status` AS `enroll_status` from ((`enrollment` `e` join `class_section` `s` on((`s`.`id` = `e`.`class_section_id`))) join `user_account` `u` on((`u`.`id` = `e`.`student_id`))) where (`e`.`deleted_at` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_professor_sections`
--

/*!50001 DROP VIEW IF EXISTS `v_professor_sections`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_professor_sections` AS select `p`.`id` AS `professor_id`,`p`.`full_name` AS `professor_name`,`s`.`id` AS `section_id`,`t`.`code` AS `term_code`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`s`.`section_code` AS `section_code`,`s`.`capacity` AS `capacity`,`fn_section_current_enrollment`(`s`.`id`) AS `current_enrolled`,`s`.`status` AS `status`,`v`.`schedule_str` AS `schedule_str` from ((((`class_section` `s` join `user_account` `p` on((`p`.`id` = `s`.`professor_id`))) join `course` `c` on((`c`.`id` = `s`.`course_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) left join `v_section_schedule_compact` `v` on((`v`.`section_id` = `s`.`id`))) where (`s`.`deleted_at` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_section_gradebook`
--

/*!50001 DROP VIEW IF EXISTS `v_section_gradebook`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_section_gradebook` AS select `s`.`id` AS `section_id`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`t`.`code` AS `term_code`,`u`.`id` AS `student_id`,`u`.`full_name` AS `student_name`,`fg`.`points` AS `points_45`,`fg`.`letter_grade` AS `letter_grade`,`fg`.`calculated_at` AS `calculated_at` from (((((`class_section` `s` join `course` `c` on((`c`.`id` = `s`.`course_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) join `enrollment` `e` on(((`e`.`class_section_id` = `s`.`id`) and (`e`.`status` = 'ENROLLED')))) join `user_account` `u` on((`u`.`id` = `e`.`student_id`))) left join `final_grade` `fg` on(((`fg`.`class_section_id` = `s`.`id`) and (`fg`.`student_id` = `u`.`id`)))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_section_load`
--

/*!50001 DROP VIEW IF EXISTS `v_section_load`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_section_load` AS select `s`.`id` AS `section_id`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`t`.`code` AS `term_code`,`s`.`section_code` AS `section_code`,`s`.`capacity` AS `capacity`,`fn_section_current_enrollment`(`s`.`id`) AS `current_enrolled` from ((`class_section` `s` join `course` `c` on((`c`.`id` = `s`.`course_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_section_points_45`
--

/*!50001 DROP VIEW IF EXISTS `v_section_points_45`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_section_points_45` AS select `v`.`class_section_id` AS `class_section_id`,`v`.`student_id` AS `student_id`,`fn_round2`(((`v`.`weighted_pct` / 100.00) * 4.5)) AS `points_45` from `v_section_weighted_points` `v` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_section_schedule`
--

/*!50001 DROP VIEW IF EXISTS `v_section_schedule`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_section_schedule` AS select `s`.`id` AS `section_id`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`t`.`code` AS `term_code`,`s`.`section_code` AS `section_code`,`s`.`capacity` AS `capacity`,`s`.`status` AS `status`,`m`.`day_of_week` AS `day_of_week`,time_format(`m`.`start_time`,'%H:%i') AS `start_time`,time_format(`m`.`end_time`,'%H:%i') AS `end_time` from (((`class_section` `s` join `course` `c` on((`c`.`id` = `s`.`course_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) left join `class_meeting` `m` on((`m`.`class_section_id` = `s`.`id`))) order by `s`.`id`,`m`.`day_of_week`,`m`.`start_time` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_section_schedule_compact`
--

/*!50001 DROP VIEW IF EXISTS `v_section_schedule_compact`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_section_schedule_compact` AS select `s`.`id` AS `section_id`,group_concat(concat((case `m`.`day_of_week` when 1 then 'Mon' when 2 then 'Tue' when 3 then 'Wed' when 4 then 'Thu' when 5 then 'Fri' when 6 then 'Sat' else 'Sun' end),' ',date_format(`m`.`start_time`,'%H:%i'),'-',date_format(`m`.`end_time`,'%H:%i')) order by `m`.`day_of_week` ASC,`m`.`start_time` ASC separator ', ') AS `schedule_str` from (`class_section` `s` left join `class_meeting` `m` on((`m`.`class_section_id` = `s`.`id`))) group by `s`.`id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_section_weighted_points`
--

/*!50001 DROP VIEW IF EXISTS `v_section_weighted_points`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_section_weighted_points` AS select `gi`.`class_section_id` AS `class_section_id`,`gs`.`student_id` AS `student_id`,`fn_round2`(sum(((`gs`.`score` / nullif(`gi`.`max_points`,0)) * `gi`.`weight_pct`))) AS `weighted_pct` from (`grade_item` `gi` join `grade_score` `gs` on((`gs`.`grade_item_id` = `gi`.`id`))) group by `gi`.`class_section_id`,`gs`.`student_id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_student_enrollments`
--

/*!50001 DROP VIEW IF EXISTS `v_student_enrollments`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_student_enrollments` AS select `e`.`student_id` AS `student_id`,`u`.`full_name` AS `student_name`,`s`.`id` AS `section_id`,`t`.`code` AS `term_code`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`s`.`section_code` AS `section_code`,`e`.`status` AS `enroll_status`,`v`.`schedule_str` AS `schedule_str` from (((((`enrollment` `e` join `user_account` `u` on((`u`.`id` = `e`.`student_id`))) join `class_section` `s` on((`s`.`id` = `e`.`class_section_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) join `course` `c` on((`c`.`id` = `s`.`course_id`))) left join `v_section_schedule_compact` `v` on((`v`.`section_id` = `s`.`id`))) where ((`s`.`deleted_at` is null) and (`e`.`deleted_at` is null)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_student_grades`
--

/*!50001 DROP VIEW IF EXISTS `v_student_grades`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_student_grades` AS select `fg`.`student_id` AS `student_id`,`u`.`full_name` AS `full_name`,`s`.`id` AS `section_id`,`t`.`code` AS `term_code`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`fg`.`points` AS `points_45`,`fg`.`letter_grade` AS `letter_grade`,`fg`.`calculated_at` AS `calculated_at` from ((((`final_grade` `fg` join `user_account` `u` on((`u`.`id` = `fg`.`student_id`))) join `class_section` `s` on((`s`.`id` = `fg`.`class_section_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) join `course` `c` on((`c`.`id` = `s`.`course_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_transcript`
--

/*!50001 DROP VIEW IF EXISTS `v_transcript`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_transcript` AS select `u`.`id` AS `student_id`,`u`.`full_name` AS `student_name`,`t`.`code` AS `term_code`,`c`.`code` AS `course_code`,`c`.`name` AS `course_name`,`fg`.`points` AS `points_45`,`fg`.`letter_grade` AS `letter_grade` from (((((`user_account` `u` join `enrollment` `e` on(((`e`.`student_id` = `u`.`id`) and (`e`.`status` = 'ENROLLED')))) join `class_section` `s` on((`s`.`id` = `e`.`class_section_id`))) join `term` `t` on((`t`.`id` = `s`.`term_id`))) join `course` `c` on((`c`.`id` = `s`.`course_id`))) left join `final_grade` `fg` on(((`fg`.`class_section_id` = `s`.`id`) and (`fg`.`student_id` = `u`.`id`)))) order by `u`.`id`,`t`.`code`,`c`.`code` */;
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

-- Dump completed on 2025-09-17 16:59:13
