<?php
require_once 'db-config.php';
try {
    $db = getDB();
    
    echo "<h1>Subscription Plans</h1>";
    $plans = $db->query("SELECT * FROM subscription_plans")->fetchAll();
    echo "<pre>" . print_r($plans, true) . "</pre>";
    
    echo "<h1>Tenant Subscriptions</h1>";
    $subs = $db->query("SELECT * FROM tenant_subscriptions")->fetchAll();
    echo "<pre>" . print_r($subs, true) . "</pre>";
    
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
