<?php
require 'db.php';

// Drop if exists (since it's corrupt) - Wait, 'doesn't exist in engine' means we should DROP first usually?
// Actually 'doesn't exist in engine' often means the .frm exists but .ibd is gone.
// We should try DROP TABLE users; then CREATE it again.

$sql_create = "CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `reg_no` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` enum('FACULTY','COORDINATOR','ADMIN') NOT NULL,
  `password` varchar(255) NOT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `institution_name` varchar(150) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'PENDING',
  `profile_pic` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `reg_no` (`reg_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci";

$sql_insert = "INSERT INTO `users` (`id`, `reg_no`, `name`, `role`, `password`, `created_at`) VALUES
(1, 'SSETS-ADM01', 'System Admin', 'ADMIN', '$2y$10$RQfuKfzxiBX1uOXkp03XOeKPuZqbbyqO7aK62YJMP2fXixjlQr.da', '2025-12-20 11:28:31'),
(2, 'SSETS-COO01', 'Academic Coordinator', 'COORDINATOR', '$2y$10$pV4jUtsqiwELsycmSuX4h.hE0oJrFKPXVNidydBzBFmZnQ1g1FxSW', '2025-12-20 11:28:31'),
(3, 'SSETS-FAC01', 'Faculty User', 'FACULTY', '$2y$10$wH9lZKq4ZP9b3VZKkX0G4eKJ6Kk2pY4zP6p0dRk8pQ3xU5gM1Xx0e', '2025-12-20 11:28:31'),
(4, 'SSETS-NEW01', 'Jawahar B R', 'FACULTY', '$2y$10$hImMMcyhE/QdJHEKzaZj7.vcA/wfQ7fCHvP0Gjkv.tt5RfBjSIt/K', '2025-12-20 12:06:40')";

// Try dropping first to clear ghost tables
$conn->query("DROP TABLE IF EXISTS `users`");

if ($conn->query($sql_create) === TRUE) {
    echo "Table 'users' created successfully.\n";
    if ($conn->query($sql_insert) === TRUE) {
        echo "Default users inserted.\n";
    } else {
        echo "Error inserting users: " . $conn->error . "\n";
    }
} else {
    echo "Error creating table: " . $conn->error . "\n";
}
?>
