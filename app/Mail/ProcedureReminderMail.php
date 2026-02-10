<?php

namespace App\Mail;

use App\Models\EventoVehicular;
use App\Models\User;
use App\Helpers\ColombianDateHelper;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class ProcedureReminderMail extends Mailable implements ShouldQueue
{
    use Queueable, SerializesModels;

    public EventoVehicular $procedure;
    public User $user;
    public string $reminderType;
    public string $timeRemaining;

    /**
     * Create a new message instance.
     */
    public function __construct(EventoVehicular $procedure, User $user, string $reminderType)
    {
        $this->procedure = $procedure;
        $this->user = $user;
        $this->reminderType = $reminderType;
        $this->timeRemaining = $this->calculateTimeRemaining();
    }

    /**
     * Get the message envelope.
     */
    public function envelope(): Envelope
    {
        $subject = $this->getSubjectByType();

        return new Envelope(
            subject: $subject,
            from: config('mail.from.address', 'noreply@veihuv.com'),
            replyTo: config('mail.from.address', 'noreply@veihuv.com'),
        );
    }

    /**
     * Get the message content definition.
     */
    public function content(): Content
    {
        return new Content(
            view: 'emails.procedure-reminder',
            with: [
                'user' => $this->user,
                'procedure' => $this->procedure,
                'reminderType' => $this->reminderType,
                'timeRemaining' => $this->timeRemaining,
                'procedureDate' => ColombianDateHelper::formatDateTime($this->procedure->fechahora_procedimiento),
                'vehiclePlate' => $this->procedure->placa_vehiculo,
                'observations' => $this->procedure->observacion,
                'reminderMessage' => $this->getReminderMessage(),
            ]
        );
    }

    /**
     * Get the attachments for the message.
     *
     * @return array<int, \Illuminate\Mail\Mailables\Attachment>
     */
    public function attachments(): array
    {
        return [];
    }

    /**
     * Calcular tiempo restante hasta el procedimiento
     */
    private function calculateTimeRemaining(): string
    {
        $now = ColombianDateHelper::now();
        $procedureDate = $this->procedure->fechahora_procedimiento->setTimezone('America/Bogota');

        if ($procedureDate->isPast()) {
            $diff = $now->diff($procedureDate);
            return "Procedimiento vencido hace {$diff->days} día(s) y {$diff->h} hora(s)";
        } else {
            $diff = $now->diff($procedureDate);
            return "Faltan {$diff->days} día(s) y {$diff->h} hora(s)";
        }
    }

    /**
     * Obtener asunto según el tipo de recordatorio
     */
    private function getSubjectByType(): string
    {
        $plate = $this->procedure->placa_vehiculo;

        return match($this->reminderType) {
            '2_days_before' => "🔔 VIGIA - Recordatorio: Procedimiento en 2 días - Vehículo {$plate}",
            '1_day_before' => "⚠️ VIGIA - Recordatorio: Procedimiento mañana - Vehículo {$plate}",
            'same_day' => "🚨 VIGIA - URGENTE: Procedimiento HOY - Vehículo {$plate}",
            '1_day_after' => "❌ VIGIA - Procedimiento vencido - Vehículo {$plate}",
            default => "📋 VIGIA - Recordatorio de Procedimiento - Vehículo {$plate}"
        };
    }

    /**
     * Obtener mensaje específico según el tipo de recordatorio
     */
    private function getReminderMessage(): string
    {
        return match($this->reminderType) {
            '2_days_before' => 'Le recordamos que tiene un procedimiento programado en 2 días. Es un buen momento para preparar todo lo necesario.',
            '1_day_before' => 'Su procedimiento está programado para mañana. Por favor, asegúrese de tener todo listo.',
            'same_day' => '¡ATENCIÓN! Su procedimiento está programado para HOY. No olvide realizarlo según lo planificado.',
            '1_day_after' => 'IMPORTANTE: Su procedimiento estaba programado ayer y no se ha completado. Por favor, tome las acciones necesarias.',
            default => 'Tiene un procedimiento programado. Por favor, revise los detalles.'
        };
    }
}
