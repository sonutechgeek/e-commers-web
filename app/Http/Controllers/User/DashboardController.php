<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Services\CartService;

class DashboardController extends Controller
{
    public function __construct(private CartService $cartService)
    {
    }

    public function index()
    {
        $user = auth()->user()->load(['orders', 'reviews', 'posts', 'profile']);

        $stats = [
            'orders'       => $user->orders()->count(),
            'total_spent'  => $user->orders()->where('payment_status', 'paid')->sum('total_amount'),
            'reviews'      => $user->reviews()->count(),
            'posts'        => $user->posts()->count(),
            'cart_items'   => $this->cartService->getCount(),
            'notifications'=> auth()->user()->unreadNotifications()->count(),
        ];

        $recentOrders = $user->orders()
            ->with('items.product')
            ->latest()
            ->take(5)
            ->get();

        $recentPosts = $user->posts()
            ->withCount('allComments')
            ->latest()
            ->take(5)
            ->get();

        return view('user.dashboard', compact('stats', 'recentOrders', 'recentPosts'));
    }
}
