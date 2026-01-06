<?php
header("Content-Type: application/json");

require_once("../common/db.php");
require_once("../common/auth_check.php");
require_once("../common/role_check.php");

checkAuth();
checkRole("faculty");

/* ---------- VALIDATION ---------- */
if (!isset($_POST["manual_attendance_id"]) || !isset($_FILES["image"])) {
    echo json_encode([
        "status" => "error",
        "message" => "manual_attendance_id and image are required"
    ]);
    exit;
}

$manual_attendance_id = intval($_POST["manual_attendance_id"]);

/* ---------- VERIFY MANUAL ATTENDANCE ---------- */
$stmt = $conn->prepare(
    "SELECT manual_count FROM manual_attendance WHERE id = ?"
);
$stmt->bind_param("i", $manual_attendance_id);
$stmt->execute();
$res = $stmt->get_result();

if ($res->num_rows === 0) {
    echo json_encode([
        "status" => "error",
        "message" => "Invalid manual_attendance_id"
    ]);
    exit;
}

$row = $res->fetch_assoc();
$manual_count = intval($row["manual_count"]);

/* ---------- FILE UPLOAD ---------- */
$uploadDir = "../../uploads/snapshots/";
if (!is_dir($uploadDir)) {
    mkdir($uploadDir, 0777, true);
}

$filename = time() . "_" . basename($_FILES["image"]["name"]);
$targetPath = $uploadDir . $filename;

if (!move_uploaded_file($_FILES["image"]["tmp_name"], $targetPath)) {
    echo json_encode([
        "status" => "error",
        "message" => "Image upload failed"
    ]);
    exit;
}

/* ---------- AI INFERENCE (TEMP MOCK) ---------- */
/* Replace this later with YOLO inference */
$detected_count = rand(35, 45);

/* ---------- SAVE AI RESULT ---------- */
$stmt = $conn->prepare(
    "INSERT INTO ai_results (manual_attendance_id, detected_count, snapshot_path)
     VALUES (?, ?, ?)"
);
$stmt->bind_param(
    "iis",
    $manual_attendance_id,
    $detected_count,
    $targetPath
);

if (!$stmt->execute()) {
    echo json_encode([
        "status" => "error",
        "message" => "Failed to save AI result"
    ]);
    exit;
}

/* ---------- COMPARISON ---------- */
$difference = abs($manual_count - $detected_count);
$mismatch = $difference > 0;

echo json_encode([
    "status" => "success",
    "manual_count" => $manual_count,
    "ai_count" => $detected_count,
    "difference" => $difference,
    "mismatch" => $mismatch
]);
exit;
