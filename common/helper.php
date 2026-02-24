<?php
// helper.php - small utilities

function safe_post($key, $default = null) {
    return isset($_POST[$key]) ? trim($_POST[$key]) : $default;
}

function respond($code, $status, $message, $data = []) {
    http_response_code($code);
    echo json_encode(array_merge(["status" => $status, "message" => $message], $data));
    exit;
}
