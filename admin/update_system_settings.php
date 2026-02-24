<?php
header("Content-Type: application/json");
require_once "../db.php";

$data = json_decode(file_get_contents("php://input"), true);

if (!$data) {
    echo json_encode(["status" => "error", "message" => "No data provided"]);
    exit;
}

$stmt = $conn->prepare("INSERT INTO system_settings (setting_key, setting_value) VALUES (?, ?) ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value)");

foreach ($data as $key => $val) {
    // Only allow specific keys for security (optional, but good practice)
    if (in_array($key, ['ai_confidence_threshold', 'ai_face_threshold', 'ai_anomaly_threshold'])) {
        $val_str = strval($val);
        $stmt->bind_param("ss", $key, $val_str);
        $stmt->execute();
    }
}

echo json_encode(["status" => "success", "message" => "Settings updated"]);
?>
