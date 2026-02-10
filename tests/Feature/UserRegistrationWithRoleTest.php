<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\WithFaker;
use Tests\TestCase;

class UserRegistrationWithRoleTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        
        // Crear roles necesarios para las pruebas
        Role::create(['nombre' => 'Administrador', 'descripcion' => 'Acceso completo']);
        Role::create(['nombre' => 'Operador', 'descripcion' => 'Acceso limitado']);
        Role::create(['nombre' => 'Proveedor', 'descripcion' => 'Acceso de proveedor']);
    }

    /** @test */
    public function new_user_registration_automatically_assigns_proveedor_role()
    {
        // Datos de registro
        $userData = [
            'nombre' => 'Juan',
            'apellido1' => 'Pérez',
            'apellido2' => 'García',
            'email' => 'juan.perez@example.com',
            'password' => 'password123',
            'password_confirmation' => 'password123',
        ];

        // Realizar registro
        $response = $this->post(route('register'), $userData);

        // Verificar que el usuario fue creado
        $this->assertDatabaseHas('users', [
            'email' => 'juan.perez@example.com',
            'nombre' => 'Juan',
            'apellido1' => 'Pérez',
        ]);

        // Obtener el usuario creado
        $user = User::where('email', 'juan.perez@example.com')->first();
        
        // Verificar que tiene el rol Proveedor asignado
        $this->assertNotNull($user->role_id);
        $this->assertEquals('Proveedor', $user->role->nombre);
        
        // Verificar que está activo
        $this->assertEquals('Activo', $user->estado);
        
        // Verificar redirección al dashboard
        $response->assertRedirect(route('dashboard'));
    }

    /** @test */
    public function registration_works_even_if_proveedor_role_does_not_exist()
    {
        // Eliminar el rol Proveedor para simular el escenario
        Role::where('nombre', 'Proveedor')->delete();

        $userData = [
            'nombre' => 'María',
            'apellido1' => 'González',
            'email' => 'maria.gonzalez@example.com',
            'password' => 'password123',
            'password_confirmation' => 'password123',
        ];

        // El registro debe funcionar aunque no se pueda asignar el rol
        $response = $this->post(route('register'), $userData);

        // Verificar que el usuario fue creado
        $this->assertDatabaseHas('users', [
            'email' => 'maria.gonzalez@example.com',
            'nombre' => 'María',
        ]);

        // Obtener el usuario creado
        $user = User::where('email', 'maria.gonzalez@example.com')->first();
        
        // Verificar que no tiene rol asignado (null)
        $this->assertNull($user->role_id);
        
        // Verificar redirección exitosa
        $response->assertRedirect(route('dashboard'));
    }

    /** @test */
    public function user_model_assign_default_role_method_works()
    {
        // Crear usuario sin rol
        $user = User::factory()->create(['role_id' => null]);
        
        // Verificar que no tiene rol
        $this->assertNull($user->role_id);
        
        // Asignar rol por defecto
        $result = $user->assignDefaultRole('Proveedor');
        
        // Verificar que fue exitoso
        $this->assertTrue($result);
        
        // Refrescar el modelo desde la base de datos
        $user->refresh();
        
        // Verificar que ahora tiene el rol Proveedor
        $this->assertNotNull($user->role_id);
        $this->assertEquals('Proveedor', $user->role->nombre);
    }

    /** @test */
    public function user_model_has_role_method_works()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $user = User::factory()->create(['role_id' => $proveedorRole->id]);
        
        // Verificar método hasRole
        $this->assertTrue($user->hasRole('Proveedor'));
        $this->assertFalse($user->hasRole('Administrador'));
        $this->assertFalse($user->hasRole('Operador'));
    }

    /** @test */
    public function assign_default_role_does_not_override_existing_role()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $user = User::factory()->create(['role_id' => $adminRole->id]);
        
        // Intentar asignar rol por defecto
        $result = $user->assignDefaultRole('Proveedor');
        
        // Debe retornar true pero no cambiar el rol
        $this->assertTrue($result);
        $this->assertEquals('Administrador', $user->role->nombre);
    }

    /** @test */
    public function registration_validation_works_correctly()
    {
        // Probar con datos inválidos
        $response = $this->post(route('register'), [
            'nombre' => '', // Requerido
            'apellido1' => '', // Requerido
            'email' => 'invalid-email', // Email inválido
            'password' => '123', // Muy corta
            'password_confirmation' => '456', // No coincide
        ]);

        // Verificar que hay errores de validación
        $response->assertSessionHasErrors(['nombre', 'apellido1', 'email', 'password']);
        
        // Verificar que no se creó ningún usuario
        $this->assertEquals(0, User::count());
    }
}
