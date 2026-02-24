<?php
header("Content-Type: application/json");
include "db.php";

// ✅ Accept institution_id safely
$institution_id = null;

if (isset($_GET['institution_id'])) {
    $institution_id = $_GET['institution_id'];
} elseif (isset($_GET['Institution_id'])) {
    $institution_id = $_GET['Institution_id'];
}

if (!$institution_id) {
    echo json_encode([
        "status" => "failed",
        "message" => "Institution ID is required"
    ]);
    exit;
}

// OPTIONAL FILTERS
$course_code = $_GET['course_code'] ?? null;
$faculty_id  = $_GET['faculty_id'] ?? null;
