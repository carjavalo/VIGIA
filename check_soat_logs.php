<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\SoatEmailLog;
use Carbon\Carbon;

echo "VERIFICANDO LOGS DE EMAILS SOAT\n";
echo "===============================\n\n";

// Obtener todos los logs de hoy
$hoy = Carbon::now()->format('Y-m-d');
$logs = SoatEmailLog::whereDate('fecha_envio', $hoy)
    ->with(['user', 'vehiculo'])
    ->orderBy('created_at', 'desc')
    ->get();

echo "LOGS DE EMAILS ENVIADOS HOY ({$hoy}):\n";
echo "Total de registros: " . $logs->count() . "\n\n";

if ($logs->count() > 0) {
    foreach ($logs as $log) {
        echo "ID: {$log->id}\n";
        echo "Usuario: {$log->user->name} ({$log->user->email})\n";
        echo "Vehículo: {$log->placa_vehiculo} ({$log->vehiculo->marca} {$log->vehiculo->modelo})\n";
        echo "SOAT Vence: {$log->soat_vence->format('d/m/Y')}\n";
        echo "Días antes: {$log->dias_antes_vencimiento}\n";
        echo "Estado: {$log->estado_envio}\n";
        echo "Enviado: {$log->created_at->format('d/m/Y H:i:s')}\n";
        echo "---\n";
    }
    
    // Estadísticas
    $exitosos = $logs->where('estado_envio', 'enviado')->count();
    $fallidos = $logs->where('estado_envio', 'fallido')->count();
    
    echo "\nESTADÍSTICAS:\n";
    echo "✅ Exitosos: {$exitosos}\n";
    echo "❌ Fallidos: {$fallidos}\n";
    
    // Agrupar por vehículo
    $porVehiculo = $logs->groupBy('placa_vehiculo');
    echo "\nPOR VEHÍCULO:\n";
    foreach ($porVehiculo as $placa => $logsVehiculo) {
        echo "- {$placa}: {$logsVehiculo->count()} emails\n";
    }
    
    // Agrupar por usuario
    $porUsuario = $logs->groupBy('user.email');
    echo "\nPOR USUARIO:\n";
    foreach ($porUsuario as $email => $logsUsuario) {
        echo "- {$email}: {$logsUsuario->count()} emails\n";
    }
    
} else {
    echo "No se encontraron logs para hoy.\n";
}

echo "\n✅ VERIFICACIÓN COMPLETADA\n";
