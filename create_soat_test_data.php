<?php

// Este archivo está en la raíz del proyecto para crear datos de prueba para SOAT
require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Role;
use App\Models\Vehiculo;
use Illuminate\Support\Facades\Hash;
use Carbon\Carbon;

echo "🚗 Creando datos de prueba para sistema SOAT...\n\n";

// 1. Crear roles si no existen
echo "📋 Creando roles...\n";
$adminRole = Role::firstOrCreate(
    ['nombre' => 'Administrador'],
    ['descripcion' => 'Acceso completo a todas las funciones del sistema']
);

$operadorRole = Role::firstOrCreate(
    ['nombre' => 'Operador'],
    ['descripcion' => 'Acceso limitado a funciones operativas']
);

$proveedorRole = Role::firstOrCreate(
    ['nombre' => 'Proveedor'],
    ['descripcion' => 'Acceso limitado a gestión de facturas']
);

echo "✅ Roles creados: Administrador, Operador, Proveedor\n\n";

// 2. Crear usuarios de prueba
echo "👥 Creando usuarios de prueba...\n";

// Usuario Administrador
$admin = User::updateOrCreate(
    ['email' => 'admin@soattest.com'],
    [
        'nombre' => 'Admin',
        'apellido1' => 'SOAT',
        'apellido2' => 'Test',
        'password' => Hash::make('admin123'),
        'role_id' => $adminRole->id,
        'estado' => 'Activo',
        'contacto' => '601234567'
    ]
);

// Usuario Operador
$operador = User::updateOrCreate(
    ['email' => 'operador@soattest.com'],
    [
        'nombre' => 'Operador',
        'apellido1' => 'SOAT',
        'apellido2' => 'Test',
        'password' => Hash::make('operador123'),
        'role_id' => $operadorRole->id,
        'estado' => 'Activo',
        'contacto' => '602345678'
    ]
);

// Usuario Proveedor (no debería recibir emails)
$proveedor = User::updateOrCreate(
    ['email' => 'proveedor@soattest.com'],
    [
        'nombre' => 'Proveedor',
        'apellido1' => 'SOAT',
        'apellido2' => 'Test',
        'password' => Hash::make('proveedor123'),
        'role_id' => $proveedorRole->id,
        'estado' => 'Activo',
        'contacto' => '603456789'
    ]
);

echo "✅ Usuarios creados:\n";
echo "   - admin@soattest.com (Administrador)\n";
echo "   - operador@soattest.com (Operador)\n";
echo "   - proveedor@soattest.com (Proveedor - no recibirá emails)\n\n";

// 3. Crear vehículos de prueba con diferentes fechas de vencimiento SOAT
echo "🚗 Creando vehículos de prueba...\n";

$hoy = Carbon::now();

// Vehículo que vence en 1 día (URGENTE)
$vehiculo1 = Vehiculo::updateOrCreate(
    ['placa' => 'SOA001'],
    [
        'marca' => 'Toyota',
        'modelo' => 'Corolla',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'SOAT_Vence' => $hoy->copy()->addDay(),
        'RTM_Vence' => $hoy->copy()->addMonths(6),
        'serv_centro_costo' => 'CC001'
    ]
);

// Vehículo que vence en 3 días
$vehiculo2 = Vehiculo::updateOrCreate(
    ['placa' => 'SOA002'],
    [
        'marca' => 'Chevrolet',
        'modelo' => 'Spark',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'SOAT_Vence' => $hoy->copy()->addDays(3),
        'RTM_Vence' => $hoy->copy()->addMonths(4),
        'serv_centro_costo' => 'CC002'
    ]
);

// Vehículo que vence en 5 días
$vehiculo3 = Vehiculo::updateOrCreate(
    ['placa' => 'SOA003'],
    [
        'marca' => 'Renault',
        'modelo' => 'Logan',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'SOAT_Vence' => $hoy->copy()->addDays(5),
        'RTM_Vence' => $hoy->copy()->addMonths(8),
        'serv_centro_costo' => 'CC003'
    ]
);

// Vehículo que vence en 10 días (no debería enviar notificación)
$vehiculo4 = Vehiculo::updateOrCreate(
    ['placa' => 'SOA004'],
    [
        'marca' => 'Nissan',
        'modelo' => 'Versa',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'SOAT_Vence' => $hoy->copy()->addDays(10),
        'RTM_Vence' => $hoy->copy()->addMonths(3),
        'serv_centro_costo' => 'CC004'
    ]
);

// Vehículo que ya venció (no debería enviar notificación)
$vehiculo5 = Vehiculo::updateOrCreate(
    ['placa' => 'SOA005'],
    [
        'marca' => 'Hyundai',
        'modelo' => 'Accent',
        'estado' => 'Activo',
        'combustible' => 'Gasolina',
        'tipo_vehiculo' => 'Automóvil',
        'SOAT_Vence' => $hoy->copy()->subDays(2),
        'RTM_Vence' => $hoy->copy()->addMonths(2),
        'serv_centro_costo' => 'CC005'
    ]
);

echo "✅ Vehículos creados:\n";
echo "   - SOA001: Vence en 1 día ({$vehiculo1->SOAT_Vence->format('d/m/Y')}) - URGENTE\n";
echo "   - SOA002: Vence en 3 días ({$vehiculo2->SOAT_Vence->format('d/m/Y')})\n";
echo "   - SOA003: Vence en 5 días ({$vehiculo3->SOAT_Vence->format('d/m/Y')})\n";
echo "   - SOA004: Vence en 10 días ({$vehiculo4->SOAT_Vence->format('d/m/Y')}) - No notifica\n";
echo "   - SOA005: Ya venció ({$vehiculo5->SOAT_Vence->format('d/m/Y')}) - No notifica\n\n";

echo "🎉 ¡Datos de prueba creados exitosamente!\n\n";
echo "📧 Para probar el sistema:\n";
echo "   1. Ejecutar: php artisan soat:send-reminders --dry-run\n";
echo "   2. Ejecutar: php artisan soat:send-reminders (para envío real)\n\n";
echo "📝 Los emails se enviarán a:\n";
echo "   - admin@soattest.com\n";
echo "   - operador@soattest.com\n";
echo "   (El proveedor NO recibirá emails)\n\n";
echo "🔍 Vehículos que deberían generar notificaciones:\n";
echo "   - SOA001, SOA002, SOA003\n";
echo "   - Total de emails esperados: 6 (3 vehículos × 2 usuarios)\n";
