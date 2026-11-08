<?php
require_once 'db-config.php';
$db = getDB();
$tenant_id = 2; // Hardcoding based on context if possible, or just checking all
$stmt = $db->prepare("SELECT job_id, status, payment_status, total_amount FROM repair_jobs WHERE tenant_id = ? AND status = 'COMPLETED'");
$stmt->execute([$tenant_id]);
$jobs = $stmt->fetchAll(PDO::FETCH_ASSOC);
echo "JOBS FOR TENANT $tenant_id:\n";
print_r($jobs);

$stmt = $db->prepare("SELECT SUM(total_amount) FROM repair_jobs WHERE tenant_id = ? AND status = 'COMPLETED' AND (payment_status = 'UNPAID' OR payment_status IS NULL OR payment_status = '')");
$stmt->execute([$tenant_id]);
echo "SUM: " . $stmt->fetchColumn() . "\n";
?>
