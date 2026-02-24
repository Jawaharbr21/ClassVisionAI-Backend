<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type");

/* -------------------------------
   START SESSION
-------------------------------- */
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

/* -------------------------------
   DB CONNECTION
-------------------------------- */
require_once "../db.php";

/* -------------------------------
   READ JSON INPUT
-------------------------------- */
$data = json_decode(file_get_contents("php://input"), true);

if (!isset($data['reg_no'], $data['password'])) {
    echo json_encode([
        "status" => "error",
        "message" => "Register number and password required"
    ]);
    exit;
}

$identity = mysqli_real_escape_string($conn, $data['reg_no']); // reg_no OR email
$password = $data['password'];

/* -------------------------------
   FETCH USER
-------------------------------- */
$sql = "
    SELECT id, reg_no, name, role, password, status,
           department, mobile, institution_name, email, profile_pic
    FROM users
    WHERE reg_no = '$identity' OR email = '$identity'
    LIMIT 1
";

$result = mysqli_query($conn, $sql);

if (!$result) {
    echo json_encode([
        "status" => "error",
        "message" => "Database query failed"
    ]);
    exit;
}

if (mysqli_num_rows($result) !== 1) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid register number or password"
    ]);
    exit;
}

$user = mysqli_fetch_assoc($result);

/* -------------------------------
   PASSWORD CHECK
-------------------------------- */
if (!password_verify($password, $user['password'])) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid register number or password"
    ]);
    exit;
}

/* -------------------------------
   ACCOUNT STATUS CHECK
-------------------------------- */
if ($user['status'] === 'PENDING') {
    echo json_encode([
        "status" => "error",
        "message" => "Your account is pending Admin approval."
    ]);
    exit;
}

if ($user['status'] === 'REJECTED') {
    echo json_encode([
        "status" => "error",
        "message" => "Your account has been rejected."
    ]);
    exit;
}

/* -------------------------------
   CREATE SESSION (CRITICAL FIX)
-------------------------------- */
$_SESSION['user_id'] = $user['id'];
$_SESSION['reg_no']  = $user['reg_no'];
$_SESSION['role']    = strtoupper($user['role']); // FACULTY / ADMIN / COORDINATOR
$_SESSION['logged_in'] = true;

/* -------------------------------
   SUCCESS RESPONSE
-------------------------------- */
echo json_encode([
    "status" => "success",
    "message" => "Login successful",
    "user" => [
        "id" => $user['id'],
        "reg_no" => $user['reg_no'],
        "name" => $user['name'],
        "role" => $user['role'],
        "status" => $user['status'],
        "department" => $user['department'] ?? '',
        "mobile" => $user['mobile'] ?? '',
        "institution_name" => $user['institution_name'] ?? '',
        "email" => $user['email'] ?? '',
        "profile_pic" => $user['profile_pic'] ?? ''
    ]
]);
exit;
