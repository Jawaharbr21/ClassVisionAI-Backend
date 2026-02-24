<?php
header("Content-Type: application/json");
require_once "../db.php";

$data = json_decode(file_get_contents("php://input"), true);

if (!isset($data['user_id']) || !isset($data['email']) || !isset($data['frequency'])) {
    echo json_encode(["status" => "error", "message" => "Missing required fields"]);
    exit;
}

$user_id = $data['user_id'];
$email = $data['email'];
$frequency = $data['frequency'];

// Validation
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    echo json_encode(["status" => "error", "message" => "Invalid email format"]);
    exit;
}

if (!in_array($frequency, ['DAILY', 'WEEKLY', 'MONTHLY'])) {
    echo json_encode(["status" => "error", "message" => "Invalid frequency"]);
    exit;
}

// Check if user already has a schedule
$checkStmt = $conn->prepare("SELECT id FROM scheduled_reports WHERE user_id = ?");
$checkStmt->bind_param("i", $user_id);
$checkStmt->execute();
$result = $checkStmt->get_result();

if ($result->num_rows > 0) {
    // Update existing
    $stmt = $conn->prepare("UPDATE scheduled_reports SET email = ?, frequency = ? WHERE user_id = ?");
    $stmt->bind_param("ssi", $email, $frequency, $user_id);
} else {
    // Insert new
    $stmt = $conn->prepare("INSERT INTO scheduled_reports (user_id, email, frequency) VALUES (?, ?, ?)");
    $stmt->bind_param("iss", $user_id, $email, $frequency);
}

if ($stmt->execute()) {
    echo json_encode(["status" => "success", "message" => "Report schedule saved successfully"]);
} else {
    echo json_encode(["status" => "error", "message" => "Database error: " . $conn->error]);
}
?>
