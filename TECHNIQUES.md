# ShopZone — Security, SEO & Advanced Laravel Techniques

> Complete reference for every advanced technique used in this project.

---

## 1. SECURITY

### 1.1 HTTP Security Headers
**File:** `app/Http/Middleware/SecurityHeadersMiddleware.php`

Security headers tell the browser how to protect your users. Applied globally to every response.

| Header | Purpose | Attack Prevented |
|--------|---------|-----------------|
| `X-Frame-Options: SAMEORIGIN` | Blocks your page from being embedded in iframes on other sites | Clickjacking |
| `X-Content-Type-Options: nosniff` | Stops browsers guessing content types | MIME sniffing |
| `X-XSS-Protection: 1; mode=block` | Enables browser's built-in XSS filter | Cross-Site Scripting |
| `Referrer-Policy` | Controls what URL is sent in `Referer` headers | Data leaking |
| `Permissions-Policy` | Disables camera, mic, location by default | Feature abuse |
| `Content-Security-Policy` | Whitelists trusted sources for scripts/styles | XSS, data injection |

```php
// Applied globally in bootstrap/app.php
$middleware->append(SecurityHeadersMiddleware::class);
```

---

### 1.2 CSRF Protection
**Built into Laravel — every form requires `@csrf`**

Cross-Site Request Forgery tricks a logged-in user's browser into making unwanted requests.

```blade
{{-- ALWAYS put @csrf inside every POST/PUT/DELETE form --}}
<form method="POST" action="/checkout">
    @csrf
    @method('PUT')
</form>
```

Laravel generates a unique token per session. If the token is missing or wrong, Laravel returns **419 Page Expired**.

---

### 1.3 XSS Prevention (Cross-Site Scripting)
**Built into Blade — `{{ }}` auto-escapes HTML**

```blade
{{-- SAFE — escapes HTML entities --}}
{{ $product->name }}           {{-- <script> becomes &lt;script&gt; --}}

{{-- DANGEROUS — only use for content YOU control --}}
{!! $post->content !!}         {{-- renders raw HTML --}}

{{-- SAFE raw HTML — always escape user content first --}}
{!! nl2br(e($post->content)) !!}   {{-- e() = htmlspecialchars() --}}
```

---

### 1.4 SQL Injection Prevention
**Built into Eloquent — all queries use PDO parameter binding**

```php
// SAFE — Eloquent uses prepared statements automatically
Product::where('name', $request->name)->get();
// SQL: SELECT * WHERE name = ? (bound parameter, not concatenated)

// DANGEROUS — raw string concatenation (never do this)
DB::select("SELECT * FROM products WHERE name = '{$name}'");

// SAFE raw query — use bindings
DB::select("SELECT * FROM products WHERE name = ?", [$name]);
```

---

### 1.5 Mass Assignment Protection
**File:** all Models — `$fillable` array

```php
// Without $fillable, attackers could POST any column they want:
// POST /users with is_admin=1 → would set is_admin to true!

// $fillable = whitelist of columns that can be mass-assigned
protected $fillable = ['name', 'email', 'password'];

// $guarded = blacklist approach (opposite)
protected $guarded = ['is_admin', 'role'];

// Never use: protected $guarded = []; // disables all protection!
```

---

### 1.6 Authentication & Rate Limiting
**File:** `routes/web.php` — Laravel's built-in throttle middleware

```php
// Laravel's auth routes already include rate limiting
// Too many failed logins → 429 Too Many Requests

// Add rate limiting to any route
Route::post('/checkout', ...)->middleware('throttle:5,1'); // 5 requests per 1 minute

// Custom rate limit in AppServiceProvider
RateLimiter::for('checkout', function (Request $request) {
    return Limit::perMinute(5)->by($request->user()?->id ?: $request->ip());
});
```

---

### 1.7 Authorization — Policies & Gates
**Files:** `app/Policies/`

```php
// Policy: model-based authorization
class OrderPolicy {
    // Only the order's owner can view it
    public function view(User $user, Order $order): bool {
        return $user->id === $order->user_id;
    }
    // Only pending orders can be cancelled
    public function cancel(User $user, Order $order): bool {
        return $user->id === $order->user_id && $order->status === 'pending';
    }
}

// In controller — throws 403 if denied
$this->authorize('view', $order);
$this->authorize('cancel', $order);

// In Blade
@can('cancel', $order)
    <button>Cancel Order</button>
@endcan
```

