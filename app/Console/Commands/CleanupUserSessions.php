<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\UserSession;

class CleanupUserSessions extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'sessions:cleanup {--force : Force cleanup without confirmation}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Cleanup expired and inactive user sessions';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        if (!$this->option('force')) {
            if (!$this->confirm('¿Desea proceder con la limpieza de sesiones expiradas?')) {
                $this->info('Operación cancelada.');
                return 0;
            }
        }

        $this->info('Iniciando limpieza de sesiones...');

        try {
            $result = UserSession::cleanupExpiredSessions();
            
            $this->info("✅ Limpieza completada:");
            $this->line("   - Sesiones marcadas como inactivas: {$result['inactive_sessions']}");
            $this->line("   - Sesiones antiguas eliminadas: {$result['deleted_sessions']}");
            
            // Mostrar estadísticas actuales
            $activeSessions = UserSession::where('is_active', true)->count();
            $totalSessions = UserSession::count();
            
            $this->info("📊 Estadísticas actuales:");
            $this->line("   - Sesiones activas: {$activeSessions}");
            $this->line("   - Total de sesiones: {$totalSessions}");
            
            return 0;
        } catch (\Exception $e) {
            $this->error("❌ Error durante la limpieza: " . $e->getMessage());
            return 1;
        }
    }
}
