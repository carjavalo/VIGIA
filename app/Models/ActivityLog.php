<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;
use Jenssegers\Agent\Agent;

class ActivityLog extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'role_name',
        'action_type',
        'entity_type',
        'entity_id',
        'details',
        'ip_address',
        'user_agent',
        'session_id',
        'device_type',
        'browser',
        'platform',
        'location',
        'request_data',
        'status',
        'duration_ms',
        'module',
        'sub_action',
        'is_suspicious',
        'risk_factors',
        'action_time',
    ];

    protected $casts = [
        'action_time' => 'datetime',
        'request_data' => 'array',
        'is_suspicious' => 'boolean',
    ];

    /**
     * Obtener el usuario que realizó la acción
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Método estático para registrar una actividad con información completa
     */
    public static function log($userId, $actionType, $entityType, $entityId = null, $details = null, $options = [])
    {
        // Validar campos requeridos
        if (!$userId || !$actionType || !$entityType) {
            Log::warning('ActivityLog::log() llamado con parámetros faltantes', [
                'userId' => $userId,
                'actionType' => $actionType,
                'entityType' => $entityType
            ]);
            return null;
        }

        $agent = new Agent();
        $request = request();

        // Detectar información del dispositivo
        $deviceType = $agent->isMobile() ? 'mobile' : ($agent->isTablet() ? 'tablet' : 'desktop');
        $browser = $agent->browser() . ' ' . $agent->version($agent->browser());
        $platform = $agent->platform() . ' ' . $agent->version($agent->platform());

        // Obtener información del usuario
        $user = Auth::user();
        $roleName = $user && $user->role ? $user->role->nombre : null;

        // Detectar actividad sospechosa
        $isSuspicious = self::detectSuspiciousActivity($userId, $request->ip(), $actionType);

        return self::create([
            'user_id' => $userId,
            'role_name' => $roleName,
            'action_type' => $actionType,
            'entity_type' => $entityType,
            'entity_id' => $entityId,
            'details' => $details,
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
            'session_id' => session()->getId(),
            'device_type' => $deviceType,
            'browser' => $browser,
            'platform' => $platform,
            'location' => $options['location'] ?? null,
            'request_data' => $options['request_data'] ?? null,
            'status' => $options['status'] ?? 'success',
            'duration_ms' => $options['duration_ms'] ?? null,
            'module' => $options['module'] ?? self::extractModuleFromEntityType($entityType),
            'sub_action' => $options['sub_action'] ?? null,
            'is_suspicious' => $isSuspicious,
            'risk_factors' => $isSuspicious ? self::getRiskFactors($userId, $request->ip(), $actionType) : null,
            'action_time' => now(),
        ]);
    }

    /**
     * Detectar actividad sospechosa
     */
    private static function detectSuspiciousActivity($userId, $ipAddress, $actionType)
    {
        // Verificar múltiples IPs en poco tiempo
        $recentIPs = self::where('user_id', $userId)
            ->where('created_at', '>=', now()->subHours(1))
            ->distinct('ip_address')
            ->count();

        if ($recentIPs > 3) {
            return true;
        }

        // Verificar múltiples intentos de acciones críticas
        if (in_array($actionType, ['delete', 'update', 'create']) && $userId) {
            $recentCriticalActions = self::where('user_id', $userId)
                ->whereIn('action_type', ['delete', 'update', 'create'])
                ->where('created_at', '>=', now()->subMinutes(5))
                ->count();

            if ($recentCriticalActions > 10) {
                return true;
            }
        }

        return false;
    }

    /**
     * Obtener factores de riesgo
     */
    private static function getRiskFactors($userId, $ipAddress, $actionType)
    {
        $factors = [];

        // Verificar IP nueva
        $ipExists = self::where('user_id', $userId)
            ->where('ip_address', $ipAddress)
            ->where('created_at', '>=', now()->subDays(30))
            ->exists();

        if (!$ipExists) {
            $factors[] = 'Nueva dirección IP';
        }

        // Verificar horario inusual
        $hour = now()->hour;
        if ($hour < 6 || $hour > 22) {
            $factors[] = 'Horario inusual';
        }

        // Verificar acciones críticas
        if (in_array($actionType, ['delete', 'update'])) {
            $factors[] = 'Acción crítica';
        }

        return implode(', ', $factors);
    }

    /**
     * Extraer módulo del tipo de entidad
     */
    private static function extractModuleFromEntityType($entityType)
    {
        $moduleMapping = [
            'users' => 'Usuarios',
            'vehiculos' => 'Vehículos',
            'vehiculoshuv' => 'Vehículos',
            'insumos' => 'Insumos',
            'facturas' => 'Facturas',
            'detalles_factura' => 'Facturas',
            'documentos' => 'Documentos',
            'centros_costos' => 'Centros de Costo',
            'roles' => 'Roles',
            'auth' => 'Autenticación',
        ];

        return $moduleMapping[$entityType] ?? ucfirst($entityType);
    }

    /**
     * Scopes para filtros
     */
    public function scopeByUser($query, $userId)
    {
        return $query->where('user_id', $userId);
    }

    public function scopeByAction($query, $actionType)
    {
        return $query->where('action_type', $actionType);
    }

    public function scopeByModule($query, $module)
    {
        return $query->where('module', $module);
    }

    public function scopeSuspicious($query)
    {
        return $query->where('is_suspicious', true);
    }

    public function scopeByDateRange($query, $startDate, $endDate)
    {
        return $query->whereBetween('created_at', [$startDate, $endDate]);
    }

    public function scopeByIpAddress($query, $ipAddress)
    {
        return $query->where('ip_address', $ipAddress);
    }
}
