<?php

namespace App\Mail;

use App\Models\User;
use App\Models\Vehiculo;
use Illuminate\Bus\Queueable;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class SoatReminderMail extends Mailable
{
    use Queueable, SerializesModels;

    /**
     * El usuario que recibirá el email.
     */
    public User $user;

    /**
     * El vehículo con SOAT próximo a vencer.
     */
    public Vehiculo $vehiculo;

    /**
     * Días restantes hasta el vencimiento.
     */
    public int $diasRestantes;

    /**
     * Create a new message instance.
     */
    public function __construct(User $user, Vehiculo $vehiculo, int $diasRestantes)
    {
        $this->user = $user;
        $this->vehiculo = $vehiculo;
        $this->diasRestantes = $diasRestantes;
    }

    /**
     * Get the message envelope.
     */
    public function envelope(): Envelope
    {
        return new Envelope(
            subject: 'Registro: SOAT próximo a vencer',
        );
    }

    /**
     * Get the message content definition.
     */
    public function content(): Content
    {
        return new Content(
            view: 'emails.soat-reminder',
            with: [
                'user' => $this->user,
                'vehiculo' => $this->vehiculo,
                'diasRestantes' => $this->diasRestantes,
            ],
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
}
