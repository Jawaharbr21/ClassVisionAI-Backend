<?php
require 'db.php';

// Add mobile column
$sql = "ALTER TABLE users ADD COLUMN mobile VARCHAR(15) NULL";
if ($conn->query($sql) === TRUE) {
    echo "Added mobile column successfully.\n";
} else {
    echo "Error adding mobile: " . $conn->error . "\n";
}

// Add department column
$sql = "ALTER TABLE users ADD COLUMN department VARCHAR(100) NULL";
if ($conn->query($sql) === TRUE) {
    echo "Added department column successfully.\n";
} else {
    echo "Error adding department: " . $conn->error . "\n";
}

// Add institution_name column
$sql = "ALTER TABLE users ADD COLUMN institution_name VARCHAR(150) NULL";
if ($conn->query($sql) === TRUE) {
    echo "Added institution_name column successfully.\n";
} else {
    echo "Error adding institution_name: " . $conn->error . "\n";
}

// Add status column
$sql = "ALTER TABLE users ADD COLUMN status VARCHAR(20) DEFAULT 'PENDING'";
if ($conn->query($sql) === TRUE) {
    echo "Added status column successfully.\n";
} else {
    echo "Error adding status: " . $conn->error . "\n";
}

echo "Schema update completed.";
?>
