<?php

// Script para probar el comando SOAT directamente
require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Vehiculo;
use App\Models\Role;
use Carbon\Carbon;

echo "🔍 Verificando datos para el sistema SOAT...\n\n";

// Verificar usuarios
$usuarios = User::whereHas('role', function ($query) {
    $query->whereIn('nombre', ['Operador', 'Administrador']);
})
->where('estado', 'Activo')
->whereNotNull('email')
->get();

echo "👥 Usuarios encontrados: " . $usuarios->count() . "\n";
foreach ($usuarios as $usuario) {
    echo "   - {$usuario->email} ({$usuario->role->nombre})\n";
}
echo "\n";

// Verificar vehículos con SOAT próximo a vencer
$hoy = Carbon::now()->startOfDay();
echo "📅 Fecha actual: " . $hoy->format('d/m/Y') . "\n\n";

for ($dia = 1; $dia <= 5; $dia++) {
    $fechaVencimiento = $hoy->copy()->addDays($dia);
    
    $vehiculos = Vehiculo::whereDate('SOAT_Vence', $fechaVencimiento)
        ->whereNotNull('SOAT_Vence')
        ->get();
    
    echo "🚗 Vehículos con SOAT venciendo en {$dia} días ({$fechaVencimiento->format('d/m/Y')}): " . $vehiculos->count() . "\n";
    
    foreach ($vehiculos as $vehiculo) {
        echo "   - {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo}) - Vence: {$vehiculo->SOAT_Vence->format('d/m/Y')}\n";
    }
    echo "\n";
}

// Calcular total de emails que se deberían enviar
$totalVehiculos = 0;
for ($dia = 1; $dia <= 5; $dia++) {
    $fechaVencimiento = $hoy->copy()->addDays($dia);
    $count = Vehiculo::whereDate('SOAT_Vence', $fechaVencimiento)
        ->whereNotNull('SOAT_Vence')
        ->count();
    $totalVehiculos += $count;
}

$totalEmails = $totalVehiculos * $usuarios->count();
echo "📊 RESUMEN:\n";
echo "   - Usuarios que recibirán emails: {$usuarios->count()}\n";
echo "   - Vehículos con SOAT próximo a vencer: {$totalVehiculos}\n";
echo "   - Total de emails a enviar: {$totalEmails}\n\n";

if ($totalEmails > 0) {
    echo "✅ El sistema debería enviar {$totalEmails} emails\n";
} else {
    echo "⚠️  No hay emails para enviar. Verifica que:\n";
    echo "   1. Existan usuarios con roles Operador o Administrador\n";
    echo "   2. Existan vehículos con SOAT venciendo en los próximos 5 días\n";
    echo "   3. Los usuarios estén activos y tengan email\n";
}

echo "\n🔧 Para ejecutar el comando:\n";
echo "   php artisan soat:send-reminders --dry-run\n";
echo "   php artisan soat:send-reminders\n";
