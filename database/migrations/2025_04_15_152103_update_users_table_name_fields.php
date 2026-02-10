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
        Schema::table('users', function (Blueprint $table) {
            $table->string('nombre')->nullable()->after('name');
            $table->string('apellido1')->nullable()->after('nombre');
            $table->string('apellido2')->nullable()->after('apellido1');
        });

        // Copiar datos existentes - asumimos que solo hay un nombre completo
        DB::table('users')->get()->each(function ($user) {
            $nameParts = explode(' ', $user->name);
            $nombre = $nameParts[0] ?? '';
            $apellido1 = $nameParts[1] ?? '';
            $apellido2 = '';
            
            // Si hay más de 2 partes, asumimos que el resto son parte del segundo apellido
            if (count($nameParts) > 2) {
                $apellido2 = implode(' ', array_slice($nameParts, 2));
            }
            
            DB::table('users')
                ->where('id', $user->id)
                ->update([
                    'nombre' => $nombre,
                    'apellido1' => $apellido1,
                    'apellido2' => $apellido2,
                ]);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn('nombre');
            $table->dropColumn('apellido1');
            $table->dropColumn('apellido2');
        });
    }
};
