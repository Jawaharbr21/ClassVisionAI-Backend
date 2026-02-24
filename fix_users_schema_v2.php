<?php
require 'db.php';

// Add profile_pic column
$sql = "ALTER TABLE users ADD COLUMN profile_pic VARCHAR(255) DEFAULT NULL";
if ($conn->query($sql) === TRUE) {
    echo "Added profile_pic column successfully.\n";
} else {
    echo "Error adding profile_pic: " . $conn->error . "\n";
}

echo "Schema update completed.";
?>
