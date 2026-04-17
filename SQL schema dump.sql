-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: university
-- ------------------------------------------------------
-- Server version	9.1.0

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
-- Table structure for table `assessment_types`
--

DROP TABLE IF EXISTS `assessment_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment_types` (
  `Assessment_Type_ID` int NOT NULL,
  `Assessment_Type_Text` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Assessment_Type_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_types`
--

LOCK TABLES `assessment_types` WRITE;
/*!40000 ALTER TABLE `assessment_types` DISABLE KEYS */;
INSERT INTO `assessment_types` VALUES (1,'Attendance'),(2,'Mid-Term Exam'),(3,'Final Exam'),(4,'Project'),(5,'Assignment');
/*!40000 ALTER TABLE `assessment_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_assessments`
--

DROP TABLE IF EXISTS `course_assessments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_assessments` (
  `CA_ID` int NOT NULL AUTO_INCREMENT,
  `Course_ID` int DEFAULT NULL,
  `Assessment_Type_ID` int DEFAULT NULL,
  `Weight` int DEFAULT NULL,
  `user_ID` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`CA_ID`),
  KEY `fk_CourseAssessment_course_idx` (`Course_ID`),
  KEY `fk_CourseAssessment_AssessmentType_idx` (`Assessment_Type_ID`),
  KEY `fk_assessments_created_by` (`created_by`),
  CONSTRAINT `fk_assessments_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_CourseAssessment_AssessmentType` FOREIGN KEY (`Assessment_Type_ID`) REFERENCES `assessment_types` (`Assessment_Type_ID`),
  CONSTRAINT `fk_CourseAssessment_course` FOREIGN KEY (`Course_ID`) REFERENCES `courses` (`Course_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_assessments`
--

LOCK TABLES `course_assessments` WRITE;
/*!40000 ALTER TABLE `course_assessments` DISABLE KEYS */;
INSERT INTO `course_assessments` VALUES (1,100,1,10,2,NULL,'2025-06-14 00:46:19');
/*!40000 ALTER TABLE `course_assessments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_prerequisites`
--

DROP TABLE IF EXISTS `course_prerequisites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_prerequisites` (
  `prerequisite_id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `course_id` int NOT NULL,
  `required_course_id` int NOT NULL,
  `prerequisite_comment` varchar(256) DEFAULT NULL,
  `is_alternative` tinyint(1) DEFAULT '0',
  `is_corequisite` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`prerequisite_id`),
  UNIQUE KEY `course_id` (`course_id`,`required_course_id`),
  KEY `idx_prereq_group` (`group_id`),
  KEY `idx_prereq_course` (`course_id`),
  KEY `idx_prereq_required` (`required_course_id`),
  CONSTRAINT `fk_cp_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`Course_ID`),
  CONSTRAINT `fk_cp_required` FOREIGN KEY (`required_course_id`) REFERENCES `courses` (`Course_ID`),
  CONSTRAINT `fk_prereq_group` FOREIGN KEY (`group_id`) REFERENCES `prerequisite_groups` (`group_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_prerequisites`
--

LOCK TABLES `course_prerequisites` WRITE;
/*!40000 ALTER TABLE `course_prerequisites` DISABLE KEYS */;
INSERT INTO `course_prerequisites` VALUES (1,2,101,100,'or English Placement Test',0,0),(2,3,102,101,NULL,0,0),(3,4,104,103,NULL,0,0),(4,5,105,104,NULL,0,0),(5,6,106,105,NULL,0,0),(6,7,108,106,NULL,0,0),(7,8,109,106,NULL,0,0),(8,9,110,106,NULL,0,0),(9,10,111,103,NULL,0,0),(10,11,115,113,NULL,0,0),(11,12,117,115,'and MAT170',0,0),(12,13,118,119,NULL,0,0),(13,14,120,118,NULL,0,0),(14,16,122,115,NULL,0,0),(15,15,121,115,NULL,0,0),(16,17,123,115,NULL,0,0),(17,18,124,117,NULL,0,0),(18,19,125,120,NULL,0,0),(19,20,126,117,NULL,0,0),(20,21,127,117,NULL,0,0),(21,22,128,125,NULL,0,0),(22,23,129,117,NULL,0,0),(23,24,130,122,NULL,0,0),(24,25,131,117,NULL,0,0),(25,26,132,117,NULL,0,0),(26,27,133,125,NULL,0,0),(27,28,134,130,NULL,0,0),(28,29,135,132,NULL,0,0),(29,30,136,117,NULL,0,0),(30,31,138,117,NULL,0,0),(31,32,139,117,NULL,0,0),(32,33,140,132,NULL,0,0),(33,34,141,117,NULL,0,0),(34,35,142,132,NULL,0,0),(35,36,144,117,NULL,0,0),(36,37,146,127,NULL,0,0),(37,38,147,125,NULL,0,0),(38,39,148,147,NULL,0,0),(39,40,149,129,NULL,0,0),(40,42,155,151,'CSC620 as well. CSC625 Co-requisite',0,0),(41,41,154,151,NULL,0,0),(42,43,156,154,NULL,0,0),(43,44,157,156,NULL,0,0),(44,45,158,151,NULL,0,0),(45,46,159,154,NULL,0,0),(46,47,160,154,NULL,0,0),(47,48,161,156,NULL,0,0),(48,49,169,100,NULL,0,0),(49,50,180,118,NULL,0,0),(50,51,181,179,'as well as MGT100, CIS210, BUS100',0,0),(51,52,182,181,NULL,0,0),(52,53,183,182,NULL,0,0),(53,54,184,121,NULL,0,0),(54,55,185,181,NULL,0,0),(55,56,187,170,'and BUS400',0,0),(56,57,188,140,NULL,0,0),(57,58,189,127,NULL,0,0),(58,59,191,190,NULL,0,0),(59,60,192,105,'and PHY110',0,0),(60,61,193,192,NULL,0,0),(61,62,194,192,NULL,0,0),(62,63,195,118,NULL,0,0),(63,64,196,120,NULL,0,0),(64,65,197,120,NULL,0,0),(65,66,198,195,'and  CSE300',0,0),(66,67,199,125,NULL,0,0),(67,68,201,147,NULL,0,0),(68,69,203,194,NULL,0,0),(69,70,204,126,NULL,0,0),(70,1,100,99,'or English Placement Test',0,0),(71,71,206,118,NULL,0,0),(72,72,207,191,NULL,0,0),(73,73,208,105,'and MAT160',0,0),(74,74,209,192,NULL,0,0),(75,75,210,194,NULL,0,0),(76,76,211,193,'and ECE320',0,0),(77,77,212,210,NULL,0,0),(78,78,213,194,NULL,0,0),(79,79,214,209,NULL,0,0),(80,80,215,209,NULL,0,0),(81,81,218,207,NULL,0,0),(82,82,219,209,NULL,0,0),(83,83,220,219,NULL,0,0),(84,84,221,107,'and CSC300',0,0),(85,85,222,209,NULL,0,0),(86,86,223,209,NULL,0,0),(87,87,224,209,'and ECE465',0,0);
/*!40000 ALTER TABLE `course_prerequisites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_types`
--

DROP TABLE IF EXISTS `course_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_types` (
  `Course_Type_ID` int NOT NULL,
  `Course_Type_Text` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`Course_Type_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_types`
--

LOCK TABLES `course_types` WRITE;
/*!40000 ALTER TABLE `course_types` DISABLE KEYS */;
INSERT INTO `course_types` VALUES (100,'Compulsory'),(101,'Elective'),(102,'Laboratory'),(103,'Examination'),(104,'Thesis Proposal'),(105,'PhD Project'),(106,'Dissertation'),(107,'Compulsory or Elective');
/*!40000 ALTER TABLE `course_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `Course_ID` int NOT NULL AUTO_INCREMENT,
  `Course_Title` varchar(256) DEFAULT NULL,
  `Course_Code` varchar(256) DEFAULT NULL,
  `Course_Objective` varchar(1000) DEFAULT NULL,
  `Course_Description` varchar(1000) DEFAULT NULL,
  `instructorID` int DEFAULT NULL,
  `ects` int DEFAULT NULL,
  `Weekly_Hours` int DEFAULT NULL,
  `lab_hours` int DEFAULT NULL,
  `Course_Type_ID` int DEFAULT NULL,
  PRIMARY KEY (`Course_ID`),
  KEY `fk_courses_instructors_idx` (`instructorID`),
  CONSTRAINT `fk_courses_instructor` FOREIGN KEY (`instructorID`) REFERENCES `instructors` (`instructorID`)
) ENGINE=InnoDB AUTO_INCREMENT=229 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (99,NULL,'ENL101',NULL,NULL,100,6,3,NULL,100),(100,'Upper Intermediate English','ENL102','',NULL,100,6,3,NULL,100),(101,'Introduction in Expository Writing','ENL103',NULL,NULL,100,6,3,NULL,100),(102,'Writing for Computer Science & Engineering','CSE215',NULL,NULL,100,6,3,NULL,100),(103,'Discrete Structures','MAT170',NULL,NULL,100,6,3,NULL,100),(104,'Mathematical Foundations for Science and Engineering','MAT140',NULL,NULL,100,6,3,NULL,100),(105,'Calculus I','MAT150',NULL,NULL,100,6,3,NULL,100),(106,'Calculus II','MAT200',NULL,NULL,100,6,3,NULL,100),(107,'Linear Algebra','MAT160',NULL,NULL,100,6,3,NULL,100),(108,'Probability and Statistics','MAT225',NULL,NULL,100,6,3,NULL,100),(109,'Differential Equations','MAT210',NULL,NULL,100,6,3,NULL,101),(110,'Multivariable calculus','MAT203',NULL,NULL,100,6,3,NULL,101),(111,'Introduction to Cryptography','MAT212',NULL,NULL,100,6,3,NULL,101),(112,'Introduction to Computer Science via Robotics ','CSE105',NULL,NULL,100,6,3,NULL,100),(113,'Programming Principles I – Robotics Lab','CSE100',NULL,NULL,100,6,3,NULL,100),(114,'Programming Lab Using Robotics','CSE110',NULL,NULL,100,6,0,3,100),(115,'Programming Principles II - Robotics Lab','CSE120',NULL,NULL,100,6,3,NULL,100),(116,'Computer Networking and Web Technologies','CSE125',NULL,NULL,100,6,3,NULL,100),(117,'Data Structures and Algorithms','CSE200',NULL,NULL,100,6,3,NULL,100),(118,'Digital Systems I','ECE200',NULL,NULL,100,6,3,NULL,100),(119,'Problem-Solving Fundamentals & Measurements','ECE105',NULL,NULL,100,6,3,NULL,100),(120,'Computer Organization & Architecture','ECE210',NULL,NULL,100,6,3,NULL,100),(121,'Web Programming ','CSE213','',NULL,100,6,3,NULL,100),(122,'Systems Analysis and design','CSE230',NULL,NULL,100,6,3,NULL,100),(123,'Introduction to Robotics ','CSE225',NULL,NULL,100,6,3,NULL,100),(124,'Programming Languages','CSE235',NULL,NULL,100,6,3,NULL,100),(125,'Data Communications and Computer Network','CSE300',NULL,NULL,100,6,3,NULL,100),(126,'Systems Programming','CSE305',NULL,NULL,100,6,3,NULL,100),(127,'Database Management Systems','CSE310',NULL,NULL,100,6,3,NULL,100),(128,'Fundamentals of Distributed Systems with Cloud Computing','CSE315',NULL,NULL,100,6,3,NULL,100),(129,'Operating Systems','CSE320',NULL,NULL,100,6,3,NULL,100),(130,'Software Engineering I','CSE325',NULL,NULL,100,6,3,NULL,100),(131,'Artificial Intelligence','CSE330',NULL,NULL,100,6,3,NULL,100),(132,'Thoery of Computation','CSE400',NULL,NULL,100,6,3,NULL,100),(133,'Information Security','CSE405',NULL,NULL,100,6,3,NULL,100),(134,'Software Engineering II','CSE410',NULL,NULL,100,6,3,NULL,100),(135,'Algorithms','CSE415',NULL,NULL,100,6,3,NULL,100),(136,'Compiler Design','CSE420',NULL,NULL,100,6,3,NULL,100),(137,'Senior Project','CSE450',NULL,NULL,100,12,0,NULL,100),(138,'Smart Phone Programming','CSE335',NULL,NULL,100,6,3,NULL,100),(139,'Human Computer Interaction','CSE340',NULL,NULL,100,6,3,NULL,100),(140,'E-Commerce and the Internet','CSE350',NULL,NULL,100,6,3,NULL,100),(141,'Video Game Design','CSE360',NULL,NULL,100,6,3,NULL,101),(142,'Graph Theory and Applications in Networks','CSE414',NULL,NULL,100,6,3,NULL,101),(143,'Internship Project','CSE418',NULL,NULL,100,6,0,NULL,101),(144,'Cybercrime concepts and Legal considerations','CSE425',NULL,NULL,100,6,3,NULL,101),(145,'Contemporary Topics','CSE440',NULL,NULL,100,6,3,NULL,101),(146,'Data Mining and Web Mining','CIS405',NULL,NULL,100,6,3,NULL,100),(147,'Network fundamentals','ECE361',NULL,NULL,100,6,3,NULL,101),(148,'Routing Protocols and Concepts','ECE362',NULL,NULL,100,6,3,NULL,101),(149,'Parallel Computing ','ECE430',NULL,NULL,100,6,3,NULL,101),(150,'Introduction to Programming and Object Orientation','CSC600',NULL,NULL,100,10,3,NULL,100),(151,'Structures and Algorithms ','CSC615',NULL,NULL,100,10,3,NULL,100),(152,'Computer Architecture & Hardware','CSC620',NULL,NULL,100,10,3,NULL,100),(153,'Operating Systems','CSC625',NULL,NULL,100,10,3,NULL,100),(154,'Databases and Information Management Systems','CSC635',NULL,NULL,100,10,3,NULL,100),(155,'Computer Networks & the Internet','CSC645',NULL,NULL,100,10,3,NULL,100),(156,'Software Engineering','CSC650',NULL,NULL,100,10,3,NULL,100),(157,'Web Technologies and Development','CSC660',NULL,NULL,100,10,3,NULL,101),(158,'Algorithms and Complexity','CSC662',NULL,NULL,100,10,3,NULL,101),(159,'Data Mining and Machine Learning','CSC664',NULL,NULL,100,10,3,NULL,101),(160,'Human Computer Interaction ','CSC668',NULL,NULL,100,10,3,NULL,101),(161,'Research Project','CSC695',NULL,NULL,100,20,0,NULL,101),(162,'Research Methods in Computer Science','CSC700',NULL,NULL,100,10,3,NULL,100),(163,'Computer Science Topics Research Seminar','CSC710',NULL,NULL,100,10,3,NULL,100),(164,'Special Topics in Computer Science','CSC720',NULL,NULL,100,10,3,NULL,100),(165,'Comprehensive Qualifying Examination','N/A',NULL,NULL,100,10,0,NULL,103),(166,'Preparation and Submission of a Thesis - Dissertation Proposal','N/A',NULL,NULL,100,20,0,NULL,104),(167,'Ph.D. Project','N/A',NULL,NULL,100,90,0,NULL,105),(168,'Ph.D. Thesis - Dissertation','N/A',NULL,NULL,100,30,0,NULL,106),(169,'Public Speaking and Human Communication','COM215',NULL,NULL,100,6,3,NULL,107),(170,'Business Statistcs','AEF105',NULL,NULL,100,6,3,NULL,100),(171,'	Numerical Applications and Methods for Business','BUS210',NULL,NULL,100,6,3,NULL,100),(172,'Introduction to Business','BUS100',NULL,NULL,100,6,3,NULL,100),(173,'Introduction to Marketing','MAR100',NULL,NULL,100,6,3,NULL,100),(174,'Principles of Management','MGT100',NULL,NULL,100,6,3,NULL,100),(175,'Introduction to Financial Accounting','AEF110',NULL,NULL,100,6,3,NULL,100),(176,'Operations Management','CIS210',NULL,NULL,100,6,3,NULL,100),(177,'Innovation and Entrepreneurship','BUS220',NULL,NULL,100,6,3,NULL,100),(178,'Strategic Management','BUS400',NULL,NULL,100,6,3,NULL,100),(179,'Fundamentals of Information Systems','CIS100',NULL,NULL,100,6,3,NULL,100),(180,'Networks and Information Security','CIS205',NULL,NULL,100,6,3,NULL,100),(181,'Enterprise Architecture','CIS300',NULL,NULL,100,6,3,NULL,100),(182,'Information Systems Project Management','CIS400',NULL,NULL,100,6,3,3,100),(183,'Information Systems Strategy and Management','CIS410',NULL,NULL,100,6,3,NULL,100),(184,'Search Engine Optimization and Internet Marketing','CIS200',NULL,NULL,100,6,3,NULL,100),(185,'Knowledge Management','CIS305',NULL,NULL,100,6,3,NULL,100),(186,'Senior Project','CIS430',NULL,NULL,100,12,NULL,NULL,100),(187,'Decision Science','CIS415',NULL,NULL,100,6,3,NULL,100),(188,'E-Commerce Marketing Strategy','CIS420',NULL,NULL,100,6,3,NULL,100),(189,'Visual Programming','CIS310',NULL,NULL,100,6,3,NULL,100),(190,'Physics I','PHY100',NULL,NULL,100,6,3,NULL,100),(191,'Physics II','PHY110',NULL,NULL,100,6,3,NULL,100),(192,'Circuits And Electronics I','ECE205',NULL,NULL,100,6,3,NULL,100),(193,'Circuits and Electronics II & Laboratory ','ECE220',NULL,NULL,100,12,3,3,100),(194,'Signals and Systems Theory ','ECE230',NULL,NULL,100,6,3,NULL,100),(195,'Digital Systems II & Laboratory ','ECE300',NULL,NULL,100,12,3,3,100),(196,'Advanced Computer Organization and Architecture','ECE305',NULL,NULL,100,6,3,NULL,100),(197,'Embedded Systems & Laboratory','ECE310',NULL,NULL,100,12,3,3,100),(198,'Computer Engineering Design','ECE400',NULL,NULL,100,6,3,NULL,100),(199,'Wireless & Mobile Networks','ECE405',NULL,NULL,100,6,3,NULL,100),(200,'Senior Design Project','ECE495',NULL,NULL,100,12,NULL,NULL,100),(201,'Routing & Switching','ECE368',NULL,NULL,100,6,3,NULL,101),(202,'Internship Project','ECE418',NULL,NULL,100,6,NULL,NULL,101),(203,'Digital Signal Processing','ECE425',NULL,NULL,100,6,3,NULL,101),(204,'Parallel & Distributed Computing','ECE430',NULL,NULL,100,6,3,NULL,101),(205,'Contemporary Topics','ECE450',NULL,NULL,100,6,3,NULL,101),(206,'Computer Organization & Architecture','ECE210',NULL,NULL,100,6,3,NULL,100),(207,'Electric and Magnetic Fields','ECE225',NULL,NULL,100,6,3,NULL,100),(208,'Numerical Analysis','ECE240',NULL,NULL,100,6,3,NULL,100),(209,'Power Engineering','ECE320',NULL,NULL,100,6,3,NULL,100),(210,'Introduction to Communication Systems','ECE325',NULL,NULL,100,6,3,NULL,100),(211,'Power Electronics','ECE340',NULL,NULL,100,6,3,NULL,100),(212,'Electromechanical Energy Conversion','ECE345',NULL,NULL,100,6,3,NULL,100),(213,'Control Systems Theory & Laboratory ','ECE401',NULL,NULL,100,12,3,3,100),(214,'Power Systems Analysis','ECE410',NULL,NULL,100,6,3,NULL,100),(215,'	Electrical Energy: Generation, Transportation and Distribution','ECE480',NULL,NULL,100,6,3,NULL,100),(216,'Senior Design Project','ECE496',NULL,NULL,100,12,NULL,NULL,100),(217,'Internship Project','ECE419',NULL,NULL,100,6,NULL,NULL,101),(218,'Microwave and Optical Transmission','ECE435',NULL,NULL,100,6,3,NULL,101),(219,'Renewable Energy Sources','ECE442',NULL,NULL,100,6,3,NULL,101),(220,'Photovolatic Technologies','ECE445',NULL,NULL,100,6,3,NULL,101),(221,'Contemporary Topics','ECE451',NULL,NULL,100,6,3,NULL,101),(222,'Electrical Integration of Renewable Technologies','ECE455',NULL,NULL,100,6,3,NULL,101),(223,'Wiring Regulations: Explained and Illustrated','ECE465',NULL,NULL,100,6,3,NULL,101),(224,'Wiring Regulations: Design and verification of electrical installations','ECE470',NULL,NULL,100,6,3,NULL,101),(225,'Intermediate English','ENL101','','',100,6,3,0,100),(226,'Business Elective Example','BSI','','',100,6,3,0,101);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `Department_ID` int NOT NULL AUTO_INCREMENT,
  `School_ID` int DEFAULT NULL,
  `Department_Name` varchar(255) DEFAULT NULL,
  `department_head_id` int DEFAULT NULL,
  PRIMARY KEY (`Department_ID`),
  KEY `fk_departments_schools_idx` (`School_ID`),
  KEY `fk_department_head` (`department_head_id`),
  CONSTRAINT `fk_department_head` FOREIGN KEY (`department_head_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_department_school` FOREIGN KEY (`School_ID`) REFERENCES `schools` (`School_ID`),
  CONSTRAINT `fk_departments_schools` FOREIGN KEY (`School_ID`) REFERENCES `schools` (`School_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,1,'Department of computer Science and Engineering',3),(2,2,'Department of Dentistry',3),(3,3,'Department of Examples',4);
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `durations`
--

DROP TABLE IF EXISTS `durations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `durations` (
  `Duration_ID` int NOT NULL,
  `Duration_Text` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Duration_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `durations`
--

LOCK TABLES `durations` WRITE;
/*!40000 ALTER TABLE `durations` DISABLE KEYS */;
INSERT INTO `durations` VALUES (100,'4 Years'),(101,'18 Months'),(102,'3 years');
/*!40000 ALTER TABLE `durations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `elective_choice_types`
--

DROP TABLE IF EXISTS `elective_choice_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elective_choice_types` (
  `Choice_Type_ID` int NOT NULL AUTO_INCREMENT,
  `Choice_Description` varchar(100) NOT NULL,
  `Number_To_Choose` int NOT NULL,
  `Instructions` text,
  PRIMARY KEY (`Choice_Type_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `elective_choice_types`
--

LOCK TABLES `elective_choice_types` WRITE;
/*!40000 ALTER TABLE `elective_choice_types` DISABLE KEYS */;
INSERT INTO `elective_choice_types` VALUES (1,'Choose 2 from list',2,'Select any 2 courses from this category'),(2,'Choose 3 from list',3,'Select any 3 courses from this category'),(3,'Choose 4 from list',4,'Select any 4 courses from this category'),(4,'Choose 1 from mathematics',1,'Choose one mathematics course'),(5,'Free elective (any)',0,'Choose courses totaling required elective credits'),(6,'Choose 1 course',1,'Select one course from this category'),(7,'Choose 2 courses',2,'Select any 2 courses from this category'),(8,'Choose 3 courses',3,'Select any 3 courses from this category'),(9,'Choose 4 courses',4,'Select any 4 courses from this category'),(10,'Choose 5 courses',5,'Select any 5 courses from this category'),(11,'Mathematics elective (choose 1)',1,'Choose one mathematics course from the list'),(12,'Major electives (choose 4)',4,'Select four major elective courses'),(13,'Free electives',0,'Choose courses totaling required elective credits'),(14,'All courses required',-1,'All courses in this category are mandatory');
/*!40000 ALTER TABLE `elective_choice_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollments` (
  `enrollment_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `course_id` int DEFAULT NULL,
  `enrollment_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `program_id` int DEFAULT NULL,
  PRIMARY KEY (`enrollment_id`),
  KEY `course_id` (`course_id`),
  KEY `fk_enrollments_user` (`user_id`),
  KEY `program_id` (`program_id`),
  CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`Course_ID`),
  CONSTRAINT `enrollments_ibfk_3` FOREIGN KEY (`program_id`) REFERENCES `programs` (`Program_ID`),
  CONSTRAINT `fk_enrollments_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollments`
--

LOCK TABLES `enrollments` WRITE;
/*!40000 ALTER TABLE `enrollments` DISABLE KEYS */;
INSERT INTO `enrollments` VALUES (105,2,163,'2025-06-17 21:25:45',102),(106,2,145,'2025-06-17 21:29:19',100);
/*!40000 ALTER TABLE `enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `id_mapping`
--

DROP TABLE IF EXISTS `id_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `id_mapping` (
  `old_id` int DEFAULT NULL,
  `new_id` int DEFAULT NULL,
  `category_text` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `id_mapping`
--

LOCK TABLES `id_mapping` WRITE;
/*!40000 ALTER TABLE `id_mapping` DISABLE KEYS */;
INSERT INTO `id_mapping` VALUES (100,1,'General Education Requirement'),(101,2,'Mathematics Requirement'),(102,3,'Major Requirement'),(103,4,'Free Elective'),(104,5,'Mathematics Elective'),(105,6,'Major Elective'),(106,7,'Compulsory Courses'),(107,8,'Doctorate Requirement'),(108,9,'Business Core Requirement'),(109,10,'Information Systems Core Requirement'),(110,11,'Computer Science Core Requirement'),(111,12,'Science Requirement'),(112,13,'Mathemetics Requirement'),(1,1,'General Education Requirement'),(2,2,'Mathematics Requirement'),(3,3,'Major Requirement'),(4,4,'Free Elective'),(5,5,'Mathematics Elective'),(6,6,'Major Elective'),(7,7,'Compulsory Courses'),(8,8,'Doctorate Requirement'),(9,9,'Business Core Requirement'),(10,10,'Information Systems Core Requirement'),(11,11,'Computer Science Core Requirement'),(12,12,'Science Requirement'),(13,13,'Mathemetics Requirement'),(16,14,'New Test Category'),(1,1,'General Education Requirement'),(2,2,'Mathematics Requirement'),(3,3,'Major Requirement'),(4,4,'Free Elective'),(5,5,'Mathematics Elective'),(6,6,'Major Elective'),(7,7,'Compulsory Courses'),(8,8,'Doctorate Requirement'),(9,9,'Business Core Requirement'),(10,10,'Information Systems Core Requirement'),(11,11,'Computer Science Core Requirement'),(12,12,'Science Requirement'),(13,13,'Mathemetics Requirement'),(14,15,'New Test Category'),(14,14,'New Test Category'),(16,15,'New Test Category'),(16,14,'New Test Category');
/*!40000 ALTER TABLE `id_mapping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instructor_titles`
--

DROP TABLE IF EXISTS `instructor_titles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instructor_titles` (
  `TitleID` int NOT NULL AUTO_INCREMENT,
  `InstructorTitleText` varchar(256) DEFAULT 'Doctor',
  `InstructorTitleAbbrev` varchar(256) DEFAULT 'Dr.',
  PRIMARY KEY (`TitleID`)
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instructor_titles`
--

LOCK TABLES `instructor_titles` WRITE;
/*!40000 ALTER TABLE `instructor_titles` DISABLE KEYS */;
INSERT INTO `instructor_titles` VALUES (1,'Mister','Mr.'),(100,'TBA','TBA'),(101,'Doctor','Dr.'),(102,'Professor','Prof.'),(103,'Associate Professor','AProf. '),(104,'Misses','Mrs.'),(105,'Misses','Mrs.');
/*!40000 ALTER TABLE `instructor_titles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instructors`
--

DROP TABLE IF EXISTS `instructors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instructors` (
  `instructorID` int NOT NULL AUTO_INCREMENT,
  `TitleID` int DEFAULT '1',
  `instructorName` varchar(256) NOT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`instructorID`),
  UNIQUE KEY `Instructor_Title_ID_UNIQUE` (`TitleID`),
  KEY `fk_instructor_user` (`user_id`),
  CONSTRAINT `fk_instructor_title` FOREIGN KEY (`TitleID`) REFERENCES `instructor_titles` (`TitleID`),
  CONSTRAINT `fk_instructor_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_instructors_instructorTitles` FOREIGN KEY (`TitleID`) REFERENCES `instructor_titles` (`TitleID`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instructors`
--

LOCK TABLES `instructors` WRITE;
/*!40000 ALTER TABLE `instructors` DISABLE KEYS */;
INSERT INTO `instructors` VALUES (1,1,'Teacher',3),(100,100,'TBA',4),(101,102,'Andreas Grondoudis',5),(103,105,'Freida Lincoln',NULL);
/*!40000 ALTER TABLE `instructors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `learning_outcomes`
--

DROP TABLE IF EXISTS `learning_outcomes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `learning_outcomes` (
  `outcome_id` int NOT NULL,
  `outcome_text` varchar(1000) DEFAULT NULL,
  `Course_ID` int DEFAULT NULL,
  PRIMARY KEY (`outcome_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `learning_outcomes`
--

LOCK TABLES `learning_outcomes` WRITE;
/*!40000 ALTER TABLE `learning_outcomes` DISABLE KEYS */;
INSERT INTO `learning_outcomes` VALUES (100,'Apply the steps of the writing process to generate ideas, focus, support, draft, revise and edit one\'s writing',101),(101,'Use a thesis statement, topic sentences and specific support for the',101),(102,'Recognize and use various patterns (rhetorical modes) and to',101),(103,'pply the writing process to the development of a research paper;',101),(104,'Produce an argumentative or persuasive essay with concession,',101),(105,'Evaluate one\'s writing for content, organization, mechanical and',101);
/*!40000 ALTER TABLE `learning_outcomes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `levels`
--

DROP TABLE IF EXISTS `levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `levels` (
  `Level_ID` int NOT NULL,
  `Level_Text` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`Level_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `levels`
--

LOCK TABLES `levels` WRITE;
/*!40000 ALTER TABLE `levels` DISABLE KEYS */;
INSERT INTO `levels` VALUES (100,'Bachelor\'s Degree'),(200,'Master\'s Degree'),(300,'Doctorate Degree');
/*!40000 ALTER TABLE `levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prerequisite_groups`
--

DROP TABLE IF EXISTS `prerequisite_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prerequisite_groups` (
  `group_id` int NOT NULL AUTO_INCREMENT,
  `course_id` int NOT NULL,
  `group_type` enum('ALL','ANY') DEFAULT 'ALL',
  PRIMARY KEY (`group_id`),
  KEY `fk_group_course` (`course_id`),
  CONSTRAINT `fk_group_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`Course_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=342 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prerequisite_groups`
--

LOCK TABLES `prerequisite_groups` WRITE;
/*!40000 ALTER TABLE `prerequisite_groups` DISABLE KEYS */;
INSERT INTO `prerequisite_groups` VALUES (1,100,'ALL'),(2,101,'ALL'),(3,102,'ALL'),(4,104,'ALL'),(5,105,'ALL'),(6,106,'ALL'),(7,108,'ALL'),(8,109,'ALL'),(9,110,'ALL'),(10,111,'ALL'),(11,115,'ALL'),(12,117,'ALL'),(13,118,'ALL'),(14,120,'ALL'),(15,121,'ALL'),(16,122,'ALL'),(17,123,'ALL'),(18,124,'ALL'),(19,125,'ALL'),(20,126,'ALL'),(21,127,'ALL'),(22,128,'ALL'),(23,129,'ALL'),(24,130,'ALL'),(25,131,'ALL'),(26,132,'ALL'),(27,133,'ALL'),(28,134,'ALL'),(29,135,'ALL'),(30,136,'ALL'),(31,138,'ALL'),(32,139,'ALL'),(33,140,'ALL'),(34,141,'ALL'),(35,142,'ALL'),(36,144,'ALL'),(37,146,'ALL'),(38,147,'ALL'),(39,148,'ALL'),(40,149,'ALL'),(41,154,'ALL'),(42,155,'ALL'),(43,156,'ALL'),(44,157,'ALL'),(45,158,'ALL'),(46,159,'ALL'),(47,160,'ALL'),(48,161,'ALL'),(49,169,'ALL'),(50,180,'ALL'),(51,181,'ALL'),(52,182,'ALL'),(53,183,'ALL'),(54,184,'ALL'),(55,185,'ALL'),(56,187,'ALL'),(57,188,'ALL'),(58,189,'ALL'),(59,191,'ALL'),(60,192,'ALL'),(61,193,'ALL'),(62,194,'ALL'),(63,195,'ALL'),(64,196,'ALL'),(65,197,'ALL'),(66,198,'ALL'),(67,199,'ALL'),(68,201,'ALL'),(69,203,'ALL'),(70,204,'ALL'),(71,206,'ALL'),(72,207,'ALL'),(73,208,'ALL'),(74,209,'ALL'),(75,210,'ALL'),(76,211,'ALL'),(77,212,'ALL'),(78,213,'ALL'),(79,214,'ALL'),(80,215,'ALL'),(81,218,'ALL'),(82,219,'ALL'),(83,220,'ALL'),(84,221,'ALL'),(85,222,'ALL'),(86,223,'ALL'),(87,224,'ALL'),(128,100,'ALL'),(129,101,'ALL'),(130,102,'ALL'),(131,104,'ALL'),(132,105,'ALL'),(133,106,'ALL'),(134,108,'ALL'),(135,109,'ALL'),(136,110,'ALL'),(137,111,'ALL'),(138,115,'ALL'),(139,117,'ALL'),(140,118,'ALL'),(141,120,'ALL'),(142,121,'ALL'),(143,122,'ALL'),(144,123,'ALL'),(145,124,'ALL'),(146,125,'ALL'),(147,126,'ALL'),(148,127,'ALL'),(149,128,'ALL'),(150,129,'ALL'),(151,130,'ALL'),(152,131,'ALL'),(153,132,'ALL'),(154,133,'ALL'),(155,134,'ALL'),(156,135,'ALL'),(157,136,'ALL'),(158,138,'ALL'),(159,139,'ALL'),(160,140,'ALL'),(161,141,'ALL'),(162,142,'ALL'),(163,144,'ALL'),(164,146,'ALL'),(165,147,'ALL'),(166,148,'ALL'),(167,149,'ALL'),(168,154,'ALL'),(169,155,'ALL'),(170,156,'ALL'),(171,157,'ALL'),(172,158,'ALL'),(173,159,'ALL'),(174,160,'ALL'),(175,161,'ALL'),(176,169,'ALL'),(177,180,'ALL'),(178,181,'ALL'),(179,182,'ALL'),(180,183,'ALL'),(181,184,'ALL'),(182,185,'ALL'),(183,187,'ALL'),(184,188,'ALL'),(185,189,'ALL'),(186,191,'ALL'),(187,192,'ALL'),(188,193,'ALL'),(189,194,'ALL'),(190,195,'ALL'),(191,196,'ALL'),(192,197,'ALL'),(193,198,'ALL'),(194,199,'ALL'),(195,201,'ALL'),(196,203,'ALL'),(197,204,'ALL'),(198,206,'ALL'),(199,207,'ALL'),(200,208,'ALL'),(201,209,'ALL'),(202,210,'ALL'),(203,211,'ALL'),(204,212,'ALL'),(205,213,'ALL'),(206,214,'ALL'),(207,215,'ALL'),(208,218,'ALL'),(209,219,'ALL'),(210,220,'ALL'),(211,221,'ALL'),(212,222,'ALL'),(213,223,'ALL'),(214,224,'ALL'),(255,100,'ALL'),(256,101,'ALL'),(257,102,'ALL'),(258,104,'ALL'),(259,105,'ALL'),(260,106,'ALL'),(261,108,'ALL'),(262,109,'ALL'),(263,110,'ALL'),(264,111,'ALL'),(265,115,'ALL'),(266,117,'ALL'),(267,118,'ALL'),(268,120,'ALL'),(269,121,'ALL'),(270,122,'ALL'),(271,123,'ALL'),(272,124,'ALL'),(273,125,'ALL'),(274,126,'ALL'),(275,127,'ALL'),(276,128,'ALL'),(277,129,'ALL'),(278,130,'ALL'),(279,131,'ALL'),(280,132,'ALL'),(281,133,'ALL'),(282,134,'ALL'),(283,135,'ALL'),(284,136,'ALL'),(285,138,'ALL'),(286,139,'ALL'),(287,140,'ALL'),(288,141,'ALL'),(289,142,'ALL'),(290,144,'ALL'),(291,146,'ALL'),(292,147,'ALL'),(293,148,'ALL'),(294,149,'ALL'),(295,154,'ALL'),(296,155,'ALL'),(297,156,'ALL'),(298,157,'ALL'),(299,158,'ALL'),(300,159,'ALL'),(301,160,'ALL'),(302,161,'ALL'),(303,169,'ALL'),(304,180,'ALL'),(305,181,'ALL'),(306,182,'ALL'),(307,183,'ALL'),(308,184,'ALL'),(309,185,'ALL'),(310,187,'ALL'),(311,188,'ALL'),(312,189,'ALL'),(313,191,'ALL'),(314,192,'ALL'),(315,193,'ALL'),(316,194,'ALL'),(317,195,'ALL'),(318,196,'ALL'),(319,197,'ALL'),(320,198,'ALL'),(321,199,'ALL'),(322,201,'ALL'),(323,203,'ALL'),(324,204,'ALL'),(325,206,'ALL'),(326,207,'ALL'),(327,208,'ALL'),(328,209,'ALL'),(329,210,'ALL'),(330,211,'ALL'),(331,212,'ALL'),(332,213,'ALL'),(333,214,'ALL'),(334,215,'ALL'),(335,218,'ALL'),(336,219,'ALL'),(337,220,'ALL'),(338,221,'ALL'),(339,222,'ALL'),(340,223,'ALL'),(341,224,'ALL');
/*!40000 ALTER TABLE `prerequisite_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `program_courses`
--

DROP TABLE IF EXISTS `program_courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `program_courses` (
  `Program_Course_ID` int NOT NULL AUTO_INCREMENT,
  `Program_ID` int DEFAULT NULL,
  `Course_ID` int DEFAULT NULL,
  `Requirement_Cat_ID` int DEFAULT NULL,
  `Is_Core` tinyint(1) DEFAULT '0',
  `Semester_Recommended` int DEFAULT NULL,
  `Choice_Type_ID` int DEFAULT NULL,
  PRIMARY KEY (`Program_Course_ID`),
  KEY `fk_new_requirements_courses` (`Course_ID`),
  KEY `fk_new_requirements_programs` (`Program_ID`),
  KEY `fk_new_requirements_categories` (`Requirement_Cat_ID`),
  KEY `Choice_Type_ID` (`Choice_Type_ID`),
  CONSTRAINT `fk_new_requirements_categories` FOREIGN KEY (`Requirement_Cat_ID`) REFERENCES `requirement_categories` (`Requirement_Category_ID`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_new_requirements_courses` FOREIGN KEY (`Course_ID`) REFERENCES `courses` (`Course_ID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_new_requirements_programs` FOREIGN KEY (`Program_ID`) REFERENCES `programs` (`Program_ID`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `program_courses_ibfk_1` FOREIGN KEY (`Choice_Type_ID`) REFERENCES `elective_choice_types` (`Choice_Type_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=290 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `program_courses`
--

LOCK TABLES `program_courses` WRITE;
/*!40000 ALTER TABLE `program_courses` DISABLE KEYS */;
INSERT INTO `program_courses` VALUES (1,106,100,1,1,1,NULL),(100,100,101,1,1,1,NULL),(101,100,102,1,1,1,NULL),(102,100,103,2,0,1,NULL),(103,100,104,2,0,1,NULL),(104,100,105,2,0,1,NULL),(105,100,106,2,0,1,NULL),(106,100,107,2,0,1,NULL),(107,100,109,5,0,1,NULL),(108,100,110,5,0,1,NULL),(109,100,111,5,0,1,NULL),(110,100,112,3,0,1,NULL),(111,100,113,3,0,1,NULL),(112,100,114,3,0,1,NULL),(113,100,116,3,0,1,NULL),(114,100,117,3,0,1,NULL),(115,100,115,3,0,1,NULL),(116,100,118,3,0,1,NULL),(117,100,120,3,0,1,NULL),(118,100,121,3,0,1,NULL),(119,100,122,3,0,1,NULL),(120,100,123,3,0,1,NULL),(121,100,124,3,0,1,NULL),(122,100,125,3,0,1,NULL),(123,100,126,3,0,1,NULL),(124,100,127,3,0,1,NULL),(125,100,128,3,0,1,NULL),(126,100,129,3,0,1,NULL),(127,100,130,3,0,1,NULL),(129,100,131,3,0,1,NULL),(130,100,132,3,0,1,NULL),(131,100,133,3,0,1,NULL),(132,100,134,3,0,1,NULL),(133,100,135,3,0,1,NULL),(134,100,136,3,0,1,NULL),(135,100,137,3,0,1,NULL),(136,100,138,6,0,1,NULL),(137,100,139,6,0,1,NULL),(139,100,140,6,0,1,NULL),(140,100,141,6,0,1,NULL),(141,100,142,6,0,1,NULL),(142,100,143,6,0,1,NULL),(143,100,144,6,0,1,NULL),(144,100,145,6,0,1,NULL),(145,100,146,6,0,1,NULL),(146,100,147,6,0,1,NULL),(147,100,148,6,0,1,NULL),(148,100,149,6,0,1,NULL),(149,101,150,7,0,1,NULL),(150,101,151,7,0,1,NULL),(151,101,152,7,0,1,NULL),(152,101,153,7,0,1,NULL),(153,101,154,7,0,1,NULL),(154,101,155,7,0,1,NULL),(155,101,156,7,0,1,NULL),(156,101,157,2,0,1,NULL),(157,101,158,2,0,1,NULL),(158,101,159,2,0,1,NULL),(159,101,160,2,0,1,NULL),(160,101,161,2,0,1,NULL),(161,102,162,7,0,1,NULL),(162,102,163,7,0,1,NULL),(163,102,164,7,0,1,NULL),(164,102,165,8,0,1,NULL),(165,102,166,8,0,1,NULL),(166,102,167,8,0,1,NULL),(167,102,168,8,0,1,NULL),(168,103,169,1,1,1,NULL),(169,103,102,1,1,1,NULL),(170,103,101,1,1,1,NULL),(171,103,170,1,1,1,NULL),(172,103,172,9,0,1,NULL),(173,103,173,9,0,1,NULL),(174,103,174,9,0,1,NULL),(175,103,175,9,0,1,NULL),(176,103,176,9,0,1,NULL),(177,103,177,9,0,1,NULL),(178,103,178,9,0,1,NULL),(179,103,179,10,0,1,NULL),(180,103,180,10,0,1,NULL),(181,103,181,10,0,1,NULL),(182,103,182,10,0,1,NULL),(183,103,183,10,0,1,NULL),(184,103,122,10,0,1,NULL),(185,103,127,10,0,1,NULL),(186,103,113,11,0,1,NULL),(187,103,114,11,0,1,NULL),(188,103,115,11,0,1,NULL),(189,103,117,11,0,1,NULL),(190,103,116,11,0,1,NULL),(191,103,121,11,0,1,NULL),(192,103,184,11,0,1,NULL),(193,103,138,11,0,1,NULL),(194,103,140,11,0,1,NULL),(195,103,146,11,0,1,NULL),(196,103,144,11,0,1,NULL),(197,103,185,11,0,1,NULL),(198,103,186,11,0,1,NULL),(199,103,139,11,0,1,NULL),(200,103,187,11,0,1,NULL),(201,103,188,11,0,1,NULL),(202,103,189,11,0,1,NULL),(203,104,101,1,1,1,NULL),(204,104,102,1,1,1,NULL),(205,104,190,12,0,1,NULL),(206,104,191,12,0,1,NULL),(207,104,104,13,0,1,NULL),(208,104,105,13,0,1,NULL),(209,104,107,13,0,1,NULL),(210,104,103,13,0,1,NULL),(211,104,106,13,0,1,NULL),(212,104,109,13,0,1,NULL),(213,104,108,13,0,1,NULL),(214,104,113,3,0,1,NULL),(215,104,115,3,0,1,NULL),(216,104,117,3,0,1,NULL),(217,104,119,3,0,1,NULL),(218,104,118,3,0,1,NULL),(219,104,192,3,0,1,NULL),(220,104,120,3,0,1,NULL),(221,104,193,3,0,1,NULL),(222,104,194,3,0,1,NULL),(223,104,125,3,0,1,NULL),(224,104,129,3,0,1,NULL),(225,104,133,3,0,1,NULL),(226,104,195,3,0,1,NULL),(227,104,196,3,0,1,NULL),(228,104,197,3,0,1,NULL),(229,104,198,3,0,1,NULL),(230,104,199,3,0,1,NULL),(231,104,200,3,0,1,NULL),(232,104,122,6,0,1,3),(233,104,128,6,0,1,3),(234,104,131,6,0,1,3),(235,104,147,6,0,1,3),(236,104,201,6,0,1,3),(237,104,202,6,0,1,3),(238,104,203,6,0,1,3),(239,104,204,6,0,1,3),(240,104,205,6,0,1,3),(241,105,100,1,1,1,NULL),(242,105,190,12,0,1,NULL),(243,105,191,12,0,1,NULL),(244,105,104,13,0,1,NULL),(245,105,105,13,0,1,NULL),(246,105,107,13,0,1,NULL),(247,105,106,13,0,1,NULL),(248,105,109,13,0,1,NULL),(249,105,108,13,0,1,NULL),(250,105,113,3,0,1,NULL),(251,105,125,3,0,1,NULL),(252,105,119,3,0,1,NULL),(253,105,118,3,0,1,NULL),(254,105,192,3,0,1,NULL),(255,105,206,3,0,1,NULL),(256,105,193,3,0,1,NULL),(257,105,207,3,0,1,NULL),(258,105,194,3,0,1,NULL),(259,105,208,3,0,1,NULL),(260,105,195,3,0,1,NULL),(261,105,197,3,0,1,NULL),(262,105,209,3,0,1,NULL),(263,105,210,3,0,1,NULL),(264,105,211,3,0,1,NULL),(265,105,212,3,0,1,NULL),(266,105,213,3,0,1,NULL),(267,105,214,3,0,1,NULL),(268,105,215,3,0,1,NULL),(269,105,196,6,0,1,NULL),(270,105,147,6,0,1,NULL),(271,105,201,6,0,1,NULL),(272,105,199,6,0,1,NULL),(273,105,217,6,0,1,NULL),(274,105,203,6,0,1,NULL),(275,105,218,6,0,1,NULL),(276,105,219,6,0,1,NULL),(277,105,220,6,0,1,NULL),(278,105,221,6,0,1,NULL),(279,105,222,6,0,1,NULL),(280,105,223,6,0,1,NULL),(281,105,224,6,0,1,NULL),(283,106,172,7,1,1,NULL),(284,106,181,7,1,1,NULL),(285,106,142,11,1,1,NULL),(287,107,99,10,1,1,NULL),(288,107,110,5,1,1,NULL),(289,107,226,17,1,1,NULL);
/*!40000 ALTER TABLE `program_courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `program_courses_backup`
--

DROP TABLE IF EXISTS `program_courses_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `program_courses_backup` (
  `Program_Course_ID` int NOT NULL DEFAULT '0',
  `Program_ID` int DEFAULT NULL,
  `Course_ID` int DEFAULT NULL,
  `Requirement_Cat_ID` int DEFAULT NULL,
  `Is_Core` tinyint(1) DEFAULT '0',
  `Semester_Recommended` int DEFAULT NULL,
  `Choice_Type_ID` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `program_courses_backup`
--

LOCK TABLES `program_courses_backup` WRITE;
/*!40000 ALTER TABLE `program_courses_backup` DISABLE KEYS */;
INSERT INTO `program_courses_backup` VALUES (1,106,100,100,1,1,NULL),(100,100,101,100,1,1,NULL),(101,100,102,100,1,1,NULL),(102,100,103,101,0,1,NULL),(103,100,104,101,0,1,NULL),(104,100,105,101,0,1,NULL),(105,100,106,101,0,1,NULL),(106,100,107,101,0,1,NULL),(107,100,109,104,0,1,NULL),(108,100,110,104,0,1,NULL),(109,100,111,104,0,1,NULL),(110,100,112,102,0,1,NULL),(111,100,113,102,0,1,NULL),(112,100,114,102,0,1,NULL),(113,100,116,102,0,1,NULL),(114,100,117,102,0,1,NULL),(115,100,115,102,0,1,NULL),(116,100,118,102,0,1,NULL),(117,100,120,102,0,1,NULL),(118,100,121,102,0,1,NULL),(119,100,122,102,0,1,NULL),(120,100,123,102,0,1,NULL),(121,100,124,102,0,1,NULL),(122,100,125,102,0,1,NULL),(123,100,126,102,0,1,NULL),(124,100,127,102,0,1,NULL),(125,100,128,102,0,1,NULL),(126,100,129,102,0,1,NULL),(127,100,130,102,0,1,NULL),(129,100,131,102,0,1,NULL),(130,100,132,102,0,1,NULL),(131,100,133,102,0,1,NULL),(132,100,134,102,0,1,NULL),(133,100,135,102,0,1,NULL),(134,100,136,102,0,1,NULL),(135,100,137,102,0,1,NULL),(136,100,138,105,0,1,NULL),(137,100,139,105,0,1,NULL),(139,100,140,105,0,1,NULL),(140,100,141,105,0,1,NULL),(141,100,142,105,0,1,NULL),(142,100,143,105,0,1,NULL),(143,100,144,105,0,1,NULL),(144,100,145,105,0,1,NULL),(145,100,146,105,0,1,NULL),(146,100,147,105,0,1,NULL),(147,100,148,105,0,1,NULL),(148,100,149,105,0,1,NULL),(149,101,150,106,0,1,NULL),(150,101,151,106,0,1,NULL),(151,101,152,106,0,1,NULL),(152,101,153,106,0,1,NULL),(153,101,154,106,0,1,NULL),(154,101,155,106,0,1,NULL),(155,101,156,106,0,1,NULL),(156,101,157,101,0,1,NULL),(157,101,158,101,0,1,NULL),(158,101,159,101,0,1,NULL),(159,101,160,101,0,1,NULL),(160,101,161,101,0,1,NULL),(161,102,162,106,0,1,NULL),(162,102,163,106,0,1,NULL),(163,102,164,106,0,1,NULL),(164,102,165,107,0,1,NULL),(165,102,166,107,0,1,NULL),(166,102,167,107,0,1,NULL),(167,102,168,107,0,1,NULL),(168,103,169,100,1,1,NULL),(169,103,102,100,1,1,NULL),(170,103,101,100,1,1,NULL),(171,103,170,100,1,1,NULL),(172,103,172,108,0,1,NULL),(173,103,173,108,0,1,NULL),(174,103,174,108,0,1,NULL),(175,103,175,108,0,1,NULL),(176,103,176,108,0,1,NULL),(177,103,177,108,0,1,NULL),(178,103,178,108,0,1,NULL),(179,103,179,109,0,1,NULL),(180,103,180,109,0,1,NULL),(181,103,181,109,0,1,NULL),(182,103,182,109,0,1,NULL),(183,103,183,109,0,1,NULL),(184,103,122,109,0,1,NULL),(185,103,127,109,0,1,NULL),(186,103,113,110,0,1,NULL),(187,103,114,110,0,1,NULL),(188,103,115,110,0,1,NULL),(189,103,117,110,0,1,NULL),(190,103,116,110,0,1,NULL),(191,103,121,110,0,1,NULL),(192,103,184,110,0,1,NULL),(193,103,138,110,0,1,NULL),(194,103,140,110,0,1,NULL),(195,103,146,110,0,1,NULL),(196,103,144,110,0,1,NULL),(197,103,185,110,0,1,NULL),(198,103,186,110,0,1,NULL),(199,103,139,110,0,1,NULL),(200,103,187,110,0,1,NULL),(201,103,188,110,0,1,NULL),(202,103,189,110,0,1,NULL),(203,104,101,100,1,1,NULL),(204,104,102,100,1,1,NULL),(205,104,190,111,0,1,NULL),(206,104,191,111,0,1,NULL),(207,104,104,112,0,1,NULL),(208,104,105,112,0,1,NULL),(209,104,107,112,0,1,NULL),(210,104,103,112,0,1,NULL),(211,104,106,112,0,1,NULL),(212,104,109,112,0,1,NULL),(213,104,108,112,0,1,NULL),(214,104,113,102,0,1,NULL),(215,104,115,102,0,1,NULL),(216,104,117,102,0,1,NULL),(217,104,119,102,0,1,NULL),(218,104,118,102,0,1,NULL),(219,104,192,102,0,1,NULL),(220,104,120,102,0,1,NULL),(221,104,193,102,0,1,NULL),(222,104,194,102,0,1,NULL),(223,104,125,102,0,1,NULL),(224,104,129,102,0,1,NULL),(225,104,133,102,0,1,NULL),(226,104,195,102,0,1,NULL),(227,104,196,102,0,1,NULL),(228,104,197,102,0,1,NULL),(229,104,198,102,0,1,NULL),(230,104,199,102,0,1,NULL),(231,104,200,102,0,1,NULL),(232,104,122,105,0,1,3),(233,104,128,105,0,1,3),(234,104,131,105,0,1,3),(235,104,147,105,0,1,3),(236,104,201,105,0,1,3),(237,104,202,105,0,1,3),(238,104,203,105,0,1,3),(239,104,204,105,0,1,3),(240,104,205,105,0,1,3),(241,105,100,100,1,1,NULL),(242,105,190,111,0,1,NULL),(243,105,191,111,0,1,NULL),(244,105,104,112,0,1,NULL),(245,105,105,112,0,1,NULL),(246,105,107,112,0,1,NULL),(247,105,106,112,0,1,NULL),(248,105,109,112,0,1,NULL),(249,105,108,112,0,1,NULL),(250,105,113,102,0,1,NULL),(251,105,125,102,0,1,NULL),(252,105,119,102,0,1,NULL),(253,105,118,102,0,1,NULL),(254,105,192,102,0,1,NULL),(255,105,206,102,0,1,NULL),(256,105,193,102,0,1,NULL),(257,105,207,102,0,1,NULL),(258,105,194,102,0,1,NULL),(259,105,208,102,0,1,NULL),(260,105,195,102,0,1,NULL),(261,105,197,102,0,1,NULL),(262,105,209,102,0,1,NULL),(263,105,210,102,0,1,NULL),(264,105,211,102,0,1,NULL),(265,105,212,102,0,1,NULL),(266,105,213,102,0,1,NULL),(267,105,214,102,0,1,NULL),(268,105,215,102,0,1,NULL),(269,105,196,105,0,1,NULL),(270,105,147,105,0,1,NULL),(271,105,201,105,0,1,NULL),(272,105,199,105,0,1,NULL),(273,105,217,105,0,1,NULL),(274,105,203,105,0,1,NULL),(275,105,218,105,0,1,NULL),(276,105,219,105,0,1,NULL),(277,105,220,105,0,1,NULL),(278,105,221,105,0,1,NULL),(279,105,222,105,0,1,NULL),(280,105,223,105,0,1,NULL),(281,105,224,105,0,1,NULL),(283,106,172,106,1,1,NULL),(284,106,181,106,1,1,NULL),(285,106,142,110,1,1,NULL),(287,107,99,109,1,1,NULL),(288,107,110,104,1,1,NULL);
/*!40000 ALTER TABLE `program_courses_backup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs`
--

DROP TABLE IF EXISTS `programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `programs` (
  `Program_ID` int NOT NULL AUTO_INCREMENT,
  `Department_ID` int DEFAULT NULL,
  `Program_Title` varchar(256) DEFAULT NULL,
  `Level_ID` int DEFAULT NULL,
  `Instructor_ID` int DEFAULT NULL,
  `Duration_ID` int DEFAULT NULL,
  `ects` int DEFAULT NULL,
  `Elective_Credits` int DEFAULT NULL,
  `School_ID` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`Program_ID`),
  KEY `fk_programs_departments_idx` (`Department_ID`),
  KEY `fk_programs_instructors_idx` (`Instructor_ID`),
  KEY `fk_programs_levels_idx` (`Level_ID`),
  KEY `fk_programs_durations_idx` (`Duration_ID`),
  CONSTRAINT `fk_programs_departments` FOREIGN KEY (`Department_ID`) REFERENCES `departments` (`Department_ID`),
  CONSTRAINT `fk_programs_durations` FOREIGN KEY (`Duration_ID`) REFERENCES `durations` (`Duration_ID`),
  CONSTRAINT `fk_programs_levels` FOREIGN KEY (`Level_ID`) REFERENCES `levels` (`Level_ID`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs`
--

LOCK TABLES `programs` WRITE;
/*!40000 ALTER TABLE `programs` DISABLE KEYS */;
INSERT INTO `programs` VALUES (100,1,'Computer Science',100,NULL,100,240,18,1),(101,1,'Computer Science (Masters)',200,NULL,101,90,20,1),(102,1,'Computer Science (Doctorate)',300,NULL,102,180,0,1),(103,1,'Computer Information Systems',100,NULL,100,240,18,1),(104,1,'Computer Engineering',100,NULL,100,240,18,1),(105,1,'Electrical and Electronic Engineering',100,NULL,100,240,6,1),(106,1,'Applied Sports Science',100,100,100,240,NULL,1),(107,3,'Program of Example',100,100,100,240,NULL,3);
/*!40000 ALTER TABLE `programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requirement_categories`
--

DROP TABLE IF EXISTS `requirement_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `requirement_categories` (
  `Requirement_Category_ID` int NOT NULL AUTO_INCREMENT,
  `Requirement_Category_Text` varchar(255) NOT NULL,
  PRIMARY KEY (`Requirement_Category_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requirement_categories`
--

LOCK TABLES `requirement_categories` WRITE;
/*!40000 ALTER TABLE `requirement_categories` DISABLE KEYS */;
INSERT INTO `requirement_categories` VALUES (1,'General Education Requirement'),(2,'Mathematics Requirement'),(3,'Major Requirement'),(4,'Free Elective'),(5,'Mathematics Elective'),(6,'Major Elective'),(7,'Compulsory Courses'),(8,'Doctorate Requirement'),(9,'Business Core Requirement'),(10,'Information Systems Core Requirement'),(11,'Computer Science Core Requirement'),(12,'Science Requirement'),(13,'Mathemetics Requirement'),(14,'New Test Category'),(15,'New Test Category'),(16,'New Test Category'),(17,'Business Elective');
/*!40000 ALTER TABLE `requirement_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schools`
--

DROP TABLE IF EXISTS `schools`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schools` (
  `School_ID` int NOT NULL AUTO_INCREMENT,
  `schoolName` varchar(100) DEFAULT NULL,
  `instructorID` int DEFAULT NULL,
  `School_Description` text,
  PRIMARY KEY (`School_ID`),
  KEY `fk_school_instructor` (`instructorID`),
  CONSTRAINT `fk_school_instructor` FOREIGN KEY (`instructorID`) REFERENCES `instructors` (`instructorID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schools`
--

LOCK TABLES `schools` WRITE;
/*!40000 ALTER TABLE `schools` DISABLE KEYS */;
INSERT INTO `schools` VALUES (1,'School of Sciences',100,''),(2,'School of Dentistry',100,'The School of Dentistry offers a five-year  Dental Surgery DBS degree and postgraduate degrees for further specialization.  Graduates are equipped to directly impact people’s health and the oral health of communities as dental surgeons.'),(3,'School of Example',1,'This is an example for a school that can be added to the database.\nThis is an example of adding information of the database and changing the teacher.');
/*!40000 ALTER TABLE `schools` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_grades`
--

DROP TABLE IF EXISTS `student_grades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_grades` (
  `grade_id` int NOT NULL AUTO_INCREMENT,
  `enrollment_id` int DEFAULT NULL,
  `CA_ID` int DEFAULT NULL,
  `grade` decimal(5,2) DEFAULT NULL,
  `submitted_by` int NOT NULL,
  `submission_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`grade_id`),
  KEY `enrollment_id` (`enrollment_id`),
  KEY `student_grades_ibfk_2` (`CA_ID`),
  KEY `fk_grades_submitted_by` (`submitted_by`),
  CONSTRAINT `fk_grades_submitted_by` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `student_grades_ibfk_1` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`),
  CONSTRAINT `student_grades_ibfk_2` FOREIGN KEY (`CA_ID`) REFERENCES `course_assessments` (`CA_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_grades`
--

LOCK TABLES `student_grades` WRITE;
/*!40000 ALTER TABLE `student_grades` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_grades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `textbook_types`
--

DROP TABLE IF EXISTS `textbook_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `textbook_types` (
  `TextBook_Type_ID` int NOT NULL,
  `Textbook_Type_Text` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`TextBook_Type_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `textbook_types`
--

LOCK TABLES `textbook_types` WRITE;
/*!40000 ALTER TABLE `textbook_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `textbook_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `textbooks`
--

DROP TABLE IF EXISTS `textbooks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `textbooks` (
  `Textbook_ID` int NOT NULL,
  `Course_ID` int DEFAULT NULL,
  `Textbook_Type_ID` int DEFAULT NULL,
  `Textbook_Titles` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`Textbook_ID`),
  KEY `fk_textbooks_courses_idx` (`Course_ID`),
  KEY `fk_textbooks_TextbookTypes_idx` (`Textbook_Type_ID`),
  CONSTRAINT `fk_textbooks_courses` FOREIGN KEY (`Course_ID`) REFERENCES `courses` (`Course_ID`),
  CONSTRAINT `fk_textbooks_TextbookTypes` FOREIGN KEY (`Textbook_Type_ID`) REFERENCES `textbook_types` (`TextBook_Type_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `textbooks`
--

LOCK TABLES `textbooks` WRITE;
/*!40000 ALTER TABLE `textbooks` DISABLE KEYS */;
/*!40000 ALTER TABLE `textbooks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role_assignments`
--

DROP TABLE IF EXISTS `user_role_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role_assignments` (
  `user_id` int NOT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `fk_user_role_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `user_role_assignments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `user_role_assignments_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `user_roles` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role_assignments`
--

LOCK TABLES `user_role_assignments` WRITE;
/*!40000 ALTER TABLE `user_role_assignments` DISABLE KEYS */;
INSERT INTO `user_role_assignments` VALUES (1,1),(6,1),(3,2),(4,2),(5,2),(2,3);
/*!40000 ALTER TABLE `user_role_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES (1,'ADMIN'),(4,'REGISTRAR'),(3,'STUDENT'),(2,'TEACHER');
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL,
  `password_plaintext` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','6992403b78bbe9cc9dacc9a2019ce572:e587b3dddba16e3faed49fa4910f21f84e99f0bd74b89ec5eb9b7081f09f98d9','admin@university.edu',NULL,NULL,'11111111',NULL,'2025-05-20 17:55:38','2025-11-11 17:10:09',NULL),(2,'RyanS','2461c7ef90454158be9c5bce195b8c7d:5049bf96d4f329ad1fcc7cf41df3b37f69ea94f89e98aafc726527d09dc54fca','RyanSantana@university.com','Ryan','Santana',NULL,NULL,'2025-05-20 20:37:55','2025-11-05 05:29:23','password'),(3,'Teacher','087d1f8d7f65ed214cf8f78bb14e4831:bd6abcdeba4c20080aa1d90f7a8beae87cf0b3850f02f7849f5c2a8fd657809e','Teacher@Teach.com','Teacher','Teacherson',NULL,NULL,'2025-06-26 15:23:30',NULL,NULL),(4,'tba','$2a$10$N9qo8uLOickgx2ZMRZoMy.MQRqQDP8YwYQ3MpKZ/3sGd5lJXvJUK.','tba@university.edu','TBA','TBA',NULL,NULL,'2025-06-26 17:22:57',NULL,NULL),(5,'andreasgrondoudis','$2a$10$N9qo8uLOickgx2ZMRZoMy.MQRqQDP8YwYQ3MpKZ/3sGd5lJXvJUK.','andreas.grondoudis@university.edu','Andreas','Grondoudis',NULL,NULL,'2025-06-26 17:22:57',NULL,NULL),(6,'Autumntree','4e92523176412b1985484df1f2fcca20:25b7b54a209cb6773d0b4d6bb1259ef1a69a51075de129de5227ba07dcb363b3','autumntree@example.com','Autumn','Tree',NULL,NULL,'2025-11-05 15:41:39',NULL,'tree');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-19 12:40:28
