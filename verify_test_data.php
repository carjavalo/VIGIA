<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Vehiculo;
use Carbon\Carbon;

echo "🔍 VERIFICANDO DATOS DE PRUEBA PARA RTM Y SOAT\n";
echo "==============================================\n\n";

// 1. Verificar usuarios objetivo
$usuarios = User::whereHas('role', function ($query) {
    $query->whereIn('nombre', ['Operador', 'Administrador']);
})->where('estado', 'Activo')->with('role')->get();

echo "👥 USUARIOS QUE RECIBIRÁN EMAILS:\n";
foreach ($usuarios as $usuario) {
    echo "- {$usuario->name} ({$usuario->email}) - {$usuario->role->nombre}\n";
}
echo "Total usuarios: {$usuarios->count()}\n\n";

// 2. Verificar vehículos con RTM próximo a vencer
$hoy = Carbon::now()->startOfDay();
echo "📅 FECHA ACTUAL: " . $hoy->format('d/m/Y') . "\n\n";

echo "🚗 VEHÍCULOS CON RTM PRÓXIMO A VENCER:\n";
$totalRtm = 0;
for ($dia = 1; $dia <= 5; $dia++) {
    $fecha = $hoy->copy()->addDays($dia);
    $vehiculos = Vehiculo::whereDate('RTM_Vence', $fecha)->whereNotNull('RTM_Vence')->get();
    
    if ($vehiculos->count() > 0) {
        echo "Día +{$dia} ({$fecha->format('d/m/Y')}):\n";
        foreach ($vehiculos as $vehiculo) {
            echo "  - {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo}) - RTM vence: {$vehiculo->RTM_Vence->format('d/m/Y')}\n";
            $totalRtm++;
        }
    }
}

echo "\n🚗 VEHÍCULOS CON SOAT PRÓXIMO A VENCER:\n";
$totalSoat = 0;
for ($dia = 1; $dia <= 5; $dia++) {
    $fecha = $hoy->copy()->addDays($dia);
    $vehiculos = Vehiculo::whereDate('SOAT_Vence', $fecha)->whereNotNull('SOAT_Vence')->get();
    
    if ($vehiculos->count() > 0) {
        echo "Día +{$dia} ({$fecha->format('d/m/Y')}):\n";
        foreach ($vehiculos as $vehiculo) {
            echo "  - {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo}) - SOAT vence: {$vehiculo->SOAT_Vence->format('d/m/Y')}\n";
            $totalSoat++;
        }
    }
}

$emailsRtm = $totalRtm * $usuarios->count();
$emailsSoat = $totalSoat * $usuarios->count();

echo "\n📊 RESUMEN DE EMAILS A ENVIAR:\n";
echo "- RTM: {$totalRtm} vehículos × {$usuarios->count()} usuarios = {$emailsRtm} emails\n";
echo "- SOAT: {$totalSoat} vehículos × {$usuarios->count()} usuarios = {$emailsSoat} emails\n";
echo "- TOTAL: " . ($emailsRtm + $emailsSoat) . " emails\n\n";

if ($totalRtm == 0 && $totalSoat == 0) {
    echo "⚠️ No hay vehículos con vencimientos próximos. Creando datos de prueba...\n\n";
    
    // Crear datos de prueba si no existen
    exec('php create_rtm_test_data.php', $output1, $return1);
    exec('php create_soat_test_data.php', $output2, $return2);
    
    if ($return1 === 0 && $return2 === 0) {
        echo "✅ Datos de prueba creados para RTM y SOAT\n";
    } else {
        echo "❌ Error creando datos de prueba\n";
    }
}

echo "🎯 LISTO PARA ENVIAR EMAILS DE PRUEBA\n";
