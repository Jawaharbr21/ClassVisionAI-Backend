<?php
header("Content-Type: application/json");
include "db.php";
include "common/helper.php";

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT); // SHOW ERRORS

$data = json_decode(file_get_contents("php://input"), true);
if (!$data) respond(400, "failed", "Invalid JSON");

$class_id = trim($data['class_id'] ?? '');
$marked_count = intval($data['marked_count'] ?? 0);
$faculty_id = intval($data['faculty_id'] ?? 0);

if (!$class_id) respond(400, "failed", "Class ID required");
if ($marked_count <= 0) respond(400, "failed", "Marked count invalid");
if ($faculty_id <= 0) respond(400, "failed", "Faculty ID invalid");

// 1. Get Course ID
$courseStmt = $conn->prepare("SELECT id FROM courses WHERE course_code = ? LIMIT 1");
$courseStmt->bind_param("s", $class_id);
$courseStmt->execute();
$cRes = $courseStmt->get_result();

if ($cRes->num_rows === 0) {
    respond(400, "failed", "Invalid course code");
}
$courseRow = $cRes->fetch_assoc();
$course_id = (int)$courseRow['id'];

// --- START RESTRICTION: 2-Hour Cooldown (Global) ---
$cooldownStmt = $conn->prepare(
    "SELECT created_at FROM manual_attendance 
     WHERE faculty_id = ? 
     ORDER BY created_at DESC 
     LIMIT 1"
);
$cooldownStmt->bind_param("i", $faculty_id);
if ($cooldownStmt->execute()) {
    $res = $cooldownStmt->get_result();
    if ($row = $res->fetch_assoc()) {
        $lastTime = strtotime($row['created_at']);
        $diff = time() - $lastTime;
        if ($diff < 7200) {
             $remaining = ceil((7200 - $diff) / 60);
             respond(400, "failed", "Cooldown active: You can entered attendance only once every 2 hours. Please wait $remaining minutes.");
        }
    }
}
// --- END RESTRICTION ---

// 2. Get Active Session (Strict Time Check)
// Matches manual_count.php logic
// 2. Get Active Session (Optional)
// Modified: Since timetable parsing no longer populates sessions (user request),
// we allow manual attendance without a strict session match.
$room_id = 0;

$sessionStmt = $conn->prepare(
    "SELECT room_id FROM sessions 
     WHERE course_id = ? 
     AND session_date = CURDATE() 
     AND CURRENT_TIME() BETWEEN start_time AND end_time 
     LIMIT 1"
);
$sessionStmt->bind_param("i", $course_id);
if ($sessionStmt->execute()) {
    $sRes = $sessionStmt->get_result();
    if ($row = $sRes->fetch_assoc()) {
        $room_id = (int)$row['room_id'];
    }
}
// Do NOT fail if session not found. Proceed with room_id = 0.

// 3. Insert with Validated IDs
$query = "INSERT INTO manual_attendance 
          (faculty_id, course_id, room_id, course_code, manual_count, attendance_date) 
          VALUES (?, ?, ?, ?, ?, CURDATE())";

$stmt = $conn->prepare($query);
$stmt->bind_param("iiisi", $faculty_id, $course_id, $room_id, $class_id, $marked_count);

if ($stmt->execute()) {
    respond(200, "success", "Attendance marked successfully", ["id" => $stmt->insert_id]);
} else {
    respond(500, "failed", "Database insert failed: " . $stmt->error);
}
?>
