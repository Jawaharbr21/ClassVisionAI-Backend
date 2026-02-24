<?php
header("Content-Type: application/json");

include "../db.php";

/* =========================
   SAFE ERROR HANDLING
========================= */
if (!$conn) {
    echo json_encode([
        "status" => "error",
        "ok" => false,
        "message" => "Database connection failed"
    ]);
    exit;
}

/* =========================
   GET INPUT (JSON + POST)
========================= */
$json = file_get_contents("php://input");
$data = json_decode($json, true);

$reg_no           = isset($data['reg_no']) ? strtoupper($data['reg_no']) : strtoupper($_POST['reg_no'] ?? '');
$email            = $data['email'] ?? $_POST['email'] ?? '';
$name             = $data['name'] ?? $_POST['name'] ?? '';
$role             = isset($data['role']) ? strtoupper($data['role']) : strtoupper($_POST['role'] ?? '');
$password         = $data['password'] ?? $_POST['password'] ?? '';
$mobile           = $data['mobile'] ?? $_POST['mobile'] ?? '';
$department       = $data['department'] ?? $_POST['department'] ?? '';
$institution_name = $data['institution_name'] ?? $_POST['institution_name'] ?? '';

/* =========================
   BASIC VALIDATION
========================= */
if (
    empty($reg_no) || empty($email) || empty($name) || empty($role) ||
    empty($password) || empty($mobile) || empty($department) || empty($institution_name)
) {
    echo json_encode(["status"=>"error","ok"=>false,"message"=>"All fields are required"]);
    exit;
}

/* =========================
   REG NO VALIDATION
========================= */
if (!preg_match("/^SSETS/i", $reg_no)) {
    echo json_encode(["status"=>"error","ok"=>false,"message"=>"Reg No must start with SSETS"]);
    exit;
}

/* =========================
   EMAIL DOMAIN CHECK (PHP7 SAFE)
========================= */
if (substr($email, -13) !== '@saveetha.com') {
    echo json_encode(["status"=>"error","ok"=>false,"message"=>"Email must end with @saveetha.com"]);
    exit;
}

/* =========================
   PASSWORD VALIDATION
========================= */
if (strlen($password) < 7 || !preg_match('/[\W_]/', $password)) {
    echo json_encode([
        "status"=>"error",
        "ok"=>false,
        "message"=>"Password must be 7+ chars & contain special character"
    ]);
    exit;
}

$hashed_password = password_hash($password, PASSWORD_DEFAULT);

/* =========================
   CHECK EXISTING USER
========================= */
$checkQuery = "SELECT id FROM users WHERE reg_no = ? OR email = ?";
$stmt = mysqli_prepare($conn, $checkQuery);

if (!$stmt) {
    echo json_encode(["status"=>"error","ok"=>false,"message"=>mysqli_error($conn)]);
    exit;
}

mysqli_stmt_bind_param($stmt, "ss", $reg_no, $email);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

if (mysqli_fetch_assoc($result)) {
    echo json_encode([
        "status"=>"error",
        "ok"=>false,
        "message"=>"User already exists"
    ]);
    exit;
}

/* =========================
   SET STATUS
========================= */
$status = (strcasecmp($role,'ADMIN') == 0) ? "ACTIVE" : "PENDING";

/* =========================
   INSERT USER
========================= */
$insertQuery = "INSERT INTO users 
(reg_no, name, email, role, password, mobile, department, institution_name, status)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

$stmt = mysqli_prepare($conn, $insertQuery);

if (!$stmt) {
    echo json_encode(["status"=>"error","ok"=>false,"message"=>mysqli_error($conn)]);
    exit;
}

mysqli_stmt_bind_param(
    $stmt,
    "sssssssss",
    $reg_no,
    $name,
    $email,
    $role,
    $hashed_password,
    $mobile,
    $department,
    $institution_name,
    $status
);

if (!mysqli_stmt_execute($stmt)) {
    echo json_encode([
        "status"=>"error",
        "ok"=>false,
        "message"=>"Signup failed: ".mysqli_error($conn)
    ]);
    exit;
}

/* =========================
   ADMIN NOTIFICATION
========================= */
if ($status == "PENDING") {

    $adminQuery = "SELECT id FROM users WHERE UPPER(role)='ADMIN' LIMIT 1";
    $adminResult = mysqli_query($conn,$adminQuery);

    if ($adminRow = mysqli_fetch_assoc($adminResult)) {
        $adminId = $adminRow['id'];
        $notifMsg = "New access request from $name ($role)";

        $notifSql = "INSERT INTO notifications (user_id,message) VALUES (?,?)";
        $notifStmt = mysqli_prepare($conn,$notifSql);

        if($notifStmt){
            mysqli_stmt_bind_param($notifStmt,"is",$adminId,$notifMsg);
            mysqli_stmt_execute($notifStmt);
        }
    }

    $msg = "Signup successful. Waiting for admin approval.";
} else {
    $msg = "Signup successful. You can login now.";
}

/* =========================
   SUCCESS RESPONSE
========================= */
echo json_encode([
    "status"=>"success",
    "ok"=>true,
    "message"=>$msg
]);
?>