<?php
header("Content-Type: application/json");
require_once "../db.php";

$faculty_id = $_GET['faculty_id'] ?? null;

if (!$faculty_id) {
    echo json_encode(["status" => "error", "message" => "Faculty ID required"]);
    exit;
}

// Fetch unique courses assigned to this faculty in the timetable (sessions)
// We join sessions with courses to get the course name
$query = "SELECT DISTINCT c.course_code, c.course_name 
          FROM sessions s
          JOIN courses c ON s.course_id = c.id
          WHERE s.faculty_id = ?
          ORDER BY c.course_code ASC";

$stmt = $conn->prepare($query);
$stmt->bind_param("i", $faculty_id);
$stmt->execute();
$result = $stmt->get_result();

$courses = [];
while ($row = $result->fetch_assoc()) {
    $name = $row['course_name'] ? $row['course_name'] : "Unnamed Course";
    $courses[] = [
        "code" => $row['course_code'],
        "name" => $name,
        "display" => $row['course_code'] . " - " . $name
    ];
}

echo json_encode(["status" => "success", "data" => $courses]);
?>
