<?php
session_start();
require_once 'db-config.php';

try {
    $db = getDB();

    // 1. Determine target tenant_id (from ?tid=, active session, Josh Olan, or latest tenant)
    $tenantId = isset($_GET['tid']) ? (int)$_GET['tid'] : ($_SESSION['tenant_id'] ?? 0);

    if (!$tenantId) {
        $stmt = $db->query("SELECT tenant_id FROM users WHERE name LIKE '%Josh Olan%' AND tenant_id IS NOT NULL LIMIT 1");
        $tenantId = (int)$stmt->fetchColumn();
    }
    if (!$tenantId) {
        $stmt = $db->query("SELECT tenant_id FROM tenants WHERE owner_name LIKE '%Josh Olan%' LIMIT 1");
        $tenantId = (int)$stmt->fetchColumn();
    }
    if (!$tenantId) {
        $stmt = $db->query("SELECT tenant_id FROM tenants ORDER BY tenant_id DESC LIMIT 1");
        $tenantId = (int)$stmt->fetchColumn();
    }
    if (!$tenantId) {
        throw new Exception("No tenant found in database.");
    }

    // 2. Pick or create demo service
    $sStmt = $db->prepare("SELECT service_id, price FROM services WHERE tenant_id = ? AND status = 'ACTIVE' LIMIT 1");
    $sStmt->execute([$tenantId]);
    $service = $sStmt->fetch(PDO::FETCH_ASSOC);
    $serviceId = $service ? (int)$service['service_id'] : null;
    $amount = ($service && floatval($service['price']) > 0) ? floatval($service['price']) : 1500.00;

    if (!$serviceId) {
        $insS = $db->prepare("INSERT INTO services (tenant_id, service_name, description, price, status) VALUES (?, 'Full Diagnostic & Repair', 'Demo repair service', 1500.00, 'ACTIVE')");
        $insS->execute([$tenantId]);
        $serviceId = (int)$db->lastInsertId();
        $amount = 1500.00;
    }

    // 3. Create mechanics and bays for assignment columns
    $mechanics = [
        ['Miguel Santos (Demo)', 'Engine Specialist', 'AVAILABLE'],
        ['Andrea Cruz (Demo)', 'Electrical Specialist', 'AVAILABLE']
    ];
    $mechanicIds = [];
    foreach ($mechanics as $mechanic) {
        $findM = $db->prepare("SELECT mechanic_id FROM mechanics WHERE tenant_id = ? AND full_name = ? LIMIT 1");
        $findM->execute([$tenantId, $mechanic[0]]);
        $mechanicId = (int)$findM->fetchColumn();
        if (!$mechanicId) {
            $insM = $db->prepare("INSERT INTO mechanics (tenant_id, full_name, specialization, status) VALUES (?, ?, ?, ?)");
            $insM->execute([$tenantId, $mechanic[0], $mechanic[1], $mechanic[2]]);
            $mechanicId = (int)$db->lastInsertId();
        }
        $mechanicIds[] = $mechanicId;
    }

    $bayIds = [];
    foreach (['Bay 1 (Demo)', 'Bay 2 (Demo)'] as $bayName) {
        $findB = $db->prepare("SELECT bay_id FROM service_bays WHERE tenant_id = ? AND bay_name = ? LIMIT 1");
        $findB->execute([$tenantId, $bayName]);
        $bayId = (int)$findB->fetchColumn();
        if (!$bayId) {
            $insB = $db->prepare("INSERT INTO service_bays (tenant_id, bay_name, status) VALUES (?, ?, 'AVAILABLE')");
            $insB->execute([$tenantId, $bayName]);
            $bayId = (int)$db->lastInsertId();
        }
        $bayIds[] = $bayId;
    }

    // 4. Create four demo customers and vehicles
    $demos = [
        ['Juan Dela Cruz (Demo)', '09171234567', 'jbjalasco05@gmail.com', 'ABC 1234', 'Toyota', 'Vios', 2022],
        ['Maria Santos (Demo)', '09181234567', 'demo.maria@example.com', 'XYZ 5678', 'Honda', 'Civic', 2021],
        ['Carlos Reyes (Demo)', '09191234567', 'demo.carlos@example.com', 'LMN 9012', 'Mitsubishi', 'Montero Sport', 2023],
        ['Ana Mendoza (Demo)', '09201234567', 'demo.ana@example.com', 'PQR 3456', 'Ford', 'Ranger', 2020]
    ];

    $vehicleIds = [];
    foreach ($demos as $demo) {
        [$name, $mobile, $email, $plate, $make, $model, $year] = $demo;
        $cStmt = $db->prepare("SELECT customer_id FROM customers WHERE tenant_id = ? AND email = ? LIMIT 1");
        $cStmt->execute([$tenantId, $email]);
        $customerId = (int)$cStmt->fetchColumn();

        if (!$customerId) {
            $passHash = password_hash('DemoPass123!', PASSWORD_BCRYPT);
            $insC = $db->prepare("INSERT INTO customers (tenant_id, full_name, mobile, email, password_hash, status) VALUES (?, ?, ?, ?, ?, 'ACTIVE')");
            $insC->execute([$tenantId, $name, $mobile, $email, $passHash]);
            $customerId = (int)$db->lastInsertId();
        }

        $vStmt = $db->prepare("SELECT vehicle_id FROM vehicles WHERE tenant_id = ? AND plate_no = ? LIMIT 1");
        $vStmt->execute([$tenantId, $plate]);
        $vehicleId = (int)$vStmt->fetchColumn();

        if (!$vehicleId) {
            $insV = $db->prepare("INSERT INTO vehicles (customer_id, tenant_id, plate_no, make, model, year) VALUES (?, ?, ?, ?, ?, ?)");
            $insV->execute([$customerId, $tenantId, $plate, $make, $model, $year]);
            $vehicleId = (int)$db->lastInsertId();
        }
        $vehicleIds[] = $vehicleId;
    }

    // 5. Replace only records created by this demo seeder
    $deleteJobs = $db->prepare("DELETE FROM repair_jobs WHERE tenant_id = ? AND notes LIKE 'Demo seed:%'");
    $deleteJobs->execute([$tenantId]);

    $repairJobs = [
        ['IN_PROGRESS', $vehicleIds[0], $mechanicIds[0], $bayIds[0], 2850.00, 'Oil leak inspection and brake repair'],
        ['PENDING', $vehicleIds[1], null, null, 1200.00, 'Battery check and engine diagnostics'],
        ['COMPLETED', $vehicleIds[2], $mechanicIds[1], $bayIds[1], 4200.00, 'Air-conditioning repair completed'],
        ['CANCELLED', $vehicleIds[3], null, null, 950.00, 'Customer cancelled scheduled repair']
    ];

    $jobColumns = $db->query("SHOW COLUMNS FROM repair_jobs")->fetchAll(PDO::FETCH_COLUMN);
    $includeStarted = in_array('started_at', $jobColumns, true);
    $includeCompleted = in_array('completed_at', $jobColumns, true);
    $includePaymentStatus = in_array('payment_status', $jobColumns, true);

    $createdJobs = [];
    foreach ($repairJobs as $index => $job) {
        [$status, $vehicleId, $mechanicId, $bayId, $jobAmount, $remarks] = $job;
        $cStmt = $db->prepare("SELECT customer_id FROM vehicles WHERE vehicle_id = ? LIMIT 1");
        $cStmt->execute([$vehicleId]);
        $customerId = (int)$cStmt->fetchColumn();

        $columns = ['tenant_id', 'customer_id', 'vehicle_id', 'service_id', 'mechanic_id', 'bay_id', 'status', 'total_amount', 'notes', 'created_at', 'updated_at'];
        $placeholders = ['?', '?', '?', '?', '?', '?', '?', '?', '?', 'NOW()', 'NOW()'];
        $note = "Demo seed:" . $remarks;
        $values = [$tenantId, $customerId, $vehicleId, $serviceId, $mechanicId, $bayId, $status, $jobAmount, $note];

        if ($includePaymentStatus) {
            $columns[] = 'payment_status';
            $placeholders[] = '?';
            $values[] = $status === 'COMPLETED' ? 'UNPAID' : 'UNPAID';
        }
        if ($includeStarted) {
            $columns[] = 'started_at';
            $placeholders[] = $status === 'IN_PROGRESS' || $status === 'COMPLETED' ? 'NOW()' : 'NULL';
        }
        if ($includeCompleted) {
            $columns[] = 'completed_at';
            $placeholders[] = $status === 'COMPLETED' ? 'NOW()' : 'NULL';
        }
        $sql = "INSERT INTO repair_jobs (" . implode(', ', $columns) . ") VALUES (" . implode(', ', $placeholders) . ")";
        $insJ = $db->prepare($sql);
        $insJ->execute($values);
        $createdJobs[] = (int)$db->lastInsertId();
    }

    echo "<div style='font-family:sans-serif; max-width:540px; margin:40px auto; padding:24px; border:1px solid #d1d5db; border-radius:12px;'>";
    echo "<h2 style='color:#10b981; margin-top:0;'>✅ Dummy Repair Data Seeded!</h2>";
    echo "<ul>
            <li><b>Tenant ID:</b> {$tenantId}</li>
            <li><b>Jobs created:</b> " . count($createdJobs) . "</li>
            <li><b>IN_PROGRESS:</b> 1</li>
            <li><b>PENDING:</b> 1</li>
            <li><b>COMPLETED:</b> 1</li>
            <li><b>CANCELLED:</b> 1</li>
            <li><b>Mechanics:</b> " . count($mechanicIds) . "</li>
            <li><b>Bays:</b> " . count($bayIds) . "</li>
          </ul>";
    echo "<p>The dashboard should now show data in all Repair Job Orders tabs.</p>";
    echo "<p><a href='tenant-dashboard.php' style='display:inline-block; background:#6366f1; color:#fff; padding:10px 18px; border-radius:8px; text-decoration:none; font-weight:bold;'>Go to Tenant Dashboard</a></p>";
    echo "<hr><p style='color:#ef4444; font-size:0.85rem;'><b>Reminder:</b> Delete <code>demo-seed.php</code> after your demo.</p>";
    echo "</div>";
} catch (Throwable $e) {
    echo "<h3 style='color:red;'>Error: " . htmlspecialchars($e->getMessage()) . "</h3>";
}
?>