<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Vehiculo;
use Carbon\Carbon;

echo "VERIFICANDO DATOS PARA PRUEBA SOAT\n";
echo "==================================\n\n";

// Verificar usuarios
$usuarios = User::whereHas('role', function ($query) {
    $query->whereIn('nombre', ['Operador', 'Administrador']);
})->where('estado', 'Activo')->with('role')->get();

echo "USUARIOS OBJETIVO:\n";
foreach ($usuarios as $usuario) {
    echo "- {$usuario->name} ({$usuario->email}) - {$usuario->role->nombre}\n";
}
echo "\n";

// Verificar vehículos próximos a vencer
$hoy = Carbon::now()->startOfDay();
echo "VEHÍCULOS CON SOAT PRÓXIMO A VENCER:\n";

$totalVehiculos = 0;
for ($dia = 1; $dia <= 5; $dia++) {
    $fecha = $hoy->copy()->addDays($dia);
    $vehiculos = Vehiculo::whereDate('SOAT_Vence', $fecha)->get();
    
    if ($vehiculos->count() > 0) {
        echo "Día +{$dia} ({$fecha->format('d/m/Y')}):\n";
        foreach ($vehiculos as $vehiculo) {
            echo "  - {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo}) - Vence: {$vehiculo->SOAT_Vence->format('d/m/Y')}\n";
            $totalVehiculos++;
        }
    }
}

$emailsEsperados = $totalVehiculos * $usuarios->count();
echo "\nRESUMEN:\n";
echo "- Usuarios: {$usuarios->count()}\n";
echo "- Vehículos: {$totalVehiculos}\n";
echo "- Emails esperados: {$emailsEsperados}\n";

if ($emailsEsperados == 0) {
    echo "\n⚠️ CREANDO DATOS DE PRUEBA...\n";
    
    // Crear datos si no existen
    exec('php create_soat_test_data.php', $output, $return_var);
    
    if ($return_var === 0) {
        echo "✅ Datos de prueba creados\n";
    } else {
        echo "❌ Error creando datos de prueba\n";
    }
}
