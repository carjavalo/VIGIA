<?php

namespace App\Listeners;

use App\Models\ActivityLog;
use App\Models\UserSession;
use App\Models\SecurityEvent;
use Illuminate\Auth\Events\Login;
use Illuminate\Auth\Events\Logout;
use Illuminate\Auth\Events\Failed;
use Illuminate\Auth\Events\Attempting;
use Illuminate\Support\Facades\Log;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Queue\InteractsWithQueue;

class LogAuthenticationEvents
{
    /**
     * Manejar eventos de inicio de sesión de usuario.
     */
    public function handleLogin(Login $event)
    {
        $user = $event->user;
        $sessionId = session()->getId();

        try {
            // Limpiar sesiones inactivas del usuario antes de crear una nueva
            UserSession::cleanupInactiveSessions($user->id);

            // Crear nueva sesión con manejo robusto de duplicados
            $userSession = UserSession::createSession($user->id, $sessionId);

            // Registrar actividad de login
            ActivityLog::log(
                $user->id,
                'login',
                'auth',
                null,
                'Usuario inició sesión exitosamente',
                [
                    'module' => 'Autenticación',
                    'sub_action' => 'successful_login',
                    'session_id' => $sessionId,
                    'device_info' => [
                        'device_type' => $userSession->device_type,
                        'browser' => $userSession->browser,
                        'platform' => $userSession->platform
                    ]
                ]
            );

            // Verificar sesiones concurrentes después de la limpieza
            if (UserSession::detectConcurrentSessions($user->id)) {
                SecurityEvent::concurrentSessions(
                    $user->id,
                    UserSession::getActiveSessions($user->id)->count()
                );
            }
        } catch (\Exception $e) {
            // Log del error pero no interrumpir el login
            Log::error('Error al crear sesión de usuario', [
                'user_id' => $user->id,
                'session_id' => $sessionId,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            // Intentar registrar al menos la actividad básica
            try {
                ActivityLog::log(
                    $user->id,
                    'login',
                    'auth',
                    null,
                    'Usuario inició sesión (con error en registro de sesión)',
                    [
                        'module' => 'Autenticación',
                        'sub_action' => 'login_with_session_error',
                        'error' => $e->getMessage()
                    ]
                );
            } catch (\Exception $logError) {
                Log::error('Error crítico en logging de autenticación', [
                    'user_id' => $user->id,
                    'original_error' => $e->getMessage(),
                    'log_error' => $logError->getMessage()
                ]);
            }
        }
        
        // Verificar si es una nueva IP
        $currentIp = request()->ip();
        $recentIpActivity = ActivityLog::where('user_id', $user->id)
            ->where('ip_address', $currentIp)
            ->where('created_at', '>=', now()->subDays(30))
            ->exists();
        
        if (!$recentIpActivity) {
            SecurityEvent::createEvent(
                'new_ip_login',
                'medium',
                "Inicio de sesión desde nueva IP: {$currentIp}",
                [
                    'user_id' => $user->id,
                    'event_data' => [
                        'ip_address' => $currentIp,
                        'user_agent' => request()->userAgent()
                    ]
                ]
            );
        }
    }
    
    /**
     * Manejar eventos de cierre de sesión de usuario.
     */
    public function handleLogout(Logout $event)
    {
        $user = $event->user;
        $sessionId = session()->getId();

        try {
            // Cerrar sesión específica
            $session = UserSession::where('session_id', $sessionId)->first();
            if ($session) {
                $session->endSession('manual');
            } else {
                // Si no encontramos la sesión por ID, buscar por usuario y marcar como cerrada
                $activeSessions = UserSession::where('user_id', $user->id)
                    ->where('is_active', true)
                    ->get();

                foreach ($activeSessions as $activeSession) {
                    // Cerrar sesiones que coincidan con la IP actual
                    if ($activeSession->ip_address === request()->ip()) {
                        $activeSession->endSession('manual');
                        break;
                    }
                }
            }

            // Registrar actividad de logout
            if ($user) {
                ActivityLog::log(
                    $user->id,
                    'logout',
                    'auth',
                    null,
                    'Usuario cerró sesión',
                    [
                        'module' => 'Autenticación',
                        'sub_action' => 'manual_logout',
                        'session_id' => $sessionId
                    ]
                );
            }
        } catch (\Exception $e) {
            // Log del error pero no interrumpir el logout
            Log::error('Error al cerrar sesión de usuario', [
                'user_id' => $user ? $user->id : null,
                'session_id' => $sessionId,
                'error' => $e->getMessage()
            ]);
        }
    }
    
    /**
     * Manejar intentos de inicio de sesión fallidos.
     */
    public function handleFailed(Failed $event)
    {
        $credentials = $event->credentials;
        $email = $credentials['email'] ?? 'unknown';
        
        // Buscar usuario por email
        $user = \App\Models\User::where('email', $email)->first();
        
        // Registrar intento fallido
        ActivityLog::log(
            $user->id ?? null,
            'failed_login',
            'auth',
            null,
            "Intento de inicio de sesión fallido para: {$email}",
            [
                'status' => 'failed',
                'module' => 'Autenticación',
                'sub_action' => 'failed_login_attempt'
            ]
        );
        
        // Crear evento de seguridad
        SecurityEvent::failedLogin($user->id ?? null, $email);
        
        // Verificar múltiples intentos fallidos desde la misma IP
        $recentFailedAttempts = ActivityLog::where('action_type', 'failed_login')
            ->where('ip_address', request()->ip())
            ->where('created_at', '>=', now()->subMinutes(15))
            ->count();
        
        if ($recentFailedAttempts >= 5) {
            SecurityEvent::createEvent(
                'multiple_failed_logins',
                'high',
                "Múltiples intentos de login fallidos desde IP: " . request()->ip(),
                [
                    'user_id' => $user->id ?? null,
                    'event_data' => [
                        'ip_address' => request()->ip(),
                        'attempt_count' => $recentFailedAttempts,
                        'target_email' => $email
                    ]
                ]
            );
        }
    }
    
    /**
     * Manejar intentos de inicio de sesión.
     */
    public function handleAttempting(Attempting $event)
    {
        $credentials = $event->credentials;
        $email = $credentials['email'] ?? 'unknown';
        
        // Solo registrar si hay actividad sospechosa
        $recentAttempts = ActivityLog::where('action_type', 'login_attempt')
            ->where('ip_address', request()->ip())
            ->where('created_at', '>=', now()->subMinutes(5))
            ->count();
        
        if ($recentAttempts > 10) {
            SecurityEvent::createEvent(
                'excessive_login_attempts',
                'critical',
                "Excesivos intentos de login desde IP: " . request()->ip(),
                [
                    'event_data' => [
                        'ip_address' => request()->ip(),
                        'attempt_count' => $recentAttempts,
                        'target_email' => $email
                    ]
                ]
            );
        }
    }
    
    /**
     * Registrar los listeners para el suscriptor.
     */
    public function subscribe($events)
    {
        return [
            Login::class => 'handleLogin',
            Logout::class => 'handleLogout',
            Failed::class => 'handleFailed',
            Attempting::class => 'handleAttempting',
        ];
    }
}
