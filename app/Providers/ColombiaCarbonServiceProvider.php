<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Carbon\Carbon;

class ColombiaCarbonServiceProvider extends ServiceProvider
{
    /**
     * Register services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap services.
     */
    public function boot(): void
    {
        // Configurar Carbon para Colombia
        Carbon::setLocale(config('app.locale', 'es_CO'));

        // Configurar formatos de fecha colombianos
        Carbon::macro('toColombianDateFormat', function () {
            /** @var Carbon $this */
            return $this->format('d/m/Y');
        });

        Carbon::macro('toColombianDateTimeFormat', function () {
            /** @var Carbon $this */
            return $this->format('d/m/Y H:i');
        });

        Carbon::macro('toColombianTimeFormat', function () {
            /** @var Carbon $this */
            return $this->format('H:i');
        });

        // Configurar nombres de días y meses en español
        // Carbon maneja UTF-8 automáticamente en versiones modernas

        // Configurar zona horaria de la aplicación
        date_default_timezone_set(config('app.timezone', 'America/Bogota'));
    }
}
