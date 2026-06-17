# HOW SHOPZONE WORKS — Complete Guide in Simple Language

> Read this file to understand EVERYTHING about how this Laravel project works.
> Written in simple English so every beginner can understand.

---

## PART 1 — THE BIG PICTURE

Think of this website like a **restaurant**:

```
Customer (Browser)
    ↓ places order (HTTP Request)
Waiter (Routes + Middleware)
    ↓ takes order to kitchen
Chef (Controller)
    ↓ asks for ingredients
Store Room (Model + Database)
    ↓ returns ingredients
Chef cooks (Controller processes data)
    ↓ plates the food
Plate (Blade View = HTML)
    ↓ served back
Customer (Browser shows the page)
```

Every single click on this website goes through this exact journey.

---

## PART 2 — WHAT HAPPENS WHEN USER OPENS THE WEBSITE

### Step 1: User types `http://127.0.0.1:8002/shop` in browser

The browser sends an **HTTP Request** to your server. Think of it like knocking on a door.

```
Browser → GET /shop HTTP/1.1
         Host: 127.0.0.1:8002
```

### Step 2: Laravel wakes up

The entry point is always:
```
public/index.php    ← EVERY request starts here, no exceptions
```

This file starts Laravel. Think of it as the "main door" of the whole application.

### Step 3: The Request goes through Middleware (Security Guards)

Before reaching the controller, the request passes through several **middleware** — like security guards at different checkpoints.

```
Request arrives
    → EncryptCookies         (decrypts your session cookie)
    → StartSession           (loads your login session from DB)
    → SecurityHeadersMiddleware  (adds security headers to response)
    → VerifyCsrfToken        (checks CSRF token on POST requests)
    → ActiveUserMiddleware   (checks if your account is active)
    → [Your Controller]
```

**Why middleware?**
Because you want the SAME check on MANY routes.
Instead of writing "is user logged in?" in 50 controllers,
you write it once in middleware and apply it to all 50 routes at once.

### Step 4: The Router matches the URL

**File:** `routes/web.php`

The Router is like a **receptionist directory**. It looks at the URL and decides which Controller method to call.

```
URL: GET /shop
Router finds: Route::get('/shop', [ShopController::class, 'index'])
Result: Call ShopController → index() method
```

### Step 5: Controller runs

**File:** `app/Http/Controllers/User/ShopController.php`

The Controller is the **manager/brain**. It:
1. Gets data from the Model (database)
2. Processes/prepares that data
3. Sends it to the View (HTML template)

### Step 6: Model fetches data from Database

**File:** `app/Models/Product.php`

The Model is a **PHP class that represents a database table**.
`Product` model → `products` table
`User` model → `users` table

```php
// This one line fetches 12 products from the database
Product::active()->inStock()->paginate(12);

// SQL it generates behind the scenes:
// SELECT * FROM products WHERE is_active = 1 AND stock_quantity > 0 LIMIT 12
```

### Step 7: View renders HTML

**File:** `resources/views/user/shop/index.blade.php`

The View is just an **HTML file with PHP variables mixed in**.

```blade
@foreach($products as $product)
    <h5>{{ $product->name }}</h5>   <!-- PHP variable printed in HTML -->
    <p>₹{{ $product->price }}</p>
@endforeach
```

### Step 8: Response sent back to browser

Laravel wraps the HTML in an HTTP Response and sends it back. The browser shows the page.

---

## PART 3 — THE ROUTES FILE (Traffic Policeman)

**File:** `routes/web.php`

This file maps every URL to a function.

```php
// FORMAT: Route::HTTP_METHOD('URL', [Controller, 'method'])->name('route_name')

Route::get('/shop', [ShopController::class, 'index'])->name('shop');
//         ↑ URL    ↑ Which class               ↑ Which function  ↑ nickname

Route::post('/cart/add/{product}', [CartController::class, 'add'])->name('cart.add');
//           ↑ POST = form submission

Route::prefix('admin')->middleware(['auth', 'admin'])->group(function () {
//             ↑ all URLs start with /admin
//                        ↑ ALL routes in this group require:
//                          1. auth = must be logged in
//                          2. admin = must have admin role
    Route::get('/products', [Admin\ProductController::class, 'index']);
    Route::get('/orders', [Admin\OrderController::class, 'index']);
    // ...
});
```

**Route names** (the `.name('shop')` part):
- Used in PHP: `route('shop')` → generates `/shop`
- Used in Blade: `href="{{ route('shop') }}"`
- If URL changes from `/shop` to `/store`, you only update the route. All `route('shop')` calls automatically update.

---

## PART 4 — MIDDLEWARE (Security Guards)

**Files:** `app/Http/Middleware/`

Middleware runs BEFORE or AFTER your controller. Think of it as code that wraps around your controller.

