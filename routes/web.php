<?php

use App\Http\Controllers\Admin;
use App\Http\Controllers\User;
use Illuminate\Support\Facades\Route;

// ─── Public Home ──────────────────────────────────────────────────────────────
Route::get('/', [User\ShopController::class, 'index'])->name('home');

// ─── Auth Routes (Laravel UI) ─────────────────────────────────────────────────
Auth::routes(['verify' => true]);

// ─── Public Shop Routes ───────────────────────────────────────────────────────
Route::prefix('shop')->name('shop.')->group(function () {
    Route::get('/', [User\ShopController::class, 'index'])->name('index');
    Route::get('/{product:slug}', [User\ShopController::class, 'show'])->name('show');
    Route::post('/{product}/review', [User\ShopController::class, 'storeReview'])
        ->name('review')
        ->middleware('auth');
});
Route::get('/shop', [User\ShopController::class, 'index'])->name('shop');

// ─── Public Blog Routes ───────────────────────────────────────────────────────
Route::prefix('blog')->name('blog.')->group(function () {
    Route::get('/', [User\PostController::class, 'index'])->name('index');
    Route::get('/{post:slug}', [User\PostController::class, 'show'])->name('show');
    Route::post('/{post}/comment', [User\PostController::class, 'storeComment'])
        ->name('comment')
        ->middleware('auth');
});

// ─── Authenticated User Routes ────────────────────────────────────────────────
Route::middleware(['auth', 'active.user'])->group(function () {

    // Dashboard
    Route::get('/dashboard', [User\DashboardController::class, 'index'])->name('user.dashboard');

    // Profile
    Route::get('/profile', [User\ProfileController::class, 'edit'])->name('user.profile.edit');
    Route::put('/profile', [User\ProfileController::class, 'update'])->name('user.profile.update');
    Route::put('/profile/password', [User\ProfileController::class, 'changePassword'])->name('user.profile.password');

    // Cart
    Route::prefix('cart')->name('cart.')->group(function () {
        Route::get('/', [User\CartController::class, 'index'])->name('index');
        Route::post('/add/{product}', [User\CartController::class, 'add'])->name('add');
        Route::put('/update/{cartItemId}', [User\CartController::class, 'update'])->name('update');
        Route::delete('/remove/{cartItemId}', [User\CartController::class, 'remove'])->name('remove');
        Route::delete('/clear', [User\CartController::class, 'clear'])->name('clear');
        Route::post('/coupon', [User\CartController::class, 'applyCoupon'])->name('coupon');
    });

    // Checkout
    Route::get('/checkout', [User\CheckoutController::class, 'index'])->name('checkout');
    Route::post('/checkout', [User\CheckoutController::class, 'store'])->name('checkout.store');

    // Orders
    Route::prefix('orders')->name('user.orders.')->group(function () {
        Route::get('/', [User\OrderController::class, 'index'])->name('index');
        Route::get('/{order}', [User\OrderController::class, 'show'])->name('show');
        Route::put('/{order}/cancel', [User\OrderController::class, 'cancel'])->name('cancel');
    });

    // My Posts (write)
    Route::prefix('my-posts')->name('user.posts.')->group(function () {
        Route::get('/', [User\PostController::class, 'myPosts'])->name('index');
        Route::get('/create', [User\PostController::class, 'create'])->name('create');
        Route::post('/', [User\PostController::class, 'store'])->name('store');
        Route::get('/{post}/edit', [User\PostController::class, 'edit'])->name('edit');
        Route::put('/{post}', [User\PostController::class, 'update'])->name('update');
    });
});

// ─── Admin Routes ──────────────────────────────────────────────────────────────
Route::prefix('admin')->name('admin.')->middleware(['auth', 'admin'])->group(function () {

    Route::get('/', [Admin\DashboardController::class, 'index'])->name('dashboard');

    // Products
    Route::resource('products', Admin\ProductController::class);
    Route::put('products/{id}/restore', [Admin\ProductController::class, 'restore'])->name('products.restore');
    Route::delete('products/{id}/force', [Admin\ProductController::class, 'forceDelete'])->name('products.force-delete');

    // Categories
    Route::resource('categories', Admin\CategoryController::class);

    // Posts
    Route::resource('posts', Admin\PostController::class);
    Route::put('comments/{comment}/approve', [Admin\PostController::class, 'approveComment'])->name('comments.approve');
    Route::delete('comments/{comment}', [Admin\PostController::class, 'deleteComment'])->name('comments.destroy');

    // Orders
    Route::resource('orders', Admin\OrderController::class)->only(['index', 'show', 'update']);

    // Users
    Route::resource('users', Admin\UserController::class)->except(['create', 'store']);

    // Coupons
    Route::resource('coupons', Admin\CouponController::class);
});
