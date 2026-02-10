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
        Schema::create('user_sessions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->onDelete('cascade');
            $table->string('session_id')->unique();
            $table->string('ip_address');
            $table->text('user_agent');
            $table->string('device_type')->nullable();
            $table->string('browser')->nullable();
            $table->string('platform')->nullable();
            $table->string('location')->nullable();
            $table->timestamp('login_at')->useCurrent();
            $table->timestamp('last_activity')->useCurrent();
            $table->timestamp('logout_at')->nullable();
            $table->integer('duration_seconds')->nullable();
            $table->boolean('is_active')->default(true);
            $table->boolean('forced_logout')->default(false);
            $table->string('logout_reason')->nullable(); // timeout, manual, forced, system
            $table->json('activity_summary')->nullable(); // Summary of actions performed
            $table->timestamps();
            
            // Indexes for performance
            $table->index(['user_id', 'is_active']);
            $table->index(['session_id']);
            $table->index(['ip_address', 'login_at']);
            $table->index(['last_activity']);
            $table->index(['is_active']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_sessions');
    }
};
