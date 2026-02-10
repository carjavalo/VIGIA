<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\WithFaker;
use Tests\TestCase;

class OperadorUserAccessTest extends TestCase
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
    public function operador_can_only_see_allowed_users()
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
        
        // Verificar que ve su propio perfil, otros operadores y proveedores
        $response->assertSee($operador->nombre);
        $response->assertSee($otroOperador->nombre);
        $response->assertSee($proveedor->nombre);
        
        // Verificar que NO ve administradores
        $response->assertDontSee($admin->nombre);
    }

    /** @test */
    public function operador_cannot_create_new_users()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Intentar acceder al formulario de creación
        $response = $this->get(route('admin.users.create'));
        $response->assertStatus(403);
    }

    /** @test */
    public function operador_can_view_allowed_users()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($operador);

        // Puede ver su propio perfil
        $response = $this->get(route('admin.users.show', $operador));
        $response->assertStatus(200);

        // Puede ver proveedores
        $response = $this->get(route('admin.users.show', $proveedor));
        $response->assertStatus(200);
    }

    /** @test */
    public function operador_cannot_view_admin_users()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $operadorRole = Role::where('nombre', 'Operador')->first();
        
        $admin = User::factory()->create(['role_id' => $adminRole->id]);
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // No puede ver administradores
        $response = $this->get(route('admin.users.show', $admin));
        $response->assertStatus(403);
    }

    /** @test */
    public function operador_can_edit_own_profile_and_proveedores()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($operador);

        // Puede editar su propio perfil
        $response = $this->get(route('admin.users.edit', $operador));
        $response->assertStatus(200);

        // Puede editar proveedores
        $response = $this->get(route('admin.users.edit', $proveedor));
        $response->assertStatus(200);
    }

    /** @test */
    public function operador_cannot_edit_other_operadores_or_admins()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $operadorRole = Role::where('nombre', 'Operador')->first();
        
        $admin = User::factory()->create(['role_id' => $adminRole->id]);
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        $otroOperador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // No puede editar otros operadores
        $response = $this->get(route('admin.users.edit', $otroOperador));
        $response->assertStatus(403);

        // No puede editar administradores
        $response = $this->get(route('admin.users.edit', $admin));
        $response->assertStatus(403);
    }

    /** @test */
    public function operador_can_only_delete_proveedores()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($operador);

        // Puede eliminar proveedores
        $response = $this->delete(route('admin.users.destroy', $proveedor));
        $response->assertRedirect(route('admin.users.index'));
        
        // Verificar que el proveedor fue eliminado
        $this->assertDatabaseMissing('users', ['id' => $proveedor->id]);
    }

    /** @test */
    public function operador_cannot_delete_own_profile_or_other_operadores()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        $otroOperador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // No puede eliminar su propio perfil
        $response = $this->delete(route('admin.users.destroy', $operador));
        $response->assertRedirect(route('admin.users.index'));
        $response->assertSessionHas('error');

        // No puede eliminar otros operadores
        $response = $this->delete(route('admin.users.destroy', $otroOperador));
        $response->assertStatus(403);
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
    public function users_index_hides_new_user_button_for_operador()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        $response = $this->get(route('admin.users.index'));
        $response->assertStatus(200);
        
        // Verificar que no aparece el botón "Nuevo Usuario"
        $response->assertDontSee('Nuevo Usuario');
    }

    /** @test */
    public function users_index_shows_conditional_action_buttons_for_operador()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $adminRole = Role::where('nombre', 'Administrador')->first();
        
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $this->actingAs($operador);

        $response = $this->get(route('admin.users.index'));
        $response->assertStatus(200);
        
        // El admin no debe aparecer en la lista (filtrado en backend)
        $response->assertDontSee($admin->nombre);
        
        // Debe ver su propio perfil y el proveedor
        $response->assertSee($operador->nombre);
        $response->assertSee($proveedor->nombre);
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
        $response->assertSee('Nuevo Usuario'); // Botón visible

        // Puede crear usuarios
        $response = $this->get(route('admin.users.create'));
        $response->assertStatus(200);

        // Puede editar cualquier usuario
        $response = $this->get(route('admin.users.edit', $operador));
        $response->assertStatus(200);
    }
}