### 4.1 auth Middleware (Built-in Laravel)
```
User tries to visit /dashboard
    → auth middleware checks: "Is this user logged in?"
    → NOT logged in → redirect to /login
    → Logged in → allow through
```

### 4.2 AdminMiddleware (Custom)
**File:** `app/Http/Middleware/AdminMiddleware.php`
```
User tries to visit /admin
    → Checks: is user logged in AND has 'admin' role?
    → Regular user → 403 Forbidden
    → Admin user → allow through
```

```php
public function handle(Request $request, Closure $next): Response
{
    if (!auth()->check() || !auth()->user()->hasRole('admin')) {
        abort(403, 'Admin access required');
    }
    return $next($request); // ← "allow through to the next step"
}
```

### 4.3 ActiveUserMiddleware (Custom)
**File:** `app/Http/Middleware/ActiveUserMiddleware.php`
```
Logged-in user makes any request
    → Checks: is user's account active? (is_active = 1 in database)
    → Account deactivated → logout + redirect with error message
    → Account active → allow through
```

### 4.4 SecurityHeadersMiddleware (Custom)
**File:** `app/Http/Middleware/SecurityHeadersMiddleware.php`
```
Every request (global)
    → Adds security headers to the response
    → Browser reads these headers and blocks attacks
    → User never sees this — it's invisible protection
```

### How Middleware is Registered
**File:** `bootstrap/app.php`
```php
$middleware->append(SecurityHeadersMiddleware::class);  // runs on EVERY request

$middleware->alias([
    'admin'       => AdminMiddleware::class,   // used as: ->middleware('admin')
    'active.user' => ActiveUserMiddleware::class,  // used as: ->middleware('active.user')
]);
```

---

## PART 5 — THE DATABASE TABLES AND RELATIONSHIPS

Think of each table as a **spreadsheet**. Relationships are how these spreadsheets **link to each other** using ID numbers.

### All Tables in This Project

```
users           → stores all registered users (customers + admin)
profiles        → extra info about users (bio, social links, phone)
categories      → product categories (Electronics, Clothing, etc.)
products        → all products
tags            → labels/keywords (like hashtags)
taggables       → links tags to both products AND posts (shared pivot table)
posts           → blog articles
comments        → comments on blog posts
reviews         → product star ratings
orders          → customer orders
order_items     → individual items inside each order
cart_items      → items currently in a user's cart
coupons         → discount codes
notifications   → in-app notifications (bell icon)
```

### Relationships Explained Simply

**users → profiles (One-to-One)**
```
One user HAS ONE profile. One profile BELONGS TO one user.

users table:  id=1, name="Anil"
profiles table: id=1, user_id=1, bio="Developer", phone="9999..."

In PHP:  $user->profile           → gives you the Profile object
         $user->profile->bio      → "Developer"
         $profile->user->name     → "Anil"
```

**users → posts (One-to-Many)**
```
One user CAN WRITE MANY posts. Each post BELONGS TO one user.

users:  id=1, name="Anil"
posts:  id=5, user_id=1, title="My First Post"
        id=6, user_id=1, title="My Second Post"
        id=7, user_id=4, title="Another User's Post"

In PHP:  $user->posts         → gives all posts by this user (Collection)
         $post->user->name    → "Anil" (the author)
```

**products → tags (Many-to-Many via taggables)**
```
One product CAN HAVE MANY tags.
One tag CAN BELONG TO MANY products.
This needs a "bridge table" called taggables.

products: id=1, name="iPhone"
          id=2, name="Samsung TV"
tags:     id=3, name="Electronics"
          id=4, name="Mobile"
taggables: product_id=1, tag_id=3  (iPhone is Electronics)
           product_id=1, tag_id=4  (iPhone is Mobile)
           product_id=2, tag_id=3  (TV is Electronics)

In PHP:  $product->tags        → ["Electronics", "Mobile"]
         $tag->products        → all products with this tag
```

**SPECIAL: Same tags table works for BOTH products AND posts (Polymorphic)**
```
Polymorphic = "works with multiple different models"

taggables table has:
  tag_id       = 3
  taggable_id  = 1       ← could be product ID or post ID
  taggable_type = "App\Models\Product"   ← this tells Laravel WHICH table

So one tags table and one taggables table serves both products and posts.
Without polymorphic, you'd need product_tags AND post_tags tables (duplicate).

In PHP:  $product->tags    → works!
         $post->tags       → works too! Same Tag model, same taggables table.
```

**categories → categories (Self-Referential)**
```
A category can HAVE CHILD categories. It's the same table linking to itself!

categories:
  id=1, name="Electronics",  parent_id=NULL   ← parent
  id=5, name="Smartphones",  parent_id=1      ← child of Electronics
  id=6, name="Laptops",      parent_id=1      ← child of Electronics

In PHP:  $electronics->children   → ["Smartphones", "Laptops"]
         $smartphones->parent     → Electronics
```

