<?php

namespace Database\Seeders;

use App\Models\Role;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class RoleSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $roles = [
            [
                'nombre' => 'Administrador',
                'descripcion' => 'Control total sobre el sistema'
            ],
            [
                'nombre' => 'Operador',
                'descripcion' => 'Gestión de operaciones diarias'
            ],
            [
                'nombre' => 'Proveedor',
                'descripcion' => 'Acceso limitado a funciones específicas de proveedores'
            ],
            [
                'nombre' => 'Auditor',
                'descripcion' => 'Auditoría y consulta de registros del sistema'
            ]
        ];

        foreach ($roles as $roleData) {
            Role::firstOrCreate(
                ['nombre' => $roleData['nombre']],
                ['descripcion' => $roleData['descripcion']]
            );
        }

        $this->command->info('Roles creados o verificados exitosamente.');
    }
}
