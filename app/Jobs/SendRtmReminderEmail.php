<?php

namespace App\Jobs;

use App\Models\Vehiculo;
use App\Models\User;
use App\Models\RtmEmailLog;
use App\Mail\RtmReminderMail;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Log;
use Exception;

class SendRtmReminderEmail implements ShouldQueue
{
    use Queueable, InteractsWithQueue, SerializesModels;

    public Vehiculo $vehiculo;
    public User $user;
    public string $reminderType;

    /**
     * The number of times the job may be attempted.
     */
    public int $tries = 3;

    /**
     * The maximum number of seconds the job can run.
     */
    public int $timeout = 120;

    /**
     * Create a new job instance.
     */
    public function __construct(Vehiculo $vehiculo, User $user, string $reminderType)
    {
        $this->vehiculo = $vehiculo;
        $this->user = $user;
        $this->reminderType = $reminderType;
    }

    /**
     * Execute the job.
     */
    public function handle(): void
    {
        try {
            // Verificar si ya se envió este recordatorio
            if (RtmEmailLog::alreadySent($this->vehiculo->id, $this->user->id, $this->reminderType)) {
                Log::info("Recordatorio RTM ya enviado", [
                    'vehiculo_id' => $this->vehiculo->id,
                    'user_id' => $this->user->id,
                    'reminder_type' => $this->reminderType
                ]);
                return;
            }

            // Crear registro de log antes del envío
            $emailLog = RtmEmailLog::create([
                'vehiculo_id' => $this->vehiculo->id,
                'user_id' => $this->user->id,
                'email' => $this->user->email,
                'reminder_type' => $this->reminderType,
                'rtm_expiration_date' => $this->vehiculo->RTM_Vence,
                'placa_vehiculo' => $this->vehiculo->placa,
                'status' => 'queued'
            ]);

            // Enviar el email
            Mail::to($this->user->email)
                ->send(new RtmReminderMail($this->vehiculo, $this->user, $this->reminderType));

            // Marcar como enviado exitosamente
            $emailLog->markAsSent();

            Log::info("Recordatorio RTM enviado exitosamente", [
                'vehiculo_id' => $this->vehiculo->id,
                'user_id' => $this->user->id,
                'user_email' => $this->user->email,
                'reminder_type' => $this->reminderType,
                'placa_vehiculo' => $this->vehiculo->placa,
                'rtm_expiration_date' => $this->vehiculo->RTM_Vence->format('Y-m-d')
            ]);

        } catch (Exception $e) {
            // Marcar como fallido si existe el log
            if (isset($emailLog)) {
                $emailLog->markAsFailed($e->getMessage());
            }

            Log::error("Error enviando recordatorio RTM", [
                'vehiculo_id' => $this->vehiculo->id,
                'user_id' => $this->user->id,
                'user_email' => $this->user->email,
                'reminder_type' => $this->reminderType,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            // Re-lanzar la excepción para que el job se reintente
            throw $e;
        }
    }

    /**
     * Handle a job failure.
     */
    public function failed(Exception $exception): void
    {
        Log::error("Job de recordatorio RTM falló definitivamente", [
            'vehiculo_id' => $this->vehiculo->id,
            'user_id' => $this->user->id,
            'reminder_type' => $this->reminderType,
            'error' => $exception->getMessage()
        ]);
    }
}
