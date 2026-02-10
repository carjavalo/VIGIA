<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Ejecutar las migraciones.
     *
     * Crea la tabla 'procedimientosv' para almacenar procedimientos realizados a vehículos.
     * Esta tabla mantiene un registro histórico de todos los procedimientos con referencias
     * a los vehículos mediante la placa como clave foránea.
     */
    public function up(): void
    {
        // Crear la tabla primero sin restricciones de clave foránea
        Schema::create('procedimientosv', function (Blueprint $table) {
            // Campo ID: Clave primaria auto-incremental
            $table->id();

            // Campo placa_vehiculo: Clave foránea que referencia la placa del vehículo
            // Usamos VARCHAR(255) para coincidir exactamente con el campo 'placa' en vehiculoshuv
            $table->string('placa_vehiculo', 255);

            // Campo fechahora_procedimiento: Timestamp completo del procedimiento
            $table->dateTime('fechahora_procedimiento');

            // Campo observacion: Notas y observaciones del procedimiento
            $table->string('observacion', 256);

            // Timestamps automáticos de Laravel (created_at, updated_at)
            $table->timestamps();

            // Índices para optimizar consultas
            $table->index('placa_vehiculo', 'idx_procedimientosv_placa');
            $table->index('fechahora_procedimiento', 'idx_procedimientosv_fecha');
            $table->index(['placa_vehiculo', 'fechahora_procedimiento'], 'idx_procedimientosv_placa_fecha');
        });

        // Agregar la restricción de clave foránea después de crear la tabla
        Schema::table('procedimientosv', function (Blueprint $table) {
            $table->foreign('placa_vehiculo', 'fk_procedimientosv_vehiculo')
                  ->references('placa')
                  ->on('vehiculoshuv')
                  ->onUpdate('CASCADE')  // Si se actualiza la placa, actualizar aquí también
                  ->onDelete('RESTRICT'); // No permitir eliminar vehículo si tiene procedimientos
        });
    }

    /**
     * Revertir las migraciones.
     *
     * Elimina la tabla 'procedimientosv' y todas sus restricciones.
     */
    public function down(): void
    {
        Schema::dropIfExists('procedimientosv');
    }
};
