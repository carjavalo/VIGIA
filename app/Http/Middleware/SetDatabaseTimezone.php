<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Symfony\Component\HttpFoundation\Response;

class SetDatabaseTimezone
{
    /**
     * Manejar una solicitud entrante.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        // Convertir el formato de timezone de PHP a MySQL
        $offset = date('P');
        
        // Configurar la zona horaria para la sesión actual de la base de datos
        DB::statement("SET time_zone = '{$offset}'");
        
        return $next($request);
    }
} 