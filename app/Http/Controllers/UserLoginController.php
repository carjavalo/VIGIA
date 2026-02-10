<?php

namespace App\Http\Controllers;

use App\Models\UserLogin;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class UserLoginController extends Controller
{
    /**
     * Registra un nuevo inicio de sesión
     */
    public function recordLogin(Request $request)
    {
        UserLogin::create([
            'user_id' => Auth::id(),
            'login_time' => now(),
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
        ]);
    }

    /**
     * Muestra el historial de inicios de sesión para el usuario actual
     */
    public function index()
    {
        $logins = Auth::user()->logins()
            ->orderBy('login_time', 'desc')
            ->paginate(10);

        return view('user.logins', compact('logins'));
    }
}
