<?php
function checkRole($requiredRole) {
    if (!isset($_SESSION['role'])) {
        echo json_encode([
            "status" => "error",
            "message" => "Unauthorized access"
        ]);
        exit;
    }

    if (strtoupper($_SESSION['role']) !== strtoupper($requiredRole)) {
        echo json_encode([
            "status" => "error",
            "message" => "Access denied"
        ]);
        exit;
    }
}
