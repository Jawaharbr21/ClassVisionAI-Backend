<?php
header("Content-Type: application/json");
require_once "db.php";

$response = ["status" => "error", "message" => "Failed to fetch courses"];

try {
    // Fetch courses from courses table (populated by parsed timetables)
    // We want Course Name and Code
    $query = "SELECT course_code, course_name FROM courses ORDER BY course_code ASC";
    $result = $conn->query($query);
    
    $courses = [];
    if ($result) {
        while ($row = $result->fetch_assoc()) {
            $name = $row['course_name'] ? $row['course_name'] : $row['course_code'];
            // Create a formatted string for the spinner
            // If name exists and different
            if ($row['course_name'] && $row['course_name'] !== $row['course_code']) {
                 $courses[] = $row['course_code'] . " - " . $row['course_name'];
            } else {
                 $courses[] = $row['course_code'];
            }
        }
        $response = ["status" => "success", "data" => $courses];
    } else {
        $response["message"] = "Database error: " . $conn->error;
    }
} catch (Exception $e) {
    $response["message"] = $e->getMessage();
}

echo json_encode($response);
?>
