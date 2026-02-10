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
        Schema::table('deta_factura', function (Blueprint $table) {
            // Verificar si la columna no existe antes de agregarla
            if (!Schema::hasColumn('deta_factura', 'subtotal')) {
                $table->decimal('subtotal', 10, 3)->after('valor_unit')->default(0);
            }
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('deta_factura', function (Blueprint $table) {
            if (Schema::hasColumn('deta_factura', 'subtotal')) {
                $table->dropColumn('subtotal');
            }
        });
    }
};
