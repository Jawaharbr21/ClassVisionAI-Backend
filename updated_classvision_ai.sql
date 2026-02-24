-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Feb 24, 2026 at 11:14 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `classvision_ai`
--

-- --------------------------------------------------------

--
-- Table structure for table `ai_results`
--

CREATE TABLE `ai_results` (
  `id` int(11) NOT NULL,
  `manual_attendance_id` int(11) NOT NULL,
  `detected_count` int(11) NOT NULL,
  `snapshot_path` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ai_results`
--

INSERT INTO `ai_results` (`id`, `manual_attendance_id`, `detected_count`, `snapshot_path`, `created_at`) VALUES
(1, 11, 0, 'storage/cctv_images/1768654042_snapshot.jpg', '2026-01-17 18:17:22'),
(2, 12, 13, 'storage/cctv_images/1768735623_snapshot.jpg', '2026-01-18 16:57:03'),
(3, 13, 25, 'storage/cctv_images/1768736597_snapshot.jpg', '2026-01-18 17:13:17'),
(4, 14, 13, 'storage/cctv_images/1768744769_snapshot.jpg', '2026-01-18 19:29:29'),
(5, 14, 13, 'storage/cctv_images/1768744774_snapshot.jpg', '2026-01-18 19:29:34'),
(6, 14, 10, 'storage/cctv_images/1768744983_snapshot.jpg', '2026-01-18 19:33:03'),
(7, 14, 10, 'storage/cctv_images/1768744986_snapshot.jpg', '2026-01-18 19:33:06'),
(8, 14, 10, 'storage/cctv_images/1768745075_snapshot.jpg', '2026-01-18 19:34:35'),
(9, 14, 13, 'storage/cctv_images/1768745257_snapshot.jpg', '2026-01-18 19:37:37'),
(10, 14, 13, 'storage/cctv_images/1768745259_snapshot.jpg', '2026-01-18 19:37:39'),
(11, 14, 25, 'storage/cctv_images/1768745267_snapshot.jpg', '2026-01-18 19:37:47'),
(12, 16, 25, 'storage/cctv_images/1768809413_snapshot.jpg', '2026-01-19 13:26:53'),
(13, 16, 25, 'storage/cctv_images/1768818106_snapshot.jpg', '2026-01-19 15:51:46'),
(14, 17, 25, 'storage/cctv_images/1768891956_snapshot.jpg', '2026-01-20 12:22:36'),
(15, 17, 25, 'storage/cctv_images/1768906173_snapshot.jpg', '2026-01-20 16:19:33'),
(16, 18, 25, 'storage/cctv_images/1768975217_snapshot.jpg', '2026-01-21 11:30:17'),
(17, 19, 25, 'storage/cctv_images/1768975316_snapshot.jpg', '2026-01-21 11:31:56'),
(18, 19, 13, 'storage/cctv_images/1768975328_snapshot.jpg', '2026-01-21 11:32:08'),
(19, 19, 25, 'storage/cctv_images/1768979877_snapshot.jpg', '2026-01-21 12:47:57'),
(20, 20, 49, 'storage/cctv_images/1769093797_snapshot.jpg', '2026-01-22 20:26:37'),
(21, 20, 25, 'storage/cctv_images/1769093841_snapshot.jpg', '2026-01-22 20:27:21'),
(22, 20, 35, 'storage/cctv_images/1769093883_snapshot.jpg', '2026-01-22 20:28:03'),
(23, 20, 17, 'storage/cctv_images/1769093899_snapshot.jpg', '2026-01-22 20:28:19'),
(24, 20, 17, 'storage/cctv_images/1769093909_snapshot.jpg', '2026-01-22 20:28:29'),
(25, 20, 35, 'storage/cctv_images/1769093920_snapshot.jpg', '2026-01-22 20:28:40'),
(26, 20, 28, 'storage/cctv_images/1769093967_snapshot.jpg', '2026-01-22 20:29:27'),
(27, 20, 28, 'storage/cctv_images/1769093993_snapshot.jpg', '2026-01-22 20:29:53'),
(28, 20, 14, 'storage/cctv_images/1769094006_snapshot.jpg', '2026-01-22 20:30:06'),
(29, 31, 3, 'storage/cctv_images/1769168557_snapshot.jpg', '2026-01-23 17:12:37'),
(30, 31, 24, 'storage/cctv_images/1769168592_snapshot.jpg', '2026-01-23 17:13:12'),
(31, 31, 24, 'storage/cctv_images/1769169137_snapshot.jpg', '2026-01-23 17:22:17'),
(32, 31, 24, 'storage/cctv_images/1769169184_snapshot.jpg', '2026-01-23 17:23:04'),
(33, 31, 44, 'storage/cctv_images/1769169221_snapshot.jpg', '2026-01-23 17:23:41'),
(34, 31, 44, 'storage/cctv_images/1769169253_snapshot.jpg', '2026-01-23 17:24:13'),
(35, 31, 35, 'storage/cctv_images/1769169280_snapshot.jpg', '2026-01-23 17:24:40'),
(36, 31, 30, 'storage/cctv_images/1769169302_snapshot.jpg', '2026-01-23 17:25:02'),
(37, 31, 15, 'storage/cctv_images/1769169339_snapshot.jpg', '2026-01-23 17:25:39'),
(38, 31, 18, 'storage/cctv_images/1769169357_snapshot.jpg', '2026-01-23 17:25:57'),
(39, 31, 18, 'storage/cctv_images/1769169374_snapshot.jpg', '2026-01-23 17:26:14'),
(40, 31, 15, 'storage/cctv_images/1769169387_snapshot.jpg', '2026-01-23 17:26:27'),
(41, 31, 22, 'storage/cctv_images/1769169424_snapshot.jpg', '2026-01-23 17:27:04'),
(42, 31, 22, 'storage/cctv_images/1769169438_snapshot.jpg', '2026-01-23 17:27:18'),
(43, 31, 0, 'storage/cctv_images/1769169473_snapshot.jpg', '2026-01-23 17:27:53'),
(44, 31, 22, 'storage/cctv_images/1769169487_snapshot.jpg', '2026-01-23 17:28:07'),
(45, 31, 0, 'storage/cctv_images/1769169508_snapshot.jpg', '2026-01-23 17:28:28'),
(46, 31, 15, 'storage/cctv_images/1769169535_snapshot.jpg', '2026-01-23 17:28:55'),
(47, 31, 17, 'storage/cctv_images/1769169545_snapshot.jpg', '2026-01-23 17:29:05'),
(48, 31, 24, 'storage/cctv_images/1769169768_snapshot.jpg', '2026-01-23 17:32:48'),
(49, 31, 36, 'storage/cctv_images/1769172041_snapshot.jpg', '2026-01-23 18:10:41'),
(50, 31, 36, 'storage/cctv_images/1769172091_snapshot.jpg', '2026-01-23 18:11:31'),
(51, 31, 36, 'storage/cctv_images/1769172121_snapshot.jpg', '2026-01-23 18:12:01'),
(52, 31, 17, 'storage/cctv_images/1769172133_snapshot.jpg', '2026-01-23 18:12:13'),
(53, 31, 35, 'storage/cctv_images/1769172170_snapshot.jpg', '2026-01-23 18:12:50'),
(54, 31, 16, 'storage/cctv_images/1769172184_snapshot.jpg', '2026-01-23 18:13:04'),
(55, 31, 16, 'storage/cctv_images/1769172207_snapshot.jpg', '2026-01-23 18:13:27'),
(56, 31, 16, 'storage/cctv_images/1769172238_snapshot.jpg', '2026-01-23 18:13:58'),
(57, 31, 35, 'storage/cctv_images/1769172249_snapshot.jpg', '2026-01-23 18:14:09'),
(58, 31, 29, 'storage/cctv_images/1769172287_snapshot.jpg', '2026-01-23 18:14:47'),
(59, 31, 15, 'storage/cctv_images/1769172301_snapshot.jpg', '2026-01-23 18:15:01'),
(60, 31, 29, 'storage/cctv_images/1769172333_snapshot.jpg', '2026-01-23 18:15:33'),
(61, 31, 25, 'storage/cctv_images/1769172386_snapshot.jpg', '2026-01-23 18:16:26'),
(62, 31, 14, 'storage/cctv_images/1769172398_snapshot.jpg', '2026-01-23 18:16:38'),
(63, 31, 25, 'storage/cctv_images/1769172438_snapshot.jpg', '2026-01-23 18:17:18'),
(64, 31, 25, 'storage/cctv_images/1769172479_snapshot.jpg', '2026-01-23 18:17:59'),
(65, 31, 25, 'storage/cctv_images/1769172513_snapshot.jpg', '2026-01-23 18:18:33'),
(66, 32, 36, '../../uploads/snapshots/1769241762_cctv-image.png', '2026-01-24 13:32:42'),
(67, 33, 7, 'storage/cctv_images/1769243130_snapshot.jpg', '2026-01-24 13:55:30'),
(68, 33, 25, 'storage/cctv_images/1769263617_snapshot.jpg', '2026-01-24 19:36:57'),
(69, 33, 32, 'storage/cctv_images/1769263643_snapshot.jpg', '2026-01-24 19:37:23'),
(70, 33, 16, 'storage/cctv_images/1769263675_snapshot.jpg', '2026-01-24 19:37:55'),
(71, 33, 18, 'storage/cctv_images/1769263733_snapshot.jpg', '2026-01-24 19:38:53'),
(72, 35, 32, 'storage/cctv_images/1770113546_snapshot.jpg', '2026-02-03 15:42:26'),
(73, 41, 32, 'storage/cctv_images/1771310965_snapshot.jpg', '2026-02-17 12:19:25'),
(74, 41, 32, 'storage/cctv_images/1771310998_snapshot.jpg', '2026-02-17 12:19:58'),
(75, 41, 32, 'storage/cctv_images/1771311107_snapshot.jpg', '2026-02-17 12:21:47'),
(76, 41, 16, 'storage/cctv_images/1771311128_snapshot.jpg', '2026-02-17 12:22:08'),
(77, 41, 7, 'storage/cctv_images/1771311295_snapshot.jpg', '2026-02-17 12:24:55'),
(78, 41, 7, 'storage/cctv_images/1771311807_snapshot.jpg', '2026-02-17 12:33:27'),
(79, 42, 32, 'storage/cctv_images/1771901089_snapshot.jpg', '2026-02-24 08:14:49'),
(80, 42, 32, 'storage/cctv_images/1771901122_snapshot.jpg', '2026-02-24 08:15:22');

-- --------------------------------------------------------

--
-- Table structure for table `cctv_media`
--

CREATE TABLE `cctv_media` (
  `id` int(11) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `course_code` varchar(20) DEFAULT NULL,
  `media_type` enum('IMAGE','VIDEO') NOT NULL,
  `file_path` text NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cctv_media`
--

INSERT INTO `cctv_media` (`id`, `uploaded_by`, `course_code`, `media_type`, `file_path`, `uploaded_at`) VALUES
(1, 1, 'IT301', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1766245056_cctv-image.png', '2025-12-20 15:37:36'),
(2, 1, 'IT301', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1766245424_cctv-image.png', '2025-12-20 15:43:44'),
(3, 1, 'IT301', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1766245429_cctv-image.png', '2025-12-20 15:43:49'),
(4, 1, 'IT301', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1766245581_cctv-image.png', '2025-12-20 15:46:21'),
(5, 1, 'IT301', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1766246581_cctv-image.png', '2025-12-20 16:03:01'),
(6, 1, 'IT301', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1766246658_cctv-image.png', '2025-12-20 16:04:18'),
(7, 11, 'CSA0421', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1769188342_test.png', '2026-01-23 17:12:22'),
(8, 11, 'CSA0421', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1769188353_test.png', '2026-01-23 17:12:33'),
(9, 11, 'CSA0421', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1769188370_test.png', '2026-01-23 17:12:50'),
(10, 11, 'CSA0421', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1769188672_test.png', '2026-01-23 17:17:52'),
(11, 11, 'CSA0421', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1769188784_test.png', '2026-01-23 17:19:44'),
(12, 11, 'CSA0421', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1769188818_test.png', '2026-01-23 17:20:18'),
(13, 11, 'CSA0421', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1769189233_test.png', '2026-01-23 17:27:13');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `course_code` varchar(20) NOT NULL,
  `course_name` varchar(100) DEFAULT NULL,
  `coordinator_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `course_code`, `course_name`, `coordinator_id`, `created_at`) VALUES
(17, 'ACA0315', 'Farm Machinery and Equipment for Modern Design', NULL, '2026-01-18 06:59:20'),
(18, 'ACA0420', 'Tractor and Automotive Engines for articulated vehicle', NULL, '2026-01-18 06:59:20'),
(19, 'ACA0521', 'Engineering Properties of Agricultural Produce for Agricul', NULL, '2026-01-18 06:59:20'),
(20, 'ACA0905', 'Soil and Water Conservation Engineering for agriculture', NULL, '2026-01-18 06:59:20'),
(21, 'BIA0150', 'Biochemistry in Biotechnology Advances', NULL, '2026-01-18 06:59:20'),
(22, 'BIA0509', 'Genetics with Biomedical Applications', NULL, '2026-01-18 06:59:20'),
(23, 'BIA0816', 'Recombinant DNA Technology for Cloning Vectors', NULL, '2026-01-18 06:59:20'),
(24, 'BIA0903', 'Molecular Modeling and Drug Designing for Novel Protein', NULL, '2026-01-18 06:59:20'),
(25, 'BMA0131', 'Analog and Digital ICs for Bioengineers', NULL, '2026-01-18 06:59:20'),
(26, 'BMA0326', 'Biomedical Instrumentation for Bioengineers', NULL, '2026-01-18 06:59:20'),
(27, 'BTA0533', 'Molecular biology for cDNA library creation', NULL, '2026-01-18 06:59:20'),
(28, 'BTA0717', 'Bioprocess engineering for beginners', NULL, '2026-01-18 06:59:20'),
(29, 'BTA0824', 'Plant Biotechnology for Herbal Research', NULL, '2026-01-18 06:59:20'),
(30, 'BTA0915', 'Genetic Engineering for Recombinant Vaccine Production', NULL, '2026-01-18 06:59:20'),
(31, 'BTA3505', 'Bioinspiration technology for Application of Additive Man', NULL, '2026-01-18 06:59:20'),
(32, 'CEA0277', 'Engineering Mechanics for Structural Elements', NULL, '2026-01-18 06:59:20'),
(33, 'CEA1722', 'Remote Sensing and GIS with Ariel Photogrammentry', NULL, '2026-01-18 06:59:20'),
(34, 'CSA0252', 'C Programming for Embedded Systems', NULL, '2026-01-18 06:59:20'),
(35, 'CSA0382', 'Data Structures for Data Organization', NULL, '2026-01-18 06:59:20'),
(36, 'CSA0426', 'Operating Systems for Multifunction Collaboration Server', NULL, '2026-01-18 06:59:20'),
(37, 'CSA0427', 'Operating Systems for Network Stack Implementation', NULL, '2026-01-18 06:59:20'),
(38, 'CSA0428', 'Operating Systems for File System Management', NULL, '2026-01-18 06:59:20'),
(39, 'CSA0549', 'Database Management System using DataGrip', NULL, '2026-01-18 06:59:20'),
(40, 'CSA0654', 'Design and Analysis of Algorithms for Connected Compon', NULL, '2026-01-18 06:59:20'),
(41, 'CSA0655', 'Design and Analysis of Algorithm for Asymptotic Notation', NULL, '2026-01-18 06:59:20'),
(42, 'CSA0656', 'Design and Analysis of Algorithms for Asymptotic Notatio', NULL, '2026-01-18 06:59:20'),
(43, 'CSA0662', 'Design and Analysis of Algorithms for Approximation Pro', NULL, '2026-01-18 06:59:20'),
(44, 'CSA0730', 'Computer Networks for Network Analysis', NULL, '2026-01-18 06:59:20'),
(45, 'CSA0882', 'Python Programming for Data Analytics', NULL, '2026-01-18 06:59:20'),
(46, 'CSA0883', 'Python Programming for Data Visualization', NULL, '2026-01-18 06:59:20'),
(47, 'CSA0884', 'Python Programming to Analyze Data', NULL, '2026-01-18 06:59:20'),
(48, 'CSA0885', 'Python Programming for Data Analysis', NULL, '2026-01-18 06:59:20'),
(49, 'CSA0886', 'Python Programming for Crafting Web Applications', NULL, '2026-01-18 06:59:20'),
(50, 'CSA0966', 'Programming in Java with AWS', NULL, '2026-01-18 06:59:20'),
(51, 'CSA0967', 'Programming in Java with Cloud Technologies', NULL, '2026-01-18 06:59:20'),
(52, 'CSA0968', 'Programming in Java with Collection Interfaces', NULL, '2026-01-18 06:59:20'),
(53, 'CSA0969', 'Programming in Java for Enterprise Applications', NULL, '2026-01-18 06:59:20'),
(54, 'CSA0970', 'Programming in java for Software Develop', NULL, '2026-01-18 06:59:20'),
(55, 'CSA0978', 'programming in Java for Mobile Application Development', NULL, '2026-01-18 06:59:20'),
(56, 'CSA1158', 'Object Oriented Analysis and Design for Process Implemen', NULL, '2026-01-18 06:59:20'),
(57, 'CSA1159', 'Object Oriented Analysis and Design for Risk Assessment', NULL, '2026-01-18 06:59:20'),
(58, 'CSA1285', 'Computer Architecture for Remote Sensing', NULL, '2026-01-18 06:59:20'),
(59, 'CSA1286', 'Computer Architecture for mobile application', NULL, '2026-01-18 06:59:20'),
(60, 'CSA1287', 'Computer Architecture Concepts and Applications', NULL, '2026-01-18 06:59:20'),
(61, 'CSA1357', 'Theory of Computation with Push Down Automata', NULL, '2026-01-18 06:59:20'),
(62, 'CSA1358', 'Theory of Computation for Post Correspondence problem', NULL, '2026-01-18 06:59:20'),
(63, 'CSA1359', 'Theory of Computation with Closure Properties', NULL, '2026-01-18 06:59:20'),
(64, 'CSA1360', 'Theory of Computation for Computational Logic', NULL, '2026-01-18 06:59:20'),
(65, 'CSA1479', 'Compiler Design for Distributed Quantum Computing', NULL, '2026-01-18 06:59:20'),
(66, 'CSA1480', 'Compiler Design for Code Generation', NULL, '2026-01-18 06:59:20'),
(67, 'CSA1481', 'Compiler Design for Code Optimization', NULL, '2026-01-18 06:59:20'),
(68, 'CSA1482', 'Compiler Design for Code Optimizer', NULL, '2026-01-18 06:59:20'),
(69, 'CSA1483', 'Compiler Design for High-Level Synthesis', NULL, '2026-01-18 06:59:20'),
(70, 'CSA1490', 'Compiler Design for advance source code optimization tec', NULL, '2026-01-18 06:59:20'),
(71, 'CSA1493', 'Compiler Design for Optimization of computer architecture', NULL, '2026-01-18 06:59:20'),
(72, 'CSA1586', 'Cloud Computing and Big Data Analytics for Data Storage', NULL, '2026-01-18 06:59:20'),
(73, 'CSA1587', 'Cloud Computing and Big Data Analytics for PostgreSQL', NULL, '2026-01-18 06:59:20'),
(74, 'CSA1588', 'Cloud Computing and Big Data Analytics in Green Compu', NULL, '2026-01-18 06:59:20'),
(75, 'CSA1589', 'Cloud Computing and Big Data Analytics for IoT Systems', NULL, '2026-01-18 06:59:20'),
(76, 'CSA1590', 'Cloud Computing and Big Data Analytics for Virtual Clust', NULL, '2026-01-18 06:59:20'),
(77, 'CSA1663', 'Data warehousing and Data Mining for Medical Domain S', NULL, '2026-01-18 06:59:20'),
(78, 'CSA1664', 'Data warehousing and Data Mining for Classification and C', NULL, '2026-01-18 06:59:20'),
(79, 'CSA1665', 'Data Warehousing and Data Mining for Blockchain Applic', NULL, '2026-01-18 06:59:20'),
(80, 'CSA1666', 'Data Warehousing and Data Mining for Performance Optim', NULL, '2026-01-18 06:59:20'),
(81, 'CSA1673', 'Data Warehousing and Data Mining for Business Intelligen', NULL, '2026-01-18 06:59:20'),
(82, 'CSA1737', 'Artificial Intelligence for Human-Robotics Interaction', NULL, '2026-01-18 06:59:20'),
(83, 'CSA1738', 'Artificial Intelligence for Personalized Learning', NULL, '2026-01-18 06:59:20'),
(84, 'CSA1739', 'Artificial Intelligence for Metropolis Technologies', NULL, '2026-01-18 06:59:20'),
(85, 'CSA3760', 'Software Testing with Selenium Tool', NULL, '2026-01-18 06:59:20'),
(86, 'CSA4387', 'Internet Programming for Web Applications', NULL, '2026-01-18 06:59:20'),
(87, 'CSA4388', 'Internet Programming for Gaming', NULL, '2026-01-18 06:59:20'),
(88, 'CSA4389', 'Internet Programming for Video Streaming', NULL, '2026-01-18 06:59:20'),
(89, 'CSA4394', 'Internet Programming for New Age Web Developers', NULL, '2026-01-18 06:59:20'),
(90, 'CSA4723', 'Deep Learning for Virtual Assistants', NULL, '2026-01-18 06:59:20'),
(91, 'Course Code', 'Course Name', NULL, '2026-01-18 06:59:20'),
(92, 'CSA5149', 'Cryptography and Network Security for conventional trans', NULL, '2026-01-18 06:59:20'),
(93, 'CSA5150', 'Cryptography and Network Security for Banking Sector', NULL, '2026-01-18 06:59:20'),
(94, 'CSA5151', 'Cryptography and Network Security using Online Transact', NULL, '2026-01-18 06:59:20'),
(95, 'CSA5152', 'Cryptography and Network Security for Sniffing', NULL, '2026-01-18 06:59:20'),
(96, 'CSA5159', 'Cryptography and Network Security for Data Integrity', NULL, '2026-01-18 06:59:20'),
(97, 'DSA0154', 'Object Oriented Programming with C++ in Standard Excep', NULL, '2026-01-18 06:59:20'),
(98, 'DSA0155', 'Object Oriented Programming with C++ for Information H', NULL, '2026-01-18 06:59:20'),
(99, 'DSA0156', 'Object Oriented Programming with C++ Advanced Design', NULL, '2026-01-18 06:59:20'),
(100, 'DSA0166', 'Object Oriented Programming with C++ for Encapsulation', NULL, '2026-01-18 06:59:20'),
(101, 'DSA0313', 'Natural Language Processing for Text Tagging', NULL, '2026-01-18 06:59:20'),
(102, 'DSA0416', 'Fundamentals of Data Science Approaches for Risk Manag', NULL, '2026-01-18 06:59:20'),
(103, 'DSA0512', 'Query Processing for Data Science with Fuzzy Matching', NULL, '2026-01-18 06:59:20'),
(104, 'ECA0104', 'Semiconductor Devices for Chip Design', NULL, '2026-01-18 06:59:20'),
(105, 'ECA0361', 'Signals and Systems for Audio Signal Processing', NULL, '2026-01-18 06:59:20'),
(106, 'ECA0464', 'Analog Circuits for Radio Signal Applications', NULL, '2026-01-18 06:59:20'),
(107, 'ECA0577', 'Engineering Electromagnetics for Wave Transmission Dev', NULL, '2026-01-18 06:59:20'),
(108, 'ECA0669', 'Integrated Ciruits for Medical Applications', NULL, '2026-01-18 06:59:20'),
(109, 'ECA0771', 'Transducers and Sensors for Ultrasonic Sensor Application', NULL, '2026-01-18 06:59:20'),
(110, 'ECA0977', 'Digital Signal processing for Autonomous vehicles', NULL, '2026-01-18 06:59:20'),
(111, 'ECA1040', 'Microprocessors and Microcontrollers for Data Processing', NULL, '2026-01-18 06:59:20'),
(112, 'ECA1378', 'Microwave Engineering for High Frequency Applications.', NULL, '2026-01-18 06:59:20'),
(113, 'ECA1474', 'Embedded Systems for Aerospace Applications', NULL, '2026-01-18 06:59:20'),
(114, 'ECA1547', 'Transmission Lines and Waveguides for Digital Signal Tran', NULL, '2026-01-18 06:59:20'),
(115, 'ECA1833', 'Optoelectronics and Optical Communication for Medical a', NULL, '2026-01-18 06:59:20'),
(116, 'ECA3158', 'Nano electronics for Smart Edge Devices', NULL, '2026-01-18 06:59:20'),
(117, 'ECA3646', 'Digital Image Processing for Industrial Applications', NULL, '2026-01-18 06:59:20'),
(118, 'EEA0117', 'Basic Electrical & Electronics Engineering for Foundation', NULL, '2026-01-18 06:59:20'),
(119, 'EEA0219', 'Electric Circuit Analysis for Engineering Design', NULL, '2026-01-18 06:59:20'),
(120, 'EEA1105', 'Protection and Switch Gear for Electric Applications', NULL, '2026-01-18 06:59:20'),
(121, 'EEA1309', 'Electronic Circuit and Fabrication for Enhanced Design', NULL, '2026-01-18 06:59:20'),
(122, 'ITA0473', 'Statistics with R programming for Record Keeping', NULL, '2026-01-18 06:59:20'),
(123, 'ITA0476', 'Statistics with R Programming For Healthcare Application', NULL, '2026-01-18 06:59:20'),
(124, 'ITA0640', 'Machine Learning for Transition', NULL, '2026-01-18 06:59:20'),
(125, 'MEA0269', 'Engineering Workshop with Product Fabrication', NULL, '2026-01-18 06:59:20'),
(126, 'MEA1234', 'Finite Element Analysis for Dynamic Problems', NULL, '2026-01-18 06:59:20'),
(127, 'MEA1424', 'Industrial Engineering and Management for Plant Layout O', NULL, '2026-01-18 06:59:20'),
(128, 'MEA1514', 'Automation in Manufacturing for Engineering', NULL, '2026-01-18 06:59:20'),
(129, 'MLA0213', 'Fundamentals of Machine Learning for developing Genera', NULL, '2026-01-18 06:59:20'),
(130, 'UBA0123', 'Engineering Mathematics -I and its Applications on Engine', NULL, '2026-01-18 06:59:20'),
(131, 'UBA0223', 'Applications of Mathematics in Science and Engineering', NULL, '2026-01-18 06:59:20'),
(132, 'UBA0425', 'Discrete Mathematics and its Impact on Data Science', NULL, '2026-01-18 06:59:20'),
(133, 'UBA0426', 'Discrete Mathematics and its Applications on Artificial Int', NULL, '2026-01-18 06:59:20'),
(134, 'UBA0637', 'Applied Mathematics and its Applications in Electrical Eng', NULL, '2026-01-18 06:59:20'),
(135, 'UBA0940', 'Probability and Statistics for Engineering', NULL, '2026-01-18 06:59:20'),
(136, 'UBA0941', 'Probability and Statistics for Business Management', NULL, '2026-01-18 06:59:20'),
(137, 'UBA0942', 'Probability and Statistics for Decision Making', NULL, '2026-01-18 06:59:20'),
(138, 'UBA1186', 'Probability and Random Process in Video Processing', NULL, '2026-01-18 06:59:20'),
(139, 'UBA1187', 'Probability and Random processes in Engineering applicati', NULL, '2026-01-18 06:59:20'),
(140, 'UBA2741', 'Biophysics with NMR', NULL, '2026-01-18 06:59:20'),
(141, 'UBA4894', 'Engineering Physics and Recent Trends for Modern Technl', NULL, '2026-01-18 06:59:20'),
(142, 'ACA0118', 'Crop Production for Farm Produce', NULL, '2026-01-18 06:59:20'),
(143, 'ACA0816', 'Agricultural Structures and Environmental Control for Fun', NULL, '2026-01-18 06:59:20'),
(144, 'AEA3730', 'Automobile Engineering for Sustainable Solutions', NULL, '2026-01-18 06:59:20'),
(145, 'BIA0429', 'Immunology with Molecular and Biomedical Research', NULL, '2026-01-18 06:59:20'),
(146, 'BIA0611', 'Genomics and Proteomics for Bioinformatics', NULL, '2026-01-18 06:59:20'),
(147, 'BIA0712', 'PERL Programming and BIOPERL for Data Analysis', NULL, '2026-01-18 06:59:20'),
(148, 'BIA1024', 'Protein Engineering in Pharmaceutical Biotechnology', NULL, '2026-01-18 06:59:20'),
(149, 'BMA0235', 'Anatomy and Human Physiology for Bioengineers', NULL, '2026-01-18 06:59:20'),
(150, 'BMA0724', 'Radiological Equipment for Tumor Analysis', NULL, '2026-01-18 06:59:20'),
(151, 'BTA0194', 'Biology and Environmental Science for Engineers for pollu', NULL, '2026-01-18 06:59:20'),
(152, 'BTA0534', 'Molecular Biology for Bio-engineers', NULL, '2026-01-18 06:59:20'),
(153, 'BTA1115', 'Downstream Processing For Biopharmaceutical Applicatio', NULL, '2026-01-18 06:59:20'),
(154, 'BTA1205', 'Biopharmaceutical Technology for Biotransformation', NULL, '2026-01-18 06:59:20'),
(155, 'BTA3506', 'Bioinspired Technology Design and Process for Bioengine', NULL, '2026-01-18 06:59:20'),
(156, 'CEA0656', 'Fluid Mechanics and Machinery for Flow Measurement', NULL, '2026-01-18 06:59:20'),
(157, 'CEA0815', 'Soil Mechanics and Foundation Engineering for pile analys', NULL, '2026-01-18 06:59:20'),
(158, 'CEA1603', 'Construction Engineering and Management with Cost Estim', NULL, '2026-01-18 06:59:20'),
(159, 'CEA3422', 'Soil Mechanics for Agricultural Applications', NULL, '2026-01-18 06:59:20'),
(160, 'CSA0429', 'Operating Systems for Virtualization', NULL, '2026-01-18 06:59:20'),
(161, 'CSA0430', 'Operating Systems for Task Synchronization', NULL, '2026-01-18 06:59:20'),
(162, 'CSA0431', 'Operating Systems for Processor Management', NULL, '2026-01-18 06:59:20'),
(163, 'CSA0550', 'Database Management Systems for SQL', NULL, '2026-01-18 06:59:20'),
(164, 'CSA0657', 'Design and Analysis of Algorithms for Network Security', NULL, '2026-01-18 06:59:20'),
(165, 'CSA0658', 'Design and Analysis of Algorithms for Machine Learning', NULL, '2026-01-18 06:59:20'),
(166, 'CSA0659', 'Design and Analysis of Algorithms for Network Protocols', NULL, '2026-01-18 06:59:20'),
(167, 'CSA0663', 'Design and Analysis of Algorithms for Dynamic Problems', NULL, '2026-01-18 06:59:20'),
(168, 'CSA0731', 'Computer Networks for Remote Data Access', NULL, '2026-01-18 06:59:20'),
(169, 'CSA0888', 'Python Programming for Natural Language Processing', NULL, '2026-01-18 06:59:20'),
(170, 'CSA0889', 'Python Programming for Techies', NULL, '2026-01-18 06:59:20'),
(171, 'CSA0890', 'Python Programming for Research Applications', NULL, '2026-01-18 06:59:20'),
(172, 'CSA0891', 'Python Programming for Cyber Security', NULL, '2026-01-18 06:59:20'),
(173, 'CSA0971', 'Programming in Java for BigData Applications', NULL, '2026-01-18 06:59:20'),
(174, 'CSA0972', 'Programming in Java for Linux', NULL, '2026-01-18 06:59:20'),
(175, 'CSA0973', 'Programming in Java for Desktop Applications', NULL, '2026-01-18 06:59:21'),
(176, 'CSA0974', 'Programming in Java - Industrial Level', NULL, '2026-01-18 06:59:21'),
(177, 'CSA0975', 'Programming in Java for Cloud Applications', NULL, '2026-01-18 06:59:21'),
(178, 'CSA0979', 'Programming in JAVA for End User Applications', NULL, '2026-01-18 06:59:21'),
(179, 'CSA1160', 'Object Oriented Analysis and Design for Application Deve', NULL, '2026-01-18 06:59:21'),
(180, 'CSA1161', 'Object Oriented Analysis and Design for mobile applicatio', NULL, '2026-01-18 06:59:21'),
(181, 'CSA1288', 'Computer Architecture and Design Techniques', NULL, '2026-01-18 06:59:21'),
(182, 'CSA1289', 'Computer Architecture and its Memory Organization', NULL, '2026-01-18 06:59:21'),
(183, 'CSA1290', 'Computer Architecture And Overview', NULL, '2026-01-18 06:59:21'),
(184, 'CSA1361', 'Theory of Compuation for Greibach Normal Form', NULL, '2026-01-18 06:59:21'),
(185, 'CSA1362', 'Theory of Computation with Applications of Automata', NULL, '2026-01-18 06:59:21'),
(186, 'CSA1363', 'Theory of Computation With Turing Machine', NULL, '2026-01-18 06:59:21'),
(187, 'CSA1364', 'Theory of Computation with Algorithmic Design', NULL, '2026-01-18 06:59:21'),
(188, 'CSA1484', 'Complier Design for Deep Learning Models', NULL, '2026-01-18 06:59:21'),
(189, 'CSA1485', 'Compiler Design for Memory Hierarchies', NULL, '2026-01-18 06:59:21'),
(190, 'CSA1486', 'Compiler Design for Parallelism', NULL, '2026-01-18 06:59:21'),
(191, 'CSA1487', 'Compiler Design for Code Generator', NULL, '2026-01-18 06:59:21'),
(192, 'CSA1489', 'Compiler Design for Graph Processing Languages', NULL, '2026-01-18 06:59:21'),
(193, 'CSA1494', 'Compiler Design for Lexical Analyzer', NULL, '2026-01-18 06:59:21'),
(194, 'CSA1592', 'Cloud Computing and Big Data Analytics for Web Service', NULL, '2026-01-18 06:59:21'),
(195, 'CSA1593', 'Cloud Computing and Big Data Analytics for Newborn Ba', NULL, '2026-01-18 06:59:21'),
(196, 'CSA1594', 'Cloud Computing and Big Data Analytics using Data Cent', NULL, '2026-01-18 06:59:21'),
(197, 'CSA1595', 'Cloud Computing and Big Data Analytics for Sensor Devic', NULL, '2026-01-18 06:59:21'),
(198, 'CSA1596', 'Cloud Computing and Big Data Analytics for Web Service', NULL, '2026-01-18 06:59:21'),
(199, 'CSA1667', 'Data warehousing and Data mining for Central Repositorie', NULL, '2026-01-18 06:59:21'),
(200, 'CSA1668', 'Data warehousing and Data Mining for Data Analysis', NULL, '2026-01-18 06:59:21'),
(201, 'CSA1669', 'Data Warehousing and Data Mining using Outer Detection', NULL, '2026-01-18 06:59:21'),
(202, 'CSA1670', 'Data warehousing and Data Mining for Computer Resourc', NULL, '2026-01-18 06:59:21'),
(203, 'CSA1674', 'Data Warehousing and Data Mining for Search Engines', NULL, '2026-01-18 06:59:21'),
(204, 'CSA1740', 'Artificial Intelligence for Cognitive Psychology', NULL, '2026-01-18 06:59:21'),
(205, 'CSA1741', 'Artificial Intelligence for Decision Making', NULL, '2026-01-18 06:59:21'),
(206, 'CSA1742', 'Artificial Intelligence for Social Good', NULL, '2026-01-18 06:59:21'),
(207, 'CSA4390', 'Internet Programming for Real World App', NULL, '2026-01-18 06:59:21'),
(208, 'CSA4391', 'Internet programming for vanet', NULL, '2026-01-18 06:59:21'),
(209, 'CSA4392', 'Internet Programming for Green Tech', NULL, '2026-01-18 06:59:21'),
(210, 'CSA4393', 'Internet Programming for Web Browser', NULL, '2026-01-18 06:59:21'),
(211, 'CSA5153', 'Cryptography and Network Security for Digital Signature', NULL, '2026-01-18 06:59:21'),
(212, 'CSA5154', 'Cryptography and Network Security for modern cryptograp', NULL, '2026-01-18 06:59:21'),
(213, 'CSA5155', 'Cryptography and Network Security for Blockchain', NULL, '2026-01-18 06:59:21'),
(214, 'CSA5156', 'Cryptography and Network Security for Secure Remote Ac', NULL, '2026-01-18 06:59:21'),
(215, 'CSA5160', 'Cryptography and Network Security for Data Security', NULL, '2026-01-18 06:59:21'),
(216, 'DSA0157', 'Object Oriented Programming with C++ for Encapsulation', NULL, '2026-01-18 06:59:21'),
(217, 'DSA0158', 'Object Oriented Programming with C++ for Computer App', NULL, '2026-01-18 06:59:21'),
(218, 'DSA0159', 'Object oriented programming with c++ for dynamic bindin', NULL, '2026-01-18 06:59:21'),
(219, 'DSA0163', 'Object Oriented Programming with C++ with Operators', NULL, '2026-01-18 06:59:21'),
(220, 'DSA0314', 'Natural Language Processing for Programming Professiona', NULL, '2026-01-18 06:59:21'),
(221, 'DSA0612', 'Data Handling and Visualization for Data Integrity', NULL, '2026-01-18 06:59:21'),
(222, 'ECA0465', 'Analog Circuits for Electric Machines', NULL, '2026-01-18 06:59:21'),
(223, 'ECA0578', 'Engineering Electromagnetics for Medical Resonance Imag', NULL, '2026-01-18 06:59:21'),
(224, 'ECA0670', 'Integrated Circuits for Chip Design', NULL, '2026-01-18 06:59:21'),
(225, 'ECA0772', 'Transducers and Sensors for Medical Devices', NULL, '2026-01-18 06:59:21'),
(226, 'ECA0884', 'Analog and Digital Communication for Radio Applications', NULL, '2026-01-18 06:59:21'),
(227, 'ECA0978', 'Digital Signal Processing for Speech Processing', NULL, '2026-01-18 06:59:21'),
(228, 'ECA1270', 'Antennas and Wave Propagation for Medical Data Transmi', NULL, '2026-01-18 06:59:21'),
(229, 'ECA1379', 'Microwave Engineering for Food Processing Technology', NULL, '2026-01-18 06:59:21'),
(230, 'ECA1475', 'Embedded Systems for Industrial Electronics', NULL, '2026-01-18 06:59:21'),
(231, 'ECA1548', 'Transmission Lines And Waveguides for 5G Rollout Appli', NULL, '2026-01-18 06:59:21'),
(232, 'ECA1834', 'Optoelectronics and Optical Communication for Mobile Co', NULL, '2026-01-18 06:59:21'),
(233, 'ECA3159', 'Nano Electronics for Medical Applications', NULL, '2026-01-18 06:59:21'),
(234, 'ECA4782', 'Principles of Digital System Design for Hardware Descript', NULL, '2026-01-18 06:59:21'),
(235, 'EEA0577', 'Control Systems for Device Automation Applications', NULL, '2026-01-18 06:59:21'),
(236, 'EEA0643', 'Measurement and Instrument for Control Designs', NULL, '2026-01-18 06:59:21'),
(237, 'EEA0714', 'Power Electronics for Performance Improvement', NULL, '2026-01-18 06:59:21'),
(238, 'EEA1004', 'Transmission and Distribution for Regulated Supply', NULL, '2026-01-18 06:59:21'),
(239, 'ENA0144', 'Renewable Energy Sources for Future Sustenance', NULL, '2026-01-18 06:59:21'),
(240, 'ENA0801', 'Hydrogen and Fuel Cell for Power Production', NULL, '2026-01-18 06:59:21'),
(241, 'ITA0224', 'Web Technology for Argumentative Research', NULL, '2026-01-18 06:59:21'),
(242, 'ITA0474', 'Statistics with R Programming for Artificial Intelligence', NULL, '2026-01-18 06:59:21'),
(243, 'ITA0521', 'Computer Vision for Image Segmentation', NULL, '2026-01-18 06:59:21'),
(244, 'ITA0637', 'Machine Learning for Predictive Analytics', NULL, '2026-01-18 06:59:21'),
(245, 'ITA0641', 'Machine Learning for Forecasting', NULL, '2026-01-18 06:59:21'),
(246, 'MEA0729', 'Thermal engineering with regenerative cycle', NULL, '2026-01-18 06:59:21'),
(247, 'MEA1134', 'Design of Machine Elements for Automotive Industry', NULL, '2026-01-18 06:59:21'),
(248, 'MEA1332', 'Design of transmission systems for brakes', NULL, '2026-01-18 06:59:21'),
(249, 'MLA0113', 'Artificial Intelligence and Expert Systems for Medical App', NULL, '2026-01-18 06:59:21'),
(250, 'MLA0211', 'Fundamentals of Machine Learning for Satellite Communi', NULL, '2026-01-18 06:59:21'),
(251, 'UBA0124', 'Engineering Mathematics -I and it’s Impact on Engineering', NULL, '2026-01-18 06:59:21'),
(252, 'UBA0427', 'Discrete Mathematics For Computer Applications', NULL, '2026-01-18 06:59:21'),
(253, 'UBA0428', 'Discrete mathematics in programming language', NULL, '2026-01-18 06:59:21'),
(254, 'UBA0638', 'Applied Mathematics in signal processing', NULL, '2026-01-18 06:59:21'),
(255, 'UBA0741', 'Applied Statistics For Big Data', NULL, '2026-01-18 06:59:21'),
(256, 'UBA0943', 'Probability and Statistics for Big Data Analysis', NULL, '2026-01-18 06:59:21'),
(257, 'UBA0944', 'Probability and Statistics to Software Engineering', NULL, '2026-01-18 06:59:21'),
(258, 'UBA0945', 'Probability and Statistics for Data Science', NULL, '2026-01-18 06:59:21'),
(259, 'UBA1188', 'Probability and Random Processes for Electrical and Electr', NULL, '2026-01-18 06:59:21'),
(260, 'UBA1189', 'Probability and Random Processes for the risk assessments', NULL, '2026-01-18 06:59:21'),
(261, 'UBA1226', 'Applied Probability for Scientific and Innovation Techniqu', NULL, '2026-01-18 06:59:21'),
(262, 'UBA4722', 'Statistics and Linear Algebra and its Effects on Data Scienc', NULL, '2026-01-18 06:59:21');

-- --------------------------------------------------------

--
-- Table structure for table `help_requests`
--

CREATE TABLE `help_requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('OPEN','IN_PROGRESS','RESOLVED') DEFAULT 'OPEN',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `help_requests`
--

INSERT INTO `help_requests` (`id`, `user_id`, `subject`, `message`, `status`, `created_at`) VALUES
(1, 5, 'camera issue', 'CCTV camera in CSE101 is not working properly.', 'OPEN', '2026-01-24 09:51:56');

-- --------------------------------------------------------

--
-- Table structure for table `manual_attendance`
--

CREATE TABLE `manual_attendance` (
  `id` int(11) NOT NULL,
  `faculty_id` int(11) NOT NULL,
  `course_code` varchar(20) NOT NULL,
  `manual_count` int(11) NOT NULL,
  `attendance_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `course_id` int(11) NOT NULL DEFAULT 0,
  `room_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manual_attendance`
--

INSERT INTO `manual_attendance` (`id`, `faculty_id`, `course_code`, `manual_count`, `attendance_date`, `created_at`, `course_id`, `room_id`) VALUES
(1, 3, 'IT301', 30, '2025-12-20', '2025-12-20 12:27:49', 0, 0),
(2, 3, 'IT301', 30, '2025-12-20', '2025-12-20 14:56:31', 0, 0),
(3, 3, 'ITA301', 42, '2025-12-20', '2025-12-20 16:14:04', 0, 0),
(4, 3, 'ITA301', 42, '2025-12-20', '2025-12-20 16:56:53', 0, 0),
(5, 3, 'ITA301', 42, '2026-01-04', '2026-01-04 07:52:08', 0, 0),
(6, 3, 'ITA301', 42, '2026-01-04', '2026-01-04 07:59:38', 0, 0),
(7, 3, 'ITA301', 42, '2026-01-04', '2026-01-04 08:01:44', 0, 0),
(9, 1, 'TEST_VERIFY_17686538', 5, '2026-01-17', '2026-01-17 12:43:39', 0, 0),
(10, 1, 'TEST_VERIFY_17686539', 5, '2026-01-17', '2026-01-17 12:46:15', 0, 0),
(11, 1, 'TEST_CODE', 5, '2026-01-17', '2026-01-17 12:47:21', 0, 0),
(12, 8, 'ACA0118', 32, '2026-01-18', '2026-01-18 10:26:55', 142, 0),
(13, 8, 'ACA0315', 30, '2026-01-18', '2026-01-18 11:41:49', 17, 0),
(14, 10, 'UBA4894', 28, '2026-01-18', '2026-01-18 13:58:19', 141, 0),
(15, 9, 'CSA0426', 21, '2026-01-19', '2026-01-19 07:38:42', 36, 0),
(16, 9, 'ACA0118', 30, '2026-01-19', '2026-01-19 07:55:52', 142, 0),
(17, 9, 'ACA0118', 21, '2026-01-20', '2026-01-20 05:59:49', 142, 0),
(18, 9, 'ACA0118', 26, '2026-01-21', '2026-01-21 05:59:13', 142, 0),
(19, 9, 'ACA0315', 21, '2026-01-21', '2026-01-21 06:01:22', 17, 0),
(20, 9, 'ACA0118', 25, '2026-01-22', '2026-01-22 03:38:56', 142, 0),
(21, 9, 'ACA0315', 30, '2026-01-22', '2026-01-22 03:39:14', 17, 0),
(22, 9, 'ACA0420', 21, '2026-01-22', '2026-01-22 03:39:24', 18, 0),
(23, 9, 'ACA0420', 12, '2026-01-22', '2026-01-22 03:41:27', 18, 0),
(24, 9, 'ACA0118', 21, '2026-01-22', '2026-01-22 16:56:17', 142, 0),
(25, 9, 'ACA0315', 20, '2026-01-22', '2026-01-22 16:56:25', 17, 0),
(26, 9, 'ACA0118', 20, '2026-01-22', '2026-01-22 17:01:14', 142, 0),
(27, 9, 'ACA0315', 20, '2026-01-22', '2026-01-22 17:01:23', 17, 0),
(28, 9, 'ACA0315', 21, '2026-01-22', '2026-01-22 17:02:40', 17, 0),
(29, 8, 'ACA0420', 21, '2026-01-22', '2026-01-22 17:14:28', 18, 0),
(30, 8, 'ACA0420', 25, '2026-01-22', '2026-01-22 17:14:43', 18, 0),
(31, 9, 'ACA0118', 15, '2026-01-23', '2026-01-23 11:41:56', 142, 0),
(32, 9, '', 21, '2026-01-24', '2026-01-24 07:53:08', 44, 1),
(33, 8, 'ACA0118', 15, '2026-01-24', '2026-01-24 08:22:31', 142, 0),
(34, 10, 'ACA0420', 23, '2026-01-24', '2026-01-24 14:06:24', 18, 0),
(35, 9, 'ACA0118', 25, '2026-02-03', '2026-02-03 10:11:55', 142, 0),
(36, 14, 'ACA0118', 25, '2026-02-12', '2026-02-12 08:40:27', 142, 0),
(37, 14, 'ACA0118', 21, '2026-02-12', '2026-02-12 08:40:41', 142, 0),
(38, 14, 'ACA0118', 21, '2026-02-15', '2026-02-15 12:09:01', 142, 0),
(39, 14, 'ACA0118', 25, '2026-02-15', '2026-02-15 12:09:27', 142, 0),
(40, 14, 'ACA0118', 11, '2026-02-15', '2026-02-15 12:16:37', 142, 0),
(41, 14, 'ACA0118', 21, '2026-02-17', '2026-02-17 06:46:18', 142, 0),
(42, 14, 'ACA0118', 25, '2026-02-24', '2026-02-24 02:39:28', 142, 0);

-- --------------------------------------------------------

--
-- Table structure for table `mismatch_logs`
--

CREATE TABLE `mismatch_logs` (
  `id` int(11) NOT NULL,
  `class_id` varchar(50) NOT NULL,
  `camera_id` varchar(50) DEFAULT NULL,
  `detected_count` int(11) NOT NULL,
  `marked_count` int(11) NOT NULL,
  `mismatch_type` varchar(20) DEFAULT 'MISMATCH',
  `snapshot_path` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `message`, `is_read`, `created_at`) VALUES
(1, 1, 'New access request from Rama (COORDINATOR)', 0, '2026-01-17 09:42:01'),
(2, 1, 'Attendance Mismatch Alert: Course TEST_CODE reports 5 (Manual) vs 0 (AI).', 0, '2026-01-17 12:47:22'),
(3, 2, 'Attendance Mismatch Alert: Course TEST_CODE reports 5 (Manual) vs 0 (AI).', 0, '2026-01-17 12:47:22'),
(4, 5, 'Attendance Mismatch Alert: Course TEST_CODE reports 5 (Manual) vs 0 (AI).', 0, '2026-01-17 12:47:22'),
(5, 6, 'Attendance Mismatch Alert: Course TEST_CODE reports 5 (Manual) vs 0 (AI).', 0, '2026-01-17 12:47:22'),
(6, 1, 'New access request from Dr. Krithiga (COORDINATOR)', 0, '2026-01-17 14:37:06'),
(7, 1, 'New access request from Dr Ashok Kumar (FACULTY)', 0, '2026-01-18 10:03:39'),
(8, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 32 (Manual) vs 13 (AI).', 0, '2026-01-18 11:27:03'),
(9, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 32 (Manual) vs 13 (AI).', 0, '2026-01-18 11:27:03'),
(10, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 32 (Manual) vs 13 (AI).', 0, '2026-01-18 11:27:03'),
(11, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 32 (Manual) vs 13 (AI).', 0, '2026-01-18 11:27:03'),
(12, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 32 (Manual) vs 13 (AI).', 0, '2026-01-18 11:27:03'),
(13, 1, 'Attendance Mismatch Alert: Course ACA0315 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-18 11:43:17'),
(14, 2, 'Attendance Mismatch Alert: Course ACA0315 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-18 11:43:17'),
(15, 5, 'Attendance Mismatch Alert: Course ACA0315 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-18 11:43:17'),
(16, 6, 'Attendance Mismatch Alert: Course ACA0315 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-18 11:43:17'),
(17, 7, 'Attendance Mismatch Alert: Course ACA0315 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-18 11:43:17'),
(18, 1, 'New access request from Suresh Kumar (FACULTY)', 0, '2026-01-18 13:55:30'),
(19, 1, 'New access request from Vimal Priyan (FACULTY)', 0, '2026-01-18 13:56:20'),
(20, 1, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:29'),
(21, 2, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:29'),
(22, 5, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:29'),
(23, 6, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:29'),
(24, 7, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:29'),
(25, 1, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:34'),
(26, 2, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:34'),
(27, 5, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:34'),
(28, 6, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:34'),
(29, 7, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 13:59:34'),
(30, 1, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:03'),
(31, 2, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:03'),
(32, 5, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:03'),
(33, 6, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:03'),
(34, 7, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:03'),
(35, 1, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:06'),
(36, 2, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:06'),
(37, 5, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:06'),
(38, 6, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:06'),
(39, 7, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:03:06'),
(40, 1, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:04:35'),
(41, 2, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:04:35'),
(42, 5, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:04:35'),
(43, 6, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:04:35'),
(44, 7, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 10 (AI).', 0, '2026-01-18 14:04:35'),
(45, 1, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:37'),
(46, 2, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:37'),
(47, 5, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:37'),
(48, 6, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:37'),
(49, 7, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:37'),
(50, 1, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:39'),
(51, 2, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:39'),
(52, 5, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:39'),
(53, 6, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:39'),
(54, 7, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 13 (AI).', 0, '2026-01-18 14:07:39'),
(55, 1, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 25 (AI).', 0, '2026-01-18 14:07:47'),
(56, 2, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 25 (AI).', 0, '2026-01-18 14:07:47'),
(57, 5, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 25 (AI).', 0, '2026-01-18 14:07:47'),
(58, 6, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 25 (AI).', 0, '2026-01-18 14:07:47'),
(59, 7, 'Attendance Mismatch Alert: Course UBA4894 reports 28 (Manual) vs 25 (AI).', 0, '2026-01-18 14:07:47'),
(60, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 07:56:53'),
(61, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 07:56:53'),
(62, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 07:56:53'),
(63, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 07:56:53'),
(64, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 07:56:53'),
(65, 1, 'New access request from Bharath (COORDINATOR)', 0, '2026-01-19 07:59:57'),
(66, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 10:21:46'),
(67, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 10:21:46'),
(68, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 10:21:46'),
(69, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 10:21:46'),
(70, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 10:21:46'),
(71, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 30 (Manual) vs 25 (AI).', 0, '2026-01-19 10:21:46'),
(72, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 06:52:36'),
(73, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 06:52:36'),
(74, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 06:52:36'),
(75, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 06:52:36'),
(76, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 06:52:36'),
(77, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 06:52:36'),
(78, 1, 'New access request from Ms dhoni (COORDINATOR)', 0, '2026-01-20 10:47:36'),
(79, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 10:49:33'),
(80, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 10:49:33'),
(81, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 10:49:33'),
(82, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 10:49:33'),
(83, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 10:49:33'),
(84, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 10:49:33'),
(85, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-20 10:49:33'),
(86, 1, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 06:01:56'),
(87, 2, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 06:01:56'),
(88, 5, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 06:01:56'),
(89, 6, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 06:01:56'),
(90, 7, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 06:01:56'),
(91, 11, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 06:01:56'),
(92, 12, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 06:01:56'),
(93, 1, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 13 (AI).', 0, '2026-01-21 06:02:08'),
(94, 2, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 13 (AI).', 0, '2026-01-21 06:02:08'),
(95, 5, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 13 (AI).', 0, '2026-01-21 06:02:08'),
(96, 6, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 13 (AI).', 0, '2026-01-21 06:02:08'),
(97, 7, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 13 (AI).', 0, '2026-01-21 06:02:08'),
(98, 11, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 13 (AI).', 0, '2026-01-21 06:02:08'),
(99, 12, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 13 (AI).', 0, '2026-01-21 06:02:08'),
(100, 1, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 07:17:57'),
(101, 2, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 07:17:57'),
(102, 5, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 07:17:57'),
(103, 6, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 07:17:57'),
(104, 7, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 07:17:57'),
(105, 11, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 07:17:57'),
(106, 12, 'Attendance Mismatch Alert: Course ACA0315 reports 21 (Manual) vs 25 (AI).', 0, '2026-01-21 07:17:57'),
(107, 1, 'New access request from Dr Cyril Robinson (FACULTY)', 0, '2026-01-22 14:45:02'),
(108, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 49 (AI).', 0, '2026-01-22 14:56:37'),
(109, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 49 (AI).', 0, '2026-01-22 14:56:37'),
(110, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 49 (AI).', 0, '2026-01-22 14:56:37'),
(111, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 49 (AI).', 0, '2026-01-22 14:56:37'),
(112, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 49 (AI).', 0, '2026-01-22 14:56:37'),
(113, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 49 (AI).', 0, '2026-01-22 14:56:37'),
(114, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 49 (AI).', 0, '2026-01-22 14:56:37'),
(115, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:03'),
(116, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:03'),
(117, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:03'),
(118, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:03'),
(119, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:03'),
(120, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:03'),
(121, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:03'),
(122, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:19'),
(123, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:19'),
(124, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:19'),
(125, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:19'),
(126, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:19'),
(127, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:19'),
(128, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:19'),
(129, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:29'),
(130, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:29'),
(131, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:29'),
(132, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:29'),
(133, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:29'),
(134, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:30'),
(135, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 17 (AI).', 0, '2026-01-22 14:58:30'),
(136, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:40'),
(137, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:40'),
(138, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:40'),
(139, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:40'),
(140, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:40'),
(141, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:40'),
(142, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 35 (AI).', 0, '2026-01-22 14:58:40'),
(143, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:27'),
(144, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:27'),
(145, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:27'),
(146, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:27'),
(147, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:27'),
(148, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:27'),
(149, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:27'),
(150, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:53'),
(151, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:53'),
(152, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:53'),
(153, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:53'),
(154, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:53'),
(155, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:53'),
(156, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 28 (AI).', 0, '2026-01-22 14:59:53'),
(157, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 14 (AI).', 0, '2026-01-22 15:00:06'),
(158, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 14 (AI).', 0, '2026-01-22 15:00:06'),
(159, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 14 (AI).', 0, '2026-01-22 15:00:06'),
(160, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 14 (AI).', 0, '2026-01-22 15:00:06'),
(161, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 14 (AI).', 0, '2026-01-22 15:00:06'),
(162, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 14 (AI).', 0, '2026-01-22 15:00:06'),
(163, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 14 (AI).', 0, '2026-01-22 15:00:06'),
(164, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 3 (AI).', 0, '2026-01-23 11:42:37'),
(165, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 3 (AI).', 0, '2026-01-23 11:42:37'),
(166, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 3 (AI).', 0, '2026-01-23 11:42:37'),
(167, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 3 (AI).', 0, '2026-01-23 11:42:37'),
(168, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 3 (AI).', 0, '2026-01-23 11:42:37'),
(169, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 3 (AI).', 0, '2026-01-23 11:42:37'),
(170, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 3 (AI).', 0, '2026-01-23 11:42:37'),
(171, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:43:12'),
(172, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:43:12'),
(173, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:43:12'),
(174, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:43:12'),
(175, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:43:12'),
(176, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:43:12'),
(177, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:43:12'),
(178, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:52:17'),
(179, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:52:17'),
(180, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:52:17'),
(181, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:52:17'),
(182, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:52:17'),
(183, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:52:17'),
(184, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:52:17'),
(185, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:53:04'),
(186, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:53:04'),
(187, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:53:04'),
(188, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:53:04'),
(189, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:53:04'),
(190, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:53:04'),
(191, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 11:53:04'),
(192, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:53:41'),
(193, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:53:41'),
(194, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:53:41'),
(195, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:53:41'),
(196, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:53:41'),
(197, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:53:41'),
(198, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:53:41'),
(199, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:54:13'),
(200, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:54:13'),
(201, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:54:13'),
(202, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:54:13'),
(203, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:54:13'),
(204, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:54:13'),
(205, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 44 (AI).', 0, '2026-01-23 11:54:13'),
(206, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 11:54:40'),
(207, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 11:54:40'),
(208, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 11:54:40'),
(209, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 11:54:40'),
(210, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 11:54:40'),
(211, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 11:54:40'),
(212, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 11:54:40'),
(213, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 30 (AI).', 0, '2026-01-23 11:55:02'),
(214, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 30 (AI).', 0, '2026-01-23 11:55:02'),
(215, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 30 (AI).', 0, '2026-01-23 11:55:02'),
(216, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 30 (AI).', 0, '2026-01-23 11:55:02'),
(217, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 30 (AI).', 0, '2026-01-23 11:55:02'),
(218, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 30 (AI).', 0, '2026-01-23 11:55:02'),
(219, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 30 (AI).', 0, '2026-01-23 11:55:02'),
(220, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:55:57'),
(221, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:55:57'),
(222, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:55:57'),
(223, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:55:57'),
(224, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:55:57'),
(225, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:55:57'),
(226, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:55:57'),
(227, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:56:14'),
(228, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:56:14'),
(229, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:56:14'),
(230, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:56:14'),
(231, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:56:14'),
(232, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:56:14'),
(233, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-23 11:56:14'),
(234, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:04'),
(235, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:04'),
(236, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:04'),
(237, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:04'),
(238, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:04'),
(239, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:04'),
(240, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:04'),
(241, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:18'),
(242, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:18'),
(243, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:18'),
(244, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:18'),
(245, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:19'),
(246, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:19'),
(247, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:57:19'),
(248, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:57:53'),
(249, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:57:53'),
(250, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:57:53'),
(251, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:57:53'),
(252, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:57:53'),
(253, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:57:53'),
(254, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:57:53'),
(255, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:58:07'),
(256, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:58:07'),
(257, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:58:07'),
(258, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:58:07'),
(259, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:58:07'),
(260, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:58:07'),
(261, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 22 (AI).', 0, '2026-01-23 11:58:07'),
(262, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:58:28'),
(263, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:58:28'),
(264, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:58:28'),
(265, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:58:28'),
(266, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:58:28'),
(267, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:58:28'),
(268, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 0 (AI).', 0, '2026-01-23 11:58:28'),
(269, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 12:02:48'),
(270, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 12:02:48'),
(271, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 12:02:48'),
(272, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 12:02:48'),
(273, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 12:02:48'),
(274, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 12:02:48'),
(275, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 24 (AI).', 0, '2026-01-23 12:02:48'),
(276, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:40:41'),
(277, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:40:41'),
(278, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:40:41'),
(279, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:40:41'),
(280, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:40:41'),
(281, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:40:41'),
(282, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:40:41'),
(283, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:41:31'),
(284, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:41:31'),
(285, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:41:31'),
(286, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:41:31'),
(287, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:41:31'),
(288, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:41:31'),
(289, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:41:31'),
(290, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:42:01'),
(291, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:42:01'),
(292, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:42:01'),
(293, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:42:01'),
(294, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:42:01'),
(295, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:42:01'),
(296, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 36 (AI).', 0, '2026-01-23 12:42:01'),
(297, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:42:50'),
(298, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:42:50'),
(299, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:42:50'),
(300, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:42:50'),
(301, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:42:50'),
(302, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:42:50'),
(303, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:42:50'),
(304, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:44:09'),
(305, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:44:09'),
(306, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:44:09'),
(307, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:44:09'),
(308, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:44:09'),
(309, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:44:09'),
(310, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 35 (AI).', 0, '2026-01-23 12:44:09'),
(311, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:44:47'),
(312, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:44:47'),
(313, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:44:47'),
(314, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:44:47'),
(315, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:44:47'),
(316, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:44:47'),
(317, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:44:47'),
(318, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:45:33'),
(319, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:45:33'),
(320, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:45:33'),
(321, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:45:33'),
(322, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:45:33'),
(323, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:45:33'),
(324, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 29 (AI).', 0, '2026-01-23 12:45:33'),
(325, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:46:26'),
(326, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:46:26'),
(327, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:46:26'),
(328, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:46:26'),
(329, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:46:26'),
(330, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:46:26'),
(331, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:46:26'),
(332, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:18'),
(333, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:18'),
(334, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:18'),
(335, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:18'),
(336, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:18'),
(337, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:18'),
(338, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:18'),
(339, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:59'),
(340, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:59'),
(341, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:59'),
(342, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:59'),
(343, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:59'),
(344, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:59'),
(345, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:47:59'),
(346, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:48:33'),
(347, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:48:33'),
(348, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:48:33'),
(349, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:48:33'),
(350, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:48:33'),
(351, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:48:33'),
(352, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-23 12:48:33'),
(353, 1, 'New access request from Jawahar BRJ (FACULTY)', 0, '2026-01-23 14:43:50'),
(354, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 7 (AI).', 0, '2026-01-24 08:25:30'),
(355, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 7 (AI).', 0, '2026-01-24 08:25:30'),
(356, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 7 (AI).', 0, '2026-01-24 08:25:30'),
(357, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 7 (AI).', 0, '2026-01-24 08:25:30'),
(358, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 7 (AI).', 0, '2026-01-24 08:25:30'),
(359, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 7 (AI).', 0, '2026-01-24 08:25:30'),
(360, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 7 (AI).', 0, '2026-01-24 08:25:30'),
(361, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-24 14:06:57'),
(362, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-24 14:06:57'),
(363, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-24 14:06:57'),
(364, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-24 14:06:57'),
(365, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-24 14:06:57'),
(366, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-24 14:06:57'),
(367, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-24 14:06:57'),
(368, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 25 (AI).', 0, '2026-01-24 14:06:57'),
(369, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 32 (AI).', 0, '2026-01-24 14:07:23'),
(370, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 32 (AI).', 0, '2026-01-24 14:07:23'),
(371, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 32 (AI).', 0, '2026-01-24 14:07:23'),
(372, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 32 (AI).', 0, '2026-01-24 14:07:23'),
(373, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 32 (AI).', 0, '2026-01-24 14:07:23'),
(374, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 32 (AI).', 0, '2026-01-24 14:07:23'),
(375, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 32 (AI).', 0, '2026-01-24 14:07:23'),
(376, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 32 (AI).', 0, '2026-01-24 14:07:23'),
(377, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-24 14:08:53'),
(378, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-24 14:08:53'),
(379, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-24 14:08:53'),
(380, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-24 14:08:53'),
(381, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-24 14:08:53'),
(382, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-24 14:08:53'),
(383, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-24 14:08:53'),
(384, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 15 (Manual) vs 18 (AI).', 0, '2026-01-24 14:08:53'),
(385, 1, 'New access request from Jawahar BRA (FACULTY)', 0, '2026-02-03 03:30:16'),
(386, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-03 10:12:26'),
(387, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-03 10:12:26'),
(388, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-03 10:12:26'),
(389, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-03 10:12:26'),
(390, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-03 10:12:26'),
(391, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-03 10:12:26'),
(392, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-03 10:12:26'),
(393, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-03 10:12:26'),
(394, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(395, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(396, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(397, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(398, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(399, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(400, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(401, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(402, 17, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:25'),
(403, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(404, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(405, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(406, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(407, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(408, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(409, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(410, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(411, 17, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:49:58'),
(412, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(413, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(414, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(415, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(416, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(417, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(418, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(419, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(420, 17, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 32 (AI).', 0, '2026-02-17 06:51:47'),
(421, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(422, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(423, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(424, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(425, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(426, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(427, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(428, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(429, 17, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 16 (AI).', 0, '2026-02-17 06:52:08'),
(430, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(431, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(432, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(433, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(434, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(435, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(436, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(437, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(438, 17, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 06:54:55'),
(439, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(440, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(441, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(442, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(443, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(444, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(445, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(446, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(447, 17, 'Attendance Mismatch Alert: Course ACA0118 reports 21 (Manual) vs 7 (AI).', 0, '2026-02-17 07:03:27'),
(448, 1, 'New access request from Jawahar BJ (FACULTY)', 0, '2026-02-22 12:22:11'),
(449, 1, 'New access request from Jawahar BRJ (FACULTY)', 0, '2026-02-22 12:31:17'),
(450, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49'),
(451, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49'),
(452, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49');
INSERT INTO `notifications` (`id`, `user_id`, `message`, `is_read`, `created_at`) VALUES
(453, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49'),
(454, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49'),
(455, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49'),
(456, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49'),
(457, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49'),
(458, 17, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:44:49'),
(459, 1, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(460, 2, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(461, 5, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(462, 6, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(463, 7, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(464, 11, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(465, 12, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(466, 15, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(467, 17, 'Attendance Mismatch Alert: Course ACA0118 reports 25 (Manual) vs 32 (AI).', 0, '2026-02-24 02:45:22'),
(468, 1, 'New access request from Jawahar RJ (FACULTY)', 0, '2026-02-24 07:52:23');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `course_code` varchar(20) DEFAULT NULL,
  `faculty_count` int(11) DEFAULT NULL,
  `ai_count` int(11) DEFAULT NULL,
  `status` enum('MATCH','MISMATCH') DEFAULT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_dismissed` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `course_code`, `faculty_count`, `ai_count`, `status`, `generated_at`, `is_dismissed`) VALUES
(1, 'ITA301', 42, 40, 'MISMATCH', '2025-12-20 17:10:50', 0),
(2, 'TEST_CODE', 5, 0, 'MISMATCH', '2026-01-17 12:47:22', 0),
(3, 'ACA0118', 32, 13, 'MISMATCH', '2026-01-18 11:27:03', 0),
(4, 'ACA0315', 30, 25, 'MISMATCH', '2026-01-18 11:43:17', 0),
(5, 'UBA4894', 28, 13, 'MISMATCH', '2026-01-18 13:59:29', 1),
(6, 'UBA4894', 28, 13, 'MISMATCH', '2026-01-18 13:59:34', 0),
(7, 'UBA4894', 28, 10, 'MISMATCH', '2026-01-18 14:03:03', 0),
(8, 'UBA4894', 28, 10, 'MISMATCH', '2026-01-18 14:03:06', 0),
(9, 'UBA4894', 28, 10, 'MISMATCH', '2026-01-18 14:04:35', 0),
(10, 'UBA4894', 28, 13, 'MISMATCH', '2026-01-18 14:07:37', 0),
(11, 'UBA4894', 28, 13, 'MISMATCH', '2026-01-18 14:07:39', 0),
(12, 'UBA4894', 28, 25, 'MISMATCH', '2026-01-18 14:07:47', 0),
(13, 'ACA0118', 30, 25, 'MISMATCH', '2026-01-19 07:56:53', 0),
(14, 'ACA0118', 30, 25, 'MISMATCH', '2026-01-19 10:21:46', 0),
(15, 'ACA0118', 21, 25, 'MISMATCH', '2026-01-20 06:52:36', 0),
(16, 'ACA0118', 21, 25, 'MISMATCH', '2026-01-20 10:49:33', 0),
(17, 'ACA0118', 26, 25, 'MATCH', '2026-01-21 06:00:17', 0),
(18, 'ACA0315', 21, 25, 'MISMATCH', '2026-01-21 06:01:56', 0),
(19, 'ACA0315', 21, 13, 'MISMATCH', '2026-01-21 06:02:08', 0),
(20, 'ACA0315', 21, 25, 'MISMATCH', '2026-01-21 07:17:57', 0),
(21, 'ACA0118', 25, 49, 'MISMATCH', '2026-01-22 14:56:37', 0),
(22, 'ACA0118', 25, 25, 'MATCH', '2026-01-22 14:57:21', 0),
(23, 'ACA0118', 25, 35, 'MISMATCH', '2026-01-22 14:58:03', 0),
(24, 'ACA0118', 25, 17, 'MISMATCH', '2026-01-22 14:58:19', 0),
(25, 'ACA0118', 25, 17, 'MISMATCH', '2026-01-22 14:58:29', 0),
(26, 'ACA0118', 25, 35, 'MISMATCH', '2026-01-22 14:58:40', 0),
(27, 'ACA0118', 25, 28, 'MISMATCH', '2026-01-22 14:59:27', 0),
(28, 'ACA0118', 25, 28, 'MISMATCH', '2026-01-22 14:59:53', 0),
(29, 'ACA0118', 25, 14, 'MISMATCH', '2026-01-22 15:00:06', 0),
(30, 'ACA0118', 15, 3, 'MISMATCH', '2026-01-23 11:42:37', 1),
(31, 'ACA0118', 15, 24, 'MISMATCH', '2026-01-23 11:43:12', 1),
(32, 'ACA0118', 15, 24, 'MISMATCH', '2026-01-23 11:52:17', 1),
(33, 'ACA0118', 15, 24, 'MISMATCH', '2026-01-23 11:53:04', 1),
(34, 'ACA0118', 15, 44, 'MISMATCH', '2026-01-23 11:53:41', 1),
(35, 'ACA0118', 15, 44, 'MISMATCH', '2026-01-23 11:54:13', 1),
(36, 'ACA0118', 15, 35, 'MISMATCH', '2026-01-23 11:54:40', 1),
(37, 'ACA0118', 15, 30, 'MISMATCH', '2026-01-23 11:55:02', 1),
(38, 'ACA0118', 15, 15, 'MATCH', '2026-01-23 11:55:39', 0),
(39, 'ACA0118', 15, 18, 'MISMATCH', '2026-01-23 11:55:57', 1),
(40, 'ACA0118', 15, 18, 'MISMATCH', '2026-01-23 11:56:14', 1),
(41, 'ACA0118', 15, 15, 'MATCH', '2026-01-23 11:56:27', 0),
(42, 'ACA0118', 15, 22, 'MISMATCH', '2026-01-23 11:57:04', 1),
(43, 'ACA0118', 15, 22, 'MISMATCH', '2026-01-23 11:57:18', 1),
(44, 'ACA0118', 15, 0, 'MISMATCH', '2026-01-23 11:57:53', 1),
(45, 'ACA0118', 15, 22, 'MISMATCH', '2026-01-23 11:58:07', 1),
(46, 'ACA0118', 15, 0, 'MISMATCH', '2026-01-23 11:58:28', 1),
(47, 'ACA0118', 15, 15, 'MATCH', '2026-01-23 11:58:55', 0),
(48, 'ACA0118', 15, 17, 'MATCH', '2026-01-23 11:59:05', 0),
(49, 'ACA0118', 15, 24, 'MISMATCH', '2026-01-23 12:02:48', 1),
(50, 'ACA0118', 15, 36, 'MISMATCH', '2026-01-23 12:40:41', 1),
(51, 'ACA0118', 15, 36, 'MISMATCH', '2026-01-23 12:41:31', 1),
(52, 'ACA0118', 15, 36, 'MISMATCH', '2026-01-23 12:42:01', 1),
(53, 'ACA0118', 15, 17, 'MATCH', '2026-01-23 12:42:13', 0),
(54, 'ACA0118', 15, 35, 'MISMATCH', '2026-01-23 12:42:50', 1),
(55, 'ACA0118', 15, 16, 'MATCH', '2026-01-23 12:43:04', 0),
(56, 'ACA0118', 15, 16, 'MATCH', '2026-01-23 12:43:27', 0),
(57, 'ACA0118', 15, 16, 'MATCH', '2026-01-23 12:43:58', 0),
(58, 'ACA0118', 15, 35, 'MISMATCH', '2026-01-23 12:44:09', 1),
(59, 'ACA0118', 15, 29, 'MISMATCH', '2026-01-23 12:44:47', 1),
(60, 'ACA0118', 15, 15, 'MATCH', '2026-01-23 12:45:01', 0),
(61, 'ACA0118', 15, 29, 'MISMATCH', '2026-01-23 12:45:33', 1),
(62, 'ACA0118', 15, 25, 'MISMATCH', '2026-01-23 12:46:26', 1),
(63, 'ACA0118', 15, 14, 'MATCH', '2026-01-23 12:46:38', 0),
(64, 'ACA0118', 15, 25, 'MISMATCH', '2026-01-23 12:47:18', 1),
(65, 'ACA0118', 15, 25, 'MISMATCH', '2026-01-23 12:47:59', 1),
(66, 'ACA0118', 15, 25, 'MISMATCH', '2026-01-23 12:48:33', 1),
(67, 'ACA0118', 15, 7, 'MISMATCH', '2026-01-24 08:25:30', 0),
(68, 'ACA0118', 15, 25, 'MISMATCH', '2026-01-24 14:06:57', 0),
(69, 'ACA0118', 15, 32, 'MISMATCH', '2026-01-24 14:07:23', 0),
(70, 'ACA0118', 15, 16, 'MATCH', '2026-01-24 14:07:55', 0),
(71, 'ACA0118', 15, 18, 'MISMATCH', '2026-01-24 14:08:53', 0),
(72, 'ACA0118', 25, 32, 'MISMATCH', '2026-02-03 10:12:26', 0),
(73, 'ACA0118', 21, 32, 'MISMATCH', '2026-02-17 06:49:25', 0),
(74, 'ACA0118', 21, 32, 'MISMATCH', '2026-02-17 06:49:58', 0),
(75, 'ACA0118', 21, 32, 'MISMATCH', '2026-02-17 06:51:47', 0),
(76, 'ACA0118', 21, 16, 'MISMATCH', '2026-02-17 06:52:08', 0),
(77, 'ACA0118', 21, 7, 'MISMATCH', '2026-02-17 06:54:55', 0),
(78, 'ACA0118', 21, 7, 'MISMATCH', '2026-02-17 07:03:27', 0),
(79, 'ACA0118', 25, 32, 'MISMATCH', '2026-02-24 02:44:49', 0),
(80, 'ACA0118', 25, 32, 'MISMATCH', '2026-02-24 02:45:22', 0);

-- --------------------------------------------------------

--
-- Table structure for table `room_camera_mapping`
--

CREATE TABLE `room_camera_mapping` (
  `id` int(11) NOT NULL,
  `room_name` varchar(50) NOT NULL,
  `camera_id` varchar(50) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_camera_mapping`
--

INSERT INTO `room_camera_mapping` (`id`, `room_name`, `camera_id`, `updated_by`, `updated_at`) VALUES
(2, 'Classroom 101', 'rtsp://192.168.1.101/stream', 1, '2026-01-17 15:27:06'),
(3, 'Lab 2', 'CAM_LAB_002', 1, '2026-01-17 15:27:06'),
(4, 'Seminar Hall', 'CAM_SEM_01', 1, '2026-01-17 15:27:06'),
(13, 't2', 'CAM_t2', NULL, '2026-01-18 06:16:25'),
(16, 'P. Kumaravel', 'CAM_PKumaravel', NULL, '2026-01-18 06:32:26'),
(18, 'M Kalaimani', 'CAM_MKalaimani', NULL, '2026-01-18 06:32:26'),
(20, 'P. Vennila Devi', 'CAM_PVennilaDevi', NULL, '2026-01-18 06:32:26'),
(21, 'V.Renu', 'CAM_VRenu', NULL, '2026-01-18 06:32:26'),
(22, 'Dr.K. KALA K', 'CAM_DrKKALAK', NULL, '2026-01-18 06:32:26'),
(23, 'Raghavi Suresh', 'CAM_RaghaviSuresh', NULL, '2026-01-18 06:32:26'),
(24, 'R.Ramadevi .', 'CAM_RRamadevi', NULL, '2026-01-18 06:32:26'),
(25, 'Shalupriya M', 'CAM_ShalupriyaM', NULL, '2026-01-18 06:32:26'),
(28, 'Ashmitha K', 'CAM_AshmithaK', NULL, '2026-01-18 06:32:26'),
(36, 'DR S RADHIKA .', 'CAM_DRSRADHIKA', NULL, '2026-01-18 06:32:26'),
(37, 'Vidhya S', 'CAM_VidhyaS', NULL, '2026-01-18 06:32:26'),
(38, 'VIRUSHABADOSS S', 'CAM_VIRUSHABADOSSS', NULL, '2026-01-18 06:32:26'),
(42, 'KARPAGAM V', 'CAM_KARPAGAMV', NULL, '2026-01-18 06:32:26'),
(43, 'Parthipan V', 'CAM_ParthipanV', NULL, '2026-01-18 06:32:26'),
(44, 'naren kumar', 'CAM_narenkumar', NULL, '2026-01-18 06:32:26'),
(47, 'Balamaheswari K', 'CAM_BalamaheswariK', NULL, '2026-01-18 06:32:26'),
(48, 'Aravindan M', 'CAM_AravindanM', NULL, '2026-01-18 06:32:26'),
(50, 'DR A SELVAKUMAR', 'CAM_DRASELVAKUMAR', NULL, '2026-01-18 06:32:26'),
(51, 'DR.S.Padmakala', 'CAM_DRSPadmakala', NULL, '2026-01-18 06:32:26'),
(52, 'Godvin Mani S', 'CAM_GodvinManiS', NULL, '2026-01-18 06:32:26'),
(53, 'Barath R', 'CAM_BarathR', NULL, '2026-01-18 06:32:26'),
(54, 'Jeni Gracia RC', 'CAM_JeniGraciaRC', NULL, '2026-01-18 06:32:26'),
(55, 'Vinuja G', 'CAM_VinujaG', NULL, '2026-01-18 06:32:26'),
(56, 'Aruna S K', 'CAM_ArunaSK', NULL, '2026-01-18 06:32:26'),
(57, 'Irin Loretta G', 'CAM_IrinLorettaG', NULL, '2026-01-18 06:32:26'),
(60, 'K.V.KANIMOZHI', 'CAM_KVKANIMOZHI', NULL, '2026-01-18 06:32:26'),
(61, 'DR.C.ROHITHBHAT', 'CAM_DRCROHITHBHAT', NULL, '2026-01-18 06:32:26'),
(62, 'Dr. C. Anitha', 'CAM_DrCAnitha', NULL, '2026-01-18 06:32:26'),
(63, 'Latha', 'CAM_Latha', NULL, '2026-01-18 06:32:26'),
(65, 'Dr. Selvaraju P', 'CAM_DrSelvarajuP', NULL, '2026-01-18 06:32:26'),
(66, 'S Sankar', 'CAM_SSankar', NULL, '2026-01-18 06:32:26'),
(67, 'Deepa N', 'CAM_DeepaN', NULL, '2026-01-18 06:32:26'),
(68, 'Divya K', 'CAM_DivyaK', NULL, '2026-01-18 06:32:26'),
(69, 'Murali N', 'CAM_MuraliN', NULL, '2026-01-18 06:32:26'),
(70, 'N Poongavanam', 'CAM_NPoongavanam', NULL, '2026-01-18 06:32:26'),
(71, 'DR R SUGUMAR', 'CAM_DRRSUGUMAR', NULL, '2026-01-18 06:32:26'),
(72, 'DR K ANBAZHAGAN', 'CAM_DRKANBAZHAGAN', NULL, '2026-01-18 06:32:26'),
(73, 'DR SURENDRAN R', 'CAM_DRSURENDRANR', NULL, '2026-01-18 06:32:26'),
(76, 'Dr.P.V.PRAMILA', 'CAM_DrPVPRAMILA', NULL, '2026-01-18 06:32:26'),
(77, 'Dr.Sarasu R', 'CAM_DrSarasuR', NULL, '2026-01-18 06:32:26'),
(78, 'DR S S ARUMUGAM', 'CAM_DRSSARUMUGAM', NULL, '2026-01-18 06:32:26'),
(80, 'SHAKILA M', 'CAM_SHAKILAM', NULL, '2026-01-18 06:32:26'),
(81, 'DR U ARUL', 'CAM_DRUARUL', NULL, '2026-01-18 06:32:26'),
(84, 'Fahad Iqbal', 'CAM_FahadIqbal', NULL, '2026-01-18 06:32:26'),
(87, 'Vivek Balaji K', 'CAM_VivekBalajiK', NULL, '2026-01-18 06:32:26'),
(88, 'Yuvaraj S', 'CAM_YuvarajS', NULL, '2026-01-18 06:32:26'),
(90, 'Faculty Name', 'CAM_FacultyName', NULL, '2026-01-18 06:32:26'),
(93, 'MALARKODI K', 'CAM_MALARKODIK', NULL, '2026-01-18 06:32:26'),
(96, 'Sathya J', 'CAM_SathyaJ', NULL, '2026-01-18 06:32:26'),
(97, 'KAVIYA K', 'CAM_KAVIYAK', NULL, '2026-01-18 06:32:26'),
(98, 'Dr.Sivaram M', 'CAM_DrSivaramM', NULL, '2026-01-18 06:32:26'),
(104, 'Mr.R.Yuvaraj', 'CAM_MrRYuvaraj', NULL, '2026-01-18 06:32:26'),
(105, 'Dr Anbuselvan N', 'CAM_DrAnbuselvanN', NULL, '2026-01-18 06:32:26'),
(107, 'DR V NAGARAJU .', 'CAM_DRVNAGARAJU', NULL, '2026-01-18 06:32:26'),
(108, 'SAJIV G', 'CAM_SAJIVG', NULL, '2026-01-18 06:32:26'),
(109, 'DR ANANDAN P', 'CAM_DRANANDANP', NULL, '2026-01-18 06:32:26'),
(110, 'DR.A.RAJA', 'CAM_DRARAJA', NULL, '2026-01-18 06:32:26'),
(111, 'Raja M', 'CAM_RajaM', NULL, '2026-01-18 06:32:27'),
(112, 'DR G MANIKANDAN', 'CAM_DRGMANIKANDAN', NULL, '2026-01-18 06:32:27'),
(113, 'Rajesh A', 'CAM_RajeshA', NULL, '2026-01-18 06:32:27'),
(114, 'Dr.Suresh S', 'CAM_DrSureshS', NULL, '2026-01-18 06:32:27'),
(115, 'Dr.NIRMALA P', 'CAM_DrNIRMALAP', NULL, '2026-01-18 06:32:27'),
(118, 'SANTHOSHKUMAR T', 'CAM_SANTHOSHKUMART', NULL, '2026-01-18 06:32:27'),
(119, 'Dr. A Alwinstar', 'CAM_DrAAlwinstar', NULL, '2026-01-18 06:32:27'),
(120, 'Sriabisha R', 'CAM_SriabishaR', NULL, '2026-01-18 06:32:27'),
(121, 'A Manimaran', 'CAM_AManimaran', NULL, '2026-01-18 06:32:27'),
(122, 'MADHUSUNDAR N', 'CAM_MADHUSUNDARN', NULL, '2026-01-18 06:32:27'),
(123, 'K Sumathy', 'CAM_KSumathy', NULL, '2026-01-18 06:32:27'),
(124, 'R. Ashok', 'CAM_RAshok', NULL, '2026-01-18 06:32:27'),
(127, 'Muthuselvan B', 'CAM_MuthuselvanB', NULL, '2026-01-18 06:32:27'),
(128, 'Dr. M.Prakash', 'CAM_DrMPrakash', NULL, '2026-01-18 06:32:27'),
(129, 'Dr.Amudha B', 'CAM_DrAmudhaB', NULL, '2026-01-18 06:32:27'),
(130, 'Libin Bright JM', 'CAM_LibinBrightJM', NULL, '2026-01-18 06:32:27'),
(131, 'DR R REVATHI', 'CAM_DRRREVATHI', NULL, '2026-01-18 06:32:27'),
(132, 'DR D IRANIAN .', 'CAM_DRDIRANIAN', NULL, '2026-01-18 06:32:27'),
(135, 'Dr.Kumar T R K', 'CAM_DrKumarTRK', NULL, '2026-01-18 06:32:27'),
(139, 'DR M KANNAN', 'CAM_DRMKANNAN', NULL, '2026-01-18 06:32:27'),
(141, 'M.Lavanya', 'CAM_MLavanya', NULL, '2026-01-18 06:32:27'),
(142, 'N Devendran', 'CAM_NDevendran', NULL, '2026-01-18 06:32:27'),
(144, 'VINOTHINI J', 'CAM_VINOTHINIJ', NULL, '2026-01-18 06:32:27'),
(146, 'Swetha Shree R', 'CAM_SwethaShreeR', NULL, '2026-01-18 06:32:27'),
(147, 'Moogambigai S', 'CAM_MoogambigaiS', NULL, '2026-01-18 06:32:27'),
(148, 'ASHWINI V', 'CAM_ASHWINIV', NULL, '2026-01-18 06:32:27'),
(149, 'GEETHA R', 'CAM_GEETHAR', NULL, '2026-01-18 06:32:27'),
(150, 'Thamarai P', 'CAM_ThamaraiP', NULL, '2026-01-18 06:32:27'),
(152, 'Mr.Arulvel R', 'CAM_MrArulvelR', NULL, '2026-01-18 06:32:27'),
(153, 'Dr V Manikandan', 'CAM_DrVManikandan', NULL, '2026-01-18 06:32:27'),
(154, 'Nesteena K N', 'CAM_NesteenaKN', NULL, '2026-01-18 06:32:27'),
(156, 'P P Vilasini', 'CAM_PPVilasini', NULL, '2026-01-18 06:32:27'),
(157, 'ANAND R', 'CAM_ANANDR', NULL, '2026-01-18 06:32:27'),
(161, 'Meganathan E', 'CAM_MeganathanE', NULL, '2026-01-18 06:32:27'),
(163, 'Rajagopal K', 'CAM_RajagopalK', NULL, '2026-01-18 06:32:27'),
(165, 'Dr.Sangeetha T', 'CAM_DrSangeethaT', NULL, '2026-01-18 06:32:27'),
(166, 'Jothi Sri', 'CAM_JothiSri', NULL, '2026-01-18 06:32:27'),
(168, 'Dr. Anbalagan E', 'CAM_DrAnbalaganE', NULL, '2026-01-18 06:32:27'),
(169, 'Senthil Kumar R', 'CAM_SenthilKumarR', NULL, '2026-01-18 06:32:27'),
(170, 'Yuvarani R', 'CAM_YuvaraniR', NULL, '2026-01-18 06:32:27'),
(171, 'Balaji S', 'CAM_BalajiS', NULL, '2026-01-18 06:32:27'),
(174, 'Dr Hemavathi R', 'CAM_DrHemavathiR', NULL, '2026-01-18 06:32:27'),
(176, 'Chalini G R', 'CAM_ChaliniGR', NULL, '2026-01-18 06:32:27'),
(177, 'Sivabalan R', 'CAM_SivabalanR', NULL, '2026-01-18 06:32:27'),
(178, 'Jayasudha V', 'CAM_JayasudhaV', NULL, '2026-01-18 06:32:27'),
(179, 'S.LOGANAYAGI', 'CAM_SLOGANAYAGI', NULL, '2026-01-18 06:32:27'),
(180, 'SARANNIYA S', 'CAM_SARANNIYAS', NULL, '2026-01-18 06:32:27'),
(182, 'MATHIVANAN P', 'CAM_MATHIVANANP', NULL, '2026-01-18 06:32:27'),
(183, 'Dr.K.Thinakaran', 'CAM_DrKThinakaran', NULL, '2026-01-18 06:32:27'),
(186, 'E Monika', 'CAM_EMonika', NULL, '2026-01-18 06:32:27'),
(187, 'Dr. G.MICHAEL', 'CAM_DrGMICHAEL', NULL, '2026-01-18 06:32:27'),
(189, 'DR R BHAVANI', 'CAM_DRRBHAVANI', NULL, '2026-01-18 06:32:27'),
(190, 'Dr.Sairam A', 'CAM_DrSairamA', NULL, '2026-01-18 06:32:27'),
(191, 'Dr.M.RAJASEKAR', 'CAM_DrMRAJASEKAR', NULL, '2026-01-18 06:32:27'),
(192, 'Anitha G', 'CAM_AnithaG', NULL, '2026-01-18 06:32:27'),
(193, 'ARUL RAJ A M', 'CAM_ARULRAJAM', NULL, '2026-01-18 06:32:27'),
(194, 'Mr.K. Logu', 'CAM_MrKLogu', NULL, '2026-01-18 06:32:27'),
(198, 'Dr.A.Gayathri', 'CAM_DrAGayathri', NULL, '2026-01-18 06:32:27'),
(199, 'Akshaya K', 'CAM_AkshayaK', NULL, '2026-01-18 06:32:27'),
(201, 'CALEB S', 'CAM_CALEBS', NULL, '2026-01-18 06:32:27'),
(202, 'Dr.Porkodi V', 'CAM_DrPorkodiV', NULL, '2026-01-18 06:32:27'),
(204, 'Dr.Anakath A S', 'CAM_DrAnakathAS', NULL, '2026-01-18 06:32:28'),
(205, 'Smitha G L', 'CAM_SmithaGL', NULL, '2026-01-18 06:32:28'),
(206, 'Dr.Moorthy A', 'CAM_DrMoorthyA', NULL, '2026-01-18 06:32:28'),
(208, 'Venkatraman M', 'CAM_VenkatramanM', NULL, '2026-01-18 06:32:28'),
(209, 'JEEVASHRI B', 'CAM_JEEVASHRIB', NULL, '2026-01-18 06:32:28'),
(211, 'Dr.S.GOMATHI', 'CAM_DrSGOMATHI', NULL, '2026-01-18 06:32:28'),
(212, 'Dr.Murali P', 'CAM_DrMuraliP', NULL, '2026-01-18 06:32:28'),
(213, 'Dr. Jayandhi G', 'CAM_DrJayandhiG', NULL, '2026-01-18 06:32:28'),
(214, 'Dr. ALMAS BEGUM', 'CAM_DrALMASBEGUM', NULL, '2026-01-18 06:32:28'),
(215, 'Dr.Sarala V', 'CAM_DrSaralaV', NULL, '2026-01-18 06:32:28'),
(216, 'Manikandan T', 'CAM_ManikandanT', NULL, '2026-01-18 06:32:28'),
(218, 'Jayanthi S', 'CAM_JayanthiS', NULL, '2026-01-18 06:32:28'),
(219, 'Ezhil Grace A', 'CAM_EzhilGraceA', NULL, '2026-01-18 06:32:28'),
(220, 'Saranya', 'CAM_Saranya', NULL, '2026-01-18 06:32:28'),
(222, 'Divya Ramesh', 'CAM_DivyaRamesh', NULL, '2026-01-18 06:32:28'),
(223, 'Dass P', 'CAM_DassP', NULL, '2026-01-18 06:32:28'),
(228, 'Dr. Kamatchi S', 'CAM_DrKamatchiS', NULL, '2026-01-18 06:32:28'),
(229, 'RAJMOHAN V', 'CAM_RAJMOHANV', NULL, '2026-01-18 06:32:28'),
(230, 'SHEELA D', 'CAM_SHEELAD', NULL, '2026-01-18 06:32:28'),
(233, 'Dr. Puviarasi R', 'CAM_DrPuviarasiR', NULL, '2026-01-18 06:32:28'),
(236, 'Dr.B.T.GEETHA', 'CAM_DrBTGEETHA', NULL, '2026-01-18 06:32:28'),
(237, 'Bharathiraja M', 'CAM_BharathirajaM', NULL, '2026-01-18 06:32:28'),
(239, 'Sowmya R', 'CAM_SowmyaR', NULL, '2026-01-18 06:32:28'),
(240, 'NANDHINI T J', 'CAM_NANDHINITJ', NULL, '2026-01-18 06:32:28'),
(241, 'Sivagami S', 'CAM_SivagamiS', NULL, '2026-01-18 06:32:28'),
(244, 'Dr. K Senthil', 'CAM_DrKSenthil', NULL, '2026-01-18 06:32:28'),
(245, 'Ashok R', 'CAM_AshokR', NULL, '2026-01-18 06:32:28'),
(246, 'Rajesh kumar.D', 'CAM_RajeshkumarD', NULL, '2026-01-18 06:32:28'),
(247, 'A Vengatesan', 'CAM_AVengatesan', NULL, '2026-01-18 06:32:28'),
(251, 'Dr Balaji R', 'CAM_DrBalajiR', NULL, '2026-01-18 06:32:28'),
(252, 'Dr.Manjula L', 'CAM_DrManjulaL', NULL, '2026-01-18 06:32:28'),
(253, 'Dr.Vanaja R', 'CAM_DrVanajaR', NULL, '2026-01-18 06:32:28'),
(254, 'Dr.Ramesh A', 'CAM_DrRameshA', NULL, '2026-01-18 06:32:28'),
(257, 'Dr.Kavitha D', 'CAM_DrKavithaD', NULL, '2026-01-18 06:32:28'),
(258, 'Dr Balapriya R', 'CAM_DrBalapriyaR', NULL, '2026-01-18 06:32:28'),
(261, 'Sudar mozhi K', 'CAM_SudarmozhiK', NULL, '2026-01-18 06:32:28'),
(262, 'sc 301', 'CAM_01', 1, '2026-01-24 08:12:30');

-- --------------------------------------------------------

--
-- Table structure for table `scheduled_reports`
--

CREATE TABLE `scheduled_reports` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `frequency` enum('DAILY','WEEKLY','MONTHLY') NOT NULL DEFAULT 'WEEKLY',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `faculty_id` int(11) NOT NULL,
  `session_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `status` enum('ONGOING','COMPLETED','CANCELLED') DEFAULT 'ONGOING',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `course_id`, `room_id`, `faculty_id`, `session_date`, `start_time`, `end_time`, `status`, `created_at`) VALUES
(2, 44, 1, 3, '2026-01-24', '00:00:00', '23:59:59', '', '2026-01-24 07:52:56');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(50) NOT NULL,
  `setting_value` text NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `updated_at`) VALUES
(1, 'ai_confidence_threshold', '32', '2026-02-03 10:09:28'),
(2, 'admin_email', 'admin@classvision.ai', '2026-01-17 09:33:18'),
(4, 'ai_face_threshold', '50', '2026-01-23 12:48:20'),
(5, 'ai_anomaly_threshold', '60', '2026-01-23 12:48:20');

-- --------------------------------------------------------

--
-- Table structure for table `timetables`
--

CREATE TABLE `timetables` (
  `id` int(11) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `file_path` text NOT NULL,
  `week_start_date` date DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `timetables`
--

INSERT INTO `timetables` (`id`, `uploaded_by`, `file_path`, `week_start_date`, `uploaded_at`) VALUES
(1, 7, 'C:\\xampp\\htdocs\\classvision\\api\\coordinator/../uploads/timetables/1768716265_timetable_1768716265508.csv', NULL, '2026-01-18 06:04:25'),
(2, 7, 'C:\\xampp\\htdocs\\classvision\\api\\coordinator/../uploads/timetables/1768716582_timetable_1768716581625.csv', NULL, '2026-01-18 06:09:42'),
(3, 7, 'C:\\xampp\\htdocs\\classvision\\api\\coordinator/../uploads/timetables/1768716985_timetable_1768716984907.csv', NULL, '2026-01-18 06:16:25'),
(4, 7, 'C:\\xampp\\htdocs\\classvision\\api\\coordinator/../uploads/timetables/1768717945_timetable_1768717945647.csv', NULL, '2026-01-18 06:32:25'),
(5, 7, 'C:\\xampp\\htdocs\\classvision\\api\\coordinator/../uploads/timetables/1768719560_timetable_1768719559703.csv', NULL, '2026-01-18 06:59:20'),
(6, 1, 'C:\\xampp\\htdocs\\classvision\\api\\coordinator/../uploads/timetables/1769241877_Room_allocation_-_July_2024.csv', NULL, '2026-01-24 08:04:37');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `reg_no` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('FACULTY','COORDINATOR','ADMIN') NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `mobile` varchar(15) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `institution_name` varchar(150) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'PENDING',
  `profile_pic` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `reg_no`, `name`, `email`, `role`, `password`, `created_at`, `mobile`, `department`, `institution_name`, `status`, `profile_pic`) VALUES
(1, 'SSETS-ADM01', 'System Admin', NULL, 'ADMIN', '$2y$10$RQfuKfzxiBX1uOXkp03XOeKPuZqbbyqO7aK62YJMP2fXixjlQr.da', '2025-12-20 11:28:31', NULL, NULL, NULL, 'REJECTED', NULL),
(2, 'SSETS-COO01', 'Academic Coordinator', NULL, 'COORDINATOR', '$2y$10$pV4jUtsqiwELsycmSuX4h.hE0oJrFKPXVNidydBzBFmZnQ1g1FxSW', '2025-12-20 11:28:31', NULL, NULL, NULL, 'REJECTED', NULL),
(3, 'SSETS-FAC01', 'Faculty User', NULL, 'FACULTY', '$2y$10$AcozfuQangss1MN63hTEkei4wfu/Irixe7g.YlgFUGagxpORPACq6', '2025-12-20 11:28:31', NULL, NULL, NULL, 'REJECTED', NULL),
(4, 'SSETS-NEW01', 'Jawahar B R', NULL, 'FACULTY', '$2y$10$hImMMcyhE/QdJHEKzaZj7.vcA/wfQ7fCHvP0Gjkv.tt5RfBjSIt/K', '2025-12-20 12:06:40', NULL, NULL, NULL, 'REJECTED', NULL),
(5, 'SSETSCS12', 'Jawahar', 'jawaharbr32.sse@saveetha.com', 'ADMIN', '$2y$10$CD9uLN70PhlFjG3vZG4cbOCH3gfDgtV6GNK3FoVrncUrLODNG3ooG', '2026-01-17 09:25:02', '7092604630', 'IT', 'SSE', 'ACTIVE', 'storage/profile_pics/user_5_1769181477.jpg'),
(6, 'SSETSIT12', 'Rama', NULL, 'COORDINATOR', '$2y$10$DLX07ee7bCK3zagOfOVJTefnMfpMYM6mO5an1d1WpK5r4FThK/r.W', '2026-01-17 09:42:01', '9941239540', 'IT', 'SSE', 'ACTIVE', NULL),
(7, 'SSETSCS30', 'Dr. Krithiga', NULL, 'COORDINATOR', '$2y$10$lkcBQ0uI5xZLp/XDEOFacu6TnpBns71AaD/r5ZDOrdaMmFn88IdCG', '2026-01-17 14:37:06', '9360411634', 'IT', 'SSE', 'ACTIVE', NULL),
(8, 'SSETSCSE14', 'Dr Ashok Kumar', 'ashok21.sse@saveetha.com', 'FACULTY', '$2y$10$9yDkA1KzxkUzVpopDVZZduFVfHKwpZlA6XghauS4ok8b3jyn.vgoS', '2026-01-18 10:03:39', '\n9094921720', 'AI DS', 'SSE', 'ACTIVE', NULL),
(9, 'SSETSCSE21', 'Suresh Kumar', NULL, 'FACULTY', '$2y$10$P6RuBXACMOMN9H6WMOgjEu4Ph/RupQluQx7QROx6Lu18z58840zaO', '2026-01-18 13:55:30', '9094921725', 'CSE', 'Simats Engineering', 'ACTIVE', NULL),
(10, 'SSETSIT001', 'Vimal Priyan', NULL, 'FACULTY', '$2y$10$e4yoeN8Ipp8Fj2iRMpFAq.TOvzCznnel1CyDkJqYyDdaCExIqRv2O', '2026-01-18 13:56:20', '8807412658', 'AI ML', 'SIMATS ENGINEERING', 'ACTIVE', NULL),
(11, 'SSETSCSE120', 'Bharath', NULL, 'COORDINATOR', '$2y$10$Fgcf1yvXYZ2Jt40gQIU/A.bT/7/tAUYjfQpd48p7x.T7eBU6o22MG', '2026-01-19 07:59:57', '6381777410', 'IT', 'SSE', 'REJECTED', NULL),
(12, 'SSETSCS123', 'Ms dhoni', 'mathidbanu04@saveetha.com', 'COORDINATOR', '$2y$10$b.h/T2qmfL/zTKGXJUXr0e./bqlWyFZ099.SAUq6U2Ftt6wrWBCO6', '2026-01-20 10:47:36', '99412395495', 'IT', 'SSE', 'ACTIVE', NULL),
(13, 'SSETSCSE20', 'Dr Cyril Robinson', 'cyril1121.sse@saveetha.com', 'FACULTY', '$2y$10$V9WZJp3ywgHOi19sMVDoUOuuD/zt5mKJxpvVr5tqcUPH0ok.YgczK', '2026-01-22 14:45:02', '8015212604', 'IT', 'SSE', 'PENDING', NULL),
(14, 'SSETSCS12345', 'Jawahar BRJ', 'jawahar.br@saveetha.com', 'FACULTY', '$2y$10$Qk/MWabCccF4ndfrKEnlEOcxB.4JpPqSINLn242L6VCcDBM/q/RO.', '2026-01-23 14:43:50', '9876543210', 'IT', 'Saveetha Engineering College', 'ACTIVE', NULL),
(15, 'SSETSCS21', 'Ravichandran', 'jawaharbr1143.sse@saveetha.com', 'ADMIN', '$2y$10$M2MJ6rsK0tXEjYDGGhDp.uwmO8lOIcqe7D2JHEOeLCD.wposttYuS', '2026-01-24 14:04:07', '9941239541', 'IT', 'SSE', 'ACTIVE', NULL),
(16, 'SSETSCS12346', 'Jawahar BRA', 'jawahae.br@saveetha.com', 'FACULTY', '$2y$10$gLnA0t7htnEQVQ4oXIdbqu707WySwiRzh/bcj.9zHliyAZ9duPWnS', '2026-02-03 03:30:16', '9876543212', 'IT', 'Saveetha Engineering College', 'ACTIVE', NULL),
(17, 'SSETSAIDS300', 'Srikanth', 'srikath12.sse@saveetha.com', 'ADMIN', '$2y$10$GRuPgbxkRuI/R/Fafrk4QuqrVZmJKStgBngin9ABwDFHoDaHHSZga', '2026-02-17 04:40:15', '99412314560', 'AIDS', 'SSE', 'ACTIVE', NULL),
(18, 'SSETSCS123115', 'Jawahar BJ', 'jawahar.ar@saveetha.com', 'FACULTY', '$2y$10$PMW0SpWP8VlAZiKxqrytweARKK0sq/jHc/iwNwnx9pfBHHleTz9VW', '2026-02-22 12:22:11', '9876543220', 'IT', 'Saveetha Engineering College', 'PENDING', NULL),
(19, 'SSETSCS111345', 'Jawahar BRJ', 'jawahar.bq@saveetha.com', 'FACULTY', '$2y$10$GT2U./G.jSSHgpFMCP4MweNCZNN4kt5swcn0nPCuZq5JbzGQ/zYOS', '2026-02-22 12:31:17', '98765422210', 'IT', 'Saveetha Engineering College', 'PENDING', NULL),
(20, 'SSETSAIDS1141', 'anbu', 'anbusezhiyan1141.sse@saveetha.com', 'ADMIN', '$2y$10$U/D3HwvOZVFrbpYVebLQTOzUdbNgHE6OtJVbxc3K0ATcPqMLTvnh2', '2026-02-24 07:45:49', '9941239546', 'IT', 'SSE', 'ACTIVE', NULL),
(21, 'SSETSCS001345', 'Jawahar RJ', 'jawahar.bk@saveetha.com', 'FACULTY', '$2y$10$WSFwze0/egcifJjQEEv5MOQFqEliQOJlglN6gRDQF/56daTygXTja', '2026-02-24 07:52:23', '987654210', 'IT', 'Saveetha Engineering College', 'PENDING', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ai_results`
--
ALTER TABLE `ai_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_ai_manual` (`manual_attendance_id`);

--
-- Indexes for table `cctv_media`
--
ALTER TABLE `cctv_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coordinator_id` (`coordinator_id`);

--
-- Indexes for table `help_requests`
--
ALTER TABLE `help_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `manual_attendance`
--
ALTER TABLE `manual_attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faculty_id` (`faculty_id`);

--
-- Indexes for table `mismatch_logs`
--
ALTER TABLE `mismatch_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `room_camera_mapping`
--
ALTER TABLE `room_camera_mapping`
  ADD PRIMARY KEY (`id`),
  ADD KEY `updated_by` (`updated_by`);

--
-- Indexes for table `scheduled_reports`
--
ALTER TABLE `scheduled_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `timetables`
--
ALTER TABLE `timetables`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reg_no` (`reg_no`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `email_2` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ai_results`
--
ALTER TABLE `ai_results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `cctv_media`
--
ALTER TABLE `cctv_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=263;

--
-- AUTO_INCREMENT for table `help_requests`
--
ALTER TABLE `help_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `manual_attendance`
--
ALTER TABLE `manual_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `mismatch_logs`
--
ALTER TABLE `mismatch_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=469;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `room_camera_mapping`
--
ALTER TABLE `room_camera_mapping`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=263;

--
-- AUTO_INCREMENT for table `scheduled_reports`
--
ALTER TABLE `scheduled_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=195;

--
-- AUTO_INCREMENT for table `timetables`
--
ALTER TABLE `timetables`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ai_results`
--
ALTER TABLE `ai_results`
  ADD CONSTRAINT `fk_ai_manual` FOREIGN KEY (`manual_attendance_id`) REFERENCES `manual_attendance` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cctv_media`
--
ALTER TABLE `cctv_media`
  ADD CONSTRAINT `cctv_media_ibfk_1` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `help_requests`
--
ALTER TABLE `help_requests`
  ADD CONSTRAINT `help_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `manual_attendance`
--
ALTER TABLE `manual_attendance`
  ADD CONSTRAINT `manual_attendance_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `room_camera_mapping`
--
ALTER TABLE `room_camera_mapping`
  ADD CONSTRAINT `room_camera_mapping_ibfk_1` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `scheduled_reports`
--
ALTER TABLE `scheduled_reports`
  ADD CONSTRAINT `scheduled_reports_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `timetables`
--
ALTER TABLE `timetables`
  ADD CONSTRAINT `timetables_ibfk_1` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
