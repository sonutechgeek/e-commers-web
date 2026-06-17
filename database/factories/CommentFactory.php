<?php

namespace Database\Factories;

use App\Models\Comment;
use App\Models\Post;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;

class CommentFactory extends Factory
{
    public function definition(): array
    {
        return [
            'post_id'     => Post::published()->inRandomOrder()->first()?->id ?? Post::factory()->published(),
            'user_id'     => User::inRandomOrder()->first()?->id ?? User::factory(),
            'parent_id'   => null,
            'body'        => fake()->paragraph(fake()->numberBetween(1, 4)),
            'is_approved' => fake()->boolean(80),
        ];
    }
}
