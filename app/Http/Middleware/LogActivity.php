<?php

namespace App\Http\Middleware;

use App\Models\ActivityLog;
use App\Models\UserSession;
use App\Models\SecurityEvent;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

class LogActivity
{
    /**
     * Handle an incoming request.
     */
    public function handle(Request $request, Closure $next): Response
    {
        $startTime = microtime(true);

        // Procesamos la solicitud primero
        $response = $next($request);

        $endTime = microtime(true);
        $duration = ($endTime - $startTime) * 1000; // Convert to milliseconds

        // No registramos solicitudes de activos o AJAX
        if (
            $request->is('_debugbar/*', 'js/*', 'css/*', 'images/*', 'favicon.ico') ||
            $request->ajax() ||
            $request->expectsJson() ||
            $request->is('admin/activity-logs*') // Evitamos registrar las visitas a la propia página de logs
        ) {
            return $response;
        }

        // Actualizar sesión activa si el usuario está autenticado
        if (Auth::check()) {
            $this->updateUserSession();
        }

        // Identificar el tipo de acción según el método HTTP y la ruta
        $actionType = $this->determineActionType($request);

        // Si no pudimos determinar la acción, simplemente continuamos
        if (!$actionType) {
            return $response;
        }

        // Identificar el tipo de entidad según la ruta
        list($entityType, $entityId) = $this->determineEntityInfo($request);

        // Crear los detalles de la acción
        $details = $this->createActionDetails($request, $actionType, $entityType, $entityId);

        // Determinar el estado de la respuesta
        $status = $response->getStatusCode() >= 400 ? 'failed' : 'success';

        // Registrar la actividad si el usuario está autenticado
        if (Auth::check() && $actionType && $entityType) {
            ActivityLog::log(
                Auth::id(),
                $actionType,
                $entityType,
                $entityId,
                $details,
                [
                    'status' => $status,
                    'duration_ms' => round($duration, 2),
                    'request_data' => $this->getRequestData($request),
                ]
            );

            // Detectar actividades sospechosas
            $this->detectSuspiciousActivity($request, $actionType);
        }

        return $response;
    }

    /**
     * Actualizar sesión de usuario activa
     */
    private function updateUserSession()
    {
        $sessionId = session()->getId();
        $session = UserSession::where('session_id', $sessionId)->first();

        if ($session) {
            $session->updateActivity();
        }
    }

    /**
     * Obtener datos relevantes de la request
     */
    private function getRequestData(Request $request)
    {
        $data = [];

        // Solo capturar datos no sensibles
        if ($request->isMethod('POST') || $request->isMethod('PUT') || $request->isMethod('PATCH')) {
            $input = $request->except(['password', 'password_confirmation', '_token', '_method']);

            // Limitar el tamaño de los datos
            if (strlen(json_encode($input)) < 1000) {
                $data['input'] = $input;
            }
        }

        $data['method'] = $request->method();
        $data['url'] = $request->url();

        return $data;
    }

    /**
     * Detectar actividades sospechosas
     */
    private function detectSuspiciousActivity(Request $request, $actionType)
    {
        $userId = Auth::id();

        // Verificar sesiones concurrentes
        if (UserSession::detectConcurrentSessions($userId)) {
            SecurityEvent::concurrentSessions($userId, UserSession::getActiveSessions($userId)->count());
        }

        // Verificar múltiples acciones críticas en poco tiempo
        if (in_array($actionType, ['delete', 'update', 'create'])) {
            $recentCriticalActions = ActivityLog::where('user_id', $userId)
                ->whereIn('action_type', ['delete', 'update', 'create'])
                ->where('created_at', '>=', now()->subMinutes(5))
                ->count();

            if ($recentCriticalActions > 15) {
                SecurityEvent::suspiciousActivity($userId, 'Múltiples acciones críticas en poco tiempo');
            }
        }

        // Verificar acceso desde nueva IP
        $currentIp = $request->ip();
        $recentIpActivity = ActivityLog::where('user_id', $userId)
            ->where('ip_address', $currentIp)
            ->where('created_at', '>=', now()->subDays(7))
            ->exists();

        if (!$recentIpActivity) {
            SecurityEvent::createEvent(
                'new_ip_access',
                'medium',
                "Acceso desde nueva dirección IP: {$currentIp}",
                [
                    'user_id' => $userId,
                    'event_data' => ['ip_address' => $currentIp]
                ]
            );
        }
    }
    
    /**
     * Determinar el tipo de acción según el método HTTP y la ruta
     */
    private function determineActionType(Request $request): ?string
    {
        // Para acciones de autenticación
        if ($request->is('login', 'logout')) {
            return $request->is('login') ? 'login' : 'logout';
        }
        
        // Para otras acciones basadas en métodos HTTP
        $method = $request->method();
        
        switch ($method) {
            case 'GET':
                if ($request->route() && $request->route()->getName()) {
                    $routeName = $request->route()->getName();
                    if (strpos($routeName, '.show') !== false) {
                        return 'view';
                    }
                    if (strpos($routeName, '.index') !== false) {
                        return 'list';
                    }
                    if (strpos($routeName, '.edit') !== false) {
                        return 'edit_form';
                    }
                    if (strpos($routeName, '.create') !== false) {
                        return 'create_form';
                    }
                }
                break;
                
            case 'POST':
                if ($request->route() && $request->route()->getName() && strpos($request->route()->getName(), '.store') !== false) {
                    return 'create';
                }
                break;
            
            case 'PUT':
            case 'PATCH':
                if ($request->route() && $request->route()->getName() && strpos($request->route()->getName(), '.update') !== false) {
                    return 'update';
                }
                break;
            
            case 'DELETE':
                if ($request->route() && $request->route()->getName() && strpos($request->route()->getName(), '.destroy') !== false) {
                    return 'delete';
                }
                break;
        }
        
        return null;
    }
    
