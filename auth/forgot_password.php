<?php
header("Content-Type: application/json");

include "../db.php";

// Get JSON input
$json = file_get_contents("php://input");
$data = json_decode($json, true);

$reg_no       = $data['reg_no'] ?? $_POST['reg_no'] ?? '';
$new_password = $data['new_password'] ?? $_POST['new_password'] ?? '';

if (empty($reg_no) || empty($new_password)) {
    echo json_encode([
        "status" => "error",
        "message" => "Registration ID and new password required"
    ]);
    exit;
}

// Validate Registration ID format (Relaxed)
if (!preg_match("/^SSETS/", $reg_no)) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid Registration ID format. Must start with SSETS."
    ]);
    exit;
}

// Check user exists
$query = "SELECT id FROM users WHERE reg_no = ?";
$stmt = mysqli_prepare($conn, $query);
mysqli_stmt_bind_param($stmt, "s", $reg_no);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

if (!mysqli_fetch_assoc($result)) {
    echo json_encode([
        "status" => "error",
        "message" => "User not found"
    ]);
    exit;
}

// Password Strength Validation
if (strlen($new_password) < 7 || !preg_match('/[\W_]/', $new_password)) {
    echo json_encode([
        "status" => "error",
        "message" => "Password must be at least 7 characters and contain a special character"
    ]);
    exit;
}

// Hash new password
$hashed_password = password_hash($new_password, PASSWORD_DEFAULT);

// Update password
$updateQuery = "UPDATE users SET password = ? WHERE reg_no = ?";
$stmt = mysqli_prepare($conn, $updateQuery);
mysqli_stmt_bind_param($stmt, "ss", $hashed_password, $reg_no);

if (mysqli_stmt_execute($stmt)) {
    echo json_encode([
        "status" => "success",
        "message" => "Password reset successful"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "Password reset failed: " . mysqli_error($conn)
    ]);
}
?>
