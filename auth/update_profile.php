<?php
header("Content-Type: application/json");
require_once "../db.php";

$json = file_get_contents("php://input");
$data = json_decode($json, true);

$id = $data['id'] ?? $_POST['id'] ?? '';
$name = $data['name'] ?? $_POST['name'] ?? '';
$mobile = $data['mobile'] ?? $_POST['mobile'] ?? '';
$department = $data['department'] ?? $_POST['department'] ?? '';
$email = $data['email'] ?? $_POST['email'] ?? '';

if (empty($id)) {
    echo json_encode(["status" => "error", "message" => "User ID required"]);
    exit;
}

// 1. Validate Email Domain
if (!empty($email)) {
    if (!preg_match("/^[a-zA-Z0-9._%+-]+@saveetha\.com$/", $email)) {
        echo json_encode(["status" => "error", "message" => "Email must end with @saveetha.com"]);
        exit;
    }

    // 2. Check for Unique Email (exclude current user)
    $checkQuery = "SELECT id FROM users WHERE email = ? AND id != ?";
    $checkStmt = $conn->prepare($checkQuery);
    $checkStmt->bind_param("si", $email, $id);
    $checkStmt->execute();
    $checkResult = $checkStmt->get_result();

    if ($checkResult->num_rows > 0) {
        echo json_encode(["status" => "error", "message" => "Email already acts for another user"]);
        exit;
    }
}

// 3. Update Profile
$query = "UPDATE users SET name = ?, mobile = ?, department = ?, email = ? WHERE id = ?";
$stmt = $conn->prepare($query);
$stmt->bind_param("ssssi", $name, $mobile, $department, $email, $id);

if ($stmt->execute()) {
    echo json_encode(["status" => "success", "message" => "Profile updated successfully"]);
} else {
    echo json_encode(["status" => "error", "message" => "Failed to update profile: " . $conn->error]);
}
?>
