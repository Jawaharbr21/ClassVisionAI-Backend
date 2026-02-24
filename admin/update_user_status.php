<?php
header("Content-Type: application/json");
require_once "../db.php";

$data = json_decode(file_get_contents("php://input"), true);

if (!isset($data['user_id'], $data['status'])) {
    echo json_encode(["status" => "error", "message" => "Missing parameters"]);
    exit;
}

$user_id = $data['user_id'];
$status = $data['status']; // 'ACTIVE' or 'REJECTED'

$sql = "UPDATE users SET status = ? WHERE id = ?";
$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "si", $status, $user_id);

if (mysqli_stmt_execute($stmt)) {
    echo json_encode(["status" => "success", "message" => "User status updated to $status"]);
} else {
    echo json_encode(["status" => "error", "message" => "Failed to update status"]);
}
?>
