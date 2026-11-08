<?php
require_once 'db-config.php';
$db = getDB();
$stmt = $db->query("DESCRIBE payments");
print_r($stmt->fetchAll(PDO::FETCH_ASSOC));
?>
