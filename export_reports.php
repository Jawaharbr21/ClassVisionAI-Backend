<?php
require 'db.php';

// Check user role
$user_id = $_GET['user_id'] ?? null;
if (!$user_id) {
    die("User ID required");
}

$user_res = $conn->query("SELECT role, id FROM users WHERE id = $user_id");
if ($user_res->num_rows === 0) {
    die("Invalid User");
}
$user = $user_res->fetch_assoc();
$role = $user['role'];

// Output based on format
$format = $_GET['format'] ?? 'csv';
$date = date('Y-m-d');


// Query based on role
$sql = "SELECT id, course_code, faculty_count, ai_count, status, generated_at FROM reports ORDER BY generated_at DESC";

if ($format === 'excel') {
    $filename = "attendance_reports_$date.xls";
    header("Content-Type: application/vnd.ms-excel");
    header("Content-Disposition: attachment; filename=\"$filename\"");
    echo "<html><body><table border='1'>";
    echo "<thead><tr><th>Report ID</th><th>Course Code</th><th>Faculty Count</th><th>AI Count</th><th>Status</th><th>Generated At</th></tr></thead><tbody>";
    
    $res = $conn->query($sql);
    while ($row = $res->fetch_assoc()) {
        echo "<tr>";
        echo "<td>{$row['id']}</td>";
        echo "<td>{$row['course_code']}</td>";
        echo "<td>{$row['faculty_count']}</td>";
        echo "<td>{$row['ai_count']}</td>";
        echo "<td>{$row['status']}</td>";
        echo "<td>{$row['generated_at']}</td>";
        echo "</tr>";
    }
    echo "</tbody></table></body></html>";
    
} elseif ($format === 'pdf') {
    // Simple HTML Print View as no PDF lib is present
    echo "<html><head><title>Attendance Reports</title>";
    echo "<style>
            body { font-family: sans-serif; }
            table { width: 100%; border-collapse: collapse; margin-top: 20px; }
            th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
            th { background-color: #f2f2f2; }
            h1 { text-align: center; }
            @media print { .no-print { display: none; } }
          </style>";
    echo "</head><body onload='window.print()'>";
    echo "<div class='no-print' style='text-align:center; padding: 20px;'><button onclick='window.print()'>Print / Save as PDF</button></div>";
    echo "<h1>Attendance Reports - $date</h1>";
    echo "<table>";
    echo "<thead><tr><th>Report ID</th><th>Course Code</th><th>Faculty Count</th><th>AI Count</th><th>Status</th><th>Generated At</th></tr></thead><tbody>";
    
    $res = $conn->query($sql);
    while ($row = $res->fetch_assoc()) {
        echo "<tr>";
        echo "<td>{$row['id']}</td>";
        echo "<td>{$row['course_code']}</td>";
        echo "<td>{$row['faculty_count']}</td>";
        echo "<td>{$row['ai_count']}</td>";
        echo "<td>{$row['status']}</td>";
        echo "<td>{$row['generated_at']}</td>";
        echo "</tr>";
    }
    echo "</tbody></table></body></html>";

} else {
    // Default CSV
    $filename = "attendance_reports_$date.csv";
    header('Content-Type: text/csv');
    header('Content-Disposition: attachment; filename="' . $filename . '"');
    
    $output = fopen('php://output', 'w');
    fputcsv($output, ['Report ID', 'Course Code', 'Faculty Count', 'AI Count', 'Status', 'Generated At']);
    
    $res = $conn->query($sql);
    while ($row = $res->fetch_assoc()) {
        fputcsv($output, $row);
    }
    fclose($output);
}

?>
