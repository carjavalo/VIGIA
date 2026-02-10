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
        Schema::create('procedure_email_logs', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('procedure_id'); // ID del procedimiento
            $table->unsignedBigInteger('user_id'); // ID del usuario que recibió el email
            $table->string('email'); // Email del destinatario
            $table->enum('reminder_type', ['2_days_before', '1_day_before', 'same_day', '1_day_after']); // Tipo de recordatorio
            $table->timestamp('procedure_date'); // Fecha del procedimiento
            $table->timestamp('sent_at')->nullable(); // Fecha de envío del email
            $table->enum('status', ['sent', 'failed', 'queued'])->default('queued'); // Estado del envío
            $table->text('error_message')->nullable(); // Mensaje de error si falla
            $table->string('placa_vehiculo'); // Placa del vehículo para referencia
            $table->timestamps();

            // Índices para optimizar consultas
            $table->index(['procedure_id', 'user_id', 'reminder_type'], 'procedure_user_reminder_idx');
            $table->index('procedure_date');
            $table->index('sent_at');
            $table->index('status');

            // Evitar duplicados
            $table->unique(['procedure_id', 'user_id', 'reminder_type'], 'unique_procedure_user_reminder');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('procedure_email_logs');
    }
};
