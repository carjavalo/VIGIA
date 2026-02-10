<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use Illuminate\Support\Facades\DB;

echo "VERIFICACIÓN SIMPLE DE LOGS SOAT\n";
echo "================================\n\n";

try {
    // Contar registros en soat_email_logs
    $count = DB::table('soat_email_logs')->count();
    echo "Total de registros en soat_email_logs: {$count}\n";
    
    // Obtener los últimos 5 registros
    $logs = DB::table('soat_email_logs')
        ->orderBy('created_at', 'desc')
        ->limit(5)
        ->get();
    
    echo "\nÚltimos 5 registros:\n";
    foreach ($logs as $log) {
        echo "- ID: {$log->id}, Placa: {$log->placa_vehiculo}, Usuario: {$log->user_id}, Estado: {$log->estado_envio}\n";
    }
    
} catch (Exception $e) {
    echo "Error: " . $e->getMessage() . "\n";
}

echo "\n✅ VERIFICACIÓN COMPLETADA\n";
