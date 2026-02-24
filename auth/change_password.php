<?php
header("Content-Type: application/json");
require_once "../db.php";

$id = $_POST['id'] ?? '';
$old_password = $_POST['old_password'] ?? '';
$new_password = $_POST['new_password'] ?? '';

if (empty($id) || empty($old_password) || empty($new_password)) {
    echo json_encode(["status" => "error", "message" => "All fields required"]);
    exit;
}

// Verify old password
$query = "SELECT password FROM users WHERE id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("i", $id);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();

if (!$user || !password_verify($old_password, $user['password'])) {
    echo json_encode(["status" => "error", "message" => "Incorrect old password"]);
    exit;
}

// Password Strength Validation
if (strlen($new_password) < 7 || !preg_match('/[\W_]/', $new_password)) {
    echo json_encode(["status" => "error", "message" => "Password: Min 7 chars + special char"]);
    exit;
}

// Update new password
$hashed_password = password_hash($new_password, PASSWORD_DEFAULT);
$updateQuery = "UPDATE users SET password = ? WHERE id = ?";
$stmt = $conn->prepare($updateQuery);
$stmt->bind_param("si", $hashed_password, $id);

if ($stmt->execute()) {
    echo json_encode(["status" => "success", "message" => "Password changed successfully"]);
} else {
    echo json_encode(["status" => "error", "message" => "Failed to update password"]);
}
?>
