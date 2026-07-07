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
        Schema::table('stores', function (Blueprint $table) {
            $table->string('shipping_method')->default('delivery')->after('fulfillment_type');
            $table->double('delivery_radius')->nullable()->after('shipping_method');
            $table->string('shipping_cost_type')->nullable()->after('delivery_radius');
            $table->decimal('fixed_delivery_charge', 10, 2)->nullable()->after('shipping_cost_type');
            $table->decimal('per_km_charge', 10, 2)->nullable()->after('fixed_delivery_charge');
            $table->decimal('minimum_order_amount', 10, 2)->nullable()->after('per_km_charge');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('stores', function (Blueprint $table) {
            $table->dropColumn([
                'shipping_method',
                'delivery_radius',
                'shipping_cost_type',
                'fixed_delivery_charge',
                'per_km_charge',
                'minimum_order_amount',
            ]);
        });
    }
};
