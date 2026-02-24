<?php
header("Content-Type: application/json");
require_once "../db.php";

$id = $_POST['id'] ?? '';

if (empty($id) || !isset($_FILES['image'])) {
    echo json_encode(["status" => "error", "message" => "User ID and Image required"]);
    exit;
}

$uploadDir = "../../storage/profile_pics/";
if (!is_dir($uploadDir)) {
    mkdir($uploadDir, 0777, true);
}

$filename = "user_" . $id . "_" . time() . ".jpg";
$targetPath = $uploadDir . $filename;

if (move_uploaded_file($_FILES['image']['tmp_name'], $targetPath)) {
    // Save relative path to DB
    // Use full URL or relative path? Let's use relative for now, but API should ideally return full URL.
    // Storing relative path: storage/profile_pics/filename
    $dbPath = "storage/profile_pics/" . $filename;
    
    $query = "UPDATE users SET profile_pic = ? WHERE id = ?";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("si", $dbPath, $id);
    
    if ($stmt->execute()) {
        echo json_encode([
            "status" => "success", 
            "message" => "Profile picture uploaded",
            "image_url" => $dbPath
        ]);
    } else {
        echo json_encode(["status" => "error", "message" => "Database update failed"]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "File upload failed"]);
}
?>
