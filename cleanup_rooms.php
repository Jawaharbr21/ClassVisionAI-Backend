<?php
include 'db.php';

// Cleanup Room Mappings
// Garbage entries in screenshot contain '?' or start with special chars.
// Real room names are alphanumeric like "SC 102".

$sql = "DELETE FROM room_camera_mapping WHERE 
        room_name LIKE '%?%' 
        OR room_name REGEXP '^[^a-zA-Z0-9]'";

if ($conn->query($sql) === TRUE) {
    echo "Room Cleanup successful. Deleted rows: " . $conn->affected_rows;
} else {
    echo "Error: " . $conn->error;
}
?>
