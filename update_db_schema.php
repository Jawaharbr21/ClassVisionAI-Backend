<?php
include "db.php";

function addColumnIfNotExists($conn, $table, $column, $definition) {
    $check = mysqli_query($conn, "SHOW COLUMNS FROM `$table` LIKE '$column'");
    if (mysqli_num_rows($check) == 0) {
        $sql = "ALTER TABLE `$table` ADD `$column` $definition";
        if (mysqli_query($conn, $sql)) {
            echo "Added column $column to $table\n";
        } else {
            echo "Error adding $column: " . mysqli_error($conn) . "\n";
        }
    } else {
        echo "Column $column already exists in $table\n";
    }
}

echo "Updating Database Schema...\n";

// Add new columns to users table
addColumnIfNotExists($conn, "users", "institution_name", "VARCHAR(150) DEFAULT NULL");
addColumnIfNotExists($conn, "users", "department", "VARCHAR(100) DEFAULT NULL");
addColumnIfNotExists($conn, "users", "mobile", "VARCHAR(20) DEFAULT NULL");
addColumnIfNotExists($conn, "users", "status", "ENUM('PENDING', 'ACTIVE', 'REJECTED') DEFAULT 'PENDING'");

echo "Database Update Complete.\n";
?>
