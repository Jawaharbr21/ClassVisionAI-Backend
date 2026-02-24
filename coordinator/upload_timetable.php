<?php
header("Content-Type: application/json");

include "../db.php";
include "helper.php";

// Ensure folder exists
$dir = __DIR__ . "/../uploads/timetables/";
if (!is_dir($dir)) mkdir($dir, 0777, true);

// Check file
if (!isset($_FILES['timetable'])) {
    respond(400, "failed", "Timetable file is required");
}

$originalName = $_FILES['timetable']['name'];
$ext = strtolower(pathinfo($originalName, PATHINFO_EXTENSION));

if ($ext !== 'csv') {
    respond(400, "failed", "Invalid file format. Please upload a CSV file.");
}

$fileName = time() . "_" . preg_replace('/\s+/', '_', $_FILES['timetable']['name']);
$filePath = $dir . $fileName;

// Move uploaded file
if (!move_uploaded_file($_FILES['timetable']['tmp_name'], $filePath)) {
    respond(500, "failed", "Unable to upload timetable file");
}

// DB Insert
$userId = $_POST['user_id'] ?? 1;
$stmt = $conn->prepare("INSERT INTO timetables (uploaded_by, file_path) VALUES (?, ?)");
$stmt->bind_param("is", $userId, $filePath);
$stmt->execute();

// 1. Parse Data
require_once "../helpers/parse_timetable.php";
$parseSuccess = parseTimetable($filePath);

// 2. Auto-Delete Old Timetables (60 Days)
$expiryDate = date('Y-m-d H:i:s', strtotime('-60 days'));
$cleanup = $conn->query("SELECT id, file_path FROM timetables WHERE uploaded_at < '$expiryDate'");
if ($cleanup) {
    while ($row = $cleanup->fetch_assoc()) {
        $oldFile = $row['file_path'];
        if (file_exists($oldFile)) {
            unlink($oldFile); // Delete file
        }
        $conn->query("DELETE FROM timetables WHERE id = " . $row['id']); // Delete DB record
    }
}

if ($parseSuccess) {
    respond(200, "success", "Timetable uploaded and parsed successfully. Old files cleaned.");
} else {
    respond(500, "failed", "Uploaded but failed to parse CSV");
}
