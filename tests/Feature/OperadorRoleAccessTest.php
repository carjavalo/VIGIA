<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\WithFaker;
use Tests\TestCase;

class OperadorRoleAccessTest extends TestCase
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
    public function operador_can_only_see_own_profile_and_proveedores()
    {
        // Crear usuarios con diferentes roles
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();

        $admin = User::factory()->create(['role_id' => $adminRole->id]);
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        $otroOperador = User::factory()->create(['role_id' => $operadorRole->id]);
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        // Autenticar como operador
        $this->actingAs($operador);

        // Hacer petición a la lista de usuarios
        $response = $this->get(route('admin.users.index'));

        $response->assertStatus(200);
        
        // Verificar que solo ve su propio perfil y proveedores
        $response->assertSee($operador->nombre);
        $response->assertSee($proveedor->nombre);
        $response->assertDontSee($admin->nombre);
        $response->assertDontSee($otroOperador->nombre);
    }

    /** @test */
    public function operador_can_only_edit_own_profile()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        $otroOperador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Puede acceder a su propio perfil para editar
        $response = $this->get(route('admin.users.edit', $operador));
        $response->assertStatus(200);

        // No puede acceder al perfil de otro operador
        $response = $this->get(route('admin.users.edit', $otroOperador));
        $response->assertStatus(403);
    }

    /** @test */
    public function operador_can_only_create_proveedor_users()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Verificar que solo puede ver rol Proveedor en el formulario de creación
        $response = $this->get(route('admin.users.create'));
        $response->assertStatus(200);
        $response->assertSee('Proveedor');
        $response->assertDontSee('Administrador');
        $response->assertDontSee('Operador');
    }

    /** @test */
    public function operador_cannot_change_own_role()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Intentar cambiar su propio rol
        $response = $this->put(route('admin.users.update', $operador), [
            'nombre' => $operador->nombre,
            'apellido1' => $operador->apellido1,
            'email' => $operador->email,
            'role_id' => $adminRole->id, // Intentar cambiar a Administrador
            'estado' => $operador->estado,
        ]);

        // Debe ser redirigido con error
        $response->assertRedirect();
        $response->assertSessionHasErrors(['role_id']);
    }

    /** @test */
    public function administrador_has_full_access()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($admin);

        // Puede ver todos los usuarios
        $response = $this->get(route('admin.users.index'));
        $response->assertStatus(200);

        // Puede editar cualquier usuario
        $response = $this->get(route('admin.users.edit', $operador));
        $response->assertStatus(200);

        // Puede crear usuarios con cualquier rol
        $response = $this->get(route('admin.users.create'));
        $response->assertStatus(200);
        $response->assertSee('Administrador');
        $response->assertSee('Operador');
        $response->assertSee('Proveedor');
    }
}
