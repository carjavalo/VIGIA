<?php

namespace App\Console\Commands;

use App\Mail\SoatReminderMail;
use App\Models\SoatEmailLog;
use App\Models\User;
use App\Models\Vehiculo;
use Carbon\Carbon;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;

class SendSoatReminders extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'soat:send-reminders {--dry-run : Ejecutar sin enviar emails reales}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Envía recordatorios por email sobre vencimientos de SOAT próximos (5 días antes)';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('🚗 Iniciando proceso de notificaciones SOAT...');

        $isDryRun = $this->option('dry-run');
        if ($isDryRun) {
            $this->warn('⚠️  MODO DRY-RUN: No se enviarán emails reales');
        }

        $hoy = Carbon::now()->startOfDay();
        $emailsEnviados = 0;
        $errores = 0;

        // Obtener usuarios con roles de Operador o Administrador
        $usuarios = User::whereHas('role', function ($query) {
            $query->whereIn('nombre', ['Operador', 'Administrador']);
        })
        ->where('estado', 'Activo')
        ->whereNotNull('email')
        ->get();

        if ($usuarios->isEmpty()) {
            $this->warn('⚠️  No se encontraron usuarios activos con roles de Operador o Administrador');
            return 0;
        }

        $this->info("👥 Usuarios encontrados: {$usuarios->count()}");

        // Para cada día de los próximos 5 días, buscar vehículos con SOAT que vence
        for ($dia = 1; $dia <= 5; $dia++) {
            $fechaVencimiento = $hoy->copy()->addDays($dia);

            $this->info("📅 Verificando vencimientos para: {$fechaVencimiento->format('d/m/Y')} (en {$dia} días)");

            // Buscar vehículos con SOAT que vence en esta fecha
            $vehiculos = Vehiculo::whereDate('SOAT_Vence', $fechaVencimiento)
                ->whereNotNull('SOAT_Vence')
                ->get();

            if ($vehiculos->isEmpty()) {
                $this->line("   ✅ No hay vehículos con SOAT venciendo en {$dia} días");
                continue;
            }

            $this->info("   🚗 Vehículos encontrados: {$vehiculos->count()}");

            foreach ($vehiculos as $vehiculo) {
                foreach ($usuarios as $usuario) {
                    try {
                        // Verificar si ya se envió un email para este vehículo, usuario y día
                        if (SoatEmailLog::yaEnviado($vehiculo->placa, $usuario->id, $hoy->format('Y-m-d'), $dia)) {
                            continue; // Ya se envió, saltar
                        }

                        if (!$isDryRun) {
                            // Enviar el email
                            Mail::to($usuario->email)->send(new SoatReminderMail($usuario, $vehiculo, $dia));
                        }

                        // Registrar el envío en el log
                        if (!$isDryRun) {
                            SoatEmailLog::create([
                                'placa_vehiculo' => $vehiculo->placa,
                                'user_id' => $usuario->id,
                                'soat_vence' => $vehiculo->SOAT_Vence,
                                'fecha_envio' => $hoy,
                                'dias_antes_vencimiento' => $dia,
                                'estado_envio' => 'enviado',
                            ]);
                        }

                        $emailsEnviados++;

                        $this->line("   ✅ Email " . ($isDryRun ? '[DRY-RUN] ' : '') . "enviado a {$usuario->email} para vehículo {$vehiculo->placa}");

                    } catch (\Exception $e) {
                        $errores++;

                        // Registrar el error en el log
                        if (!$isDryRun) {
                            SoatEmailLog::create([
                                'placa_vehiculo' => $vehiculo->placa,
                                'user_id' => $usuario->id,
                                'soat_vence' => $vehiculo->SOAT_Vence,
                                'fecha_envio' => $hoy,
                                'dias_antes_vencimiento' => $dia,
                                'estado_envio' => 'fallido',
                                'mensaje_error' => $e->getMessage(),
                            ]);
                        }

                        $this->error("   ❌ Error enviando email a {$usuario->email} para vehículo {$vehiculo->placa}: {$e->getMessage()}");

                        // Log del error
                        Log::error('Error enviando recordatorio SOAT', [
                            'usuario_email' => $usuario->email,
                            'vehiculo_placa' => $vehiculo->placa,
                            'dias_antes' => $dia,
                            'error' => $e->getMessage()
                        ]);
                    }
                }
            }
        }

        // Resumen final
        $this->info('');
        $this->info('📊 RESUMEN DEL PROCESO:');
        $this->info("✅ Emails enviados: {$emailsEnviados}");
        if ($errores > 0) {
            $this->error("❌ Errores: {$errores}");
        }

        if ($isDryRun) {
            $this->warn('⚠️  Recuerda: Este fue un DRY-RUN, no se enviaron emails reales');
        }

        $this->info('🏁 Proceso completado');

        return 0;
    }
}
