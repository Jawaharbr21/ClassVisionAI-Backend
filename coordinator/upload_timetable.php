<?php
header("Content-Type: application/json");

include "helper.php";

// Ensure folder exists
$dir = __DIR__ . "/../uploads/timetables/";
if (!is_dir($dir)) mkdir($dir, 0777, true);

// Check file
if (!isset($_FILES['timetable'])) {
    respond(400, "failed", "Timetable file is required");
}

$fileName = time() . "_" . preg_replace('/\s+/', '_', $_FILES['timetable']['name']);
$filePath = $dir . $fileName;

// Move uploaded file
if (!move_uploaded_file($_FILES['timetable']['tmp_name'], $filePath)) {
    respond(500, "failed", "Unable to upload timetable file");
}

// Success
respond(200, "success", "Timetable uploaded successfully", ["file_path" => $filePath]);
