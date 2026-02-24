<?php
require 'db.php';

// Add course_name column to courses table
$sql = "ALTER TABLE courses ADD COLUMN course_name VARCHAR(100) DEFAULT NULL AFTER course_code";

if ($conn->query($sql) === TRUE) {
    echo "Column course_name added successfully.";
} else {
    echo "Error adding column: " . $conn->error;
}
?>
