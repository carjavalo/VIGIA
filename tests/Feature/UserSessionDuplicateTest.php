<?php

namespace Tests\Feature;

use Tests\TestCase;
use App\Models\User;
use App\Models\UserSession;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Event;
use Illuminate\Auth\Events\Login;

class UserSessionDuplicateTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        
        // Crear un usuario de prueba
        $this->user = User::factory()->create([
            'email' => 'test@example.com',
            'password' => bcrypt('password'),
        ]);
    }

    /** @test */
    public function it_handles_duplicate_session_id_gracefully()
    {
        // Simular un session_id específico
        $sessionId = 'test_session_id_12345';
        
        // Crear primera sesión manualmente
        $firstSession = UserSession::create([
            'user_id' => $this->user->id,
            'session_id' => $sessionId,
            'ip_address' => '127.0.0.1',
            'user_agent' => 'Test Agent',
            'device_type' => 'desktop',
            'browser' => 'Test Browser',
            'platform' => 'Test Platform',
            'login_at' => now(),
            'last_activity' => now(),
            'is_active' => true,
        ]);

        $this->assertDatabaseHas('user_sessions', [
            'session_id' => $sessionId,
            'user_id' => $this->user->id,
            'is_active' => true,
        ]);

        // Intentar crear segunda sesión con el mismo session_id
        $secondSession = UserSession::createSession($this->user->id, $sessionId);

        // Verificar que no se creó una sesión duplicada
        $this->assertEquals($firstSession->id, $secondSession->id);
        
        // Verificar que solo hay una sesión activa con ese session_id
        $sessionsCount = UserSession::where('session_id', $sessionId)->count();
        $this->assertEquals(1, $sessionsCount);
    }

    /** @test */
    public function it_creates_new_session_when_existing_is_inactive()
    {
        $sessionId = 'test_session_id_inactive';
        
        // Crear sesión inactiva
        UserSession::create([
            'user_id' => $this->user->id,
            'session_id' => $sessionId,
            'ip_address' => '127.0.0.1',
            'user_agent' => 'Test Agent',
            'device_type' => 'desktop',
            'browser' => 'Test Browser',
            'platform' => 'Test Platform',
            'login_at' => now()->subHour(),
            'last_activity' => now()->subHour(),
            'logout_at' => now()->subMinutes(30),
            'is_active' => false,
        ]);

        // Intentar crear nueva sesión con el mismo session_id
        $newSession = UserSession::createSession($this->user->id, $sessionId);

        // Verificar que se creó una nueva sesión
        $this->assertTrue($newSession->is_active);
        
        // Verificar que solo hay una sesión con ese session_id (la inactiva fue eliminada)
        $sessionsCount = UserSession::where('session_id', $sessionId)->count();
        $this->assertEquals(1, $sessionsCount);
    }

    /** @test */
    public function it_cleans_up_inactive_sessions_before_creating_new_one()
    {
        // Crear varias sesiones inactivas para el usuario
        UserSession::create([
            'user_id' => $this->user->id,
            'session_id' => 'old_session_1',
            'ip_address' => '127.0.0.1',
            'user_agent' => 'Test Agent',
            'device_type' => 'desktop',
            'browser' => 'Test Browser',
            'platform' => 'Test Platform',
            'login_at' => now()->subHours(3),
            'last_activity' => now()->subHours(3),
            'is_active' => true,
        ]);

        UserSession::create([
            'user_id' => $this->user->id,
            'session_id' => 'old_session_2',
            'ip_address' => '127.0.0.1',
            'user_agent' => 'Test Agent',
            'device_type' => 'desktop',
            'browser' => 'Test Browser',
            'platform' => 'Test Platform',
            'login_at' => now()->subHours(4),
            'last_activity' => now()->subHours(4),
            'is_active' => true,
        ]);

        // Verificar que hay 2 sesiones antes de la limpieza
        $this->assertEquals(2, UserSession::where('user_id', $this->user->id)->count());

        // Crear nueva sesión (esto debería limpiar las inactivas)
        $newSession = UserSession::createSession($this->user->id, 'new_session_id');

        // Verificar que las sesiones inactivas fueron marcadas como inactivas
        $activeSessions = UserSession::where('user_id', $this->user->id)
            ->where('is_active', true)
            ->count();
        
        $this->assertEquals(1, $activeSessions); // Solo la nueva sesión debe estar activa
    }

    /** @test */
    public function it_handles_concurrent_login_attempts()
    {
        $sessionId = 'concurrent_session_test';
        
        // Simular múltiples intentos concurrentes de crear la misma sesión
        $sessions = [];
        
        for ($i = 0; $i < 3; $i++) {
            try {
                $sessions[] = UserSession::createSession($this->user->id, $sessionId);
            } catch (\Exception $e) {
                // Capturar cualquier excepción para verificar el manejo de errores
                $this->fail("No debería lanzar excepción en intento concurrente: " . $e->getMessage());
            }
        }

        // Verificar que solo hay una sesión con ese session_id
        $sessionsCount = UserSession::where('session_id', $sessionId)->count();
        $this->assertEquals(1, $sessionsCount);
        
        // Verificar que todas las respuestas apuntan a la misma sesión
        $firstSessionId = $sessions[0]->id;
        foreach ($sessions as $session) {
            $this->assertEquals($firstSessionId, $session->id);
        }
    }
}
