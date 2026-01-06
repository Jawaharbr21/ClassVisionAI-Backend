<?php
header("Content-Type: application/json");

include "../common/db.php";

// Get POST data
$reg_no   = $_POST['reg_no'] ?? '';
$name     = $_POST['name'] ?? '';
$role     = $_POST['role'] ?? '';
$hashed_password = password_hash($password, PASSWORD_DEFAULT);

// Basic validation
if (empty($reg_no) || empty($name) || empty($role) || empty($password)) {
    echo json_encode([
        "status" => "error",
        "message" => "All fields are required"
    ]);
    exit;
}

// Registration ID format check: SSETS-xxxxx
if (!preg_match("/^SSETS-[A-Za-z]+[0-9]+$/", $reg_no)) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid Registration ID format"
    ]);
    exit;
}

// Check if user already exists
$checkQuery = "SELECT id FROM users WHERE reg_no = ?";
$stmt = mysqli_prepare($conn, $checkQuery);
mysqli_stmt_bind_param($stmt, "ssss", $reg_no, $name, $role, $hashed_password);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

if (mysqli_fetch_assoc($result)) {
    echo json_encode([
        "status" => "error",
        "message" => "User already exists"
    ]);
    exit;
}

// Insert user (plain password for now)
$insertQuery = "INSERT INTO users (reg_no, name, role, password) VALUES (?, ?, ?, ?)";
$stmt = mysqli_prepare($conn, $insertQuery);
mysqli_stmt_bind_param($stmt, "ssss", $reg_no, $name, $role, $password);

if (mysqli_stmt_execute($stmt)) {
    echo json_encode([
        "status" => "success",
        "message" => "Signup successful"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "Signup failed"
    ]);
}
?>
