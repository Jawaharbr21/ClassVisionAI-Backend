<?php
header("Content-Type: application/json");
include "db.php";

// Threshold not needed if we filter by status 'MISMATCH'
// But user requirement might implies showing all with diff > X.
// The 'reports' table has a 'status' column which is already calculated based on threshold.
// So we just query where status = 'MISMATCH'.

$sql = "SELECT id, course_code, faculty_count, ai_count, status, generated_at as captured_at
        FROM reports
        WHERE status = 'MISMATCH' 
        AND is_dismissed = 0
        AND generated_at >= NOW() - INTERVAL 24 HOUR
        ORDER BY generated_at DESC";

$stmt = $conn->prepare($sql);
$stmt->execute();

$result = $stmt->get_result();
$data = [];

while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode([
    "status" => "success",
    "count"  => count($data),
    "data"   => $data
]);
