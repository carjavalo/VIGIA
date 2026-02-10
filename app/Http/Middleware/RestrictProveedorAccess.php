<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Auth;

class RestrictProveedorAccess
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
        
        // Si el usuario no tiene rol, permitir acceso (se manejará en otros middlewares)
        if (!$user || !$user->role) {
            return $next($request);
        }

        $userRole = $user->role->nombre;

        // Solo aplicar restricciones a usuarios Proveedor
        if ($userRole === 'Proveedor') {
            $route = $request->route();
            $routeName = $route ? $route->getName() : '';

            // Rutas restringidas para usuarios Proveedor
            $rutasRestringidas = [
                'admin.' => 'admin.documentos', // Rutas admin excepto documentos
                'eventos-vehiculares.create' => null,  // Crear eventos vehiculares
                'eventos-vehiculares.store' => null,   // Guardar eventos vehiculares
                'eventos-vehiculares.edit' => null,    // Editar eventos vehiculares
                'eventos-vehiculares.update' => null,  // Actualizar eventos vehiculares
                'eventos-vehiculares.destroy' => null, // Eliminar eventos vehiculares
                'vehiculos.search' => null,      // API de búsqueda de vehículos
            ];

            foreach ($rutasRestringidas as $patron => $excepcion) {
                if (str_contains($routeName, $patron)) {
                    // Si hay excepción y la ruta coincide con la excepción, permitir acceso
                    if ($excepcion && str_contains($routeName, $excepcion)) {
                        continue;
                    }

                    // Bloquear acceso y redirigir a documentos
                    return redirect()->route('admin.documentos.index')
                        ->with('warning', 'Solo tiene acceso al módulo de documentos.');
                }
            }
        }

        return $next($request);
    }
}
