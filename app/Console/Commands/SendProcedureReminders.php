<?php

namespace App\Console\Commands;

use App\Models\EventoVehicular;
use App\Models\User;
use App\Models\ProcedureEmailLog;
use App\Jobs\SendProcedureReminderEmail;
use App\Helpers\ColombianDateHelper;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;

class SendProcedureReminders extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'procedure:send-reminders {--dry-run : Solo mostrar qué se enviaría sin enviar realmente}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Envía recordatorios automáticos de procedimientos vehiculares a usuarios (excepto Proveedores)';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('🚗 Iniciando envío de recordatorios de procedimientos...');

        $isDryRun = $this->option('dry-run');
        if ($isDryRun) {
            $this->warn('⚠️  MODO DRY-RUN: No se enviarán emails reales');
        }

        $now = ColombianDateHelper::now();
        $this->info("📅 Fecha/hora actual (Colombia): {$now->format('d/m/Y H:i:s')}");

        // Obtener usuarios que NO son proveedores
        $users = User::whereHas('role', function($query) {
            $query->where('nombre', '!=', 'Proveedor');
        })->where('estado', 'activo')->get();

        $this->info("👥 Usuarios elegibles para recordatorios: {$users->count()}");

        $totalReminders = 0;

        // Procesar cada tipo de recordatorio
        $reminderTypes = [
            '2_days_before' => ['days' => -2, 'description' => '2 días antes'],
            '1_day_before' => ['days' => -1, 'description' => '1 día antes'],
            'same_day' => ['days' => 0, 'description' => 'mismo día'],
            '1_day_after' => ['days' => 1, 'description' => '1 día después']
        ];

        foreach ($reminderTypes as $type => $config) {
            $this->info("\n📧 Procesando recordatorios: {$config['description']}");

            $targetDate = $now->copy()->addDays($config['days']);
            $startOfDay = $targetDate->copy()->startOfDay();
            $endOfDay = $targetDate->copy()->endOfDay();

            // Obtener procedimientos en el rango de fechas
            $procedures = EventoVehicular::whereBetween('fechahora_procedimiento', [$startOfDay, $endOfDay])
                ->get();

            $this->info("📋 Procedimientos encontrados para {$config['description']}: {$procedures->count()}");

            foreach ($procedures as $procedure) {
                foreach ($users as $user) {
                    // Verificar si ya se envió este recordatorio
                    if (ProcedureEmailLog::alreadySent($procedure->id, $user->id, $type)) {
                        continue;
                    }

                    if ($isDryRun) {
                        $this->line("   📤 [DRY-RUN] Enviaría a: {$user->email} - Vehículo: {$procedure->placa_vehiculo} - Tipo: {$type}");
                    } else {
                        // Enviar el recordatorio usando el job
                        SendProcedureReminderEmail::dispatch($procedure, $user, $type);
                        $this->line("   📤 Encolado para: {$user->email} - Vehículo: {$procedure->placa_vehiculo}");
                    }

                    $totalReminders++;
                }
            }
        }

        if ($isDryRun) {
            $this->info("\n✅ DRY-RUN completado. Se habrían enviado {$totalReminders} recordatorios.");
        } else {
            $this->info("\n✅ Proceso completado. Se encolaron {$totalReminders} recordatorios para envío.");
        }

        // Mostrar estadísticas
        $this->showStatistics();

        Log::info("Comando de recordatorios ejecutado", [
            'total_reminders' => $totalReminders,
            'dry_run' => $isDryRun,
            'executed_at' => $now->toDateTimeString()
        ]);

        return 0;
    }

    /**
     * Mostrar estadísticas de emails enviados
     */
    private function showStatistics(): void
    {
        $this->info("\n📊 Estadísticas de recordatorios (últimas 24 horas):");

        $last24Hours = ColombianDateHelper::now()->subDay();

        $stats = ProcedureEmailLog::where('created_at', '>=', $last24Hours)
            ->selectRaw('status, reminder_type, COUNT(*) as count')
            ->groupBy('status', 'reminder_type')
            ->get();

        $table = [];
        foreach ($stats as $stat) {
            $table[] = [
                'Tipo' => $this->getReminderTypeDescription($stat->reminder_type),
                'Estado' => ucfirst($stat->status),
                'Cantidad' => $stat->count
            ];
        }

        if (!empty($table)) {
            $this->table(['Tipo de Recordatorio', 'Estado', 'Cantidad'], $table);
        } else {
            $this->info("   No hay estadísticas disponibles para las últimas 24 horas.");
        }
    }

    /**
     * Obtener descripción del tipo de recordatorio
     */
    private function getReminderTypeDescription(string $type): string
    {
        return match($type) {
            '2_days_before' => '2 días antes',
            '1_day_before' => '1 día antes',
            'same_day' => 'Mismo día',
            '1_day_after' => '1 día después',
            default => $type
        };
    }
}
