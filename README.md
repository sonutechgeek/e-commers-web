# LaravelMaster — Full Stack E-Commerce & Blog Platform

> **A complete Laravel learning application** covering Beginner → Advanced concepts through a real, working e-commerce + blog platform.

---

## Quick Start

```bash
# 1. Install dependencies
composer install

# 2. Copy environment file
cp .env.example .env
php artisan key:generate

# 3. Install everything (migrate + seed + storage link)
php artisan app:install

# 4. Start the development server
php artisan serve

# 5. (Optional) Run queue worker for background jobs/emails
php artisan queue:work
```

Open: [http://127.0.0.1:8000](http://127.0.0.1:8000)

---

## Login Credentials

| Role | Email | Password |
|------|-------|----------|
| **Admin** | `admin@admin.com` | `password` |
| **User** | any seeded user email | `password` |

To see all seeded users: `php artisan tinker --execute="App\Models\User::pluck('email')"`

---

## Application URLs

| Area | URL | Access |
|------|-----|--------|
| Home / Shop | `/` or `/shop` | Everyone |
| Blog | `/blog` | Everyone |
| User Dashboard | `/dashboard` | Logged-in users |
| Cart | `/cart` | Logged-in users |
| Checkout | `/checkout` | Logged-in users |
| My Orders | `/orders` | Logged-in users |
| My Posts | `/my-posts` | Logged-in users |
| Profile | `/profile` | Logged-in users |
| **Admin Panel** | `/admin` | Admin only |
| REST API | `/api/products`, `/api/posts` | Public |

---

## What's Inside — Laravel Concepts (Beginner → Advanced)

### 1. Migrations — Versioning Your Database

**Files:** `database/migrations/`

Migrations are PHP files that create/modify database tables. They're like version control for your database.

```bash
php artisan make:migration create_products_table  # create migration
php artisan migrate                               # run pending migrations
php artisan migrate:rollback                      # undo last batch
php artisan migrate:fresh --seed                  # wipe + redo + seed
```

**Concepts used in this project:**
- `foreignId('category_id')->constrained()->onDelete('cascade')` — foreign keys
- `softDeletes()` — adds `deleted_at` column (soft delete)
- `$table->json('images')` — store PHP arrays as JSON in DB
- Self-referential FK: `categories.parent_id` → `categories.id`
- Composite primary key on pivot tables (taggables)

---

### 2. Eloquent Models & All Relationship Types

**Files:** `app/Models/`

Eloquent is Laravel's ORM — it maps PHP objects to database rows.

#### All Relationship Types

| Type | Definition | Example |
|------|-----------|---------|
| `hasOne` | User **has one** Profile | `$user->profile` |
| `belongsTo` | Profile **belongs to** User | `$profile->user` |
| `hasMany` | User **has many** Posts | `$user->posts` |
| `belongsTo` | Post **belongs to** User | `$post->user` |
| `belongsToMany` | Product **↔** Category tags | `$product->tags()` |
| `morphToMany` | Product **↔** Tags (polymorphic) | `$product->tags()` |
| `morphedByMany` | Tag **→** Products OR Posts | `$tag->products()` |
| Self-referential | Category **→** Children | `$category->children` |

```php
// Usage examples
$user->profile->bio;              // One-to-One
$user->posts()->latest()->get();  // One-to-Many
$user->orders()->count();         // aggregate

// Many-to-Many (pivot)
$product->tags;                   // Collection of Tags
$product->tags()->sync([1,2,3]);  // update pivot

// Polymorphic Many-to-Many
// Same Tags table is shared between Products AND Posts
$product->tags;                   // works!
$post->tags;                      // works too! Same Tag model, same pivot table

// Self-referential
$category->children;              // subcategories
$category->parent;                // parent category
$comment->replies;                // nested replies
$comment->parent;                 // parent comment
```

---

### 3. Query Scopes — Reusable WHERE Clauses

**Files:** `app/Models/Product.php`, `Post.php`, `Category.php`, `Coupon.php`

```php
// Defined in model
public function scopeActive(Builder $query): Builder {
    return $query->where('is_active', true);
}
public function scopeInStock(Builder $query): Builder {
    return $query->where('stock_quantity', '>', 0);
}
public function scopeSearch(Builder $query, string $term): Builder {
    return $query->where('name', 'LIKE', "%{$term}%");
}

// Usage — chainable, readable
Product::active()->inStock()->featured()->search('phone')->paginate(12);
Post::published()->latest()->paginate(9);
Category::active()->parentsOnly()->ordered()->get();
```

---

### 4. Accessors, Mutators & Attribute Casting

**Files:** `app/Models/Product.php`, `Order.php`, `Post.php`, `User.php`

**Casting** — automatically converts DB values to PHP types:
```php
protected function casts(): array {
    return [
        'price'            => 'decimal:2',    // string → float with 2 decimals
        'images'           => 'array',         // JSON string → PHP array
        'is_active'        => 'boolean',       // 0/1 → true/false
        'published_at'     => 'datetime',      // string → Carbon instance
        'social_links'     => 'array',
        'shipping_address' => 'array',
    ];
}
```

**Accessors** — computed read-only properties:
```php
// Product
public function getCurrentPriceAttribute(): float {
    return $this->sale_price ?? $this->price;
}
$product->current_price;        // returns sale_price if exists, else price
$product->is_on_sale;           // boolean
$product->discount_percentage;  // 0–100
$product->image_url;            // full public URL

// Order
$order->status_badge_class;     // Bootstrap badge CSS class based on status

// Post
$post->reading_time;            // "5 min read"

// User
$user->avatar_url;              // full URL or placeholder
```

---

### 5. Model Boot Events — Auto-Run Code on DB Operations

**Files:** `app/Models/Category.php`, `Product.php`, `Post.php`, `Order.php`

```php
protected static function boot(): void {
    parent::boot();

    static::creating(function (Product $product) {
        // Auto-generate slug from name before INSERT
        if (empty($product->slug)) {
            $product->slug = Str::slug($product->name);
        }
        // Auto-generate unique SKU
        if (empty($product->sku)) {
            $product->sku = 'PRD-' . strtoupper(Str::random(8));
        }
    });
}
```

Events you can hook into: `creating`, `created`, `updating`, `updated`, `saving`, `saved`, `deleting`, `deleted`, `restoring`, `restored`

---

### 6. Soft Deletes — Trash Without Deleting

**Files:** `app/Models/Product.php`, `Post.php`

```php
use Illuminate\Database\Eloquent\SoftDeletes;

class Product extends Model {
    use SoftDeletes; // adds deleted_at column management
}

// Usage
$product->delete();                // sets deleted_at (NOT gone from DB)
Product::all();                    // automatically EXCLUDES soft-deleted records
Product::withTrashed()->get();     // includes soft-deleted records
Product::onlyTrashed()->get();     // ONLY soft-deleted records
$product->restore();               // bring it back (deleted_at → null)
$product->forceDelete();           // truly delete from DB forever
```

---

### 7. Eager Loading — Preventing N+1 Queries

**Files:** `app/Http/Controllers/Admin/DashboardController.php`, `ProductController.php`

**The N+1 Problem:**
```php
// BAD — runs 1 query for products, then 1 MORE per product for category
$products = Product::paginate(20);
foreach ($products as $p) {
    echo $p->category->name; // 20 extra queries! (N+1)
}

// GOOD — runs exactly 2 queries total
$products = Product::with(['category', 'tags'])->paginate(20);

// Even better with aggregates (no extra queries)
$products = Product::with(['category'])
    ->withCount('reviews')           // adds reviews_count column
    ->withAvg('reviews', 'rating')   // adds reviews_avg_rating column
    ->paginate(20);

echo $product->reviews_count;        // no extra query
echo $product->reviews_avg_rating;   // no extra query
```

---

### 8. Pagination & Filtering

**File:** `app/Http/Controllers/Admin/ProductController.php`

```php
$products = Product::with(['category', 'tags'])
    ->when($request->search, fn($q) => $q->search($request->search))
    ->when($request->category_id, fn($q) => $q->where('category_id', $request->category_id))
    ->when($request->status === 'active', fn($q) => $q->active())
    ->when($request->stock === 'low', fn($q) => $q->where('stock_quantity', '<', 5))
    ->when($request->trashed, fn($q) => $q->onlyTrashed())
    ->latest()
    ->paginate(15)
    ->withQueryString(); // ← IMPORTANT: keeps ?search=foo in pagination links
```

```blade
{{-- Blade: render pagination links --}}
{{ $products->links() }}
```

---

### 9. Middleware — Request Filters

**Files:** `app/Http/Middleware/`

Middleware runs before/after your controller handles a request.

```php
// AdminMiddleware — blocks non-admins
public function handle(Request $request, Closure $next): Response {
    if (!auth()->check() || !auth()->user()->hasRole('admin')) {
        return $request->expectsJson()
            ? response()->json(['error' => 'Forbidden'], 403)
            : redirect()->route('home')->with('error', 'Admin access required.');
    }
    return $next($request); // allow through
}

// ActiveUserMiddleware — blocks deactivated accounts
public function handle(Request $request, Closure $next): Response {
    if (auth()->check() && !auth()->user()->is_active) {
        auth()->logout();
        return redirect()->route('login')->with('error', 'Your account has been deactivated.');
    }
    return $next($request);
}
```

**Register & Use in routes:**
```php
// bootstrap/app.php — register aliases
->withMiddleware(function (Middleware $middleware) {
    $middleware->alias([
        'admin'       => AdminMiddleware::class,
        'active.user' => ActiveUserMiddleware::class,
    ]);
})

// routes/web.php — apply to route groups
Route::prefix('admin')->middleware(['auth', 'admin'])->group(function () {
    // all admin routes here
});
```

---

### 10. Policies & Gates — Authorization

**Files:** `app/Policies/`, `app/Providers/AppServiceProvider.php`

**Policies** are classes that authorize actions on a model:
```php
class ProductPolicy {
    public function create(User $user): bool {
        return $user->hasPermissionTo('create products');
    }
    public function update(User $user, Product $product): bool {
        return $user->hasPermissionTo('edit products');
    }
    public function delete(User $user, Product $product): bool {
        return $user->hasPermissionTo('delete products');
    }
}

// In controller
$this->authorize('update', $product); // throws 403 if denied
```

**Gates** are simple closures for non-model authorization:
```php
// Registered in AppServiceProvider
Gate::define('access-admin', fn($user) => $user->hasRole('admin'));

// In controller
Gate::authorize('access-admin'); // throws 403

// In Blade
@can('access-admin') <a href="/admin">Admin Panel</a> @endcan
@can('update', $product) <a href="/edit">Edit</a> @endcan
```

---

### 11. Form Request Validation

**Files:** `app/Http/Requests/`

Separate validation classes keep controllers clean:

```php
class StoreProductRequest extends FormRequest {
    public function authorize(): bool {
        return auth()->user()->hasPermissionTo('create products');
    }

    public function rules(): array {
        return [
            'name'        => 'required|string|max:255|unique:products',
            'price'       => 'required|numeric|min:0',
            'sale_price'  => 'nullable|numeric|lt:price', // must be LESS than price
            'stock_quantity' => 'required|integer|min:0',
            'image'       => 'nullable|image|mimes:jpg,jpeg,png,webp|max:2048',
            'tags'        => 'nullable|array',
            'tags.*'      => 'exists:tags,id', // each tag must exist in DB
        ];
    }

    public function messages(): array {
        return [
            'sale_price.lt' => 'Sale price must be less than the regular price.',
        ];
    }

    protected function prepareForValidation(): void {
        // Convert checkbox "on"/"off" to boolean before validation
        $this->merge([
            'is_active'   => $this->boolean('is_active'),
            'is_featured' => $this->boolean('is_featured'),
        ]);
    }
}

// Controller — just type-hint the class, it runs automatically
public function store(StoreProductRequest $request): RedirectResponse {
    $data = $request->validated(); // safe, validated data only
    // ...
}
```

---

### 12. Service Classes — Business Logic Layer

**Files:** `app/Services/CartService.php`, `OrderService.php`

Services separate business logic from controllers (MVC + Service Layer):

```php
class CartService {
    public function add(Product $product, int $quantity = 1): void {
        // Check stock, add/update cart_items table
    }
    public function getItems(): Collection {
        return CartItem::with('product')->where('user_id', auth()->id())->get();
    }
    public function applyCoupon(string $code): array {
        // Returns ['coupon'=>..., 'discount'=>..., 'final_total'=>...]
    }
}

// Registered as singleton in AppServiceProvider (same instance reused)
$this->app->singleton(CartService::class);

// Constructor Injection — Laravel auto-resolves from container
class CartController extends Controller {
    public function __construct(private CartService $cartService) {}

    public function index() {
        $items = $this->cartService->getItems();
        return view('user.cart.index', compact('items'));
    }
}
```

---

### 13. Database Transactions — All-or-Nothing Operations

**File:** `app/Services/OrderService.php`

```php
// If ANY step fails, ALL changes are rolled back automatically
return DB::transaction(function () use ($cartItems, $shippingData) {
    // Step 1: Create the order
    $order = Order::create([
        'user_id'          => auth()->id(),
        'total_amount'     => $this->cartService->getTotal(),
        'shipping_address' => $shippingData,
    ]);

    // Step 2: Create order items
    $order->items()->createMany($lineItems);

    // Step 3: Decrement stock (with row-level lock to prevent race conditions)
    foreach ($lineItems as $item) {
        Product::where('id', $item['product_id'])
               ->lockForUpdate()              // prevents concurrent overselling
               ->decrement('stock_quantity', $item['quantity']);
    }

    // Step 4: Mark coupon as used
    $coupon?->increment('used_count');

    // If we get here, commit everything
    return $order;
    // If exception thrown above, rollback ALL of the above
});
```

---

### 14. Events & Listeners — Decoupled Actions

**Files:** `app/Events/OrderPlaced.php`, `app/Listeners/SendOrderConfirmationEmail.php`

Events decouple "something happened" from "what to do about it":

```php
// Event — just a data container
class OrderPlaced {
    public function __construct(public readonly Order $order) {}
}

// Listener — what to do when the event fires
class SendOrderConfirmationEmail implements ShouldQueue { // runs in background!
    public function handle(OrderPlaced $event): void {
        $event->order->user->notify(new OrderPlacedNotification($event->order));
    }
}

// Register in AppServiceProvider
Event::listen(OrderPlaced::class, SendOrderConfirmationEmail::class);

// Fire the event (in OrderService, after order created)
OrderPlaced::dispatch($order);
```

---

### 15. Jobs & Queues — Background Processing

**File:** `app/Jobs/ProcessOrder.php`

```php
class ProcessOrder implements ShouldQueue {
    public int $tries = 3;      // retry up to 3 times on failure
    public int $timeout = 60;   // give up after 60 seconds

    public function __construct(private Order $order) {}

    public function handle(): void {
        // This runs in a background worker process, not the web request
        foreach ($this->order->items as $item) {
            // Update inventory, notify warehouse, etc.
        }
    }

    public function failed(\Throwable $exception): void {
        // Called after all retries exhausted
        \Log::error("Order processing failed: {$this->order->id}", [
            'error' => $exception->getMessage()
        ]);
    }
}

// Dispatch from controller/service (with 1-minute delay)
ProcessOrder::dispatch($order)->delay(now()->addMinutes(1));

// Start worker (in terminal)
php artisan queue:work
php artisan queue:failed          // see failed jobs
php artisan queue:retry all       // retry all failed
```

---

### 16. Notifications — Multi-Channel Alerts

**File:** `app/Notifications/OrderPlacedNotification.php`

```php
class OrderPlacedNotification extends Notification implements ShouldQueue {
    // Deliver via these channels
    public function via($notifiable): array {
        return ['mail', 'database']; // email + store in notifications table
    }

    public function toMail($notifiable): MailMessage {
        return (new MailMessage)
            ->subject("Order #{$this->order->order_number} Confirmed!")
            ->greeting("Hello {$notifiable->name}!")
            ->line("Your order has been placed successfully.")
            ->action('View Order', route('user.orders.show', $this->order))
            ->line('Thank you for shopping with us!');
    }

    public function toArray($notifiable): array {
        return ['order_id' => $this->order->id, 'order_number' => $this->order->order_number];
    }
}

// Send notification
$user->notify(new OrderPlacedNotification($order));

// Read in-app notifications
$user->notifications;             // all notifications
$user->unreadNotifications;      // unread only
$user->unreadNotifications->count(); // unread count
```

---

### 17. API Resources — Transform JSON Output

**Files:** `app/Http/Resources/ProductResource.php`

```php
class ProductResource extends JsonResource {
    public function toArray(Request $request): array {
        return [
            'id'               => $this->id,
            'name'             => $this->name,
            'price'            => $this->price,
            'current_price'    => $this->current_price,  // accessor
            'is_on_sale'       => $this->is_on_sale,      // accessor
            'discount_percent' => $this->discount_percentage,
            'stock_quantity'   => $this->stock_quantity,

            // Only included if relationship was eager-loaded (avoids N+1 in API)
            'category' => $this->whenLoaded('category', fn() => [
                'id'   => $this->category->id,
                'name' => $this->category->name,
            ]),
            'tags' => $this->whenLoaded('tags', fn() =>
                $this->tags->map(fn($tag) => ['id' => $tag->id, 'name' => $tag->name])
            ),
        ];
    }
}

// In controller
return ProductResource::collection(
    Product::with(['category', 'tags'])->paginate(20)
);
```

**REST API Endpoints:**
```
GET  /api/products              List all products (paginated)
GET  /api/products/{id}         Single product
GET  /api/posts                 List published posts
GET  /api/posts/{slug}          Single post by slug
POST /api/cart/add              Add to cart (requires auth:sanctum)
```

---

### 18. Roles & Permissions — Spatie Package

**Package:** `spatie/laravel-permission`

```php
// Create roles & permissions (in seeder)
$adminRole = Role::create(['name' => 'admin']);
Permission::create(['name' => 'create products']);
$adminRole->syncPermissions(['create products', 'edit products', 'delete products', ...]);

// Assign role to user
$user->assignRole('admin');
$user->assignRole('user');

// Check in PHP
$user->hasRole('admin');                      // boolean
$user->hasPermissionTo('create products');    // boolean
$user->can('create products');                // boolean (same thing)

// Check in Blade
@role('admin') Admin only content @endrole
@hasanyrole('admin|editor') Either role @endhasanyrole
@can('create products') Show create button @endcan
```

---

### 19. View Composers — Inject Data Globally

**File:** `app/Providers/AppServiceProvider.php`

```php
// Run before EVERY view renders — injects cartCount into all views
View::composer('*', function ($view) {
    if (auth()->check()) {
        $view->with('cartCount', app(CartService::class)->getCount());
    }
});

// Now {{ $cartCount }} is available in ALL Blade views automatically
```

---

### 20. Service Container & Singletons

**File:** `app/Providers/AppServiceProvider.php`

```php
public function register(): void {
    // Singleton: same CartService instance reused throughout a request
    $this->app->singleton(CartService::class);
    $this->app->singleton(OrderService::class);
}

// Laravel auto-injects when type-hinted in constructors:
class CartController {
    public function __construct(private CartService $cart) {}
    // Laravel sees CartService, checks container, returns the singleton
}
```

---

### 21. Blade Directives — Template Engine

```blade
{{-- ALWAYS use these to escape output (prevents XSS) --}}
{{ $product->name }}

{{-- Raw HTML (only use when you trust the content) --}}
{!! nl2br(e($post->content)) !!}

{{-- Conditionals --}}
@if($product->is_on_sale) ... @elseif(...) ... @else ... @endif
@unless($user->is_active) ... @endunless

{{-- Auth directives --}}
@auth ... @endauth           {{-- show if logged in --}}
@guest ... @endguest         {{-- show if NOT logged in --}}

{{-- Permission directives --}}
@can('update', $product) <a href="/edit">Edit</a> @endcan
@can('access-admin') <a href="/admin">Admin</a> @endcan

{{-- Loops --}}
@foreach($products as $product) ... @endforeach
@forelse($orders as $order)
    ...
@empty
    <p>No orders yet.</p>
@endforelse

{{-- Layout system --}}
@extends('layouts.app')
@section('title', 'My Page Title')
@section('content')
    <p>Page content here.</p>
@endsection
@yield('content')

{{-- Partials / Components --}}
@include('user.shop._product-card', ['product' => $product])

{{-- Stacks (push scripts from child views into parent layout) --}}
@push('scripts')
    <script>console.log('page-specific script')</script>
@endpush
@stack('scripts')  {{-- in layout --}}
```

---

### 22. File Upload

**File:** `app/Http/Controllers/Admin/ProductController.php`

```php
if ($request->hasFile('image')) {
    // Delete old image if updating
    if ($product->image) {
        Storage::disk('public')->delete($product->image);
    }
    // Store new image → storage/app/public/products/filename.jpg
    $data['image'] = $request->file('image')->store('products', 'public');
}

// Generate public URL
$url = Storage::disk('public')->url($product->image);
// Or use the accessor: $product->image_url
```

```bash
# Make storage publicly accessible (run once)
php artisan storage:link
```

---

### 23. Custom Artisan Command

**File:** `app/Console/Commands/AppInstall.php`

```bash
php artisan app:install           # migrate + seed + storage:link + clear cache
php artisan app:install --fresh   # wipe DB first, then do everything
```

```php
class AppInstall extends Command {
    protected $signature = 'app:install {--fresh : Wipe database first}';

    public function handle(): void {
        if ($this->option('fresh')) {
            $this->call('migrate:fresh', ['--seed' => true]);
        } else {
            $this->call('migrate', ['--seed' => true]);
        }
        $this->call('storage:link');
        $this->call('cache:clear');

        $this->table(['Role', 'Email', 'Password'], [
            ['Admin', 'admin@admin.com', 'password'],
        ]);
    }
}
```

---

## Database Schema

```
users ──────────────────── profiles            (One-to-One)
users ──────────────────── posts               (One-to-Many)
users ──────────────────── orders              (One-to-Many)
users ──────────────────── reviews             (One-to-Many)
users ──────────────────── cart_items          (One-to-Many)
users ──────────────────── comments            (One-to-Many)

categories ─────────────── categories          (Self-referential: parent → children)
categories ─────────────── products            (One-to-Many)

products ───────────────── reviews             (One-to-Many)
products ───────────────── order_items         (One-to-Many / price snapshot)
products ───────────────── cart_items          (One-to-Many)
products ←─────────────→  tags (via taggables) (Polymorphic Many-to-Many)

posts ──────────────────── comments            (One-to-Many)
posts ←─────────────────→  tags (via taggables) (Polymorphic Many-to-Many)

comments ───────────────── comments            (Self-referential: parent → replies)

orders ─────────────────── order_items         (One-to-Many)
orders ─────────────────── coupons             (Belongs To / nullable)

model_has_roles ──────────── users ↔ roles     (Spatie permission tables)
role_has_permissions ─────── roles ↔ permissions
```

---

## Project File Structure

```
app/
├── Console/
│   └── Commands/AppInstall.php         ← Custom artisan command
├── Events/
│   └── OrderPlaced.php                 ← Event fired after checkout
├── Http/
│   ├── Controllers/
│   │   ├── Admin/                      ← Admin panel controllers
│   │   │   ├── DashboardController.php
│   │   │   ├── ProductController.php   ← Full CRUD + soft delete
│   │   │   ├── PostController.php
│   │   │   ├── OrderController.php
│   │   │   ├── UserController.php
│   │   │   └── CategoryController.php
│   │   ├── User/                       ← User-facing controllers
│   │   │   ├── CartController.php      ← Uses CartService (DI)
│   │   │   ├── CheckoutController.php  ← Uses CartService + OrderService
│   │   │   ├── OrderController.php     ← Policy authorization
│   │   │   ├── BlogController.php
│   │   │   ├── ShopController.php
│   │   │   └── ProfileController.php
│   │   ├── Api/
│   │   │   ├── ProductController.php   ← Returns API Resources
│   │   │   └── PostController.php
│   │   └── Auth/                       ← Laravel's built-in auth
│   ├── Middleware/
│   │   ├── AdminMiddleware.php         ← Blocks non-admins
│   │   └── ActiveUserMiddleware.php    ← Blocks deactivated accounts
│   ├── Requests/                       ← Form Request validation
│   │   ├── StoreProductRequest.php
│   │   ├── UpdateProductRequest.php
│   │   ├── StorePostRequest.php
│   │   └── CheckoutRequest.php
│   └── Resources/
│       └── ProductResource.php         ← API Resource transformer
├── Jobs/
│   └── ProcessOrder.php               ← Queued background job
├── Listeners/
│   └── SendOrderConfirmationEmail.php  ← Handles OrderPlaced event
├── Models/                             ← All Eloquent models
│   ├── User.php
│   ├── Profile.php
│   ├── Category.php
│   ├── Product.php
│   ├── Tag.php
│   ├── Post.php
│   ├── Comment.php
│   ├── Order.php
│   ├── OrderItem.php
│   ├── CartItem.php
│   ├── Coupon.php
│   └── Review.php
├── Notifications/
│   └── OrderPlacedNotification.php    ← Mail + DB notification
├── Policies/                           ← Authorization policies
│   ├── ProductPolicy.php
│   ├── PostPolicy.php
│   └── OrderPolicy.php
├── Providers/
│   └── AppServiceProvider.php         ← Events, Gates, Singletons, View Composers
└── Services/
    ├── CartService.php                 ← Cart business logic (singleton)
    └── OrderService.php               ← Order + DB transaction logic

database/
├── factories/                          ← Fake data generators
│   ├── UserFactory.php
│   ├── CategoryFactory.php
│   ├── ProductFactory.php
│   ├── PostFactory.php
│   ├── CommentFactory.php
│   ├── OrderFactory.php
│   └── ReviewFactory.php
├── migrations/                         ← Schema versioning
└── seeders/
    └── DatabaseSeeder.php              ← Seeds all test data

resources/views/
├── layouts/
│   ├── app.blade.php                   ← Main layout (Bootstrap 5 CDN)
│   └── admin.blade.php                 ← Admin layout (sidebar)
├── admin/
│   ├── dashboard.blade.php             ← Stats + charts
│   ├── products/                       ← Product CRUD views
│   ├── posts/                          ← Post management views
│   ├── orders/                         ← Order management views
│   ├── users/                          ← User management views
│   └── categories/                     ← Category management views
└── user/
    ├── shop/                           ← Product browsing + detail
    ├── cart/                           ← Cart management
    ├── checkout/                       ← Checkout form
    ├── orders/                         ← Order history + detail
    ├── blog/                           ← Blog list + detail + create
    └── profile/                        ← Profile edit

routes/
├── web.php                             ← Web routes (HTML responses)
└── api.php                             ← API routes (JSON responses)
```

---

## Seeded Test Data

| Entity | Count | Notes |
|--------|-------|-------|
| Users | 16 | 1 admin + 15 regular users |
| Profiles | 16 | One per user (with bios, social links) |
| Categories | 20 | 8 parent + 12 subcategories |
| Products | 60 | With images, tags, categories |
| Tags | 15 | Shared between products and posts |
| Posts | 40 | 30 published + 10 drafts |
| Comments | ~100 | Including nested replies |
| Reviews | ~120 | With ratings 1–5 |
| Orders | ~29 | With order items |
| Coupons | 12 | Including SAVE10 and FLAT50 |

**Test Coupons to try at checkout:**
- `SAVE10` — 10% off on orders over ₹100
- `FLAT50` — Flat ₹50 off on orders over ₹200

---

## Common Laravel Problems & Solutions

### N+1 Query Problem
```php
// WRONG — 1 + N queries
$products = Product::all();
foreach ($products as $p) { echo $p->category->name; }

// RIGHT — 2 queries total
$products = Product::with('category')->get();
```

### Mass Assignment Exception
```php
// WRONG — no $fillable defined
Product::create($request->all()); // throws MassAssignmentException

// RIGHT — only allow specific fields
protected $fillable = ['name', 'price', 'category_id'];
```

### CSRF Token Missing
```blade
<!-- ALWAYS add @csrf to POST/PUT/DELETE forms -->
<form method="POST" action="/checkout">
    @csrf
    @method('PUT')   {{-- for PUT/PATCH/DELETE --}}
    ...
</form>
```

### Old Input Not Showing After Validation Failure
```blade
{{-- old() reads the flash session from last request --}}
<input name="name" value="{{ old('name', $product->name) }}">
```

### Soft-Deleted Records Appearing
```php
Product::all();                   // no trashed (default behavior)
Product::withTrashed()->get();    // include trashed
Product::onlyTrashed()->get();    // only trashed
```

### Queue Jobs Not Processing
```bash
# Jobs need a background worker
php artisan queue:work

# Check failures
php artisan queue:failed
php artisan queue:retry all

# For production (keeps worker alive)
php artisan queue:work --daemon
```

### Pagination Links Losing Filter Parameters
```php
// Use withQueryString() to preserve ?search=foo&category=3 in page links
$products = Product::paginate(15)->withQueryString();
```

---

## Tech Stack

| Technology | Purpose |
|-----------|---------|
| **Laravel 12** | PHP web framework |
| **SQLite** | Database (easy local setup — swap to MySQL/PostgreSQL in `.env`) |
| **Spatie Laravel Permission** | Roles & Permissions system |
| **Bootstrap 5** | UI framework (loaded via CDN — no npm required) |
| **Bootstrap Icons** | Icon library (loaded via CDN) |
| **Laravel Sanctum** | API token authentication |

---

## Environment Configuration (`.env`)

```dotenv
APP_NAME=LaravelMaster
APP_ENV=local
APP_DEBUG=true
APP_URL=http://localhost

DB_CONNECTION=sqlite
# DB_HOST=127.0.0.1      # Uncomment for MySQL
# DB_DATABASE=laravel    # Uncomment for MySQL
# DB_USERNAME=root       # Uncomment for MySQL
# DB_PASSWORD=           # Uncomment for MySQL

QUEUE_CONNECTION=database  # Jobs stored in DB (easy local setup)
MAIL_MAILER=log            # Emails logged to storage/logs/laravel.log
```
