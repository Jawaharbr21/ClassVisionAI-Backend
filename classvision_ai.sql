-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 06, 2026 at 05:27 AM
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
(6, 1, 'IT301', 'IMAGE', 'C:/xampp/htdocs/classvision/storage/cctv_images/1766246658_cctv-image.png', '2025-12-20 16:04:18');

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

-- --------------------------------------------------------

--
-- Table structure for table `manual_attendance`
--

CREATE TABLE `manual_attendance` (
  `id` int(11) NOT NULL,
  `faculty_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `course_code` varchar(20) NOT NULL,
  `manual_count` int(11) NOT NULL,
  `attendance_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manual_attendance`
--

INSERT INTO `manual_attendance` (`id`, `faculty_id`, `course_id`, `room_id`, `course_code`, `manual_count`, `attendance_date`, `created_at`) VALUES
(1, 3, 0, 0, 'IT301', 30, '2025-12-20', '2025-12-20 12:27:49'),
(2, 3, 0, 0, 'IT301', 30, '2025-12-20', '2025-12-20 14:56:31'),
(3, 3, 0, 0, 'ITA301', 42, '2025-12-20', '2025-12-20 16:14:04'),
(4, 3, 0, 0, 'ITA301', 42, '2025-12-20', '2025-12-20 16:56:53'),
(5, 3, 0, 0, 'ITA301', 42, '2026-01-04', '2026-01-04 07:52:08'),
(6, 3, 0, 0, 'ITA301', 42, '2026-01-04', '2026-01-04 07:59:38'),
(7, 3, 0, 0, 'ITA301', 42, '2026-01-04', '2026-01-04 08:01:44');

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
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `course_code`, `faculty_count`, `ai_count`, `status`, `generated_at`) VALUES
(1, 'ITA301', 42, 40, 'MISMATCH', '2025-12-20 17:10:50');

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

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `reg_no` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` enum('FACULTY','COORDINATOR','ADMIN') NOT NULL,
  `password` varchar(255) NOT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `institution_name` varchar(150) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'PENDING',
  `profile_pic` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `reg_no`, `name`, `role`, `password`, `created_at`) VALUES
(1, 'SSETS-ADM01', 'System Admin', 'ADMIN', '$2y$10$RQfuKfzxiBX1uOXkp03XOeKPuZqbbyqO7aK62YJMP2fXixjlQr.da', '2025-12-20 11:28:31'),
(2, 'SSETS-COO01', 'Academic Coordinator', 'COORDINATOR', '$2y$10$pV4jUtsqiwELsycmSuX4h.hE0oJrFKPXVNidydBzBFmZnQ1g1FxSW', '2025-12-20 11:28:31'),
(3, 'SSETS-FAC01', 'Faculty User', 'FACULTY', '$2y$10$wH9lZKq4ZP9b3VZKkX0G4eKJ6Kk2pY4zP6p0dRk8pQ3xU5gM1Xx0e', '2025-12-20 11:28:31'),
(4, 'SSETS-NEW01', 'Jawahar B R', 'FACULTY', '$2y$10$hImMMcyhE/QdJHEKzaZj7.vcA/wfQ7fCHvP0Gjkv.tt5RfBjSIt/K', '2025-12-20 12:06:40');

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
-- Indexes for table `manual_attendance`
--
ALTER TABLE `manual_attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faculty_id` (`faculty_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `mismatch_logs`
--
ALTER TABLE `mismatch_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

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
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`);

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
  ADD UNIQUE KEY `reg_no` (`reg_no`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ai_results`
--
ALTER TABLE `ai_results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cctv_media`
--
ALTER TABLE `cctv_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `manual_attendance`
--
ALTER TABLE `manual_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `mismatch_logs`
--
ALTER TABLE `mismatch_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `room_camera_mapping`
--
ALTER TABLE `room_camera_mapping`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `timetables`
--
ALTER TABLE `timetables`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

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
-- Constraints for table `timetables`
--
ALTER TABLE `timetables`
  ADD CONSTRAINT `timetables_ibfk_1` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
