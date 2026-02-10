<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\Role;
use Illuminate\Auth\Events\Registered;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Illuminate\Validation\Rules;
use Illuminate\View\View;

class RegisteredUserController extends Controller
{
    /**
     * Display the registration view.
     */
    public function create(): View
    {
        return view('auth.register');
    }

    /**
     * Handle an incoming registration request.
     *
     * @throws \Illuminate\Validation\ValidationException
     */
    public function store(Request $request): RedirectResponse
    {
        $request->validate([
            'nombre' => ['required', 'string', 'max:255'],
            'apellido1' => ['required', 'string', 'max:255'],
            'apellido2' => ['nullable', 'string', 'max:255'],
            'email' => ['required', 'string', 'lowercase', 'email', 'max:255', 'unique:'.User::class],
            'password' => ['required', 'confirmed', Rules\Password::defaults()],
        ]);

        // Obtener el rol "Proveedor" para asignarlo automáticamente
        $proveedorRole = $this->getProveedorRole();

        $user = User::create([
            'nombre' => $request->nombre,
            'apellido1' => $request->apellido1,
            'apellido2' => $request->apellido2,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'estado' => 'Activo',
            'role_id' => $proveedorRole ? $proveedorRole->id : null,
        ]);

        // Registrar en log si no se pudo asignar el rol
        if (!$proveedorRole) {
            Log::warning('No se pudo asignar el rol Proveedor al usuario registrado', [
                'user_id' => $user->id,
                'email' => $user->email,
                'timestamp' => now()
            ]);
        }

        event(new Registered($user));

        Auth::login($user);

        return redirect(route('dashboard', absolute: false));
    }

    /**
     * Obtener el rol "Proveedor" de manera segura.
     *
     * @return \App\Models\Role|null
     */
    private function getProveedorRole(): ?Role
    {
        try {
            return Role::where('nombre', 'Proveedor')->first();
        } catch (\Exception $e) {
            Log::error('Error al obtener el rol Proveedor durante el registro', [
                'error' => $e->getMessage(),
                'timestamp' => now()
            ]);
            return null;
        }
    }
}
