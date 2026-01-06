<?php
$host = "localhost";
$user = "root";
$password = "";          // Default XAMPP password
$database = "classvision_ai";

$conn = mysqli_connect($host, $user, $password, $database);

if (!$conn) {
    die(json_encode([
        "status" => "error",
        "message" => "Database connection failed"
    ]));
}
?>
