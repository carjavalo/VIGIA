<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('rtm_email_logs', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('vehiculo_id'); // ID del vehículo
            $table->unsignedBigInteger('user_id'); // ID del usuario que recibió el email
            $table->string('email'); // Email del destinatario
            $table->enum('reminder_type', ['day_5', 'day_4', 'day_3', 'day_2', 'day_1']); // Tipo de recordatorio
            $table->date('rtm_expiration_date'); // Fecha de vencimiento del RTM
            $table->timestamp('sent_at')->nullable(); // Fecha de envío del email
            $table->enum('status', ['sent', 'failed', 'queued'])->default('queued'); // Estado del envío
            $table->text('error_message')->nullable(); // Mensaje de error si falla
            $table->string('placa_vehiculo'); // Placa del vehículo para referencia
            $table->timestamps();

            // Índices para optimizar consultas
            $table->index(['vehiculo_id', 'user_id', 'reminder_type'], 'vehiculo_user_reminder_idx');
            $table->index('rtm_expiration_date');
            $table->index('sent_at');
            $table->index('status');

            // Evitar duplicados
            $table->unique(['vehiculo_id', 'user_id', 'reminder_type'], 'unique_vehiculo_user_reminder');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('rtm_email_logs');
    }
};
