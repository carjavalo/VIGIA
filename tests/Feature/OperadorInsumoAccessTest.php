<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use App\Models\Insumo;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class OperadorInsumoAccessTest extends TestCase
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

    private function createTestInsumo()
    {
        // Crear un insumo de prueba
        return Insumo::create([
            'codigo' => 'INS001',
            'nombre' => 'Insumo Test',
            'tipo_insumo' => 'Tipo Test',
            'descripcion' => 'Descripción del insumo de prueba',
            'marca' => 'Marca Test',
            'costo_unitario' => 100.00,
            'estado' => 'Activo'
        ]);
    }

    /** @test */
    public function operador_can_view_insumos_index()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $insumo = $this->createTestInsumo();

        $this->actingAs($operador);

        $response = $this->get(route('admin.insumos.index'));
        $response->assertStatus(200);
        $response->assertSee($insumo->nombre);
    }

    /** @test */
    public function operador_can_view_insumo_details()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $insumo = $this->createTestInsumo();

        $this->actingAs($operador);

        $response = $this->get(route('admin.insumos.show', $insumo));
        $response->assertStatus(200);
    }

    /** @test */
    public function operador_can_edit_insumo()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $insumo = $this->createTestInsumo();

        $this->actingAs($operador);

        // Puede acceder al formulario de edición
        $response = $this->get(route('admin.insumos.edit', $insumo));
        $response->assertStatus(200);
    }

    /** @test */
    public function operador_cannot_delete_insumo()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $insumo = $this->createTestInsumo();

        $this->actingAs($operador);

        // Intentar eliminar el insumo debe devolver 403
        $response = $this->delete(route('admin.insumos.destroy', $insumo));
        $response->assertStatus(403);
        
        // Verificar que el insumo no fue eliminado
        $this->assertDatabaseHas('insumos', ['id' => $insumo->id]);
    }

    /** @test */
    public function administrador_can_delete_insumo()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $insumo = $this->createTestInsumo();

        $this->actingAs($admin);

        // El administrador puede eliminar el insumo
        $response = $this->delete(route('admin.insumos.destroy', $insumo));
        $response->assertRedirect(route('admin.insumos.index'));
        
        // Verificar que el insumo fue eliminado
        $this->assertDatabaseMissing('insumos', ['id' => $insumo->id]);
    }

    /** @test */
    public function insumos_index_hides_delete_button_for_operador()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $insumo = $this->createTestInsumo();

        $this->actingAs($operador);

        $response = $this->get(route('admin.insumos.index'));
        $response->assertStatus(200);
        
        // Verificar que los botones Ver y Editar están presentes
        $response->assertSee('fas fa-eye'); // Icono de ver
        $response->assertSee('fas fa-edit'); // Icono de editar
        
        // Verificar que el botón de eliminar NO está presente
        $response->assertDontSee('fas fa-trash'); // Icono de eliminar
    }

    /** @test */
    public function insumos_index_shows_delete_button_for_administrador()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $insumo = $this->createTestInsumo();

        $this->actingAs($admin);

        $response = $this->get(route('admin.insumos.index'));
        $response->assertStatus(200);
        
        // Verificar que todos los botones están presentes para administradores
        $response->assertSee('fas fa-eye'); // Icono de ver
        $response->assertSee('fas fa-edit'); // Icono de editar
        $response->assertSee('fas fa-trash'); // Icono de eliminar
    }

    /** @test */
    public function operador_can_create_new_insumo()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Puede acceder al formulario de creación
        $response = $this->get(route('admin.insumos.create'));
        $response->assertStatus(200);
    }

    /** @test */
    public function proveedor_cannot_access_insumos()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        // Los proveedores no pueden acceder a insumos (ya existía esta restricción)
        $response = $this->get(route('admin.insumos.index'));
        $response->assertStatus(302); // Redirección por middleware
    }
}
