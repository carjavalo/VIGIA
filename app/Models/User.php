<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Support\Facades\Log;

class User extends Authenticatable
{
    /** @use HasFactory<\Database\Factories\UserFactory> */
    use HasFactory, Notifiable;

    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */
    protected $fillable = [
        'identification_number',
        'email',
        'contacto',
        'password',
        'nombre',
        'apellido1',
        'apellido2',
        'role_id',
        'estado',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }
    
    /**
     * Get the login records for the user.
     */
    public function logins()
    {
        return $this->hasMany(UserLogin::class);
    }
    
    /**
     * Obtener el rol del usuario.
     */
    public function role()
    {
        return $this->belongsTo(Role::class);
    }
    
    /**
     * Accessor para obtener el nombre completo.
     */
    protected function name(): Attribute
    {
        return Attribute::make(
            get: function () {
                $nombreCompleto = $this->nombre;
                if ($this->apellido1) {
                    $nombreCompleto .= ' ' . $this->apellido1;
                }
                if ($this->apellido2) {
                    $nombreCompleto .= ' ' . $this->apellido2;
                }
                return $nombreCompleto;
            },
        );
    }

    /**
     * Asignar rol por defecto si no tiene uno asignado.
     *
     * @param string $roleName
     * @return bool
     */
    public function assignDefaultRole(string $roleName = 'Proveedor'): bool
    {
        // Si ya tiene un rol asignado, no hacer nada
        if ($this->role_id) {
            return true;
        }

        try {
            $role = Role::where('nombre', $roleName)->first();
            if ($role) {
                $this->update(['role_id' => $role->id]);
                return true;
            }
            return false;
        } catch (\Exception $e) {
            Log::error('Error al asignar rol por defecto', [
                'user_id' => $this->id,
                'role_name' => $roleName,
                'error' => $e->getMessage()
            ]);
            return false;
        }
    }

    /**
     * Verificar si el usuario tiene un rol específico.
     *
     * @param string $roleName
     * @return bool
     */
    public function hasRole(string $roleName): bool
    {
        return $this->role && $this->role->nombre === $roleName;
    }
}
