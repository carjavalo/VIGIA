<?php

namespace Tests\Feature;

use Tests\TestCase;
use App\Models\User;
use App\Models\Role;
use App\Models\Vehiculo;
use App\Models\EventoVehicular;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Auth;

class EventoVehicularControllerTest extends TestCase
{
    use RefreshDatabase;

    protected $adminUser;
    protected $proveedorUser;
    protected $vehiculo;

    protected function setUp(): void
    {
        parent::setUp();
        
        // Crear roles
        $adminRole = Role::create(['nombre' => 'Administrador']);
        $proveedorRole = Role::create(['nombre' => 'Proveedor']);
        
        // Crear usuarios
        $this->adminUser = User::factory()->create([
            'email' => 'admin@test.com',
            'password' => bcrypt('password'),
            'role_id' => $adminRole->id,
        ]);
        
        $this->proveedorUser = User::factory()->create([
            'email' => 'proveedor@test.com',
            'password' => bcrypt('password'),
            'role_id' => $proveedorRole->id,
        ]);
        
        // Crear vehículo de prueba
        $this->vehiculo = Vehiculo::create([
            'placa' => 'ABC123',
            'marca' => 'Toyota',
            'modelo' => '2020',
            'estado' => 'Activo',
            'combustible' => 'Gasolina',
            'tipo_vehiculo' => 'Automóvil',
        ]);
    }

    /** @test */
    public function admin_can_access_eventos_vehiculares_index()
    {
        $this->actingAs($this->adminUser);
        
        $response = $this->get(route('eventos-vehiculares.index'));
        
        $response->assertStatus(200);
        $response->assertSee('Eventos Vehiculares');
    }

    /** @test */
    public function proveedor_cannot_access_eventos_vehiculares_index()
    {
        $this->actingAs($this->proveedorUser);
        
        $response = $this->get(route('eventos-vehiculares.index'));
        
        // Debe redirigir a documentos con mensaje de advertencia
        $response->assertRedirect(route('admin.documentos.index'));
        $response->assertSessionHas('warning', 'Solo tiene acceso al módulo de documentos.');
    }

    /** @test */
    public function admin_can_access_create_form()
    {
        $this->actingAs($this->adminUser);
        
        $response = $this->get(route('eventos-vehiculares.create'));
        
        $response->assertStatus(200);
        $response->assertSee('Nuevo Evento Vehicular');
    }

    /** @test */
    public function proveedor_cannot_access_create_form()
    {
        $this->actingAs($this->proveedorUser);
        
        $response = $this->get(route('eventos-vehiculares.create'));
        
        $response->assertRedirect(route('admin.documentos.index'));
    }

    /** @test */
    public function admin_can_create_evento_vehicular()
    {
        $this->actingAs($this->adminUser);
        
        $data = [
            'placa_vehiculo' => $this->vehiculo->placa,
            'fechahora_procedimiento' => now()->format('Y-m-d\TH:i'),
            'observacion' => 'Mantenimiento preventivo realizado',
        ];
        
        $response = $this->post(route('eventos-vehiculares.store'), $data);
        
        $response->assertRedirect(route('eventos-vehiculares.index'));
        $response->assertSessionHas('success', 'Evento vehicular registrado correctamente.');
        
        $this->assertDatabaseHas('procedimientos_v', [
            'placa_vehiculo' => $this->vehiculo->placa,
            'observacion' => 'Mantenimiento preventivo realizado',
        ]);
    }

    /** @test */
    public function proveedor_cannot_create_evento_vehicular()
    {
        $this->actingAs($this->proveedorUser);
        
        $data = [
            'placa_vehiculo' => $this->vehiculo->placa,
            'fechahora_procedimiento' => now()->format('Y-m-d\TH:i'),
            'observacion' => 'Intento de crear evento',
        ];
        
        $response = $this->post(route('eventos-vehiculares.store'), $data);
        
        $response->assertRedirect(route('admin.documentos.index'));
        
        $this->assertDatabaseMissing('procedimientos_v', [
            'observacion' => 'Intento de crear evento',
        ]);
    }

    /** @test */
    public function vehiculos_search_api_works_for_admin()
    {
        $this->actingAs($this->adminUser);
        
        $response = $this->get(route('vehiculos.search', ['q' => 'ABC']));
        
        $response->assertStatus(200);
        $response->assertJsonStructure([
            'results' => [
                '*' => ['id', 'text']
            ]
        ]);
        
        $data = $response->json();
        $this->assertCount(1, $data['results']);
        $this->assertEquals($this->vehiculo->placa, $data['results'][0]['id']);
    }

    /** @test */
    public function vehiculos_search_api_blocked_for_proveedor()
    {
        $this->actingAs($this->proveedorUser);
        
        $response = $this->get(route('vehiculos.search', ['q' => 'ABC']));
        
        $response->assertRedirect(route('admin.documentos.index'));
    }

    /** @test */
    public function unauthenticated_user_cannot_access_eventos_vehiculares()
    {
        $response = $this->get(route('eventos-vehiculares.index'));
        
        $response->assertRedirect(route('login'));
    }

    /** @test */
    public function validation_works_for_evento_creation()
    {
        $this->actingAs($this->adminUser);
        
        // Test con datos inválidos
        $response = $this->post(route('eventos-vehiculares.store'), [
            'placa_vehiculo' => '', // Requerido
            'fechahora_procedimiento' => '', // Requerido
            'observacion' => str_repeat('a', 300), // Muy largo
        ]);
        
        $response->assertSessionHasErrors(['placa_vehiculo', 'fechahora_procedimiento', 'observacion']);
    }

    /** @test */
    public function future_date_validation_works()
    {
        $this->actingAs($this->adminUser);
        
        $futureDate = now()->addDay()->format('Y-m-d\TH:i');
        
        $response = $this->post(route('eventos-vehiculares.store'), [
            'placa_vehiculo' => $this->vehiculo->placa,
            'fechahora_procedimiento' => $futureDate,
            'observacion' => 'Test con fecha futura',
        ]);
        
        $response->assertSessionHasErrors(['fechahora_procedimiento']);
    }
}
