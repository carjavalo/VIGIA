<?php

namespace App\Jobs;

use App\Models\EventoVehicular;
use App\Models\User;
use App\Models\ProcedureEmailLog;
use App\Mail\ProcedureReminderMail;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Log;
use Exception;

class SendProcedureReminderEmail implements ShouldQueue
{
    use Queueable, InteractsWithQueue, SerializesModels;

    public $tries = 3; // Número de intentos
    public $timeout = 60; // Timeout en segundos
    public $backoff = [30, 60, 120]; // Tiempo de espera entre reintentos

    public EventoVehicular $procedure;
    public User $user;
    public string $reminderType;

    /**
     * Create a new job instance.
     */
    public function __construct(EventoVehicular $procedure, User $user, string $reminderType)
    {
        $this->procedure = $procedure;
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
            if (ProcedureEmailLog::alreadySent($this->procedure->id, $this->user->id, $this->reminderType)) {
                Log::info("Recordatorio ya enviado", [
                    'procedure_id' => $this->procedure->id,
                    'user_id' => $this->user->id,
                    'reminder_type' => $this->reminderType
                ]);
                return;
            }

            // Crear registro de log antes del envío
            $emailLog = ProcedureEmailLog::create([
                'procedure_id' => $this->procedure->id,
                'user_id' => $this->user->id,
                'email' => $this->user->email,
                'reminder_type' => $this->reminderType,
                'procedure_date' => $this->procedure->fechahora_procedimiento,
                'placa_vehiculo' => $this->procedure->placa_vehiculo,
                'status' => 'queued'
            ]);

            // Enviar el email
            Mail::to($this->user->email)
                ->send(new ProcedureReminderMail($this->procedure, $this->user, $this->reminderType));

            // Marcar como enviado exitosamente
            $emailLog->markAsSent();

            Log::info("Recordatorio enviado exitosamente", [
                'procedure_id' => $this->procedure->id,
                'user_id' => $this->user->id,
                'user_email' => $this->user->email,
                'reminder_type' => $this->reminderType,
                'placa_vehiculo' => $this->procedure->placa_vehiculo
            ]);

        } catch (Exception $e) {
            // Marcar como fallido si existe el log
            if (isset($emailLog)) {
                $emailLog->markAsFailed($e->getMessage());
            }

            Log::error("Error enviando recordatorio", [
                'procedure_id' => $this->procedure->id,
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
        Log::error("Job de recordatorio falló definitivamente", [
            'procedure_id' => $this->procedure->id,
            'user_id' => $this->user->id,
            'reminder_type' => $this->reminderType,
            'error' => $exception->getMessage()
        ]);
    }
}
