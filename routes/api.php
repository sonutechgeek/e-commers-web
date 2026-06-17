<?php

use App\Http\Controllers\Api;
use Illuminate\Support\Facades\Route;

/**
 * CONCEPT: RESTful API Routes
 * All routes in /api/* prefix automatically (set in bootstrap/app.php)
 * Return JSON, no CSRF required
 */

// Public API endpoints
Route::get('/products', [Api\ProductController::class, 'index'])->name('api.products.index');
Route::get('/products/{product}', [Api\ProductController::class, 'show'])->name('api.products.show');
Route::get('/posts', [Api\PostController::class, 'index'])->name('api.posts.index');
Route::get('/posts/{post:slug}', [Api\PostController::class, 'show'])->name('api.posts.show');

// Protected API endpoints (require sanctum token)
Route::middleware('auth:sanctum')->group(function () {
    Route::post('/products', [Api\ProductController::class, 'store']);
    Route::put('/products/{product}', [Api\ProductController::class, 'update']);
    Route::delete('/products/{product}', [Api\ProductController::class, 'destroy']);

    Route::post('/posts', [Api\PostController::class, 'store']);
    Route::put('/posts/{post}', [Api\PostController::class, 'update']);
    Route::delete('/posts/{post}', [Api\PostController::class, 'destroy']);
});
