<?php
$python_script = __DIR__ . "/python_ai/detect_api.py";

$cmd = "python " . escapeshellarg($python_script);

echo "<b>Full Command:</b><br>";
echo $cmd . "<br><br>";

$output = shell_exec($cmd . " 2>&1");

echo "<b>Output:</b><br>";
var_dump($output);
