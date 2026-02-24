<?php
require 'db.php';

// Create system_settings table
$sql = "CREATE TABLE IF NOT EXISTS system_settings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(50) UNIQUE NOT NULL,
    setting_value TEXT NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
)";

if ($conn->query($sql) === TRUE) {
    echo "Table system_settings created successfully.\n";
    
    // Insert default values
    $sql_insert = "INSERT IGNORE INTO system_settings (setting_key, setting_value) VALUES 
                   ('ai_confidence_threshold', '40'),
                   ('admin_email', 'admin@classvision.ai')";
    
    if ($conn->query($sql_insert) === TRUE) {
        echo "Default settings inserted.\n";
    } else {
        echo "Error inserting settings: " . $conn->error . "\n";
    }

} else {
    echo "Error creating table: " . $conn->error . "\n";
}
?>
