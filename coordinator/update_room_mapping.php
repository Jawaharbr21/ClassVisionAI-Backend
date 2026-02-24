<?php
header("Content-Type: application/json");
require_once "../db.php";
require_once "helper.php";

$id = $_POST['id'] ?? null;
$room_name = $_POST['room_name'] ?? '';
$camera_id = $_POST['camera_id'] ?? '';
$user_id = $_POST['user_id'] ?? 1; // Default or from session

if (empty($room_name) || empty($camera_id)) {
    respond(400, "error", "Room Name and Camera ID are required");
}

if (!empty($id)) {
    // Update
    $stmt = $conn->prepare("UPDATE room_camera_mapping SET room_name = ?, camera_id = ?, updated_by = ? WHERE id = ?");
    $stmt->bind_param("ssii", $room_name, $camera_id, $user_id, $id);
    if ($stmt->execute()) {
        respond(200, "success", "Mapping updated successfully");
    } else {
        respond(500, "error", "Failed to update mapping");
    }
} else {
    // Insert
    // Check duplication
    $check = $conn->query("SELECT id FROM room_camera_mapping WHERE room_name = '$room_name'");
    if ($check->num_rows > 0) {
        respond(400, "error", "Mapping for this room already exists");
    }

    $stmt = $conn->prepare("INSERT INTO room_camera_mapping (room_name, camera_id, updated_by) VALUES (?, ?, ?)");
    $stmt->bind_param("ssi", $room_name, $camera_id, $user_id);
    if ($stmt->execute()) {
        respond(200, "success", "Mapping created successfully");
    } else {
        respond(500, "error", "Failed to create mapping");
    }
}
?>
