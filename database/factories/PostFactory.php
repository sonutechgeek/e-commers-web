<?php

namespace Database\Factories;

use App\Models\Post;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class PostFactory extends Factory
{
    public function definition(): array
    {
        $title     = fake()->sentence(fake()->numberBetween(5, 10));
        $content   = implode("\n\n", fake()->paragraphs(fake()->numberBetween(4, 8)));
        $published = fake()->boolean(70);

        return [
            'user_id'      => User::inRandomOrder()->first()?->id ?? User::factory(),
            'title'        => $title,
            'slug'         => Str::slug($title) . '-' . fake()->unique()->numberBetween(1, 9999),
            'content'      => $content,
            'excerpt'      => Str::limit(strip_tags($content), 200),
            'status'       => $published ? Post::STATUS_PUBLISHED : fake()->randomElement([Post::STATUS_DRAFT, Post::STATUS_ARCHIVED]),
            'published_at' => $published ? fake()->dateTimeBetween('-1 year', 'now') : null,
            'views_count'  => fake()->numberBetween(0, 5000),
        ];
    }

    public function published(): static
    {
        return $this->state(fn () => [
            'status'       => Post::STATUS_PUBLISHED,
            'published_at' => fake()->dateTimeBetween('-6 months', 'now'),
        ]);
    }

    public function draft(): static
    {
        return $this->state(fn () => ['status' => Post::STATUS_DRAFT, 'published_at' => null]);
    }
}
