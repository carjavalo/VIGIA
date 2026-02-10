<?php

// Este archivo está en la raíz del proyecto para crear datos de prueba para RTM
require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Role;
use App\Models\Vehiculo;
use Illuminate\Support\Facades\Hash;
use Carbon\Carbon;

echo "🚗 Creando datos de prueba para sistema RTM...\n\n";

// 1. Verificar roles existentes
echo "📋 Verificando roles...\n";
$adminRole = Role::where('nombre', 'Administrador')->first();
$operadorRole = Role::where('nombre', 'Operador')->first();
$proveedorRole = Role::where('nombre', 'Proveedor')->first();

if (!$adminRole || !$operadorRole) {
    echo "❌ Error: No se encontraron los roles necesarios\n";
    exit(1);
}

echo "✅ Roles encontrados: Administrador, Operador\n\n";

// 2. Verificar usuarios existentes
echo "👥 Verificando usuarios de prueba...\n";

// Usuario Administrador
$admin = User::updateOrCreate(
    ['email' => 'admin@rtmtest.com'],
    [
        'nombre' => 'Admin',
        'apellido1' => 'RTM',
        'apellido2' => 'Test',
        'password' => Hash::make('admin123'),
        'role_id' => $adminRole->id,
        'estado' => 'Activo',
        'contacto' => '601234567'
    ]
);

// Usuario Operador
$operador = User::updateOrCreate(
    ['email' => 'operador@rtmtest.com'],
    [
        'nombre' => 'Operador',
        'apellido1' => 'RTM',
        'apellido2' => 'Test',
        'password' => Hash::make('operador123'),
        'role_id' => $operadorRole->id,
        'estado' => 'Activo',
        'contacto' => '602345678'
    ]
);

echo "✅ Usuarios creados:\n";
echo "   - admin@rtmtest.com (Administrador)\n";
echo "   - operador@rtmtest.com (Operador)\n\n";

// 3. Crear vehículos de prueba con diferentes fechas de vencimiento RTM
echo "🚗 Creando vehículos de prueba...\n";

$hoy = Carbon::now();

// Vehículo que vence en 1 día (CRÍTICO)
$vehiculo1 = Vehiculo::updateOrCreate(
    ['placa' => 'RTM001'],
    [
        'marca' => 'Toyota',
        'modelo' => 'Corolla',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'RTM_Vence' => $hoy->copy()->addDay(),
        'SOAT_Vence' => $hoy->copy()->addMonths(6),
        'serv_centro_costo' => 'CC001'
    ]
);

// Vehículo que vence en 3 días
$vehiculo2 = Vehiculo::updateOrCreate(
    ['placa' => 'RTM002'],
    [
        'marca' => 'Chevrolet',
        'modelo' => 'Spark',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'RTM_Vence' => $hoy->copy()->addDays(3),
        'SOAT_Vence' => $hoy->copy()->addMonths(4),
        'serv_centro_costo' => 'CC002'
    ]
);

// Vehículo que vence en 5 días
$vehiculo3 = Vehiculo::updateOrCreate(
    ['placa' => 'RTM003'],
    [
        'marca' => 'Renault',
        'modelo' => 'Logan',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'RTM_Vence' => $hoy->copy()->addDays(5),
        'SOAT_Vence' => $hoy->copy()->addMonths(8),
        'serv_centro_costo' => 'CC003'
    ]
);

// Vehículo que vence en 10 días (no debería enviar notificación)
$vehiculo4 = Vehiculo::updateOrCreate(
    ['placa' => 'RTM004'],
    [
        'marca' => 'Nissan',
        'modelo' => 'Versa',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'RTM_Vence' => $hoy->copy()->addDays(10),
        'SOAT_Vence' => $hoy->copy()->addMonths(3),
        'serv_centro_costo' => 'CC004'
    ]
);

// Vehículo que ya venció (no debería enviar notificación)
$vehiculo5 = Vehiculo::updateOrCreate(
    ['placa' => 'RTM005'],
    [
        'marca' => 'Hyundai',
        'modelo' => 'Accent',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'RTM_Vence' => $hoy->copy()->subDays(2),
        'SOAT_Vence' => $hoy->copy()->addMonths(2),
        'serv_centro_costo' => 'CC005'
    ]
);

echo "✅ Vehículos creados:\n";
echo "   - RTM001: Vence en 1 día ({$vehiculo1->RTM_Vence->format('d/m/Y')}) - CRÍTICO\n";
echo "   - RTM002: Vence en 3 días ({$vehiculo2->RTM_Vence->format('d/m/Y')})\n";
echo "   - RTM003: Vence en 5 días ({$vehiculo3->RTM_Vence->format('d/m/Y')})\n";
echo "   - RTM004: Vence en 10 días ({$vehiculo4->RTM_Vence->format('d/m/Y')}) - No notifica\n";
echo "   - RTM005: Ya venció ({$vehiculo5->RTM_Vence->format('d/m/Y')}) - No notifica\n\n";

echo "🎉 ¡Datos de prueba RTM creados exitosamente!\n\n";
echo "📧 Para probar el sistema:\n";
echo "   1. Ejecutar: php artisan rtm:send-reminders --dry-run\n";
echo "   2. Ejecutar: php artisan rtm:send-reminders (para envío real)\n\n";
echo "📝 Los emails se enviarán a:\n";
echo "   - admin@rtmtest.com\n";
echo "   - operador@rtmtest.com\n\n";
echo "🔍 Vehículos que deberían generar notificaciones:\n";
echo "   - RTM001, RTM002, RTM003\n";
echo "   - Total de emails esperados: 6 (3 vehículos × 2 usuarios)\n";
