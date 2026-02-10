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
        Schema::create('deta_factura', function (Blueprint $table) {
            $table->id();
            $table->string('cod_factura');
            $table->foreign('cod_factura')->references('codigo_factura')->on('encabezado_factura')->onDelete('cascade');
            $table->string('cod_insumo');
            $table->foreign('cod_insumo')->references('codigo')->on('insumos');
            $table->string('placa_vehiculo');
            $table->foreign('placa_vehiculo')->references('placa')->on('vehiculoshuv');
            $table->integer('cantidad');
            $table->decimal('valor_unit', 10, 2);
            $table->decimal('total_parcial', 10, 2);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('deta_factura');
    }
};
