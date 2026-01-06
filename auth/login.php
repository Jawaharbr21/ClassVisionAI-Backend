<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type");

header("Content-Type: application/json");
require_once "../common/db.php";

$data = json_decode(file_get_contents("php://input"), true);

if (!isset($data['reg_no'], $data['password'])) {
    echo json_encode([
        "status" => "error",
        "message" => "Register number and password required"
    ]);
    exit;
}

$reg_no = mysqli_real_escape_string($conn, $data['reg_no']);
$password = $data['password'];

$sql = "SELECT id, reg_no, name, role, password 
        FROM users 
        WHERE reg_no = '$reg_no'";

$result = mysqli_query($conn, $sql);

if (mysqli_num_rows($result) !== 1) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid register number or password"
    ]);
    exit;
}

$user = mysqli_fetch_assoc($result);

if (!password_verify($password, $user['password'])) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid register number or password"
    ]);
    exit;
}

echo json_encode([
    "status" => "success",
    "message" => "Login successful",
    "user" => [
        "id" => $user['id'],
        "reg_no" => $user['reg_no'],
        "name" => $user['name'],
        "role" => $user['role']
    ]
]);
