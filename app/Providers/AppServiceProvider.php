<?php

namespace App\Providers;

use App\Events\OrderPlaced;
use App\Listeners\SendOrderConfirmationEmail;
use App\Models\Order;
use App\Models\Post;
use App\Models\Product;
use App\Policies\OrderPolicy;
use App\Policies\PostPolicy;
use App\Policies\ProductPolicy;
use App\Services\CartService;
use App\Services\OrderService;
use Illuminate\Support\Facades\Event;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\ServiceProvider;
use Illuminate\Pagination\Paginator;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        // CONCEPT: Service Container Binding
        // When CartService is injected, Laravel creates a single instance (singleton)
        $this->app->singleton(CartService::class);
        $this->app->singleton(OrderService::class);
    }

    public function boot(): void
    {
        // Use Bootstrap 5 pagination templates (matches our Bootstrap 5 CDN layout)
        Paginator::useBootstrapFive();

        // CONCEPT: Event-Listener mapping
        Event::listen(OrderPlaced::class, SendOrderConfirmationEmail::class);

        // CONCEPT: Gates - simple closures for authorization checks
        // Usage: Gate::allows('access-admin')
        Gate::define('access-admin', fn($user) => $user->hasRole('admin'));

        // CONCEPT: Policy registration (auto-discovered, but explicit is clearer)
        Gate::policy(Product::class, ProductPolicy::class);
        Gate::policy(Post::class, PostPolicy::class);
        Gate::policy(Order::class, OrderPolicy::class);

        // CONCEPT: View composers - inject data into views automatically
        \Illuminate\Support\Facades\View::composer('*', function ($view) {
            if (auth()->check()) {
                $cartCount = app(CartService::class)->getCount();
                $view->with('cartCount', $cartCount);
            }
        });
    }
}
