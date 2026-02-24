<?php
include 'db.php';

// Delete courses where course_code starts with '?' or non-alphanumeric chars
// Or specific garbage patterns seen in screenshot like '3rv?', '???', '??a?'
// Regex for valid course code: alphanumeric, maybe dashes.
// We will delete anything that DOES NOT start with a Letter or Number.

$sql = "DELETE FROM courses WHERE course_code NOT REGEXP '^[A-Z0-9]'";
// MySQL REGEXP: ^[A-Z0-9] matches strings starting with alphanumeric.
// So NOT REGEXP will catch '??', '#', etc.

if ($conn->query($sql) === TRUE) {
    echo "Cleanup successful. Deleted rows: " . $conn->affected_rows;
} else {
    echo "Error updating record: " . $conn->error;
}
?>
