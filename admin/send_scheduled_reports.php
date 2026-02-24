<?php
require_once '../db.php';

// Set time limit to avoid timeouts if many reports
set_time_limit(300);

echo "Starting scheduled reports processing...\n";

// Fetch all active schedules
$sql = "SELECT * FROM scheduled_reports";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        $userId = $row['user_id'];
        $email = $row['email'];
        $frequency = $row['frequency'];
        
        echo "Processing schedule for User ID: $userId, Email: $email ($frequency)...\n";
        
        // 1. Generate CSV Content
        // We can fetch it via HTTP from the existing export script to reuse logic
        // Ensure the URL is correct for your environment
        $reportUrl = "http://localhost/classvision/api/export_reports.php?user_id=" . $userId . "&format=csv";
        
        // Use a stream context to handle potential issues
        $context = stream_context_create([
            "http" => [
                "timeout" => 30,
                "ignore_errors" => true
            ]
        ]);
        
        $csvContent = file_get_contents($reportUrl, false, $context);
        
        if ($csvContent === false || empty($csvContent)) {
            echo " - Failed to fetch report content. Skipping.\n";
            continue;
        }
        
        // 2. Send Email with Attachment
        $subject = "Your Scheduled Attendance Report ($frequency)";
        $filename = "attendance_report_" . date('Y-m-d') . ".csv";
        
        $boundary = md5("random"); // Define boundary for multipart email
        
        // Headers
        $headers = "MIME-Version: 1.0\r\n";
        $headers .= "From: no-reply@classvisionai.com\r\n";
        $headers .= "Content-Type: multipart/mixed; boundary=\"$boundary\"\r\n";
        
        // Body (Multipart)
        $message = "--$boundary\r\n";
        $message .= "Content-Type: text/plain; charset=ISO-8859-1\r\n";
        $message .= "Content-Transfer-Encoding: 7bit\r\n\r\n";
        $message .= "Hello,\r\n\nPlease find attached your scheduled attendance report.\r\n\r\nRegards,\r\nClassVisionAI Team\r\n";
        
        // Attachment
        $message .= "--$boundary\r\n";
        $message .= "Content-Type: text/csv; name=\"$filename\"\r\n";
        $message .= "Content-Disposition: attachment; filename=\"$filename\"\r\n";
        $message .= "Content-Transfer-Encoding: base64\r\n\r\n";
        $message .= chunk_split(base64_encode($csvContent));
        $message .= "--$boundary--";
        
        // Send
        if (mail($email, $subject, $message, $headers)) {
             echo " - Email sent successfully to $email\n";
        } else {
             echo " - Email sending failed (Check mail server config)\n";
        }
    }
} else {
    echo "No schedules found.\n";
}

echo "Done.\n";
?>
