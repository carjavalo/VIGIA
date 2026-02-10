<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use App\Models\EncabezadoFactura;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class OperadorFacturaAccessTest extends TestCase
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

    private function createTestFactura()
    {
        // Crear una factura de prueba
        return EncabezadoFactura::create([
            'codigo_factura' => 'FAC001',
            'proveedor_name' => 'Proveedor Test',
            'fecha' => '2024-01-15',
            'proveedor_tel' => '123456789',
            'recibio_cliente' => 'Cliente Test',
            'total_pagar' => 100000.00
        ]);
    }

    /** @test */
    public function operador_can_view_facturas_index()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $factura = $this->createTestFactura();

        $this->actingAs($operador);

        $response = $this->get(route('admin.facturas.index'));
        $response->assertStatus(200);
        $response->assertSee($factura->codigo_factura);
    }

    /** @test */
    public function operador_can_view_factura_details()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $factura = $this->createTestFactura();

        $this->actingAs($operador);

        $response = $this->get(route('admin.facturas.show', $factura));
        $response->assertStatus(200);
    }

    /** @test */
    public function operador_can_edit_factura()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $factura = $this->createTestFactura();

        $this->actingAs($operador);

        // Puede acceder al formulario de edición
        $response = $this->get(route('admin.facturas.edit', $factura));
        $response->assertStatus(200);
    }

    /** @test */
    public function operador_cannot_delete_factura()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $factura = $this->createTestFactura();

        $this->actingAs($operador);

        // Intentar eliminar la factura debe devolver 403
        $response = $this->delete(route('admin.facturas.destroy', $factura));
        $response->assertStatus(403);
        
        // Verificar que la factura no fue eliminada
        $this->assertDatabaseHas('encabezado_factura', ['id' => $factura->id]);
    }

    /** @test */
    public function administrador_can_delete_factura()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $factura = $this->createTestFactura();

        $this->actingAs($admin);

        // El administrador puede eliminar la factura
        $response = $this->delete(route('admin.facturas.destroy', $factura));
        $response->assertRedirect(route('admin.facturas.index'));
        
        // Verificar que la factura fue eliminada
        $this->assertDatabaseMissing('encabezado_factura', ['id' => $factura->id]);
    }

    /** @test */
    public function facturas_index_hides_delete_button_for_operador()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $factura = $this->createTestFactura();

        $this->actingAs($operador);

        $response = $this->get(route('admin.facturas.index'));
        $response->assertStatus(200);
        
        // Verificar que los botones Ver y Editar están presentes
        $response->assertSee('fas fa-eye'); // Icono de ver
        $response->assertSee('fas fa-edit'); // Icono de editar
        
        // Verificar que el botón de eliminar NO está presente
        $response->assertDontSee('fas fa-trash'); // Icono de eliminar
    }

    /** @test */
    public function facturas_index_shows_delete_button_for_administrador()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $factura = $this->createTestFactura();

        $this->actingAs($admin);

        $response = $this->get(route('admin.facturas.index'));
        $response->assertStatus(200);
        
        // Verificar que todos los botones están presentes para administradores
        $response->assertSee('fas fa-eye'); // Icono de ver
        $response->assertSee('fas fa-edit'); // Icono de editar
        $response->assertSee('fas fa-trash'); // Icono de eliminar
    }

    /** @test */
    public function operador_can_create_new_factura()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Puede acceder al formulario de creación
        $response = $this->get(route('admin.facturas.create'));
        $response->assertStatus(200);
    }

    /** @test */
    public function proveedor_delete_permission_not_blocked_by_operador_restriction()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create([
            'role_id' => $proveedorRole->id,
            'nombre' => 'Proveedor',
            'apellido1' => 'Test',
            'apellido2' => null
        ]);

        // Crear factura del proveedor (usando el accessor name que combina nombre + apellidos)
        $factura = EncabezadoFactura::create([
            'codigo_factura' => 'FAC002',
            'proveedor_name' => $proveedor->name, // Usar el accessor name
            'fecha' => '2024-01-15',
            'proveedor_tel' => '123456789',
            'recibio_cliente' => 'Cliente Test',
            'total_pagar' => 100000.00
        ]);

        $this->actingAs($proveedor);

        // El proveedor no debe ser bloqueado por la restricción de Operador
        // (aunque puede ser bloqueado por otras validaciones como ownership)
        $response = $this->delete(route('admin.facturas.destroy', $factura));

        // No debe ser un error 403 por la restricción de Operador
        $this->assertNotEquals(403, $response->getStatusCode());

        // Verificar que la factura existe (puede no ser eliminada por otras validaciones)
        $this->assertDatabaseHas('encabezado_factura', ['id' => $factura->id]);
    }

    /** @test */
    public function facturas_index_shows_delete_button_for_proveedor()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create([
            'role_id' => $proveedorRole->id,
            'nombre' => 'Proveedor',
            'apellido1' => 'Test',
            'apellido2' => null
        ]);

        // Crear factura del proveedor
        $factura = EncabezadoFactura::create([
            'codigo_factura' => 'FAC003',
            'proveedor_name' => $proveedor->name, // Usar el accessor name
            'fecha' => '2024-01-15',
            'proveedor_tel' => '123456789',
            'recibio_cliente' => 'Cliente Test',
            'total_pagar' => 100000.00
        ]);

        $this->actingAs($proveedor);

        $response = $this->get(route('admin.facturas.index'));
        $response->assertStatus(200);

        // Verificar que todos los botones están presentes para proveedores
        $response->assertSee('fas fa-eye'); // Icono de ver
        $response->assertSee('fas fa-edit'); // Icono de editar
        $response->assertSee('fas fa-trash'); // Icono de eliminar
    }
}
