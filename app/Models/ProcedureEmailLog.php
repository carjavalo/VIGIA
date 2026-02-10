<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ProcedureEmailLog extends Model
{
    protected $fillable = [
        'procedure_id',
        'user_id',
        'email',
        'reminder_type',
        'procedure_date',
        'sent_at',
        'status',
        'error_message',
        'placa_vehiculo'
    ];

    protected $casts = [
        'procedure_date' => 'datetime',
        'sent_at' => 'datetime',
    ];

    /**
     * Relación con el procedimiento
     */
    public function procedure(): BelongsTo
    {
        return $this->belongsTo(EventoVehicular::class, 'procedure_id');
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
    public static function alreadySent($procedureId, $userId, $reminderType): bool
    {
        return self::where('procedure_id', $procedureId)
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
