<?php
require_once 'db.php';
$result = $conn->query("SHOW COLUMNS FROM ai_results");
while ($row = $result->fetch_assoc()) {
    echo $row['Field'] . " - " . $row['Type'] . "\n";
}
?>
