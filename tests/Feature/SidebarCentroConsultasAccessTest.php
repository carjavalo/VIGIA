<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class SidebarCentroConsultasAccessTest extends TestCase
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
    public function administrador_can_see_centro_consultas_menu()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $this->actingAs($admin);

        // Acceder a cualquier página que incluya el sidebar
        $response = $this->get(route('dashboard'));
        $response->assertStatus(200);
        
        // Verificar que el menú "Centro de Consultas" está presente
        $response->assertSee('Centro de Consultas');
        
        // Verificar que los sub-menús están presentes
        $response->assertSee('Consultas');
        $response->assertSee('Consultas por Insumo');
        $response->assertSee('Vista Detallada');
    }

    /** @test */
    public function operador_can_see_centro_consultas_menu()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Acceder a cualquier página que incluya el sidebar
        $response = $this->get(route('dashboard'));
        $response->assertStatus(200);
        
        // Verificar que el menú "Centro de Consultas" está presente
        $response->assertSee('Centro de Consultas');
        
        // Verificar que los sub-menús están presentes
        $response->assertSee('Consultas');
        $response->assertSee('Consultas por Insumo');
        $response->assertSee('Vista Detallada');
    }

    /** @test */
    public function proveedor_cannot_see_centro_consultas_menu()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        // Acceder a la página de documentos (donde son redirigidos los proveedores)
        $response = $this->get(route('admin.documentos.index'));
        $response->assertStatus(200);

        // Verificar que el menú "Centro de Consultas" NO está presente
        $response->assertDontSee('Centro de Consultas');

        // Verificar que los sub-menús NO están presentes
        $response->assertDontSee('Consultas');
        $response->assertDontSee('Consultas por Insumo');
        $response->assertDontSee('Vista Detallada');
    }

    /** @test */
    public function operador_can_access_consultas_routes()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Verificar que puede acceder a las rutas de consultas
        $response = $this->get(route('admin.consultas.index'));
        $response->assertStatus(200);

        $response = $this->get(route('admin.consultas.dashboard'));
        $response->assertStatus(200);

        $response = $this->get(route('admin.vista-detallada.index'));
        $response->assertStatus(200);
    }

    /** @test */
    public function administrador_can_access_consultas_routes()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);

        $this->actingAs($admin);

        // Verificar que puede acceder a las rutas de consultas
        $response = $this->get(route('admin.consultas.index'));
        $response->assertStatus(200);

        $response = $this->get(route('admin.consultas.dashboard'));
        $response->assertStatus(200);

        $response = $this->get(route('admin.vista-detallada.index'));
        $response->assertStatus(200);
    }

    /** @test */
    public function proveedor_cannot_access_consultas_routes()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        // Verificar que NO puede acceder a las rutas de consultas (debe ser redirigido)
        $response = $this->get(route('admin.consultas.index'));
        $response->assertStatus(302); // Redirección por middleware

        $response = $this->get(route('admin.consultas.dashboard'));
        $response->assertStatus(302); // Redirección por middleware

        $response = $this->get(route('admin.vista-detallada.index'));
        $response->assertStatus(302); // Redirección por middleware
    }

    /** @test */
    public function sidebar_shows_correct_menu_structure_for_operador()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        $response = $this->get(route('dashboard'));
        $response->assertStatus(200);
        
        // Verificar que el operador ve el menú Centro de Consultas
        $response->assertSee('Centro de Consultas');
        
        // Verificar que también ve otros menús permitidos
        $response->assertSee('Tablero'); // Dashboard
        $response->assertSee('Configuración'); // Si está permitido
        
        // Verificar que NO ve menús específicos de administrador (si los hay)
        // Esto dependerá de la estructura específica del sidebar
    }

    /** @test */
    public function sidebar_shows_correct_menu_structure_for_proveedor()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        $response = $this->get(route('admin.documentos.index'));
        $response->assertStatus(200);

        // Verificar que el proveedor NO ve el menú Centro de Consultas
        $response->assertDontSee('Centro de Consultas');

        // Verificar que ve el menú de documentos (que es su acceso principal)
        $response->assertSee('Gestión de Documentos');
    }

    /** @test */
    public function sidebar_menu_links_are_functional_for_operador()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);

        $this->actingAs($operador);

        // Verificar que los enlaces del menú funcionan correctamente
        $response = $this->get(route('admin.consultas.index'));
        $response->assertStatus(200);
        
        // Verificar que la página contiene el contenido esperado
        $response->assertSee('Consultas'); // Título o contenido de la página
    }
}
