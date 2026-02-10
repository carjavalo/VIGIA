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
        Schema::table('vehiculoshuv', function (Blueprint $table) {
            // Renombrar el campo anio a combustible y cambiar su tipo a string
            $table->renameColumn('anio', 'combustible');
            
            // Modificar el tipo de datos para combustible después de renombrarlo
            $table->string('combustible')->change();
            
            // No es necesario modificar el campo modelo ya que ya es de tipo string
            // Solo cambiará su propósito en la aplicación para almacenar el año
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('vehiculoshuv', function (Blueprint $table) {
            // Revertir los cambios
            $table->renameColumn('combustible', 'anio');
            $table->integer('anio')->change();
        });
    }
};
