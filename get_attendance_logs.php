<?php
header("Content-Type: application/json");
include "db.php";

// Response helper
function respond($code, $status, $message, $extra = [])
{
    http_response_code($code);
    echo json_encode(array_merge([
        "status" => $status,
        "message" => $message
    ], $extra));
    exit();
}

// Validate role & institution_id
$institution_id = $_POST['institution_id'] ?? null;
$role = $_POST['role'] ?? null;

if (!$institution_id) respond(400, "failed", "Institution ID is required");
if (!$role) respond(400, "failed", "Role is required");

// Base query — retrieves attendance + timetable mapping
$query = "
    SELECT 
        ma.id,
        ma.class_id,
        ma.faculty_id,
        ma.marked_count,
        ma.timestamp AS marked_time,
        t.subject,
        t.room_no,
        
        -- Join last AI detection
        (SELECT detected_count 
         FROM ai_attendance 
         WHERE class_id = ma.class_id 
         ORDER BY timestamp DESC 
         LIMIT 1) AS detected_count,
         
        -- Snapshot evidence if mismatch
        (SELECT snapshot_path 
         FROM mismatch_logs 
         WHERE class_id = ma.class_id 
         ORDER BY timestamp DESC 
         LIMIT 1) AS snapshot_path

    FROM marked_attendance ma
    LEFT JOIN timetable t ON t.class_id = ma.class_id
";

// FILTER BASED ON ROLE
if ($role === "FACULTY") {
    $query .= " WHERE ma.faculty_id = ? ORDER BY ma.timestamp DESC LIMIT 100";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("s", $institution_id);
} 
else if ($role === "COORDINATOR") {
    // Coordinators see all classes of their department — optional
    $query .= " ORDER BY ma.timestamp DESC LIMIT 200";
    $stmt = $conn->prepare($query);
}
else if ($role === "ADMIN") {
    // Admin sees everything
    $query .= " ORDER BY ma.timestamp DESC LIMIT 300";
    $stmt = $conn->prepare($query);
} 
else {
    respond(400, "failed", "Invalid role");
}

$stmt->execute();
$result = $stmt->get_result();

$attendance = [];

while ($row = $result->fetch_assoc()) {
    $detected = $row["detected_count"] !== null ? (int)$row["detected_count"] : null;

    // Calculate mismatch flag
    $mismatch = null;
    if ($detected !== null) {
        $mismatch = ($detected == $row["marked_count"]) ? "MATCH" : "MISMATCH";
    }

    $attendance[] = [
        "id" => $row["id"],
        "class_id" => $row["class_id"],
        "subject" => $row["subject"] ?? "Unknown",
        "room_no" => $row["room_no"] ?? "Unknown",
        "faculty_id" => $row["faculty_id"],
        "marked_count" => (int)$row["marked_count"],
        "detected_count" => $detected,
        "mismatch_status" => $mismatch,
        "snapshot_path" => $row["snapshot_path"],
        "timestamp" => $row["marked_time"]
    ];
}

respond(200, "success", "Attendance logs fetched", ["attendance_logs" => $attendance]);

?>
