<?php
// get_attendance_reports.php
header("Content-Type: application/json");
require_once "../db.php";

// 1. Retention Policy: Delete reports older than 6 years
$retentionDate = date('Y-m-d', strtotime('-6 years'));
$conn->query("DELETE FROM manual_attendance WHERE attendance_date < '$retentionDate'");
// Note: ai_results and reports should cascade delete if set up, or we delete them too.
// Assuming manual_attendance is the main driver.

// 2. Filter by Course
$courseFilter = $_GET['course_code'] ?? '';

$sql = "
    SELECT 
        m.id,
        m.course_code,
        m.attendance_date,
        m.manual_count AS faculty_count,
        COALESCE(a.detected_count, 0) AS ai_count,
        a.snapshot_path,
        -- Status logic: if report entry exists use that, else calculate
        CASE 
            WHEN r.status IS NOT NULL THEN r.status
            WHEN a.id IS NULL THEN 'PENDING'
            WHEN ABS(m.manual_count - a.detected_count) <= 2 THEN 'MATCH'
            ELSE 'MISMATCH'
        END AS status,
        u.name as faculty_name
    FROM manual_attendance m
    LEFT JOIN ai_results a ON m.id = a.manual_attendance_id
    LEFT JOIN reports r ON m.course_code = r.course_code AND m.attendance_date = DATE(r.generated_at) AND ABS(m.manual_count - r.faculty_count) <= 0 
    -- Note: reports table doesn't have FK to manual_attendance, but usually linked logically.
    -- We will rely on manual_attendance ID linking to ai_results for dynamic view.
    LEFT JOIN users u ON m.faculty_id = u.id
    WHERE 1=1
";

if (!empty($courseFilter) && $courseFilter !== "All Courses") {
    $sql .= " AND m.course_code = '" . $conn->real_escape_string($courseFilter) . "'";
}

$sql .= " ORDER BY m.attendance_date DESC, m.created_at DESC";

$result = $conn->query($sql);

$reports = [];
if ($result) {
    while ($row = $result->fetch_assoc()) {
        $reports[] = $row;
    }
    echo json_encode(["status" => "success", "data" => $reports]);
} else {
    echo json_encode(["status" => "error", "message" => "Failed to fetch reports: " . $conn->error]);
}
?>