**comments → comments (Self-Referential for replies)**
```
A comment can have REPLIES. Each reply is also a comment!

comments:
  id=10, post_id=3, parent_id=NULL,  body="Great article!"    ← top comment
  id=11, post_id=3, parent_id=10,   body="I agree!"          ← reply to 10
  id=12, post_id=3, parent_id=10,   body="Me too!"            ← reply to 10
  id=13, post_id=3, parent_id=11,   body="Thanks!"            ← reply to reply

In PHP:  $comment->replies   → gives all direct replies
```

**orders → order_items (One-to-Many)**
```
One order CONTAINS MANY items (products).

orders:      id=1, user_id=5, total=₹500
order_items: id=1, order_id=1, product_id=8, product_name="iPhone", price=₹400, qty=1
             id=2, order_id=1, product_id=3, product_name="Case",   price=₹100, qty=1

WHY store product_name in order_items?
Because if the product's name or price changes later, the old order should still
show what the customer ACTUALLY bought at that price. This is called a "price snapshot".

In PHP:  $order->items          → all items in this order
         $order->items->sum('total')  → total order value
```

---

## PART 6 — HOW THE PRODUCT FEATURE WORKS (Full Flow)

### When user visits /shop

```
BROWSER: GET /shop

1. public/index.php         ← Laravel starts up
2. routes/web.php           ← Route::get('/shop', [ShopController::class, 'index'])
3. Middleware runs:
   - StartSession           ← loads user's login session
   - SecurityHeaders        ← adds security headers
   - (no auth required for shop — it's public)
4. ShopController@index()   ← controller method called
```

**Inside ShopController@index():**
```php
// File: app/Http/Controllers/User/ShopController.php

public function index(Request $request)
{
    // Build a query — add filters based on URL parameters
    $products = Product::active()       // WHERE is_active = 1
        ->inStock()                     // AND stock_quantity > 0
        ->with(['category', 'tags'])    // EAGER LOAD (prevents N+1 problem)
        ->withAvg('approvedReviews', 'rating')  // adds avg star rating column
        ->withCount('approvedReviews')          // adds review count column
        ->when($request->search,                // IF search param exists in URL...
            fn($q) => $q->search($request->search))  // ...add WHERE name LIKE %search%
        ->when($request->category,
            fn($q) => $q->where('category_id', $request->category))
        ->paginate(12)                  // LIMIT 12 (get page 1 by default)
        ->withQueryString();            // keep ?search=phone&category=3 in page links

    $categories = Category::active()->withCount('products')->get();
    $featured   = Product::active()->featured()->inStock()->take(4)->get();

    // Pass data to the view
    return view('user.shop.index', compact('products', 'categories', 'featured'));
    //                              ↑ creates $products, $categories, $featured variables in Blade
}
```

**Inside the Blade view:**
```blade
{{-- File: resources/views/user/shop/index.blade.php --}}

@foreach($products as $product)
    {{-- $product is one row from the products table --}}
    {{ $product->name }}           {{-- column: products.name --}}
    ₹{{ $product->current_price }} {{-- ACCESSOR (not a column) - computed in PHP --}}
    {{ $product->is_on_sale }}     {{-- ACCESSOR - returns true/false --}}
@endforeach

{{-- Pagination links --}}
{{ $products->links() }}
```

---

## PART 7 — WHAT IS AN ACCESSOR?

An **Accessor** is a computed property on a Model. It doesn't exist as a column in the database. Laravel computes it when you access it.

**File:** `app/Models/Product.php`

```php
// Database columns: price = 500, sale_price = 350

// Accessor — computed, not in DB
public function getCurrentPriceAttribute(): float
{
    return $this->sale_price ?? $this->price;
    // If sale_price exists → return 350
    // If sale_price is null → return 500
}

// Usage: $product->current_price → 350 (or 500 if no sale)

public function getIsOnSaleAttribute(): bool
{
    return !is_null($this->sale_price) && $this->sale_price < $this->price;
    // Returns TRUE if there's a sale price AND it's less than regular price
}

public function getDiscountPercentageAttribute(): int
{
    if (!$this->is_on_sale) return 0;
    return (int) round((($this->price - $this->sale_price) / $this->price) * 100);
    // (500 - 350) / 500 * 100 = 30% discount
}

public function getImageUrlAttribute(): string
{
    return $this->image
        ? asset('storage/' . $this->image)      // if image uploaded → full URL
        : asset('images/default-product.svg');  // else → placeholder
}
```

