<?php
require_once 'db-config.php';
$db = getDB();
$stmt = $db->query("SELECT mechanic_id, tenant_id, full_name FROM mechanics");
$rows = $stmt->fetchAll();
header('Content-Type: application/json');
echo json_encode($rows, JSON_PRETTY_PRINT);
