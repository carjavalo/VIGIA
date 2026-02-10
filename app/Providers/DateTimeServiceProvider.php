<?php

namespace App\Providers;

use Carbon\Carbon;
use Illuminate\Support\ServiceProvider;

class DateTimeServiceProvider extends ServiceProvider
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
        // Configurar el idioma de Carbon en español
        Carbon::setLocale('es');
        
        // Configurar el formato de fecha en español para Colombia
        setlocale(LC_TIME, 'es_CO.UTF-8');
    }
} 