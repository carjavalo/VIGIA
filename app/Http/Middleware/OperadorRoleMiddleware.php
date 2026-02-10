<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Auth;

class OperadorRoleMiddleware
{
    /**
     * Manejar una solicitud entrante.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        // Verificar que el usuario esté autenticado
        if (!Auth::check()) {
            return redirect()->route('login');
        }

        $user = Auth::user();
        
        // Si el usuario no tiene rol, denegar acceso
        if (!$user->role) {
            abort(403, 'No tiene permisos para acceder a esta sección.');
        }

        $userRole = $user->role->nombre;

        // Permitir acceso a Administradores (acceso completo)
        if ($userRole === 'Administrador') {
            return $next($request);
        }

        // Para usuarios Operador, aplicar restricciones específicas
        if ($userRole === 'Operador') {
            // Verificar si está intentando acceder a acciones restringidas
            $route = $request->route();
            $action = $route ? $route->getActionMethod() : null;
            
            // Restricciones para usuarios Operador
            if (in_array($action, ['show', 'edit', 'update'])) {
                // Solo puede ver/editar su propio perfil
                $userId = $request->route('user') ? $request->route('user')->id : null;
                if ($userId && $userId != $user->id) {
                    abort(403, 'Solo puede ver y modificar su propio perfil.');
                }
            }
            
            return $next($request);
        }

        // Denegar acceso a usuarios Proveedor
        if ($userRole === 'Proveedor') {
            abort(403, 'No tiene permisos para acceder a esta sección.');
        }

        // Para cualquier otro rol no definido, denegar acceso
        abort(403, 'No tiene permisos para acceder a esta sección.');
    }
}
