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
        Schema::create('encabezado_factura', function (Blueprint $table) {
            $table->id();
            $table->string('codigo_factura')->unique()->nullable(false);
            $table->string('proveedor_name')->nullable(false);
            $table->date('fecha')->nullable(false);
            $table->string('proveedor_tel')->nullable(false);
            $table->string('recibio_cliente')->nullable(false);
            $table->decimal('total_pagar', 10, 2)->nullable(false);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('encabezado_factura');
    }
}; 