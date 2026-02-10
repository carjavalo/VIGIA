<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use App\Models\UserSession;
use App\Models\SecurityEvent;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class ActivityLogController extends Controller
{
    /**
     * Verifica que el usuario tenga rol de administrador
     */
    private function checkAdminRole()
    {
        if (!Auth::check() || !Auth::user()->role || Auth::user()->role->nombre !== 'Administrador') {
            abort(403, 'No tiene permisos para acceder a esta sección.');
        }
    }

    /**
     * Muestra el historial de actividades con filtros avanzados
     */
    public function index(Request $request)
    {
        $this->checkAdminRole();

        $query = ActivityLog::with(['user', 'user.role']);

        // Aplicar filtros
        if ($request->filled('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        if ($request->filled('action_type')) {
            $query->where('action_type', $request->action_type);
        }

        if ($request->filled('module')) {
            $query->where('module', $request->module);
        }

        if ($request->filled('ip_address')) {
            $query->where('ip_address', $request->ip_address);
        }

        if ($request->filled('date_from')) {
            $query->whereDate('created_at', '>=', $request->date_from);
        }

        if ($request->filled('date_to')) {
            $query->whereDate('created_at', '<=', $request->date_to);
        }

        if ($request->filled('suspicious_only')) {
            $query->where('is_suspicious', true);
        }

        // Paginación
        $activities = $query->orderBy('action_time', 'desc')->paginate(50);

        // Datos para filtros
        $users = User::with('role')->orderBy('nombre')->get();
        $actionTypes = ActivityLog::distinct('action_type')->pluck('action_type');
        $modules = ActivityLog::distinct('module')->whereNotNull('module')->pluck('module');
        $ipAddresses = ActivityLog::distinct('ip_address')->pluck('ip_address');

        // Estadísticas
        $stats = $this->getActivityStats();

        return view('admin.activity-logs.index', compact(
            'activities', 'users', 'actionTypes', 'modules', 'ipAddresses', 'stats'
        ));
    }

    /**
     * Obtener estadísticas de actividad
     */
    private function getActivityStats()
    {
        return [
            'total_activities' => ActivityLog::count(),
            'today_activities' => ActivityLog::whereDate('created_at', today())->count(),
            'suspicious_activities' => ActivityLog::where('is_suspicious', true)->count(),
            'unique_users' => ActivityLog::distinct('user_id')->count(),
            'unique_ips' => ActivityLog::distinct('ip_address')->count(),
            'active_sessions' => UserSession::where('is_active', true)->count(),
            'security_events' => SecurityEvent::where('resolved', false)->count(),
        ];
    }

    /**
     * Vista de sesiones activas
     */
    public function activeSessions()
    {
        $this->checkAdminRole();

        $sessions = UserSession::with('user')
            ->where('is_active', true)
            ->orderBy('last_activity', 'desc')
            ->get();

        return view('admin.activity-logs.active-sessions', compact('sessions'));
    }

    /**
     * Vista de eventos de seguridad
     */
    public function securityEvents()
    {
        $this->checkAdminRole();

        $events = SecurityEvent::with(['user', 'resolvedBy'])
            ->orderBy('created_at', 'desc')
            ->paginate(25);

        return view('admin.activity-logs.security-events', compact('events'));
    }

    /**
     * Dashboard de monitoreo en tiempo real
     */
    public function dashboard()
    {
        $this->checkAdminRole();

        // Actividades recientes (últimas 24 horas)
        $recentActivities = ActivityLog::with('user')
            ->where('created_at', '>=', now()->subDay())
            ->orderBy('created_at', 'desc')
            ->limit(50)
            ->get();

        // Sesiones activas
        $activeSessions = UserSession::with('user')
            ->where('is_active', true)
            ->orderBy('last_activity', 'desc')
            ->get();

        // Eventos de seguridad no resueltos
        $securityEvents = SecurityEvent::with('user')
            ->where('resolved', false)
            ->orderBy('created_at', 'desc')
            ->get();

        // Estadísticas por hora (últimas 24 horas)
        $hourlyStats = ActivityLog::select(
                DB::raw('HOUR(created_at) as hour'),
                DB::raw('COUNT(*) as count')
            )
            ->where('created_at', '>=', now()->subDay())
            ->groupBy('hour')
            ->orderBy('hour')
            ->get();

        // Top usuarios más activos
        $topUsers = ActivityLog::select('user_id', DB::raw('COUNT(*) as activity_count'))
            ->with('user')
            ->where('created_at', '>=', now()->subWeek())
            ->groupBy('user_id')
            ->orderBy('activity_count', 'desc')
            ->limit(10)
            ->get();

        return view('admin.activity-logs.dashboard', compact(
            'recentActivities', 'activeSessions', 'securityEvents', 'hourlyStats', 'topUsers'
        ));
    }

    /**
     * Exportar logs a Excel
     */
    public function export(Request $request)
    {
        $this->checkAdminRole();

        // Similar query to index but for export
        $query = ActivityLog::with(['user', 'user.role']);

        // Apply same filters as index
        if ($request->filled('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        if ($request->filled('action_type')) {
            $query->where('action_type', $request->action_type);
        }

        if ($request->filled('date_from')) {
            $query->whereDate('created_at', '>=', $request->date_from);
        }

        if ($request->filled('date_to')) {
            $query->whereDate('created_at', '<=', $request->date_to);
        }

        $activities = $query->orderBy('action_time', 'desc')->get();

        return response()->streamDownload(function () use ($activities) {
            $handle = fopen('php://output', 'w');

            // Headers
            fputcsv($handle, [
                'ID', 'Usuario', 'Rol', 'Acción', 'Módulo', 'Entidad ID', 'Detalles',
                'IP', 'Dispositivo', 'Navegador', 'Plataforma', 'Sospechoso', 'Fecha'
            ]);

            // Data
            foreach ($activities as $activity) {
                fputcsv($handle, [
                    $activity->id,
                    $activity->user->name ?? 'Usuario eliminado',
                    $activity->role_name ?? 'N/A',
                    $activity->action_type,
                    $activity->module ?? $activity->entity_type,
                    $activity->entity_id,
                    $activity->details,
                    $activity->ip_address,
                    $activity->device_type,
                    $activity->browser,
                    $activity->platform,
                    $activity->is_suspicious ? 'Sí' : 'No',
                    $activity->action_time->format('Y-m-d H:i:s')
                ]);
            }

            fclose($handle);
        }, 'activity-logs-' . now()->format('Y-m-d-H-i-s') . '.csv');
    }

    /**
     * Forzar cierre de sesión
     */
    public function forceLogout(Request $request)
    {
        $this->checkAdminRole();

        $session = UserSession::findOrFail($request->session_id);
        $session->forceLogout('admin_forced');

        // Registrar evento de seguridad
        SecurityEvent::createEvent(
            'forced_logout',
            'medium',
            "Sesión cerrada forzosamente por administrador para usuario: {$session->user->name}",
            [
                'user_id' => $session->user_id,
                'event_data' => [
                    'session_id' => $session->session_id,
                    'forced_by' => Auth::user()->name
                ]
            ]
        );

        return response()->json(['success' => true]);
    }

    /**
     * Resolver evento de seguridad
     */
    public function resolveSecurityEvent(Request $request)
    {
        $this->checkAdminRole();

        $event = SecurityEvent::findOrFail($request->event_id);
        $event->resolve($request->notes);

        return response()->json(['success' => true]);
    }
}