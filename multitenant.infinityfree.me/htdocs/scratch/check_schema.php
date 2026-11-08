<?php
require 'db-config.php';
$db = getDB();
$stmt = $db->query("DESCRIBE tenants");
$res = $stmt->fetchAll(PDO::FETCH_ASSOC);
echo json_encode($res, JSON_PRETTY_PRINT);
