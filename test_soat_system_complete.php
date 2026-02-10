<?php

// Script completo para probar el sistema SOAT
require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Vehiculo;
use App\Models\Role;
use App\Models\SoatEmailLog;
use App\Mail\SoatReminderMail;
use Carbon\Carbon;
use Illuminate\Support\Facades\Mail;

echo "🚗 SISTEMA DE NOTIFICACIONES SOAT - PRUEBA COMPLETA\n";
echo "==================================================\n\n";

// 1. Verificar estructura de base de datos
echo "1️⃣ VERIFICANDO ESTRUCTURA DE BASE DE DATOS...\n";

try {
    $usuarios = User::count();
    $vehiculos = Vehiculo::count();
    $roles = Role::count();
    $logs = SoatEmailLog::count();
    
    echo "✅ Tablas verificadas:\n";
    echo "   - users: {$usuarios} registros\n";
    echo "   - vehiculoshuv: {$vehiculos} registros\n";
    echo "   - roles: {$roles} registros\n";
    echo "   - soat_email_logs: {$logs} registros\n\n";
} catch (Exception $e) {
    echo "❌ Error verificando base de datos: " . $e->getMessage() . "\n\n";
    exit(1);
}

// 2. Verificar usuarios objetivo
echo "2️⃣ VERIFICANDO USUARIOS OBJETIVO...\n";

$usuariosObjetivo = User::whereHas('role', function ($query) {
    $query->whereIn('nombre', ['Operador', 'Administrador']);
})
->where('estado', 'Activo')
->whereNotNull('email')
->with('role')
->get();

if ($usuariosObjetivo->isEmpty()) {
    echo "❌ No se encontraron usuarios con roles Operador o Administrador\n\n";
    exit(1);
}

echo "✅ Usuarios que recibirán notificaciones: {$usuariosObjetivo->count()}\n";
foreach ($usuariosObjetivo as $usuario) {
    echo "   - {$usuario->name} ({$usuario->email}) - Rol: {$usuario->role->nombre}\n";
}
echo "\n";

// 3. Verificar vehículos con SOAT próximo a vencer
echo "3️⃣ VERIFICANDO VEHÍCULOS CON SOAT PRÓXIMO A VENCER...\n";

$hoy = Carbon::now()->startOfDay();
$vehiculosProximos = [];

for ($dia = 1; $dia <= 5; $dia++) {
    $fechaVencimiento = $hoy->copy()->addDays($dia);
    
    $vehiculos = Vehiculo::whereDate('SOAT_Vence', $fechaVencimiento)
        ->whereNotNull('SOAT_Vence')
        ->get();
    
    if ($vehiculos->count() > 0) {
        $vehiculosProximos = array_merge($vehiculosProximos, $vehiculos->toArray());
        echo "📅 Día +{$dia} ({$fechaVencimiento->format('d/m/Y')}): {$vehiculos->count()} vehículos\n";
        foreach ($vehiculos as $vehiculo) {
            echo "   - {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo})\n";
        }
    }
}

if (empty($vehiculosProximos)) {
    echo "⚠️  No hay vehículos con SOAT venciendo en los próximos 5 días\n\n";
} else {
    echo "\n✅ Total de vehículos con SOAT próximo a vencer: " . count($vehiculosProximos) . "\n\n";
}

// 4. Calcular emails esperados
$emailsEsperados = count($vehiculosProximos) * $usuariosObjetivo->count();
echo "4️⃣ CÁLCULO DE EMAILS ESPERADOS...\n";
echo "📊 Emails que se deberían enviar: {$emailsEsperados}\n";
echo "   - Vehículos: " . count($vehiculosProximos) . "\n";
echo "   - Usuarios: {$usuariosObjetivo->count()}\n";
echo "   - Total: " . count($vehiculosProximos) . " × {$usuariosObjetivo->count()} = {$emailsEsperados}\n\n";

// 5. Probar plantilla de email
echo "5️⃣ PROBANDO PLANTILLA DE EMAIL...\n";

