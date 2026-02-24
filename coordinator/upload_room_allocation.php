<?php
header("Content-Type: application/json");
include "../helper.php";

$dir = __DIR__ . "/../../uploads/room_allocations/";
if (!is_dir($dir)) mkdir($dir, 0777, true);

if (!isset($_FILES['timetable'])) { // Android generic helper uses 'timetable' key or needs change
    respond(400, "failed", "File required");
}

$fileName = time() . "_" . preg_replace('/\s+/', '_', $_FILES['timetable']['name']);
$filePath = $dir . $fileName;

if (!move_uploaded_file($_FILES['timetable']['tmp_name'], $filePath)) {
    respond(500, "failed", "Upload failed");
}

// Check who uploaded
$userId = $_POST['user_id'] ?? 1;

// Call Parser
require_once "../helpers/parse_room_allocation.php";
if (parseRoomAllocation($filePath, $userId)) {
    respond(200, "success", "Room Allocation Parsed & Mapped Successfully");
} else {
    respond(500, "failed", "Parsing failed");
}
?>
