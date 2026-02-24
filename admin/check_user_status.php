<?php
header("Content-Type: application/json");
require_once "../db.php";

$user_id = $_GET['user_id'] ?? '';

if (empty($user_id)) {
    echo json_encode(["status" => "error", "message" => "User ID required"]);
    exit;
}

$sql = "SELECT status, role FROM users WHERE id = ?";
$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $user_id);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

if ($row = mysqli_fetch_assoc($result)) {
    echo json_encode([
        "status" => "success",
        "user_status" => $row['status'],
        "role" => $row['role']
    ]);
} else {
    echo json_encode(["status" => "error", "message" => "User not found"]);
}
?>