---

### 1.8 Password Hashing
**Built into Laravel — never store plain text passwords**

```php
// Laravel's Hash facade uses bcrypt (cost factor 12 by default)
$user->password = Hash::make($request->password);

// Verify without exposing the hash (timing-safe comparison)
Hash::check($request->password, $user->password);

// Never do this:
$user->password = md5($password);    // BROKEN
$user->password = $password;         // CATASTROPHIC
```

---

### 1.9 Input Validation
**Files:** `app/Http/Requests/`

Validate ALL user input at the boundary. Never trust `$request->all()`.

```php
// Whitelist approach — only accept what you expect
$data = $request->validate([
    'email'    => 'required|email|max:255',
    'price'    => 'required|numeric|min:0|max:999999',
    'image'    => 'nullable|image|mimes:jpg,png,webp|max:2048',
    'tags.*'   => 'exists:tags,id',     // each tag must exist in DB
    'quantity' => 'required|integer|between:1,100',
]);

// Use $request->validated() — only returns validated fields
$product = Product::create($request->validated());
```

---

### 1.10 File Upload Security
**File:** `app/Http/Controllers/Admin/ProductController.php`

```php
// SAFE file upload checklist:
// ✅ Validate MIME type (not just extension)
'image' => 'image|mimes:jpg,jpeg,png,webp|max:2048'

// ✅ Store outside public/ (in storage/app/public, accessed via symlink)
$path = $request->file('image')->store('products', 'public');

// ✅ Never use original filename (could be ../../../etc/passwd.php)
// Laravel auto-generates a random UUID filename

// ✅ Serve via storage symlink, not direct filesystem access
asset('storage/' . $path)

// ❌ NEVER do this:
move_uploaded_file($_FILES['image']['tmp_name'], 'uploads/'.$_FILES['image']['name']);
```

---

### 1.11 Soft Deletes (Data Safety)
**Files:** `app/Models/Product.php`, `Post.php`

```php
// Never hard-delete customer data in production
// Soft deletes keep the record but hide it
$product->delete();          // sets deleted_at, order history still works
$product->restore();         // bring it back
$product->forceDelete();     // truly gone (use with caution)

// OrderItems store product_name as a snapshot at purchase time
// So even if a product is deleted, old orders still show correct data
```

---

### 1.12 Database Transactions (Data Integrity)
**File:** `app/Services/OrderService.php`

```php
// If stock decrement fails mid-way, the order is rolled back
// Prevents partial writes that corrupt data
DB::transaction(function () use ($cartItems) {
    $order = Order::create([...]);

    foreach ($cartItems as $item) {
        // lockForUpdate() prevents two users buying the last item simultaneously
        $product = Product::lockForUpdate()->find($item->product_id);

        if ($product->stock_quantity < $item->quantity) {
            throw new \Exception("Insufficient stock for {$product->name}");
            // ↑ This triggers rollback — order is NOT created
        }

        $product->decrement('stock_quantity', $item->quantity);
        $order->items()->create([...]);
    }
});
```

---

### 1.13 Environment Configuration (.env)
```env
# NEVER commit .env to Git — it contains secrets
# .gitignore already excludes it

APP_DEBUG=false        # CRITICAL: must be false in production
                       # Debug mode exposes stack traces with file paths and DB credentials

APP_ENV=production     # Disables dev-only features
APP_KEY=base64:...     # 32-byte secret — regenerate if compromised: php artisan key:generate

DB_PASSWORD=...        # Use a strong password in production
QUEUE_CONNECTION=redis # Use Redis in production (not 'database')
```

---

## 2. SEO (Search Engine Optimization)

### 2.1 Meta Tags
**File:** `resources/views/layouts/app.blade.php`

```blade
{{-- Title: under 60 chars, include primary keyword --}}
<title>@yield('title') — ShopZone | India's Online Store</title>

{{-- Description: 150-160 chars, used in search snippets --}}
<meta name="description" content="@yield('meta_description', 'Shop...')">

{{-- Canonical: prevents duplicate content penalty (e.g. /shop?page=1 vs /shop) --}}
<link rel="canonical" href="{{ url()->current() }}">

{{-- Robots: tell crawlers what to index --}}
<meta name="robots" content="index, follow">      {{-- default --}}
<meta name="robots" content="noindex, nofollow">  {{-- admin/private pages --}}
```

