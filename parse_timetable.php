<?php
header("Content-Type: application/json");

include "db.php";
include "helper.php";

$file = $_POST['file_path'] ?? '';

if (!$file || !file_exists($file)) {
    respond(400, "failed", "Invalid file path");
}

if (($handle = fopen($file, "r")) === FALSE) {
    respond(400, "failed", "Cannot open file");
}

$row = 0;
while (($data = fgetcsv($handle, 1000, ",")) !== FALSE) {
    $row++;

    if ($row == 1) continue; // Skip header row

    $class_id = trim($data[0]);
    $subject = trim($data[1]);
    $faculty_id = trim($data[2]);
    $room_no = trim($data[3]);
    $day = trim($data[4]);
    $start = trim($data[5]);
    $end = trim($data[6]);

    // Insert into DB
    $stmt = $conn->prepare("INSERT INTO timetable (class_id, subject, faculty_id, room_no, day_of_week, start_time, end_time)
                            VALUES (?, ?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("sssssss", $class_id, $subject, $faculty_id, $room_no, $day, $start, $end);
    $stmt->execute();
}

fclose($handle);

respond(200, "success", "Timetable parsed and stored in database");
