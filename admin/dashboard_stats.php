<?php
header("Content-Type: application/json");
require_once "../db.php";

$response = [
    "status" => "success",
    "data" => []
];

try {
    // 1. Total Classes
    $res = $conn->query("SELECT COUNT(*) as count FROM courses");
    $response['data']['total_classes'] = $res ? intval($res->fetch_assoc()['count']) : 0;

    // 2. Active Cameras
    $res = $conn->query("SELECT COUNT(*) as count FROM room_camera_mapping");
    $response['data']['active_cameras'] = $res ? intval($res->fetch_assoc()['count']) : 0;

    // 3. Mismatches Count (Active/Not Dismissed)
    $mis_res = $conn->query("SELECT COUNT(*) as count FROM reports WHERE status = 'MISMATCH' AND is_dismissed = 0");
    $response['data']['mismatches'] = $mis_res ? intval($mis_res->fetch_assoc()['count']) : 0;

    // 4. Faculty Stats
    $res = $conn->query("SELECT 
                            COUNT(CASE WHEN role = 'FACULTY' THEN 1 END) as total,
                            COUNT(CASE WHEN role = 'FACULTY' AND status = 'ACTIVE' THEN 1 END) as active
                         FROM users");
    $row = $res->fetch_assoc();
    $response['data']['faculty_total'] = intval($row['total']);
    $response['data']['faculty_active'] = intval($row['active']);

    // 5. Coordinator Stats
    $res = $conn->query("SELECT 
                            COUNT(CASE WHEN role = 'COORDINATOR' THEN 1 END) as total,
                            COUNT(CASE WHEN role = 'COORDINATOR' AND status = 'ACTIVE' THEN 1 END) as active
                         FROM users");
    $row = $res->fetch_assoc();
    $response['data']['coordinator_total'] = intval($row['total']);
    $response['data']['coordinator_active'] = intval($row['active']);

    // 6. AI Accuracy
    // (Matches / Total Reports) * 100
    $res = $conn->query("SELECT 
                            COUNT(*) as total,
                            COUNT(CASE WHEN status = 'MATCH' THEN 1 END) as matches
                         FROM reports");
    $row = $res->fetch_assoc();
    $total_reports = intval($row['total']);
    $matches = intval($row['matches']);
    $accuracy = ($total_reports > 0) ? round(($matches / $total_reports) * 100, 1) : 100; // Default to 100 if no data
    $response['data']['ai_accuracy'] = $accuracy . "%";

    // 7. Storage Used
    // Mock reasonable calculation: Check size of storage folder vs some limit?
    // Let's just calculate folder size of 'storage' relative to 1GB for demo purposes?
    // Or just return a mocked value based on file count to be somewhat dynamic.
    $storage_dir = "../../storage/"; // Relative to api/admin/
    $size = 0;
    if (is_dir($storage_dir)) {
        foreach (new RecursiveIteratorIterator(new RecursiveDirectoryIterator($storage_dir)) as $file) {
            $size += $file->getSize();
        }
    }
    // Convert to Percentage of say 500MB
    $limit = 500 * 1024 * 1024; 
    $percentage = min(round(($size / $limit) * 100), 100);
    // Ensure at least some visibility if files exist
    if ($size > 0 && $percentage == 0) $percentage = 1;
    
    $response['data']['storage_used'] = $percentage . "%";


} catch (Exception $e) {
    $response['status'] = "error";
    $response['message'] = $e->getMessage();
}

echo json_encode($response);
?>
