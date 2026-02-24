<?php
header("Content-Type: application/json");

include "../db.php";

// Get JSON input
$json = file_get_contents("php://input");
$data = json_decode($json, true);

// Get POST data (fallback) or JSON data
$reg_no           = isset($data['reg_no']) ? strtoupper($data['reg_no']) : (isset($_POST['reg_no']) ? strtoupper($_POST['reg_no']) : '');
$email            = $data['email'] ?? $_POST['email'] ?? '';
$name             = $data['name'] ?? $_POST['name'] ?? '';
$role             = isset($data['role']) ? strtoupper($data['role']) : (isset($_POST['role']) ? strtoupper($_POST['role']) : '');
$password         = $data['password'] ?? $_POST['password'] ?? '';
$mobile           = $data['mobile'] ?? $_POST['mobile'] ?? '';
$department       = $data['department'] ?? $_POST['department'] ?? '';
$institution_name = $data['institution_name'] ?? $_POST['institution_name'] ?? '';

// Basic validation
if (empty($reg_no) || empty($email) || empty($name) || empty($role) || empty($password) || empty($mobile) || empty($department) || empty($institution_name)) {
    echo json_encode([
        "status" => "error",
        "ok" => false,
        "message" => "All fields including Email are required"
    ]);
    exit;
}

// Registration ID format check: SSETS-xxxxx
if (!preg_match("/^SSETS/", $reg_no)) {
    echo json_encode([
        "status" => "error",
        "ok" => false,
        "message" => "Registration ID must start with 'SSETS'"
    ]);
    exit;
}

// Email Validation: Must end with @saveetha.com
if (!str_ends_with($email, '@saveetha.com')) {
    echo json_encode([
        "status" => "error",
        "ok" => false,
        "message" => "Invalid Email Domain. Must use @saveetha.com"
    ]);
    exit;
}

// Password Strength Validation
if (strlen($password) < 7 || !preg_match('/[\W_]/', $password)) {
    echo json_encode([
        "status" => "error",
        "ok" => false,
        "message" => "Password must be at least 7 characters and contain a special character"
    ]);
    exit;
}

// Hash password
$hashed_password = password_hash($password, PASSWORD_DEFAULT);

// Check if user already exists (Reg No OR Email)
$checkQuery = "SELECT id FROM users WHERE reg_no = ? OR email = ?";
$stmt = mysqli_prepare($conn, $checkQuery);
mysqli_stmt_bind_param($stmt, "ss", $reg_no, $email);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

if (mysqli_fetch_assoc($result)) {
    echo json_encode([
        "status" => "error",
        "ok" => false, 
        "message" => "User with this Reg No or Email already exists"
    ]);
    exit;
}

// Insert user with status based on role
$status = 'PENDING';
if (strcasecmp($role, 'Admin') == 0) {
    $status = 'ACTIVE';
}
$insertQuery = "INSERT INTO users (reg_no, name, email, role, password, mobile, department, institution_name, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
$stmt = mysqli_prepare($conn, $insertQuery);
mysqli_stmt_bind_param($stmt, "sssssssss", $reg_no, $name, $email, $role, $hashed_password, $mobile, $department, $institution_name, $status);

if (mysqli_stmt_execute($stmt)) {
    if ($status == 'ACTIVE') {
        $msg = "Signup successful. You can login now.";
    } else {
        $msg = "Signup successful. Your account will be activated after admin approval.";
        
        // Notify Admin
        $adminQuery = "SELECT id FROM users WHERE role = 'ADMIN' LIMIT 1";
        $adminResult = mysqli_query($conn, $adminQuery);
        if ($adminRow = mysqli_fetch_assoc($adminResult)) {
            $adminId = $adminRow['id'];
            $notifMsg = "New access request from $name ($role)";
            $notifSql = "INSERT INTO notifications (user_id, message) VALUES (?, ?)";
            $notifStmt = mysqli_prepare($conn, $notifSql);
            mysqli_stmt_bind_param($notifStmt, "is", $adminId, $notifMsg);
            mysqli_stmt_execute($notifStmt);
        }
    }
    echo json_encode([
        "status" => "success",
        "ok" => true,
        "message" => $msg
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "ok" => false,
        "message" => "Signup failed: " . mysqli_error($conn)
    ]);
}
?>
