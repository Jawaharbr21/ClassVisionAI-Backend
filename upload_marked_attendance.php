<?php
header("Content-Type: application/json");
include "db.php";
include "helper.php";

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT); // SHOW ERRORS

$data = json_decode(file_get_contents("php://input"), true);
if (!$data) respond(400, "failed", "Invalid JSON");

$class_id = trim($data['class_id'] ?? '');
$marked_count = intval($data['marked_count'] ?? 0);
$faculty_id = intval($data['faculty_id'] ?? 0);

if (!$class_id) respond(400, "failed", "Class ID required");
if ($marked_count <= 0) respond(400, "failed", "Marked count invalid");
if ($faculty_id <= 0) respond(400, "failed", "Faculty ID invalid");

// Check that table exists + column names correct
$query = "INSERT INTO attendance_marked 
          (class_id, faculty_id, marked_count, session_date, session_time) 
          VALUES (?, ?, ?, CURDATE(), CURTIME())";

$stmt = $conn->prepare($query);

$stmt->bind_param("sii", $class_id, $faculty_id, $marked_count);

if ($stmt->execute()) {
    respond(200, "success", "Marked attendance saved", ["id" => $stmt->insert_id]);
} else {
    respond(500, "failed", "Database insert failed");
}
?>