    /**
     * Determinar información de la entidad según la ruta
     */
    private function determineEntityInfo(Request $request): array
    {
        $routeName = $request->route() ? $request->route()->getName() : '';
        
        if (!$routeName) {
            return ['unknown', null];
        }
        
        $parts = explode('.', $routeName);
        
        if (count($parts) < 2) {
            return ['unknown', null];
        }
        
        // El primer segmento después del prefijo generalmente es el tipo de entidad
        $entityType = $parts[1] ?? 'unknown';
        
        // Para rutas de autenticación
        if (in_array($request->path(), ['login', 'logout'])) {
            return ['auth', null];
        }
        
        // Manejar específicamente la ruta de previsualización de documentos
        if ($routeName === 'admin.documentos.preview') {
            $entityId = $request->route()->parameter('id');
            return ['documentos', $entityId];
        }
        
        // Manejar específicamente las consultas de facturas
        if ($routeName === 'admin.consultas.index' || $routeName === 'admin.consultas.export') {
            return ['consultas', null];
        }
        
        // Manejar específicamente la vista detallada
        if ($routeName === 'admin.vista-detallada.index' || $routeName === 'admin.vista-detallada.imprimir') {
            return ['vista-detallada', null];
        }
        
        // Para rutas de recursos, el ID generalmente está en la ruta
        $entityId = null;
        if (in_array(end($parts), ['update', 'destroy', 'show', 'edit'])) {
            $entityId = $request->route()->parameter(rtrim($entityType, 's'));
            
            // Si es un modelo, intentamos obtener su ID
            if (is_object($entityId) && method_exists($entityId, 'getKey')) {
                $entityId = $entityId->getKey();
            }
        }
        
        return [$entityType, $entityId];
    }
    
    /**
     * Crear detalles de la acción para registro
     */
    private function createActionDetails(Request $request, string $actionType, string $entityType, $entityId): string
    {
        $userName = Auth::check() ? Auth::user()->name : 'Invitado';
        $action = '';
        
        switch ($actionType) {
            case 'create':
                $action = "creó un nuevo";
                break;
            case 'update':
                $action = "actualizó el";
                break;
            case 'delete':
                $action = "eliminó el";
                break;
            case 'view':
                $action = "consultó el";
                break;
            case 'list':
                $action = "consultó el listado de";
                break;
            case 'edit_form':
                $action = "abrió el formulario de edición del";
                break;
            case 'create_form':
                $action = "abrió el formulario de creación de";
                break;
            case 'login':
                return "Inicio de sesión de usuario";
            case 'logout':
                return "Cierre de sesión de usuario";
        }
        
        // Mapping de entidades a nombres más amigables en español
        $entityNames = [
            'users' => 'usuario',
            'vehiculos' => 'vehículo',
            'insumos' => 'insumo',
            'mantenimientos' => 'mantenimiento',
            'facturas' => 'factura',
            'roles' => 'rol',
            'activity-logs' => 'registro de actividad',
            'access-logs' => 'registro de acceso',
            'documentos' => 'documento',
            'consultas' => 'consulta de facturas',
            'vista-detallada' => 'vista detallada de la inversión',
            'detalles-factura' => 'detalle de factura'
        ];
        
        // Acciones específicas para ciertas rutas
        if ($request->route() && $request->route()->getName()) {
            $routeName = $request->route()->getName();
            
            // Manejar acciones específicas de documentos
            if ($routeName === 'admin.documentos.preview') {
                return "Usuario {$userName} visualizó el documento con ID {$entityId}";
            }
            
            // Manejar exportación de consultas
            if ($routeName === 'admin.consultas.export') {
                return "Usuario {$userName} exportó a CSV los resultados de la consulta de facturas";
            }
            
            // Manejar impresión de vista detallada
            if ($routeName === 'admin.vista-detallada.imprimir') {
                return "Usuario {$userName} generó un informe imprimible de la vista detallada";
            }
        }
        
        $entityName = $entityNames[$entityType] ?? $entityType;
        
        // Para acciones de listado, usamos el plural
        if ($actionType === 'list') {
            $plurals = [
                'usuario' => 'usuarios',
                'vehículo' => 'vehículos',
                'insumo' => 'insumos',
                'mantenimiento' => 'mantenimientos',
                'factura' => 'facturas',
                'rol' => 'roles',
                'registro de actividad' => 'registros de actividad',
                'registro de acceso' => 'registros de acceso',
                'documento' => 'documentos',
                'consulta de facturas' => 'consultas de facturas',
                'vista detallada de la inversión' => 'vista detallada de la inversión',
                'detalle de factura' => 'detalles de factura'
            ];
            $entityName = $plurals[$entityName] ?? $entityName . 's';
        }
        
        if ($entityId && $actionType !== 'list' && $actionType !== 'create_form') {
            return "Usuario {$userName} {$action} {$entityName} con ID {$entityId}";
        } else {
            return "Usuario {$userName} {$action} {$entityName}";
        }
    }
} 