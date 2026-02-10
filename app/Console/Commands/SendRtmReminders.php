<?php

namespace App\Console\Commands;

use App\Models\Vehiculo;
use App\Models\User;
use App\Models\RtmEmailLog;
use App\Jobs\SendRtmReminderEmail;
use App\Helpers\ColombianDateHelper;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;

class SendRtmReminders extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'rtm:send-reminders {--dry-run : Solo mostrar qué se enviaría sin enviar realmente}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Envía recordatorios automáticos de vencimiento de RTM a usuarios Operador y Administrador';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('🚗 Iniciando envío de recordatorios de RTM...');

        $isDryRun = $this->option('dry-run');
        if ($isDryRun) {
            $this->warn('⚠️  MODO DRY-RUN: No se enviarán emails reales');
        }

        $now = ColombianDateHelper::now();
        $this->info("📅 Fecha/hora actual (Colombia): {$now->format('d/m/Y H:i:s')}");

        // Obtener usuarios que son Operador o Administrador
        $users = User::whereHas('role', function($query) {
            $query->whereIn('nombre', ['Operador', 'Administrador']);
        })->where('estado', 'Activo')->get();

        $this->info("👥 Usuarios elegibles para recordatorios: {$users->count()}");

        $totalReminders = 0;

        // Procesar cada tipo de recordatorio (5 días antes hasta 1 día antes)
        $reminderTypes = [
            'day_5' => ['days' => 5, 'description' => '5 días antes'],
            'day_4' => ['days' => 4, 'description' => '4 días antes'],
            'day_3' => ['days' => 3, 'description' => '3 días antes'],
            'day_2' => ['days' => 2, 'description' => '2 días antes'],
            'day_1' => ['days' => 1, 'description' => '1 día antes']
        ];

        foreach ($reminderTypes as $type => $config) {
            $this->info("\n📧 Procesando recordatorios: {$config['description']}");

            $targetDate = $now->copy()->addDays($config['days'])->startOfDay();

            // Obtener vehículos con RTM que vence en la fecha objetivo
            $vehiculos = Vehiculo::whereDate('RTM_Vence', $targetDate->format('Y-m-d'))
                ->whereNotNull('RTM_Vence')
                ->get();

            $this->info("🚙 Vehículos con RTM venciendo {$config['description']}: {$vehiculos->count()}");

            foreach ($vehiculos as $vehiculo) {
                foreach ($users as $user) {
                    // Verificar si ya se envió este recordatorio
                    if (RtmEmailLog::alreadySent($vehiculo->id, $user->id, $type)) {
                        continue;
                    }

                    if ($isDryRun) {
                        $this->line("   📤 [DRY-RUN] Enviaría a: {$user->email} - Vehículo: {$vehiculo->placa} - RTM vence: {$vehiculo->RTM_Vence->format('d/m/Y')} - Tipo: {$type}");
                    } else {
                        // Enviar el recordatorio usando el job
                        SendRtmReminderEmail::dispatch($vehiculo, $user, $type);
                        $this->line("   📤 Encolado para: {$user->email} - Vehículo: {$vehiculo->placa} - RTM vence: {$vehiculo->RTM_Vence->format('d/m/Y')}");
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

        Log::info("Comando de recordatorios RTM ejecutado", [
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
        $this->info("\n📊 Estadísticas de recordatorios RTM (últimas 24 horas):");

        $last24Hours = ColombianDateHelper::now()->subDay();

        $stats = RtmEmailLog::where('created_at', '>=', $last24Hours)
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
            'day_5' => '5 días antes',
            'day_4' => '4 días antes',
            'day_3' => '3 días antes',
            'day_2' => '2 días antes',
            'day_1' => '1 día antes',
            default => $type
        };
    }
}
