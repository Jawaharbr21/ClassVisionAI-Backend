<?php
if (!isset($_FILES['image'])) {
    echo json_encode(["status"=>"error","message"=>"No image"]);
    exit;
}

$uploadDir = __DIR__ . "/../uploads/";
if (!is_dir($uploadDir)) mkdir($uploadDir, 0777, true);

$targetPath = $uploadDir . basename($_FILES["image"]["name"]);
move_uploaded_file($_FILES["image"]["tmp_name"], $targetPath);

// Fetch AI Confidence Threshold from System Settings
require_once "db.php";
$conf_query = "SELECT setting_value FROM system_settings WHERE setting_key = 'ai_confidence_threshold'";
$conf_result = $conn->query($conf_query);
$confidence = 40; // Default
if ($conf_result && $row = $conf_result->fetch_assoc()) {
    $confidence = intval($row['setting_value']);
}

// Use cURL to call the running Flask server instead of shell_exec (which blocks)
$ch = curl_init("http://127.0.0.1:5000/detect");
$data = [
    "image" => new CURLFile($targetPath),
    "confidence" => $confidence
];

curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, $data);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

$response = curl_exec($ch);

if (curl_errno($ch)) {
    echo json_encode(["status"=>"error", "message"=>"AI Server not running or unreachable: " . curl_error($ch)]);
} else {
    echo $response;
}
curl_close($ch);
