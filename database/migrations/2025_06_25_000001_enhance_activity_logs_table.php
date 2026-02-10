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
        Schema::table('activity_logs', function (Blueprint $table) {
            // Add new fields for comprehensive tracking
            $table->string('role_name')->nullable()->after('user_id');
            $table->string('session_id')->nullable()->after('user_agent');
            $table->string('device_type')->nullable()->after('session_id');
            $table->string('browser')->nullable()->after('device_type');
            $table->string('platform')->nullable()->after('browser');
            $table->string('location')->nullable()->after('platform');
            $table->json('request_data')->nullable()->after('location');
            $table->string('status')->default('success')->after('request_data'); // success, failed, warning
            $table->integer('duration_ms')->nullable()->after('status');
            $table->string('module')->nullable()->after('duration_ms');
            $table->string('sub_action')->nullable()->after('module');
            $table->boolean('is_suspicious')->default(false)->after('sub_action');
            $table->text('risk_factors')->nullable()->after('is_suspicious');
            
            // Add indexes for better performance
            $table->index(['user_id', 'created_at']);
            $table->index(['action_type', 'created_at']);
            $table->index(['entity_type', 'created_at']);
            $table->index(['ip_address', 'created_at']);
            $table->index(['session_id', 'created_at']);
            $table->index(['is_suspicious']);
            $table->index(['status']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('activity_logs', function (Blueprint $table) {
            $table->dropIndex(['user_id', 'created_at']);
            $table->dropIndex(['action_type', 'created_at']);
            $table->dropIndex(['entity_type', 'created_at']);
            $table->dropIndex(['ip_address', 'created_at']);
            $table->dropIndex(['session_id', 'created_at']);
            $table->dropIndex(['is_suspicious']);
            $table->dropIndex(['status']);
            
            $table->dropColumn([
                'role_name',
                'session_id',
                'device_type',
                'browser',
                'platform',
                'location',
                'request_data',
                'status',
                'duration_ms',
                'module',
                'sub_action',
                'is_suspicious',
                'risk_factors'
            ]);
        });
    }
};
