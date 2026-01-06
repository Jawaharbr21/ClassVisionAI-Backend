<?php
header("Content-Type: application/json");

/*
--------------------------------------------------
CONFIG
--------------------------------------------------
*/

// Absolute Python path (VERY IMPORTANT on Windows)
$pythonPath = "C:\\Users\\ADMIN\\AppData\\Local\\Programs\\Python\\Python310\\python.exe";

// Python AI script path
$pythonScript = __DIR__ . "/../python_ai/detect_api.py";

// Upload directory
$uploadDir = __DIR__ . "/../uploads/snapshots/";

// Debug log file
$debugFile = $_SERVER['DOCUMENT_ROOT'] . "/classvision/debug_ai.txt";

/*
--------------------------------------------------
CREATE UPLOAD DIRECTORY IF NOT EXISTS
--------------------------------------------------
*/
if (!is_dir($uploadDir)) {
    if (!mkdir($uploadDir, 0777, true)) {
        echo json_encode([
            "status" => "failed",
            "message" => "Failed to create upload directory"
        ]);
        exit;
    }
}

/*
--------------------------------------------------
VALIDATE FILE INPUT
--------------------------------------------------
*/
if (!isset($_FILES['image'])) {
    echo json_encode([
        "status" => "failed",
        "message" => "Image file is required"
    ]);
    exit;
}

/*
--------------------------------------------------
SAFE FILE NAME
--------------------------------------------------
*/
$originalName = basename($_FILES['image']['name']);
$ext = pathinfo($originalName, PATHINFO_EXTENSION);

$safeName =
    time() . "_" .
    preg_replace(
        '/[^A-Za-z0-9_.-]/',
        '_',
        pathinfo($originalName, PATHINFO_FILENAME)
    ) . "." . $ext;

$filePath = $uploadDir . $safeName;

/*
--------------------------------------------------
MOVE FILE
--------------------------------------------------
*/
if (!move_uploaded_file($_FILES['image']['tmp_name'], $filePath)) {
    echo json_encode([
        "status" => "failed",
        "message" => "Failed to upload image"
    ]);
    exit;
}

/*
--------------------------------------------------
AI EXECUTION (WINDOWS SAFE)
--------------------------------------------------
*/
$cmd = "\"$pythonPath\" \"$pythonScript\" \"$filePath\" 2>&1";
$output = shell_exec($cmd);

/*
--------------------------------------------------
DEBUG LOG (VERY IMPORTANT)
--------------------------------------------------
*/
file_put_contents(
    $debugFile,
    "COMMAND:\n$cmd\n\nOUTPUT:\n$output"
);

/*
--------------------------------------------------
PARSE PYTHON OUTPUT
--------------------------------------------------
*/
$detectedCount = is_numeric(trim($output)) ? (int)trim($output) : 0;

/*
--------------------------------------------------
FINAL RESPONSE
--------------------------------------------------
*/
echo json_encode([
    "status" => "success",
    "message" => "Image uploaded and AI processed",
    "snapshot_path" => "/classvision/uploads/snapshots/" . $safeName,
    "detected_count" => $detectedCount
]);
