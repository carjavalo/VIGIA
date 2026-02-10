<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RtmEmailLog extends Model
{
    protected $fillable = [
        'vehiculo_id',
        'user_id',
        'email',
        'reminder_type',
        'rtm_expiration_date',
        'sent_at',
        'status',
        'error_message',
        'placa_vehiculo'
    ];

    protected $casts = [
        'rtm_expiration_date' => 'date',
        'sent_at' => 'datetime',
    ];

    /**
     * Relación con el vehículo
     */
    public function vehiculo(): BelongsTo
    {
        return $this->belongsTo(Vehiculo::class, 'vehiculo_id');
    }

    /**
     * Relación con el usuario
     */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Verificar si ya se envió un recordatorio específico
     */
    public static function alreadySent($vehiculoId, $userId, $reminderType): bool
    {
        return self::where('vehiculo_id', $vehiculoId)
            ->where('user_id', $userId)
            ->where('reminder_type', $reminderType)
            ->where('status', 'sent')
            ->exists();
    }

    /**
     * Marcar como enviado exitosamente
     */
    public function markAsSent(): void
    {
        $this->update([
            'status' => 'sent',
            'sent_at' => now('America/Bogota'),
            'error_message' => null
        ]);
    }

    /**
     * Marcar como fallido
     */
    public function markAsFailed(string $errorMessage): void
    {
        $this->update([
            'status' => 'failed',
            'error_message' => $errorMessage
        ]);
    }
}
