<?php
require_once 'db-config.php';
$db = getDB();
$stmt = $db->query("SELECT * FROM backups");
$rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
print_r($rows);

$stmt = $db->query("SELECT COUNT(*) FROM audit_logs WHERE description LIKE '%backup%'");
echo "Audit logs count: " . $stmt->fetchColumn() . "\n";
?>
