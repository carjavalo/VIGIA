<?php

namespace Tests\Feature;

use Tests\TestCase;
use Illuminate\Foundation\Testing\RefreshDatabase;

class EventosVehicularesFormTest extends TestCase
{
    /** @test */
    public function test_eventos_vehiculares_routes_exist()
    {
        // Verificar que las rutas existen
        $routes = [
            'eventos-vehiculares.index',
            'eventos-vehiculares.create', 
            'eventos-vehiculares.store',
            'eventos-vehiculares.show',
            'eventos-vehiculares.edit',
            'eventos-vehiculares.update',
            'eventos-vehiculares.destroy'
        ];

        foreach ($routes as $routeName) {
            $this->assertTrue(
                \Illuminate\Support\Facades\Route::has($routeName),
                "La ruta {$routeName} no existe"
            );
        }
    }

    /** @test */
    public function test_update_route_accepts_put_method()
    {
        $router = app('router');
        $routes = $router->getRoutes();
        
        $updateRoute = null;
        foreach ($routes as $route) {
            if ($route->getName() === 'eventos-vehiculares.update') {
                $updateRoute = $route;
                break;
            }
        }

        $this->assertNotNull($updateRoute, 'La ruta eventos-vehiculares.update no existe');
        $this->assertContains('PUT', $updateRoute->methods(), 'La ruta update no acepta método PUT');
        $this->assertContains('PATCH', $updateRoute->methods(), 'La ruta update no acepta método PATCH');
    }

    /** @test */
    public function test_route_parameter_names_are_correct()
    {
        $router = app('router');
        $routes = $router->getRoutes();
        
        $routesWithParams = [
            'eventos-vehiculares.show',
            'eventos-vehiculares.edit',
            'eventos-vehiculares.update',
            'eventos-vehiculares.destroy'
        ];

        foreach ($routesWithParams as $routeName) {
            $route = null;
            foreach ($routes as $r) {
                if ($r->getName() === $routeName) {
                    $route = $r;
                    break;
                }
            }
            
            $this->assertNotNull($route, "La ruta {$routeName} no existe");
            
            $parameterNames = $route->parameterNames();
            $this->assertContains('eventos_vehiculare', $parameterNames, 
                "La ruta {$routeName} no tiene el parámetro correcto");
        }
    }

    /** @test */
    public function test_url_generation_works_correctly()
    {
        // Probar generación de URLs con diferentes IDs
        $testIds = [1, 7, 123];
        
        foreach ($testIds as $id) {
            try {
                $showUrl = route('eventos-vehiculares.show', ['eventos_vehiculare' => $id]);
                $this->assertStringContainsString("eventos-vehiculares/{$id}", $showUrl);
                
                $editUrl = route('eventos-vehiculares.edit', ['eventos_vehiculare' => $id]);
                $this->assertStringContainsString("eventos-vehiculares/{$id}/edit", $editUrl);
                
                $updateUrl = route('eventos-vehiculares.update', ['eventos_vehiculare' => $id]);
                $this->assertStringContainsString("eventos-vehiculares/{$id}", $updateUrl);
                
                $destroyUrl = route('eventos-vehiculares.destroy', ['eventos_vehiculare' => $id]);
                $this->assertStringContainsString("eventos-vehiculares/{$id}", $destroyUrl);
                
            } catch (\Illuminate\Routing\Exceptions\UrlGenerationException $e) {
                $this->fail("UrlGenerationException para ID {$id}: " . $e->getMessage());
            }
        }
        
        $this->assertTrue(true, 'Todas las URLs se generaron correctamente');
    }
}
