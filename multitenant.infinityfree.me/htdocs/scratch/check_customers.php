<?php
require_once 'db-config.php';
try {
    $db = getDB();
    $stmt = $db->query("SELECT customer_id, tenant_id, email, full_name FROM customers WHERE tenant_id = 2");
    $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($rows, JSON_PRETTY_PRINT);
} catch (Exception $e) {
    echo $e->getMessage();
}
