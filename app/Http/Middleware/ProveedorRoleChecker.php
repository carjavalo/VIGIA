<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Auth;

class ProveedorRoleChecker
{
    /**
     * Manejar una solicitud entrante.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        // Si el usuario es un proveedor, denegar acceso
        if (Auth::check() && Auth::user()->role && Auth::user()->role->nombre === 'Proveedor') {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }
        
        // Si no es proveedor o no tiene rol definido, permitir acceso
        return $next($request);
    }
}
