<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;
use Jenssegers\Agent\Agent;

class UserSession extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'session_id',
        'ip_address',
        'user_agent',
        'device_type',
        'browser',
        'platform',
        'location',
        'login_at',
        'last_activity',
        'logout_at',
        'duration_seconds',
        'is_active',
        'forced_logout',
        'logout_reason',
        'activity_summary',
    ];

    protected $casts = [
        'login_at' => 'datetime',
        'last_activity' => 'datetime',
        'logout_at' => 'datetime',
        'is_active' => 'boolean',
        'forced_logout' => 'boolean',
        'activity_summary' => 'array',
    ];

    /**
     * Relación con el usuario
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Crear nueva sesión con manejo de duplicados
     */
    public static function createSession($userId, $sessionId)
    {
        $agent = new Agent();
        $request = request();

        // Verificar si ya existe una sesión con este session_id
        $existingSession = self::where('session_id', $sessionId)->first();
        if ($existingSession) {
            // Si existe y está activa, actualizarla en lugar de crear una nueva
            if ($existingSession->is_active) {
                $existingSession->update([
                    'last_activity' => now(),
                    'ip_address' => $request->ip(),
                    'user_agent' => $request->userAgent(),
                ]);
                return $existingSession;
            } else {
                // Si existe pero está inactiva, eliminarla para crear una nueva
                $existingSession->delete();
            }
        }

        // Limpiar sesiones inactivas del usuario antes de crear una nueva
        self::cleanupInactiveSessions($userId);

        // Detectar información del dispositivo
        $deviceType = $agent->isMobile() ? 'mobile' : ($agent->isTablet() ? 'tablet' : 'desktop');
        $browser = $agent->browser() . ' ' . $agent->version($agent->browser());
        $platform = $agent->platform() . ' ' . $agent->version($agent->platform());

        try {
            return self::create([
                'user_id' => $userId,
                'session_id' => $sessionId,
                'ip_address' => $request->ip(),
                'user_agent' => $request->userAgent(),
                'device_type' => $deviceType,
                'browser' => $browser,
                'platform' => $platform,
                'login_at' => now(),
                'last_activity' => now(),
                'is_active' => true,
            ]);
        } catch (\Illuminate\Database\QueryException $e) {
            // Si aún hay un error de duplicado, intentar con un nuevo session_id
            if ($e->getCode() == 23000) { // Integrity constraint violation
                // Regenerar session_id y intentar de nuevo
                $newSessionId = \Illuminate\Support\Str::random(40);
                session()->setId($newSessionId);
                session()->regenerate();

                return self::create([
                    'user_id' => $userId,
                    'session_id' => $newSessionId,
                    'ip_address' => $request->ip(),
                    'user_agent' => $request->userAgent(),
                    'device_type' => $deviceType,
                    'browser' => $browser,
                    'platform' => $platform,
                    'login_at' => now(),
                    'last_activity' => now(),
                    'is_active' => true,
                ]);
            }
            throw $e;
        }
    }

    /**
     * Actualizar última actividad
     */
    public function updateActivity()
    {
        $this->update([
            'last_activity' => now(),
        ]);
    }

    /**
     * Cerrar sesión
     */
    public function endSession($reason = 'manual')
    {
        $this->update([
            'logout_at' => now(),
            'duration_seconds' => now()->diffInSeconds($this->login_at),
            'is_active' => false,
            'logout_reason' => $reason,
        ]);
    }

    /**
     * Forzar cierre de sesión
     */
    public function forceLogout($reason = 'forced')
    {
        $this->update([
            'logout_at' => now(),
            'duration_seconds' => now()->diffInSeconds($this->login_at),
            'is_active' => false,
            'forced_logout' => true,
            'logout_reason' => $reason,
        ]);
    }

    /**
     * Obtener sesiones activas de un usuario
     */
    public static function getActiveSessions($userId)
    {
        return self::where('user_id', $userId)
            ->where('is_active', true)
            ->orderBy('last_activity', 'desc')
            ->get();
    }

    /**
     * Verificar y actualizar sesión existente o crear nueva
     */
    public static function findOrCreateSession($userId, $sessionId)
    {
        // Buscar sesión existente
        $existingSession = self::where('session_id', $sessionId)->first();

        if ($existingSession) {
            // Si existe y pertenece al mismo usuario, actualizarla
            if ($existingSession->user_id == $userId) {
                $existingSession->update([
                    'last_activity' => now(),
                    'is_active' => true,
                    'logout_at' => null,
                    'logout_reason' => null
                ]);
                return $existingSession;
            } else {
                // Si existe pero pertenece a otro usuario, eliminarla y crear nueva
                $existingSession->delete();
            }
        }

        // Crear nueva sesión
        return self::createSession($userId, $sessionId);
    }

    /**
     * Limpieza global de sesiones expiradas (para ejecutar en cron)
     */
    public static function cleanupExpiredSessions()
    {
        $inactiveThreshold = now()->subHours(2);
        $oldThreshold = now()->subDays(30);

        // Obtener sesiones inactivas para calcular duración antes de actualizar
        $inactiveSessions = self::where('is_active', true)
            ->where('last_activity', '<', $inactiveThreshold)
            ->get();

        $inactiveCount = 0;
        foreach ($inactiveSessions as $session) {
            $session->update([
                'is_active' => false,
                'logout_at' => now(),
                'logout_reason' => 'timeout',
                'duration_seconds' => now()->diffInSeconds($session->login_at)
            ]);
            $inactiveCount++;
        }

        // Eliminar sesiones muy antiguas
        $deletedSessions = self::where('created_at', '<', $oldThreshold)->delete();

        return [
            'inactive_sessions' => $inactiveCount,
            'deleted_sessions' => $deletedSessions
        ];
    }

    /**
     * Limpiar sesiones inactivas de un usuario
     */
    public static function cleanupInactiveSessions($userId)
    {
        // Marcar como inactivas las sesiones que no han tenido actividad en las últimas 2 horas
        $inactiveThreshold = now()->subHours(2);

        // Obtener sesiones inactivas para calcular duración antes de actualizar
        $inactiveSessions = self::where('user_id', $userId)
            ->where('is_active', true)
            ->where('last_activity', '<', $inactiveThreshold)
            ->get();

        foreach ($inactiveSessions as $session) {
            $session->update([
                'is_active' => false,
                'logout_at' => now(),
                'logout_reason' => 'timeout',
                'duration_seconds' => now()->diffInSeconds($session->login_at)
            ]);
        }

        // Eliminar sesiones muy antiguas (más de 30 días)
        $oldThreshold = now()->subDays(30);
        self::where('user_id', $userId)
            ->where('created_at', '<', $oldThreshold)
            ->delete();
    }

    /**
     * Detectar sesiones concurrentes sospechosas
     */
    public static function detectConcurrentSessions($userId)
    {
        $activeSessions = self::getActiveSessions($userId);

        if ($activeSessions->count() > 3) {
            return true;
        }

        // Verificar IPs diferentes
        $uniqueIPs = $activeSessions->pluck('ip_address')->unique();
        if ($uniqueIPs->count() > 2) {
            return true;
        }

        return false;
    }

    /**
     * Scopes
     */
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeByUser($query, $userId)
    {
        return $query->where('user_id', $userId);
    }

    public function scopeByIpAddress($query, $ipAddress)
    {
        return $query->where('ip_address', $ipAddress);
    }

    public function scopeRecentActivity($query, $minutes = 30)
    {
        return $query->where('last_activity', '>=', now()->subMinutes($minutes));
    }

    /**
     * Atributos calculados
     */
    public function getDurationAttribute()
    {
        if ($this->logout_at) {
            return $this->logout_at->diffInSeconds($this->login_at);
        }
        
        return now()->diffInSeconds($this->login_at);
    }

    public function getDurationFormattedAttribute()
    {
        $seconds = $this->duration;
        $hours = floor($seconds / 3600);
        $minutes = floor(($seconds % 3600) / 60);
        $seconds = $seconds % 60;
        
        return sprintf('%02d:%02d:%02d', $hours, $minutes, $seconds);
    }

    public function getIsOnlineAttribute()
    {
        return $this->is_active && $this->last_activity->diffInMinutes(now()) <= 5;
    }
}
