<?php
$rand = rand(10000,99999);
$url = 'http://localhost/classvision/api/auth/signup.php';
$data = [
    'name' => 'Unique User ' . $rand,
    'email' => 'unique' . $rand . '@saveetha.com',
    'reg_no' => 'SSETS-UNI' . $rand,
    'password' => 'Test@123',
    'mobile' => '9876543210',
    'department' => 'CSE',
    'institution_name' => 'SSE',
    'role' => 'Student' 
];

$options = [
    'http' => [
        'header'  => "Content-type: application/json\r\n",
        'method'  => 'POST',
        'content' => json_encode($data),
    ],
];

echo "Sending data: " . json_encode($data) . "\n\n";

$context  = stream_context_create($options);
$result = file_get_contents($url, false, $context);

echo "Response: " . $result . "\n";
?>
