<?php

namespace Database\Factories;

use App\Models\Coupon;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class CouponFactory extends Factory
{
    public function definition(): array
    {
        $type = fake()->randomElement(['percentage', 'fixed']);

        return [
            'code'             => strtoupper(Str::random(8)),
            'type'             => $type,
            'value'            => $type === 'percentage'
                                    ? fake()->numberBetween(5, 50)
                                    : fake()->numberBetween(10, 500),
            'min_order_amount' => fake()->randomElement([0, 50, 100, 200]),
            'max_uses'         => fake()->optional(0.7)->numberBetween(10, 500),
            'used_count'       => 0,
            'starts_at'        => now()->subDays(fake()->numberBetween(0, 30)),
            'expires_at'       => now()->addDays(fake()->numberBetween(7, 90)),
            'is_active'        => fake()->boolean(80),
        ];
    }
}