**Per-page SEO — set in each view:**
```blade
@section('title', $product->name)
@section('meta_description', Str::limit($product->description, 155))
@section('meta_keywords', $product->tags->pluck('name')->join(', '))
```

---

### 2.2 Open Graph Tags (Social Sharing)
**File:** `resources/views/layouts/app.blade.php`

When someone shares a link on WhatsApp, Facebook, or LinkedIn, these tags control what the preview looks like.

```html
<meta property="og:title"       content="Product Name — ShopZone">
<meta property="og:description" content="150-char product description">
<meta property="og:image"       content="https://shopzone.in/storage/products/img.jpg">
<meta property="og:url"         content="https://shopzone.in/shop/product-slug">
<meta property="og:type"        content="product">  <!-- or "article" for blog posts -->
```

---

### 2.3 Structured Data / JSON-LD (Rich Results)
Add to product and blog post pages to get star ratings, prices, and breadcrumbs in Google search results.

```blade
{{-- Add to resources/views/user/shop/show.blade.php --}}
@push('scripts')
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "Product",
    "name": "{{ $product->name }}",
    "description": "{{ $product->short_description }}",
    "sku": "{{ $product->sku }}",
    "image": "{{ $product->image_url }}",
    "offers": {
        "@type": "Offer",
        "price": "{{ $product->current_price }}",
        "priceCurrency": "INR",
        "availability": "{{ $product->is_in_stock ? 'InStock' : 'OutOfStock' }}"
    },
    "aggregateRating": {
        "@type": "AggregateRating",
        "ratingValue": "{{ $product->average_rating }}",
        "reviewCount": "{{ $product->reviews->count() }}"
    }
}
</script>
@endpush
```

---

### 2.4 SEO-Friendly URLs (Slugs)
**Files:** `app/Models/Product.php`, `Post.php`, `Category.php`

```
❌ Bad:  /products?id=42
✅ Good: /shop/apple-iphone-15-pro-256gb

❌ Bad:  /posts/189
✅ Good: /blog/10-tips-for-healthy-living
```

```php
// Auto-generate slugs in model boot event
static::creating(function ($model) {
    $base = Str::slug($model->name);
    $slug = $base;
    $i = 1;
    while (static::where('slug', $slug)->exists()) {
        $slug = $base . '-' . $i++;
    }
    $model->slug = $slug;
});

// Route model binding uses slug
Route::get('/shop/{product:slug}', ...);
```

---

### 2.5 Pagination & Crawlability
```php
// withQueryString() keeps filter params in pagination URLs
// This is also important for SEO — each filter page has a consistent URL
$products = Product::paginate(12)->withQueryString();
// Page 2 URL: /shop?category=3&sort=price_asc&page=2
```

---

### 2.6 Image SEO
```blade
{{-- Always include alt text — Google reads it to understand images --}}
<img src="{{ $product->image_url }}" alt="{{ $product->name }} - Buy Online at ShopZone">

{{-- Lazy loading for performance (Core Web Vitals) --}}
<img src="{{ $product->image_url }}" alt="{{ $product->name }}" loading="lazy">

{{-- Use width/height to prevent layout shift (CLS) --}}
<img src="{{ $product->image_url }}" alt="{{ $product->name }}" width="400" height="400" loading="lazy">
```

---

### 2.7 XML Sitemap
Create `routes/web.php`:
```php
Route::get('/sitemap.xml', function () {
    $products = Product::active()->latest()->get(['slug', 'updated_at']);
    $posts    = Post::published()->latest()->get(['slug', 'updated_at']);

    return response(view('sitemap', compact('products', 'posts')), 200)
        ->header('Content-Type', 'text/xml');
})->name('sitemap');
```

`resources/views/sitemap.blade.php`:
```blade
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
    <url>
        <loc>{{ route('home') }}</loc>
        <changefreq>daily</changefreq>
        <priority>1.0</priority>
    </url>
    @foreach($products as $product)
    <url>
        <loc>{{ route('shop.show', $product->slug) }}</loc>
        <lastmod>{{ $product->updated_at->toAtomString() }}</lastmod>
        <changefreq>weekly</changefreq>
        <priority>0.8</priority>
    </url>
    @endforeach
</urlset>
```

---

## 3. PERFORMANCE TECHNIQUES

