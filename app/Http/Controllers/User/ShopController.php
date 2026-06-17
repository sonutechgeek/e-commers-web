<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Models\Product;
use App\Models\Review;
use Illuminate\Http\Request;

/**
 * CONCEPT: Eager Loading, Pagination, Advanced Filtering
 * CONCEPT: withAvg() for computed aggregate columns
 */
class ShopController extends Controller
{
    public function index(Request $request)
    {
        $products = Product::active()
            ->inStock()
            ->with(['category', 'tags'])
            ->withAvg('approvedReviews', 'rating')  // CONCEPT: withAvg
            ->withCount('approvedReviews')
            ->when($request->search, fn($q) => $q->search($request->search))
            ->when($request->category, fn($q) => $q->where('category_id', $request->category))
            ->when($request->tag, fn($q) => $q->whereHas('tags', fn($tq) => $tq->where('slug', $request->tag)))
            ->when($request->min_price, fn($q) => $q->where('price', '>=', $request->min_price))
            ->when($request->max_price, fn($q) => $q->where('price', '<=', $request->max_price))
            ->when($request->on_sale, fn($q) => $q->onSale())
            ->when($request->sort === 'price_asc', fn($q) => $q->orderBy('price'))
            ->when($request->sort === 'price_desc', fn($q) => $q->orderBy('price', 'desc'))
            ->when($request->sort === 'rating', fn($q) => $q->orderBy('approved_reviews_avg_rating', 'desc'))
            ->when(!$request->sort, fn($q) => $q->orderBy('is_featured', 'desc')->latest())
            ->paginate(12)
            ->withQueryString();

        $categories = Category::active()->parentsOnly()->withCount('products')->get();
        $featured   = Product::active()->featured()->inStock()->take(4)->get();

        return view('user.shop.index', compact('products', 'categories', 'featured'));
    }

    public function show(Product $product)
    {
        abort_if(!$product->is_active, 404);

        // CONCEPT: Eager loading nested relationships
        $product->load(['category', 'tags', 'approvedReviews.user']);

        $related = Product::active()
            ->where('category_id', $product->category_id)
            ->where('id', '!=', $product->id)
            ->inStock()
            ->take(4)
            ->get();

        // Check if current user already reviewed this product
        $userReview = auth()->check()
            ? $product->reviews()->where('user_id', auth()->id())->first()
            : null;

        return view('user.shop.show', compact('product', 'related', 'userReview'));
    }

    public function storeReview(Request $request, Product $product)
    {
        $request->validate([
            'rating' => 'required|integer|between:1,5',
            'title'  => 'nullable|string|max:255',
            'body'   => 'nullable|string|max:2000',
        ]);

        Review::updateOrCreate(
            ['user_id' => auth()->id(), 'product_id' => $product->id],
            ['rating' => $request->rating, 'title' => $request->title, 'body' => $request->body, 'is_approved' => false]
        );

        return back()->with('success', 'Review submitted! It will be visible after approval.');
    }
}
