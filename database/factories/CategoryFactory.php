<?php

namespace Database\Factories;

use App\Models\Category;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class CategoryFactory extends Factory
{
    private static int $counter = 0;
    private static array $names = [
        'Electronics', 'Clothing', 'Books', 'Home & Garden', 'Sports',
        'Toys', 'Beauty', 'Automotive', 'Food', 'Health', 'Furniture',
        'Jewelry', 'Music', 'Office', 'Outdoors', 'Pet Supplies',
        'Garden', 'Software', 'Travel', 'Tools', 'Baby', 'Watches',
        'Shoes', 'Bags', 'Games',
    ];

    public function definition(): array
    {
        $base = self::$names[self::$counter % count(self::$names)];
        $name = $base . (self::$counter >= count(self::$names) ? ' ' . ceil(self::$counter / count(self::$names)) : '');
        self::$counter++;

        return [
            'name'        => $name,
            'slug'        => Str::slug($name) . '-' . Str::random(4),
            'description' => fake()->sentence(10),
            'is_active'   => true,
            'sort_order'  => fake()->numberBetween(1, 20),
            'parent_id'   => null,
        ];
    }
}
