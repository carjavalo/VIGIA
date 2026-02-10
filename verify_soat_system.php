<?php

// Verificación simple del sistema SOAT
require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

echo "VERIFICANDO SISTEMA SOAT...\n";
echo "===========================\n";

// Verificar que las clases existen
$clases = [
    'App\Models\SoatEmailLog',
    'App\Mail\SoatReminderMail',
    'App\Console\Commands\SendSoatReminders'
];

foreach ($clases as $clase) {
    if (class_exists($clase)) {
        echo "✅ Clase {$clase} existe\n";
    } else {
        echo "❌ Clase {$clase} NO existe\n";
    }
}

// Verificar que la vista existe
$vistaPath = resource_path('views/emails/soat-reminder.blade.php');
if (file_exists($vistaPath)) {
    echo "✅ Vista soat-reminder.blade.php existe\n";
} else {
    echo "❌ Vista soat-reminder.blade.php NO existe\n";
}

// Verificar migración
$migraciones = glob(database_path('migrations/*create_soat_email_logs_table.php'));
if (!empty($migraciones)) {
    echo "✅ Migración soat_email_logs existe\n";
} else {
    echo "❌ Migración soat_email_logs NO existe\n";
}

// Verificar scheduler
$kernelPath = app_path('Console/Kernel.php');
$kernelContent = file_get_contents($kernelPath);
if (strpos($kernelContent, 'soat:send-reminders') !== false) {
    echo "✅ Comando configurado en scheduler\n";
} else {
    echo "❌ Comando NO configurado en scheduler\n";
}

echo "\n🎉 VERIFICACIÓN COMPLETADA\n";
