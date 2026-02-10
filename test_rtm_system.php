<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Vehiculo;
use Carbon\Carbon;

echo "🚗 VERIFICANDO SISTEMA RTM\n";
echo "==========================\n\n";

// 1. Verificar usuarios objetivo
$usuarios = User::whereHas('role', function ($query) {
    $query->whereIn('nombre', ['Operador', 'Administrador']);
})->where('estado', 'Activo')->with('role')->get();

echo "👥 USUARIOS OBJETIVO:\n";
foreach ($usuarios as $usuario) {
    echo "- {$usuario->name} ({$usuario->email}) - {$usuario->role->nombre}\n";
}
echo "\n";

// 2. Verificar vehículos con RTM próximo a vencer
$hoy = Carbon::now()->startOfDay();
echo "📅 FECHA ACTUAL: " . $hoy->format('d/m/Y') . "\n\n";

echo "🚗 VEHÍCULOS CON RTM PRÓXIMO A VENCER:\n";

$totalVehiculos = 0;
for ($dia = 1; $dia <= 5; $dia++) {
    $fecha = $hoy->copy()->addDays($dia);
    $vehiculos = Vehiculo::whereDate('RTM_Vence', $fecha)->get();
    
    if ($vehiculos->count() > 0) {
        echo "Día +{$dia} ({$fecha->format('d/m/Y')}):\n";
        foreach ($vehiculos as $vehiculo) {
            echo "  - {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo}) - Vence: {$vehiculo->RTM_Vence->format('d/m/Y')}\n";
            $totalVehiculos++;
        }
    }
}

$emailsEsperados = $totalVehiculos * $usuarios->count();
echo "\n📊 RESUMEN:\n";
echo "- Usuarios: {$usuarios->count()}\n";
echo "- Vehículos: {$totalVehiculos}\n";
echo "- Emails esperados: {$emailsEsperados}\n\n";

// 3. Ejecutar comando en modo dry-run
echo "🧪 EJECUTANDO COMANDO RTM (DRY-RUN):\n";
echo "=====================================\n";

try {
    $exitCode = \Artisan::call('rtm:send-reminders', ['--dry-run' => true]);
    $output = \Artisan::output();
    
    echo "✅ Comando ejecutado exitosamente (código: {$exitCode})\n";
    echo "📄 Salida del comando:\n";
    echo $output . "\n";
} catch (Exception $e) {
    echo "❌ Error ejecutando comando: " . $e->getMessage() . "\n\n";
}

echo "🎉 VERIFICACIÓN RTM COMPLETADA\n";
