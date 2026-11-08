<?php
require_once __DIR__ . '/../db-config.php';

$tables = [
    'master_services',
    'inventory_transactions',
    'support_messages',
    'tenant_payments',
    'audit_logs',
    'job_orders',
    'repair_status_logs',
    'system_backups',
    'repair_parts',
    'subscription_plans',
    'inventory',
    'shift_requests',
    'parts',
    'announcements',
    'backups',
    'tenant_subscriptions',
    'job_order_parts',
    'job_order_services',
    'system_settings',
    'tenants',
    'users',
    'customers',
    'mechanics',
    'vehicles',
    'appointments',
    'services',
    'service_categories'
];

$pdo = getDB();

foreach ($tables as $table) {
    echo "--- TABLE: $table ---\n";
    try {
        $stmt = $pdo->query("SHOW CREATE TABLE `$table` ");
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        if ($row) {
            echo $row['Create Table'] . ";\n\n";
        } else {
            echo "Table not found.\n\n";
        }
    } catch (Exception $e) {
        echo "Error: " . $e->getMessage() . "\n\n";
    }
}
