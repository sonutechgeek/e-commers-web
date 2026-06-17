<?php

namespace Database\Factories;

use App\Models\Tag;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class TagFactory extends Factory
{
    private static array $tagNames = [
        'New Arrival', 'Best Seller', 'Limited Edition', 'Eco-Friendly',
        'Premium', 'Budget', 'Trending', 'Clearance', 'Handmade',
        'Organic', 'Imported', 'Laravel', 'PHP', 'Technology',
        'Lifestyle', 'Fashion', 'Wellness', 'Education', 'Travel', 'Finance',
    ];

    private static int $index = 0;

    public function definition(): array
    {
        $name = self::$tagNames[self::$index % count(self::$tagNames)] . ' ' . (self::$index + 1);
        self::$index++;

        return [
            'name'  => $name,
            'slug'  => Str::slug($name),
            'color' => fake()->hexColor(),
        ];
    }
}
