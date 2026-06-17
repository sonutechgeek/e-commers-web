<?php

namespace Database\Factories;

use App\Models\Product;
use App\Models\Review;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;

class ReviewFactory extends Factory
{
    public function definition(): array
    {
        return [
            'user_id'     => User::inRandomOrder()->first()?->id ?? User::factory(),
            'product_id'  => Product::active()->inRandomOrder()->first()?->id ?? Product::factory(),
            'rating'      => fake()->numberBetween(1, 5),
            'title'       => fake()->sentence(fake()->numberBetween(3, 8)),
            'body'        => fake()->paragraph(fake()->numberBetween(2, 5)),
            'is_approved' => fake()->boolean(75),
        ];
    }
}
