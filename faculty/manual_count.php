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
require_once(__DIR__ . "/../db.php");
require_once(__DIR__ . "/../common/auth_check.php");
require_once(__DIR__ . "/../common/role_check.php");

/* -------------------------------
   AUTH & ROLE CHECK
-------------------------------- */
checkAuth();
checkRole("FACULTY");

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
   CHECK 2-HOUR COOLDOWN (GLOBAL FOR FACULTY)
-------------------------------- */
// User Requirement: "Faculty attendance entry should follow a 2-hour cooldown. After submitting attendance, the faculty member must wait 2 hours before entering the manual count again.."
// This implies a gap between ANY attendance submissions, replacing the previous "one course per day" restriction.

$cooldownStmt = $conn->prepare(
    "SELECT created_at FROM manual_attendance 
     WHERE faculty_id = ? 
     ORDER BY created_at DESC 
     LIMIT 1"
);
$cooldownStmt->bind_param("i", $faculty_id);
$cooldownStmt->execute();
$cooldownResult = $cooldownStmt->get_result();

if ($cooldownResult->num_rows > 0) {
    $lastEntry = $cooldownResult->fetch_assoc();
    $lastTime = strtotime($lastEntry['created_at']);
    $currentTime = time();
    $diff = $currentTime - $lastTime;

    if ($diff < 7200) { // 2 hours = 7200 seconds
        $remaining = ceil((7200 - $diff) / 60);
        echo json_encode([
            "status" => "error",
            "message" => "Cooldown active: You can entered attendance only once every 2 hours. Please wait $remaining minutes."
        ]);
        exit;
    }
}

/* -------------------------------
   GET ROOM ID FROM ACTIVE SESSION
-------------------------------- */
// Find the active session for this course at current time
$sessionStmt = $conn->prepare(
    "SELECT room_id FROM sessions 
     WHERE course_id = ? 
     AND session_date = CURDATE() 
     AND CURRENT_TIME() BETWEEN start_time AND end_time 
     LIMIT 1"
);
$sessionStmt->bind_param("i", $course_id);
$sessionStmt->execute();
$sessionResult = $sessionStmt->get_result();

if ($sessionResult->num_rows === 0) {
    // Optional: Allow fallback if no session?
    // User requirement implies strict mapping: "attendance is always recorded against the correct room and schedule"
    echo json_encode([
        "status" => "error",
        "message" => "No active session found for this course code at this time. Please check the timetable."
    ]);
    exit;
}

$sessionRow = $sessionResult->fetch_assoc();
$room_id = (int)$sessionRow["room_id"];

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
