<?php
header("Content-Type: application/json");

include "../common/db.php";

/*
--------------------------------------------------
INPUT
--------------------------------------------------
*/
$course_code = $_POST['course_code'] ?? '';

if (empty($course_code)) {
    echo json_encode([
        "status" => "error",
        "message" => "course_code is required"
    ]);
    exit;
}

/*
--------------------------------------------------
GET LATEST FACULTY MANUAL COUNT
--------------------------------------------------
*/
$manualQuery = "
    SELECT student_count, attendance_date
    FROM manual_attendance
    WHERE course_code = ?
    ORDER BY created_at DESC
    LIMIT 1
";

$stmt = mysqli_prepare($conn, $manualQuery);
mysqli_stmt_bind_param($stmt, "s", $course_code);
mysqli_stmt_execute($stmt);
$manualResult = mysqli_stmt_get_result($stmt);
$manualData = mysqli_fetch_assoc($manualResult);

if (!$manualData) {
    echo json_encode([
        "status" => "error",
        "message" => "No manual attendance found"
    ]);
    exit;
}

/*
--------------------------------------------------
GET LATEST AI DETECTED COUNT
--------------------------------------------------
*/
$aiQuery = "
    SELECT detected_count
    FROM ai_results ar
    JOIN cctv_media cm ON ar.cctv_media_id = cm.id
    WHERE cm.course_code = ?
    ORDER BY ar.processed_at DESC
    LIMIT 1
";

$stmt = mysqli_prepare($conn, $aiQuery);
mysqli_stmt_bind_param($stmt, "s", $course_code);
mysqli_stmt_execute($stmt);
$aiResult = mysqli_stmt_get_result($stmt);
$aiData = mysqli_fetch_assoc($aiResult);

if (!$aiData) {
    echo json_encode([
        "status" => "error",
        "message" => "No AI result found"
    ]);
    exit;
}

/*
--------------------------------------------------
COMPARE LOGIC
--------------------------------------------------
*/
$facultyCount = (int)$manualData['student_count'];
$aiCount      = (int)$aiData['detected_count'];

$status = ($facultyCount === $aiCount) ? "MATCH" : "MISMATCH";

/*
--------------------------------------------------
RESPONSE
--------------------------------------------------
*/
echo json_encode([
    "status" => "success",
    "course_code" => $course_code,
    "faculty_count" => $facultyCount,
    "ai_detected_count" => $aiCount,
    "verification_status" => $status
]);
