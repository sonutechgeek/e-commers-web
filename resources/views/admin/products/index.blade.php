@extends('layouts.admin')
@section('title', 'Products')

@section('content')
<div class="d-flex justify-content-between align-items-center mb-3">
    <h5 class="mb-0">Products</h5>
    <a href="{{ route('admin.products.create') }}" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Add Product</a>
</div>

{{-- CONCEPT: GET filters / search --}}
<div class="card mb-3">
    <div class="card-body">
        <form method="GET" class="row g-2">
            <div class="col-md-4">
                <input type="text" name="search" class="form-control" placeholder="Search name, SKU..." value="{{ request('search') }}">
            </div>
            <div class="col-md-2">
                <select name="category" class="form-select">
                    <option value="">All Categories</option>
                    @foreach($categories as $cat)
                        <option value="{{ $cat->id }}" {{ request('category') == $cat->id ? 'selected' : '' }}>{{ $cat->name }}</option>
                    @endforeach
                </select>
            </div>
            <div class="col-md-2">
                <select name="status" class="form-select">
                    <option value="">All Status</option>
                    <option value="active" {{ request('status')=='active' ? 'selected' : '' }}>Active</option>
                    <option value="inactive" {{ request('status')=='inactive' ? 'selected' : '' }}>Inactive</option>
                </select>
            </div>
            <div class="col-md-2">
                <select name="trashed" class="form-select">
                    <option value="">Active</option>
                    <option value="1" {{ request('trashed')=='1' ? 'selected' : '' }}>Trashed</option>
                </select>
            </div>
            <div class="col-md-2 d-flex gap-2">
                <button type="submit" class="btn btn-primary flex-fill">Filter</button>
                <a href="{{ route('admin.products.index') }}" class="btn btn-outline-secondary">Reset</a>
            </div>
        </form>
    </div>
</div>

<div class="card">
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead>
                    <tr>
                        <th>Product</th><th>Category</th><th>Price</th><th>Stock</th>
                        <th>Status</th><th>Tags</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                @forelse($products as $product)
                    <tr>
                        <td>
                            <div class="d-flex align-items-center gap-2">
                                @if($product->image)
                                    <img src="{{ asset('storage/'.$product->image) }}" width="40" height="40" style="object-fit:cover;border-radius:6px">
                                @else
                                    <div class="bg-secondary d-flex align-items-center justify-content-center rounded" style="width:40px;height:40px">
                                        <i class="bi bi-image text-white"></i>
                                    </div>
                                @endif
                                <div>
                                    <div class="fw-bold">{{ Str::limit($product->name, 30) }}</div>
                                    <small class="text-muted">{{ $product->sku }}</small>
                                </div>
                            </div>
                        </td>
                        <td>{{ $product->category->name }}</td>
                        <td>
                            @if($product->is_on_sale)
                                <span class="text-decoration-line-through text-muted">₹{{ $product->price }}</span>
                                <span class="text-success fw-bold"> ₹{{ $product->sale_price }}</span>
                            @else
                                ₹{{ $product->price }}
                            @endif
                        </td>
                        <td>
                            <span class="badge {{ $product->stock_quantity < 5 ? 'bg-danger' : ($product->stock_quantity < 20 ? 'bg-warning text-dark' : 'bg-success') }}">
                                {{ $product->stock_quantity }}
                            </span>
                        </td>
                        <td>
                            @if($product->trashed())
                                <span class="badge bg-secondary">Trashed</span>
                            @elseif($product->is_active)
                                <span class="badge bg-success">Active</span>
                            @else
                                <span class="badge bg-secondary">Inactive</span>
                            @endif
                            @if($product->is_featured) <span class="badge bg-warning text-dark">Featured</span> @endif
                        </td>
                        <td>
                            @foreach($product->tags->take(3) as $tag)
                                <span class="badge" style="background:{{ $tag->color }}">{{ $tag->name }}</span>
                            @endforeach
                        </td>
                        <td>
                            @if($product->trashed())
                                <form method="POST" action="{{ route('admin.products.restore', $product->id) }}" class="d-inline">
                                    @csrf @method('PUT')
                                    <button class="btn btn-sm btn-success" title="Restore"><i class="bi bi-arrow-counterclockwise"></i></button>
                                </form>
                                <form method="POST" action="{{ route('admin.products.force-delete', $product->id) }}" class="d-inline"
                                      onsubmit="return confirm('Permanently delete?')">
                                    @csrf @method('DELETE')
                                    <button class="btn btn-sm btn-danger" title="Force Delete"><i class="bi bi-trash3"></i></button>
                                </form>
                            @else
                                <a href="{{ route('admin.products.show', $product) }}" class="btn btn-sm btn-outline-info"><i class="bi bi-eye"></i></a>
                                <a href="{{ route('admin.products.edit', $product) }}" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i></a>
                                <form method="POST" action="{{ route('admin.products.destroy', $product) }}" class="d-inline"
                                      onsubmit="return confirm('Move to trash?')">
                                    @csrf @method('DELETE')
                                    <button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                                </form>
                            @endif
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="7" class="text-center text-muted py-5">No products found.</td></tr>
                @endforelse
                </tbody>
            </table>
        </div>
    </div>
    @if($products->hasPages())
    <div class="card-footer bg-transparent">
        {{ $products->links() }}
    </div>
    @endif
</div>
@endsection
