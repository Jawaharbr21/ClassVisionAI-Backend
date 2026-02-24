<?php
header("Content-Type: application/json");
require_once "../db.php";

// table_check (Self-healing)
$table = "CREATE TABLE IF NOT EXISTS system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255) NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
)";
$conn->query($table);

// Seed default values if empty
$defaults = [
    'ai_confidence_threshold' => '85',
    'ai_face_threshold' => '60',
    'ai_anomaly_threshold' => '75'
];

foreach ($defaults as $key => $val) {
    $conn->query("INSERT IGNORE INTO system_settings (setting_key, setting_value) VALUES ('$key', '$val')");
}

$query = "SELECT * FROM system_settings";
$result = $conn->query($query);

$settings = [];
while ($row = $result->fetch_assoc()) {
    $settings[$row['setting_key']] = $row['setting_value'];
}

echo json_encode(["status" => "success", "data" => $settings]);
?>
