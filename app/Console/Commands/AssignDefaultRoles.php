<?php

namespace App\Console\Commands;

use App\Models\User;
use App\Models\Role;
use Illuminate\Console\Command;

class AssignDefaultRoles extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'users:assign-default-roles {--role=Proveedor : El rol por defecto a asignar}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Asigna el rol por defecto a usuarios que no tienen rol asignado';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $defaultRoleName = $this->option('role');

        $this->info("Buscando usuarios sin rol asignado...");

        // Obtener usuarios sin rol
        $usersWithoutRole = User::whereNull('role_id')->get();

        if ($usersWithoutRole->isEmpty()) {
            $this->info('✅ Todos los usuarios ya tienen un rol asignado.');
            return Command::SUCCESS;
        }

        // Verificar que el rol existe
        $defaultRole = Role::where('nombre', $defaultRoleName)->first();
        if (!$defaultRole) {
            $this->error("❌ El rol '{$defaultRoleName}' no existe en la base de datos.");
            $this->info("Roles disponibles:");
            Role::all()->each(function ($role) {
                $this->line("  - {$role->nombre}");
            });
            return Command::FAILURE;
        }

        $this->info("Encontrados {$usersWithoutRole->count()} usuarios sin rol.");
        $this->info("Asignando rol '{$defaultRoleName}'...");

        $successCount = 0;
        $errorCount = 0;

        foreach ($usersWithoutRole as $user) {
            try {
                $user->update(['role_id' => $defaultRole->id]);
                $this->line("✅ {$user->nombre} {$user->apellido1} ({$user->email})");
                $successCount++;
            } catch (\Exception $e) {
                $this->error("❌ Error con {$user->email}: {$e->getMessage()}");
                $errorCount++;
            }
        }

        $this->newLine();
        $this->info("📊 Resumen:");
        $this->info("  - Usuarios procesados exitosamente: {$successCount}");
        if ($errorCount > 0) {
            $this->warn("  - Errores: {$errorCount}");
        }

        return Command::SUCCESS;
    }
}
