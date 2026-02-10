<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Role;
use Illuminate\Support\Facades\Hash;

class AdminUserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Crear rol de administrador si no existe
        $adminRole = Role::firstOrCreate(
            ['nombre' => 'Administrador'],
            ['descripcion' => 'Acceso completo a todas las funciones del sistema']
        );
        
        // Crear rol de operador si no existe
        $operadorRole = Role::firstOrCreate(
            ['nombre' => 'Operador'],
            ['descripcion' => 'Acceso limitado a funciones operativas']
        );
        
        // Crear rol de proveedor si no existe
        $proveedorRole = Role::firstOrCreate(
            ['nombre' => 'Proveedor'],
            ['descripcion' => 'Acceso limitado a gestión de facturas']
        );
        
        // Crear usuario administrador
        User::updateOrCreate(
            ['email' => 'admin@ejemplo.com'],
            [
                'name' => 'Administrador',
                'nombre' => 'Admin',
                'apellido1' => 'Sistema',
                'apellido2' => '',
                'password' => Hash::make('admin123'),
                'role_id' => $adminRole->id,
                'estado' => 'Activo',
                'contacto' => '601234567'
            ]
        );
        
        // Crear usuario operador
        User::updateOrCreate(
            ['email' => 'operador@ejemplo.com'],
            [
                'name' => 'Operador Ejemplo',
                'nombre' => 'Operador',
                'apellido1' => 'Ejemplo',
                'apellido2' => '',
                'password' => Hash::make('operador123'),
                'role_id' => $operadorRole->id,
                'estado' => 'Activo',
                'contacto' => '602345678'
            ]
        );
        
        // Crear usuario proveedor
        User::updateOrCreate(
            ['email' => 'proveedor@ejemplo.com'],
            [
                'name' => 'Proveedor Ejemplo',
                'nombre' => 'Proveedor',
                'apellido1' => 'Ejemplo',
                'apellido2' => '',
                'password' => Hash::make('proveedor123'),
                'role_id' => $proveedorRole->id,
                'estado' => 'Activo',
                'contacto' => '603456789'
            ]
        );
    }
} 