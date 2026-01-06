<?php
// api/common/auth_check.php

function checkAuth()
{
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }

    if (!isset($_SESSION["user_id"])) {
        echo json_encode([
            "status" => "error",
            "message" => "Unauthorized access"
        ]);
        exit;
    }
}
