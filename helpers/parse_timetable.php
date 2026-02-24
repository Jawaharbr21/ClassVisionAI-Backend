<?php
require_once "../db.php";

function parseTimetable($filePath) {
    global $conn;
    
    if (($handle = fopen($filePath, "r")) !== FALSE) {
        // Skip header
        fgetcsv($handle);
        
        while (($data = fgetcsv($handle, 1000, ",")) !== FALSE) {
            // New Format based on User Screenshot:
            // Col 0: Index (1, 2...)
            // Col 1: Course Code (e.g. ACA0315)
            // Col 2: Course Name (e.g. Farm Machinery)
            // Col 3: Slot
            // ...
            
            // Skip empty rows
            if (count($data) < 3 || empty($data[1])) {
                continue;
            }

            $courseCode = trim($data[1]);
            $courseName = trim($data[2]);

            // VALIDATION: Skip garbage rows
            // 1. Must start with Letter/Number
            // 2. Must not contain '?'
            // 3. Must not be a Header row (e.g. contains 'Course Code' or 'Slot')
            if (!preg_match('/^[A-Za-z0-9]/', $courseCode) || 
                strpos($courseCode, '?') !== false ||
                stripos($courseCode, 'Course') !== false ||
                stripos($courseCode, 'Slot') !== false) {
                continue;
            }

            // User Instruction: "only can take the course code and course name rest of it don take it"
            
            // 1. Get/Create Course
            $courseId = null;
            $stmtC = $conn->prepare("SELECT id FROM courses WHERE course_code = ?");
            if ($stmtC) {
                $stmtC->bind_param("s", $courseCode);
                $stmtC->execute();
                $resC = $stmtC->get_result();
                if ($row = $resC->fetch_assoc()) {
                    $courseId = $row['id'];
                    // Update name if valid
                    if (!empty($courseName)) {
                        $updC = $conn->prepare("UPDATE courses SET course_name = ? WHERE id = ?");
                        $updC->bind_param("si", $courseName, $courseId);
                        $updC->execute();
                    }
                } else {
                    $insC = $conn->prepare("INSERT INTO courses (course_code, course_name) VALUES (?, ?)");
                    $insC->bind_param("ss", $courseCode, $courseName);
                    $insC->execute();
                    $courseId = $conn->insert_id;
                }
            }

            // Skipping Room, Faculty, Session processing as per request "rest of it don take it"
            continue; 

            /* Legacy Mapping (Disabled)
            $date = trim($data[0]);
            $start = trim($data[1]);
            ...
            */

            // 1. Get/Create Course

            // 1. Get/Create Course
            $courseId = null;
            $stmtC = $conn->prepare("SELECT id FROM courses WHERE course_code = ?");
            if ($stmtC) {
                $stmtC->bind_param("s", $courseCode);
                $stmtC->execute();
                $resC = $stmtC->get_result();
                if ($row = $resC->fetch_assoc()) {
                    $courseId = $row['id'];
                    // Update name if missing
                    if (!empty($courseName)) {
                        $updC = $conn->prepare("UPDATE courses SET course_name = ? WHERE id = ?");
                        $updC->bind_param("si", $courseName, $courseId);
                        $updC->execute();
                    }
                } else {
                    $insC = $conn->prepare("INSERT INTO courses (course_code, course_name) VALUES (?, ?)");
                    $insC->bind_param("ss", $courseCode, $courseName);
                    $insC->execute();
                    $courseId = $conn->insert_id;
                }
            }
            
            // 2. Get/Create Room
            $roomId = null;
            $stmtR = $conn->prepare("SELECT id FROM room_camera_mapping WHERE room_name = ?");
            if ($stmtR) {
                $stmtR->bind_param("s", $roomName);
                $stmtR->execute();
                $resR = $stmtR->get_result();
                if ($row = $resR->fetch_assoc()) {
                    $roomId = $row['id'];
                } else {
                    $stmtRoom = $conn->prepare("INSERT INTO room_camera_mapping (room_name, camera_id) VALUES (?, ?)");
                    $camId = "CAM_" . preg_replace('/[^A-Za-z0-9]/', '', $roomName); // Clean cam ID
                    $stmtRoom->bind_param("ss", $roomName, $camId);
                    $stmtRoom->execute();
                    $roomId = $conn->insert_id;
                }
            }
            
            // 3. Get Faculty
            $facultyId = null;
            $stmtF = $conn->prepare("SELECT id FROM users WHERE reg_no = ?");
            if ($stmtF) {
                $stmtF->bind_param("s", $facultyReg);
                $stmtF->execute();
                $resF = $stmtF->get_result();
                if ($row = $resF->fetch_assoc()) {
                    $facultyId = $row['id'];
                } else {
                    continue; // Skip if faculty not found
                }
            }
            
            // 4. Insert Session
            $stmt = $conn->prepare("INSERT INTO sessions (course_id, room_id, faculty_id, session_date, start_time, end_time) VALUES (?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("iiisss", $courseId, $roomId, $facultyId, $date, $start, $end);
            $stmt->execute();
        }
        fclose($handle);
        return true;
    }
    return false;
}
?>
