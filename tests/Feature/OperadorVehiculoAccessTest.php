<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use App\Models\Vehiculo;
use App\Models\CentroCosto;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\WithFaker;
use Tests\TestCase;

class OperadorVehiculoAccessTest extends TestCase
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

    private function createTestVehiculo($codigoCentro = 'TEST001')
    {
        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'codigo_cent_costo' => $codigoCentro,
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        return Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'tipo_vehiculo' => 'Automóvil',
            'RTM_Vence' => '2024-12-31',
            'SOAT_Vence' => '2024-12-31',
            'serv_centro_costo' => $centroCosto->codigo_cent_costo,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);
    }

    /** @test */
    public function operador_can_view_vehiculos_index()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'codigo_cent_costo' => 'TEST001',
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        $vehiculo = Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'tipo_vehiculo' => 'Automóvil',
            'rtm_vence' => '2024-12-31',
            'soat_vence' => '2024-12-31',
            'centro_costo_id' => $centroCosto->id,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);

        $this->actingAs($operador);

        $response = $this->get(route('admin.vehiculos.index'));
        $response->assertStatus(200);
        $response->assertSee($vehiculo->placa);
    }

    /** @test */
    public function operador_can_view_vehiculo_details()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'codigo_cent_costo' => 'TEST002',
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        $vehiculo = Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'tipo_vehiculo' => 'Automóvil',
            'RTM_Vence' => '2024-12-31',
            'SOAT_Vence' => '2024-12-31',
            'serv_centro_costo' => $centroCosto->codigo_cent_costo,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);

        $this->actingAs($operador);

        $response = $this->get(route('admin.vehiculos.show', $vehiculo));
        $response->assertStatus(200);
    }

    /** @test */
    public function operador_can_edit_vehiculo()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        $vehiculo = Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'tipo_vehiculo' => 'Automóvil',
            'rtm_vence' => '2024-12-31',
            'soat_vence' => '2024-12-31',
            'centro_costo_id' => $centroCosto->id,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);

        $this->actingAs($operador);

        // Puede acceder al formulario de edición
        $response = $this->get(route('admin.vehiculos.edit', $vehiculo));
        $response->assertStatus(200);
    }

    /** @test */
    public function operador_cannot_delete_vehiculo()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        $vehiculo = Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'tipo_vehiculo' => 'Automóvil',
            'rtm_vence' => '2024-12-31',
            'soat_vence' => '2024-12-31',
            'centro_costo_id' => $centroCosto->id,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);

        $this->actingAs($operador);

        // Intentar eliminar el vehículo debe devolver 403
        $response = $this->delete(route('admin.vehiculos.destroy', $vehiculo));
        $response->assertStatus(403);
        
        // Verificar que el vehículo no fue eliminado
        $this->assertDatabaseHas('vehiculoshuv', ['id' => $vehiculo->id]);
    }

    /** @test */
    public function vehiculos_index_hides_delete_button_for_operador()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        $vehiculo = Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'tipo_vehiculo' => 'Automóvil',
            'rtm_vence' => '2024-12-31',
            'soat_vence' => '2024-12-31',
            'centro_costo_id' => $centroCosto->id,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);

        $this->actingAs($operador);

        $response = $this->get(route('admin.vehiculos.index'));
        $response->assertStatus(200);
        
        // Verificar que los botones Ver y Editar están presentes
        $response->assertSee('fas fa-eye'); // Icono de ver
        $response->assertSee('fas fa-edit'); // Icono de editar
        
        // Verificar que el botón de eliminar NO está presente
        $response->assertDontSee('fas fa-trash'); // Icono de eliminar
    }

    /** @test */
    public function administrador_can_delete_vehiculo()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        $vehiculo = Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'tipo_vehiculo' => 'Automóvil',
            'rtm_vence' => '2024-12-31',
            'soat_vence' => '2024-12-31',
            'centro_costo_id' => $centroCosto->id,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);

        $this->actingAs($admin);

        // El administrador puede eliminar el vehículo
        $response = $this->delete(route('admin.vehiculos.destroy', $vehiculo));
        $response->assertRedirect(route('admin.vehiculos.index'));
        
        // Verificar que el vehículo fue eliminado
        $this->assertDatabaseMissing('vehiculoshuv', ['id' => $vehiculo->id]);
    }

    /** @test */
    public function vehiculos_index_shows_delete_button_for_administrador()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        $vehiculo = Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'tipo_vehiculo' => 'Automóvil',
            'rtm_vence' => '2024-12-31',
            'soat_vence' => '2024-12-31',
            'centro_costo_id' => $centroCosto->id,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);

        $this->actingAs($admin);

        $response = $this->get(route('admin.vehiculos.index'));
        $response->assertStatus(200);
        
        // Verificar que todos los botones están presentes para administradores
        $response->assertSee('fas fa-eye'); // Icono de ver
        $response->assertSee('fas fa-edit'); // Icono de editar
        $response->assertSee('fas fa-trash'); // Icono de eliminar
    }

    /** @test */
    public function proveedor_cannot_access_vehiculos()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        // Los proveedores no pueden acceder a vehículos (ya existía esta restricción)
        $response = $this->get(route('admin.vehiculos.index'));
        $response->assertStatus(403);
    }
}
