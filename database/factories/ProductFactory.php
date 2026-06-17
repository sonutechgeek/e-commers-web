<?php

namespace Database\Factories;

use App\Models\Category;
use App\Models\Product;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class ProductFactory extends Factory
{
    public function definition(): array
    {
        $name     = fake()->unique()->words(fake()->numberBetween(2, 4), true);
        $price    = fake()->randomFloat(2, 10, 2000);
        $onSale   = fake()->boolean(30); // 30% chance of sale

        return [
            'name'              => ucwords($name),
            'slug'              => Str::slug($name) . '-' . fake()->unique()->numberBetween(1, 9999),
            'description'       => fake()->paragraphs(3, true),
            'short_description' => fake()->sentence(15),
            'price'             => $price,
            'sale_price'        => $onSale ? round($price * fake()->randomFloat(2, 0.5, 0.9), 2) : null,
            'sku'               => 'SKU-' . strtoupper(Str::random(8)),
            'stock_quantity'    => fake()->numberBetween(0, 200),
            'category_id'       => Category::inRandomOrder()->first()?->id ?? Category::factory(),
            'user_id'           => User::where('email', 'admin@admin.com')->first()?->id ?? User::factory(),
            'is_active'         => fake()->boolean(85),
            'is_featured'       => fake()->boolean(20),
        ];
    }

    public function featured(): static
    {
        return $this->state(fn () => ['is_featured' => true, 'is_active' => true]);
    }

    public function outOfStock(): static
    {
        return $this->state(fn () => ['stock_quantity' => 0]);
    }
}
