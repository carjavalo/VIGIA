<?php

// Este archivo está en la raíz del proyecto
require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;

$users = User::all();

if ($users->count() > 0) {
    echo "Se encontraron " . $users->count() . " usuarios:\n";
    foreach ($users as $user) {
        echo "- {$user->name} (Email: {$user->email}, Rol: " . ($user->role ? $user->role->nombre : 'Sin rol') . ")\n";
    }
} else {
    echo "No se encontraron usuarios en la base de datos.\n";
} 