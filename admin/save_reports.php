<?php
header("Content-Type: application/json");

include "../common/db.php";

/*
--------------------------------------------------
INPUT
--------------------------------------------------
*/
$course_code    = $_POST['course_code'] ?? '';
$faculty_count  = $_POST['faculty_count'] ?? '';
$ai_count       = $_POST['ai_count'] ?? '';
$status         = $_POST['status'] ?? '';

if (empty($course_code) || $faculty_count === '' || $ai_count === '' || empty($status)) {
    echo json_encode([
        "status" => "error",
        "message" => "All fields are required"
    ]);
    exit;
}

/*
--------------------------------------------------
SAVE REPORT
--------------------------------------------------
*/
$query = "
    INSERT INTO reports (course_code, faculty_count, ai_count, status)
    VALUES (?, ?, ?, ?)
";

$stmt = mysqli_prepare($conn, $query);
mysqli_stmt_bind_param(
    $stmt,
    "siis",
    $course_code,
    $faculty_count,
    $ai_count,
    $status
);

if (mysqli_stmt_execute($stmt)) {
    echo json_encode([
        "status" => "success",
        "message" => "Report saved successfully"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "Failed to save report"
    ]);
}
