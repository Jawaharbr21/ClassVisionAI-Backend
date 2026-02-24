<?php
header("Content-Type: application/json");

include "../db.php";

/*
--------------------------------------------------
INPUTS
--------------------------------------------------
*/
$reg_no      = $_POST['reg_no'] ?? '';
$course_code = $_POST['course_code'] ?? '';

if (empty($reg_no) || empty($course_code) || !isset($_FILES['media'])) {
    echo json_encode([
        "status" => "error",
        "message" => "reg_no, course_code and media file are required"
    ]);
    exit;
}

/*
--------------------------------------------------
VALIDATE USER (ADMIN / COORDINATOR ONLY)
--------------------------------------------------
*/
$userQuery = "SELECT id, role FROM users WHERE reg_no = ?";
$stmt = mysqli_prepare($conn, $userQuery);
mysqli_stmt_bind_param($stmt, "s", $reg_no);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$user = mysqli_fetch_assoc($result);

if (!$user || !in_array($user['role'], ['ADMIN', 'COORDINATOR'])) {
    echo json_encode([
        "status" => "error",
        "message" => "Unauthorized access"
    ]);
    exit;
}

/*
--------------------------------------------------
FILE TYPE DETECTION
--------------------------------------------------
*/
$tmpFile  = $_FILES['media']['tmp_name'];
$fileName = time() . "_" . basename($_FILES['media']['name']);
$fileType = mime_content_type($tmpFile);

if (str_contains($fileType, "video")) {
    $mediaType = "VIDEO";
    $storageFolder = "cctv_videos";
} elseif (str_contains($fileType, "image")) {
    $mediaType = "IMAGE";
    $storageFolder = "cctv_images";
} else {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid media type"
    ]);
    exit;
}

/*
--------------------------------------------------
ABSOLUTE STORAGE PATH (SAFE)
--------------------------------------------------
*/
$baseStoragePath = $_SERVER['DOCUMENT_ROOT'] . "/classvision/storage/";
$uploadDir = $baseStoragePath . $storageFolder . "/";

if (!is_dir($uploadDir)) {
    mkdir($uploadDir, 0777, true);
}

$filePath = $uploadDir . $fileName;

/*
--------------------------------------------------
MOVE FILE
--------------------------------------------------
*/
if (!move_uploaded_file($tmpFile, $filePath)) {
    echo json_encode([
        "status" => "error",
        "message" => "Failed to upload CCTV file"
    ]);
    exit;
}

/*
--------------------------------------------------
SAVE CCTV MEDIA RECORD
--------------------------------------------------
*/
$insertMedia = "
    INSERT INTO cctv_media (uploaded_by, course_code, media_type, file_path)
    VALUES (?, ?, ?, ?)
";
$stmt = mysqli_prepare($conn, $insertMedia);
mysqli_stmt_bind_param(
    $stmt,
    "isss",
    $user['id'],
    $course_code,
    $mediaType,
    $filePath
);
mysqli_stmt_execute($stmt);

$cctv_media_id = mysqli_insert_id($conn);

/*
--------------------------------------------------
AI TRIGGER (YOLOv8n - PLACEHOLDER)
--------------------------------------------------
*/
/*
--------------------------------------------------
AI TRIGGER (YOLOv8n - PLACEHOLDER)
--------------------------------------------------
*/
$aiScript = ($mediaType === "IMAGE")
    ? $_SERVER['DOCUMENT_ROOT'] . "/classvision/ai_engine/scripts/detect_image.py"
    : $_SERVER['DOCUMENT_ROOT'] . "/classvision/ai_engine/scripts/detect_video.py";

/*
NOTE:
Currently returns dummy value.
Later replace with real YOLOv8n logic.
*/
$command = "python \"$aiScript\" \"$filePath\"";
$aiOutput = shell_exec($command);

// Safe fallback
$detected_count = is_numeric(trim($aiOutput)) ? intval($aiOutput) : 0;

/*
--------------------------------------------------
SAVE AI RESULT
--------------------------------------------------
*/
$insertAI = "
    INSERT INTO ai_results (manual_attendance_id, detected_count, snapshot_path)
    VALUES (?, ?, ?)
";
$stmt = mysqli_prepare($conn, $insertAI);
mysqli_stmt_bind_param($stmt, "iis", $manual_attendance_id, $detected_count,$file_path);
mysqli_stmt_execute($stmt);

/*
--------------------------------------------------
SUCCESS RESPONSE
--------------------------------------------------
*/
echo json_encode([
    "status" => "success",
    "message" => "CCTV uploaded and AI processed successfully",
    "media_type" => $mediaType,
    "detected_count" => $detected_count
]);
