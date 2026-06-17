<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Requests\StoreProductRequest;
use App\Http\Requests\UpdateProductRequest;
use App\Models\Category;
use App\Models\Product;
use App\Models\Tag;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

/**
 * CONCEPT: Full CRUD with Form Requests, File Upload, Soft Deletes
 * CONCEPT: Eager Loading to prevent N+1 queries
 * CONCEPT: Pagination
 */
class ProductController extends Controller
{
    public function index(Request $request)
    {
        // CONCEPT: Query Builder chaining with conditional filters
        $products = Product::with(['category', 'tags'])
            ->withCount('reviews')
            ->when($request->search, fn($q) => $q->search($request->search))
            ->when($request->category, fn($q) => $q->where('category_id', $request->category))
            ->when($request->status === 'active', fn($q) => $q->active())
            ->when($request->status === 'inactive', fn($q) => $q->where('is_active', false))
            ->when($request->featured === '1', fn($q) => $q->featured())
            ->when($request->trashed === '1', fn($q) => $q->onlyTrashed())
            ->latest()
            ->paginate(15)
            ->withQueryString(); // keeps filter params in pagination links

        $categories = Category::active()->ordered()->get();

        return view('admin.products.index', compact('products', 'categories'));
    }

    public function create()
    {
        $categories = Category::active()->ordered()->get();
        $tags       = Tag::orderBy('name')->get();
        return view('admin.products.create', compact('categories', 'tags'));
    }

    public function store(StoreProductRequest $request)
    {
        $data = $request->validated();

        // CONCEPT: File Upload to Storage
        if ($request->hasFile('image')) {
            $data['image'] = $request->file('image')->store('products', 'public');
        }

        $data['user_id'] = auth()->id();

        $product = Product::create($data);

        // CONCEPT: Sync Many-to-Many (polymorphic)
        if ($request->has('tags')) {
            $product->tags()->sync($request->tags);
        }

        return redirect()->route('admin.products.index')
            ->with('success', "Product '{$product->name}' created successfully!");
    }

    public function show(Product $product)
    {
        $product->load(['category', 'tags', 'reviews.user', 'orderItems']);
        return view('admin.products.show', compact('product'));
    }

    public function edit(Product $product)
    {
        $categories = Category::active()->ordered()->get();
        $tags       = Tag::orderBy('name')->get();
        $product->load('tags');
        return view('admin.products.edit', compact('product', 'categories', 'tags'));
    }

    public function update(UpdateProductRequest $request, Product $product)
    {
        $data = $request->validated();

        if ($request->hasFile('image')) {
            // Delete old image
            if ($product->image) {
                Storage::disk('public')->delete($product->image);
            }
            $data['image'] = $request->file('image')->store('products', 'public');
        }

        $product->update($data);
        $product->tags()->sync($request->tags ?? []);

        return redirect()->route('admin.products.index')
            ->with('success', "Product '{$product->name}' updated successfully!");
    }

    public function destroy(Product $product)
    {
        // CONCEPT: Soft Delete - record remains in DB with deleted_at timestamp
        $product->delete();
        return back()->with('success', "Product moved to trash.");
    }

    public function restore(int $id)
    {
        // CONCEPT: Restoring soft-deleted records
        $product = Product::onlyTrashed()->findOrFail($id);
        $product->restore();
        return back()->with('success', "Product restored.");
    }

    public function forceDelete(int $id)
    {
        $product = Product::onlyTrashed()->findOrFail($id);
        if ($product->image) {
            Storage::disk('public')->delete($product->image);
        }
        $product->forceDelete();
        return back()->with('success', "Product permanently deleted.");
    }
}
