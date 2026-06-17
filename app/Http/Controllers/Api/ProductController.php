<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\ProductResource;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;

/**
 * CONCEPT: API Resources - transform models into JSON responses
 * CONCEPT: Resource Collections with pagination metadata
 */
class ProductController extends Controller
{
    public function index(Request $request): AnonymousResourceCollection
    {
        $products = Product::active()
            ->inStock()
            ->with(['category', 'tags'])
            ->withAvg('approvedReviews', 'rating')
            ->when($request->search, fn($q) => $q->search($request->search))
            ->when($request->category_id, fn($q) => $q->where('category_id', $request->category_id))
            ->when($request->featured, fn($q) => $q->featured())
            ->when($request->on_sale, fn($q) => $q->onSale())
            ->paginate($request->per_page ?? 15);

        // ProductResource::collection automatically wraps in { data: [], links: {}, meta: {} }
        return ProductResource::collection($products);
    }

    public function show(Product $product): ProductResource
    {
        abort_if(!$product->is_active, 404);
        $product->load(['category', 'tags', 'approvedReviews.user']);
        return new ProductResource($product);
    }

    // API CRUD requires auth (add sanctum middleware in routes)
    public function store(Request $request): ProductResource
    {
        $data = $request->validate([
            'name'           => 'required|string|max:255',
            'price'          => 'required|numeric|min:0',
            'stock_quantity' => 'required|integer|min:0',
            'category_id'    => 'required|exists:categories,id',
        ]);
        $data['user_id'] = auth()->id();
        return new ProductResource(Product::create($data));
    }

    public function update(Request $request, Product $product): ProductResource
    {
        $product->update($request->only('name', 'price', 'stock_quantity', 'is_active'));
        return new ProductResource($product);
    }

    public function destroy(Product $product)
    {
        $product->delete();
        return response()->json(['message' => 'Product deleted.']);
    }
}