### 3.1 Eager Loading (N+1 Prevention)
```php
// N+1: 1 query for products + 1 per product for category = 61 queries for 60 products
$products = Product::all();
foreach ($products as $p) { echo $p->category->name; }

// Eager loading: always 2 queries total
$products = Product::with(['category', 'tags'])->get();

// With counts and aggregates (no extra queries)
$products = Product::with('category')
    ->withCount('reviews')
    ->withAvg('reviews', 'rating')
    ->get();
```

---

### 3.2 Query Caching
```php
// Cache expensive queries (e.g. homepage featured products)
$featured = Cache::remember('featured_products', 3600, function () {
    return Product::active()->featured()->inStock()->take(8)->get();
});

// Clear cache when a product is updated
Cache::forget('featured_products');

// Cache tags (group related cache keys)
Cache::tags(['products'])->remember('featured', 3600, fn() => ...);
Cache::tags(['products'])->flush(); // clear all product cache
```

---

### 3.3 Database Indexes
Add to migrations for frequently filtered/sorted columns:
```php
// In migration
$table->index('status');                    // WHERE status = 'published'
$table->index('category_id');               // WHERE category_id = 5
$table->index(['is_active', 'deleted_at']); // WHERE is_active = 1 AND deleted_at IS NULL
$table->index('published_at');              // ORDER BY published_at
$table->fullText(['name', 'description']);  // FULLTEXT search
```

---

### 3.4 Pagination
```php
// Use paginate() — never load ALL records
Product::paginate(12);             // SQL: LIMIT 12 OFFSET 0

// For infinite scroll / AJAX
Product::simplePaginate(12);       // Faster — only checks if next page exists

// cursor-based for real-time feeds
Product::cursorPaginate(12);       // Uses a cursor instead of OFFSET
```

---

### 3.5 Queues for Slow Tasks
```php
// SLOW tasks that block the web request — move to queues:
// - Sending emails
// - Generating PDF invoices
// - Resizing images
// - Calling external APIs
// - Sending SMS

// Before (blocks user for 3 seconds while email sends)
Mail::to($user)->send(new OrderConfirmation($order));

// After (returns immediately, email sends in background)
Mail::to($user)->queue(new OrderConfirmation($order));
// or
SendOrderEmail::dispatch($order)->delay(now()->addSeconds(5));
```

---

## 4. ADVANCED LARAVEL PATTERNS

### 4.1 Service Layer Pattern
**Files:** `app/Services/`

Controllers should only: validate input, call a service, return a response.
Business logic lives in Service classes.

```
Request → FormRequest (validate) → Controller → Service (business logic) → Model → DB
```

```php
// BAD: Fat controller with business logic
class OrderController {
    public function store(Request $request) {
        // 100 lines of order creation, stock check, coupon validation...
    }
}

// GOOD: Thin controller, fat service
class OrderController {
    public function __construct(private OrderService $orderService) {}

    public function store(CheckoutRequest $request) {
        $order = $this->orderService->createFromCart(auth()->user(), $request->validated());
        return redirect()->route('orders.show', $order)->with('success', 'Order placed!');
    }
}
```

---

### 4.2 Repository Pattern (Optional Advanced)
Abstracts the data layer — controllers don't talk to Eloquent directly.

```php
interface ProductRepositoryInterface {
    public function getActive(array $filters): LengthAwarePaginator;
    public function findBySlug(string $slug): Product;
}

class EloquentProductRepository implements ProductRepositoryInterface {
    public function getActive(array $filters): LengthAwarePaginator {
        return Product::active()->inStock()
            ->when($filters['search'] ?? null, fn($q) => $q->search($filters['search']))
            ->paginate(12);
    }
}

// In AppServiceProvider
$this->app->bind(ProductRepositoryInterface::class, EloquentProductRepository::class);

// In controller
class ShopController {
    public function __construct(private ProductRepositoryInterface $products) {}
}
```

---

### 4.3 Events & Listeners (Decoupled Actions)
```
Order created → fire OrderPlaced event → multiple listeners react independently:
  → SendOrderConfirmationEmail listener
  → UpdateInventoryListener
  → NotifyAdminListener
  → CreateInvoiceListener

None of these listeners know about each other.
Adding a new action (e.g. award loyalty points) = just add a new listener.
```

---

### 4.4 Observer Pattern
Alternative to boot() events — separate class for model lifecycle hooks:

