<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // Primero, actualizar los datos existentes para incluir hora (00:00:00)
        // Esto asegura que los datos existentes no se pierdan
        DB::statement("UPDATE encabezado_factura SET fecha = CONCAT(fecha, ' 00:00:00') WHERE fecha IS NOT NULL");
        
        // Ahora modificar la estructura de la columna
        Schema::table('encabezado_factura', function (Blueprint $table) {
            $table->datetime('fecha')->nullable(false)->change();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        // Para revertir, convertir datetime de vuelta a date
        // Esto extraerá solo la parte de fecha, perdiendo la información de hora
        Schema::table('encabezado_factura', function (Blueprint $table) {
            $table->date('fecha')->nullable(false)->change();
        });
    }
};
