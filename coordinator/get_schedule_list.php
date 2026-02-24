<?php
header("Content-Type: application/json");
require_once "../db.php";

$response = ["status" => "error", "message" => "Failed to fetch schedule"];

try {
    // Join courses, users, rooms
    // Limit to 1000 as requested
    $sql = "SELECT 
                s.id, 
                s.session_date,
                DATE_FORMAT(s.session_date, '%W') as day_name,
                TIME_FORMAT(s.start_time, '%h:%i %p') as start_time_fmt,
                c.course_name, 
                c.course_code, 
                u.name as faculty_name, 
                r.room_name 
            FROM sessions s 
            JOIN courses c ON s.course_id = c.id 
            LEFT JOIN users u ON s.faculty_id = u.id 
            LEFT JOIN room_camera_mapping r ON s.room_id = r.id
            ORDER BY s.session_date DESC, s.start_time ASC
            LIMIT 1000";

    $result = $conn->query($sql);
    
    $schedule = [];
    if ($result) {
        while ($row = $result->fetch_assoc()) {
            $schedule[] = $row;
        }
        $response = ["status" => "success", "data" => $schedule];
    } else {
        $response["message"] = "Database error: " . $conn->error;
    }

} catch (Exception $e) {
    $response["message"] = $e->getMessage();
}

echo json_encode($response);
?>
