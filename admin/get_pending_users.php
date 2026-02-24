<?php
header("Content-Type: application/json");
require_once "../db.php";

$sql = "SELECT id, reg_no, name, role, department, institution_name, mobile, created_at 
        FROM users 
        WHERE status = 'PENDING'
        ORDER BY created_at DESC";

$result = mysqli_query($conn, $sql);

$users = [];
while ($row = mysqli_fetch_assoc($result)) {
    $users[] = $row;
}

echo json_encode([
    "status" => "success",
    "data" => $users
]);
?>
