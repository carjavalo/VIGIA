<?php

namespace Tests\Feature;

use Tests\TestCase;

class EventosVehicularesRoutesTest extends TestCase
{
    /** @test */
    public function test_eventos_vehiculares_routes_are_properly_defined()
    {
        // Verificar que las rutas estén definidas correctamente
        $routes = [
            'eventos-vehiculares.index',
            'eventos-vehiculares.create',
            'eventos-vehiculares.store',
            'eventos-vehiculares.show',
            'eventos-vehiculares.edit',
            'eventos-vehiculares.update',
            'eventos-vehiculares.destroy',
        ];

        foreach ($routes as $routeName) {
            try {
                if (in_array($routeName, ['eventos-vehiculares.show', 'eventos-vehiculares.edit', 'eventos-vehiculares.update', 'eventos-vehiculares.destroy'])) {
                    $route = route($routeName, ['eventos_vehiculare' => 1]);
                } else {
                    $route = route($routeName);
                }
                $this->assertNotNull($route, "La ruta {$routeName} no está definida");
            } catch (\Exception $e) {
                $this->fail("Error al generar la ruta {$routeName}: " . $e->getMessage());
            }
        }

        $this->assertTrue(true, 'Todas las rutas están correctamente definidas');
    }

    /** @test */
    public function test_put_method_is_supported_for_update_route()
    {
        // Verificar que la ruta de actualización soporte el método PUT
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
        $this->assertContains('PUT', $updateRoute->methods(), 'La ruta eventos-vehiculares.update no acepta el método PUT');
        $this->assertContains('PATCH', $updateRoute->methods(), 'La ruta eventos-vehiculares.update no acepta el método PATCH');
    }

    /** @test */
    public function test_route_parameter_name_is_correct()
    {
        // Verificar que el nombre del parámetro sea correcto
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

            // Verificar que el parámetro se llame 'eventos_vehiculare'
            $parameterNames = $route->parameterNames();
            $this->assertContains('eventos_vehiculare', $parameterNames,
                "La ruta {$routeName} no tiene el parámetro 'eventos_vehiculare'");
        }
    }

    /** @test */
    public function test_url_generation_with_id_parameter()
    {
        // Verificar que se pueden generar URLs con ID
        try {
            $testId = 123;

            $showUrl = route('eventos-vehiculares.show', ['eventos_vehiculare' => $testId]);
            $this->assertStringContainsString('eventos-vehiculares/123', $showUrl);

            $editUrl = route('eventos-vehiculares.edit', ['eventos_vehiculare' => $testId]);
            $this->assertStringContainsString('eventos-vehiculares/123/edit', $editUrl);

            $updateUrl = route('eventos-vehiculares.update', ['eventos_vehiculare' => $testId]);
            $this->assertStringContainsString('eventos-vehiculares/123', $updateUrl);

            $destroyUrl = route('eventos-vehiculares.destroy', ['eventos_vehiculare' => $testId]);
            $this->assertStringContainsString('eventos-vehiculares/123', $destroyUrl);

            $this->assertTrue(true, 'Todas las URLs se generaron correctamente con parámetros de ID');
        } catch (\Exception $e) {
            $this->fail('Error al generar URLs con parámetros de ID: ' . $e->getMessage());
        }
    }

    /** @test */
    public function test_url_generation_prevents_missing_parameter_error()
    {
        // Verificar que el formato de parámetros previene el error UrlGenerationException
        try {
            // Simular diferentes IDs
            $testIds = [1, 123, 999];

            foreach ($testIds as $id) {
                // Estas llamadas no deberían lanzar UrlGenerationException
                $showUrl = route('eventos-vehiculares.show', ['eventos_vehiculare' => $id]);
                $this->assertNotEmpty($showUrl, "Show URL vacía para ID {$id}");

                $editUrl = route('eventos-vehiculares.edit', ['eventos_vehiculare' => $id]);
                $this->assertNotEmpty($editUrl, "Edit URL vacía para ID {$id}");

                $updateUrl = route('eventos-vehiculares.update', ['eventos_vehiculare' => $id]);
                $this->assertNotEmpty($updateUrl, "Update URL vacía para ID {$id}");

                $destroyUrl = route('eventos-vehiculares.destroy', ['eventos_vehiculare' => $id]);
                $this->assertNotEmpty($destroyUrl, "Destroy URL vacía para ID {$id}");
            }

            $this->assertTrue(true, 'Todas las URLs se generaron sin errores de parámetros faltantes');
        } catch (\Illuminate\Routing\Exceptions\UrlGenerationException $e) {
            $this->fail('UrlGenerationException lanzada: ' . $e->getMessage());
        } catch (\Exception $e) {
            $this->fail('Error inesperado: ' . $e->getMessage());
        }
    }
}
