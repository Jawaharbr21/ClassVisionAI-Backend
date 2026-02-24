<?php
include "db.php";
$result = $conn->query("DESCRIBE reports");
while ($row = $result->fetch_assoc()) {
    print_r($row);
}
?>