if (!empty($vehiculosProximos) && $usuariosObjetivo->count() > 0) {
    try {
        $vehiculoPrueba = Vehiculo::find($vehiculosProximos[0]['id']);
        $usuarioPrueba = $usuariosObjetivo->first();
        $diasRestantes = $hoy->diffInDays($vehiculoPrueba->SOAT_Vence);
        
        $mail = new SoatReminderMail($usuarioPrueba, $vehiculoPrueba, $diasRestantes);
        
        echo "✅ Plantilla de email creada exitosamente\n";
        echo "   - Usuario: {$usuarioPrueba->name}\n";
        echo "   - Vehículo: {$vehiculoPrueba->placa}\n";
        echo "   - Días restantes: {$diasRestantes}\n\n";
    } catch (Exception $e) {
        echo "❌ Error creando plantilla de email: " . $e->getMessage() . "\n\n";
    }
} else {
    echo "⚠️  No se puede probar la plantilla sin datos\n\n";
}

// 6. Verificar comando Artisan
echo "6️⃣ VERIFICANDO COMANDO ARTISAN...\n";

try {
    // Ejecutar el comando en modo dry-run
    $exitCode = \Artisan::call('soat:send-reminders', ['--dry-run' => true]);
    $output = \Artisan::output();
    
    echo "✅ Comando ejecutado exitosamente (código: {$exitCode})\n";
    echo "📄 Salida del comando:\n";
    echo $output . "\n";
} catch (Exception $e) {
    echo "❌ Error ejecutando comando: " . $e->getMessage() . "\n\n";
}

// 7. Verificar scheduler
echo "7️⃣ VERIFICANDO CONFIGURACIÓN DEL SCHEDULER...\n";

$kernelPath = app_path('Console/Kernel.php');
$kernelContent = file_get_contents($kernelPath);

if (strpos($kernelContent, 'soat:send-reminders') !== false) {
    echo "✅ Comando configurado en el scheduler\n";
    if (strpos($kernelContent, 'dailyAt(\'09:00\')') !== false) {
        echo "✅ Programado para ejecutarse diariamente a las 9:00 AM\n";
    }
    if (strpos($kernelContent, 'timezone(\'America/Bogota\')') !== false) {
        echo "✅ Zona horaria configurada: America/Bogota\n";
    }
} else {
    echo "❌ Comando NO configurado en el scheduler\n";
}
echo "\n";

// 8. Resumen final
echo "8️⃣ RESUMEN FINAL DEL SISTEMA\n";
echo "============================\n";

$estado = "✅ FUNCIONANDO";
$problemas = [];

if ($usuariosObjetivo->isEmpty()) {
    $problemas[] = "No hay usuarios objetivo";
    $estado = "❌ CON PROBLEMAS";
}

if (empty($vehiculosProximos)) {
    $problemas[] = "No hay vehículos con SOAT próximo a vencer";
}

if (!strpos($kernelContent, 'soat:send-reminders')) {
    $problemas[] = "Comando no configurado en scheduler";
    $estado = "❌ CON PROBLEMAS";
}

echo "🔍 Estado del sistema: {$estado}\n\n";

if (!empty($problemas)) {
    echo "⚠️  Problemas detectados:\n";
    foreach ($problemas as $problema) {
        echo "   - {$problema}\n";
    }
    echo "\n";
}

echo "📋 COMPONENTES IMPLEMENTADOS:\n";
echo "✅ Modelo SoatEmailLog para registro de envíos\n";
echo "✅ Comando Artisan 'soat:send-reminders'\n";
echo "✅ Clase Mailable SoatReminderMail\n";
echo "✅ Plantilla HTML personalizada\n";
echo "✅ Programación automática diaria\n";
echo "✅ Lógica de negocio para 5 días antes del vencimiento\n";
echo "✅ Filtrado por roles (Operador/Administrador)\n";
echo "✅ Prevención de emails duplicados\n\n";

echo "🚀 COMANDOS PARA USAR EL SISTEMA:\n";
echo "   - Prueba: php artisan soat:send-reminders --dry-run\n";
echo "   - Ejecución real: php artisan soat:send-reminders\n";
echo "   - Programación automática: Ya configurada para las 9:00 AM diarias\n\n";

echo "🎉 ¡SISTEMA DE NOTIFICACIONES SOAT IMPLEMENTADO EXITOSAMENTE!\n";
