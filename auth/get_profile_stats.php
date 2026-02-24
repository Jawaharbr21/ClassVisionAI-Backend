<?php
header("Content-Type: application/json");
require_once "../db.php";

$user_id = $_POST['user_id'] ?? '';
$role = $_POST['role'] ?? '';

if (empty($user_id)) {
    echo json_encode(["status" => "error", "message" => "User ID required"]);
    exit;
}

$classes_count = 0;
$reports_count = 0;
$status = "Active"; // Default if authenticated

if ($role === 'ADMIN') {
    // Admin sees TOTAL counts
    $c_query = "SELECT COUNT(*) as count FROM courses";
    $r = $conn->query($c_query);
    $classes_count = $r ? $r->fetch_assoc()['count'] : 0;

    $r_query = "SELECT COUNT(*) as count FROM manual_attendance"; // Using manual_attendance as proxy for reports/sessions tracked
    $r = $conn->query($r_query);
    $reports_count = $r ? $r->fetch_assoc()['count'] : 0;

} else if ($role === 'FACULTY') {
    // Faculty sees THEIR assigned sessions/courses
    // Count unique courses they manually attended or are scheduled for
    $c_query = "SELECT COUNT(DISTINCT course_code) as count FROM manual_attendance WHERE faculty_id = '$user_id'";
    $r = $conn->query($c_query);
    $classes_count = $r ? $r->fetch_assoc()['count'] : 0;

    // Reports: Mismatches or entries for them
    $r_query = "SELECT COUNT(*) as count FROM manual_attendance WHERE faculty_id = '$user_id'";
    $r = $conn->query($r_query);
    $reports_count = $r ? $r->fetch_assoc()['count'] : 0;

} else if ($role === 'COORDINATOR') {
    // Coordinator sees courses they manage
    $c_query = "SELECT COUNT(*) as count FROM courses WHERE coordinator_id = '$user_id'";
    $r = $conn->query($c_query);
    $classes_count = $r ? $r->fetch_assoc()['count'] : 0;

    // Reports: Records for their courses
    $r_query = "SELECT COUNT(m.id) as count FROM manual_attendance m 
                JOIN courses c ON m.course_code = c.course_code 
                WHERE c.coordinator_id = '$user_id'";
    $r = $conn->query($r_query);
    $reports_count = $r ? $r->fetch_assoc()['count'] : 0;
}

echo json_encode([
    "status" => "success",
    "data" => [
        "user_status" => $status,
        "classes_count" => $classes_count,
        "reports_count" => $reports_count
    ]
]);
?>
