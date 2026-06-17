@extends('layouts.admin')
@section('title', $product->name)

@section('content')
<div class="d-flex align-items-center gap-2 mb-3">
    <a href="{{ route('admin.products.index') }}" class="btn btn-outline-secondary btn-sm"><i class="bi bi-arrow-left"></i></a>
    <h5 class="mb-0">{{ $product->name }}</h5>
    @if($product->is_active)
        <span class="badge bg-success">Active</span>
    @else
        <span class="badge bg-secondary">Inactive</span>
    @endif
    @if($product->is_on_sale)
        <span class="badge bg-danger">On Sale</span>
    @endif
    @if($product->trashed())
        <span class="badge bg-warning text-dark">Trashed</span>
    @endif
</div>

<div class="row g-3">
    {{-- Left column --}}
    <div class="col-lg-8">

        {{-- Image + Description --}}
        <div class="card mb-3">
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <img src="{{ $product->image_url }}" alt="{{ $product->name }}"
                             class="img-fluid rounded" style="width:100%;height:220px;object-fit:cover">
                    </div>
                    <div class="col-md-8">
                        <h6 class="fw-bold">{{ $product->name }}</h6>
                        <p class="text-muted small mb-2">SKU: <code>{{ $product->sku }}</code></p>
                        <p class="text-muted small mb-3">{{ $product->short_description }}</p>
                        <p class="mb-0 small">{{ $product->description }}</p>
                    </div>
                </div>
            </div>
        </div>

        {{-- Reviews --}}
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h6 class="mb-0">Customer Reviews ({{ $product->reviews->count() }})</h6>
                <span class="text-warning">
                    @for($i = 1; $i <= 5; $i++)
                        <i class="bi bi-star{{ $i <= round($product->average_rating) ? '-fill' : '' }}"></i>
                    @endfor
                    <span class="text-muted ms-1 small">{{ number_format($product->average_rating, 1) }}</span>
                </span>
            </div>
            <div class="card-body p-0">
                <table class="table align-middle mb-0">
                    <thead class="table-light">
                        <tr><th>Customer</th><th>Rating</th><th>Title</th><th>Status</th><th>Date</th></tr>
                    </thead>
                    <tbody>
                    @forelse($product->reviews as $review)
                    <tr>
                        <td>{{ $review->user->name }}</td>
                        <td>
                            <span class="text-warning">
                                @for($i = 1; $i <= 5; $i++)
                                    <i class="bi bi-star{{ $i <= $review->rating ? '-fill' : '' }} small"></i>
                                @endfor
                            </span>
                        </td>
                        <td class="small">{{ $review->title ?? '—' }}</td>
                        <td>
                            @if($review->is_approved)
                                <span class="badge bg-success">Approved</span>
                            @else
                                <span class="badge bg-warning text-dark">Pending</span>
                            @endif
                        </td>
                        <td class="text-muted small">{{ $review->created_at->format('d M y') }}</td>
                    </tr>
                    @empty
                    <tr><td colspan="5" class="text-center text-muted py-3">No reviews yet.</td></tr>
                    @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    {{-- Right column --}}
    <div class="col-lg-4">

        {{-- Pricing --}}
        <div class="card mb-3">
            <div class="card-header"><h6 class="mb-0">Pricing</h6></div>
            <div class="card-body">
                <div class="d-flex justify-content-between mb-2">
                    <span class="text-muted">Regular Price</span>
                    <span class="fw-bold">₹{{ number_format($product->price, 2) }}</span>
                </div>
                @if($product->is_on_sale)
                <div class="d-flex justify-content-between mb-2">
                    <span class="text-muted">Sale Price</span>
                    <span class="fw-bold text-danger">₹{{ number_format($product->sale_price, 2) }}</span>
                </div>
                <div class="d-flex justify-content-between">
                    <span class="text-muted">Discount</span>
                    <span class="badge bg-danger">{{ $product->discount_percentage }}% off</span>
                </div>
                @endif
            </div>
        </div>

        {{-- Inventory --}}
        <div class="card mb-3">
            <div class="card-header"><h6 class="mb-0">Inventory</h6></div>
            <div class="card-body">
                <div class="d-flex justify-content-between mb-2">
                    <span class="text-muted">Stock</span>
                    @if($product->stock_quantity > 10)
                        <span class="badge bg-success">{{ $product->stock_quantity }} in stock</span>
                    @elseif($product->stock_quantity > 0)
                        <span class="badge bg-warning text-dark">{{ $product->stock_quantity }} low stock</span>
                    @else
                        <span class="badge bg-danger">Out of stock</span>
                    @endif
                </div>
                <div class="d-flex justify-content-between mb-2">
                    <span class="text-muted">Times Ordered</span>
                    <span>{{ $product->orderItems->count() }}</span>
                </div>
                <div class="d-flex justify-content-between">
                    <span class="text-muted">Units Sold</span>
                    <span>{{ $product->orderItems->sum('quantity') }}</span>
                </div>
            </div>
        </div>

        {{-- Category & Tags --}}
        <div class="card mb-3">
            <div class="card-header"><h6 class="mb-0">Category & Tags</h6></div>
            <div class="card-body">
                <div class="mb-2">
                    <span class="text-muted small d-block mb-1">Category</span>
                    <span class="badge bg-primary">{{ $product->category->name }}</span>
                </div>
                <div>
                    <span class="text-muted small d-block mb-1">Tags</span>
                    @forelse($product->tags as $tag)
                        <span class="badge me-1" style="background:{{ $tag->color }}">{{ $tag->name }}</span>
                    @empty
                        <span class="text-muted small">No tags</span>
                    @endforelse
                </div>
            </div>
        </div>

        {{-- Actions --}}
        <div class="card">
            <div class="card-header"><h6 class="mb-0">Actions</h6></div>
            <div class="card-body d-grid gap-2">
                @if(!$product->trashed())
                    <a href="{{ route('admin.products.edit', $product) }}" class="btn btn-primary">
                        <i class="bi bi-pencil me-1"></i> Edit Product
                    </a>
                    <a href="{{ route('shop.show', $product) }}" target="_blank" class="btn btn-outline-secondary">
                        <i class="bi bi-eye me-1"></i> View in Shop
                    </a>
                    <form method="POST" action="{{ route('admin.products.destroy', $product) }}"
                          onsubmit="return confirm('Soft delete this product?')">
                        @csrf @method('DELETE')
                        <button type="submit" class="btn btn-outline-danger w-100">
                            <i class="bi bi-trash me-1"></i> Delete (Soft)
                        </button>
                    </form>
                @else
                    <form method="POST" action="{{ route('admin.products.restore', $product) }}">
                        @csrf
                        <button type="submit" class="btn btn-success w-100">
                            <i class="bi bi-arrow-counterclockwise me-1"></i> Restore
                        </button>
                    </form>
                    <form method="POST" action="{{ route('admin.products.forceDelete', $product) }}"
                          onsubmit="return confirm('Permanently delete? This cannot be undone.')">
                        @csrf @method('DELETE')
                        <button type="submit" class="btn btn-danger w-100">
                            <i class="bi bi-x-circle me-1"></i> Force Delete
                        </button>
                    </form>
                @endif
                <div class="text-muted small mt-1">
                    <div>Created: {{ $product->created_at->format('d M Y, h:i A') }}</div>
                    <div>Updated: {{ $product->updated_at->format('d M Y, h:i A') }}</div>
                </div>
            </div>
        </div>

    </div>
</div>
@endsection
