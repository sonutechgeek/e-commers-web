<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Models\Order;
use App\Models\Post;
use App\Models\Product;
use App\Models\Review;
use App\Models\User;
use Illuminate\Support\Facades\DB;

/**
 * CONCEPT: Eager Loading with aggregates to avoid N+1 query problem
 * CONCEPT: Raw DB queries for statistics
 */
class DashboardController extends Controller
{
    public function index()
    {
        // ─── Stats Cards ─────────────────────────────────────────────────────
        $stats = [
            'users'      => User::count(),
            'products'   => Product::count(),
            'orders'     => Order::count(),
            'revenue'    => Order::where('payment_status', 'paid')->sum('total_amount'),
            'posts'      => Post::published()->count(),
            'categories' => Category::count(),
            'reviews'    => Review::count(),
            'low_stock'  => Product::where('stock_quantity', '<', 5)->where('is_active', true)->count(),
        ];

        // ─── Recent Orders (with Eager Loading - avoids N+1) ─────────────────
        $recentOrders = Order::with(['user', 'items'])
            ->latest()
            ->take(10)
            ->get();

        // ─── Monthly Revenue (last 6 months) ─────────────────────────────────
        $monthlyRevenue = Order::where('payment_status', 'paid')
            ->where('created_at', '>=', now()->subMonths(6))
            ->selectRaw("strftime('%Y-%m', created_at) as month, SUM(total_amount) as total")
            ->groupBy('month')
            ->orderBy('month')
            ->get();

        // ─── Top Products by Sales ────────────────────────────────────────────
        $topProducts = Product::withCount('orderItems')
            ->orderBy('order_items_count', 'desc')
            ->take(5)
            ->get();

        // ─── Recent Users ────────────────────────────────────────────────────
        $recentUsers = User::with('profile')
            ->latest()
            ->take(5)
            ->get();

        // ─── Order Status Distribution ────────────────────────────────────────
        $orderStatusCounts = Order::selectRaw('status, COUNT(*) as count')
            ->groupBy('status')
            ->pluck('count', 'status');

        return view('admin.dashboard', compact(
            'stats', 'recentOrders', 'monthlyRevenue',
            'topProducts', 'recentUsers', 'orderStatusCounts'
        ));
    }
}
