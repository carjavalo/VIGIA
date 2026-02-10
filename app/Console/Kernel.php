<?php

namespace App\Console;

use Illuminate\Console\Scheduling\Schedule;
use Illuminate\Foundation\Console\Kernel as ConsoleKernel;

class Kernel extends ConsoleKernel
{
    /**
     * Los comandos Artisan proporcionados por la aplicación.
     *
     * @var array
     */
    protected $commands = [
        \App\Console\Commands\SetDatabaseTimezone::class,
        \App\Console\Commands\SendProcedureReminders::class,
        \App\Console\Commands\SendRtmReminders::class,
        \App\Console\Commands\SendSoatReminders::class,
    ];

    /**
     * Definir la programación de comandos de la aplicación.
     */
    protected function schedule(Schedule $schedule): void
    {
        // $schedule->command('inspire')->hourly();

        // Configurar la zona horaria de la base de datos diariamente
        $schedule->command('db:set-timezone')->daily();

        // Enviar recordatorios de procedimientos cada 4 horas
        // Horarios: 00:00, 04:00, 08:00, 12:00, 16:00, 20:00 (hora de Colombia)
        $schedule->command('procedure:send-reminders')
            ->cron('0 */4 * * *') // Cada 4 horas
            ->timezone('America/Bogota')
            ->withoutOverlapping(30) // Evitar solapamiento, timeout de 30 minutos
            ->runInBackground()
            ->appendOutputTo(storage_path('logs/procedure-reminders.log'));

        // Enviar recordatorios de RTM diariamente a las 8:00 AM (hora de Colombia)
        $schedule->command('rtm:send-reminders')
            ->dailyAt('08:00')
            ->timezone('America/Bogota')
            ->withoutOverlapping(60) // Evitar solapamiento, timeout de 60 minutos
            ->runInBackground()
            ->appendOutputTo(storage_path('logs/rtm-reminders.log'));

        // Enviar recordatorios de SOAT diariamente a las 9:00 AM (hora de Colombia)
        $schedule->command('soat:send-reminders')
            ->dailyAt('09:00')
            ->timezone('America/Bogota')
            ->withoutOverlapping(60) // Evitar solapamiento, timeout de 60 minutos
            ->runInBackground()
            ->appendOutputTo(storage_path('logs/soat-reminders.log'));
    }

    /**
     * Registrar los comandos para la aplicación.
     */
    protected function commands(): void
    {
        $this->load(__DIR__.'/Commands');

        require base_path('routes/console.php');
    }
} 