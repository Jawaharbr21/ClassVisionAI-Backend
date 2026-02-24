<?php
require 'db.php';

// Add course_id and room_id to manual_attendance
$sql_course = "ALTER TABLE manual_attendance ADD COLUMN course_id INT NOT NULL DEFAULT 0";
$conn->query($sql_course);

$sql_room = "ALTER TABLE manual_attendance ADD COLUMN room_id INT NOT NULL DEFAULT 0";
$conn->query($sql_room);

// Rename student_count to manual_count if preferred, but existing code uses student_count
// manual_count.php uses student_count as KEY input but manual_count as logic var. 
// DB has student_count.
// Let's stick to student_count in DB to minimize breakage, OR add manual_count as alias? 
// Actually php script `manual_count.php` INSERTs into (..., manual_count) but DB has student_count ??
// Wait, let's check manual_count.php again. Line 100: (..., manual_count, ...).
// DB schema line 88: student_count.
// This WILL FAIL. We must rename student_count to manual_count or fix the PHP.
// User said "backend db...fix this type of errors".
// Renaming column is safer for the PHP script provided.

$sql_rename = "ALTER TABLE manual_attendance CHANGE COLUMN student_count manual_count INT NOT NULL";
if ($conn->query($sql_rename) === TRUE) {
    echo "Renamed student_count to manual_count.\n";
} else {
    echo "Error renaming column: " . $conn->error . "\n";
}

echo "Schema update completed.";
?>
