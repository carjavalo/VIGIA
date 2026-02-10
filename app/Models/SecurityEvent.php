<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SecurityEvent extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'event_type',
        'severity',
        'ip_address',
        'user_agent',
        'session_id',
        'event_data',
        'description',
        'resolved',
        'resolved_at',
        'resolved_by',
        'resolution_notes',
    ];

    protected $casts = [
        'event_data' => 'array',
        'resolved' => 'boolean',
        'resolved_at' => 'datetime',
    ];

    /**
     * Relaciones
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function resolvedBy()
    {
        return $this->belongsTo(User::class, 'resolved_by');
    }

    /**
     * Crear evento de seguridad
     */
    public static function createEvent($eventType, $severity, $description, $options = [])
    {
        $request = request();
        
        return self::create([
            'user_id' => $options['user_id'] ?? auth()->id(),
            'event_type' => $eventType,
            'severity' => $severity,
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
            'session_id' => session()->getId(),
            'event_data' => $options['event_data'] ?? [],
            'description' => $description,
        ]);
    }

    /**
     * Resolver evento
     */
    public function resolve($notes = null)
    {
        $this->update([
            'resolved' => true,
            'resolved_at' => now(),
            'resolved_by' => auth()->id(),
            'resolution_notes' => $notes,
        ]);
    }

    /**
     * Eventos de seguridad comunes
     */
    public static function failedLogin($userId, $email)
    {
        return self::createEvent(
            'failed_login',
            'medium',
            "Intento de inicio de sesión fallido para: {$email}",
            [
                'user_id' => $userId,
                'event_data' => ['email' => $email]
            ]
        );
    }

    public static function suspiciousActivity($userId, $activity)
    {
        return self::createEvent(
            'suspicious_activity',
            'high',
            "Actividad sospechosa detectada: {$activity}",
            [
                'user_id' => $userId,
                'event_data' => ['activity' => $activity]
            ]
        );
    }

    public static function concurrentSessions($userId, $sessionCount)
    {
        return self::createEvent(
            'concurrent_sessions',
            'medium',
            "Múltiples sesiones activas detectadas: {$sessionCount} sesiones",
            [
                'user_id' => $userId,
                'event_data' => ['session_count' => $sessionCount]
            ]
        );
    }

    public static function unauthorizedAccess($userId, $resource)
    {
        return self::createEvent(
            'unauthorized_access',
            'high',
            "Intento de acceso no autorizado a: {$resource}",
            [
                'user_id' => $userId,
                'event_data' => ['resource' => $resource]
            ]
        );
    }

    public static function passwordChange($userId)
    {
        return self::createEvent(
            'password_change',
            'low',
            "Cambio de contraseña realizado",
            [
                'user_id' => $userId,
                'event_data' => []
            ]
        );
    }

    public static function roleChange($userId, $oldRole, $newRole)
    {
        return self::createEvent(
            'role_change',
            'high',
            "Cambio de rol: de {$oldRole} a {$newRole}",
            [
                'user_id' => $userId,
                'event_data' => [
                    'old_role' => $oldRole,
                    'new_role' => $newRole
                ]
            ]
        );
    }

    /**
     * Scopes
     */
    public function scopeUnresolved($query)
    {
        return $query->where('resolved', false);
    }

    public function scopeBySeverity($query, $severity)
    {
        return $query->where('severity', $severity);
    }

    public function scopeByEventType($query, $eventType)
    {
        return $query->where('event_type', $eventType);
    }

    public function scopeByUser($query, $userId)
    {
        return $query->where('user_id', $userId);
    }

    public function scopeRecent($query, $hours = 24)
    {
        return $query->where('created_at', '>=', now()->subHours($hours));
    }

    /**
     * Atributos calculados
     */
    public function getSeverityColorAttribute()
    {
        $colors = [
            'low' => 'success',
            'medium' => 'warning',
            'high' => 'danger',
            'critical' => 'dark'
        ];

        return $colors[$this->severity] ?? 'secondary';
    }

    public function getSeverityIconAttribute()
    {
        $icons = [
            'low' => 'fas fa-info-circle',
            'medium' => 'fas fa-exclamation-triangle',
            'high' => 'fas fa-exclamation-circle',
            'critical' => 'fas fa-skull-crossbones'
        ];

        return $icons[$this->severity] ?? 'fas fa-question-circle';
    }
}
