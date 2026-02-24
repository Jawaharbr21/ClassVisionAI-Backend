<?php
require_once __DIR__ . "/../db.php";

function parseRoomAllocation($filePath, $userId) {
    global $conn;
    
    if (($handle = fopen($filePath, "r")) !== FALSE) {
        // Expected CSV: RoomName, CameraID/RTSP
        // Skip header
        fgetcsv($handle);
        
        while (($data = fgetcsv($handle, 1000, ",")) !== FALSE) {
            $roomName = $data[0] ?? '';
            $camId = $data[1] ?? '';
            
            if (empty($roomName) || empty($camId)) continue;
            
            // Upsert Logic
            $check = $conn->query("SELECT id FROM room_camera_mapping WHERE room_name = '$roomName'");
            if ($row = $check->fetch_assoc()) {
                $id = $row['id'];
                $stmt = $conn->prepare("UPDATE room_camera_mapping SET camera_id = ?, updated_by = ?, updated_at = NOW() WHERE id = ?");
                $stmt->bind_param("sii", $camId, $userId, $id);
                $stmt->execute();
            } else {
                $stmt = $conn->prepare("INSERT INTO room_camera_mapping (room_name, camera_id, updated_by) VALUES (?, ?, ?)");
                $stmt->bind_param("ssi", $roomName, $camId, $userId);
                $stmt->execute();
            }
        }
        fclose($handle);
        return true;
    }
    return false;
}
?>
