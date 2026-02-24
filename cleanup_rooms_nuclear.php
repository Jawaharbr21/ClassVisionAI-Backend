<?php
include 'db.php';

// Nuclear option for room mappings
// Delete ANYTHING that is not strictly Alphanumeric + Spaces + typical room chars like - or /
// Screenshot shows garbage like "?? ????Z" and "??[|.??K"
// Valid: "SC 102", "AHS 11E", "SC 103"

// Logic:
// 1. Delete if contains '?'
// 2. Delete if starts with non-alphanumeric.
// 3. Delete if contains characters outside (A-Z, a-z, 0-9, space, -, /)
// 4. Delete if length > 10 (Most room numbers are short: "SC 102" is 6 chars. "AHS 12C1" is 8). 
//    Let's be safe and say > 12 is suspicious for a room code. 
//    Wait, "Agricultural Structures..." is long but that's a Course Name, not Room.
//    Rooms are usually short. 

$sql = "DELETE FROM room_camera_mapping WHERE 
        room_name LIKE '%?%' 
        OR room_name REGEXP '^[^a-zA-Z0-9]' 
        OR room_name REGEXP '[^a-zA-Z0-9 -/]'
        OR LENGTH(room_name) > 15";

if ($conn->query($sql) === TRUE) {
    echo "Nuclear Room Cleanup successful. Deleted rows: " . $conn->affected_rows;
} else {
    echo "Error: " . $conn->error;
}
?>
