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
        Schema::create('soat_email_logs', function (Blueprint $table) {
            $table->id();

            // Referencia al vehículo
            $table->string('placa_vehiculo', 255);
            $table->foreign('placa_vehiculo')->references('placa')->on('vehiculoshuv')->onDelete('cascade');

            // Referencia al usuario que recibió el email
            $table->foreignId('user_id')->constrained('users')->onDelete('cascade');

            // Información del email
            $table->date('soat_vence'); // Fecha de vencimiento del SOAT
            $table->date('fecha_envio'); // Fecha en que se envió el email
            $table->integer('dias_antes_vencimiento'); // Cuántos días antes del vencimiento se envió
            $table->string('estado_envio', 50)->default('enviado'); // enviado, fallido, pendiente
            $table->text('mensaje_error')->nullable(); // En caso de error

            // Índices para optimizar consultas
            $table->index(['placa_vehiculo', 'fecha_envio']);
            $table->index(['user_id', 'fecha_envio']);
            $table->index(['soat_vence', 'dias_antes_vencimiento']);

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('soat_email_logs');
    }
};
