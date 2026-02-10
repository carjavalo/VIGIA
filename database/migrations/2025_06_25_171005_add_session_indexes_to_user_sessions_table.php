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
        Schema::table('user_sessions', function (Blueprint $table) {
            // Agregar índice compuesto para mejorar consultas de sesiones activas por usuario
            $table->index(['user_id', 'is_active', 'last_activity'], 'idx_user_active_sessions');

            // Agregar índice para consultas por IP y fecha de login (detección de sesiones sospechosas)
            $table->index(['ip_address', 'login_at'], 'idx_ip_login_time');

            // Agregar índice para limpieza de sesiones por fecha de creación
            $table->index(['created_at', 'is_active'], 'idx_cleanup_sessions');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('user_sessions', function (Blueprint $table) {
            $table->dropIndex('idx_user_active_sessions');
            $table->dropIndex('idx_ip_login_time');
            $table->dropIndex('idx_cleanup_sessions');
        });
    }
};
