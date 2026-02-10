<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\UserLogin;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AccessLogController extends Controller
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
     * Muestra el historial de accesos de todos los usuarios
     */
    public function index()
    {
        // Verificar que solo los administradores puedan acceder
        $this->checkAdminRole();
        
        // Obtener todos los registros de acceso con los datos del usuario
        $logins = UserLogin::with('user')
                    ->orderBy('login_time', 'desc')
                    ->get();
        
        return view('admin.access-logs.index', compact('logins'));
    }
}
