<?php
require 'db-config.php';
$db = getDB();
$stmt = $db->query("SELECT tenant_id, shop_name, status FROM tenants ORDER BY tenant_id DESC LIMIT 10");
$res = $stmt->fetchAll(PDO::FETCH_ASSOC);
echo json_encode($res, JSON_PRETTY_PRINT);