**Why use Accessors?**
→ You calculate things ONCE in the Model instead of repeating in every controller and view.
→ `$product->current_price` works everywhere — controller, blade, API, emails.

---

## PART 8 — WHAT IS A SCOPE?

A **Scope** is a reusable WHERE clause that you define once and use everywhere.

**File:** `app/Models/Product.php`

```php
// Define once in the Model
public function scopeActive(Builder $query): Builder {
    return $query->where('is_active', true);
}
public function scopeInStock(Builder $query): Builder {
    return $query->where('stock_quantity', '>', 0);
}
public function scopeFeatured(Builder $query): Builder {
    return $query->where('is_featured', true);
}
public function scopeSearch(Builder $query, string $term): Builder {
    return $query->where('name', 'LIKE', "%{$term}%");
}

// Use anywhere — they chain together like LEGO bricks
Product::active()->inStock()->featured()->search('phone')->paginate(12);

// SQL generated:
// SELECT * FROM products
//   WHERE is_active = 1
//   AND stock_quantity > 0
//   AND is_featured = 1
//   AND name LIKE '%phone%'
//   LIMIT 12
```

---

## PART 9 — HOW THE CART WORKS (Full Flow)

### When user clicks "Add to Cart"

```
BROWSER: POST /cart/add/16   (product ID = 16)
         (button submits a form)

1. routes/web.php  → Route::post('/cart/add/{product}', [CartController::class, 'add'])
                                           ↑
                              Route Model Binding:
                              Laravel automatically finds Product with id=16
                              and passes it as $product to the controller.
                              If product not found → auto 404.

2. Middleware:
   - auth (REQUIRED — must be logged in to add to cart)
   - active.user (must have active account)

3. CartController@add($product)
   → calls CartService::add($product, 1)

4. CartService checks stock, then:
   CartItem::updateOrCreate(
       ['user_id' => 1, 'product_id' => 16],   // find existing or...
       ['quantity' => DB::raw('quantity + 1')]   // ...increase quantity
   )
   SQL: INSERT INTO cart_items (user_id, product_id, quantity) VALUES (1, 16, 1)
        OR UPDATE cart_items SET quantity = quantity + 1 WHERE user_id=1 AND product_id=16

5. Return redirect back with success flash message
```

### Why is CartService a separate class?

**File:** `app/Services/CartService.php`

```
Without Service:
  CartController has 200 lines of business logic
  If another controller also needs cart logic → copy-paste code
  Bug in cart logic → must fix in multiple places

With Service:
  CartService has all cart logic
  CartController just calls: $this->cartService->add($product, 1)
  CheckoutController also calls: $this->cartService->getTotal()
  Both use the SAME code. Fix once → fixed everywhere.
```

**CartService is registered as a Singleton:**
```php
// File: app/Providers/AppServiceProvider.php
$this->app->singleton(CartService::class);

// Singleton = Laravel creates CartService ONCE per request
// and reuses that same object everywhere in the same request
// (instead of creating a new object every time it's needed)
```

---

## PART 10 — HOW AN ORDER IS PLACED (Full Flow)

This is the most complex flow in the app.

```
USER CLICKS "Place Order" → POST /checkout
                                   ↓
CheckoutRequest validates input
(name, address, payment_method — all required)
                                   ↓
CheckoutController@store()
  calls OrderService::createFromCart()
                                   ↓
OrderService (the important part):

DB::transaction(function() {            ← START TRANSACTION
                                          If ANYTHING fails below,
                                          ALL database changes are rolled back
    1. Create the order record
       orders: INSERT (user_id, total, shipping_address, status='pending')

    2. For each item in cart:
       a. Product::lockForUpdate()->find($id)
          ↑ Locks the row so two users can't buy the last item at the same time
       b. Check: is stock_quantity >= quantity ordered?
          If NO → throw Exception → transaction ROLLS BACK → order never created
       c. Products: UPDATE SET stock_quantity = stock_quantity - 1
       d. order_items: INSERT (order_id, product_id, product_name, price, quantity)
          ↑ product_name is COPIED (snapshot) so if product name changes later,
            old orders still show the correct name

    3. If coupon was applied:
       coupons: UPDATE SET used_count = used_count + 1

    4. cart_items: DELETE WHERE user_id = current_user
       (empty the cart)

});                                     ← END TRANSACTION (commit all changes)
                                   ↓
Fire OrderPlaced EVENT
  → SendOrderConfirmationEmail LISTENER (runs in background queue)
     → sends email to customer
  → ProcessOrder JOB dispatched
     → runs after 1 minute in background queue
                                   ↓
Redirect to /orders/{order_id} with success message
```

---

## PART 11 — EVENTS & LISTENERS (Background Work)

**Files:** `app/Events/`, `app/Listeners/`, `app/Jobs/`

