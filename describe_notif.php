<?php
include "db.php";
$result = $conn->query("DESCRIBE notifications");
while ($row = $result->fetch_assoc()) {
    print_r($row);
}
?>
