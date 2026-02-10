<?php

namespace App\Mail;

use App\Models\Vehiculo;
use App\Models\User;
use App\Helpers\ColombianDateHelper;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class RtmReminderMail extends Mailable implements ShouldQueue
{
    use Queueable, SerializesModels;

    public Vehiculo $vehiculo;
    public User $user;
    public string $reminderType;
    public string $timeRemaining;

    /**
     * Create a new message instance.
     */
    public function __construct(Vehiculo $vehiculo, User $user, string $reminderType)
    {
        $this->vehiculo = $vehiculo;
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
            view: 'emails.rtm-reminder',
            with: [
                'user' => $this->user,
                'vehiculo' => $this->vehiculo,
                'reminderType' => $this->reminderType,
                'timeRemaining' => $this->timeRemaining,
                'rtmExpirationDate' => ColombianDateHelper::formatDate($this->vehiculo->RTM_Vence),
                'vehiclePlate' => $this->vehiculo->placa,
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
     * Calcular tiempo restante hasta el vencimiento del RTM
     */
    private function calculateTimeRemaining(): string
    {
        $now = ColombianDateHelper::now()->startOfDay();
        $rtmDate = $this->vehiculo->RTM_Vence->startOfDay();

        if ($rtmDate->isPast()) {
            $diff = $now->diffInDays($rtmDate);
            return "RTM vencido hace {$diff} día(s)";
        } else {
            $diff = $now->diffInDays($rtmDate);
            return "Faltan {$diff} día(s) para el vencimiento";
        }
    }

    /**
     * Obtener asunto según el tipo de recordatorio
     */
    private function getSubjectByType(): string
    {
        // Asunto estándar según especificación
        return "Registro: RTM próximo a vencer";
    }

    /**
     * Obtener mensaje específico según el tipo de recordatorio
     */
    private function getReminderMessage(): string
    {
        return match($this->reminderType) {
            'day_5' => 'Te recordamos que el RTM de tu vehículo está próximo a vencer en 5 días.',
            'day_4' => 'El RTM de tu vehículo vence en 4 días. Es importante que inicies el proceso de renovación.',
            'day_3' => 'El RTM de tu vehículo vence en 3 días. Te recomendamos renovarlo cuanto antes.',
            'day_2' => '¡ATENCIÓN! El RTM de tu vehículo vence en 2 días. Es urgente que lo renueves.',
            'day_1' => '¡CRÍTICO! El RTM de tu vehículo vence MAÑANA. Debes renovarlo inmediatamente.',
            default => 'Te recordamos que el RTM de tu vehículo está próximo a vencer.'
        };
    }
}
