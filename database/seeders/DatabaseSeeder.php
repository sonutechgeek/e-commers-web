<?php

namespace Database\Seeders;

use App\Models\CartItem;
use App\Models\Category;
use App\Models\Comment;
use App\Models\Coupon;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Post;
use App\Models\Product;
use App\Models\Profile;
use App\Models\Review;
use App\Models\Tag;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;

/**
 * CONCEPT: Database Seeder - generates consistent fake data for development
 * CONCEPT: Roles & Permissions via Spatie
 * CONCEPT: Many-to-Many pivot attachment (tags)
 * CONCEPT: Transactions for data integrity
 */
class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Clear permission cache
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        // ─── Create Roles ─────────────────────────────────────────────────────
        $adminRole = Role::firstOrCreate(['name' => 'admin']);
        $userRole  = Role::firstOrCreate(['name' => 'user']);

        // ─── Create Permissions ───────────────────────────────────────────────
        $permissions = [
            'view products', 'create products', 'edit products', 'delete products',
            'view posts',    'create posts',    'edit posts',    'delete posts',
            'view orders',   'manage orders',
            'view users',    'manage users',
            'view coupons',  'manage coupons',
            'manage categories',
        ];

        foreach ($permissions as $perm) {
            Permission::firstOrCreate(['name' => $perm]);
        }

        // Assign all permissions to admin
        $adminRole->syncPermissions($permissions);
        // Assign limited permissions to user
        $userRole->syncPermissions(['view products', 'view posts', 'view orders']);

        // ─── Create Admin User ────────────────────────────────────────────────
        $admin = User::factory()->admin()->create([
            'name'     => 'Admin User',
            'email'    => 'admin@admin.com',
            'password' => bcrypt('password'),
        ]);
        $admin->assignRole('admin');
        Profile::create([
            'user_id' => $admin->id,
            'bio'     => 'System administrator with full access.',
            'city'    => 'Mumbai',
            'country' => 'India',
        ]);

        // ─── Create Regular Users ─────────────────────────────────────────────
        $users = User::factory(15)->create();
        foreach ($users as $user) {
            $user->assignRole('user');
            Profile::create([
                'user_id'       => $user->id,
                'bio'           => fake()->paragraph(),
                'address'       => fake()->streetAddress(),
                'city'          => fake()->city(),
                'country'       => fake()->country(),
                'date_of_birth' => fake()->dateTimeBetween('-50 years', '-18 years'),
                'social_links'  => [
                    'twitter'   => 'https://twitter.com/' . $user->name,
                    'instagram' => 'https://instagram.com/' . $user->name,
                ],
            ]);
        }

        // ─── Create Categories ────────────────────────────────────────────────
        $parentCategories = Category::factory(8)->create();

        // Create subcategories
        foreach ($parentCategories->take(4) as $parent) {
            Category::factory(3)->create(['parent_id' => $parent->id]);
        }

        // ─── Create Tags ──────────────────────────────────────────────────────
        $tags = Tag::factory(15)->create();

        // ─── Create Products ──────────────────────────────────────────────────
        $products = Product::factory(60)->create(['user_id' => $admin->id]);

        // Attach random tags (polymorphic many-to-many)
        foreach ($products as $product) {
            $randomTags = $tags->random(rand(1, 4));
            $product->tags()->attach($randomTags->pluck('id'));
        }

        // ─── Create Posts ─────────────────────────────────────────────────────
        $allUsers = User::all();
        $posts    = Post::factory(30)->recycle($allUsers)->published()->create();
        Post::factory(10)->recycle($allUsers)->draft()->create();

        // Attach tags to posts (same polymorphic pivot)
        foreach ($posts as $post) {
            $post->tags()->attach($tags->random(rand(1, 3))->pluck('id'));
        }

        // ─── Create Comments ──────────────────────────────────────────────────
        foreach ($posts->take(20) as $post) {
            $comments = Comment::factory(rand(2, 8))->create([
                'post_id' => $post->id,
                'user_id' => $allUsers->random()->id,
            ]);
            // Add some nested replies
            foreach ($comments->take(3) as $comment) {
                Comment::factory(rand(1, 3))->create([
                    'post_id'   => $post->id,
                    'user_id'   => $allUsers->random()->id,
                    'parent_id' => $comment->id,
                ]);
            }
        }

        // ─── Create Reviews ───────────────────────────────────────────────────
        $userCollection = $allUsers->skip(1); // skip admin
        foreach ($products->take(40) as $product) {
            $reviewers = $userCollection->random(rand(1, 5));
            foreach ($reviewers as $reviewer) {
                Review::create([
                    'user_id'     => $reviewer->id,
                    'product_id'  => $product->id,
                    'rating'      => rand(1, 5),
                    'title'       => fake()->sentence(5),
                    'body'        => fake()->paragraph(3),
                    'is_approved' => fake()->boolean(75),
                ]);
            }
        }

        // ─── Create Coupons ───────────────────────────────────────────────────
        Coupon::factory(10)->create();
        // A known coupon for testing
        Coupon::create([
            'code'             => 'SAVE10',
            'type'             => 'percentage',
            'value'            => 10,
            'min_order_amount' => 100,
            'is_active'        => true,
        ]);
        Coupon::create([
            'code'             => 'FLAT50',
            'type'             => 'fixed',
            'value'            => 50,
            'min_order_amount' => 200,
            'is_active'        => true,
        ]);

        // ─── Create Orders with Items ─────────────────────────────────────────
        foreach ($userCollection->take(10) as $user) {
            $orderCount = rand(1, 4);
            for ($i = 0; $i < $orderCount; $i++) {
                DB::transaction(function () use ($user, $products) {
                    $orderProducts = $products->random(rand(1, 5));
                    $subtotal      = 0;
                    $items         = [];

                    foreach ($orderProducts as $product) {
                        $qty      = rand(1, 3);
                        $price    = $product->current_price;
                        $total    = $qty * $price;
                        $subtotal += $total;
                        $items[]  = [
                            'product_id'   => $product->id,
                            'product_name' => $product->name,
                            'price'        => $price,
                            'quantity'     => $qty,
                            'total'        => $total,
                        ];
                    }

                    $shipping = $subtotal > 500 ? 0 : 50;
                    $total    = $subtotal + $shipping;

                    $order = Order::create([
                        'user_id'         => $user->id,
                        'status'          => fake()->randomElement(['pending','processing','shipped','delivered']),
                        'subtotal'        => $subtotal,
                        'discount_amount' => 0,
                        'shipping_amount' => $shipping,
                        'total_amount'    => $total,
                        'shipping_address' => [
                            'name'    => $user->name,
                            'address' => fake()->streetAddress(),
                            'city'    => fake()->city(),
                            'country' => fake()->country(),
                            'zip'     => fake()->postcode(),
                            'phone'   => $user->phone ?? fake()->phoneNumber(),
                        ],
                        'payment_method' => 'cod',
                        'payment_status' => 'paid',
                    ]);

                    $order->items()->createMany($items);

                    // Decrease stock
                    foreach ($items as $item) {
                        Product::where('id', $item['product_id'])
                            ->decrement('stock_quantity', $item['quantity']);
                    }
                });
            }
        }

        // ─── Add Cart Items for some users ───────────────────────────────────
        foreach ($userCollection->take(5) as $user) {
            $cartProducts = $products->random(rand(1, 4));
            foreach ($cartProducts as $product) {
                CartItem::create([
                    'user_id'    => $user->id,
                    'product_id' => $product->id,
                    'quantity'   => rand(1, 3),
                ]);
            }
        }

        $this->command->info('✅ Database seeded successfully!');
        $this->command->info('   Admin: admin@admin.com / password');
        $this->command->info('   User:  (any seeded user) / password');
    }
}
