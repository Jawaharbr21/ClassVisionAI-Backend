<?php
header("Content-Type: application/json");
include "../db.php";
include "../helpers/response.php";

$class_id = $_POST['class_id'] ?? null;
$marked = $_POST['marked_count'] ?? null;
$detected = $_POST['detected_count'] ?? null;
$camera_id = $_POST['camera_id'] ?? null;
$snapshot = $_POST['snapshot_path'] ?? null;

if (!$class_id || !$marked || !$detected) {
    respond(400, "failed", "Required fields missing");
}

$mismatch_type = ($marked == $detected) ? "MATCH" : "MISMATCH";

// Insert mismatch if needed
if ($mismatch_type === "MISMATCH") {
    $stmt = $conn->prepare("
        INSERT INTO mismatch_logs (class_id, camera_id, detected_count, marked_count, mismatch_type, snapshot_path)
        VALUES (?, ?, ?, ?, ?, ?)
    ");
    $stmt->bind_param("ssiiss", $class_id, $camera_id, $detected, $marked, $mismatch_type, $snapshot);
    $stmt->execute();
}

respond(200, "success", "Comparison complete", [
    "result" => $mismatch_type,
    "detected_count" => $detected,
    "marked_count" => $marked
]);
?>
