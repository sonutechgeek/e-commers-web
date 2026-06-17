<?php

namespace Database\Factories;

use App\Models\Order;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class OrderFactory extends Factory
{
    public function definition(): array
    {
        $subtotal = fake()->randomFloat(2, 50, 2000);
        $discount = fake()->optional(0.3)->randomFloat(2, 5, $subtotal * 0.3) ?? 0;
        $shipping = fake()->randomElement([0, 50, 100, 150]);
        $total    = $subtotal - $discount + $shipping;

        return [
            'order_number'     => 'ORD-' . strtoupper(Str::random(10)),
            'user_id'          => User::inRandomOrder()->first()?->id ?? User::factory(),
            'status'           => fake()->randomElement(array_keys(Order::getStatuses())),
            'subtotal'         => $subtotal,
            'discount_amount'  => $discount,
            'shipping_amount'  => $shipping,
            'total_amount'     => $total,
            'shipping_address' => [
                'name'    => fake()->name(),
                'address' => fake()->streetAddress(),
                'city'    => fake()->city(),
                'state'   => fake()->state(),
                'country' => fake()->country(),
                'zip'     => fake()->postcode(),
                'phone'   => fake()->phoneNumber(),
            ],
            'payment_method' => fake()->randomElement(['cod', 'card', 'upi']),
            'payment_status' => fake()->randomElement(['pending', 'paid', 'failed']),
            'notes'          => fake()->optional()->sentence(),
        ];
    }
}
