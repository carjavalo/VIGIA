<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class ProveedorDocumentosMiddleware
{
    /**
     * Manejar una solicitud entrante.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        try {
            // Verificar que el usuario esté autenticado
            if (!Auth::check()) {
                return redirect()->route('login');
            }

            $user = Auth::user();
            
            // Si el usuario no tiene rol, denegar acceso
            if (!$user || !$user->role) {
                abort(403, 'No tiene permisos para acceder a esta sección.');
            }

            $userRole = $user->role->nombre;
            $route = $request->route();
            $routeName = $route ? $route->getName() : '';
            $action = $route ? $route->getActionMethod() : null;

            // Permitir acceso completo a Administradores
            if ($userRole === 'Administrador') {
                return $next($request);
            }

            // Permitir acceso limitado a Operadores (pueden gestionar documentos)
            if ($userRole === 'Operador') {
                return $next($request);
            }

            // Control específico para usuarios Proveedor
            if ($userRole === 'Proveedor') {
                // Verificar si está intentando acceder a rutas de documentos
                if (str_contains($routeName, 'admin.documentos')) {
                    
                    // Acciones permitidas para Proveedores
                    $accionesPermitidas = ['index', 'create', 'store', 'show', 'edit', 'update', 'preview'];
                    
                    if (in_array($action, $accionesPermitidas)) {
                        return $next($request);
                    }
                    
                    // Acción específicamente prohibida: destroy (eliminar)
                    if ($action === 'destroy') {
                        abort(403, 'Los usuarios Proveedor no pueden eliminar documentos.');
                    }
                    
                    // Cualquier otra acción no permitida
                    abort(403, 'Acción no permitida para usuarios Proveedor.');
                }
                
                // Si intenta acceder a otras rutas de admin que no sean documentos
                if (str_contains($routeName, 'admin.') && !str_contains($routeName, 'admin.documentos')) {
                    // Redirigir a la vista de documentos como página principal
                    return redirect()->route('admin.documentos.index')
                        ->with('warning', 'Solo tiene acceso al módulo de documentos.');
                }
                
                return $next($request);
            }

            // Para cualquier otro rol no definido, denegar acceso
            abort(403, 'No tiene permisos para acceder a esta sección.');
            
        } catch (\Exception $e) {
            // En caso de error, registrar y denegar acceso
            Log::error('Error en ProveedorDocumentosMiddleware: ' . $e->getMessage(), [
                'user_id' => Auth::id(),
                'route' => $request->route() ? $request->route()->getName() : 'unknown',
                'url' => $request->url()
            ]);
            abort(403, 'Error de permisos.');
        }
    }
}
