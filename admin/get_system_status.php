<?php
header("Content-Type: application/json");
require_once "../db.php";

// 1. Safe Check for AI Activity
// We wrap in try-catch logic logic via simple table existence check or suppression
$ai_active = false;
$health_score = 100;

// Check if tables exist to prevent crash on fresh install
$check_table = $conn->query("SHOW TABLES LIKE 'ai_results'");
if ($check_table && $check_table->num_rows > 0) {
    $ai_query = "SELECT COUNT(*) as count FROM ai_results WHERE created_at > NOW() - INTERVAL 1 DAY";
    $result = $conn->query($ai_query);
    if ($result) {
        $row = $result->fetch_assoc();
        if ($row['count'] > 0) {
            $ai_active = true;
        }
    }
}

// 2. Health Score Logic
$check_reports = $conn->query("SHOW TABLES LIKE 'reports'");
if ($check_reports && $check_reports->num_rows > 0) {
    // Deduct for mismatches
    $mis_query = "SELECT COUNT(*) as count FROM reports WHERE status = 'MISMATCH' AND generated_at > NOW() - INTERVAL 1 DAY";
    $res = $conn->query($mis_query);
    if ($res) {
        $row = $res->fetch_assoc();
        $mismatches = intval($row['count']);
        $health_score -= ($mismatches * 5);
    }
}

if ($health_score < 0) $health_score = 0;

echo json_encode([
    "status" => "success",
    "data" => [
        "ai_active" => $ai_active,
        "health_score" => $health_score
    ]
]);
?>
