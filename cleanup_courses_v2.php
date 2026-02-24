<?php
include 'db.php';

// Stricter Cleanup
// 1. Delete if contains '?'
// 2. Delete if starts with specific garbage chars (though ? check might cover it)
// 3. Delete if course_code is very short (e.g. < 4 chars) - Valid is e.g. ACA0118 (7 chars)
// 4. Delete if course_code contains 'Slot' (Header rows leaking in)

$sql = "DELETE FROM courses WHERE 
        course_code LIKE '%?%' 
        OR course_name LIKE '%?%'
        OR course_code LIKE '%Slot%'
        OR length(course_code) < 3
        OR course_code REGEXP '[^a-zA-Z0-9 -]'"; 
        // REGEXP: Delete if contains char that is NOT letter, number, space, or dash.

if ($conn->query($sql) === TRUE) {
    echo "Stricter Cleanup successful. Deleted rows: " . $conn->affected_rows;
} else {
    echo "Error: " . $conn->error;
}
?>
