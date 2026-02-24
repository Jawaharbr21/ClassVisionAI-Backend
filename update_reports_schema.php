<?php
include "db.php";

// Add is_dismissed column if it doesn't exist
$sql = "ALTER TABLE reports ADD COLUMN is_dismissed TINYINT(1) DEFAULT 0";

if ($conn->query($sql) === TRUE) {
    echo "Column 'is_dismissed' added successfully or already exists.\n";
} else {
    // Check if error is "Duplicate column name" which implies it exists
    if ($conn->errno == 1060) {
        echo "Column 'is_dismissed' already exists.\n";
    } else {
        echo "Error adding column: " . $conn->error . "\n";
    }
}

$conn->close();
?>