Think of Events like **WhatsApp group messages**.
You send one message (fire the event), and multiple people (listeners) react independently.

```
OrderPlaced Event fired
    ↓
GROUP MESSAGE: "New order #ORD-001 placed!"
    ↓ (multiple listeners independently react)
    ├── SendOrderConfirmationEmail listener → sends email to customer
    └── (you could add more: NotifyAdmin, AwardLoyaltyPoints, UpdateAnalytics)
```

```php
// FIRE the event (in OrderService after order created)
OrderPlaced::dispatch($order);

// LISTENER picks it up
class SendOrderConfirmationEmail implements ShouldQueue  // ← runs in background
{
    public function handle(OrderPlaced $event): void
    {
        $event->order->user->notify(
            new OrderPlacedNotification($event->order)
        );
    }
}
```

**Why ShouldQueue?**
→ Sending an email takes 2-3 seconds
→ If we wait for it, the user sees a slow response
→ With Queue: user gets the success page instantly, email sends quietly in background
→ Requires: `php artisan queue:work` running in a separate terminal

---

## PART 12 — HOW AUTHENTICATION WORKS

**Files:** `app/Http/Controllers/Auth/` (generated by Laravel UI)

### Register Flow
```
User fills register form → POST /register
    ↓
RegisterController validates:
  - name: required
  - email: required, unique in users table
  - password: required, min 8 chars, confirmed (must match password_confirmation)
    ↓
CreateUser:
  users table: INSERT (name, email, password=bcrypt(password))
  ↑ bcrypt() is a one-way hash — original password is NEVER stored
    ↓
Auto-login the new user
    ↓
Redirect to /dashboard
```

### Login Flow
```
User fills login form → POST /login
    ↓
LoginController checks:
  1. Find user WHERE email = 'user@example.com'
  2. Hash::check(input_password, stored_bcrypt_hash)
     ↑ This safely compares without exposing the hash
  3. Check: is account active? (ActiveUserMiddleware handles this)
    ↓
Create session:
  sessions table: INSERT (id, user_id, payload, ...)
  Browser gets a cookie with this session ID
    ↓
Every future request:
  Browser sends cookie
  → StartSession middleware reads it
  → Loads user from DB
  → auth()->user() now returns this user
```

### How Laravel Knows You're Logged In
```
1. You log in → Laravel creates a session record in the sessions table
2. Browser receives a cookie: laravel_session=abc123xyz
3. Next request: browser sends cookie automatically
4. Laravel reads cookie → finds session → finds user_id in session → loads user
5. auth()->user() → returns the User object
6. auth()->check() → returns true
7. auth()->id() → returns 1
```

---

## PART 13 — ROLES & PERMISSIONS

**Package:** `spatie/laravel-permission`

Think of Roles as **job titles** and Permissions as **specific abilities**.

```
Job title (Role): Admin
Abilities (Permissions): create products, edit products, delete products,
                         manage orders, manage users...

Job title (Role): User
Abilities (Permissions): none (regular users don't need explicit permissions)
```

```
Database tables (created by Spatie):
  roles:              id=1, name="admin"
                      id=2, name="user"
  permissions:        id=1, name="create products"
                      id=2, name="edit products"
  role_has_permissions: role_id=1, permission_id=1  (admin can create products)
                        role_id=1, permission_id=2  (admin can edit products)
  model_has_roles:    model_id=1, role_id=1   (user with id=1 is admin)
```

```php
// Check in PHP
auth()->user()->hasRole('admin');              // is this user an admin?
auth()->user()->hasPermissionTo('create products');  // can they create?

// Check in Blade
@role('admin') ... @endrole
@can('edit products') <button>Edit</button> @endcan
@can('access-admin') <a href="/admin">Admin</a> @endcan
```

---

## PART 14 — HOW BLADE VIEWS WORK

**Files:** `resources/views/`

Blade is Laravel's **template engine**. It's HTML with special tags.

### Layout System (Don't Repeat Header/Footer)
```
resources/views/
    layouts/
        app.blade.php       ← MASTER layout (has navbar, footer)
        admin.blade.php     ← ADMIN layout (has sidebar)
    user/
        shop/
            index.blade.php  ← CHILD view (only the content part)
```

**How it works:**
```blade
{{-- layouts/app.blade.php (MASTER) --}}
<html>
<head><title>@yield('title') | ShopZone</title></head>
<body>
    <nav>...</nav>       ← navbar in master
    <main>
        @yield('content')  ← PLACEHOLDER: child views fill this
    </main>
    <footer>...</footer>  ← footer in master
</body>
</html>

{{-- user/shop/index.blade.php (CHILD) --}}
@extends('layouts.app')   ← "I use the master layout"

@section('title', 'Shop') ← fills @yield('title') in master

@section('content')       ← fills @yield('content') in master
    <div class="container">
        Product grid here...
    </div>
@endsection
```

