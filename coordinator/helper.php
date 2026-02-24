<?php
function respond($status, $status_message, $message, $data = []) {
    echo json_encode(array_merge([
        "status" => $status_message, 
        "http_code" => $status,
        "message" => $message
    ], $data));
    exit;
}
?>