```php
php artisan make:observer ProductObserver --model=Product

class ProductObserver {
    public function creating(Product $product): void {
        $product->slug = Str::slug($product->name);
        $product->sku  = 'SKU-'.strtoupper(Str::random(8));
    }
    public function deleting(Product $product): void {
        Storage::disk('public')->delete($product->image);
    }
}

// Register in AppServiceProvider
Product::observe(ProductObserver::class);
```

---

### 4.5 API Versioning
```php
// routes/api.php
Route::prefix('v1')->group(function () {
    Route::apiResource('products', Api\V1\ProductController::class);
});

Route::prefix('v2')->group(function () {
    Route::apiResource('products', Api\V2\ProductController::class);
});

// Clients use: /api/v1/products or /api/v2/products
// You can update V2 without breaking V1 consumers
```

---

### 4.6 API Resources (Transform JSON Output)
```php
class ProductResource extends JsonResource {
    public function toArray(Request $request): array {
        return [
            'id'            => $this->id,
            'current_price' => $this->current_price,   // accessor
            'is_on_sale'    => $this->is_on_sale,
            // Only include if relationship was eager-loaded (prevents N+1 in API)
            'category'      => $this->whenLoaded('category'),
            // Only include for admin users
            'cost_price'    => $this->when(
                $request->user()?->hasRole('admin'),
                $this->cost_price
            ),
        ];
    }
}
```

---

### 4.7 Form Request Authorization
```php
class StoreProductRequest extends FormRequest {
    // Runs BEFORE validation
    public function authorize(): bool {
        return auth()->user()->hasPermissionTo('create products');
        // Returns false → 403 Forbidden (no need to check in controller)
    }

    // Normalize data BEFORE validation runs
    protected function prepareForValidation(): void {
        $this->merge([
            'is_active'   => $this->boolean('is_active'),
            'price'       => (float) $this->price,
            'slug'        => Str::slug($this->name),
        ]);
    }
}
```

---

### 4.8 Accessor & Mutator (Computed Properties)
```php
// Accessor — computed on read
public function getCurrentPriceAttribute(): float {
    return $this->sale_price ?? $this->price;
}
// Usage: $product->current_price

// New syntax (Laravel 9+)
protected function currentPrice(): Attribute {
    return Attribute::make(
        get: fn() => $this->sale_price ?? $this->price,
    );
}

// Mutator — transform on write
protected function password(): Attribute {
    return Attribute::make(
        set: fn($value) => Hash::make($value),
    );
}
// Usage: $user->password = 'plaintext'; // auto-hashed
```

---

## 5. PRODUCTION DEPLOYMENT CHECKLIST

```bash
# .env settings
APP_ENV=production
APP_DEBUG=false          # ← CRITICAL: exposes secrets if true in production
APP_KEY=base64:...       # Generate: php artisan key:generate

# Optimize for production (run after every deployment)
php artisan config:cache   # Cache all config files into one file
php artisan route:cache    # Cache route definitions (10x faster routing)
php artisan view:cache     # Pre-compile all Blade templates
php artisan event:cache    # Cache event-listener discovery

# Clear caches during development
php artisan optimize:clear

# Storage
php artisan storage:link   # Create public/storage symlink

# Queues in production — use Supervisor to keep worker alive
# /etc/supervisor/conf.d/shopzone-worker.conf:
# [program:shopzone-worker]
# command=php /var/www/shopzone/artisan queue:work redis --sleep=3 --tries=3
# autostart=true
# autorestart=true
```

---

## 6. COMMON SECURITY MISTAKES TO AVOID

| Mistake | Why Dangerous | Fix |
|---------|--------------|-----|
| `APP_DEBUG=true` in production | Exposes stack traces with DB credentials, file paths | Set to `false` |
| Committing `.env` to Git | Everyone with repo access sees your secrets | Add to `.gitignore` |
| `$guarded = []` on models | Any form field can be mass-assigned | Use `$fillable` |
| Storing uploaded files in `public/` | PHP files can be executed | Store in `storage/app/public/` |
| Raw SQL string concatenation | SQL injection | Use Eloquent or query bindings |
| `{!! $userInput !!}` | XSS attack | Use `{{ $userInput }}` or `e()` |
| No rate limiting on login | Brute force attacks | Use `throttle` middleware |
| Weak passwords allowed | Account takeover | Validate `min:8|regex` |
| No HTTPS | Man-in-middle attacks | Force HTTPS in production nginx/apache |
| Predictable IDs in URLs | Enumeration attacks | Use UUIDs or check authorization |
