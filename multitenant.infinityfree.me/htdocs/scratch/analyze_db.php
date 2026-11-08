<?php
require_once 'db-config.php';

try {
    $db = getDB();
    $tables_res = $db->query("SHOW TABLES");
    $tables = $tables_res->fetchAll(PDO::FETCH_COLUMN);

    echo "DATABASE ANALYSIS\n";
    echo "=================\n\n";

    foreach ($tables as $table) {
        echo "Table: $table\n";
        
        // Check engine
        $status_res = $db->query("SHOW TABLE STATUS LIKE '$table'");
        $status = $status_res->fetch();
        echo "Engine: " . $status['Engine'] . "\n";
        
        // Check columns
        $cols_res = $db->query("DESCRIBE $table");
        $cols = $cols_res->fetchAll();
        foreach ($cols as $col) {
            echo "  - " . $col['Field'] . " (" . $col['Type'] . ") " . ($col['Null'] === 'NO' ? 'NOT NULL' : 'NULL') . " " . $col['Default'] . "\n";
        }
        
        // Check data for 0s in likely relationship columns
        foreach ($cols as $col) {
            $field = $col['Field'];
            if (strpos($field, '_id') !== false) {
                $count_zero = $db->query("SELECT COUNT(*) FROM `$table` WHERE `$field` = '0'")->fetchColumn();
                if ($count_zero > 0) {
                    echo "  [DATA WARNING] Field '$field' has $count_zero records with value '0'\n";
                }
                
                // For appointments.service_id, check for commas
                if (($table === 'appointments' || $table === 'repair_jobs') && $field === 'service_id') {
                    $count_commas = $db->query("SELECT COUNT(*) FROM `$table` WHERE `$field` LIKE '%,%'")->fetchColumn();
                    if ($count_commas > 0) {
                        echo "  [DATA WARNING] Field '$field' has $count_commas records with comma-separated IDs\n";
                    }
                }
            }
        }
        echo "\n";
    }
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