Result: Child view's content is placed inside the master layout automatically.
Without this system, you'd copy/paste the navbar HTML in every single view file.

### Important Blade Syntax
```blade
{{ $variable }}           Print variable (SAFE — escapes HTML)
{!! $variable !!}         Print raw HTML (DANGEROUS — only for trusted data)
@if(condition) @endif     If statement
@foreach($list as $item)  Loop
@forelse($list as $item)
@empty                    If list is empty
@endforelse
@auth                     Show only if logged in
@guest                    Show only if NOT logged in
@can('permission')        Show only if user has permission
@extends('layout')        Use a master layout
@section('name')          Fill a placeholder in the layout
@yield('name')            Define a placeholder
@include('partial')       Include another blade file
@csrf                     Security token for forms (REQUIRED)
@method('PUT')            Override HTTP method (HTML only supports GET/POST)
old('field_name')         Re-fill form field after validation error
```

---

## PART 15 — VIEW COMPOSER (Global Data Injection)

**File:** `app/Providers/AppServiceProvider.php`

```php
// The cart count (number in the cart icon badge) needs to show on EVERY page
// Instead of writing this in every controller...

// View Composer runs BEFORE every view renders
View::composer('*', function ($view) {
    if (auth()->check()) {
        $cartCount = app(CartService::class)->getCount();
        $view->with('cartCount', $cartCount);
        // Now $cartCount is available in ALL blade views automatically
    }
});
```

Without View Composer: you'd need `compact('cartCount')` in every single controller method.
With View Composer: it happens automatically for every page.

---

## PART 16 — FORM REQUEST VALIDATION

**Files:** `app/Http/Requests/`

Normal way (messy):
```php
// Bad: validation mixed into controller
public function store(Request $request) {
    $request->validate(['name' => 'required', 'price' => 'required|numeric']);
    // ... 50 more lines of controller code
}
```

Form Request way (clean):
```php
// Step 1: Separate class for validation
class StoreProductRequest extends FormRequest
{
    public function authorize(): bool {
        return auth()->user()->hasPermissionTo('create products');
        // If returns false → 403 Forbidden (authorization handled here too!)
    }

    public function rules(): array {
        return [
            'name'       => 'required|string|max:255|unique:products',
            'price'      => 'required|numeric|min:0',
            'sale_price' => 'nullable|numeric|lt:price',  // must be LESS THAN price
            'image'      => 'nullable|image|mimes:jpg,png|max:2048',
            'tags'       => 'nullable|array',
            'tags.*'     => 'exists:tags,id',  // each tag must exist in DB
        ];
    }
}

// Step 2: Controller is now clean
public function store(StoreProductRequest $request) {
    // Validation already happened before this line runs
    // If validation failed → redirect back with errors automatically
    $data = $request->validated(); // only returns validated fields (safe)
    Product::create($data);
}
```

**In Blade — show errors:**
```blade
<input name="name" value="{{ old('name') }}"
       class="@error('name') is-invalid @enderror">
@error('name')
    <div class="invalid-feedback">{{ $message }}</div>
@enderror
```

---

## PART 17 — HOW THE ADMIN PANEL WORKS

### Admin Dashboard Flow
```
Admin visits /admin
    ↓
Middleware: auth (logged in?) + admin (has admin role?)
    ↓
Admin\DashboardController@index
    ↓
Runs multiple DB queries:
  - User::count()         → total users count
  - Product::count()      → total products
  - Order::count()        → total orders
  - Order::sum('total')   → total revenue
  - Order::latest()->take(5)->with('user')->get()  → recent orders
  - Product::withCount('orderItems')->orderBy('order_items_count')->take(5)->get()
    ↑ top selling products
    ↓
Returns view with all this data
    ↓
resources/views/admin/dashboard.blade.php renders it as stat cards + tables
```

### Soft Delete Flow (Admin Products)
```
Admin clicks "Delete" on product
    ↓
POST /admin/products/16 with @method('DELETE')
    ↓
Admin\ProductController@destroy($product)
    ↓
$product->delete();
    ↓
SQL: UPDATE products SET deleted_at = NOW() WHERE id = 16
     (NOT removed from database — just hidden)
    ↓
Product::active()->get()  → automatically EXCLUDES this product
                             (because Eloquent adds "WHERE deleted_at IS NULL")
Shop page: product is GONE from the listing
    ↓
Admin can filter by "Trashed" → Product::onlyTrashed()->get() → shows deleted products
Admin can Restore → $product->restore() → deleted_at set back to NULL
Admin can Force Delete → $product->forceDelete() → permanently removed from DB
```

---

## PART 18 — DATABASE MIGRATIONS (Version Control for DB)

