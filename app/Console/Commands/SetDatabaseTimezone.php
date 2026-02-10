<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

class SetDatabaseTimezone extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'db:set-timezone';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Establece la zona horaria de Colombia (America/Bogota) en la base de datos MySQL';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $timezone = config('app.timezone');
        
        // Convertir el formato de timezone de PHP a MySQL
        $offset = date('P');
        
        $this->info("Configurando zona horaria de la base de datos a {$timezone} ({$offset})...");
        
        // Configurar la zona horaria para la sesión actual
        DB::statement("SET time_zone = '{$offset}'");
        
        // Comprobar si se aplicó correctamente
        $result = DB::select("SELECT @@session.time_zone AS timezone");
        $dbTimezone = $result[0]->timezone;
        
        $this->info("Zona horaria de la base de datos configurada a: {$dbTimezone}");
        $this->info("Hora actual de la base de datos: " . DB::select("SELECT NOW() as now")[0]->now);
        
        return Command::SUCCESS;
    }
} 