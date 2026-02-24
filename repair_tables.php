<?php
require 'db.php';

echo "Starting Database Repair...\n";

// 1. Create system_settings
$sql_settings = "CREATE TABLE IF NOT EXISTS system_settings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(50) UNIQUE NOT NULL,
    setting_value TEXT NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci";

if ($conn->query($sql_settings) === TRUE) {
    echo "[OK] Table 'system_settings' check/create.\n";
    
    // Insert defaults
    $sql_insert = "INSERT IGNORE INTO system_settings (setting_key, setting_value) VALUES 
                   ('ai_confidence_threshold', '40'),
                   ('admin_email', 'admin@classvision.ai')";
    if ($conn->query($sql_insert) === TRUE) {
        echo "[OK] Default settings verified.\n";
    }
} else {
    echo "[ERROR] 'system_settings': " . $conn->error . "\n";
}

// 2. Create mismatch_logs
$sql_logs = "CREATE TABLE IF NOT EXISTS mismatch_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    class_id VARCHAR(50) NOT NULL,
    camera_id VARCHAR(50) DEFAULT NULL,
    detected_count INT NOT NULL,
    marked_count INT NOT NULL,
    mismatch_type VARCHAR(20) DEFAULT 'MISMATCH',
    snapshot_path TEXT DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci";

if ($conn->query($sql_logs) === TRUE) {
    echo "[OK] Table 'mismatch_logs' check/create.\n";
} else {
    echo "[ERROR] 'mismatch_logs': " . $conn->error . "\n";
}

// 3. Verify users table for profile_pic (Redundant double check)
$check_col = "SHOW COLUMNS FROM users LIKE 'profile_pic'";
$res = $conn->query($check_col);
if ($res && $res->num_rows == 0) {
    echo "[INFO] Adding profile_pic to users...\n";
    $conn->query("ALTER TABLE users ADD COLUMN profile_pic VARCHAR(255) DEFAULT NULL");
} else {
    echo "[OK] Table 'users' has profile_pic.\n";
}

echo "Database Repair Completed.\n";
?>