**Files:** `database/migrations/`

Every time you need a new table or column, you create a migration file.
It's like a **Git commit for your database**.

```php
// One migration file = one database change
// Creates the products table
Schema::create('products', function (Blueprint $table) {
    $table->id();                           // auto-increment primary key
    $table->string('name');                 // VARCHAR column
    $table->text('description')->nullable();// TEXT column, can be NULL
    $table->decimal('price', 10, 2);        // 99999999.99 max
    $table->integer('stock_quantity')->default(0);
    $table->foreignId('category_id')        // category_id column
          ->constrained()                   // creates FOREIGN KEY to categories.id
          ->onDelete('cascade');            // if category deleted, products also deleted
    $table->softDeletes();                  // adds deleted_at column
    $table->timestamps();                   // adds created_at, updated_at
});

// Commands:
php artisan migrate              // run new migrations
php artisan migrate:rollback     // undo last batch
php artisan migrate:fresh --seed // wipe DB + redo all + seed fake data
```

---

## PART 19 — FACTORIES & SEEDERS (Fake Test Data)

**Files:** `database/factories/`, `database/seeders/`

### Factory = Fake data generator for one model
```php
// ProductFactory tells Laravel how to create a fake product
class ProductFactory extends Factory {
    public function definition(): array {
        return [
            'name'           => fake()->words(3, true),    // "Red Soft Desk"
            'price'          => fake()->randomFloat(2, 10, 1000),  // 249.99
            'stock_quantity' => fake()->numberBetween(0, 200),
            'is_active'      => true,
        ];
    }
}

// Usage:
Product::factory()->create();        // create 1 fake product in DB
Product::factory(60)->create();      // create 60 fake products
Product::factory()->make();          // create object WITHOUT saving to DB
```

### Seeder = Script that fills the database
```php
// DatabaseSeeder is the master script
// File: database/seeders/DatabaseSeeder.php

// It runs in the correct ORDER:
// 1. Create roles & permissions (Spatie)
// 2. Create admin user
// 3. Create 15 regular users with profiles
// 4. Create 8 parent categories + 12 subcategories
// 5. Create 15 tags
// 6. Create 60 products (with tags attached via sync())
// 7. Create 30 published + 10 draft posts
// 8. Create comments + replies
// 9. Create reviews
// 10. Create coupons
// 11. Create orders using DB transaction

// Run:
php artisan db:seed
php artisan migrate:fresh --seed   // ← most useful: fresh start with all fake data
```

---

## PART 20 — ELOQUENT MODEL BOOT EVENTS

**Files:** `app/Models/` — the `boot()` method

Boot events let you run code automatically when something happens to a model.

```php
// File: app/Models/Post.php

protected static function boot(): void
{
    parent::boot();

    // BEFORE a new post is inserted into the database
    static::creating(function (Post $post) {
        // Auto-generate URL-friendly slug from title
        // "My First Post" → "my-first-post"
        // If "my-first-post" already exists → "my-first-post-1"
        if (empty($post->slug)) {
            $base = Str::slug($post->title);
            $slug = $base;
            $i = 1;
            while (static::where('slug', $slug)->exists()) {
                $slug = $base . '-' . $i++;
            }
            $post->slug = $slug;
        }

        // Auto-set published_at when status is 'published'
        if ($post->status === 'published' && empty($post->published_at)) {
            $post->published_at = now();
        }
    });
}
```

Available boot events:
```
creating   → before INSERT
created    → after INSERT
updating   → before UPDATE
updated    → after UPDATE
deleting   → before DELETE
deleted    → after DELETE
restoring  → before soft-delete restore
restored   → after soft-delete restore
```

---

## PART 21 — API RESOURCES (JSON for Mobile/External Apps)

**Files:** `app/Http/Resources/`, `routes/api.php`

The same product data, formatted as JSON instead of HTML.

```
Browser visits /shop/iphone-15    → HTML response (Blade view)
Mobile app hits /api/products/1   → JSON response (API Resource)
```

```php
// ProductResource transforms the Eloquent model into JSON
class ProductResource extends JsonResource
{
    public function toArray(Request $request): array {
        return [
            'id'            => $this->id,
            'name'          => $this->name,
            'price'         => $this->price,
            'current_price' => $this->current_price,  // accessor works here too!
            'is_on_sale'    => $this->is_on_sale,
            'image_url'     => $this->image_url,
            // Only include category IF it was eager-loaded (prevents N+1)
            'category'      => $this->whenLoaded('category', fn() => [
                'id'   => $this->category->id,
                'name' => $this->category->name,
            ]),
        ];
    }
}

// API Response:
{
    "data": {
        "id": 16,
        "name": "iPhone 15 Pro",
        "price": "190.37",
        "current_price": 104.70,
        "is_on_sale": true
    }
}
```

