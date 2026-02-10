<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Role;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rules;
use Illuminate\Support\Facades\Auth;
use App\Models\ActivityLog;
use Illuminate\Validation\Rule;

class UserController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $currentUser = Auth::user();
        $userRole = $currentUser->role ? $currentUser->role->nombre : null;

        // Filtrar usuarios según el rol del usuario autenticado
        if ($userRole === 'Operador') {
            // Los operadores pueden ver:
            // 1. Su propio registro
            // 2. Usuarios con rol "Operador"
            // 3. Usuarios con rol "Proveedor"
            // NO pueden ver usuarios con rol "Administrador"
            $users = User::with('role')
                ->where(function($query) use ($currentUser) {
                    $query->where('id', $currentUser->id) // Su propio registro
                          ->orWhereHas('role', function($q) {
                              $q->whereIn('nombre', ['Operador', 'Proveedor']); // Operadores y Proveedores
                          });
                })
                ->latest()
                ->get();
        } else {
            // Administradores y otros roles ven todos los usuarios
            $users = User::with('role')->latest()->get();
        }

        return view('admin.users.index', compact('users'));
    }

    // Agregar método para verificar permisos generales
    private function checkPermission()
    {
        $user = Auth::user();

        if (!$user || !$user->role) {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }

        // Los usuarios Proveedor no pueden acceder a la administración de usuarios
        if ($user->role->nombre === 'Proveedor') {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }
    }

    // Método para verificar permisos específicos de visualización
    private function checkViewPermission(User $targetUser)
    {
        $currentUser = Auth::user();
        $currentUserRole = $currentUser->role ? $currentUser->role->nombre : null;
        $targetUserRole = $targetUser->role ? $targetUser->role->nombre : null;

        if ($currentUserRole === 'Operador') {
            // Los operadores pueden ver:
            // 1. Su propio registro
            // 2. Usuarios con rol "Operador"
            // 3. Usuarios con rol "Proveedor"
            // NO pueden ver usuarios con rol "Administrador"
            if ($targetUser->id === $currentUser->id) {
                return true; // Su propio registro
            }

            if (in_array($targetUserRole, ['Operador', 'Proveedor'])) {
                return true; // Operadores y Proveedores
            }

            abort(403, 'No tiene permisos para ver este usuario.');
        }

        return true; // Administradores pueden ver todo
    }

    // Método para verificar permisos específicos de edición
    private function checkEditPermission(User $targetUser)
    {
        $currentUser = Auth::user();
        $currentUserRole = $currentUser->role ? $currentUser->role->nombre : null;
        $targetUserRole = $targetUser->role ? $targetUser->role->nombre : null;

        if ($currentUserRole === 'Operador') {
            // Los operadores pueden editar:
            // 1. Su propio registro
            // 2. Usuarios con rol "Proveedor"
            // NO pueden editar otros usuarios "Operador" ni "Administrador"
            if ($targetUser->id === $currentUser->id) {
                return true; // Su propio registro
            }

            if ($targetUserRole === 'Proveedor') {
                return true; // Usuarios Proveedor
            }

            abort(403, 'No tiene permisos para editar este usuario.');
        }

        return true; // Administradores pueden editar todo
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $this->checkPermission();

        $currentUser = Auth::user();
        $userRole = $currentUser->role ? $currentUser->role->nombre : null;

        // Los usuarios Operador no pueden crear nuevos usuarios
        if ($userRole === 'Operador') {
            abort(403, 'Los usuarios Operador no pueden crear nuevos usuarios.');
        }

        $roles = Role::all();
        return view('admin.users.create', compact('roles'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $this->checkPermission();
        
        $request->validate([
            'nombre' => ['required', 'string', 'max:255'],
            'apellido1' => ['required', 'string', 'max:255'],
            'apellido2' => ['nullable', 'string', 'max:255'],
            'identification_number' => ['nullable', 'string', 'max:50', 'unique:'.User::class],
            'email' => ['required', 'string', 'email', 'max:255', 'unique:'.User::class],
            'password' => ['required', 'confirmed', Rules\Password::defaults()],
            'role_id' => ['nullable', 'exists:roles,id'],
            'estado' => ['required', 'in:Activo,Inactivo'],
        ]);

        $user = User::create([
            'nombre' => $request->nombre,
            'apellido1' => $request->apellido1,
            'apellido2' => $request->apellido2,
            'identification_number' => $request->identification_number,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'role_id' => $request->role_id,
            'estado' => $request->estado,
        ]);

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'create',
            'users',
            $user->id,
            "Usuario creado: {$user->nombre} {$user->apellido1} (Email: {$user->email})"
        );

        return redirect()->route('admin.users.index')
            ->with('success', 'Usuario creado exitosamente');
    }

    /**
     * Display the specified resource.
     */
    public function show(User $user)
    {
        $this->checkPermission();
        $this->checkViewPermission($user);
        return view('admin.users.show', compact('user'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(User $user)
    {
        $this->checkPermission();
        $this->checkEditPermission($user);

        $currentUser = Auth::user();
        $userRole = $currentUser->role ? $currentUser->role->nombre : null;

        // Filtrar roles disponibles según el usuario autenticado
        if ($userRole === 'Operador') {
            // Para operadores editando su propio perfil, no mostrar opción de cambiar rol
            if ($user->id === $currentUser->id) {
                $roles = collect([$user->role]); // Solo su rol actual
            } else {
                // Para operadores editando proveedores, solo mostrar rol Proveedor
                $roles = Role::where('nombre', 'Proveedor')->get();
            }
        } else {
            // Administradores pueden asignar cualquier rol
            $roles = Role::all();
        }

        return view('admin.users.edit', compact('user', 'roles'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, User $user)
    {
        $this->checkPermission();
        $this->checkEditPermission($user);

        $currentUser = Auth::user();
        $userRole = $currentUser->role ? $currentUser->role->nombre : null;

        // Validaciones adicionales para usuarios Operador
        if ($userRole === 'Operador') {
            // Si está editando su propio perfil, no puede cambiar su rol
            if ($user->id === $currentUser->id && $request->role_id != $user->role_id) {
                return redirect()->back()
                    ->withErrors(['role_id' => 'No puede cambiar su propio rol.'])
                    ->withInput();
            }

            // Si está editando un proveedor, solo puede asignar rol Proveedor
            if ($user->id !== $currentUser->id && $request->role_id) {
                $selectedRole = Role::find($request->role_id);
                if (!$selectedRole || $selectedRole->nombre !== 'Proveedor') {
                    return redirect()->back()
                        ->withErrors(['role_id' => 'Solo puede asignar el rol Proveedor.'])
                        ->withInput();
                }
            }
        }
        
        $request->validate([
            'nombre' => 'required|string|max:255',
            'apellido1' => 'required|string|max:255',
            'apellido2' => 'nullable|string|max:255',
            'email' => ['required', 'string', 'email', 'max:255', Rule::unique('users')->ignore($user)],
            'password' => 'nullable|string|min:8|confirmed',
            'role_id' => 'required|exists:roles,id',
            'estado' => 'required|in:Activo,Inactivo',
            'identification_number' => ['nullable', 'string', 'max:50', Rule::unique('users')->ignore($user)],
        ]);

        $data = $request->except(['password']);
        
        if ($request->filled('password')) {
            $data['password'] = Hash::make($request->password);
        }

        // Guardar datos antiguos para el registro
        $oldData = [
            'nombre' => $user->nombre,
            'apellido1' => $user->apellido1,
            'apellido2' => $user->apellido2,
            'email' => $user->email,
            'role_id' => $user->role_id,
            'estado' => $user->estado,
            'identification_number' => $user->identification_number
        ];

        $user->update($data);

        // Preparar detalles para el registro de actividad
        $cambios = [];
        foreach ($oldData as $campo => $valorAnterior) {
            if (isset($data[$campo]) && $data[$campo] != $valorAnterior) {
                $cambios[] = "$campo: $valorAnterior → " . $data[$campo];
            }
        }

        $detallesCambios = "Actualización de usuario: {$user->nombre} {$user->apellido1} (ID: {$user->id})";
        if (!empty($cambios)) {
            $detallesCambios .= ". Cambios: " . implode(", ", $cambios);
        }

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'update',
            'users',
            $user->id,
            $detallesCambios
        );

        return redirect()->route('admin.users.index')
            ->with('success', 'Usuario actualizado exitosamente');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(User $user)
    {
        $this->checkPermission();

        $currentUser = Auth::user();
        $userRole = $currentUser->role ? $currentUser->role->nombre : null;
        $targetUserRole = $user->role ? $user->role->nombre : null;

        // No permitir eliminar el propio usuario
        if ($user->id === Auth::id()) {
            return redirect()->route('admin.users.index')
                ->with('error', 'No puedes eliminar tu propio usuario');
        }

        // Validaciones específicas para usuarios Operador
        if ($userRole === 'Operador') {
            // Los operadores solo pueden eliminar usuarios con rol "Proveedor"
            if ($targetUserRole !== 'Proveedor') {
                abort(403, 'Solo puede eliminar usuarios con rol Proveedor.');
            }
        }

        // Guardar información del usuario antes de eliminarlo para el registro
        $userInfo = $user->nombre . ' ' . $user->apellido1 . ' (Email: ' . $user->email . ')';
        $userId = $user->id;

        $user->delete();

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'delete',
            'users',
            $userId,
            'Eliminación de usuario: ' . $userInfo
        );

        return redirect()->route('admin.users.index')
            ->with('success', 'Usuario eliminado exitosamente');
    }
}
