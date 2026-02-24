<?php
include "db.php";

// Add email column if it doesn't exist
$sql = "ALTER TABLE users ADD COLUMN email VARCHAR(100) DEFAULT NULL AFTER name";

if ($conn->query($sql) === TRUE) {
    echo "Column 'email' added successfully";
} else {
    echo "Error adding column: " . $conn->error;
}

// Add Unique Index on email
$sql_unique = "ALTER TABLE users ADD UNIQUE (email)";
if ($conn->query($sql_unique) === TRUE) {
    echo "Unique index added on email";
} else {
    echo "Error adding index: " . $conn->error;
}

$conn->close();
?>
