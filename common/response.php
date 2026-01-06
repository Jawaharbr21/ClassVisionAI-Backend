<?php
// response.php — simple responder helper

function respond($code, $status, $message, $extra = []) {
    http_response_code($code);
    header("Content-Type: application/json");
    echo json_encode(array_merge([
        "status" => $status,
        "message" => $message
    ], $extra));
    exit();
}
