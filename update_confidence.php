<?php
include "db.php";

$key = 'ai_confidence_threshold';
$value = '25';

// Check if exists
$check = $conn->query("SELECT * FROM system_settings WHERE setting_key = '$key'");
if ($check->num_rows > 0) {
    $conn->query("UPDATE system_settings SET setting_value = '$value' WHERE setting_key = '$key'");
    echo "Updated existing setting '$key' to '$value'.\n";
} else {
    $conn->query("INSERT INTO system_settings (setting_key, setting_value) VALUES ('$key', '$value')");
    echo "Inserted new setting '$key' = '$value'.\n";
}

$conn->close();
?>
