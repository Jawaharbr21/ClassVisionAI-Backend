<?php
header("Content-Type: application/json");

require_once __DIR__ . "/../common/db.php";
require_once __DIR__ . "/../common/role_check.php";

checkRole(['ADMIN']);

$query = "
    SELECT 
        id,
        course_code,
        faculty_count,
        ai_count,
        status,
        generated_at
    FROM reports
    ORDER BY generated_at DESC
";

$result = mysqli_query($conn, $query);

$reports = [];

while ($row = mysqli_fetch_assoc($result)) {
    $reports[] = $row;
}

echo json_encode([
    "status" => "success",
    "message" => "Reports fetched successfully",
    "data" => $reports
]);
