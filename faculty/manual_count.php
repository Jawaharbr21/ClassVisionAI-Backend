<?php
header("Content-Type: application/json");

/* -------------------------------
   START SESSION
-------------------------------- */
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

/* -------------------------------
   LOAD DEPENDENCIES
-------------------------------- */
require_once(__DIR__ . "/../common/db.php");
require_once(__DIR__ . "/../common/auth_check.php");
require_once(__DIR__ . "/../common/role_check.php");

/* -------------------------------
   AUTH & ROLE CHECK
-------------------------------- */
checkAuth();
checkRole("faculty");

/* -------------------------------
   INPUT VALIDATION
-------------------------------- */
if (
    empty($_POST["reg_no"]) ||
    empty($_POST["course_code"]) ||
    empty($_POST["student_count"])
) {
    echo json_encode([
        "status" => "error",
        "message" => "All fields are required"
    ]);
    exit;
}

/* -------------------------------
   INPUT ASSIGNMENT
-------------------------------- */
$faculty_id   = $_SESSION["user_id"];
$course_code  = trim($_POST["course_code"]);
$manual_count = intval($_POST["student_count"]);

/* -------------------------------
   GET COURSE ID
-------------------------------- */
$courseStmt = $conn->prepare(
    "SELECT id FROM courses WHERE course_code = ? LIMIT 1"
);
$courseStmt->bind_param("s", $course_code);
$courseStmt->execute();
$courseResult = $courseStmt->get_result();

if ($courseResult->num_rows === 0) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid course code"
    ]);
    exit;
}

$courseRow = $courseResult->fetch_assoc();
$course_id = (int)$courseRow["id"];

/* -------------------------------
   GET ROOM ID
-------------------------------- */
$roomStmt = $conn->prepare(
    "SELECT room_id FROM room_camera_mapping WHERE course_id = ? LIMIT 1"
);
$roomStmt->bind_param("i", $course_id);
$roomStmt->execute();
$roomResult = $roomStmt->get_result();

if ($roomResult->num_rows === 0) {
    echo json_encode([
        "status" => "error",
        "message" => "Room not mapped for this course"
    ]);
    exit;
}

$roomRow = $roomResult->fetch_assoc();
$room_id = (int)$roomRow["room_id"];

/* -------------------------------
   INSERT MANUAL ATTENDANCE
-------------------------------- */
$insertStmt = $conn->prepare(
    "INSERT INTO manual_attendance
     (faculty_id, course_id, room_id, manual_count, attendance_date)
     VALUES (?, ?, ?, ?, CURDATE())"
);

$insertStmt->bind_param(
    "iiii",
    $faculty_id,
    $course_id,
    $room_id,
    $manual_count
);

if (!$insertStmt->execute()) {
    echo json_encode([
        "status" => "error",
        "message" => "Failed to record manual attendance"
    ]);
    exit;
}

/* -------------------------------
   SUCCESS RESPONSE
-------------------------------- */
echo json_encode([
    "status" => "success",
    "manual_attendance_id" => $conn->insert_id
]);
exit;
