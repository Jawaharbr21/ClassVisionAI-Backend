<?php
// helper.php - small utilities

function safe_post($key, $default = null) {
    return isset($_POST[$key]) ? trim($_POST[$key]) : $default;
}
