<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use App\Models\Vehiculo;
use App\Models\CentroCosto;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class OperadorVehiculoDeleteTest extends TestCase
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

    private function createTestVehiculo()
    {
        // Crear un centro de costo para el vehículo
        $centroCosto = CentroCosto::create([
            'codigo_cent_costo' => 'TEST001',
            'nom_cent_costo' => 'Centro Test',
            'estado' => 'Activo'
        ]);

        // Crear un vehículo de prueba
        return Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => 2020,
            'estado' => 'Activo',
            'combustible' => 'Gasolina'
        ]);
    }

    /** @test */
    public function operador_cannot_delete_vehiculo()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $vehiculo = $this->createTestVehiculo();

        $this->actingAs($operador);

        // Intentar eliminar el vehículo debe devolver 403
        $response = $this->delete(route('admin.vehiculos.destroy', $vehiculo));
        $response->assertStatus(403);
        
        // Verificar que el vehículo no fue eliminado
        $this->assertDatabaseHas('vehiculoshuv', ['id' => $vehiculo->id]);
    }

    /** @test */
    public function administrador_can_delete_vehiculo()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $vehiculo = $this->createTestVehiculo();

        $this->actingAs($admin);

        // El administrador puede eliminar el vehículo
        $response = $this->delete(route('admin.vehiculos.destroy', $vehiculo));
        $response->assertRedirect(route('admin.vehiculos.index'));
        
        // Verificar que el vehículo fue eliminado
        $this->assertDatabaseMissing('vehiculoshuv', ['id' => $vehiculo->id]);
    }

    /** @test */
    public function vehiculos_index_hides_delete_button_for_operador()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $vehiculo = $this->createTestVehiculo();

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
    public function vehiculos_index_shows_delete_button_for_administrador()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $vehiculo = $this->createTestVehiculo();

        $this->actingAs($admin);

        $response = $this->get(route('admin.vehiculos.index'));
        $response->assertStatus(200);
        
        // Verificar que todos los botones están presentes para administradores
        $response->assertSee('fas fa-eye'); // Icono de ver
        $response->assertSee('fas fa-edit'); // Icono de editar
        $response->assertSee('fas fa-trash'); // Icono de eliminar
    }
}
