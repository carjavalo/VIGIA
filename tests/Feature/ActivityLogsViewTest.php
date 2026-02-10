<?php

namespace Tests\Feature;

use Tests\TestCase;
use App\Models\User;
use App\Models\Role;
use App\Models\ActivityLog;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Auth;
use Illuminate\Pagination\LengthAwarePaginator;

class ActivityLogsViewTest extends TestCase
{
    use RefreshDatabase;

    protected $admin;

    protected function setUp(): void
    {
        parent::setUp();

        // Crear roles necesarios
        $adminRole = Role::create(['nombre' => 'Administrador']);

        // Crear usuario administrador
        $this->admin = User::factory()->create([
            'email' => 'admin@test.com',
            'password' => bcrypt('password'),
            'role_id' => $adminRole->id,
        ]);
    }

    private function createEmptyPaginator()
    {
        return new LengthAwarePaginator(
            collect([]), // items
            0, // total
            15, // perPage
            1, // currentPage
            ['path' => request()->url()]
        );
    }

    /** @test */
    public function activity_logs_index_page_loads_without_syntax_errors()
    {
        // Crear algunos logs de actividad de prueba
        ActivityLog::create([
            'user_id' => $this->admin->id,
            'role_name' => 'Administrador',
            'action_type' => 'view',
            'entity_type' => 'test',
            'entity_id' => 1,
            'details' => 'Test activity',
            'ip_address' => '127.0.0.1',
            'user_agent' => 'Test Agent',
            'session_id' => 'test_session',
            'action_time' => now(),
            'status' => 'success',
        ]);

        // Autenticar como administrador
        $this->actingAs($this->admin);

        // Acceder a la página de activity logs
        $response = $this->get(route('admin.activity-logs.index'));

        // Verificar que la página se carga sin errores
        $response->assertStatus(200);
        
        // Verificar que contiene elementos esperados
        $response->assertSee('Registro de Actividades Completo');
        $response->assertSee('Total Actividades');
        $response->assertSee('activity-logs-table');
    }

    /** @test */
    public function activity_logs_view_compiles_without_blade_errors()
    {
        // Autenticar como administrador
        $this->actingAs($this->admin);

        // Intentar renderizar la vista directamente
        $view = view('admin.activity-logs.index', [
            'activities' => $this->createEmptyPaginator(),
            'users' => collect([$this->admin]),
            'actionTypes' => ['view', 'create', 'update'],
            'modules' => ['test'],
            'ipAddresses' => ['127.0.0.1'],
            'stats' => [
                'total_activities' => 0,
                'today_activities' => 0,
                'suspicious_activities' => 0,
                'active_sessions' => 1,
            ]
        ]);

        // Verificar que la vista se renderiza sin errores
        $html = $view->render();

        // Verificar que contiene elementos básicos esperados
        $this->assertStringContainsString('Registro de Actividades Completo', $html);
        $this->assertStringContainsString('activity-logs-table', $html);
        $this->assertStringNotContainsString('@endpush', $html, 'Should not contain unprocessed Blade directives');
    }

    /** @test */
    public function activity_logs_view_handles_empty_data_gracefully()
    {
        // Autenticar como administrador
        $this->actingAs($this->admin);

        // Renderizar vista con datos vacíos
        $view = view('admin.activity-logs.index', [
            'activities' => $this->createEmptyPaginator(),
            'users' => collect([]),
            'actionTypes' => [],
            'modules' => [],
            'ipAddresses' => [],
            'stats' => [
                'total_activities' => 0,
                'today_activities' => 0,
                'suspicious_activities' => 0,
                'active_sessions' => 0,
            ]
        ]);

        // Verificar que la vista se renderiza sin errores incluso con datos vacíos
        $html = $view->render();

        $this->assertStringContainsString('Registro de Actividades Completo', $html);
        $this->assertStringContainsString('activity-logs-table', $html);
    }
}
