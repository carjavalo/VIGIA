<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Vehiculo;
use App\Models\SoatEmailLog;
use App\Models\RtmEmailLog;
use Carbon\Carbon;

echo "📧 REPORTE FINAL DE EMAILS ENVIADOS\n";
echo "===================================\n\n";

$hoy = Carbon::now()->format('Y-m-d');

// 1. Verificar usuarios que recibieron emails
$usuarios = User::whereHas('role', function ($query) {
    $query->whereIn('nombre', ['Operador', 'Administrador']);
})->where('estado', 'Activo')->with('role')->get();

echo "👥 USUARIOS DESTINATARIOS:\n";
foreach ($usuarios as $usuario) {
    echo "- {$usuario->name} ({$usuario->email}) - {$usuario->role->nombre}\n";
}
echo "\n";

// 2. Verificar emails SOAT enviados hoy
echo "📧 EMAILS SOAT ENVIADOS HOY ({$hoy}):\n";
try {
    $soatLogs = SoatEmailLog::whereDate('fecha_envio', $hoy)
        ->with(['user', 'vehiculo'])
        ->orderBy('created_at', 'desc')
        ->get();

    if ($soatLogs->count() > 0) {
        echo "Total: {$soatLogs->count()} emails\n";
        foreach ($soatLogs->take(5) as $log) {
            echo "- {$log->user->email} → Vehículo {$log->placa_vehiculo} (SOAT vence: {$log->soat_vence->format('d/m/Y')}) - {$log->estado_envio}\n";
        }
        if ($soatLogs->count() > 5) {
            echo "... y " . ($soatLogs->count() - 5) . " más\n";
        }
    } else {
        echo "No se encontraron emails SOAT para hoy\n";
    }
} catch (Exception $e) {
    echo "Error verificando logs SOAT: " . $e->getMessage() . "\n";
}

echo "\n";

// 3. Verificar emails RTM enviados hoy
echo "📧 EMAILS RTM ENVIADOS HOY ({$hoy}):\n";
try {
    $rtmLogs = RtmEmailLog::whereDate('created_at', $hoy)
        ->with(['user', 'vehiculo'])
        ->orderBy('created_at', 'desc')
        ->get();

    if ($rtmLogs->count() > 0) {
        echo "Total: {$rtmLogs->count()} emails\n";
        foreach ($rtmLogs->take(5) as $log) {
            echo "- {$log->user->email} → Vehículo {$log->placa_vehiculo} (RTM vence: {$log->rtm_expiration_date->format('d/m/Y')}) - {$log->status}\n";
        }
        if ($rtmLogs->count() > 5) {
            echo "... y " . ($rtmLogs->count() - 5) . " más\n";
        }
    } else {
        echo "No se encontraron emails RTM para hoy\n";
    }
} catch (Exception $e) {
    echo "Error verificando logs RTM: " . $e->getMessage() . "\n";
}

echo "\n";

// 4. Verificar vehículos con vencimientos próximos
$hoyCarbon = Carbon::now()->startOfDay();
echo "🚗 VEHÍCULOS CON VENCIMIENTOS PRÓXIMOS:\n";

echo "\nSOAT (próximos 5 días):\n";
for ($dia = 1; $dia <= 5; $dia++) {
    $fecha = $hoyCarbon->copy()->addDays($dia);
    $vehiculos = Vehiculo::whereDate('SOAT_Vence', $fecha)->whereNotNull('SOAT_Vence')->get();
    if ($vehiculos->count() > 0) {
        echo "Día +{$dia} ({$fecha->format('d/m/Y')}): {$vehiculos->count()} vehículos\n";
        foreach ($vehiculos as $vehiculo) {
            echo "  - {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo})\n";
        }
    }
}

echo "\nRTM (próximos 5 días):\n";
for ($dia = 1; $dia <= 5; $dia++) {
    $fecha = $hoyCarbon->copy()->addDays($dia);
    $vehiculos = Vehiculo::whereDate('RTM_Vence', $fecha)->whereNotNull('RTM_Vence')->get();
    if ($vehiculos->count() > 0) {
        echo "Día +{$dia} ({$fecha->format('d/m/Y')}): {$vehiculos->count()} vehículos\n";
        foreach ($vehiculos as $vehiculo) {
            echo "  - {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo})\n";
        }
    }
}

echo "\n🎉 REPORTE COMPLETADO\n";
echo "\n📝 NOTA: Los emails se envían en modo 'log' por lo que aparecen en storage/logs/laravel.log\n";
echo "Para envío real por SMTP, configura las variables MAIL_* en el archivo .env\n";