---

## PART 22 — COMPLETE CONCEPT SUMMARY TABLE

| Concept | File Location | Simple Explanation |
|---------|--------------|-------------------|
| **Routes** | `routes/web.php` | Maps URL → Controller method |
| **Middleware** | `app/Http/Middleware/` | Code that runs before controller (guards) |
| **Controller** | `app/Http/Controllers/` | Handles request, gets data, returns view |
| **Model** | `app/Models/` | PHP class = database table |
| **Migration** | `database/migrations/` | Creates/changes database tables |
| **Factory** | `database/factories/` | Generates fake test data |
| **Seeder** | `database/seeders/` | Fills DB with test data |
| **Blade View** | `resources/views/` | HTML template with PHP variables |
| **Layout** | `resources/views/layouts/` | Master template (navbar, footer) |
| **Accessor** | `app/Models/` | Computed property on model |
| **Scope** | `app/Models/` | Reusable WHERE clause |
| **Relationship** | `app/Models/` | How models link to each other |
| **Form Request** | `app/Http/Requests/` | Separate class for validation |
| **Policy** | `app/Policies/` | Authorization rules per model |
| **Gate** | `AppServiceProvider.php` | Simple authorization closures |
| **Service** | `app/Services/` | Business logic (not in controller) |
| **Event** | `app/Events/` | "Something happened" signal |
| **Listener** | `app/Listeners/` | Reacts to an event |
| **Job** | `app/Jobs/` | Background task (runs in queue) |
| **Notification** | `app/Notifications/` | Sends email + DB notification |
| **API Resource** | `app/Http/Resources/` | Formats Eloquent as JSON |
| **View Composer** | `AppServiceProvider.php` | Injects data into all views |
| **Singleton** | `AppServiceProvider.php` | One shared object per request |
| **Soft Delete** | Model uses SoftDeletes | Hides record instead of deleting |
| **Eager Loading** | `.with(['relation'])` | Load relationships in 1 query |
| **Pagination** | `.paginate(12)` | Split results into pages |
| **DB Transaction** | `DB::transaction()` | All-or-nothing database changes |

---

## PART 23 — FULL REQUEST LIFECYCLE (One-Page Summary)

```
User's Browser
    │
    │  HTTP Request: GET /shop?category=3&page=2
    ↓
public/index.php          (ENTRY POINT — always starts here)
    ↓
Illuminate\Http\Kernel    (registers all middleware)
    ↓
Global Middleware runs:
  EncryptCookies          (decrypt session cookie)
  StartSession            (load user session from DB)
  SecurityHeadersMiddleware (add security headers)
    ↓
Router (routes/web.php)   (match URL to controller)
  Found: ShopController@index with 'web' middleware group
    ↓
Web Middleware Group:
  VerifyCsrfToken         (check CSRF token for POST)
  ShareErrorsFromSession  (share validation errors to views)
  SubstituteBindings      (route model binding — find Product by ID)
    ↓
Route-specific Middleware (if any):
  auth                    (must be logged in?)
  active.user             (account active?)
  admin                   (must be admin?)
    ↓
Controller Method: ShopController@index(Request $request)
    ↓
Model Queries:
  Product::active()->inStock()->paginate(12)
  SELECT * FROM products WHERE is_active=1 AND stock_qty>0 LIMIT 12
    ↓
View: resources/views/user/shop/index.blade.php
  @extends('layouts.app')  → merges with master layout
  @foreach($products)       → loops over data
  {{ $product->name }}      → prints escaped variable
    ↓
HTML generated
    ↓
Response: HTTP 200 OK + HTML body
  + Security Headers added by SecurityHeadersMiddleware
    ↓
User's Browser renders the page
```

---

## KEY THINGS TO REMEMBER

1. **Every request starts at** `public/index.php`
2. **Every request goes through middleware** before reaching the controller
3. **Routes match URLs to controllers** — like a telephone directory
4. **Models = database tables** in PHP class form
5. **Accessors = computed properties** not stored in DB
6. **Scopes = reusable WHERE clauses** you define once, use everywhere
7. **Relationships = how tables link** using foreign keys (user_id, product_id, etc.)
8. **Eager loading** (`.with()`) prevents the N+1 problem (too many DB queries)
9. **Blade `{{ }}`** automatically escapes HTML (prevents XSS attacks)
10. **`@csrf`** is required in every form (prevents CSRF attacks)
11. **Services** keep business logic out of controllers
12. **Events + Jobs** run slow tasks in the background (emails, etc.)
13. **`DB::transaction()`** makes sure related DB changes are all-or-nothing
14. **Soft deletes** hide records instead of permanently deleting (data safety)
15. **Pagination** prevents loading thousands of records at once
