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
            $table->string('tipo_vehiculo', 50)->nullable()->after('estado');
            $table->date('RTM_Vence')->nullable()->after('tipo_vehiculo');
            $table->date('SOAT_Vence')->nullable()->after('RTM_Vence');
            $table->string('serv_centro_costo', 50)->nullable()->after('SOAT_Vence');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('vehiculoshuv', function (Blueprint $table) {
            $table->dropColumn('tipo_vehiculo');
            $table->dropColumn('RTM_Vence');
            $table->dropColumn('SOAT_Vence');
            $table->dropColumn('serv_centro_costo');
        });
    }
};
