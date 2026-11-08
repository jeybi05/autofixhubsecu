<?php
require_once 'db-config.php';
$db = getDB();
$plans = $db->query("SELECT * FROM subscription_plans")->fetchAll(PDO::FETCH_ASSOC);
header('Content-Type: application/json');
echo json_encode($plans, JSON_PRETTY_PRINT);
?>
