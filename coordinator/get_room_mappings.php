<?php
header("Content-Type: application/json");
require_once "../db.php";
require_once "helper.php"; // For respond()

// Check logic could be added here (e.g. checkRole)
// For now we assume typical flow

$query = "SELECT id, room_name, camera_id, updated_at FROM room_camera_mapping ORDER BY room_name ASC";
$result = $conn->query($query);

$mappings = [];
if ($result) {
    while ($row = $result->fetch_assoc()) {
        $mappings[] = $row;
    }
    respond(200, "success", "Mappings fetched", ["data" => $mappings]);
} else {
    respond(500, "error", "Failed to fetch mappings");
}
?>
