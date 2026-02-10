<?php

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use App\Models\Vehiculo;
use App\Mail\RtmReminderMail;
use Illuminate\Support\Facades\Mail;

echo "🧪 PRUEBA ESPECÍFICA DEL EMAIL RTM\n";
echo "==================================\n\n";

// Obtener un usuario de prueba
$usuario = User::where('email', 'admin@rtmtest.com')->first();
if (!$usuario) {
    echo "❌ Usuario de prueba no encontrado\n";
    exit(1);
}

// Obtener un vehículo de prueba
$vehiculo = Vehiculo::where('placa', 'RTM001')->first();
if (!$vehiculo) {
    echo "❌ Vehículo de prueba no encontrado\n";
    exit(1);
}

echo "👤 Usuario: {$usuario->name} ({$usuario->email})\n";
echo "🚗 Vehículo: {$vehiculo->placa} ({$vehiculo->marca} {$vehiculo->modelo})\n";
echo "📅 RTM Vence: {$vehiculo->RTM_Vence->format('d/m/Y')}\n\n";

// Crear y probar el email
try {
    $mail = new RtmReminderMail($vehiculo, $usuario, 'day_1');
    
    echo "✅ Email RTM creado exitosamente\n";
    echo "📧 Asunto: " . $mail->envelope()->subject . "\n\n";
    
    // Enviar el email (en modo log)
    Mail::to($usuario->email)->send($mail);
    
    echo "✅ Email enviado exitosamente\n";
    echo "📝 Revisa los logs de Laravel para ver el contenido completo\n\n";
    
} catch (Exception $e) {
    echo "❌ Error: " . $e->getMessage() . "\n";
}

echo "🎉 PRUEBA COMPLETADA\n";
