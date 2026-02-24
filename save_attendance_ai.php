<?php
header("Content-Type: application/json");

include "db.php";

$course_code  = $_POST['course_code'] ?? null;
$faculty_id   = $_POST['faculty_id'] ?? null;
$manual_count = $_POST['manual_count'] ?? null;

if (!$course_code || !isset($_FILES['image'])) {
    echo json_encode(["status" => "error", "message" => "Missing parameters (course_code, image)"]);
    exit;
}





$image_path = $_FILES['image']['tmp_name'];

// 1. Fetch Latest Manual Attendance for this Course (Today)
$man_query = "SELECT id, manual_count, faculty_id FROM manual_attendance 
              WHERE course_code = ? AND attendance_date = CURDATE() 
              ORDER BY created_at DESC LIMIT 1";
$stmt = $conn->prepare($man_query);
$stmt->bind_param("s", $course_code);
$stmt->execute();
$man_res = $stmt->get_result();



if ($man_res->num_rows === 0) {
    echo json_encode(["status" => "error", "message" => "No manual attendance found for this course today."]);
    exit;
}

$man_row = $man_res->fetch_assoc();
$manual_attendance_id = $man_row['id'];
$manual_count = $man_row['manual_count'];
$faculty_id = $man_row['faculty_id'];

// 2. Fetch AI Confidence
$conf_query = "SELECT setting_value FROM system_settings WHERE setting_key = 'ai_confidence_threshold'";
$conf_res = $conn->query($conf_query);
$confidence = 25; // Default lowered to 25 for maximum recall per user request
if ($conf_res && $crow = $conf_res->fetch_assoc()) $confidence = intval($crow['setting_value']);

// 3. Call AI Engine
$ch = curl_init("http://127.0.0.1:5000/detect");
$data = [
    "image" => new CURLFile($image_path),
    "confidence" => $confidence
];
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, $data);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_TIMEOUT, 60); // Safety timeout (60s) to prevent hanging
$response = curl_exec($ch);
curl_close($ch);

$result = json_decode($response, true);
if (!$result || $result["status"] !== "success") {
    $curlErr = curl_error($ch);
    echo json_encode(["status" => "error", "message" => "AI detection failed. Error: $curlErr | Raw: $response"]);
    exit;
}

$ai_count = $result["student_count"];
$difference = abs($manual_count - $ai_count);
$status = ($difference <= 2) ? "MATCH" : "MISMATCH"; // Tolerance of 2

// 4. Insert into ai_results
$ins_ai = $conn->prepare("INSERT INTO ai_results (manual_attendance_id, detected_count, snapshot_path) VALUES (?, ?, ?)");
$relative_path = "storage/cctv_images/" . time() . "_snapshot.jpg";
// Note: Actuall file move logic should be here if we want to save file permanently. For now assuming api just processes.
// But to be complete let's move it.
$storage_dir = "../storage/cctv_images/";
if (!is_dir($storage_dir)) mkdir($storage_dir, 0777, true);
move_uploaded_file($image_path, $storage_dir . basename($relative_path));

$ins_ai->bind_param("iis", $manual_attendance_id, $ai_count, $relative_path);
$ins_ai->execute();

// 5. Insert/Update Reports
$ins_rep = $conn->prepare("INSERT INTO reports (course_code, faculty_count, ai_count, status) VALUES (?, ?, ?, ?)");
$ins_rep->bind_param("siis", $course_code, $manual_count, $ai_count, $status);
$ins_rep->execute();

// 🚀 6. Automated Notification on Mismatch
if ($status === "MISMATCH") {
    $msg = "Attendance Mismatch Alert: Course $course_code reports $manual_count (Manual) vs $ai_count (AI).";
    
    // Notify Admins
    $admin_query = "SELECT id FROM users WHERE role IN ('ADMIN', 'COORDINATOR')";
    $admins = $conn->query($admin_query);
    while($admin = $admins->fetch_assoc()) {
        $notif = $conn->prepare("INSERT INTO notifications (user_id, message) VALUES (?, ?)");
        $aid = $admin['id'];
        $notif->bind_param("is", $aid, $msg);
        $notif->execute();
    }
}

echo json_encode([
    "status" => "success",
    "manual_count" => $manual_count,
    "ai_count" => $ai_count,
    "difference" => $difference,
    "match_status" => $status
]);
